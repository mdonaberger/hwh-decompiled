// law: opcode dispatch v0 — the MAIN16 playback applier is UNLOCATED
// (HHI_FORMAT.md:249-266, readout 003 §2.7 NOT-grounded #5), so apply()
// implements the serializer-verified argument shapes of HHI_FORMAT.md §4
// (MAIN16.DLL 0x5561d + seg-11c0 scanf band, byte-exact per its 2026-10-09
// verification note) against the engine state, and drives the host frame.
//
// Per-op law:
//   18  scene change + stage records (decode via hwh_host::placement — the
//       shot header is the restage primitive; the short form `<< 18 68 0 >>`
//       clears the stage). Backdrop cel = scene_backdrop_cel ([VERIFY]
//       (scene+24)×10, frame-verified readout 006); scene 68 = no backdrop.
//   3   absolute move `slot x y` (raw signed stage pixels).
//   15  walk start `slot x y pose` (readout 002 §1/§2: (x,y) ABSOLUTE — the
//       glide's from-end; pose = the walk's POSE entry. The port's former
//       delta reading materialized (−122,−4) — mirrored, wrong side).
//   1   pose `slot pose`.  2 mood `charId moodId` [VERIFY doc grade].
//   4   facing `slot facing` (applier exists: Orient FUN_1110_09e4,
//       decomp/src/util/module_utility.cpp:1687-1690).
//   13  beat `n` — event only; no state change is derivable from the corpus.
//   16  visibility `slot state` (0 = invisible). v0 applies AT DISPATCH —
//       flagged [VERIFY]: the real engine applies at the para's speech
//       completion (FUN_1158_2daa +0x92, main16_raw.c:30228-30242).
//   19  actor state `slot state` (recorder FUN_1148_2dee).
//   5   sound cue → event.  7 speak → event (opens a para in the timeline).
//   9   title card → event.  17 word replacement → event [VERIFY].
//   8/12/14 + unknown ids → Opaque events, retained verbatim (never dropped;
//       census test pins the corpus counts).
//
// Unstaged-slot rule: actionset ops may name slots no op-18 staged (demo
// scene 20 stages only slot 6, then op 15/3/19/2 drive slot 3 — Matt
// entering offstage). The recorders validate staged/offstage per play
// (module_utility.cpp:1674-1676 "off-stage fatal strings"), so the walk
// materializes a default record at the op's own coordinates (op 3) or at
// (0,0) and keeps going rather than dropping the op.
#![allow(dead_code)]

use crate::cel_resolution::CelResolver;
use crate::state::EngineState;
use crate::timeline::{EventLog, Timeline, TimelineEvent};
use hwh_hhi::{Command, Segment};
use hwh_assets::Im08Image;
use hwh_host::{compose, ActorLayer, HeadlessHost};

/// Dispatch failure (never a panic; the walk reports and continues or
/// aborts per the caller's policy).
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum ApplyError {
    /// A decoded op had the wrong arg shape (the engine's own recorders
    /// validate and refuse — HHI_FORMAT.md §4 recorder note).
    Malformed { op: u8 },
    /// The host refused a rect (pool cap law, host.rs).
    RectCap(&'static str),
}

impl std::fmt::Display for ApplyError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            ApplyError::Malformed { op } => write!(f, "malformed args for op {}", op),
            ApplyError::RectCap(s) => write!(f, "{}", s),
        }
    }
}

fn num(args: &[String], i: usize) -> Option<i16> {
    args.get(i)?.parse().ok()
}

/// Apply one command at `tick` through the engine state, the cel resolver
/// and the host. Events are pushed to `events` in stamp order. Recomposes
/// the host frame after state-affecting ops (v0: full recompose; the
/// engine's incremental dirty rects are the P2 animation band). Timing
/// decisions live in `Timeline::stamp_for` — apply executes at the stamp
/// the walk computed.
pub fn apply(
    cmd: &Command,
    tick: u16,
    state: &mut EngineState,
    events: &mut EventLog,
    cels: &mut CelResolver,
    host: &mut HeadlessHost,
) -> Result<(), ApplyError> {
    state.last_tick = tick;
    state.applied += 1;
    match cmd.op {
        // ---- stage ops -------------------------------------------------
        18 => {
            let shot = hwh_host::shot_of(cmd).ok_or(ApplyError::Malformed { op: 18 })?;
            state.restage(&shot);
            recompose(state, cels, host);
            queue_stage_rect(host)?;
        }
        // ---- actionset ops ---------------------------------------------
        3 => {
            let (slot, x, y) = (
                num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 3 })?,
                num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 3 })?,
                num(&cmd.args, 2).ok_or(ApplyError::Malformed { op: 3 })?,
            );
            // The op-15→op-3 walk-in (readout 002 §1): a pending op-15 walk
            // start for THIS slot arms ONE glide `from = op-15 (x,y)
            // (ABSOLUTE)` → `to = (x,y)` across WALK_TICKS, starting at the
            // para window start − SPEECH_LEAD_TICKS (the line-arrival law:
            // golden glide [3615,3660) = P13 window 3675 − 60; the op-15's
            // own stamp is the fallback when no para window is open). The
            // walk materialization stores the UNSET facing marker in
            // field35 — the +50 arm is ON from materialization and no op-4
            // facing (0/1/2) ever equals it (readout 002 §2, `1050:1fd7`).
            // Without a pending walk start this stays the v0 absolute move.
            let pending = state.pending_walk.take().filter(|p| p.slot == slot);
            let glide = pending.map(|p| crate::state::Glide {
                slot,
                from: (p.x, p.y),
                to: (x, y),
                start: state
                    .para_window
                    .map(|(ws, _)| ws.wrapping_sub(crate::timeline::SPEECH_LEAD_TICKS))
                    .unwrap_or(p.stamp),
                ticks: crate::state::WALK_TICKS,
            });
            {
                let a = state.actor_mut(slot, (x, y));
                a.x = x;
                a.y = y;
                if pending.is_some() {
                    a.mat_facing = crate::state::WALK_MAT_FACING;
                }
            }
            if let Some(g) = glide {
                state.glides.retain(|g| g.slot != slot);
                state.glides.push(g);
            }
            recompose(state, cels, host);
            queue_actor_rect(host, x, y)?;
        }
        15 => {
            let (slot, x, y, pose) = (
                num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 15 })?,
                num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 15 })?,
                num(&cmd.args, 2).ok_or(ApplyError::Malformed { op: 15 })?,
                num(&cmd.args, 3).ok_or(ApplyError::Malformed { op: 15 })?,
            );
            // The op-15 walk start (readout 002 §1/§2): (x, y) is the
            // ABSOLUTE walk START and pose its POSE entry — the actor
            // materializes there (golden: Matt's ink onsets at the glide
            // start 3615, at (237,54)). The paired op-3 turns this into the
            // glide; a standalone op-15 (no op-3 before the next para
            // line) leaves a pending record and no glide.
            {
                let a = state.actor_mut(slot, (x, y));
                a.x = x;
                a.y = y;
                a.pose = pose;
            }
            state.pending_walk = Some(crate::state::PendingWalk {
                slot,
                x,
                y,
                pose,
                stamp: tick,
            });
            events.push(TimelineEvent::WalkStart { tick, slot, x, y, pose });
            recompose(state, cels, host);
            queue_actor_rect(host, x, y)?;
        }
        1 => {
            let slot = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 1 })?;
            let pose = num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 1 })?;
            // law: PoseSet FUN_1110_0a91 (module_utility.cpp:1691-1696):
            // member find, off-stage fatal, result record +6 = pose.
            let a = state.actor_mut(slot, (0, 0));
            a.pose = pose;
            recompose(state, cels, host);
        }
        2 => {
            let slot = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 2 })?;
            let mood = num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 2 })?;
            // law: MoodSet FUN_1110_0b3e (module_utility.cpp:1697-1702),
            // result record +8 = mood; arg naming [VERIFY] (HHI_FORMAT.md).
            // ARM LAW (readout 002 §1/§2): a same-class re-arm is DROPPED
            // while the slot is armed (`1160:0345-034a` via ArmStateOp
            // `1160:0324`) — the FIRST op-2 per line wins (P17's effective
            // mood = 18 not 1; P19's = 16 not 3). The armed set resets per
            // line (each op-7) and at restage.
            if state.line_armed_moods.insert(slot) {
                let a = state.actor_mut(slot, (0, 0));
                a.mood = mood;
            }
        }
        4 => {
            let slot = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 4 })?;
            let facing = num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 4 })?;
            // law: Orient FUN_1110_09e4 → `1120:1058` = SetField37(token,
            // orientation) + FULL COMPOSITE RESET (`1050:2248`) — facing 1
            // selects the +50 mirror family for the NEXT resolution
            // (readout 000 §1.3); facing 0/2 leave the family unchanged
            // for v1 [VERIFY beyond the Matt row]. The reset is why the
            // op recomposes (v0 stored the facing silently).
            let a = state.actor_mut(slot, (0, 0));
            a.facing = facing;
            recompose(state, cels, host);
        }
        13 => {
            let n = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 13 })?;
            events.push(TimelineEvent::Beat { tick, n });
        }
        16 => {
            let slot = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 16 })?;
            let vis = num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 16 })?;
            let a = state.actor_mut(slot, (0, 0));
            a.visible = vis != 0;
            recompose(state, cels, host);
        }
        19 => {
            let slot = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 19 })?;
            let st = num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 19 })?;
            let a = state.actor_mut(slot, (0, 0));
            a.state = st;
        }
        // ---- event ops --------------------------------------------------
        5 => {
            let id = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 5 })?;
            events.push(TimelineEvent::SoundCue { tick, sound_id: id });
        }
        7 => {
            let id = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 7 })?;
            // A new para line breaks the op-15/op-3 pairing (the walk-in is
            // a SAME-LINE pair, readout 002 §1) and re-arms the mood
            // slots (the engine's per-line arm set, first op-2 wins).
            state.pending_walk = None;
            state.line_armed_moods.clear();
            events.push(TimelineEvent::Speak { tick, char_id: id });
        }
        9 => {
            let style = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 9 })?;
            let alignment = num(&cmd.args, 2).ok_or(ApplyError::Malformed { op: 9 })?;
            let text_raw = cmd.args.get(1).cloned().ok_or(ApplyError::Malformed { op: 9 })?;
            // The title SURFACE (readout 002 §1, ticket 003): display text =
            // the unescaped token (HHI `\s`/`\0`/`\r` law), shown for the R3
            // hold window stamp..stamp+TITLE_HOLD_TICKS, drawn by compositor
            // stage 6 from the carved atlas. Styles 2/4 are metrically
            // identical in this corpus ([VERIFY] beyond {2,4}); alignment 0
            // = centered is the only observed value.
            let until = tick.wrapping_add(crate::timeline::TITLE_HOLD_TICKS);
            // The surface carries the DRAWABLE text: unescaped, with the
            // single-line law's invisible control chars (the `\r` prefix)
            // removed — they draw nothing and advance nothing.
            let display: String = hwh_hhi::unescape(&text_raw)
                .chars()
                .filter(|c| !c.is_control())
                .collect();
            state.title_active = Some((display, until));
            events.push(TimelineEvent::TitleCard { tick, style, text_raw, alignment });
            recompose(state, cels, host);
        }
        17 => {
            let surface_raw = cmd.args.first().cloned().ok_or(ApplyError::Malformed { op: 17 })?;
            let replacement_raw =
                cmd.args.get(1).cloned().ok_or(ApplyError::Malformed { op: 17 })?;
            events.push(TimelineEvent::WordReplace { tick, surface_raw, replacement_raw });
        }
        // ---- opaque passthrough (8/12/14 + anything else) ---------------
        op => {
            events.push(TimelineEvent::Opaque {
                tick,
                op,
                args: cmd.args.clone(),
            });
        }
    }
    Ok(())
}

/// Recompose the host frame from the engine state (v0 full recompose) —
/// the theater draw order (readout 000 §4): near-black canvas fill
/// (realized slot 241), opaque backdrop, actors by z, the scene dressing
/// IN FRONT of the actors, the five chrome strips around the stage.
/// No-backdrop scenes (68) compose over the fill; a missing dressing cel
/// keys no dressing (cel-exists law).
fn recompose(state: &EngineState, cels: &mut CelResolver, host: &mut HeadlessHost) {
    let frame = host.frame_mut();
    let backdrop = state.backdrop_cel.and_then(|cel| cels.scene_backdrop(cel));
    // Scene 68 / missing cel → no dressing: the near-black fill shows
    // (f00112 stage-area MAE 0.46, readout 000 §2).
    let dressing = state.dressing_cel.and_then(|cel| cels.scene_dressing(cel));
    // Text surfaces (readout 002, ticket 003): the op-9 title while its
    // hold window is open (wrap-aware: until > tick in 16-bit space), and
    // the op-5 caption page for the CURRENT tick from the frame-pinned
    // demo LUT — LUT only, never a derived page ([VERIFY] paging law,
    // captions module header). Between-window ticks draw no caption.
    let title = match &state.title_active {
        Some((text, until)) if wrap_after(*until, state.last_tick) => Some(text.clone()),
        _ => None,
    };
    let caption = crate::captions::page_at(state.last_tick).map(|text| hwh_host::CaptionLine {
        text: text.to_string(),
    });
    let text_layer = hwh_host::TextLayer {
        caption,
        title,
    };
    // Resolve actor cels first (ownership), then place through the law.
    // Drawn position: the armed glide's lerp when one is running for the
    // slot (the op-15/op-3 walk-in, readout 002 §1), else the stored
    // stage position. Cel selection: the POSE-variant law with the mood
    // re-select (first-op-2-per-line mood, readout 002 §2) and the +50
    // arm (`facing ≠ materialization facing`, `1050:1fd7`).
    let mut layers: Vec<(i16, i16, i32, i32, Im08Image)> = Vec::new(); // (z, slot, wx, wy, cel)
    for a in state.actors.values() {
        if !a.visible {
            continue;
        }
        let (gx, gy) = match state.glides.iter().find(|g| g.slot == a.slot) {
            Some(g) => g.position_at(state.last_tick),
            None => (a.x as i32, a.y as i32),
        };
        if let Some(resolved) = cels.actor_cel(a.slot, a.resolved_pose(), a.armed()) {
            let (ox, oy) = crate::cel_resolution::window_offset_of(&resolved);
            layers.push((a.z, a.slot, gx + ox, gy + oy, resolved.image));
            // THE MOUTH overlay (readout 000 §2 — the paramount law): the
            // armed speaker window + an OPEN word slot draws the band-30
            // viseme cel as an extra actor layer AFTER its body (same z →
            // the stable sort keeps them adjacent), BEFORE the dressing.
            // CLOSED draws nothing; the body NEVER flips to +50 for
            // speech (golden-falsified, readout §2.2).
            if let Some(m) = &state.mouth {
                if m.slot == a.slot && crate::mouth::mouth_open_at(m, state.last_tick) == Some(true)
                {
                    if let Some(mouth) =
                        cels.actor_mouth_cel(a.slot, a.resolved_pose(), a.armed())
                    {
                        let (mx, my) = crate::cel_resolution::window_offset_of(&mouth);
                        layers.push((a.z, a.slot, gx + mx, gy + my, mouth.image));
                    }
                }
            }
        }
        // No cel row (unmeasured design/pose): the actor is skipped this
        // recompose and the miss is visible in resolver stats — never a
        // panic (v0 keeps the op-18 pose passthrough; ticket 007).
    }
    let actors: Vec<ActorLayer> = layers
        .into_iter()
        .map(|(z, slot, wx, wy, image)| ActorLayer::new(slot, image, wx, wy, z))
        .collect();
    compose(
        frame,
        backdrop.as_ref(),
        &actors,
        dressing.as_ref().map(|d| (&d.image, d.offset)),
        cels.chrome.as_ref(),
        Some((
            &text_layer,
            cels.font.as_ref(),
        )),
    );
}

/// Wrap-aware "is `candidate` strictly after `base`" (16-bit tick space;
/// same rule as timeline::wrap_after — forward iff the wrapping distance is
/// in the lower half). Local copy so recompose needs no timeline state.
fn wrap_after(candidate: u16, base: u16) -> bool {
    candidate != base && candidate.wrapping_sub(base) < 0x8000
}

fn queue_stage_rect(host: &mut HeadlessHost) -> Result<(), ApplyError> {
    // v0: the whole stage is dirty after a restage (one rect; the engine's
    // finer-grained rects are the FUN_1120_1c90 band, P1 host already
    // carries the cap law).
    host.queue_rect(hwh_host::Rect::new(0, 0, 640, 455))
        .map_err(|_| ApplyError::RectCap(hwh_host::TOO_MANY_RECTS))
}

fn queue_actor_rect(host: &mut HeadlessHost, x: i16, _y: i16) -> Result<(), ApplyError> {
    // v0: one stage-sized rect per move (coarse but honest — the cap law
    // is exercised per time slice regardless of rect granularity).
    let _ = x;
    host.queue_rect(hwh_host::Rect::new(0, 0, 640, 455))
        .map_err(|_| ApplyError::RectCap(hwh_host::TOO_MANY_RECTS))
}

/// Walk statistics from [`walk_play`].
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct WalkStats {
    pub commands: usize,
    pub events: usize,
    pub first_tick: u16,
    pub last_tick: u16,
    pub ticks_monotonic: bool,
    pub scene: i16,
    pub actors_staged: usize,
    pub applied_ticks: Vec<u16>,
    /// R1' resolver-miss notes: the op 7s that carried no bindable para
    /// text (the timeline's honest gap report, `Timeline::take_notes`).
    pub para_unbound: Vec<String>,
}

/// Progress fired by [`walk_play`]: either an applied command at its stamp
/// (index = the applied-command ordinal) or a requested-surface frame
/// recomposed as-of `tick` between command stamps (the state the engine
/// would have had at that tick — the mouth/glide laws evaluate there).
#[derive(Debug, Clone)]
pub enum WalkProgress<'c> {
    Command { index: usize, tick: u16, cmd: &'c Command },
    Surface { tick: u16 },
}

/// Walk a parsed play's commands in chunk order through dispatch + the
/// timeline, pumping the host to each command's stamp AND to every tick in
/// `snapshot_ticks` (the walk's snapshot surface: recompose + progress at
/// each requested tick so the mouth/glide frames exist as-of their ticks —
/// the school rows and the speech windows enter G2.1 there, ticket 001).
/// `progress` fires for both [`WalkProgress`] kinds with the frame. Returns
/// the final stats.
///
/// The walk iterates chunk SEGMENTS (not a flattened command list): the
/// timeline is command-driven, but a text-bound op 7 needs the para text
/// that FOLLOWS it in the stream, so each chunk's op-7s are pre-attached
/// their para text ([`para_texts`]) and stamped through
/// `Timeline::stamp_for_speak` (R1'). Every other command goes through the
/// command-only `Timeline::stamp_for`. A bound op-7 also ARMS the speech
/// mouth (`state.mouth`, readout 000 §2) — the arm needs the attached text,
/// which only the walk has.
pub fn walk_play(
    play: &hwh_hhi::Play,
    cels: &mut CelResolver,
    host: &mut HeadlessHost,
    timeline: &mut Timeline,
    events: &mut EventLog,
    snapshot_ticks: &[u16],
    progress: &mut dyn FnMut(WalkProgress, &hwh_host::Framebuffer),
) -> Result<WalkStats, ApplyError> {
    let mut stats = WalkStats {
        first_tick: timeline.tick(),
        ..WalkStats::default()
    };
    let mut state = EngineState::new();
    let mut last: u16 = timeline.tick();
    let mut monotonic = true;
    let mut index = 0usize;
    // The requested surface, sorted ascending; `surface_pos` walks it. A
    // surface tick ≤ the cursor is consumed on sight (wrap-aware ordering:
    // the demo walk is monotonic, far from the u16 wrap).
    let mut surface: Vec<u16> = snapshot_ticks.to_vec();
    surface.sort_unstable();
    surface.dedup();
    let mut surface_pos = 0usize;
    let mut last_cmd: Option<&Command> = None;
    // Glides already given their start/mid/end probe ticks (ticket 001:
    // "snapshot the walk's start/mid/end ticks" — the armed walk-in's own
    // three probes go through the progress callback even off the 15-grid).
    let mut surfaced_glides: std::collections::HashSet<(i16, u16)> = Default::default();

    for chunk in play.chunks() {
        let attached = para_texts(chunk);
        for (si, seg) in chunk.segments.iter().enumerate() {
            let cmd = match seg {
                Segment::Command(cmd) => cmd,
                // Text spans belong to the surrounding para (already
                // attached to its op 7); they carry no stamp of their own.
                Segment::Text(_) => continue,
            };
            let tick = if cmd.op == 7 {
                timeline.stamp_for_speak(cmd, attached[si].as_deref())
            } else {
                timeline.stamp_for(cmd)
            };
            if tick < last {
                monotonic = false;
            }
            last = tick;
            timeline.advance_to(tick);
            // Snapshot-surface frames between the cursor and this command's
            // stamp: pump to the tick, recompose the state AS-OF it (the
            // caption/title/mouth/glide laws read state.last_tick), fire
            // progress. State-affecting commands have not applied yet —
            // this is the state the previous command left.
            while surface_pos < surface.len() && surface[surface_pos] <= tick {
                let s = surface[surface_pos];
                surface_pos += 1;
                if s == tick && last_cmd.is_none() {
                    // The very first command's own stamp is reported by its
                    // Command progress below; an empty-state Surface frame
                    // would duplicate it.
                    continue;
                }
                let delta = s.wrapping_sub(host.now_tick()) as u32;
                host.pump_mut().run(delta);
                state.last_tick = s;
                recompose(&state, cels, host);
                progress(WalkProgress::Surface { tick: s }, host.frame());
            }
            // pump the host up to the stamp (integer ticks; u16 wrap law)
            let delta = tick.wrapping_sub(host.now_tick());
            host.pump_mut().run(delta as u32);
            apply(cmd, tick, &mut state, events, cels, host)?;
            // A text-bound op 7 arms the speech mouth for its para window
            // (readout 000 §2 — the arm needs the attached text) and opens
            // the line's para window in the state (readout 002 §1 — the
            // walk-in's glide start = window start − SPEECH_LEAD_TICKS).
            // The engine redraws the composite when speech opens (the mouth
            // opens at the window's first word slot). An unbound op-7
            // closes the window (the beat para is no walk context).
            if cmd.op == 7 {
                state.line_armed_moods.clear();
                let bound = attached
                    .get(si)
                    .and_then(|t| t.as_deref())
                    .and_then(crate::paras::para_window);
                match bound {
                    Some(w) => {
                        let slot = num(&cmd.args, 0).unwrap_or(0);
                        state.para_window = Some((w.start, w.end));
                        state.mouth = Some(crate::state::MouthArm {
                            slot,
                            start: w.start,
                            end: w.end,
                        });
                        recompose(&state, cels, host);
                    }
                    None => state.para_window = None,
                }
            }
            // one WM_TIMER drain per applied slice (the FUN_1098_015b body)
            host.tick_once();
            // A freshly armed glide contributes its start/mid/end probe
            // ticks to the surface ahead of the cursor (the walk-in's own
            // evidence frames; ticks already consumed or present are kept).
            for g in &state.glides {
                if surfaced_glides.insert((g.slot, g.start)) {
                    let mid = g.start.wrapping_add(g.ticks / 2);
                    let end = g.start.wrapping_add(g.ticks);
                    for t in [g.start, mid, end] {
                        if let Err(pos) = surface.binary_search(&t) {
                            if pos >= surface_pos {
                                surface.insert(pos, t);
                            }
                        }
                    }
                }
            }
            progress(
                WalkProgress::Command { index, tick, cmd },
                host.frame(),
            );
            last_cmd = Some(cmd);
            stats.applied_ticks.push(tick);
            index += 1;
        }
    }
    stats.commands = state.applied;
    stats.events = events.len();
    stats.last_tick = last;
    stats.ticks_monotonic = monotonic;
    stats.scene = state.scene;
    stats.actors_staged = state.actors.len();
    stats.para_unbound = timeline.take_notes();
    Ok(stats)
}

/// Attach to each op 7 the text of the para it opens: the Text spans (plus
/// the op-17 SURFACE words, which render inline — readout 004 §1, 18/18
/// identity with durations.json) from the op 7 up to the next para
/// boundary (op 7/9/18 or chunk end). Sounds, poses, moods, moves and
/// visibility ops ride INSIDE the para (corpus-normal:
/// `<< 7 2 >>Bye! << 5 821 >>Gary, you still there?…`). Returns one entry
/// per segment index (`None` off-op-7).
fn para_texts(chunk: &hwh_hhi::Chunk) -> Vec<Option<String>> {
    let mut out: Vec<Option<String>> = Vec::with_capacity(chunk.segments.len());
    for (i, seg) in chunk.segments.iter().enumerate() {
        if !matches!(seg, Segment::Command(c) if c.op == 7) {
            out.push(None);
            continue;
        }
        let mut text = String::new();
        for seg in &chunk.segments[i + 1..] {
            match seg {
                Segment::Text(bytes) => text.push_str(&String::from_utf8_lossy(bytes)),
                Segment::Command(c) => match c.op {
                    // Para boundary: the next para / a stage cut / a title.
                    7 | 9 | 18 => break,
                    // op-17 surface word renders inline at the command
                    // position (display law: unescape, control chars draw
                    // nothing — same filter as the title surface).
                    17 => {
                        if let Some(surface) = c.args.first() {
                            let spoken: String = hwh_hhi::unescape(surface)
                                .chars()
                                .filter(|c| !c.is_control())
                                .collect();
                            text.push_str(&spoken);
                        }
                    }
                    // Mid-para riders: sounds/poses/moods/moves/visibility.
                    _ => {}
                },
            }
        }
        out.push(Some(text));
    }
    out
}
