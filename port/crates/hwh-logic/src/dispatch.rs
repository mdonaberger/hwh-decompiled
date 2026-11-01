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
//   15  delta move `slot dx dy mode` (16-bit wrapping position arithmetic —
//       behavior per PLAN.md:285; `mode` recorded as an event, its
//       enter-from-offstage meaning is display text, HHI_FORMAT.md §4).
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
            let a = state.actor_mut(slot, (x, y));
            a.x = x;
            a.y = y;
            recompose(state, cels, host);
            queue_actor_rect(host, x, y)?;
        }
        15 => {
            let (slot, dx, dy, mode) = (
                num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 15 })?,
                num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 15 })?,
                num(&cmd.args, 2).ok_or(ApplyError::Malformed { op: 15 })?,
                num(&cmd.args, 3).ok_or(ApplyError::Malformed { op: 15 })?,
            );
            // Unstaged slot: the delta needs a start; (0,0) is the v0
            // materialization point ([VERIFY] — corpus shows the op drives
            // unstaged slots; the absolute op 3 that follows in demo pins
            // the end position either way).
            let (x0, y0) = match state.actors.get(&slot) {
                Some(a) => (a.x, a.y),
                None => (0, 0),
            };
            {
                let a = state.actor_mut(slot, (x0, y0));
                a.x = x0.wrapping_add(dx);
                a.y = y0.wrapping_add(dy);
            }
            events.push(TimelineEvent::MoveMode { tick, slot, dx, dy, mode });
            recompose(state, cels, host);
            queue_actor_rect(host, x0.wrapping_add(dx), y0.wrapping_add(dy))?;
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
            let a = state.actor_mut(slot, (0, 0));
            a.mood = mood;
        }
        4 => {
            let slot = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 4 })?;
            let facing = num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 4 })?;
            let a = state.actor_mut(slot, (0, 0));
            a.facing = facing;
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
    let mut layers: Vec<(i16, i16, i32, i32, Im08Image)> = Vec::new(); // (z, slot, wx, wy, cel)
    for a in state.actors.values() {
        if !a.visible {
            continue;
        }
        if let Some(resolved) = cels.actor_cel(a.slot, a.pose) {
            let (ox, oy) = crate::cel_resolution::window_offset_of(&resolved);
            layers.push((
                a.z,
                a.slot,
                a.x as i32 + ox,
                a.y as i32 + oy,
                resolved.image,
            ));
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

/// Walk a parsed play's commands in chunk order through dispatch + the
/// timeline, pumping the host to each command's stamp. `progress` fires
/// after each applied command with (index, tick, command, frame) — the
/// headless player snapshots shot boundaries there. Returns the final
/// stats.
///
/// The walk iterates chunk SEGMENTS (not a flattened command list): the
/// timeline is command-driven, but a text-bound op 7 needs the para text
/// that FOLLOWS it in the stream, so each chunk's op-7s are pre-attached
/// their para text ([`para_texts`]) and stamped through
/// `Timeline::stamp_for_speak` (R1'). Every other command goes through the
/// command-only `Timeline::stamp_for`.
pub fn walk_play(
    play: &hwh_hhi::Play,
    cels: &mut CelResolver,
    host: &mut HeadlessHost,
    timeline: &mut Timeline,
    events: &mut EventLog,
    progress: &mut dyn FnMut(usize, u16, &Command, &hwh_host::Framebuffer),
) -> Result<WalkStats, ApplyError> {
    let mut stats = WalkStats {
        first_tick: timeline.tick(),
        ..WalkStats::default()
    };
    let mut state = EngineState::new();
    let mut last: u16 = timeline.tick();
    let mut monotonic = true;
    let mut index = 0usize;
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
            // pump the host up to the stamp (integer ticks; u16 wrap law)
            let delta = tick.wrapping_sub(host.now_tick());
            host.pump_mut().run(delta as u32);
            apply(cmd, tick, &mut state, events, cels, host)?;
            // one WM_TIMER drain per applied slice (the FUN_1098_015b body)
            host.tick_once();
            progress(index, tick, cmd, host.frame());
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
