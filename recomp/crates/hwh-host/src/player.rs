//! ScenePlayer — the headless playback engine (tickets 010/011/014/018 core).
//!
//! Implements `HostDispatch` against a 640x320 indexed stage: shot changes
//! swap the background, actors composite by z-order, sound cues schedule
//! clips into an offline 22 kHz mixdown, speech records caption events.
//! Timing is a deterministic tick stepper (30 ticks/sec, the WM_TIMER rate,
//! `FUN_1098_015b`) — no wall clock anywhere.

use crate::framebuf::{DoubleBuffer, Frame};
use crate::layers::{Rect, SceneLayers};
use crate::queue::TickQueue;
use crate::text::FontAtlas;
use hwh_assets::{Im08Image, Palette256, ResourceLibrary, SpotRegistry};

/// Theater canvas, measured from the original's playback: 640x455 guest px
/// (scene viewport ~502x252 at (72,30); caption band below).
pub const STAGE_W: u32 = 640;
pub const STAGE_H: u32 = 455;
pub const SCENE_AT: (i32, i32) = (72, 30);
pub const TICKS_PER_SEC: u32 = 30;
pub const SAMPLES_PER_TICK: usize = 22050 / TICKS_PER_SEC as usize; // 735

/// An actor on stage.
pub struct StageActor {
    pub char_id: i32,
    pub body: u32,
    pub x: i32,
    pub y: i32,
    pub z: i32,
    pub visible: bool,
    pub pose: i32,
}

/// A caption currently displayed (speech text placeholder band until the
/// glyph atlas lands — ticket 013).
pub struct Caption {
    pub char_id: i32,
    pub text: String,
    pub start_tick: u64,
}

pub struct Player<'a> {
    pub lib: &'a ResourceLibrary,
    pub pal: Palette256,
    pub font: Option<FontAtlas>,
    pub caption_color: u8,
    pub black_idx: u8,
    /// Scene viewport crop: rows [y0, y1) of the scene image, scaled to the
    /// viewport (empirical until the op-18 decoder lands; ticket 011).
    pub viewport_rows: (u32, u32),
    /// Scene camera window in bg pixels (x0, y0, x1, y1). When set, render
    /// crops THIS rect (not the full-width viewport_rows) and scales it to
    /// the 502x252 viewport — matches the original's zoomed camera
    /// (BioClass fit: rect (89,12)-(459,197) at 1.35x, MAE-derived).
    pub camera_rect: Option<(u32, u32, u32, u32)>,
    /// gDressed staging surface + gFinal visible surface (ticket 010).
    /// Frame dumps capture `buffers.final_frame` ("Copy_gFinal_To_Window").
    pub buffers: DoubleBuffer,
    /// Three offscreen layers (background / actor / text) per ticket 011
    /// (`FUN_1020_10c9`); flattened onto gDressed each render.
    pub layers: SceneLayers,
    /// Spot registry of the current background (ticket 012; FindSpot_1 path).
    pub spots: Option<SpotRegistry>,
    pub bg_id: Option<i16>,
    /// True when the bg came from an explicit CLI override (matches the
    /// recorded scene); shot ops then leave it alone.
    pub bg_override: bool,
    /// Foreground overlay (family+1, e.g. 601 front-desk) drawn over actors
    /// at its Im08 anchor, composited on the background layer before the
    /// camera crop. None = no overlay.
    pub fg_overlay: Option<i16>,
    pub bg: Option<Im08Image>,
    pub actors: Vec<StageActor>,
    pub caption: Option<Caption>,
    pub tick: u64,
    /// Offline mixdown, 22050 Hz mono s16le.
    pub mix: Vec<i16>,
    pub events: Vec<(u64, String)>,
    /// Tick queue (ticket 014): scheduled callbacks fire each `step()`.
    pub queue: TickQueue,
}

impl<'a> Player<'a> {
    pub fn new(lib: &'a ResourceLibrary, pal: Palette256) -> Self {
        // Palette indices: band = darkest entry; caption yellow = nearest to
        // the measured caption RGB.
        let mut black_idx = 0u8;
        let mut best_lum = i32::MAX;
        for (i, c) in pal.iter().enumerate() {
            let lum = c.r as i32 * 2 + c.g as i32 * 3 + c.b as i32;
            if lum < best_lum {
                best_lum = lum;
                black_idx = i as u8;
            }
        }
        let mut caption_color = 0u8;
        let mut best_d = i32::MAX;
        // caption yellow, measured off the original recording's bright
        // caption pixels (p01394): ~(184,193,80) post-h264 — less blue
        // than the old (205,205,110) target.
        for (i, c) in pal.iter().enumerate() {
            let d = (c.r as i32 - 190).abs() * 2
                + (c.g as i32 - 195).abs() * 3
                + (c.b as i32 - 80).abs();
            if d < best_d {
                best_d = d;
                caption_color = i as u8;
            }
        }
        Player {
            lib,
            pal,
            font: None,
            caption_color,
            black_idx,
            viewport_rows: (0, 250),
            camera_rect: None,
            buffers: DoubleBuffer::new(STAGE_W, STAGE_H, black_idx),
            layers: SceneLayers::new(STAGE_W, STAGE_H, 255), // 255 = transparent
            spots: None,
            bg_id: None,
            bg_override: false,
            fg_overlay: None,
            bg: None,
            actors: Vec::new(),
            caption: None,
            tick: 0,
            mix: Vec::new(),
            events: Vec::new(),
            queue: TickQueue::new(),
        }
    }

    pub fn log(&mut self, msg: &str) {
        self.events.push((self.tick, msg.to_string()));
    }

    /// Advance one tick: process the tick queue (seg 1120 semantics — due
    /// entries fire in insertion order; same-tick reschedules wait), then
    /// pad the mixdown to the tick's sample position.
    pub fn step(&mut self) {
        self.tick += 1;
        let tick = self.tick;
        let fired = self.queue.process(tick, |_| {});
        for id in fired {
            self.log(&format!("timer_fire {id}"));
        }
        let target = self.tick as usize * SAMPLES_PER_TICK;
        if self.mix.len() < target {
            self.mix.resize(target, 0);
        }
    }

    /// Extend the mix with a decoded `snd ` clip at the current position.
    pub fn play_snd(&mut self, id: i16) {
        let Some(pcm) = self.lib.snd(id) else {
            self.log(&format!("sound {id} MISSING"));
            return;
        };
        let target = self.tick as usize * SAMPLES_PER_TICK;
        if self.mix.len() < target {
            self.mix.resize(target, 0);
        }
        // snd resources are big-endian 16-bit; snd::decode already byte-swapped
        // to LE pairs — reinterpret.
        let n = pcm.samples.len() / 2;
        for i in 0..n {
            let s = i16::from_le_bytes([pcm.samples[2 * i], pcm.samples[2 * i + 1]]);
            let pos = target + i;
            if pos < self.mix.len() {
                // saturating add (no clip stacking distortion)
                self.mix[pos] = self.mix[pos].saturating_add(s);
            } else {
                self.mix.push(s);
            }
        }
        self.log(&format!("sound_play {id} ({} frames)", n));
    }

    /// Resolve a body number to its idle sprite Im08 id:
    /// family prefix = body, pose 1, frame 02 (`{body}1{02}`).
    pub fn idle_sprite(&self, body: u32) -> Option<i16> {
        let id = body * 1000 + 102;
        if self.lib.resource(b"Im08", id as i16).is_some() {
            return Some(id as i16);
        }
        None
    }

    /// Render the current state into the framebuffer (bg → actors by z → caption).
    pub fn set_bg_id(&mut self, id: i16) {
        self.bg_id = Some(id);
        self.bg = self.lib.im08(b"Im08", id);
        // LoadSpotList: the background's spt# resource drives the spot registry.
        self.spots = self.lib.spots(id);
        // Foreground overlay = family+1 (601 for classroom 600) when present.
        let fg = id + 1;
        self.fg_overlay = if self.lib.resource(b"Im08", fg).is_some() {
            Some(fg)
        } else {
            None
        };
    }

    /// FindSpot_1: look up a spot by name on the current background.
    pub fn find_spot(&self, name: &str) -> Option<&hwh_assets::Spot> {
        self.spots.as_ref()?.find(name)
    }

    /// Render the current state: dress the three layers (background →
    /// actors by z → caption), flatten onto gDressed, promote to gFinal —
    /// the original's two-surface flow with per-layer offscreen buffers
    /// (tickets 010/011).
    pub fn render(&mut self) {
        // gDressed starts as the stage background (black); the transparent
        // layers above it. Each layer starts fully transparent (index 255
        // = skip in blit).
        self.buffers.dressed.fill(self.black_idx);
        self.layers.background.buffer.fill(255);
        self.layers.actor.buffer.fill(255);
        self.layers.text.buffer.fill(255);

        if let Some(bg) = &self.bg {
            // Camera: crop the camera_rect when set (the original's zoomed
            // framing), else the full-width viewport_rows band.
            let cropped = if let Some((cx0, cy0, cx1, cy1)) = self.camera_rect {
                let cx0 = (cx0 as usize).min(bg.width as usize - 1);
                let cx1 = (cx1 as usize).clamp(cx0 + 1, bg.width as usize);
                let cy0 = (cy0 as usize).min(bg.height as usize - 1);
                let cy1 = (cy1 as usize).clamp(cy0 + 1, bg.height as usize);
                let cw = cx1 - cx0;
                let mut px = Vec::with_capacity(cw * (cy1 - cy0));
                for y in cy0..cy1 {
                    let start = y * bg.width as usize + cx0;
                    px.extend_from_slice(&bg.pixels[start..start + cw]);
                }
                Frame { width: cw as u32, height: (cy1 - cy0) as u32, pixels: px }
            } else {
                let (y0, y1) = self.viewport_rows;
                let y0 = (y0 as usize).min(bg.height as usize);
                let y1 = (y1 as usize).clamp(y0 + 1, bg.height as usize);
                Frame {
                    width: bg.width,
                    height: (y1 - y0) as u32,
                    pixels: bg.pixels[y0 * bg.width as usize..y1 * bg.width as usize].to_vec(),
                }
            };
            self.layers.background.buffer.blit_frame(&cropped, SCENE_AT, 502, 252);
            let _ = self.layers.background.dirty.add(
                0,
                Rect {
                    x: SCENE_AT.0 as u32,
                    y: SCENE_AT.1 as u32,
                    w: 502,
                    h: 252,
                },
            );
        }
        // Actors: stable painter's order (higher z on top; ties keep
        // insertion order — FUN_1020_1412). Depth scale: the engine scales a
        // sprite by its feet-y (farther = smaller); the exact ramp is
        // ticket 016's decomp work — 1.0 near the front is close enough for
        // the current match.
        //
        // Camera transform: actors live in SCENE coordinates; when the
        // camera rect is set, map scene → viewport:
        //   stage_x = SCENE_AT.x + (x - cam.x0) * 502 / cam.w
        //   stage_y = SCENE_AT.y + (y - cam.y0) * 252 / cam.h
        // and scale the sprite by the same ratio (502/cam.w).
        let cam = self.camera_rect.map(|(cx0, cy0, cx1, cy1)| {
            (cx0 as f32, cy0 as f32, (cx1 - cx0) as f32, (cy1 - cy0) as f32)
        });
        let mut order: Vec<&StageActor> = self.actors.iter().collect();
        order.sort_by_key(|a| a.z); // stable
        for (i, a) in order.iter().enumerate() {
            if !a.visible {
                continue;
            }
            let Some(id) = self.idle_sprite(a.body) else {
                if std::env::var("HWH_DEBUG_ACTORS").is_ok() {
                    eprintln!("tick {}: actor {} body {}: no idle sprite", self.tick, a.char_id, a.body);
                }
                continue;
            };
            if std::env::var("HWH_DEBUG_ACTORS").is_ok() && self.tick % 30 == 0 {
                eprintln!("tick {}: draw actor {} body {} at scene ({},{}) visible={}", self.tick, a.char_id, a.body, a.x, a.y, a.visible);
            }
            let Some(data) = self.lib.resource(b"Im08", id) else { continue };
            let Some(spr) = hwh_assets::im08::decode(data) else { continue };
            // Masked draw (FUN_10f0_3e52): anchor = feet point; the anchor
            // is in scene coords, transformed by the camera when active.
            let (ax, ay, scale) = match cam {
                Some((cx0, cy0, cw, ch)) => {
                    // Actor coords are SCENE coords (the PlaceAt chain
                    // FUN_10e8_11aa → FUN_1040_09ac → FUN_10a0_1884 passes
                    // x/y to the sprite layer untransformed — op fields =
                    // engine world = scene space, x from left, y from
                    // bottom). Map through the camera like the fg overlay:
                    //   stage = SCENE_AT + (scene - cam) * 502|252 / cam.w|h
                    // Depth scale: view depth = (y - cam.y0); y/(y+12)
                    // matched Susan's measured 0.42-0.43x at her seat.
                    let sx = SCENE_AT.0 as f32 + (a.x as f32 - cx0) * 502.0 / cw;
                    let scene_top = 250.0 - a.y as f32; // scene y from top
                    let sy = SCENE_AT.1 as f32 + (scene_top - cy0) * 252.0 / ch;
                    let depth = (a.y as f32 - cy0).max(1.0).min(96.0);                    let dscale = depth / (depth + 12.0);
                    (sx.round() as i32, sy.round() as i32, dscale)
                }
                // No camera: 1:1 viewport (slice 13c). Y-CONVENTION
                // (slice 15): the code reference is FUN_1058_1176
                // ("get screen Y offset" = *(+0x41) + 0x40 ⇒ +64), and
                // op-y + 64 top-anchored lands on the video girl's top
                // (90/94 vs ≈85). MAE cannot discriminate ±6px on one
                // small actor (46.85 vs 46.79 — tied); raw kept as best-
                // measured pending the seat side-by-side. See tickets/016.
                None => (a.x, a.y, 1.0),
            };
            let dw = ((spr.width as f32) * scale).round() as u32;
            let dh = ((spr.height as f32) * scale).round() as u32;
            self.layers.actor.buffer.blit_masked(&spr, (ax, ay), dw.max(1), dh.max(1));
            let dx = (ax - (spr.anchor_x as f32 * scale) as i32).max(0);
            let dy = (ay - (spr.anchor_y as f32 * scale) as i32).max(0);
            let _ = self.layers.actor.dirty.add(
                1000 + i as i32,
                Rect {
                    x: dx as u32,
                    y: dy as u32,
                    w: dw,
                    h: dh,
                },
            );
        }
        // Foreground overlay (family+1, e.g. 601 front desk): draws OVER the
        // actors, so it lives on its own pass AFTER the actor loop — but it
        // belongs to the SCENE, so its anchor is transformed by the camera
        // and its pixels scale with the same ratio.
        if let Some(fg_id) = self.fg_overlay {
            if let Some(data) = self.lib.resource(b"Im08", fg_id) {
                if let Some(spr) = hwh_assets::im08::decode(data) {
                    let cam = self.camera_rect.map(|(cx0, cy0, cx1, cy1)| {
                        (cx0 as f32, cy0 as f32, (cx1 - cx0) as f32, (cy1 - cy0) as f32)
                    });
                    let (ax, ay, scale) = match cam {
                        Some((cx0, cy0, cw, ch)) => {
                            let sx = SCENE_AT.0 as f32
                                + (spr.anchor_x as f32 - cx0) * 502.0 / cw;
                            let sy = SCENE_AT.1 as f32
                                + (spr.anchor_y as f32 - cy0) * 252.0 / ch;
                            (sx.round() as i32, sy.round() as i32, 502.0 / cw)
                        }
                        // 1:1 like the actors (slice 13c: no camera exists;
                        // scene coords map straight into the viewport).
                        None => (
                            SCENE_AT.0 + spr.anchor_x as i32,
                            SCENE_AT.1 + spr.anchor_y as i32,
                            1.0,
                        ),
                    };
                    let dw = ((spr.width as f32) * scale).round() as u32;
                    let dh = ((spr.height as f32) * scale).round() as u32;
                    // blit_masked's `anchor` arg is the registration point;
                    // the fg's Im08 anchor IS its top-left marker, but the
                    // blit subtracts (anchor_x, anchor_y) internally — so
                    // pass the transformed anchor plus the sprite anchor to
                    // land the bitmap exactly at the transformed position.
                    self.layers.actor.buffer.blit_masked(
                        &spr,
                        (ax + spr.anchor_x as i32, ay + spr.anchor_y as i32),
                        dw.max(1),
                        dh.max(1),
                    );
                }
            }
        }
        if let Some(cap) = &self.caption {
            if let Some(font) = &self.font {
                // DECODED (slice 25, measured on the recording): captions
                // are SINGLE CENTERED LINES — every caption's center sits
                // at stage x=320 for its whole duration (widths 415-817
                // video px, all one line; no marquee — the earlier
                // 'scrolling' observation was caption-switch artifacts).
                // Wrap only as an overflow guard past the stage margins.
                let max_w = STAGE_W as i32 - 48;
                let mut lines: Vec<String> = Vec::new();
                let mut cur = String::new();
                for word in cap.text.split_whitespace() {
                    let word_w = font.text_width(word);
                    let space_w = font.text_width(" ");
                    if !cur.is_empty() && font.text_width(&cur) + space_w + word_w > max_w {
                        lines.push(std::mem::take(&mut cur));
                    }
                    if !cur.is_empty() {
                        cur.push(' ');
                    }
                    cur.push_str(word);
                }
                if !cur.is_empty() {
                    lines.push(cur);
                }
                let y0 = 330;
                for (i, line) in lines.iter().enumerate() {
                    let w = font.text_width(line);
                    let x = (STAGE_W as i32 - w) / 2;
                    font.draw_text(&mut self.layers.text.buffer, x, y0 + i as i32 * 20, line, self.caption_color, 128);
                    let _ = self.layers.text.dirty.add(
                        2000 + i as i32,
                        Rect { x: x.max(0) as u32, y: (y0 + i as i32 * 20) as u32, w: w.max(0) as u32, h: 20 },
                    );
                }
            }
        }
        // Flatten layers onto gDressed (background → actor → text), then
        // promote to gFinal.
        self.layers.flatten_into(&mut self.buffers.dressed);
        self.buffers.promote();
    }

    /// Write the mixdown as a canonical 22 kHz mono s16 WAV.
    pub fn write_wav(&self, path: &std::path::Path) -> std::io::Result<()> {
        use std::io::Write;
        let data = &self.mix;
        let byte_len = (data.len() * 2) as u32;
        let mut f = std::fs::File::create(path)?;
        f.write_all(b"RIFF")?;
        f.write_all(&(36 + byte_len).to_le_bytes())?;
        f.write_all(b"WAVEfmt ")?;
        f.write_all(&16u32.to_le_bytes())?;
        f.write_all(&1u16.to_le_bytes())?; // PCM
        f.write_all(&1u16.to_le_bytes())?; // mono
        f.write_all(&22050u32.to_le_bytes())?;
        f.write_all(&44100u32.to_le_bytes())?; // byte rate
        f.write_all(&2u16.to_le_bytes())?; // block align
        f.write_all(&16u16.to_le_bytes())?;
        f.write_all(b"data")?;
        f.write_all(&byte_len.to_le_bytes())?;
        for s in data {
            f.write_all(&s.to_le_bytes())?;
        }
        Ok(())
    }
}

impl<'a> hwh_logic::dispatch::HostDispatch for Player<'a> {
    fn pose(&mut self, char_id: i32, pose: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.pose = pose;
        }
        self.log(&format!("pose {char_id} {pose}"));
    }
    fn mood(&mut self, char_id: i32, mood: i32) {
        self.log(&format!("mood {char_id} {mood}"));
    }
    fn move_to(&mut self, char_id: i32, x: i32, y: i32) {
        // op-3 target is VIEW-relative (x from view left, y from view
        // bottom — verified against the recording: Susan's (247,9) puts
        // her feet 9px above the view floor). Stored AS-IS; render maps
        // view → stage (the old bg.height-y flip double-flipped and put
        // actors at the top of the screen).
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.x = x;
            a.y = y;
            a.visible = true; // a placed actor is on stage (op-4 never
                              // fires in bioclass; MoveTo materializes)
        }
        self.log(&format!("move {char_id} {x} {y}"));
    }
    fn face(&mut self, char_id: i32, facing: i32) {
        self.log(&format!("face {char_id} {facing}"));
    }
    fn animate(&mut self, char_id: i32, dx: i32, dy: i32, mode: i32) {
        // op-15 Animate: delta-move + cycle record (ticket 015). The
        // bioclass recording shows NO visible interpolated motion at the
        // animate ticks (placements snap; see tickets/015 AMENDMENT), so
        // the position change applies in one tick, in the same view
        // coords `move_to` stores (y from view bottom; screen-down dy
        // subtracts). dy sign is UNPINNED (both op-15
        // payloads are followed by an op-3 in the corpus, so the delta
        // direction has no observable effect).
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.x += dx;
            a.y -= dy; // screen-down delta = decreasing view-from-bottom y
            a.visible = true;
        }
        self.log(&format!("animate {char_id} {dx} {dy} {mode}"));
    }
    fn visibility(&mut self, char_id: i32, state: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.visible = state != 0;
        }
        self.log(&format!("visibility {char_id} {state}"));
    }
    fn action(&mut self, char_id: i32, count: i32) {
        self.log(&format!("action {char_id} {count}"));
    }
    fn sound_play(&mut self, resource_id: i32) {
        self.play_snd(resource_id as i16);
    }
    fn sound_stop(&mut self, _resource_id: i32) {
        self.log("sound_stop");
    }
    fn sound_volume(&mut self, resource_id: i32, volume: i32) {
        self.log(&format!("sound_volume {resource_id} {volume}"));
    }
    fn shot(&mut self, fields: &[i32]) {
        // Shot-op (cue 18) = entrance EventToken family (slice 9).
        // SHORT form (demo ×4): (op, scene, 1, charId, X, Y, enterDir, F, G).
        // LONG form (bioclass): head + 6-field PlaceAt entries —
        // Gary (6, -102, 43) = offstage LEFT, Susan (5, 326, 30).
        // Coordinates are SCENE space, applied 1:1 into the viewport
        // (slice 13c: NEITHER binary contains any scene-dim arithmetic —
        // the engine has NO camera scale; the fitted 89:12:459:197 rect
        // was an artifact and its removal dropped MAE 56.14 → 46.30).
        let mut idx = 7usize;
        while idx + 5 <= fields.len().saturating_sub(1) && fields.len() >= 13 {
            let slot = fields[idx + 1];
            let (x, y) = (fields[idx + 2], fields[idx + 3]);
            if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == slot) {
                a.x = x;
                a.y = y;
                a.visible = true;
                self.log(&format!("place slot {slot} at scene ({x},{y})"));
            }
            idx += 6;
        }
        if self.bg_id.is_some() && self.bg_override {
            self.log(&format!("shot {fields:?} (bg override active)"));
            return;
        }
        if let Some(scene_id) = hwh_logic::shot::shot_scene_id(fields) {
            let family = hwh_logic::shot::scne_bg_family(scene_id);
            let base = family as i16;
            if self.lib.resource(b"Im08", base).is_some() {
                self.set_bg_id(base);
                self.log(&format!("shot scene {scene_id} -> bg Im08 {base}"));
            } else {
                let mut found = None;
                for cand in [base, base + 1, base + 2, base + 3] {
                    if let Some((_, data)) = self.lib.lookup(b"Im08", cand) {
                        if let Some(img) = hwh_assets::im08::decode(data) {
                            if img.height == 250 {
                                found = Some(cand);
                                break;
                            }
                        }
                    }
                }
                if let Some(id) = found {
                    self.set_bg_id(id);
                    self.log(&format!("shot scene {scene_id} -> bg Im08 {id} (family scan)"));
                } else {
                    self.log(&format!("shot scene {scene_id}: no bg in family {family}"));
                }
            }
        } else {
            self.log("shot <no fields>");
        }
    }
    fn title(&mut self, style: i32, text: &str) {
        self.log(&format!("title {style} {text:?}"));
    }
    fn beat(&mut self, beat: i32) {
        self.log(&format!("beat {beat}"));
    }
    fn speak_start(&mut self, char_id: i32, text: &str) {
        self.caption = Some(Caption {
            char_id,
            text: text.to_string(),
            start_tick: self.tick,
        });
        self.log(&format!("speak_start {char_id} {text:?}"));
    }
    fn speak_stop(&mut self, char_id: i32) {
        self.caption = None;
        self.log(&format!("speak_stop {char_id}"));
    }
}
