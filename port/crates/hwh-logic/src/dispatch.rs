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
//   1   play action `charId n` (readout 000 §5 — the doc name "set_pose"
//       is a serializer label; the arg is the 1-based index into the
//       design's ACTN list): arms the action's DECODED script — the
//       CYCLING frame queue + the END law's Δ (`CelResolver::action_script`).
//       The draw cycles the queue at 6 ticks per SetCel
//       (state::action_frame_cel; golden 005 2fps f50-53 — the L4
//       correction) and the {design}003/004 legs underlay draws beneath
//       it by the +50 arm (`1050:12af-12d7`). The action clears on the
//       next state op for the char (2/4/16/19) and EXPIRES at
//       fire + total_ticks, restoring the fire-time stance (the
//       module-header END/RESTORE law; the surface arms sweep it
//       pre-recompose).
//   2   mood `charId moodId` [VERIFY doc grade]; also CLEARS the action.
//   4   facing `slot facing` (applier exists: Orient FUN_1110_09e4,
//       decomp/src/util/module_utility.cpp:1687-1690); also CLEARS.
//   13  beat `n` — event only; no state change is derivable from the corpus
//       (arg always 1 in corpus; semantics [VERIFY]).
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
            // The recomp shot stage-fill law (`player.rs::stage_fill`):
            // armed by shot() when a REAL feature's SCNE record is absent
            // from the RF corpus (feature 67 → absent SCNE 91 — the 005
            // gray interlude, ticks 2781..3921). The explicit `<<18 68 0>>`
            // stage clear (SCNE 92 never exists BY DESIGN) stays BLACK.
            state.stage_fill_gray = shot.scene_id != 68 && !cels.scne_exists(shot.scene_id + 24);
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
            // LAW #7 — THE MOVE TWEEN (MAIN16 stepper `1178:0624`, tickets/016
            // §33i/§33k, WALK_STEPPER_SPEC.md §6): EVERY op-3 moves through
            // the walk stepper — N = trunc(dist/speed) steps, one per tick,
            // `x_i = x0 + (x1−x0)·i/N` (C truncation, endpoint exact,
            // LINEAR). The op-15→op-3 walk-in (readout 002 §1) arms the
            // glide `from = op-15 (x,y) (ABSOLUTE)` at the walk line's
            // ARRIVAL (the op-15's stamp — golden walk-in shape); a LONE
            // op-3 (no op-15 — the owner's side-by-side: Susan's
            // (326,30)→(247,9) tweens, N=10) arms the same stepper from the
            // actor's DRAWN position (a live glide's current step, else the
            // stored stage position). The former WALK_TICKS=45 was a fitted
            // constant for the op-15 pair window — the stepper law
            // supersedes it (demo walk-in N=15, golden glide start 3615
            // unchanged; the walk-in LEAD pacing lives in
            // timeline::WALK_LEAD_TICKS, untouched). The walk
            // materialization stores the UNSET facing marker in field35 —
            // the +50 arm is ON from materialization and no op-4 facing
            // (0/1/2) ever equals it (readout 002 §2, `1050:1fd7`).
            let entering = state.actors.get(&slot).is_none_or(|a| !a.visible);
            let pending = state.pending_walk.take().filter(|p| p.slot == slot);
            let (from, start) = match &pending {
                Some(p) => ((p.x, p.y), p.stamp),
                None => {
                    let drawn = state
                        .glides
                        .iter()
                        .find(|g| g.slot == slot)
                        .map(|g| g.position_at(tick))
                        .or_else(|| {
                            state.actors.get(&slot).map(|a| (a.x as i32, a.y as i32))
                        })
                        .unwrap_or((x as i32, y as i32));
                    ((drawn.0 as i16, drawn.1 as i16), tick)
                }
            };
            // THE WALK-V2 SCHEDULER (REMEASURE-WAVES — recomp
            // `WalkDriver::arm` play_hhi.rs:1613-1688 + `walk_instant`
            // :1774-1800): a tabled window arms with the measured release
            // pin (deferred), the §1 bank, the dispatch-anchored
            // pre-advance skip = floor((dispatch−release)/2) capped at N,
            // and the profile's τ=2 half rate; a tabled window whose
            // measured translation has fully elapsed by dispatch
            // (release + 2N ≤ dispatch) collapses to the instant delta.
            // Within a tabled profile an untabled walk NEVER collapses —
            // it spreads dispatch-anchored at the half rate (spec §3).
            // The FROZEN profile (every play but jjfood/philned — and the
            // test binaries) keeps the exact v1 shape: hold 0, no skip,
            // no bank, one step per tick.
            let n = crate::state::stepper_ticks(from, (x, y));
            let profile = state.walk_profile;
            let dispatch = u64::from(tick);
            let (hold, skip, pace2, bank, collapsed) = if profile.is_frozen() || n == 0 {
                (0u16, 0u16, false, &[] as &[i16], false)
            } else {
                let body = state
                    .actors
                    .get(&slot)
                    .map(|a| a.design)
                    .or_else(|| state.cast.get(&slot).copied())
                    .unwrap_or(0);
                match profile.move_for(body, dispatch) {
                    Some(m) => {
                        let skip = if m.release < dispatch {
                            ((dispatch - m.release) / 2).min(u64::from(n)) as u16
                        } else {
                            0
                        };
                        let collapsed = m.release + 2 * u64::from(n) <= dispatch;
                        let hold = if m.release > dispatch {
                            (m.release as u16).wrapping_sub(start)
                        } else {
                            0
                        };
                        (hold, skip, !collapsed, m.bank, collapsed)
                    }
                    // An untabled dispatch within a tabled profile: the
                    // PORT ADAPTATION (REMEASURE-WAVES) — the recomp
                    // spreads these dispatch-anchored at the profile τ=2
                    // (`walk_instant` play_hhi.rs:1791-1799) under ITS
                    // invariant that every traced jjfood/philned dispatch
                    // is tabled ("every traced dispatch MUST be tabled",
                    // recomp `move_for` doc walk.rs:395-401). The port's
                    // walk-in stamps arrive earlier than the census keys
                    // (the exact-bound sequential-arrival law — e.g.
                    // JJ's entrance dispatches at 451, not 675), so the
                    // port's untabled walks are its measured-validated
                    // v1 staging: byte-exact v1 shape, no half rate, no
                    // collapse.
                    None => (0, 0, false, &[] as &[i16], false),
                }
            };
            let glide = crate::state::Glide {
                slot,
                from,
                to: (x, y),
                start,
                // v2: `ticks` carries hold + 2·(N−skip) — the half-rate
                // schedule length (the step interpolation derives the full
                // N inside [`crate::state::Glide::position_at`]). The
                // collapse instant-lands (`ticks = 0`, the v1 law).
                ticks: if collapsed {
                    0
                } else if pace2 {
                    hold + 2 * (n - skip)
                } else {
                    n
                },
                // W46-RINGPRIM: a paired op-15 carries its own entering
                // state (the walk-in joined from offstage); a lone op-3
                // keys the actor's state at THIS dispatch.
                entered: pending.as_ref().map_or(entering, |p| p.entered),
                hold,
                skip,
                pace2: pace2 && !collapsed,
            };
            // The §1 bank pacer arms with its walk (recomp `arm()`
            // :1644-1687: the bank, pace from the tick AFTER the dispatch,
            // the deferred art stop = the release pin). A re-target
            // replaces the slot's pacer (the recomp's slot field reset).
            state.walk_banks.retain(|b| b.slot != slot);
            if pace2 && !collapsed && !bank.is_empty() {
                let deferred = hold > 0;
                state.walk_banks.push(crate::state::WalkBank {
                    slot,
                    bank,
                    pace_next: tick.wrapping_add(1),
                    pace_ix: 0,
                    paced: false,
                    cleared: false,
                    deferred,
                    art_stop: if deferred { start.wrapping_add(hold) } else { u16::MAX },
                });
            }
            {
                let a = state.actor_mut(slot, (x, y));
                a.x = x;
                a.y = y;
                if pending.is_some() {
                    a.mat_facing = crate::state::WALK_MAT_FACING;
                }
            }
            // W43-RING: an op-3 place of an offstage actor CREATES the
            // thing (demo school: "Matt enters by explicit move",
            // recomp `move_to` :2750-2761) — tail-append, TOP first. The
            // op-3 place itself is NOT a restage event (w46-ringprim:
            // the ring order only changes at boundary-crossing entrance
            // completions — the glide's end drain).
            if entering {
                state.ring_enter(slot);
            }
            state.glides.retain(|g| g.slot != slot);
            state.glides.push(glide);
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
            let entering = state.actors.get(&slot).is_none_or(|a| !a.visible);
            {
                let a = state.actor_mut(slot, (x, y));
                a.x = x;
                a.y = y;
                a.pose = pose;
            }
            // W43-RING: the walk-in's materialization is the thing's
            // creation for an offstage/absent actor (recomp `abspos`
            // :1085-1099 — the first land of a walk-in) — tail-append,
            // TOP until the next restage (SPEC §1.5/§6.2).
            if entering {
                state.ring_enter(slot);
            }
            state.pending_walk = Some(crate::state::PendingWalk {
                slot,
                x,
                y,
                pose,
                stamp: tick,
                entered: entering,
            });
            events.push(TimelineEvent::WalkStart { tick, slot, x, y, pose });
            recompose(state, cels, host);
            queue_actor_rect(host, x, y)?;
        }
        1 => {
            let slot = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 1 })?;
            let action = num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 1 })?;
            // law: HHI op 1 = play action (readout 000 §5 — the doc name
            // "set_pose" is a serializer label; 49 corpus instances, args
            // 1-9 exceeding the 4-row POSE tables). The actor's action
            // state = the design's action `n` DECODED script — the CYCLING
            // frame queue + the END law's Δ (`CelResolver::action_script`;
            // the ACTN table, read once at resolver load; remap
            // `1070:1b5b`). The draw cycles the queue at 6 ticks per
            // SetCel (state::action_frame_cel — the module-header CYCLING
            // DRAW LAW; golden 005 2fps f50-53). A new op-1 REPLACES the
            // active action.
            // [VERIFY] arg mapping (1-based ascending-id list vs the ACTR
            // count field, readout §7 #1); the design is the actor's stored
            // ACTR row (the RF-driven design law — resolve_design at cast
            // load).
            let a = state.actor_mut(slot, (0, 0));
            let design = a.design;
            if let Some(script) = cels.action_script(design, action) {
                // THE SND SCHEDULE (scout-iaction-sfx): each snd sounds
                // at fire + its queue offset — the walk loop places the
                // SoundCues through the strict queue (apply has no
                // timeline; the events carry them).
                a.action = Some(crate::state::ActiveAction {
                    frames: script.frames,
                    total_ticks: script.total_ticks,
                    snds: script.snds.clone(),
                });
            } // a miss stays recorded in cels.action_misses
            events.push(TimelineEvent::ActionPlay { tick, char_id: slot, action });
            // (scout-iaction-sfx) the snd schedule rides AFTER the play
            // event — the walk's queue placement consumes both.
            if let Some(a) = state.actors.get(&slot) {
                if let Some(act) = &a.action {
                    for (off, id) in &act.snds {
                        events.push(TimelineEvent::ActionSnd {
                            tick: tick.wrapping_add(*off as u16),
                            sound_id: *id as i16,
                        });
                    }
                }
            }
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
            // ACTION-CLEAR law (readout 000 §3.3, ticket 001): a state op
            // for the char clears the active action — the op's ARRIVAL
            // clears even when the mood VALUE is dropped by the arm law.
            // THE SAME-TICK CLEAR LAW (scout-gusdiff §d): when the op
            // actually cleared a LIVE action it must RECOMPOSE in the same
            // tick — an op-1 armed at this stamp leaves its first action
            // frame in the host buffer, and the engine never shows it
            // (ActionSequence::runStage executes the whole sequence before
            // the runner's first timed SetCel post, `1178:0501-0519`; an
            // armed-then-cleared-within-one-tick action is disarmed before
            // its first visible frame — golden Dr X f268-271, zero body
            // changes after the op-2). Without the recompose the stale
            // action frame IS the tick's video write (bioclass 1157 /
            // 2072 / 3920 / 4387). A cleared-nothing op-2 keeps the v0
            // silence (the mood value lands on the next recompose — the
            // golden f077→f079 eye swap, one tick later, unchanged).
            // 33e FIRE LAW (PARITY-7): a page-bound para line's op-2
            // arms into the state-op drain and its mood VALUE lands at
            // the caption-boundary fire (the recomp
            // `arm_state_op`/`fire_state_op` — the armed-slot fire-once,
            // FUN_1158_02ea's drain pass). Unbound lines keep the landed
            // immediate mood write.
            let cleared = state.actor_mut(slot, (0, 0)).action.take().is_some();
            let armed = state.line_armed_moods.insert(slot);
            if let Some(fire) = armed
                .then(|| state.take_scheduled_fire(2, slot))
                .flatten()
            {
                state.enqueue_state_op(crate::state::PendingStateOp {
                    fire_tick: fire,
                    op: 2,
                    slot,
                    payload: mood,
                });
            } else if armed {
                let a = state.actor_mut(slot, (0, 0));
                a.mood = mood;
                // The immediate mood = the newer command: the pose-family
                // binding commits the PERSISTENT form (recomp `player::
                // mood` :2714-2743 — the measured applier law; unmapped
                // payloads change nothing).
                let fam = (state.corpus_v100)
                    .then(|| {
                        state.actors.get(&slot).and_then(|a| {
                            crate::state_ops::family_binding(a.design, i32::from(mood))
                        })
                    })
                    .flatten();
                if let (Some(f), Some(a)) = (
                    fam,
                    state.actors.get_mut(&slot),
                ) {
                    let frame = crate::state_ops::op_commit_frame(
                        a.design,
                        f,
                        state.last_tick,
                    )
                    .unwrap_or(2);
                    a.pose_commit = Some((f, frame));
                }
            }
            if cleared {
                recompose(state, cels, host);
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
            // 33e FIRE LAW (PARITY-7): a page-bound para line's op-4 is a
            // POSE in disguise (the legacy parser misnomer) — it arms into
            // the state-op drain; its facing write lands at the caption-
            // boundary fire (the recomp fires the Facing arm at the
            // measured page). Unbound lines keep the landed immediate law
            // and commit the pose family in the PERSISTENT form (the
            // recomp silent-para `commit_slot_pose` :1289-1313 — the
            // jjfood park: structurally unfireable by the armed
            // machinery). Payload 0 = the neutral para-clear marker,
            // ART-INVISIBLE (the pose list is 1-based — the recomp
            // `commit_slot_pose` guard) as a commit; the facing write
            // keeps its landed semantics.
            if let Some(fire) = state.take_scheduled_fire(4, slot) {
                // The op's ARRIVAL still clears the live action (the
                // landed state-op clear law, ticket 001) — the recompose
                // below covers both the clear and the arm.
                state.actor_mut(slot, (0, 0)).action.take();
                state.enqueue_state_op(crate::state::PendingStateOp {
                    fire_tick: fire,
                    op: 4,
                    slot,
                    payload: facing,
                });
                recompose(state, cels, host);
            } else {
                let a = state.actor_mut(slot, (0, 0));
                a.facing = facing;
                a.action = None; // state op clears the action (ticket 001)
                // The W42 census fam rides the op-4 arrival too (the
                // recomp `commit_slot_pose` :1295 — the write precedes the
                // payload-0 guard; every op-4 feeds the selector).
                a.mouth_fam = Some(facing.saturating_add(1).clamp(1, 4) as u8);
                // The silent-para pose-family commit (the recomp
                // `commit_slot_pose`): the fired machinery structurally
                // cannot reach this line, so the commit is the PERSISTENT
                // form; payload 0 never commits (the pose list is 1-based).
                if facing != 0 && state.corpus_v100 {
                    let fam = state.actors.get(&slot).and_then(|a| {
                        crate::state_ops::family_binding(a.design, i32::from(facing))
                    });
                    if let (Some(f), Some(a)) = (fam, state.actors.get_mut(&slot)) {
                        let frame = crate::state_ops::op_commit_frame(
                            a.design,
                            f,
                            state.last_tick,
                        )
                        .unwrap_or(2);
                        a.pose_commit = Some((f, frame));
                    }
                }
                recompose(state, cels, host);
            }
        }
        13 => {
            let n = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 13 })?;
            events.push(TimelineEvent::Beat { tick, n });
        }
        16 => {
            let slot = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 16 })?;
            let vis = num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 16 })?;
            // W43-RING: a re-show creates the thing at the TAIL (TOP) —
            // the recomp visibility drain's entering case
            // (host_player.rs:1516-1535; [INFERENCE per SPEC §1.5 — the
            // corpus carries only hide events]).
            let entering = vis != 0 && state.actors.get(&slot).is_none_or(|a| !a.visible);
            let a = state.actor_mut(slot, (0, 0));
            a.visible = vis != 0;
            a.action = None; // exit/visibility clears the action (ticket 001)
            if entering {
                state.ring_enter(slot);
            }
            recompose(state, cels, host);
        }
        12 => {
            let slot = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 12 })?;
            let st = num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 12 })?;
            // wave-21 facing law (recomp `slot_state` :3035-3053):
            // `<< 12 slot state >>` is an ABSOLUTE STAGE FACING — state 1
            // = face RIGHT, 2 = face LEFT. The latch is RECORDED here at
            // dispatch (with the dispatch tick); it renders only when
            // promoted (the first speech stop/start strictly after this
            // tick — the strict `<` — or the walk-end restage). No
            // immediate art effect. The old opaque passthrough read is
            // gone: the corpus op-12 rosters (jjfood/philned) stage the
            // latch, and v110 plays carry zero op-12 records (the
            // passthrough event still rides for the observability law).
            let a = state.actor_mut(slot, (0, 0));
            a.op12_facing = Some(st == 1);
            a.op12_at = tick;
            events.push(TimelineEvent::Opaque {
                tick,
                op: 12,
                args: cmd.args.clone(),
            });
        }
        19 => {
            let slot = num(&cmd.args, 0).ok_or(ApplyError::Malformed { op: 19 })?;
            let st = num(&cmd.args, 1).ok_or(ApplyError::Malformed { op: 19 })?;
            let cleared = {
                let a = state.actor_mut(slot, (0, 0));
                a.state = st;
                a.action.take().is_some()
            };
            // THE SAME-TICK CLEAR LAW (scout-gusdiff §d — see op 2): a
            // cleared live action recomposes in the op's own tick, so the
            // op-1's stale action frame never reaches the video write
            // (bioclass 3920 = Gus `<<1 1 9>><<2 1 4>>`-class pairs).
            if cleared {
                recompose(state, cels, host);
            }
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
            // The title SURFACE (readout 002 §1, ticket 003 + scout-fseriallaws
            // LAW #1): display text = the unescaped token (HHI
            // `\s`/`\0`/`\r` law). THE TITLE'S LIFETIME IS ITS LINE'S: the
            // overlay is visible from its stamp until the executor advances
            // past its line — the next line unit's arrival (the title
            // line's `LineRec.completion`, bound by the walk at close_line
            // below). Corpus anchors: demo T2 at 3240 = the next line's
            // arrival (golden title2 3180..3240 EXACT — the "cleared at
            // the restage" and "cleared at the next line's arrival"
            // readings coincide there). A title with TEXT AFTER it (the
            // R3 inline-text case — demo/005 T1) keeps the stamp+60 hold
            // (`line_text_after`). A TEXT-LESS op-9 in the play's OPENING
            // line unit is THE PLAY-OPEN POSTER (PARITY-2, golden
            // original-bioclass): the theater stages the scene and draws
            // the title while waiting for the user's click, and the title
            // clears when playback begins — golden frames p00036-p00385
            // show it only pre-click, the yellow-pixel count drops
            // 282→168 at frame 386, durations.json playback_start_s 13.23
            // = frame 396.9, and NO frame ≥ 386 carries it. The walk
            // window IS playback (tick 0 = the click), so the overlay
            // arms already-expired (`until = draw tick` — the render gate
            // `wrap_after` never fires). The op-8 opener titles (v100
            // user plays; jjfood golden f010 shows the title DURING
            // playback) never pass this arm. A title in the play's FINAL
            // line — no
            // next line unit ever arrives — persists (demo THE END, 25
            // golden frames): the sentinel below is PROVISIONAL, kept only
            // for that final-line case, replaced by the line completion
            // otherwise (the walk's close_line arm). A restage also clears
            // (state.rs:551-553, golden f00114 t3255). TITLE_HOLD_TICKS=60
            // stays the tail-title line-COMPLETION pacing law (timeline.rs
            // :914, :941), never the visible window. Styles 2/4 are
            // metrically identical in this corpus ([VERIFY] beyond {2,4});
            // alignment 0 = centered is the only observed value.
            let until = if state.line_text_after {
                tick.wrapping_add(crate::timeline::TITLE_HOLD_TICKS)
            } else if state.play_open_line {
                // THE PLAY-OPEN POSTER: already cleared at playback start.
                tick
            } else {
                crate::timeline::TITLE_PERSIST_TICKS
            };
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
        // THE OP-8 PLAY-OPENER (scout-j-scenes, 2026-11-05 — the
        // user-authored plays' scene+cast+title; header v100: philned,
        // jjfood, hippie, Brndead carry ZERO op-18s): restage ROW-space
        // (backdrop row×10 — NEVER the op-18 +24 law), stage the
        // 3-field records, arm the title (B does not gate it). The
        // op-18 restage never fires on these plays, so without this arm
        // the scene stays init 0 and NO backdrop draws.
        8 => {
            match hwh_host::placement::opener_of(cmd) {
                Some(opener) => {
                    state.restage_opener(&opener);
                    // The title overlay: the same draw-time surface op-9
                    // uses; `until` rides the LAW-1 line machinery (this
                    // op counts as a title op at the four has_title
                    // sites — the provisional persist sentinel resolves
                    // at the line's completion like any head title).
                    if !opener.title.is_empty() {
                        let until = if state.line_text_after {
                            tick.wrapping_add(crate::timeline::TITLE_HOLD_TICKS)
                        } else {
                            crate::timeline::TITLE_PERSIST_TICKS
                        };
                        state.title_active = Some((opener.title.clone(), until));
                        events.push(TimelineEvent::TitleCard {
                            tick,
                            style: 2,
                            text_raw: cmd.args[2].clone(),
                            alignment: 0,
                        });
                    }
                    events.push(TimelineEvent::Restage { tick, scene: opener.row });
                    recompose(state, cels, host);
                }
                None => {
                    events.push(TimelineEvent::Opaque { tick, op: 8, args: cmd.args.clone() });
                }
            }
        }
        // ---- opaque passthrough (12/14 + anything else) ----------------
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

/// The overlay band key for [`push_overlays`]: either the landed POSE
/// variant law (base = design×1000 + variant_x×100 + arm×50) or the 33e
/// commit family law (base = design×1000 + family×100 + mirror×50).
pub enum OverlayKey {
    Pose { pose: i16, arm: bool },
    Family { family: i32, mirror: bool },
}

/// The layered-actor composite's overlays for one staged actor — the FACE
/// cover piece, the EXPR eye/brow row and the mouth viseme band, pushed at
/// the body's key (the stable sort keeps each overlay directly over the
/// body, under the scene dressing). The laws are readout 000 §2/§4 +
/// scout-mouth-chrome §A.2; the base follows [`OverlayKey`] (the commit
/// family when a 33e pose-family commit stands — the census joint law: the
/// face/eye/mouth decade moves with the body twin).
#[allow(clippy::too_many_arguments)]
fn push_overlays(
    state: &EngineState,
    cels: &mut CelResolver,
    a: &crate::state::ActorState,
    layers: &mut Vec<(u64, i16, i32, i32, Im08Image)>,
    gx: i32,
    gy: i32,
    key: OverlayKey,
) {
    // THE FACE PIECE (the layered-actor composite's cover law — MAIN16
    // seg-1050 records +0x46/+0x64/+0x55, SetCels
    // 1050:20ff/211d/215b/2199/21e8; scout-mouth-chrome §A.2): `{D}{X}04`
    // is opaque across the whole face and ERASES the body art's baked
    // closed mouth — the viseme band then draws on clean skin.
    let face = match key {
        OverlayKey::Pose { pose, arm } => {
            cels.actor_face_cel(a.design, pose, arm)
        }
        OverlayKey::Family { family, mirror } => {
            cels.actor_commit_face_cel(a.design, family, mirror)
        }
    };
    if let Some(face) = face {
        let (fx, fy) = crate::cel_resolution::window_offset_of(&face);
        layers.push((a.ring_seq, a.slot, gx + fx, gy + fy, face.image));
    }
    // THE EYE/BROW overlay (law 9, readout-1653/000 §4): drawn whenever the
    // actor is on-stage and its (design, mood) has an RF EXPR row — eye cel
    // = base + 10 + w1(mood) at the cel's OWN Im08 anchor. Unmapped mood →
    // no overlay, never an invented row. UNDER the scene dressing.
    let eye = match key {
        OverlayKey::Pose { pose, arm } => {
            cels.actor_eye_cel(a.design, pose, arm, a.mood)
        }
        OverlayKey::Family { family, mirror } => {
            cels.actor_commit_eye_cel(a.design, family, mirror, a.mood)
        }
    };
    if let Some(eye) = eye {
        let (ex, ey) = crate::cel_resolution::window_offset_of(&eye);
        layers.push((a.ring_seq, a.slot, gx + ex, gy + ey, eye.image));
    }
    // THE MOUTH overlay (readout 000 §2 — the paramount law): the band-30
    // viseme cel at the CURRENT si INCLUDING the reset row si 0; at REST
    // every staged actor with a resolved design draws the rest cel si0
    // with the mood's set. THE SET IS SPEECH-SCOPED (scout-h-face-gov).
    // The body NEVER flips to +50 for speech (golden-falsified) — the base
    // here follows [`OverlayKey`] (the landed arm, or the commit's own
    // op-12 mirror law).
    let (si, speech_set) = match state.mouth.as_ref() {
        Some(m) if m.slot == a.slot => {
            match crate::mouth::mouth_viseme_at(m, state.last_tick) {
                Some(v) => (v, true),
                None => (0, false),
            }
        }
        _ => (0, false),
    };
    // THE W42 CENSUS MOUTH PATCH (REMEASURE-WAVES — the draw seam the
    // round-99 readout named; recomp player.rs :2257-2322, the
    // `law.draws_for(body, mouth_class.is_some())` branch): for a STAGED
    // covered body the selector patch PREEMPTS the viseme band — the
    // census law owns the mouth lane (mouth.rs module header). Staged =
    // `mouth_class.is_some()` (nothing draws before the stream's first
    // event — the observed first census row); covered = the play keyed a
    // stream for this design. class = the cached class (the change cache;
    // silent actors HOLD — never reset by a close). fam = the op-4 k+1
    // record re-read per draw (recomp :2278-2284, with the W50
    // delivery-fam override leg — the talkcel lane, wired below; default
    // 1). mirror = the SAME facing probe the body twin drew with (one
    // probe feeds twin + K=50 half —
    // the census locked twin + decade 355/355; the key's arm/mirror IS
    // that probe). Position = the overlay seam's own anchor law: the
    // patch rides the body's record origin with its OWN Im08 anchor
    // (window_offset_of), the G3 net-TL law (body_TL − body_anchor +
    // mouth_anchor, ±0 on the w40-twin strict rows). RF-absent id → no
    // patch, never a substitute (mouth_sprite_id's law). The recomp's
    // body-4 idle-overlay yield (the W55 Phil double-snout guard) rides
    // the body-4 overlay law the port does not carry — structurally
    // inert here; the W47 body-5 fox-eye (this lane) draws under the
    // same staging below.
    let census = state
        .mouth_census
        .is_some_and(|s| s.iter().any(|st| st.body == a.design))
        && a.mouth_class.is_some();
    if census {
        // THE W50 BAND-B FAM OVERRIDE (SPEC §2 consumer 2, recomp
        // :2272-2282; this lane): the delivery timeline fam overrides the
        // op-4 record at covered ticks — read-side/stateless, so the
        // 4488 `face 3 2` op write is never fought (fam 3 both sides).
        // Coverage ends at the release row, so the tail keeps its op-
        // record feed byte-today.
        let fam = state
            .talk_cel
            .and_then(|l| l.delivery_fam_at(a.design, u64::from(state.last_tick)))
            .map(|(f, _)| f as i32)
            .or_else(|| a.mouth_fam.map(i32::from))
            .unwrap_or(1);
        let mirror = match key {
            OverlayKey::Pose { arm, .. } => arm,
            OverlayKey::Family { mirror, .. } => mirror,
        };
        let id = crate::mouth::selector_id(
            a.design,
            fam,
            mirror,
            a.mouth_v20,
            a.mouth_class.unwrap_or(0),
        );
        if let Some(mouth) = cels.census_mouth_cel(id) {
            let (mx, my) = crate::cel_resolution::window_offset_of(&mouth);
            layers.push((a.ring_seq, a.slot, gx + mx, gy + my, mouth.image));
        }
        // THE W47-FOXLAND EYE OVERLAY (SPEC A, recomp :2326-2360 —
        // target/w46-foxphil FINDINGS §1.4; census G1 locks on 116/117
        // span rows): body 5's talking-eyes/cap patch is its own thing
        // at the body's record+K under the same G3 anchor law
        // (window_offset_of — ±0 measured on every locked row), drawn
        // at the mouth law's own staging (the fox's stream arms at 5840
        // and holds through capture end, so the patch covers exactly
        // the span rows and never fires pre-join). id = body*1000 +
        // fam*100 + (mirrored?60:10) + the STATIC class 0 (the drawn
        // eye class never leaves 0 — speech, gap or tail): exactly 5160
        // M / 5110 U, the M/U twin riding the body-5 facing record via
        // the twin probe (the key's mirror IS that probe — 355/355).
        // The near-twins (5171/5121) and the base byte-crops
        // (5155/5105) are census-proven zero-draw (FINDINGS §1.2/§1.3)
        // and stay undrawn. Gate: body 5 under the mouth law is
        // philned-only by construction (bioclass legacy toggle path,
        // demo face-thing streams, jjfood's body set — structurally
        // unreachable).
        if a.design == 5 {
            let eye_id = 1000 * a.design + 100 * fam as u32 + 10 + u32::from(mirror) * 50;
            if let Some(eye) = cels.census_mouth_cel(eye_id) {
                let (ex, ey) = crate::cel_resolution::window_offset_of(&eye);
                layers.push((a.ring_seq, a.slot, gx + ex, gy + ey, eye.image));
            }
        }
    } else {
        let mouth = match key {
            OverlayKey::Pose { pose, arm } => {
                cels.actor_mouth_cel_set(a.design, pose, arm, a.mood, si, speech_set)
            }
            OverlayKey::Family { family, mirror } => {
                cels.actor_commit_mouth_cel_set(a.design, family, mirror, a.mood, si, speech_set)
            }
        };
        if let Some(mouth) = mouth {
            let (mx, my) = crate::cel_resolution::window_offset_of(&mouth);
            layers.push((a.ring_seq, a.slot, gx + mx, gy + my, mouth.image));
        }
    }
}

/// Recompose the host frame from the engine state (v0 full recompose) —
/// the theater draw order (readout 000 §4): near-black canvas fill
/// (realized slot 241), opaque backdrop, actors by z (each actor's body,
/// then its EXPR eye overlay, then its speech mouth — same z, stable sort),
/// the scene dressing IN FRONT of the actors, the five chrome strips
/// around the stage. No-backdrop scenes (68) compose over the fill; a
/// missing dressing cel keys no dressing (cel-exists law).
fn recompose(state: &EngineState, cels: &mut CelResolver, host: &mut HeadlessHost) {
    let frame = host.frame_mut();
    let backdrop = state.backdrop_cel.and_then(|cel| cels.scene_backdrop(cel));
    // Scene 68 / missing cel → no dressing: the near-black fill shows
    // (f00112 stage-area MAE 0.46, readout 000 §2).
    let dressing = state.dressing_cel.and_then(|cel| cels.scene_dressing(cel));
    // Text surfaces (readout 002, ticket 003): the op-9 title while its
    // hold window is open (wrap-aware: until > tick in 16-bit space), and
    // the op-5 caption page for the CURRENT tick. The caption PAGE SOURCE
    // is per-walk (ticket L3 + ticket A1 + the WAVE-2 CLEAR LAW): (1) THE
    // ARMED PAGES — under injection, the pages the walk armed for the
    // paras the LUT page path cannot draw (injected marker rows, floored
    // paras, silent directions — `EngineState::caption_pages`, ticket A1's
    // owner finding #2: the tick-keyed LUT would desync once pacing is
    // audio-driven, so the pages bind to the EXECUTED windows instead);
    // (2) a walk carrying the play's own runtime oracle (`para_lut`, ZERO
    // injected rows) draws the play's OWN para text over the oracle's
    // measured windows (`captions::runtime_page_at` — the restored freeze
    // paging law: chop spans, byte-proportional tiles, hold-to-next-onset;
    // captions.rs + PARITY-REFREEZE). WAVE-2: this arm
    // is GATED on `injected.is_empty()` — under real-speech injection the
    // armed pages are the SOLE caption source. Without the gate the
    // tick-keyed arm paints any base row covering an armed gap: bioclass's
    // golden SENTENCE grid filled every true-silence gap (inked 397..4510
    // with only four bare gaps — text nobody speaks, e.g. sentence 7 shown
    // across [1099,1221) between para 1's audio end 1071 and para 2's
    // voice open 1223), so the caption effectively never disappeared
    // (scout-captionfont §1.3 probe). (3) the demo walk (no oracle) draws
    // the frame-pinned demo page LUT behind `captions_enabled` — LUT only,
    // never a derived page, byte-identical to the pre-L3 band (the
    // no-regression gate). A walk with neither source draws no caption
    // (the absent-LUT state: wrong content must never draw — ticket 001).
    // Between-window ticks draw no caption. The title band origin is
    // per-play measured (readout 000 §4: demo 134, 005 110).
    let title = match &state.title_active {
        Some((text, until))
            if *until == crate::timeline::TITLE_PERSIST_TICKS
                || wrap_after(*until, state.last_tick) =>
        {
            Some(text.clone())
        }
        _ => None,
    };
    let armed_caption = state
        .caption_pages
        .iter()
        .find(|p| state.last_tick >= p.start && state.last_tick < p.end)
        .map(|p| p.text.clone());
    let caption = match armed_caption {
        Some(text) => Some(hwh_host::CaptionLine { text }),
        None => match state.para_lut.as_ref() {
            // THE CLEAR LAW (wave-2 — the law comment above): the
            // runtime-LUT arm runs ONLY for an oracle with ZERO injected
            // rows; an injected walk's captions come solely from the
            // armed pages. Demo + plain-LUT walks never change arms
            // (byte-identical — the zero-delta gate). No atlas, no
            // caption: nothing would draw it anyway (compose stage 7).
            Some(lut) if lut.injected.is_empty() && cels.font.is_some() => {
                crate::captions::runtime_page_at(lut, &state.lut_runs, state.last_tick)
                    .map(|text| hwh_host::CaptionLine { text })
            }
            // Injected walk: armed pages only — never a base LUT row.
            Some(_) => None,
            None if state.captions_enabled => {
                crate::captions::page_at(state.last_tick).map(|text| hwh_host::CaptionLine {
                    text: text.to_string(),
                })
            }
            None => None,
        },
    };
    let text_layer = hwh_host::TextLayer {
        caption,
        title,
        band_origin: state.title_band_origin,
    };
    // Resolve actor cels first (ownership), then place through the law.
    // Drawn position: the armed glide's lerp when one is running for the
    // slot (the op-15/op-3 walk-in, readout 002 §1), else the stored stage
    // position. Draw ORDER: the W43-RING seq ascending (recomp
    // `ring_order` — NO z in the engine draw path; the layers key is the
    // ring seq, ties keep the slot-ASC push order — the stable sort).
    // Cel selection, top down: the 33e pose-family COMMIT (persistent
    // pose_commit, then the fired talk_commit — recomp select_actor_art's
    // slot_pose > talk_family tiers) drawn at the measured park frame
    // (op_commit_frame; the mirror window = the op-12 applied-latch law
    // vs the authored base side, falling back to the landed +50 arm);
    // then the landed base law — the POSE-variant law with the mood
    // re-select (first-op-2-per-line mood, readout 002 §2) and the +50
    // arm (`facing ≠ materialization facing`, `1050:1fd7`); when an op-1
    // ACTION is active the body is the action's STATIC first cel and the
    // X=0 legs underlay ({design}003/004 by the arm, `1050:12af-12d7`)
    // draws BENEATH it — pushed FIRST with the same key (the stable sort
    // keeps underlay-then-body order; compositor.rs underlay law).
    let mut layers: Vec<(u64, i16, i32, i32, Im08Image)> = Vec::new(); // (ring_seq, slot, wx, wy, cel)
    for a in state.actors.values() {
        if !a.visible {
            continue;
        }
        let (gx, gy) = match state.glides.iter().find(|g| g.slot == a.slot) {
            Some(g) => g.position_at(state.last_tick),
            None => (a.x as i32, a.y as i32),
        };
        if std::env::var("HWH_CELLS").is_ok() {
            eprintln!(
                "[CEL] t{} slot{} d{} pose{} mood{} arm{} walk{:?} act{} pc{:?} tc{:?} mf{:?} mc{:?} mv{:?}",
                state.last_tick,
                a.slot,
                a.design,
                a.resolved_pose(),
                a.mood,
                a.armed(),
                a.walk_cel,
                a.action.is_some(),
                a.pose_commit,
                a.talk_commit,
                a.mouth_fam,
                a.mouth_class,
                a.mouth_v20
            );
        }
        // THE WALK-CEL PRECEDENCE (REMEASURE-WAVES — recomp
        // `select_actor_art` :524-531): the §1 bank pacer's held id is
        // ABSOLUTE — drawn verbatim, no family/frame/mirror law applies;
        // an RF-absent id falls through to the family law (the loader's
        // silent skip). No overlays ride it (the recomp arm returns
        // `(cel, None)`).
        if let Some(id) = a.walk_cel {
            if let Some(body) = cels.actor_action_cel(id) {
                let (bx, by) = crate::cel_resolution::window_offset_of(&body);
                layers.push((a.ring_seq, a.slot, gx + bx, gy + by, body.image));
                continue;
            }
        }
        if let Some(act) = a.action.as_ref() {
            // THE ACTION LAW (readout 000 §3.3/§4, ticket 001 + A2's
            // cycling unfreeze): legs underlay (the cel's own Im08 anchor
            // − pin, standard blit) then the CYCLING action body
            // (state::action_frame_cel — the queue's k-th SetCel, 6 ticks
            // each per api+0x0c `1020:1b35`; golden 005 2fps f50-53
            // alternates two poses), both at the actor's position. The
            // speech mouth overlay is SUPPRESSED while the action is up —
            // golden Dr X f268-271 shows ZERO body changes through ~195
            // more speech ticks (readout §3.3); the demo never arms this
            // path (zero-delta gate).
            if let Some(fire) = a.action_fire {
                if let Some(cel_id) =
                    crate::state::action_frame_cel(act, fire, state.last_tick)
                {
                    if let Some(body) = cels.actor_action_cel(cel_id) {
                        let legs = cels.actor_legs_cel(a.design, a.armed());
                        if let Some(legs) = legs {
                            let (lx, ly) =
                                crate::cel_resolution::window_offset_of(&legs);
                            layers.push((a.ring_seq, a.slot, gx + lx, gy + ly, legs.image));
                        }
                        let (bx, by) = crate::cel_resolution::window_offset_of(&body);
                        layers.push((a.ring_seq, a.slot, gx + bx, gy + by, body.image));
                    }
                }
            }
            continue;
        }
        // ===== THE TALKCEL TIERS (the W43 facing record + the SPEC B fam
        // arms + the W50 delivery fam-band — recomp select_actor_art
        // :524-703, law-for-law; profile None = every non-census play
        // byte-frozen) =====
        let law = state.talk_cel;
        let tick64 = u64::from(state.last_tick);
        // THE SPEAK-SPAN PROBE: the recomp's `speaking` spans exactly the
        // bound para's first-page start → last-page end (`set_speak_state`
        // player.rs:2653-2702 ← `speak_pages` :2572-2582; `speak_stop`
        // play_hhi.rs:1032 at the para's last page end) — the port's
        // armed MouthArm window verbatim (the same window law
        // [`crate::mouth::mouth_viseme_at`] keys).
        let speaking = state.mouth.as_ref().is_some_and(|m| {
            m.slot == a.slot && state.last_tick >= m.start && state.last_tick < m.end
        });
        // THE W43 TWIN PROBE (the single facing probe: the body twin and
        // the mouth decade 30↔80 MUST move together, census 355/355;
        // recomp `actor_mirrored` :733-747): while a covered body SPEAKS
        // the record selects the drawn FILE — never `speaking` itself,
        // never the op-12 applied-latch timeline (w42-talkcel SPEC §2
        // failures 1/2). SILENT draws keep the port's landed laws
        // verbatim (the applied-latch probe for the family tiers, the
        // landed +50 arm for the base law — the recomp's silent fallback
        // arm; PARITY-8's measured refutation of its v110 expression
        // stands).
        let record_mirror = law
            .filter(|l| l.covers(a.design))
            .map(|l| l.facing_record_at(a.design, tick64));
        let twin = |landed: bool| match record_mirror {
            Some(record) if speaking => record,
            _ => landed,
        };
        // THE W50 DELIVERY TIER (w50-bandb SPEC §2 consumer 1, recomp
        // :605-617): the (family, base_frame) band sits between the
        // record fam and the slot commits, fed directly — NOT gated on
        // `talking` (the golden flips pre-speech — that is the whole
        // defect). The mirror/frame laws apply as landed (Tiffanie
        // unmirrored through the window: 3304 stays 3304). Uncovered
        // ticks (pre-4341; the 4590 release onward — the terminal row
        // ends coverage) run the frozen path byte-exact.
        if let Some((df, dfr)) = law.and_then(|l| l.delivery_fam_at(a.design, tick64)) {
            let mirror = twin(a.op12_mirrored().unwrap_or(a.armed()));
            if let Some(resolved) = cels.actor_commit_cel(a.design, df as i32, dfr, mirror) {
                let (ox, oy) = crate::cel_resolution::window_offset_of(&resolved);
                layers.push((a.ring_seq, a.slot, gx + ox, gy + oy, resolved.image));
                push_overlays(
                    state, cels, a, &mut layers, gx, gy,
                    OverlayKey::Family { family: df as i32, mirror },
                );
                continue;
            }
            // RF-absent band id: the lower tiers run (the landed RF-absent
            // commit convention — the recomp's `.or_else` family fallback
            // stays the caller's law).
        }
        // THE W43 RECORD-FAM TIER (SPEC B Lane 2, recomp :617-624): while
        // the per-body arm is armed, the fam = the op-4 k+1 record
        // ([`ActorState::mouth_fam`]) re-read per draw — the static
        // slot/db commits are the SILENT-park fallback only (their own
        // "silent post-speech" comments; the golden fam timeline moves
        // through the speech spans). The FRAME law is untouched: the
        // fired commit's frame pin (the recomp `a.op_frame.unwrap_or(2)`
        // — op_frame pairs into the port's fired-form talk_commit) else
        // the frozen 2.
        if let Some(rf) =
            law.and_then(|l| l.record_fam_at(a.design, speaking, tick64, a.mouth_fam))
        {
            let frame = a.talk_commit.map(|c| c.1).unwrap_or(2);
            let mirror = twin(a.op12_mirrored().unwrap_or(a.armed()));
            if let Some(resolved) = cels.actor_commit_cel(a.design, rf, frame, mirror) {
                let (ox, oy) = crate::cel_resolution::window_offset_of(&resolved);
                layers.push((a.ring_seq, a.slot, gx + ox, gy + oy, resolved.image));
                push_overlays(
                    state, cels, a, &mut layers, gx, gy,
                    OverlayKey::Family { family: rf, mirror },
                );
                continue;
            }
            // RF-absent id: the lower tiers run (the landed convention).
        }
        // THE 33e COMMIT TIER (PARITY-7): the pose-family commit replaces
        // the body art (the recomp's slot_pose/talk_family draw — the
        // golden park holds it through every later speech for the
        // persistent form; the fired form clears at the next speak span).
        // The overlays key the commit family (the census joint law: the
        // face/eye/mouth decade moves with the body twin).
        let mut commit = a.pose_commit.or(a.talk_commit);
        if commit.is_none() {
            // PARITY-8 (the v110 mirror_init reconciliation): the recomp
            // select_actor_art family-binding fallback tiers — TALKING
            // consults `(design, -1)`, a silent never-spoken actor
            // consults `(design, 0)` (its has_spoken tier IS the landed
            // record-pose law), mirrored by the v110 expression, gated to
            // the profile-less v110 plays — were LANDED AND MEASURED here
            // and REFUTED on the port's chain: the swap classes dominate
            // the bioclass regression (+1.66 portraits, +3.3 the (16,-1)
            // talk span, +1.96 the (15,-1)/(15,3) span; 368/392 rows
            // worse with the full consumption). The tiers stay OFF; the
            // landed base law stands. Full ruled-out set:
            // docs/readouts/MIRROR-INIT.md.
            // No commit: the landed base law — the POSE-variant +
            // mood-re-select + +50 arm, with the composite overlays.
            // The arm rides the W43 twin probe while a covered body
            // speaks (the single facing probe — the census decade and
            // the twin lock 355/355; the recomp draws ONE mirrored
            // frame law for the whole body art).
            let arm = twin(a.armed());
            if let Some(resolved) = cels.actor_cel(a.design, a.resolved_pose(), arm) {
                let (ox, oy) = crate::cel_resolution::window_offset_of(&resolved);
                layers.push((a.ring_seq, a.slot, gx + ox, gy + oy, resolved.image));
                push_overlays(
                    state, cels, a, &mut layers, gx, gy,
                    OverlayKey::Pose {
                        pose: a.resolved_pose(),
                        arm,
                    },
                );
            }
            // No cel row (design 0 = an unresolved cast row): the actor is
            // skipped this recompose and the miss is visible in resolver
            // stats — never a panic (v0 keeps the op-18 pose passthrough;
            // ticket 007).
            continue;
        }
        let (fam, frame) = commit.take().expect("commit checked above");
        // The commit mirror (PARITY-7): the op-12 applied-latch law vs the
        // authored base side, falling back to the landed +50 arm — under
        // the W43 twin probe while a covered body speaks (the single
        // facing probe, census 355/355). PARITY-8
        // measured the v110-expression fallback (the recomp 0563 window +
        // the 13/15/16 mirror_init exception) on the bioclass slice and
        // REFUTED it (+1.11 with the binding consumption; the mirror alone
        // moves no landed row) — see docs/readouts/MIRROR-INIT.md. The
        // landed fallback stands.
        let mirror = twin(a.op12_mirrored().unwrap_or(a.armed()));
        if let Some(resolved) = cels.actor_commit_cel(a.design, fam, frame, mirror) {
            let (ox, oy) = crate::cel_resolution::window_offset_of(&resolved);
            layers.push((a.ring_seq, a.slot, gx + ox, gy + oy, resolved.image));
            push_overlays(
                state, cels, a, &mut layers, gx, gy,
                OverlayKey::Family { family: fam, mirror },
            );
        } else {
            // RF-absent commit id: the landed base law draws (the recomp's
            // family fallback chain collapses to its frame-2/52 base — the
            // loader's silent skip keeps the corpus-id honesty). The arm
            // rides the W43 twin probe (one facing probe per draw — the
            // census decade follows).
            let arm = twin(a.armed());
            if let Some(resolved) = cels.actor_cel(a.design, a.resolved_pose(), arm) {
                let (ox, oy) = crate::cel_resolution::window_offset_of(&resolved);
                layers.push((a.ring_seq, a.slot, gx + ox, gy + oy, resolved.image));
                push_overlays(
                    state, cels, a, &mut layers, gx, gy,
                    OverlayKey::Pose {
                        pose: a.resolved_pose(),
                        arm,
                    },
                );
            }
        }
    }
    let actors: Vec<ActorLayer> = layers
        .into_iter()
        .map(|(z, slot, wx, wy, image)| ActorLayer::new(slot, image, wx, wy, z))
        .collect();
    // The canvas fill: the missing-backdrop placeholder gray when the
    // shot law armed it (real feature, absent SCNE — recomp
    // `player.rs::stage_fill`), else the near-black canvas fill.
    let fill = if state.stage_fill_gray && backdrop.is_none() {
        cels.missing_fill_index()
    } else {
        hwh_host::compositor::CANVAS_FILL
    };
    compose(
        frame,
        fill,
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

/// THE POST-CROSSING ARM (ticket A1): called by the walk right after
/// `Timeline::text_crossed` on a meaningful-text segment. It (a) arms the
/// spoken mouth — injected paras get the FINAL (voice-open) window + the
/// per-phoneme viseme timeline (the op-7 arm bound the provisional
/// pre-rebase window), LUT-bound/floored paras the same uniform arm the
/// op-7 installed (PARITY-3: the golden animates inside every measured
/// speech window, not only under the injection flow) — and (b) arms the
/// caption pages for every para the LUT page paths cannot draw
/// (injected / floored / direction — `EngineState::caption_pages`),
/// still injection-gated (the LUT page paths are the no-injection caption
/// source; the zero-delta gate). `mouth_tables` collects the armed
/// timelines (the evidence table).
fn arm_after_text_crossing(
    timeline: &mut Timeline,
    state: &mut EngineState,
    line_text: &Option<(usize, String)>,
    bound_floor: Option<u16>,
    mouth_tables: &mut Vec<MouthTableRec>,
) {
    let has_injections = state
        .para_lut
        .as_ref()
        .is_some_and(|lut| !lut.injected.is_empty());
    // PARITY-3: without injections the LUT/floored spoken paras STILL arm
    // their mouth here (the golden animates inside every measured speech
    // window; only the phoneme stream stays injection-only). Directions
    // never speak (LineState::direction — no mouth, no para_window).
    let Some((_, text)) = line_text else {
        return;
    };
    let injected = timeline.line_marker().is_some();
    let direction = timeline.line_is_direction();
    let floored = bound_floor.is_some();
    // (a) THE SPOKEN MOUTH: the final window (the injected rebase, the
    // LUT bind, or the floored display span) + the per-phoneme viseme
    // timeline under injection; LUT-bound/floored paras run the uniform
    // word-slot fallback (the demo's golden-verified LUT law is the same
    // fallback — byte-identical, scout-h-face-gov §6.4).
    if !direction {
        if let (Some(w), Some(slot)) = (timeline.line_display_window(), timeline.line_speaker()) {
            // THE TTS-ANCHORED FLIP WINDOW (REMEASURE-WAVES — recomp
            // `flip_window(cid)` play_hhi.rs:3028-3036 +
            // `reanchor_events` :3039-3063): the speaker's measured
            // AUDIO window overrides the mouth arm's window (the
            // timeline re-anchors proportionally onto it); the para
            // window below stays the timing channel (the Δ3 split,
            // recomp `player.rs:299-308`).
            let mw = crate::walk::arm_window(state.mouth_flip_windows, slot, w);
            let phonemes = if injected {
                crate::mouth::phoneme_timeline(text, mw.1 - mw.0)
            } else {
                None
            };
            // The evidence table: injected paras record the per-phoneme
            // slices; LUT-bound/floored paras record the uniform word-slot
            // fallback slices the drawer will actually show (over the
            // arm's window — the flip-window override when the law has a
            // measured window for this speaker).
            let slices = match &phonemes {
                Some(ph) => {
                    let mut s: Vec<(u16, u16, u8)> = ph
                        .windows(2)
                        .map(|p| (p[0].offset, p[1].offset, p[0].si))
                        .collect();
                    if let Some(last) = ph.last() {
                        s.push((last.offset, mw.1 - mw.0, last.si));
                    }
                    s
                }
                None => {
                    let words = text.split_whitespace().count().max(1) as u32;
                    let span = (((mw.1 - mw.0) as u32) / words).max(1);
                    let mut s = Vec::new();
                    let mut off = 0u32;
                    let mut slot_i = 0u32;
                    while (off as u16) < mw.1 - mw.0 {
                        let to = (off + span).min((mw.1 - mw.0) as u32);
                        s.push((
                            off as u16,
                            to as u16,
                            if slot_i.is_multiple_of(2) {
                                u8::try_from(crate::mouth::MOUTH_SHAPE).unwrap_or(2)
                            } else {
                                0
                            },
                        ));
                        off = to;
                        slot_i += 1;
                    }
                    s
                }
            };
            if !slices.is_empty() {
                mouth_tables.push(MouthTableRec {
                    para: crate::paras::normalize_para_text(text)
                        .chars()
                        .take(64)
                        .collect(),
                    window: mw,
                    slices,
                });
            }
            state.mouth = Some(crate::mouth::MouthArm {
                slot,
                start: mw.0,
                end: mw.1,
                phonemes,
                text: text.chars().filter(|c| !c.is_control()).collect(),
            });
            if injected {
                state.para_window = Some(w);
            }
        }
    }
    // (b) THE CAPTION PAGES: the para's own text over its executed window
    // (paged by the restored chop law — the draw law; wave-2: under
    // injection these are the SOLE caption source, the clear law).
    if has_injections && (injected || direction || floored) {
        if let Some(w) = timeline.line_display_window() {
            let key = crate::paras::normalize_para_text(text);
            if !key.is_empty() && w.1 > w.0 {
                state
                    .caption_pages
                    .extend(crate::captions::pages_over_window(&key, w.0, w.1));
            }
        }
    }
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

/// One armed per-phoneme mouth timeline (ticket A1 evidence): the armed
/// para's normalized text prefix, its FINAL (voice-open) window and the
/// delivered viseme slices — slice i runs [slice.tick_from, slice.tick_to)
/// showing viseme row `si` (the readout's mouth-timeline table rows).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct MouthTableRec {
    /// The armed para text (whitespace-normalized), truncated for print.
    pub para: String,
    /// The FINAL window [start, end) the timeline rides (voice-open based
    /// under injection).
    pub window: (u16, u16),
    /// The per-slice rows: (tick_from, tick_to, si).
    pub slices: Vec<(u16, u16, u8)>,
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
    /// The executor's resolver-miss notes (unbound op-7s, unknown sound
    /// ids, floored paras — the honest gap report, `Timeline::take_notes`).
    pub para_unbound: Vec<String>,
    /// The executed LINE UNITS (the per-entry evidence: arrival/completion/
    /// speech-open per line — the pacing gate reads this).
    pub lines: Vec<crate::timeline::LineRec>,
    /// The per-phoneme mouth timelines armed during the walk (ticket A1 —
    /// the mouth-timeline table evidence; injected paras only — the
    /// uniform fallback paras have no phoneme stream).
    pub mouth_tables: Vec<MouthTableRec>,
    /// The cast-resolution gaps (scout-cast §5): every Char slot whose
    /// design did not resolve to an ACTR row — the actor never draws (the
    /// honest gap report; the demo carries none).
    pub cast_misses: Vec<String>,
}

/// Progress fired by [`walk_play`]: either an applied command at its stamp
/// (index = the applied-command ordinal) or a requested-surface frame
/// recomposed as-of `tick` between command stamps (the state the engine
/// would have had at that tick — the mouth/glide laws evaluate there).
#[derive(Debug, Clone)]
pub enum WalkProgress<'c> {
    Command { index: usize, tick: u16, cmd: &'c Command },
    Surface { tick: u16, state: &'c crate::state::EngineState },
}

/// Walk a parsed play through the SEQUENTIAL EXECUTOR (timeline.rs module
/// header — the cursor law), dispatch, and the host, pumping to each
/// command's stamp AND to every tick in `snapshot_ticks` (the walk's
/// snapshot surface: recompose + progress at each requested tick so the
/// mouth/glide frames exist as-of their ticks).
///
/// The walk iterates LINE UNITS (the HHI stream's paragraph units: an
/// `op 7 [+ inline ops] + text` run; the commands before a chunk's first
/// op-7 are the chunk-head line — the demo's narrator line). Per line:
/// `begin_line` → bind the para window (runtime LUT → baked table → the
/// play's own LUT floor) → execute the commands in stream order (the walk
/// computes the head-gate adjacency per op 5: a run of op 5s directly
/// before the line's first text / tail title / line end) → `close_line`
/// (the chain anchor + bed/hold/beat completions) → arm the mouth from the
/// bound LUT window (the v0 surface law, unchanged).
pub fn walk_play(
    play: &hwh_hhi::Play,
    cels: &mut CelResolver,
    host: &mut HeadlessHost,
    timeline: &mut Timeline,
    events: &mut EventLog,
    snapshot_ticks: &[u16],
    progress: &mut dyn FnMut(WalkProgress, &hwh_host::Framebuffer),
) -> Result<WalkStats, ApplyError> {
    walk_play_opt(play, cels, host, timeline, events, snapshot_ticks, progress, None)
}

/// [`walk_play`] with a runtime para-window oracle (non-demo plays): the
/// oracle binds para windows by EXACT text identity first, then by the
/// RUN BINDING (PARITY-1 — the freeze's `bind_para_segments`: golden
/// paginates per sentence, so one para binds its consecutive-segment run
/// at absolute golden ticks), BEFORE the baked demo table (which stays
/// authoritative for the demo play itself). A para that misses both binds
/// its FLOOR = the oracle's shortest window (zero-time lines are a BUG —
/// ticket 001; the miss is logged, never silent).
/// (The eight arguments are the executor's public surface — play, sink and
/// the four state machines plus the oracle — one shape, every caller.)
#[allow(clippy::too_many_arguments)]
pub fn walk_play_opt(
    play: &hwh_hhi::Play,
    cels: &mut CelResolver,
    host: &mut HeadlessHost,
    timeline: &mut Timeline,
    events: &mut EventLog,
    snapshot_ticks: &[u16],
    progress: &mut dyn FnMut(WalkProgress, &hwh_host::Framebuffer),
    para_lut: Option<crate::paras::RuntimeWindows>,
) -> Result<WalkStats, ApplyError> {
    let mut stats = WalkStats {
        first_tick: timeline.tick(),
        ..WalkStats::default()
    };
    let mut state = EngineState::new();
    // THE V100 CORPUS GATE (PARITY-7 — see the field doc): the 33e
    // pose-family commits and boundary fires are the corpus v100 slice.
    state.corpus_v100 = play.header.version == 100;
    // THE WALK-V2 + FLIP-WINDOW SELECTION (REMEASURE-WAVES): the
    // per-play laws hwh-play selected by file name
    // ([`crate::walk::select_play`] — the recomp play_hhi.rs:461-484
    // convention). Defaults frozen/scope-off for every other entry
    // point.
    state.walk_profile = crate::walk::active_profile();
    state.mouth_flip_windows = crate::walk::mouth_flip_windows_active();
    // THE W42 CENSUS MOUTH STREAMS (REMEASURE-WAVES): the play-keyed
    // per-body event streams ride the same selection (the recomp census
    // profiles key the same names). The record surface (v20/class/fam
    // per actor + the op-4 fam writes) is live; the draw-seam
    // consumption landed with the MOUTH-DRAW round.
    state.mouth_census = crate::walk::active_census_streams();
    // THE TALKCEL LAW (this lane — recomp play_hhi.rs:491-497): the W43
    // facing records + the SPEC B fam arms + the W50 delivery fam-band,
    // keyed by the same play names. None keeps every other play
    // byte-frozen.
    state.talk_cel = crate::walk::active_talkcel();
    // The play's cast (scout-cast §5): every Char block resolves to its
    // ACTR design BEFORE the first op-18 — staging stamps actors from this
    // table. Unresolved slots land in stats.cast_misses (honest report).
    state.load_cast(play, &cels.cast);
    let cast_misses = state.cast_misses.clone();
    state.para_lut = para_lut;
    // The caption page LUT is demo-corpus data (captions module header):
    // non-demo plays carry no page transcription — the surface stays blank
    // rather than drawing wrong content (ticket 001).
    state.captions_enabled = state.para_lut.is_none();
    let lut_min = state.para_lut.as_ref().map(|l| l.min_len());
    // The run-binding consumption marks (PARITY-1 — the freeze's `used`):
    // golden segments bind in WALK order; once a run consumed its rows a
    // later para cannot re-anchor on them. Sized after the errata/injection
    // overlays (hwh-play builds the final table before the walk), so the
    // length always matches `segs`.
    let mut lut_used: Option<Vec<bool>> = state
        .para_lut
        .as_ref()
        .map(|l| vec![false; l.segs.len()]);
    // The per-phoneme mouth timelines armed this walk (ticket A1 evidence).
    let mut mouth_tables: Vec<MouthTableRec> = Vec::new();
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
    // Live-action ends already given a surface tick (LAW #6 site 2 — the
    // END/RESTORE evidence frame; dedup per (slot, end)).
    let mut surfaced_actions: std::collections::HashSet<(i16, u16)> = Default::default();

    // ---- the LINE UNITS -------------------------------------------------
    // Split each chunk's segments at op-7 boundaries (an op-7 STARTS a
    // line; the commands before the first op-7 are the chunk-head line).
    // THE FLAT SPAN TABLE (chunk index, ls, le) — collected up front so the
    // walk knows each line's finality: LAW #1 binds a NON-final line's
    // title overlay to that line's completion at close_line, and the
    // FINAL line's title persists (demo THE END — no next line ever
    // arrives).
    let chunks: Vec<&hwh_hhi::Chunk> = play.chunks().collect();
    let mut line_spans: Vec<(usize, usize, usize)> = Vec::new();
    for (ci, chunk) in chunks.iter().enumerate() {
        // ---- the LINE UNITS ----
        // Split at every op 7 (an op 7 STARTS a line) AND after any
        // op 18/16 that follows blocking content (meaningful text, a title
        // draw, a bed, or a prior stage op): the recon table's units —
        // P12's tail op18-68 ends its line, then `<<5 1122>><<5 1123>><<9
        // T2>>` is the TITLE line, `<<18 20>><<5 1544>>` the stage/bed
        // line, `<<7 6>><<5 822>>` the beat, and P13's walk line. An op
        // 18/16 at a line HEAD (L0's `<<18 14...>>`) does not close.
        let segs = &chunk.segments;
        let mut ranges: Vec<(usize, usize)> = Vec::new();
        let mut ls = 0usize;
        let mut has_text = false;
        let mut has_title = false;
        let mut has_stage = false;
        for (i, seg) in segs.iter().enumerate() {
            match seg {
                Segment::Text(bytes) => {
                    if bytes.iter().any(|&b| b >= 0x20 && b != b'\r' && b != b'\n') {
                        has_text = true;
                    }
                }
                Segment::Command(c) => match c.op {
                    7 => {
                        if i > ls {
                            ranges.push((ls, i));
                        }
                        ls = i;
                        has_text = false;
                        has_title = false;
                        has_stage = false;
                    }
                    9 | 8 => has_title = true,
                    18 | 16 => {
                        let closes = has_text || has_title || has_stage;
                        has_stage = true;
                        if closes {
                            ranges.push((ls, i + 1));
                            ls = i + 1;
                            has_text = false;
                            has_title = false;
                            has_stage = false;
                        }
                    }
                    5 => {
                        if let Some(id) = c.args.first().and_then(|a| a.parse::<i16>().ok()) {
                            if crate::timeline::is_soundtrack(id) {
                                // a bed marks the line blocking too
                                has_stage = has_stage || has_text || has_title;
                            }
                        }
                    }
                    _ => {}
                },
            }
        }
        if ls < segs.len() {
            ranges.push((ls, segs.len()));
        }
        line_spans.extend(ranges.into_iter().map(|(ls, le)| (ci, ls, le)));
    }
    // LAW #1's persist discriminator: a later line carries BLOCKING CONTENT
    // when it would advance the executor — meaningful text, an op-7
    // (para/beat head), a title, an exit/visibility op-16, a stage op-18,
    // a soundtrack bed, or a stage/move/state op. A line of bare one-shot
    // op-5 riders (async, zero visual cost — the demo's trailing
    // 857/1111) does NOT: a title whose every later line is such riders
    // PERSISTS (demo THE END stands to capture end — 25 golden frames —
    // even though a rider line unit follows it).
    let line_content: Vec<bool> = line_spans
        .iter()
        .map(|&(ci, ls, le)| {
            let segs = &chunks[ci].segments;
            segs[ls..le].iter().any(|seg| match seg {
                Segment::Text(bytes) => {
                    bytes.iter().any(|&b| b >= 0x20 && b != b'\r' && b != b'\n')
                }
                Segment::Command(c) => match c.op {
                    5 => c
                        .args
                        .first()
                        .and_then(|a| a.parse::<i16>().ok())
                        .map(crate::timeline::is_soundtrack)
                        .unwrap_or(false),
                    17 | 8 | 12 | 14 => false,
                    _ => true,
                },
            })
        })
        .collect();
    for (li, &(ci, ls, le)) in line_spans.iter().enumerate() {
        let chunk = chunks[ci];
        let attached = para_texts(chunk);
        let segs = &chunk.segments;
        // ---- line classification + binding --------------------------
            let op7_si = segs[ls..le].iter().position(|seg| {
                matches!(seg, Segment::Command(c) if c.op == 7)
            }).map(|p| p + ls);
            // (op-7 index, the line's para text — owned; the chunk-head
            // line binds its whole-line text, the demo's narrator.)
            let line_text: Option<(usize, String)> = match op7_si {
                Some(si) => attached[si].as_deref().map(|t| (si, t.to_string())),
                None => {
                    let mut text = String::new();
                    for seg in &segs[ls..le] {
                        match seg {
                            Segment::Text(bytes) => {
                                text.push_str(&String::from_utf8_lossy(bytes))
                            } // (blank runs collapse in normalize_para_text)
                            Segment::Command(c) if c.op == 17 => {
                                if let Some(surface) = c.args.first() {
                                    let spoken: String = hwh_hhi::unescape(surface)
                                        .chars()
                                        .filter(|c| !c.is_control())
                                        .collect();
                                    text.push_str(&spoken);
                                }
                            }
                            _ => {}
                        }
                    }
                    if text.is_empty() { None } else { Some((usize::MAX, text)) }
                }
            };
            let para_line = matches!(&segs[ls], Segment::Command(c) if c.op == 7);
            // The line's run rows (the run-bind resolution below) — the
            // 33e fire-boundary set's row range (the beat split does NOT
            // enter it: the recomp's sched_pages paginates the FULL run —
            // "the 1308 chop split does not drain slots").
            let mut pre_run_rows: Option<(usize, usize)> = None;
            // PARITY-1 — THE ABSOLUTE-TICK WALK (the freeze law, recomp
            // play_hhi @ 2b0987ef: "bound paras walk absolute golden
            // ticks"): resolve the line's window BEFORE the line begins —
            // a RUN-BOUND para (golden paginates per sentence, so exact
            // single-segment identity can never reach it) advances the
            // cursor to its window start, so the arrival, the speech open
            // and the inline stage ops all anchor at the golden ticks
            // (the inter-para gaps are the original's on-screen action +
            // op-5 audio). Exact-bound paras (demo, 005, the
            // injection/errata marker rows) and floored paras keep the
            // sequential-arrival law — their gates are pinned (the demo
            // zero-delta gate, the 005 corpus rows). `used` is consumed
            // exactly once here; the bind block below reuses the result.
            let (pre_resolved, pre_run): (Option<(u16, u16)>, bool) = match &line_text {
                Some((_, text)) => {
                    // (window, was_run_bind, run rows)
                    type RunResolve = (Option<(u16, u16)>, bool, Option<(usize, usize)>);
                    let mut run_rows: Option<(usize, usize)> = None;
                    let r: RunResolve = match (state.para_lut.as_ref(), lut_used.as_mut()) {
                            (Some(lut), Some(used)) => match lut.find(text) {
                                Some(w) => (Some(w), false, None),
                                None => match lut.bind_run_rows(text, used) {
                                    Some((w, rows)) => {
                                        run_rows = Some(rows);
                                        (Some(w), true, Some(rows))
                                    }
                                    None => (None, false, None),
                                },
                            },
                            (Some(lut), None) => (lut.find(text), false, None),
                            _ => (None, false, None),
                        };
                    pre_run_rows = run_rows;
                    // PARITY-REFREEZE: record the run's ROW range for the
                    // caption stream (holds inside the run, clear at the
                    // run tail — `captions::runtime_page_at`). The exact
                    // bind arm records nothing (a single-row stream never
                    // extends; 005/demo gates stay byte-identical).
                    // THE OP-13 BEAT LAW (PARITY-REFREEZE pixel probes): a
                    // beat inside the para's text ends the caption's first
                    // sub-stream there — the golden clears at the pre-beat
                    // rows' end (bioclass para 4: the beat between "I hate
                    // to say I told you so, but...." and "if you had
                    // worked…", cleared at 1634 = the pre-beat row's end
                    // +2). Split position: the beat's offset in the para's
                    // attached text — the exact `para_texts` coordinates
                    // (op-17 renders inline, every other mid-para command
                    // joins with one space) — matched against the run's
                    // row keys; a beat that does not land on a row
                    // boundary (mid-row) cannot split at row granularity
                    // and keeps the single stream.
                    if let (Some(lut), Some((lo, hi))) = (state.para_lut.as_ref(), r.2) {
                        if hi < lut.segs.len() {
                            let split = match op7_si {
                                Some(si) => beat_split_row(lut, &segs[si..], lo, hi),
                                None => None,
                            };
                            match split {
                                Some(j) => {
                                    state.lut_runs.push((lo, j));
                                    state.lut_runs.push((j + 1, hi));
                                }
                                None => state.lut_runs.push((lo, hi)),
                            }
                        }
                    }
                    (
                        r.0.or_else(|| {
                            crate::paras::para_window(text).map(|w| (w.start, w.end))
                        }),
                        r.1,
                    )
                }
                None => (None, false),
            };
            if pre_run {
                if let Some((w0, _)) = pre_resolved {
                    timeline.advance_to(w0);
                }
            }
            // THE 33e FIRE SCHEDULE (PARITY-7 — the wave-30 arm-timing law,
            // recomp play_hhi.rs:2040-2068 + :2484-2509): a page-bound
            // para line's op-2/op-4 records DON'T apply at dispatch; each
            // arms into the state-op drain with
            //
            //   fire = the head of the word-group (≤21 chars, the
            //           caption word granularity) the record's
            //           CONSUMED-TEXT char rides
            //
            // (round 125's char-ride form: the record attaches at the
            // trim+" " count of the voice's clock, and the group heads
            // are the run rows' onsets + word-group chops, proportional
            // ticks on each row's display window). The offsets are the
            // recomp `Para::action_offsets` walk (bind_fragment trim+" ",
            // op-17 appends its surface, records attach at the count;
            // offsets measure from AFTER the para-opening Speak record).
            // Groups come from the para's own pagination (the run rows
            // when the line bound a run — the recomp `sched_pages`, "the
            // 1308 chop split does not drain slots" — else the line's
            // window over its own text).
            // Unbound lines (no window), injected marker
            // paras (the rebase owns their clock) and every non-LUT walk
            // keep the landed immediate behavior — byte-identical.
            state.fire_sched.clear();
            // THE V100 GATE (the recomp's own falsifier, play_hhi.rs:2231-
            // 2236: "Paged paras without a measured row keep the HEAD
            // no-op for BODY art (demo's Matt band is the falsifier:
            // committing there = +33 MAE bands)" — the v110 landed art
            // laws (the op-4 facing flips + mood_pose re-select) hold the
            // demo/bioclass tables; the fired/silent pose-family commits
            // and the boundary fires are the corpus v100 slice (the
            // measured rosters — jjfood/philned/005).
            // THE MIRROR-INIT RECONCILIATION VERDICT (PARITY-8, round 98):
            // the recomp's `derived_state` also admits `fields[0] >= 110`
            // (play_hhi.rs:2393, per-para scoped by
            // `speech_clock_para_snapable` :2463). That consumption was
            // LANDED AND MEASURED here and REFUTED on the port's chain:
            // bioclass-vm 7.8938 → 9.0087 (+1.11; 368/392 rows worse —
            // every DB-residue binding class individually harmful:
            // the (20,0)/(15,0) portrait swap +1.66, the (16,-1) talk
            // span +3.3, the (15,-1)/(15,3) span +1.96, the (20,8)
            // commit +0.85..0.88; only the (20,2) fired sliver ticks
            // 1785-1800 improved −0.5). The recomp census's positive
            // cel-fit gates are relative to ITS renderer and do not
            // transfer. The v110 arming stays OFF — see
            // docs/readouts/MIRROR-INIT.md for the ruled-out set.
            // THE ARMING GATE (rounds 123-124): EVERY LUT-bound walk arms
            // its page-bound paras — v100 (jjfood/philned/005) AND the
            // measured-v110 tables (demo 33e, bioclass: the golden pose
            // lanes change MID-para — three windows for three records —
            // which the immediate landing cannot express). Unbound lines
            // and non-LUT walks keep the landed immediate law.
            if let (Some((w0, w1)), Some((_, text))) = (pre_resolved, &line_text) {
                let injected = w0 >= crate::paras::MARKER_BASE;
                if !injected && w1 > w0 {
                    let (boundaries, base) = match pre_run_rows {
                        Some((lo, hi)) => {
                            para_run_boundaries(state.para_lut.as_ref(), lo, hi, w0)
                        }
                        None => (para_page_boundaries(text, (w0, w1)), 0),
                    };
                    let (offsets, text_len) = para_fire_offsets(segs, ls, le);
                    if text_len > 0 {
                        for (gi, off, shift, prior) in offsets {
                            if let Segment::Command(c) = &segs[gi] {
                                if c.op != 2 && c.op != 4 {
                                    continue;
                                }
                                let arg0 = c
                                    .args
                                    .first()
                                    .and_then(|a| a.parse::<i16>().ok())
                                    .unwrap_or(0);
                                // THE WORD-GROUP LAW (round 125): the
                                // record rides its CONSUMED-TEXT char on
                                // the word-group head its words are spoken
                                // in — the bioclass head record rides zero
                                // text (fires at the para onset, the
                                // golden books window start 1171), the hip
                                // record rides "Very funny Gary. " (char
                                // 17 = the "Not only…" group the 15152
                                // commit occupies, golden 1206).
                                // WORD-PRECEDENCE REFUTED (round 133):
                                // snapping `− prior` (the word the voice
                                // says) scored 9.0826 vs 9.0772 — the
                                // record rides its ATTACH char. The tuple
                                // carries `prior` for the census print.
                                let fire = snap_state_fire(
                                    (base + off).saturating_sub(shift + gshi()),
                                    (w0, w1),
                                    &boundaries,
                                );
                                println!("[OFFS] w0 {w0} gi {gi} off {off} shift {shift} prior {prior} fire {fire}");
                                state.fire_sched.push(crate::state::FireCue {
                                    op: c.op,
                                    arg0,
                                    fire,
                                });
                            }
                        }
                    }
                }
            }
            // THE LISTENING-IDLE RE-COMMIT (rounds 127-128): a slot
            // that has FIRED an op-4 (its mouth-fam lane is live)
            // re-commits its ROSTER IDLE fam at every OTHER actor's head —
            // `family_binding` is the listening-idle lane; a slot with
            // no standing commit stays on its base pose (the bioclass
            // act-1 wide shot: Susan holds fam0 base 15001 through
            // 391-824, no fires, no idle commit).
            // (census: (15,0)→fam4 = 15452 "the cap kid's TALK" — the
            // bioclass golden's arm-RAISED phone pose rides Susan's
            // 1664-1731 window while Stella's "I hate to say" para
            // speaks; her own paras keep the landed word-group lanes).
            // The cue rides the drain queue at the para window start.
            {
                let w0 = match (pre_resolved, &line_text) {
                    (Some((w0, _)), _) => w0,
                    (None, Some((_, t))) => state
                        .para_lut
                        .as_ref()
                        .and_then(|l| l.find(t))
                        .map(|(s, _)| s)
                        .unwrap_or_else(|| timeline.tick()),
                    (None, None) => timeline.tick(),
                };
                let idle_cues: Vec<(i16, i16)> = state
                    .actors
                    .iter()
                    .filter(|(_slot, a)| {
                        a.mouth_fam.is_some()
                            && crate::state_ops::family_binding(a.design, 0)
                                .is_some()
                    })
                    .map(|(&slot, a)| (slot, a.facing))
                    .collect();
                for (slot, facing) in idle_cues {
                    state.pending_state_ops.push(crate::state::PendingStateOp {
                        fire_tick: w0,
                        op: 4,
                        slot,
                        payload: facing,
                    });
                }
                // THE RUN-INTERIOR ROW BOUNDARY (round 128): a
                // RUN-bound para consumes several engine caption
                // ROWS; each interior row onset is a voice handoff
                // mid-para, and the live-lane slots re-commit their
                // idle fam there. The bioclass tail pins it: Stella's
                // run (rows 13-14) hands off to "if you had worked…"
                // at row onset 1670 — Susan's raised-arm phone pose
                // (15452) rides exactly that onset, while the walk
                // (the −6 caption APPEAR beat lead, round 122, moves
                // the onset: the golden's pixel pose starts 6 ticks
                // before the row's LUT onset).
                if let (Some((lo, hi)), Some((_, w1))) =
                    (pre_run_rows, pre_resolved)
                {
                    if hi > lo {
                        if let Some(lut) = state.para_lut.as_ref() {
                            for i in (lo + 1)..=hi {
                                if let Some(&(_, s, _, _)) =
                                    lut.segs.get(i)
                                {
                                    if s >= crate::paras::ERRATA_BASE
                                        || s > w1
                                    {
                                        continue;
                                    }
                                    let row_cues: Vec<(i16, i16)> =
                                        state
                                            .actors
                                            .iter()
                                            .filter(|(_slot, a)| {
                                                a.talk_commit.is_some()
                                                    && crate::state_ops::family_binding(
                                                        a.design, 0,
                                                    )
                                                    .is_some()
                                            })
                                            .map(|(&slot, a)| (slot, a.facing))
                                            .collect();
                                    for (slot, facing) in row_cues {
                                        state.pending_state_ops.push(
                                            crate::state::PendingStateOp {
                                                fire_tick: s.saturating_sub(6),
                                                op: 4,
                                                slot,
                                                payload: facing,
                                            },
                                        );
                                    }
                                }
                            }
                        }
                    }
                }
            }
            timeline.begin_line(para_line);
            // LAW #6 — THE SEQUENTIAL EXECUTOR'S ACTN JOB: a live op-1
            // action is a FINITE stage job (it self-terminates at
            // fire + total_ticks — the runner posts all frames in one pass,
            // `1178:0501-0519`, each SetCel 6 ticks `1020:1b35`); a speech
            // para is an INDEFINITE job that QUEUES BEHIND it
            // (FUN_1160_047c main16_raw.c:32044 books the per-op durations;
            // the pump drains jobs in order, FUN_1158_2daa +0x92
            // main16_raw.c:30228-30242). The snapshot is taken at the line's
            // BEGIN: the arming line's own voice is NOT blocked (an op-1 at
            // its head fires under its own para — the corpus books that
            // speech and action concurrently, scout [VERIFY] kept), every
            // LATER line's voice open waits the live ends out. bioclass
            // instances (current-tree stamps): Gary's laugh @2628 (ACTN
            // 1605 = 72 ticks) holds Susan's 2661 reply open to 2700; Gus's
            // `<<1 1 8>>` @4387 (ACTN 1108 = 156 ticks) holds line 22's
            // 4422 open to 4543. The VISUAL pacing never moves — the
            // block rides the voice open (and the injected rebase rides
            // the voice open, so the para's caption/mouth/audio shift with
            // it).
            timeline
                .set_line_action_block(state.live_action_block(timeline.tick()));
            // The line's text identity (the audio surface matches manifest
            // cues by it; the walk's own binding laws are unchanged).
            if let Some((_, text)) = &line_text {
                timeline.set_line_key(crate::paras::normalize_para_text(text));
                // THE LUT-PACED MOUTH'S TEXT (scout-h-face-gov §6.4): the
                // op-7 arm (no injection) builds a uniform MouthArm with
                // no text — fill it here so the fallback's word count
                // comes from the para, never the demo oracle.
                if let Some(m) = state.mouth.as_mut() {
                    if m.text.is_empty() {
                        m.text = text.chars().filter(|c| !c.is_control()).collect();
                    }
                }
            }
            // Bind BEFORE any text crossing (the speech-open computes at
            // the first Text segment): runtime LUT → baked table → floor.
            // THE STAGE DIRECTION (ticket A1): a chunk-head line with
            // meaningful text and NO op-7 (`line_text` keyed usize::MAX)
            // is a direction for the actors — HHI_FORMAT.md's op-7 law
            // (speech is op-7-bound text) + the demo caption LUT pages
            // [315,885) (the display side). It binds its LUT window
            // verbatim for PACING + CAPTIONS — never a speech cue, never
            // an injection, never a mouth.
            let is_direction = matches!(&line_text, Some((usize::MAX, _)));
            let mut bound_window: Option<(u16, u16)> = None;
            // The floor binding must survive the op-7 arm's re-bind below
            // (bind_para(None, None) would CLOBBER it — the 4 floored 005
            // paras took zero time, the exact ticket-001-scope-2 bug).
            let mut bound_floor: Option<u16> = None;
            if let Some((_, text)) = &line_text {
                // PARITY-1 resolution order (consumed once at the
                // pre-begin resolve above — re-resolving here would
                // double-consume the run marks): exact text identity
                // first, then the RUN BINDING, then the baked demo table,
                // then the floor.
                let resolved = pre_resolved;
                match resolved {
                    Some(w) if is_direction => {
                        bound_window = Some(w);
                        timeline.bind_direction(Some(w));
                    }
                    Some(w) => {
                        bound_window = Some(w);
                        timeline.bind_para(Some(w), None);
                    }
                    None if is_direction => {
                        // A direction that misses text identity still
                        // rides the cursor (no floor — it never speaks;
                        // zero-time is honest for a silent line).
                        timeline.bind_direction(None);
                    }
                    None => {
                        // FLOOR: the play's own LUT minimum — zero-time
                        // lines are a BUG (ticket 001); the miss is logged.
                        let floor = lut_min.filter(|_| !text.trim().is_empty());
                        if let Some(f) = floor {
                            bound_floor = Some(f);
                            timeline.bind_para(None, Some(f));
                            timeline.add_note(format!(
                                "para bound by its LUT floor ({f} ticks; text identity missed): {}",
                                crate::paras::normalize_para_text(text)
                                    .chars()
                                    .take(48)
                                    .collect::<String>()
                            ));
                        } else {
                            timeline.bind_para(None, None);
                        }
                    }
                }
            }

            for si in ls..le {
                let seg = &segs[si];
                let cmd = match seg {
                    Segment::Command(cmd) => cmd,
                    Segment::Text(bytes) => {
                        // MEANINGFUL text only: the raw `\r` runs BETWEEN
                        // commands are stream structure (chunk.rs's verbatim
                        // byte law), not para text — they do not open the
                        // speech, close the head gate, or anchor tail ops.
                        if bytes.iter().any(|&b| b >= 0x20 && b != b'\r' && b != b'\n') {
                            timeline.text_crossed();
                            // THE POST-CROSSING ARM (ticket A1): the
                            // injected para's window is now REBASED onto
                            // its voice open (timeline::text_crossed) —
                            // re-arm the mouth with the FINAL window and
                            // the per-phoneme viseme timeline, and arm the
                            // caption pages the LUT page paths cannot
                            // draw. The op-7 arm below stays the LUT-path
                            // law (the demo zero-delta gate).
                            arm_after_text_crossing(
                                timeline,
                                &mut state,
                                &line_text,
                                bound_floor,
                                &mut mouth_tables,
                            );
                            // THE INJECTED SPEAK START (PARITY-7): the
                            // rebased window IS the injected para's speech
                            // span — promote every pending op-12 latch
                            // dispatched strictly before this tick (the
                            // recomp start funnel's strict `<`; the fired
                            // commits are NOT cleared here — the injected
                            // line's own ops already applied immediately).
                            state.promote_latches(state.last_tick);
                        }
                        continue;
                    }
                };
                let has_text_after = segs[si + 1..le].iter().any(|s| match s {
                    Segment::Text(bytes) => {
                        bytes.iter().any(|&b| b >= 0x20 && b != b'\r' && b != b'\n')
                    }
                    _ => false,
                });
                state.line_text_after = has_text_after;
                // THE PLAY-OPEN POSTER feed (PARITY-2): the opening line
                // unit — where a text-less op-9 is the pre-play surface.
                state.play_open_line = li == 0;
                // The tail-blocker settle: an op 16/18 after ALL the line's
                // text applies at the para's completion (the chain anchor).
                if !has_text_after && (cmd.op == 16 || cmd.op == 18) {
                    timeline.settle_speech();
                }
                // The head-gate GROUP: op-7 lines (para/beat) always gate;
                // op-7-less lines gate only when they carry a TAIL TITLE
                // (the demo's `<<5 1122>><<5 1123>><<9 T2>>` law) — a
                // bare rider line (the trailing 857/1111 after P19's exit)
                // fires ASYNC and rides past the end (readout 000 §3).
                let gates = cmd.op == 5
                    && (para_line || tail_title(segs, ls, le))
                    && head_gate_run(segs, ls, si, le);
                let tick = match cmd.op {
                    7 => {
                        timeline.stamp_for(cmd, false);
                        // The re-bind carries the floor (the pre-loop binding
                        // may have floored this line; None here would erase it).
                        timeline.bind_para(bound_window, bound_floor);
                        timeline.tick()
                    }
                    1 => timeline.stamp_for_action(attached[si].as_deref()),
                    _ => timeline.stamp_for(cmd, gates),
                };
                if tick < last {
                    monotonic = false;
                }
                last = tick;
                timeline.advance_to(tick);
                // Snapshot-surface frames between the cursor and this
                // command's stamp: pump to the tick, recompose the state
                // AS-OF it (the caption/title/mouth/glide laws read
                // state.last_tick), fire progress. State-affecting commands
                // have not applied yet — this is the state the previous
                // command left.
                while surface_pos < surface.len() && surface[surface_pos] <= tick {
                    let s = surface[surface_pos];
                    surface_pos += 1;
                    if s == tick && last_cmd.is_none() {
                        // The very first command's own stamp is reported by
                        // its Command progress below; an empty-state Surface
                        // frame would duplicate it.
                        continue;
                    }
                    let delta = s.wrapping_sub(host.now_tick()) as u32;
                    host.pump_mut().run(delta);
                    state.last_tick = s;
                    // L4 (run 20261101-1852): expire due actions BEFORE the
                    // recompose so a finished animation restores the actor's
                    // last stance + mood (the composite-writer resume law,
                    // readout L4 §2 — the stance store is the actor table).
                    state.expire_due_actions();
                    // THE 33e/W46/V2 DRAINS (PARITY-7 + REMEASURE-WAVES):
                    // state ops whose caption boundary crossed fire once
                    // (the armed-slot fire-once); the §1 bank pacers draw
                    // their window's walk art on the 45-tick holds (and
                    // drop it at the release crossing); glides whose
                    // stepper ran out restage their slot (the walk-end
                    // notify — the op-12 latch consume + the
                    // boundary-crossing ring re-stamp).
                    state.drain_due_state_ops(s);
                    state.tick_walk_bank(s);
                    state.tick_mouth_census(s);
                    state.drain_walk_ends(s);
                    recompose(&state, cels, host);
                    progress(WalkProgress::Surface { tick: s, state: &state }, host.frame());
                }
                // pump the host up to the stamp (integer ticks; u16 wrap law)
                let delta = tick.wrapping_sub(host.now_tick());
                host.pump_mut().run(delta as u32);
                // THE 33e/W46/V2 DRAINS at the apply stamp (PARITY-7 +
                // REMEASURE-WAVES): fires, bank-pacer draws and walk-end
                // restages whose boundary crossed by this tick land
                // BEFORE the command applies (the engine's pump order —
                // the armed-slot drain runs at the tick crossing, the
                // dispatch pass after it).
                state.last_tick = tick;
                state.drain_due_state_ops(tick);
                state.tick_walk_bank(tick);
                state.tick_mouth_census(tick);
                state.drain_walk_ends(tick);
                let ev_len = events.len();
                apply(cmd, tick, &mut state, events, cels, host)?;
                // THE ACTN SND CUES (scout-iaction-sfx): the apply just
                // pushed ActionSnd events for an armed action's schedule —
                // place each through the SAME strict queue as op-5 (the
                // engine posts them as thing-records on the one queue;
                // the tick is fire+offset, the queue may push later).
                for ev in &events[ev_len..] {
                    if let TimelineEvent::ActionSnd { tick: st, sound_id } = ev {
                        timeline.emit_action_snd(*st, *sound_id);
                    }
                }
                // A new para line re-arms the mood slots (the engine's
                // per-line arm set, first op-2 wins) and arms the speech
                // mouth for its bound LUT window (readout 000 §2 — the v0
                // arm law, kept: the in-line snapshots consume the window).
                // INJECTED paras (ticket A1): the bound window is the
                // sentinel MARKER pair here — the real window only exists
                // after the text crossing's rebase, so the op-7 arms
                // NOTHING (no mouth, no para_window) and the post-crossing
                // arm installs the final window + per-phoneme stream.
                if cmd.op == 7 {
                    state.line_armed_moods.clear();
                    // THE SPEAK-START TEARDOWN (PARITY-7 — the recomp
                    // `set_speak_state` funnel :2653-2701): every speak
                    // span start clears the FIRED pose-family commit (the
                    // frame pin rides the reset) and promotes every
                    // pending op-12 latch dispatched strictly before this
                    // tick (the same strict `<` guard — a same-tick op-12
                    // stays unpromoted).
                    state.clear_talk_commits();
                    state.promote_latches(state.last_tick);
                    let injected = bound_window.is_some_and(|w| w.0 >= crate::paras::MARKER_BASE);
                    if let Some((start, end)) = bound_window.filter(|_| !injected) {
                        let slot = cmd
                            .args
                            .first()
                            .and_then(|a| a.parse::<i16>().ok())
                            .unwrap_or(0);
                        state.para_window = Some((start, end));
                        // THE TTS-ANCHORED FLIP WINDOW (REMEASURE-WAVES —
                        // recomp `flip_window(cid)` play_hhi.rs:3028-3036 +
                        // `reanchor_events` :3039-3063): the mouth follows
                        // the AUDIO's golden windows, not the caption
                        // binds; the para window stays the timing channel.
                        let mw = crate::walk::arm_window(
                            state.mouth_flip_windows,
                            slot,
                            (start, end),
                        );
                        let mut arm = crate::mouth::MouthArm::uniform(slot, mw.0, mw.1);
                        // THE LUT-PACED MOUTH'S TEXT (scout-h-face-gov
                        // §6.4): the line's own text — the fallback word
                        // count never consults the demo oracle (the
                        // line_text block may run before this arm).
                        if let Some((_, text)) = &line_text {
                            arm.text =
                                text.chars().filter(|c| !c.is_control()).collect();
                        }
                        state.mouth = Some(arm);
                        recompose(&state, cels, host);
                    } else {
                        // Injected (the post-crossing arm owns the mouth)
                        // or unbound: nothing arms here.
                        state.para_window = None;
                        state.mouth = None;
                    }
                }
                // one WM_TIMER drain per applied slice (the FUN_1098_015b body)
                host.tick_once();
                // A freshly armed glide contributes its start/mid/end probe
                // ticks to the surface ahead of the cursor (the walk-in's
                // own evidence frames; ticks already consumed or present
                // are kept).
                for g in &state.glides {
                    if surfaced_glides.insert((g.slot, g.start)) {
                        let mid = g.start.wrapping_add(g.ticks / 2);
                        let end = g.start.wrapping_add(g.ticks);
                        for t in [g.start, mid, end] {
                            if let Err(pos) = surface.binary_search(&t) {
                                if pos >= surface_pos {
                                    surface.insert(pos, t);
                                } else if std::env::var_os("HWH_PROBE_GLIDE").is_some() {
                                    eprintln!("probe {} skipped pos {} surface_pos {}", t, pos, surface_pos);
                                }
                            } else if std::env::var_os("HWH_PROBE_GLIDE").is_some() {
                                eprintln!("probe {} already in surface", t);
                            }
                        }
                        if std::env::var_os("HWH_PROBE_GLIDE").is_some() {
                            eprintln!(
                                "armed glide slot {} start {} mid {} end {} at tick {} from {:?} to {:?} hold {} skip {} pace2 {}",
                                g.slot, g.start, mid, end, tick, g.from, g.to, g.hold, g.skip, g.pace2
                            );
                        }
                    }
                }
                // LAW #6 site 2 — THE CONTINUOUS SURFACE: every LIVE
                // action's end tick (fire + total) joins the snapshot
                // surface, so the END/RESTORE lands at its true tick on the
                // frame timeline even between command stamps (the engine's
                // per-tick drain restores the stance at fire+total —
                // hh16_raw.c:7187-7580; quantizing expiry to the next
                // COMMAND stamp held the scout's laugh pose long past its
                // end). The video surface (every tick) already carries the
                // tick — the insert dedups; a sparse --frames surface gains
                // exactly the restore evidence frame.
                for a in state.actors.values() {
                    if let (Some(act), Some(fire)) = (&a.action, a.action_fire) {
                        if state.last_tick.wrapping_sub(fire) as u32 >= act.total_ticks {
                            continue;
                        }
                        let end =
                            fire.wrapping_add(act.total_ticks.min(u16::MAX as u32) as u16);
                        if surfaced_actions.insert((a.slot, end)) {
                            if let Err(pos) = surface.binary_search(&end) {
                                if pos >= surface_pos {
                                    surface.insert(pos, end);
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
            timeline.close_line(para_line);
            // THE SPEECH-STOP PROMOTION (PARITY-7 — the recomp
            // `speak_stop` :3084-3102): a line's completion is the stop —
            // EVERY pending op-12 latch dispatched strictly before this
            // tick renders (the strict `<` keeps a same-tick latch
            // unpromoted).
            state.promote_latches(state.last_tick);
            // LAW #1 — THE TITLE'S LIFETIME IS ITS LINE: a text-less title
            // armed the persist sentinel at its op-9; when a LATER line
            // with blocking content exists, the sentinel is replaced with
            // this line's own completion (the next content line unit's
            // arrival — the executor advancing past the title's line).
            // demo T2: 3240 = the golden clear (its restage lands on the
            // same tick, both readings coincide). The play's OPENING-line
            // text-less title never arms the sentinel (the PLAY-OPEN
            // POSTER, PARITY-2 — golden: cleared at playback start), and
            // a title whose every later line is bare async riders — or
            // the play's actual last line — keeps the sentinel (demo THE
            // END, 25 golden frames). The R3 inline-text titles never
            // carry the sentinel (stamp+60 at the op-9) — untouched.
            let later_content = line_content[li + 1..].iter().any(|&c| c);
            if later_content {
                let completion = timeline.lines.last().map(|rec| rec.completion);
                if let (Some((_, until)), Some(completion)) =
                    (state.title_active.as_mut(), completion)
                {
                    if *until == crate::timeline::TITLE_PERSIST_TICKS {
                        *until = completion;
                    }
                }
            }
            // The executor's computed window stays on the timeline (the
            // op-1 law reads it there); the MOUTH arm happened at the op-7
            // (the v0 surface law — the in-line snapshots consume it).
    }
    // Post-loop drain: surface ticks after the LAST command's stamp are
    // still the snapshot surface — the walk contract is progress at
    // EVERY requested tick ("recompose + progress at each requested
    // tick"), and a surface ending beyond the final stamp (e.g. the
    // 005 static probe) must render the as-of state there. The demo
    // run leaves no leftover ticks (its surface ends at the final
    // 4830 stamp), so this is a no-op for the demo surface.
    while surface_pos < surface.len() {
        let s = surface[surface_pos];
        surface_pos += 1;
        let delta = s.wrapping_sub(host.now_tick()) as u32;
        host.pump_mut().run(delta);
        state.last_tick = s;
        // THE END LAW's draw catch-up, same as the in-loop surface arm: a
        // surface tick past the last command still lands on the restored
        // stance (the L4 law — an expired-but-untouched action must not
        // keep drawing its body; ticket A2 extends the sweep to the drain,
        // the one remaining pre-recompose gap).
        state.expire_due_actions();
        // THE 33e/W46/V2 DRAINS (PARITY-7 + REMEASURE-WAVES) — same as
        // the in-loop surface arm.
        state.drain_due_state_ops(s);
        state.tick_walk_bank(s);
        state.tick_mouth_census(s);
        state.drain_walk_ends(s);
        recompose(&state, cels, host);
        progress(WalkProgress::Surface { tick: s, state: &state }, host.frame());
    }
    stats.commands = state.applied;
    stats.events = events.len();
    stats.last_tick = last;
    stats.ticks_monotonic = monotonic;
    stats.scene = state.scene;
    stats.actors_staged = state.actors.len();
    stats.para_unbound = timeline.take_notes();
    stats.lines = std::mem::take(&mut timeline.lines);
    stats.mouth_tables = std::mem::take(&mut mouth_tables);
    stats.cast_misses = cast_misses;
    Ok(stats)
}

/// THE STATE-OP FIRE LAW (round 125, the char-ride form): a para record
/// fires at the head of the WORD-GROUP its text position rides — the
/// last boundary whose CHARACTER is at or before the record's consumed-
/// text char. The 21-char word-group (the caption word granularity,
/// `speech::chop`) is the fired-slot drain granularity: the engine
/// drains state ops at the mouth's word flips, NOT at the 76-char
/// caption pages (MAX_SPAN) and not at the row onsets alone (the
/// bioclass hip fires mid-row 10). The bioclass 33e Susan lane pins the
/// chain: consumed chars 0/17/133 of 207 ride group heads 1171/1190/
/// 1438 = the golden books (1171-1206, cel 15352), hip (1206-1371,
/// 15152) and base (1376-1516, 15452) windows — every window inside its
/// golden, all three records.
fn snap_state_fire(law_char: u32, window: (u16, u16), boundaries: &[(u32, u16)]) -> u16 {
    // LAST-HEAD (round 134 adjudication): the record rides the group
    // that OPENS at the last head at/before its char. Containment
    // (first head ≥ char) scored 9.2415 vs 9.0772 — hip lands a
    // group late. Census: hip (char 17) rides the head-0 group,
    // fires ~1190, drains 1206 = golden onset; base rides the row-
    // 10 last-group head (grid W16).
    let mut fire = window.1;
    for &(c, t) in boundaries {
        if c > law_char {
            break;
        }
        fire = t;
    }
    fire
}

/// The run rows' word-group boundary set in RUN-GLOBAL consumed-text
/// chars (the recomp `sched_pages` shape, arm_timing_law test
/// :4149-4172): every row onset `(run_char, s)` plus the row's word-
/// group chops `(run_char + span_char, proportional tick on the row's
/// display window)`. Returns `(boundaries, base)` — `base` is the
/// run-char of the para's own row (the row starting at the para window
/// start); the record's para-relative consumed char rides at
/// `base + char`, so the row's own onsets align with the para stream
/// (the bioclass head record's char 0 = the run row's onset = 1171).
fn para_run_boundaries(
    lut: Option<&crate::paras::RuntimeWindows>,
    lo: usize,
    hi: usize,
    para_start: u16,
) -> (Vec<(u32, u16)>, u32) {
    let mut boundaries = Vec::new();
    let Some(lut) = lut else {
        return (boundaries, 0);
    };
    let mut run_char = 0u32;
    let mut base = 0u32;
    for i in lo..=hi.min(lut.segs.len().saturating_sub(1)) {
        let &(_, s, e, ref key) = &lut.segs[i];
        if s >= crate::paras::ERRATA_BASE || e <= s || key.is_empty() {
            continue;
        }
        if s == para_start {
            base = run_char;
        }
        let next_onset = (i < hi)
            .then(|| lut.segs.get(i + 1).map(|&(_, ns, _, _)| ns))
            .flatten()
            .filter(|&n| n > e);
        let window_end = next_onset.unwrap_or(e);
        boundaries.push((run_char, s));
        let spans = crate::speech::chop(key.as_bytes(), grid_w());
        if spans.len() > 1 {
            let total: i64 = spans.iter().map(|&(a, b)| (b - a) as i64).sum();
            let window = (window_end as i64 - s as i64).max(1);
            let mut cum = 0i64;
            for (k, &(a, b)) in spans.iter().enumerate() {
                if k == 0 {
                    cum = (b - a) as i64;
                    continue;
                }
                let lead = std::env::var("HWH_GLEAD")
                    .ok()
                    .and_then(|v| v.parse::<i64>().ok())
                    .unwrap_or(0);
                let raw = if std::env::var("HWH_GRIDC").is_ok() {
                    s as i64 + (2 * window * cum + total) / (2 * total)
                } else {
                    s as i64 + (window * cum) / total
                };
                let t = (raw - lead).max(s as i64 - 12);
                boundaries.push((run_char + a as u32, t as u16));
                cum += (b - a) as i64;
            }
        }
        run_char += key.trim().chars().count() as u32 + 1;
    }
    (boundaries, base)
}

/// Grid width knob for the bioclass word-group census (round 130,
/// measured sweep): 12/14/16/18 all score the same 9.2516 at the
/// 1689-pair chain (the fired-slot DRAIN quantizes every ≤18 grid to
/// the same mouth group); 21 = 9.2602, 24 = 9.2555. HWH_GRIDW
/// overrides; the law rides ≤18 chars:
fn grid_w() -> usize {
    std::env::var("HWH_GRIDW").ok().and_then(|v| v.parse().ok()).unwrap_or(16)
}

/// Char-axis shift (round 131 census law, measured): the engine's
/// voice clock counts the JOINED caption stream — the `trim + " "`
/// joiners of the recomp bind walk are not consumed chars. Sweep:
/// GSHI 2/4/6/8 = 9.0772 plateau | 10 = 9.0826 | 12–18 = 9.1012 |
/// 22/32 = 9.145 | 0 = 9.2516. Default 6 (plateau middle);
/// HWH_GSHI overrides for experiments.
fn gshi() -> u32 {
    std::env::var("HWH_GSHI").ok().and_then(|v| v.parse().ok()).unwrap_or(0)
}

/// The para's own pagination in para-relative chars (the unbound-run
/// fallback of the word-group law): the caption pages the para paginates
/// into, each at its consumed-char head. A single-row para degenerates
/// to `(0, w0)` — every record on it rides the para onset (the demo's
/// 50-tick rows keep every record in its own window).
fn para_page_boundaries(text: &str, window: (u16, u16)) -> Vec<(u32, u16)> {
    let mut boundaries = Vec::new();
    let mut cum = 0u32;
    for p in crate::captions::pages_over_window(text, window.0, window.1) {
        boundaries.push((cum, p.start));
        cum += p.text.trim().chars().count() as u32 + 1;
    }
    boundaries
}

/// The para's record offsets + assembled text length (the recomp
/// `Para::action_offsets` / `para_record_text_offsets` walk,
/// play_hhi.rs:2512-2569): `bind_fragment` binds the raw bytes between
/// records as `trim(fragment) + " "`, an op-17 appends its SURFACE (no
/// joiner) to an open text, every other record attaches at the current
/// count; the OFFSET measures each record's text position from
/// AFTER the para-opening Speak record (0 from the line start when the
/// line carries no op-7) **counted in assembled-text characters** — the
/// voice's clock, not the raw stream bytes (the bioclass hip record sits
/// 17 chars into "Very funny Gary. Not…" = the word-group the golden
/// 15152 commit rides). Returns `(segment index, text offset)` pairs for
/// the line's command segments plus the assembled text length.
fn para_fire_offsets(
    segs: &[Segment],
    ls: usize,
    le: usize,
) -> (Vec<(usize, u32, u32, u32)>, u32) {
    let op7 = segs[ls..le]
        .iter()
        .position(|s| matches!(s, Segment::Command(c) if c.op == 7))
        .map(|p| p + ls);
    let start_i = op7.map_or(ls, |i| i + 1);
    let mut out = Vec::new();
    let mut consumed: u32 = 0;
    let mut engine_shift = 0u32; // joiners + surface deltas: chars the
    // engine clock omits vs the bind-walk count (round 132 law)
    let mut last_bind = 0u32; // chars of the fragment the last bind consumed
    for (k, seg) in segs[start_i..le].iter().enumerate() {
        let gi = start_i + k;
        match seg {
            Segment::Command(c) => {
                out.push((gi, consumed, engine_shift, last_bind));
                if c.op == 17 {
                    // op-17 contributes its SURFACE form (no joiner) to an
                    // open text (compile_act's WordReplace arm). The
                    // engine clock drops the replaced word AND its joiner
                    // and counts only the surface: shift += raw + 1.
                    if consumed > 0 {
                        if let Some(surface) = c.args.first() {
                            let slen = hwh_hhi::unescape(surface).chars().count() as u32;
                            consumed = consumed - last_bind - 1 + slen;
                            engine_shift += last_bind + 1;
                        }
                    }
                }
            }
            Segment::Text(bytes) => {
                // bind_fragment: the raw bytes since the previous record —
                // trimmed, +1 joiner when non-empty. The trailing fragment
                // binds too (compile_act's post-loop bind).
                let frag: Vec<u8> =
                    bytes.iter().copied().filter(|&b| b != b'\r' && b != b'\n').collect();
                let t = std::str::from_utf8(&frag).unwrap_or("").trim();
                if !t.is_empty() {
                    let n = t.chars().count() as u32;
                    consumed += n + 1;
                    engine_shift += 1; // the joiner is not a consumed char
                    // WORD PRECEDENCE (round 133): the record rides the
                    // word the voice is saying = the LAST WORD of the
                    // fragment bound immediately before the record.
                    last_bind = t
                        .rsplit(' ')
                        .next()
                        .unwrap_or(t)
                        .chars()
                        .count() as u32;
                }
            }
        }
    }
    (out, consumed)
}

/// Does the line `[ls, le)` carry a TAIL op 9 (a title with no meaningful
/// text after it)? See the head-gate group law in the walk.
fn tail_title(segs: &[Segment], ls: usize, le: usize) -> bool {
    let meaningful = |s: &Segment| match s {
        Segment::Text(bytes) => bytes.iter().any(|&b| b >= 0x20 && b != b'\r' && b != b'\n'),
        _ => false,
    };
    let mut has_title = false;
    for s in &segs[ls..le] {
        match s {
            Segment::Command(c) if c.op == (9 | 8) => has_title = true,
            Segment::Text(_) if meaningful(s) => return false, // text after → no tail title
            _ => {}
        }
    }
    has_title
}

/// The HEAD-GATE adjacency law (timeline module header): `segs[si]` is an
/// op 5 in the line `[ls, le)` and it belongs to the head one-shot group
/// iff NO Text precedes it in the line AND every command between it and
/// the line's first blocking part — the first Text segment, the TAIL op 9
/// (a title with no text after it), or the line end — is an op 5.
fn head_gate_run(segs: &[Segment], ls: usize, si: usize, le: usize) -> bool {
    // MEANINGFUL text (module comment): the bare `\r` runs between commands
    // are stream structure, never para text.
    let meaningful = |s: &Segment| match s {
        Segment::Text(bytes) => bytes.iter().any(|&b| b >= 0x20 && b != b'\r' && b != b'\n'),
        _ => false,
    };
    // no text before si WITHIN THE LINE?
    for s in &segs[ls..si] {
        if meaningful(s) {
            return false;
        }
    }
    for j in si + 1..le {
        match &segs[j] {
            Segment::Text(_) if meaningful(&segs[j]) => return true, // the group runs to the text
            Segment::Command(c) => {
                if c.op == 5 {
                    continue;
                }
                if c.op == 9 {
                    // The tail title is a blocking part only when no text
                    // follows it (else it is a mid-line draw — L0's case:
                    // the bed stays a bed, the title draws at arrival).
                    let tail_title = !segs[j + 1..le].iter().any(meaningful);
                    return tail_title;
                }
                return false;
            }
            _ => {}
        }
    }
    true // the group runs to the line end (the beat case)
}

/// The play's STAGE-DIRECTION text keys (ticket A1): the normalized chunk
/// head texts — meaningful text in a line that opens with NO op-7 (the
/// same classification the walk binds through
/// `Timeline::bind_direction`). The synthesis pre-pass
/// (`hwh-play-audio --voice-engine`) skips these keys: directions are
/// silent instructions, never voiced (owner finding #1).
pub fn stage_direction_keys(play: &hwh_hhi::Play) -> std::collections::BTreeSet<String> {
    let mut out = std::collections::BTreeSet::new();
    for chunk in play.chunks() {
        let segs = &chunk.segments;
        let mut ls = 0usize;
        let mut ranges: Vec<(usize, usize)> = Vec::new();
        // The walk's own line split (op-7 starts a line; op-18/16 close).
        let mut has_text = false;
        let mut has_title = false;
        let mut has_stage = false;
        for (i, seg) in segs.iter().enumerate() {
            match seg {
                Segment::Text(bytes) => {
                    if bytes.iter().any(|&b| b >= 0x20 && b != b'\r' && b != b'\n') {
                        has_text = true;
                    }
                }
                Segment::Command(c) => match c.op {
                    7 => {
                        if i > ls {
                            ranges.push((ls, i));
                        }
                        ls = i;
                        has_text = false;
                        has_title = false;
                        has_stage = false;
                    }
                    9 | 8 => has_title = true,
                    18 | 16 => {
                        let closes = has_text || has_title || has_stage;
                        has_stage = true;
                        if closes {
                            ranges.push((ls, i + 1));
                            ls = i + 1;
                            has_text = false;
                            has_title = false;
                            has_stage = false;
                        }
                    }
                    5 => {
                        if let Some(id) = c.args.first().and_then(|a| a.parse::<i16>().ok()) {
                            if crate::timeline::is_soundtrack(id) {
                                has_stage = has_stage || has_text || has_title;
                            }
                        }
                    }
                    _ => {}
                },
            }
        }
        if ls < segs.len() {
            ranges.push((ls, segs.len()));
        }
        for (ls, le) in ranges {
            // Direction = the line opens with NO op-7 and carries
            // meaningful text (the walk's chunk-head branch).
            let opens_op7 = matches!(&segs[ls], Segment::Command(c) if c.op == 7);
            if opens_op7 {
                continue;
            }
            let mut text = String::new();
            for seg in &segs[ls..le] {
                match seg {
                    Segment::Text(bytes) => {
                        text.push_str(&String::from_utf8_lossy(bytes))
                    }
                    Segment::Command(c) if c.op == 17 => {
                        if let Some(surface) = c.args.first() {
                            let spoken: String = hwh_hhi::unescape(surface)
                                .chars()
                                .filter(|c| !c.is_control())
                                .collect();
                            text.push_str(&spoken);
                        }
                    }
                    _ => {}
                }
            }
            let key = crate::paras::normalize_para_text(&text);
            if !key.is_empty() {
                out.insert(key);
            }
        }
    }
    out
}

/// The play's PARA SPEAKER VOICES (ticket 000 scope 2 — the character→
/// voice law): the normalized para text → the speaker's `Char:` voiceType.
///
/// LAW (decomp-cited chain, every cite binary-verified 2026-11-02):
/// 1. The `Char:` line's field 5 is the character's voiceType
///    (HHI_FORMAT.md §2; seg 11c0 scanf
///    `s__s__s__02d..4d_11c0_4e3f` — `hwh_hhi::character::Character`).
/// 2. Speech is op-7-bound text (HHI_FORMAT.md op-7 law): the op-7's first
///    argument is the speaking character's slot id, and the para text
///    follows it (`para_texts` — the walk's own attachment law).
/// 3. MAIN16 sends the personality VERBATIM: seg 1130 pushes the voice
///    block's word at +0x26 straight into SVSetPersonality —
///    `1130:063e push word ptr es:[bx+0x26]` → `1130:0642 lcall [0x8df8]`
///    (SVSetPersonality@8), followed by `+0x10 → [0x8de0]` SVSetRate and
///    `+0x14 → [0x8de4]` SVSetPitch; the return value is not checked.
/// 4. The Win16 engine accepts the index 0..=0x13 and REJECTS anything
///    higher WITHOUT copying a record — svtts.dll seg 1:
///    `ce14 mov cx,[bp+6]; ce17 cmp cx,0x13; ce1a ja → error 0x1b62`,
///    in-domain `push 0x6a; call 0xc580` (the row copy). So voiceType IS
///    the personality-table index (0-based, the engine's own domain), and
///    a voiceType ≥ 20 leaves the engine on its previous row (the failed
///    call never copies; the fresh engine's row is the open default 0).
///
/// Chunk-head lines (no op-7 — the walk's direction classification) are
/// the NARRATOR's: character 0 is always the Narrator (HHI_FORMAT.md §2).
/// The map's keys are the same `normalize_para_text` identities the LUT /
/// manifest carry, so the synthesis pre-pass looks each para's voice up by
/// the exact identity it synthesizes.
pub fn para_speaker_voices(play: &hwh_hhi::Play) -> std::collections::BTreeMap<String, i32> {
    // Character 0 (the Narrator) is the direction-line voice; the corpus
    // always carries slot 0, so the fallback chain below is defensive.
    let narrator_voice = play
        .characters()
        .find(|c| c.slot == 0)
        .or_else(|| play.characters().next())
        .map(|c| c.voice_type)
        .unwrap_or(0);
    let voice_of_slot = |id: i16| -> i32 {
        play.characters()
            .find(|c| c.slot == i32::from(id) || c.display_id == i32::from(id))
            .map(|c| c.voice_type)
            .unwrap_or(narrator_voice)
    };
    let mut out = std::collections::BTreeMap::new();
    for chunk in play.chunks() {
        let attached = para_texts(chunk);
        for (si, text) in attached.iter().enumerate() {
            let Some(text) = text else { continue };
            // Only op-7 attachments speak as paras (op-1 prefixes ride
            // their para's identity — same text, same voice).
            let Some(cmd) = chunk.segments.get(si) else { continue };
            let Some(speaker) = (match cmd {
                hwh_hhi::Segment::Command(c) if c.op == 7 => {
                    c.args.first().and_then(|a| a.parse::<i16>().ok())
                }
                _ => None,
            }) else {
                continue;
            };
            let key = crate::paras::normalize_para_text(text);
            if !key.is_empty() {
                out.entry(key).or_insert_with(|| voice_of_slot(speaker));
            }
        }
    }
    // Direction keys are entries too (the walk's chunk-head classification
    // — `stage_direction_keys`'s law): the narrator voices them (the demo
    // golden DID speak the opening narration — the capture sidecar logged
    // vt=2 speech for it).
    for key in stage_direction_keys(play) {
        out.entry(key).or_insert(narrator_voice);
    }
    out
}

/// [`para_speaker_voices`] in STREAM ORDER (the same line-unit split): one
/// `(normalized_text, voiceType, is_direction)` per distinct text in play
/// order — the order the original engine's personality state experienced
/// the lines (the adapter replays it; ticket 000). `is_direction` marks
/// the chunk-head narrator lines (the golden-voiced directions the audio
/// surface places at their LUT windows, never injected).
pub fn para_voice_stream(play: &hwh_hhi::Play) -> Vec<(String, i32, bool)> {
    let narrator_voice = play
        .characters()
        .find(|c| c.slot == 0)
        .or_else(|| play.characters().next())
        .map(|c| c.voice_type)
        .unwrap_or(0);
    let voice_of_slot = |id: i16| -> i32 {
        play.characters()
            .find(|c| c.slot == i32::from(id) || c.display_id == i32::from(id))
            .map(|c| c.voice_type)
            .unwrap_or(narrator_voice)
    };
    let mut out: Vec<(String, i32, bool)> = Vec::new();
    let mut seen = std::collections::BTreeSet::new();
    for chunk in play.chunks() {
        let attached = para_texts(chunk);
        let segs = &chunk.segments;
        // The walk's line split (op-7 starts a line; op-18/16 close after
        // blocking content) — the same law as stage_direction_keys.
        let mut ranges: Vec<(usize, usize)> = Vec::new();
        let mut ls = 0usize;
        let mut has_text = false;
        let mut has_title = false;
        let mut has_stage = false;
        for (i, seg) in segs.iter().enumerate() {
            match seg {
                hwh_hhi::Segment::Text(bytes) => {
                    if bytes.iter().any(|&b| b >= 0x20 && b != b'\r' && b != b'\n') {
                        has_text = true;
                    }
                }
                hwh_hhi::Segment::Command(c) => match c.op {
                    7 => {
                        if i > ls {
                            ranges.push((ls, i));
                        }
                        ls = i;
                        has_text = false;
                        has_title = false;
                        has_stage = false;
                    }
                    9 | 8 => has_title = true,
                    18 | 16 => {
                        let closes = has_text || has_title || has_stage;
                        has_stage = true;
                        if closes {
                            ranges.push((ls, i + 1));
                            ls = i + 1;
                            has_text = false;
                            has_title = false;
                            has_stage = false;
                        }
                    }
                    5 => {
                        if let Some(id) = c.args.first().and_then(|a| a.parse::<i16>().ok()) {
                            if crate::timeline::is_soundtrack(id) {
                                has_stage = has_stage || has_text || has_title;
                            }
                        }
                    }
                    _ => {}
                },
            }
        }
        if ls < segs.len() {
            ranges.push((ls, segs.len()));
        }
        for (ls, le) in ranges {
            let opens_op7 = matches!(&segs[ls], hwh_hhi::Segment::Command(c) if c.op == 7);
            // The line's text: the op-7 attachment, or the chunk-head
            // direction's whole-line text (the walk's classification).
            let (text, is_direction, speaker) = match opens_op7 {
                true => {
                    let speaker = match &segs[ls] {
                        hwh_hhi::Segment::Command(c) => {
                            c.args.first().and_then(|a| a.parse::<i16>().ok())
                        }
                        _ => None,
                    };
                    let Some(speaker) = speaker else { continue };
                    let Some(Some(t)) = attached.get(ls) else { continue };
                    (t.clone(), false, Some(speaker))
                }
                false => {
                    let mut text = String::new();
                    for seg in &segs[ls..le] {
                        match seg {
                            hwh_hhi::Segment::Text(bytes) => {
                                text.push_str(&String::from_utf8_lossy(bytes))
                            }
                            hwh_hhi::Segment::Command(c) if c.op == 17 => {
                                if let Some(surface) = c.args.first() {
                                    let spoken: String = hwh_hhi::unescape(surface)
                                        .chars()
                                        .filter(|c| !c.is_control())
                                        .collect();
                                    text.push_str(&spoken);
                                }
                            }
                            _ => {}
                        }
                    }
                    (text, true, None::<i16>)
                }
            };
            let key = crate::paras::normalize_para_text(&text);
            if key.is_empty() || !seen.insert(key.clone()) {
                continue;
            }
            let vt = match speaker {
                Some(id) => voice_of_slot(id),
                None => narrator_voice,
            };
            out.push((key, vt, is_direction));
        }
    }
    out
}

/// Attach to each op 7 the text of the para it opens: the Text spans (plus
/// the op-17 SURFACE words, which render inline — readout 004 §1, 18/18
/// identity with durations.json) from the op 7 up to the next para
/// boundary (op 7/9/18 or chunk end). Sounds, poses, moods, moves and
/// visibility ops ride INSIDE the para (corpus-normal:
/// `<< 7 2 >>Bye! << 5 821 >>Gary, you still there?…`). Each op 1 (play
/// action, ticket 001) gets the PREFIX spoken BEFORE it — the same spans
/// from its para's op 7 up to the op 1 itself — the inline fire law's word
/// count ([`crate::timeline::ACTION_WORD_TICKS`]). Returns one entry per
/// segment index (`None` for every other segment; an op-1 with no
/// enclosing op-7 stays `None` — it rides the cursor).
///
/// THE PAGE JOIN (005 golden frames f00148/f00150): a mid-para command
/// (`<< 2 1 13 >>`, `<< 4 1 2 >>`, `<< 19 6 2 >>`…) starts a NEW caption
/// page — the golden band shows one page at a time ("Dr ?" then
/// "I thought you were still in Hawaii?") — and the durations.json
/// transcription joins those pages with a single space. The extraction
/// therefore leaves one space at every dropped mid-para command (op-17's
/// spoken word stays inline); `normalize_para_text` collapses the join so
/// authors who already spaced their riders bind identically.
/// The op-13 beat's row split inside a bound caption run
/// (PARITY-REFREEZE): the last run row whose key text lies fully BEFORE
/// the beat, when the beat sits strictly inside the run on a row
/// boundary. `segs` starts at the para's op-7 and runs to the chunk end —
/// the exact coordinates `para_texts` accumulates (op-17 renders its
/// surface word inline, every other mid-para command joins with one
/// space, op-7/9/18 close the para). A beat that lands mid-row or before
/// the first row's end cannot split at row granularity and keeps the
/// single stream. Other mid-para commands do not split (the
/// transcription page-join law keeps them as one space — the golden's
/// observable stream break here is the BEAT, the pause the original's
/// caption surface clears on).
fn beat_split_row(
    lut: &crate::paras::RuntimeWindows,
    segs: &[hwh_hhi::Segment],
    lo: usize,
    hi: usize,
) -> Option<usize> {
    let mut acc = String::new();
    let mut split_raw: Option<String> = None;
    for seg in &segs[1..] {
        match seg {
            Segment::Text(bytes) => acc.push_str(&String::from_utf8_lossy(bytes)),
            Segment::Command(c) => match c.op {
                7 | 9 | 18 => break,
                13 => split_raw = Some(acc.clone()),
                17 => {
                    if let Some(surface) = c.args.first() {
                        let spoken: String = hwh_hhi::unescape(surface)
                            .chars()
                            .filter(|c| !c.is_control())
                            .collect();
                        acc.push_str(&spoken);
                    }
                }
                _ => acc.push(' '),
            },
        }
    }
    let pre_norm = crate::paras::normalize_para_text(split_raw.as_deref()?);
    if pre_norm.is_empty() {
        return None;
    }
    // The last run row whose accumulated key chain prefixes the pre-beat
    // text — the rows fully spoken before the beat.
    let mut accn = String::new();
    let mut j = None;
    for k in lo..=hi {
        let mut cand = accn.clone();
        cand.push_str(lut.segs[k].3.as_str());
        if pre_norm.starts_with(cand.as_str()) {
            j = Some(k);
            accn = cand;
        } else {
            break;
        }
    }
    match j {
        Some(j) if (lo..hi).contains(&j) => Some(j),
        _ => None,
    }
}

fn para_texts(chunk: &hwh_hhi::Chunk) -> Vec<Option<String>> {
    fn surface_word(c: &hwh_hhi::Command, text: &mut String) {
        if let Some(surface) = c.args.first() {
            let spoken: String = hwh_hhi::unescape(surface)
                .chars()
                .filter(|c| !c.is_control())
                .collect();
            text.push_str(&spoken);
        }
    }

    let mut out: Vec<Option<String>> = Vec::with_capacity(chunk.segments.len());
    for (i, seg) in chunk.segments.iter().enumerate() {
        // The accumulation range: an op-7 spans to the next boundary; an
        // op-1 spans from its para's op-7 up to itself.
        let (start, end) = match seg {
            Segment::Command(c) if c.op == 7 => (i, chunk.segments.len()),
            Segment::Command(c) if c.op == 1 => {
                // Backward scan for the enclosing para's op-7 (a 9/18
                // boundary between the op-7 and the op-1 means no para).
                let mut k = None;
                for j in (0..i).rev() {
                    match &chunk.segments[j] {
                        Segment::Command(c) if c.op == 7 => {
                            k = Some(j);
                            break;
                        }
                        Segment::Command(c) if c.op == 9 || c.op == 18 => break,
                        _ => {}
                    }
                }
                match k {
                    Some(k) => (k, i),
                    None => {
                        out.push(None);
                        continue;
                    }
                }
            }
            _ => {
                out.push(None);
                continue;
            }
        };
        let mut text = String::new();
        for seg in &chunk.segments[start + 1..end] {
            match seg {
                Segment::Text(bytes) => text.push_str(&String::from_utf8_lossy(bytes)),
                Segment::Command(c) => match c.op {
                    // Para boundary: the next para / a stage cut / a title.
                    7 | 9 | 18 => break,
                    // op-17 surface word renders inline at the command
                    // position (display law: unescape, control chars draw
                    // nothing — same filter as the title surface).
                    17 => surface_word(c, &mut text),
                    // Any other mid-para command started a new caption page
                    // (the page join law in this fn's header): the pages the
                    // transcription joined with a space leave one space here.
                    _ => text.push(' '),
                },
            }
        }
        out.push(Some(text));
    }
    out
}
