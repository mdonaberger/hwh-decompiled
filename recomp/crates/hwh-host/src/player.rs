//! ScenePlayer — the headless playback engine (tickets 010/011/014/018 core).
//!
//! Implements [`hwh_logic::dispatch::HostDispatch`] against a 640x320 indexed
//! stage: shot changes swap the background, actors composite by z-order, sound
//! cues schedule clips into an offline 22 kHz mixdown, speech records caption
//! events. Timing is a deterministic tick stepper (30 ticks/sec, the WM_TIMER
//! rate, `FUN_1098_015b`) — no wall clock anywhere.

use crate::framebuf::{DoubleBuffer, Frame};
use crate::layers::{Rect, SceneLayers};
use crate::text::FontAtlas;
use hwh_assets::{Im08Image, Palette256, ResourceLibrary, SpotRegistry};
use hwh_logic::state_ops::{PendingStateOp, StateOpKind, pose_list_family};

/// Theater canvas, measured from the original's playback: 640x455 guest px
/// (scene viewport ~502x252 at (69,21); caption band below).
pub const STAGE_W: u32 = 640;
pub const STAGE_H: u32 = 455;
/// Slice 33j LANDED (AMENDMENT 2): content-aligned v2 measurement — the
/// golden scene rect sits at (69,21), 502 wide (edge probe + viewport NCC
/// 0.416@(72,30) → 0.829@(−3,−9)); the v2 chain moved 29.79 → 12.90.
pub const SCENE_AT: (i32, i32) = (69, 21);
pub const TICKS_PER_SEC: u32 = 30;
pub const SAMPLES_PER_TICK: usize = 22050 / TICKS_PER_SEC as usize; // 735

/// Slice 33j LANDED (AMENDMENT 2, v2 goldendiff): verbatim-anchor law —
/// net top-left = record_xy + sprite_anchor + ACTOR_K. Engine callee
/// FUN_10f0_3e52 adds cache[0x14]/[0x16] verbatim; blit_masked subtracts
/// the anchor once, so the caller passes record + K + 2*anchor; the head
/// overlay follows the same law (passes 2*head.anchor). Axis pairing: the
/// callee's literal X←word@+0 is transposed by the y-first QD caller
/// (FUN_1020_01b0) — net ΔX=word@+2, ΔY=word@+0; record = {y@+0, x@+2}.
/// K=(59,14): v2 joint sweep [57..61]x[12..17] winner (12.90 @1689),
/// corroborating the instrument derivation (59.5,15.5); v1's aspect
/// stretch had dragged the sweep to (59,29).
pub const ACTOR_K: (i32, i32) = (59, 14);

/// Engine scene-rect clip law (run 20261011-1306, readout
/// 001-task-clip-decode §1): every actor-layer thing blit is clipped to the
/// graphics-port scene rect — port object `[0x62d2]` bounds read via
/// `FUN_1098_0e39` (object `+0x0c..0x13` LTRB, or window GETCLIENTRECT when
/// window-backed) — applied as `FUN_1020_1f10`'s `FUN_1118_0de0` intersect
/// with `FUN_10f0_3ef8`'s reject-empty-else-per-edge-clamp semantics
/// (`framebuf::blit_masked`). = `SCENE_AT` + the 502x252 scene band, LTRB
/// with exclusive R/B. Background blits are NOT clipped by this law (the bg
/// IS the port extent — already cropped by construction at render); text/
/// captions legitimately render below the band.
pub const SCENE_CLIP: (i32, i32, i32, i32) = (69, 21, 571, 273);

pub struct StageActor {
    pub char_id: i32,
    pub body: u32,
    pub x: i32,
    pub y: i32,
    pub z: i32,
    pub visible: bool,
    /// op-1 pose value — RECORDED ONLY. Pixel-measured (slice 33c
    /// instrument, /tmp/s38_art_timeline.json verdict c): Gary's op-1
    /// pose-5 @~1038 does NOT change the drawn art, so this field never
    /// feeds sprite selection (see `shot_pose`).
    pub pose: i32,
    /// Pose family from the SHOT record tuple (cue 18 `(slot,x,y,pose,
    /// mood,z)`) — the art-driving pose. bioclass: Gary 2, Stella 1,
    /// Susan 1 (16252/20152/15152 pixel fits).
    pub shot_pose: i32,
    pub mood: i32,
    /// True while this actor's own speech span is active (slices 33c/33e:
    /// the art timeline keys on the speaker, not the caption).
    pub speaking: bool,
    /// Flips at the FIRST own speech span and never resets (33e): drives
    /// the mirror rule — bodies 15/16 mirror for the whole timeline,
    /// Stella 20 flips at her own speech start.
    pub has_spoken: bool,
    /// First para latches the 33c talk-family heuristic; 33e RESETS it on
    /// every speak span (see `set_speak_state`).
    pub first_para: bool,
    /// Talk-art family while speaking, set by the fired pose-op (33e
    /// pose-list map), or None for the neutral talk idle (family 1).
    pub talk_family: Option<i32>,
}


/// One timed caption page (TICKET-33d pagination): the golden capture
/// paginates captions PER SENTENCE, so a bound para displays a sequence of
/// pages, each during its absolute golden tick span
/// `[round(start·30)−396, round(end·30)−396]`. Gaps between pages (the
/// original's caption switches) display nothing. The heuristic fallback
/// path uses a single open-ended page (`end_tick = u64::MAX`) that displays
/// until `speak_stop` — the pre-33d lifecycle.
#[derive(Clone)]
pub struct CaptionPage {
    pub text: String,
    pub start_tick: u64,
    pub end_tick: u64,
}

/// A caption currently displayed: one speak op's page sequence (speech text
/// placeholder band until the glyph atlas lands — ticket 013).
pub struct Caption {
    pub char_id: i32,
    pub pages: Vec<CaptionPage>,
}

impl Caption {
    /// The page text on screen at `tick`, if any (first span containing it).
    pub fn page_at(&self, tick: u64) -> Option<&str> {
        self.pages
            .iter()
            .find(|p| p.start_tick <= tick && tick < p.end_tick)
            .map(|p| p.text.as_str())
    }
}

/// SLICE 33e ART RULE (asm-proven driver mechanism, TICKET-33e-RE —
/// supersedes the 33c instrument heuristic and its mood-latch):
///
/// Family (the pending state-op jobs DRIVE the family; see
/// [`PendingStateOp`] / [`pose_list_family`]):
///   * listening, never spoken            -> family 1 (16152/15152/20102).
///   * own speech, before its pose op fires -> family 1 (the neutral talk
///     idle: golden 16152 until ~997, 15152 until ~1172, 20152+20154 until
///     ~1671 — all three kids sit on family 1 until their op drains).
///   * own speech, after an op fired      -> talk_family (pose-list map).
///   * after the speech span              -> shot_pose (Susan's later
///     paras and everything after keep the shot-record pose: 15152/16252).
///
/// The 33c "first-para latch" (talk_family = mood at first render) is
/// REMOVED: it fired ~52 ticks early for Susan (15352 from ~1124 vs golden
/// ~1176) and flipped Gary at his para start (golden waits for `<< 4 6 1 >>`
/// at ~997). Mood NEVER drives art directly — it rides along with the
/// op-2 fire only.
///
/// Mirror / frame: bodies 15/16 (Susan/Gary) render frame 52 (the
/// pre-mirrored twins) the whole timeline; other rosters (Stella 20) start
/// unmirrored (frame 02) and flip at their own-speech span start
/// (`has_spoken`, set by `set_speak_state` — the op-7 speaker-focus
/// analog, golden ~1516→1537). No runtime flip: frames 51-99 are
/// pre-mirrored resources.
///
/// Head overlay: Stella (body 20) draws base_id+2 ({20}{1}{04} listening,
/// {20}{1}{54}/{20}{3}{54} mirrored) composited at the same top-left.
///
/// op-1 never appears here: it is RECORDED ONLY (`fn pose` stores a.pose)
/// and per 33e-RE NEVER becomes a job (op-1 is absent from every pending
/// route and from the seg52:0x16bb fire table).
///
/// TIMELINE (33d): playback ticks track the golden recording — speak spans
/// fire at ticks 1/969/1123/1537 via the durations.json LUT. The pose ops
/// fire at their 33e-RE-measured page boundaries (997/1061/1172/1372/1671),
/// so the whole rule is in golden space.
///
/// Returns (base sprite id, optional head-overlay id).
pub fn select_actor_art(
    lib: &ResourceLibrary,
    a: &mut StageActor,
) -> Option<(i16, Option<i16>)> {
    let family = if a.speaking {
        a.talk_family.unwrap_or(1)
    } else if a.has_spoken {
        a.shot_pose
    } else {
        1 // listening, never spoken
    };
    let mirrored = matches!(a.body, 15 | 16) || a.has_spoken;
    let frame: u32 = if mirrored { 52 } else { 2 };
    let base = Player::sprite_id(lib, a.body, family, frame)
        .or_else(|| Player::sprite_id(lib, a.body, 1, frame)) // family missing: listening art, same mirror
        .or_else(|| Player::sprite_id(lib, a.body, family, 2)) // mirror frame missing: unmirrored
        .or_else(|| Player::sprite_id(lib, a.body, 1, 2))?; // plain idle
    let overlay = if a.body == 20 {
        Player::sprite_id(lib, a.body, family, frame + 2)
    } else {
        None
    };
    Some((base, overlay))
}

pub struct Player<'a> {
    pub lib: &'a ResourceLibrary,
    pub pal: Palette256,
    pub font: Option<FontAtlas>,
    pub caption_color: u8,
    pub black_idx: u8,
    pub viewport_rows: (u32, u32),
    pub camera_rect: Option<(u32, u32, u32, u32)>,
    pub buffers: DoubleBuffer,
    pub layers: SceneLayers,
    pub spots: Option<SpotRegistry>,
    pub bg_id: Option<i16>,
    pub bg_override: bool,
    pub fg_overlay: Option<i16>,
    pub fg_scene_pos: Option<(i16, i16)>,
    pub bg: Option<Im08Image>,
    pub actors: Vec<StageActor>,
    pub caption: Option<Caption>,
    pub tick: u64,
    pub mix: Vec<i16>,
    pub events: Vec<(u64, String)>,
    /// Pending state ops (SLICE 33e) awaiting their measured fire tick.
    pub pending_state_ops: Vec<PendingStateOp>,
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
            layers: SceneLayers::new(STAGE_W, STAGE_H, 255),
            spots: None,
            bg_id: None,
            bg_override: false,
            fg_overlay: None,
            fg_scene_pos: None,
            bg: None,
            actors: Vec::new(),
            caption: None,
            tick: 0,
            mix: Vec::new(),
            events: Vec::new(),
            pending_state_ops: Vec::new(),
        }
    }

    /// Event log shared with play_hhi (renders `events` for the trace
    /// JSONL): every dispatched op appends with its tick.
    pub fn log(&mut self, msg: &str) {
        self.events.push((self.tick, msg.to_string()));
    }

    /// Im08 id for `{body}{pose}{frame}` = body×1000 + pose×100 + frame,
    /// present only when the resource exists (slice 33a grammar; frames
    /// 51-99 are the pre-mirrored twins of 01-49).
    fn sprite_id(lib: &ResourceLibrary, body: u32, pose: i32, frame: u32) -> Option<i16> {
        let pose = pose.clamp(0, 9) as u32;
        let frame = frame.clamp(1, 99) as u32;
        let id = body * 1000 + pose * 100 + frame;
        if lib.resource(b"Im08", id as i16).is_some() {
            Some(id as i16)
        } else {
            None
        }
    }

    /// Schedule a state op to fire at `fire_tick` (SLICE 33e): the golden
    /// walk computes the tick as the caption-page boundary measured for
    /// this op (play_hhi `measured_fire_page`); the drain in `step()`
    /// applies it once, mirroring the engine's armed-slot fire-once.
    pub fn schedule_state_op(&mut self, fire_tick: u64, kind: StateOpKind, char_id: i32, payload: i32) {
        self.pending_state_ops.push(PendingStateOp { fire_tick, kind, char_id, payload });
        self.log(&format!("state_op_arm {:?} {char_id} payload {payload} @ tick {fire_tick}", kind));
    }

    /// Apply one drained state op (33e-RE fire method seg52:0x16bb): the
    /// payload goes through the per-roster pose-list map; op-2 additionally
    /// records the mood. An unmapped payload changes nothing (the observed
    /// lists are the five measured pairs; see `pose_list_family`).
    fn fire_state_op(&mut self, op: PendingStateOp) {
        let fam = self
            .actors
            .iter()
            .find(|a| a.char_id == op.char_id)
            .and_then(|a| pose_list_family(a.body, op.payload));
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == op.char_id) {
            match op.kind {
                StateOpKind::Mood => {
                    a.mood = op.payload;
                }
                StateOpKind::Facing => {}
            }
            if let Some(f) = fam {
                a.talk_family = Some(f);
            }
        }
        self.log(&format!(
            "state_op_fire {:?} {} payload {} -> talk_family {:?}",
            op.kind, op.char_id, op.payload, fam
        ));
    }

    /// Advance the deterministic 30 Hz heartbeat by one tick.
    /// Order: pending state-op drain → mixdown pad.
    pub fn step(&mut self) {
        self.tick += 1;
        let tick = self.tick;

        // 1. Seg 1120 is the far-heap manager (hwh-host::heap), not a timer queue — no per-tick heartbeat (33r).

        // 2. Behavioral state ops: drain everything due at or before this
        // tick (33e armed-slot fire-once at the measured page boundary).
        let mut due: Vec<PendingStateOp> = Vec::new();
        self.pending_state_ops.retain(|p| {
            if p.fire_tick <= tick {
                due.push(*p);
                false
            } else {
                true
            }
        });
        for op in due {
            self.fire_state_op(op);
        }

        // 3. Pad the mixdown to the current tick's sample position.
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
        self.log(&format!("sound_play {id}"));
    }

    /// Set the scene background by Im08 id, refresh the spot registry and
    /// the fg overlay candidate (family+1).
    pub fn set_bg_id(&mut self, id: i16) {
        self.bg_id = Some(id);
        self.bg = self.lib.im08(b"Im08", id);
        // LoadSpotList: the background's spt# resource drives the spot registry.
        self.spots = self.lib.spots(id);
        // Foreground overlay = family+1 (601 for classroom 600) when present.
        // Its draw position = fg.anchor − bg.anchor (see fg_scene_pos doc).
        let fg = id + 1;
        self.fg_overlay = if self.lib.resource(b"Im08", fg).is_some() {
            Some(fg)
        } else {
            None
        };
        self.fg_scene_pos = match (&self.bg, self.fg_overlay) {
            (Some(bg), Some(_)) => self
                .lib
                .resource(b"Im08", fg)
                .and_then(|d| hwh_assets::im08::decode(d))
                .map(|spr| (spr.anchor_x - bg.anchor_x, spr.anchor_y - bg.anchor_y)),
            _ => None,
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
        let scene_at = SCENE_AT;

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
            self.layers.background.buffer.blit_frame(&cropped, scene_at, 502, 252);
            let _ = self.layers.background.dirty.add(
                0,
                Rect {
                    x: scene_at.0 as u32,
                    y: scene_at.1 as u32,
                    w: 502,
                    h: 252,
                },
            );
        }
        // Actors: recomp-side painter order (stable ascending by shot z;
        // the engine itself draws in 0x5648 ring insertion order — no
        // z-sort exists in the binary). NO SCALING, ever: the original
        // blit is pure translation — dest dims = sprite dims
        // (FUN_10f0_3e52, hh16_raw.c:33546-33571) and no StretchBlt exists
        // anywhere in the recovered draw path. User-verified against the
        // original software: actors are never resized; they move in 2D only.
        //
        // Camera transform: actors live in SCENE coordinates; when the
        // camera rect is set, map scene → viewport (POSITION only — the
        // engine has no actor scaling):
        //   stage_x = SCENE_AT.x + (x - cam.x0) * 502 / cam.w
        //   stage_y = SCENE_AT.y + (y - cam.y0) * 252 / cam.h
        // The sprite itself NEVER scales — engine law: dest dims = sprite
        // dims (FUN_10f0_3e52, pure translation) — so scale stays 1.0; the
        // 502/cam.w ratio moves the mapped point only.
        let cam = self.camera_rect.map(|(cx0, cy0, cx1, cy1)| {
            (cx0 as f32, cy0 as f32, (cx1 - cx0) as f32, (cy1 - cy0) as f32)
        });
        // SLICE 33c sprite selection: select_actor_art (above) — the
        // instrument-derived art rule, replacing the 33a probe knobs
        // (HWH_ACT_FR / HWH_ACT_SHOTPOSE, deleted).
        let mut order: Vec<usize> = (0..self.actors.len()).collect();
        order.sort_by_key(|i| self.actors[*i].z); // recomp-side painter model (stable ascending); the engine has NO z-sort — its draw order is the 0x5648 ring insertion order (hh16_raw.c:6820-6906)
        for (i, &ai) in order.iter().enumerate() {
            let debug_actors = std::env::var("HWH_DEBUG_ACTORS").is_ok();
            let (sel, acx, acy, char_id, body) = {
                let a = &mut self.actors[ai];
                if !a.visible {
                    continue;
                }
                let sel = select_actor_art(self.lib, a);
                if sel.is_none() && debug_actors {
                    eprintln!("tick {}: actor {} body {}: no idle sprite", self.tick, a.char_id, a.body);
                }
                (sel, a.x, a.y, a.char_id, a.body)
            };
            let Some((id, head_id)) = sel else { continue };
            if debug_actors && self.tick % 30 == 0 {
                eprintln!("tick {}: draw actor {} body {} art {} head {:?} at scene ({},{})", self.tick, char_id, body, id, head_id, acx, acy);
            }
            let Some(data) = self.lib.resource(b"Im08", id as i16) else { continue };
            let Some(spr) = hwh_assets::im08::decode(data) else { continue };
            // Masked draw (FUN_10f0_3e52): anchor = feet point; the anchor
            // is in scene coords, transformed by the camera when active.
            let k = ACTOR_K;
            let (ax, ay, scale) = match cam {
                Some((cx0, cy0, cw, ch)) => {
                    // Actor coords are SCENE coords (the PlaceAt chain
                    // FUN_10e8_11aa → FUN_1040_09ac → FUN_10a0_1884 passes
                    // x/y to the sprite layer untransformed — op fields =
                    // engine world = scene space, x from left, y from
                    // bottom). Map through the camera like the fg overlay:
                    //   stage = SCENE_AT + (scene - cam) * 502|252 / cam.w|h
                    // The mapped scene point is the PLACEMENT-law point
                    // record + K (law B below) — K rides the record
                    // through the same transform as in the None arm, it
                    // is not dropped when the camera is active. The
                    // sprite itself NEVER scales (see the block comment
                    // above — dest dims = sprite dims in FUN_10f0_3e52);
                    // scale stays 1.0.
                    let (px, py) = (acx + k.0, acy + k.1);
                    let sx = scene_at.0 as f32 + (px as f32 - cx0) * 502.0 / cw;
                    let scene_top = 250.0 - py as f32; // scene y from top
                    let sy = scene_at.1 as f32 + (scene_top - cy0) * 252.0 / ch;
                    (sx.round() as i32, sy.round() as i32, 1.0)
                }
                // SLICE 33f PLACEMENT LAW — SUPERSEDED by 33g (verbatim
                // anchor; K re-swept to (59,14) by 33j on v2). History: 33f
                // read the chain below as an anchor-CANCEL law and pinned K
                // to the sweep residual K=(−9,−5), later swept to K=(56,29),
                // then (59,29); 33g showed the engine consumes the anchor
                // VERBATIM (34.97 vs the 33f-era 35.06 — see law B below).
                // The asm chain itself remains true, every
                // link read from raw NE asm (ne3.py, fixup-resolved;
                // HH16.EXE seg 10f0/10c8):
                //   * loader FUN_10f0_1ca9 @1e6f: raw-anchor mode copies the
                //     header dword @+0 to cache[0x14..0x17] (cache[0x14]=w@+0,
                //     cache[0x16]=w@+2; zero/zero keeps the previous sprite's
                //     cache words); centered mode (flag 0x53&2, @1e3d) writes
                //     -w@+4/2 / -w@+6/2 instead. cache[0x0c]=w@+4, [0x10]=w@+6.
                //   * header fixup 10c8:164c: pure byteswap of the four BE
                //     words @+0/+2/+4/+6 — no reorder.
                //   * dest builder FUN_10f0_3e52: field@rect+0 = thing.x +
                //     cache[0x14], field@rect+2 = thing.y + cache[0x16];
                //     extents = cache[0xc]/[0x10] (or subrect 0x18/0x1a).
                //   * QD-Point y-first pairing (FUN_1110_0beb:
                //     rec+2=x=token+0x3b, rec+0=y; QD rect field order
                //     {top,left,bottom,right}): the NET ΔX=word@+2,
                //     ΔY=word@+0 — record memory = {y@+0, x@+2}.
                // blit_masked subtracts each sprite's own anchor internally,
                // so (ax,ay) below = record + K; the base blit and the head
                // overlay each re-add their OWN anchor (bx/by + head block),
                // which is exactly the per-sprite law (law B comment below).
                None => (acx + k.0, acy + k.1, 1.0)
            };
            let dw = ((spr.width as f32) * scale).round() as u32;
            let dh = ((spr.height as f32) * scale).round() as u32;
            // Placement law B (slice 33g, landed): the engine blit
            // (FUN_10f0_3e52) consumes the sprite anchor VERBATIM —
            // dest = viewobj_xy + cache[0x14]/[0x16] — so the net
            // top-left = record + K + per-sprite anchor. blit_masked
            // subtracts the anchor once internally, hence the 2*anchor
            // point; the head overlay below already follows the same
            // law (passes 2*head.anchor). Frozen goldendiff (v1-procedure):
            // 36.74 (anchor-cancel) → 35.06 MAE; v2 re-baseline 12.90.
            let (bx, by) = (ax + 2 * spr.anchor_x as i32, ay + 2 * spr.anchor_y as i32);
            self.layers.actor.buffer.blit_masked(&spr, (bx, by), dw.max(1), dh.max(1), SCENE_CLIP);
            // Head overlay (verdict d, Stella only): follows the same
            // per-sprite placement law as the base — net top-left =
            // record + K + head's OWN anchor (ax/ay below are record +
            // K, so pass ax + 2*head.anchor to cancel blit_masked's
            // internal subtraction at head.anchor). It coincides with
            // the base bitmap's top-left exactly when head.anchor ==
            // base.anchor — NOT generally. Measured on ACTORS4.RF
            // (/tmp/s37_anchor_table.json): 20154 (175,62) == 20152
            // (175,62) exactly, but 20104 (183,62) sits +6px right of
            // base 20102 (177,62) and 20354 (189,61) +9px right of base
            // 20352 (180,61); ΔY = 0 in all three pairs. So only the
            // 20152/20154 pair lands exactly on the base — the others
            // are offset by their anchor delta, per this law.
            if let Some(hid) = head_id {
                if let Some(hdata) = self.lib.resource(b"Im08", hid) {
                    if let Some(head) = hwh_assets::im08::decode(hdata) {
                        self.layers.actor.buffer.blit_masked(
                            &head,
                            (ax + 2 * head.anchor_x as i32, ay + 2 * head.anchor_y as i32),
                            head.width.max(1),
                            head.height.max(1),
                            SCENE_CLIP,
                        );
                    }
                }
            }
            // Dirty rect = the sprite's stage footprint (top-left (bx,by)
            // — slice 29e: the blit writes top-left now; no consumer of
            // dirty rects exists yet, so this is bookkeeping-only).
            let dx = bx.max(0);
            let dy = by.max(0);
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
            // HWH_FG_OFF=1 (slice 32c probe): skip the overlay entirely.
            if std::env::var("HWH_FG_OFF").is_err() {
                if let Some(data) = self.lib.resource(b"Im08", fg_id) {
                    if let Some(spr) = hwh_assets::im08::decode(data) {
                        let cam = self.camera_rect.map(|(cx0, cy0, cx1, cy1)| {
                            (cx0 as f32, cy0 as f32, (cx1 - cx0) as f32, (cy1 - cy0) as f32)
                        });
                        let (ax, ay, scale) = match cam {
                            Some((cx0, cy0, cw, ch)) => {
                                let sx = scene_at.0 as f32
                                    + (spr.anchor_x as f32 - cx0) * 502.0 / cw;
                                let sy = scene_at.1 as f32
                                    + (spr.anchor_y as f32 - cy0) * 252.0 / ch;
                                (sx.round() as i32, sy.round() as i32, 502.0 / cw)
                            }
                            // 1:1 like the actors (slice 13c: no camera exists;
                            // scene coords map straight into the viewport).
                            // Default = bg-relative gworld position (slice 32c,
                            // MAE 36.17 vs 40.74 anchor-as-position / 37.04 off).
                            None => match self.fg_scene_pos {
                                Some((px, py)) => (
                                    scene_at.0 + px as i32,
                                    scene_at.1 + py as i32,
                                    1.0,
                                ),
                                None => (
                                    scene_at.0 + spr.anchor_x as i32,
                                    scene_at.1 + spr.anchor_y as i32,
                                    1.0,
                                ),
                            },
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
                            SCENE_CLIP,
                        );
                    }
                }
            }
        }
        if let Some(cap) = &self.caption {
            if let Some(font) = &self.font {
                // 33d pagination: the page whose golden tick span contains
                // the CURRENT tick (a gap between pages draws nothing; the
                // fallback page's end = u64::MAX displays until speak_stop).
                if let Some(text) = cap.page_at(self.tick) {
                    // DECODED (slice 25, measured on the recording): captions
                    // are SINGLE CENTERED LINES — every caption's center sits
                    // at stage x=320 for its whole duration (widths 415-817
                    // video px, all one line; no marquee — the earlier
                    // 'scrolling' observation was caption-switch artifacts).
                    // Wrap only as an overflow guard past the stage margins.
                    let max_w = STAGE_W as i32 - 48;
                    let mut lines: Vec<String> = Vec::new();
                    let mut cur = String::new();
                    for word in text.split_whitespace() {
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
                    // Slice 33j LANDED (AMENDMENT 2): y0=311 puts the 10px
                    // font's caps ink at 314..326.5 — the s38 caption
                    // oracle band (caps 10 / desc 3, band 15 ⇒ y0≈311).
                    // v2 sweep 290..314 trough (12.90 @1689); the 33b
                    // y0=290 was fit on the v1 metric's aspect-stretched
                    // crop.
                    let y0: i32 = 311;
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

    /// Golden-paginated caption (TICKET-33d): a bound para's timed segment
    /// sequence. `pages` carry ABSOLUTE golden ticks; the first page's start
    /// is the para's speak onset and the last page's end is its stop — i.e.
    /// the per-actor speak state set here spans exactly first-segment start
    /// → last-segment end, which is what `select_actor_art` keys on.
    pub fn speak_pages(&mut self, char_id: i32, pages: &[CaptionPage]) {
        self.log(&format!(
            "speak_pages {char_id} {} page(s) [{:?}..{:?}]",
            pages.len(),
            pages.first().map(|p| p.start_tick),
            pages.last().map(|p| p.end_tick)
        ));
        self.caption = Some(Caption {
            char_id,
            pages: pages.to_vec(),
        });
        self.set_speak_state(char_id);
    }

    /// Per-actor speak state (slices 33c/33e): the art timeline keys on
    /// "this actor's own speech" — the mirror rule (`has_spoken`) and the
    /// op-driven talk family. Mirrors the caption lifecycle: set on the
    /// speak op's charId, cleared when the caption clears (speak_stop) or
    /// when the NEXT speak op fires.
    ///
    /// SLICE 33e: each new speak span also RESETS every actor's
    /// talk_family — the engine's scene-wide pose state is per-para (the
    /// fired op effect does not survive into the next para: golden reverts
    /// Gary's pointing 16352 to 16252 exactly when Susan's para starts at
    /// 1123). And the speaker's `has_spoken` flips HERE (not at first
    /// render): the op-7 speaker-focus analog — Stella's mirror flip
    /// (02→52) happens at her speech start (~1537), before any pose op.
    fn set_speak_state(&mut self, char_id: i32) {
        for a in &mut self.actors {
            let mine = a.char_id == char_id;
            a.speaking = mine;
            a.talk_family = None;
            if mine {
                a.first_para = !a.has_spoken;
                a.has_spoken = true;
            }
        }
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
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.mood = mood;
        }
        self.log(&format!("mood {char_id} {mood}"));
    }
    fn move_to(&mut self, char_id: i32, x: i32, y: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.x = x;
            a.y = y;
            a.visible = true;
        }
        self.log(&format!("move {char_id} {x} {y}"));
    }
    fn face(&mut self, char_id: i32, facing: i32) {
        self.log(&format!("face {char_id} {facing}"));
    }
    fn animate(&mut self, char_id: i32, dx: i32, dy: i32, mode: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.x += dx;
            a.y -= dy;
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
        for (slot, x, y, pose, mood, z) in hwh_logic::shot::shot_placements(fields) {
            if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == slot) {
                a.x = x;
                a.y = y;
                a.shot_pose = pose;
                a.mood = mood;
                a.pose = pose;
                a.z = z;
                a.visible = true;
                self.log(&format!("place slot {slot} at scene ({x},{y}) z={z}"));
            }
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
        self.log(&format!("speak_start {char_id} {text:?}"));
        self.caption = Some(Caption {
            char_id,
            pages: vec![CaptionPage {
                text: text.to_string(),
                start_tick: self.tick,
                end_tick: u64::MAX,
            }],
        });
        self.set_speak_state(char_id);
    }
    fn speak_stop(&mut self, char_id: i32) {
        self.caption = None;
        for a in &mut self.actors {
            a.speaking = false;
            a.first_para = false;
        }
        self.log(&format!("speak_stop {char_id}"));
    }
}

#[cfg(test)]
mod tests {
    use super::{Caption, CaptionPage};

    fn page(text: &str, start: u64, end: u64) -> CaptionPage {
        CaptionPage { text: text.to_string(), start_tick: start, end_tick: end }
    }

    #[test]
    fn caption_pages_show_only_inside_their_span() {
        let c = Caption { char_id: 5, pages: vec![page("a", 10, 20), page("b", 58, 91)] };
        assert_eq!(c.page_at(9), None, "before the first page: no caption");
        assert_eq!(c.page_at(10), Some("a"), "start tick inclusive");
        assert_eq!(c.page_at(19), Some("a"));
        assert_eq!(c.page_at(20), None, "end tick exclusive — inter-page gap draws nothing");
        assert_eq!(c.page_at(57), None);
        assert_eq!(c.page_at(90), Some("b"));
        assert_eq!(c.page_at(91), None);
    }

    #[test]
    fn open_ended_fallback_page_shows_until_speak_stop() {
        // The heuristic (unbound) path: one page with end = u64::MAX — the
        // pre-33d caption lifecycle.
        let c = Caption { char_id: 6, pages: vec![page("So Susan,", 969, u64::MAX)] };
        assert_eq!(c.page_at(969), Some("So Susan,"));
        assert_eq!(c.page_at(5000), Some("So Susan,"));
    }

    #[test]
    fn golden_spans_pick_the_right_page() {
        // Stella's para (durations.json segs 12–13, golden ticks): a real
        // caption switch gap between seg 12 and seg 13.
        let c = Caption {
            char_id: 10,
            pages: vec![
                page("I hate to say I told you so, but....", 1537, 1633),
                page("if you had worked a little harder in this class up until now,", 1671, 1781),
            ],
        };
        assert_eq!(c.page_at(1536), None);
        assert_eq!(c.page_at(1632), Some("I hate to say I told you so, but...."));
        assert_eq!(c.page_at(1670), None);
        assert_eq!(c.page_at(1671), Some("if you had worked a little harder in this class up until now,"));
    }
}