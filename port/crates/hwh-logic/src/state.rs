// law: engine state for the MAIN16 playback band. The playback applier is
// unlocated (HHI_FORMAT.md:249-266, readout 003 §2.7 NOT-grounded #5), so
// the state shape is pinned by the SERIALIZER-verified opcode argument
// fields (HHI_FORMAT.md §4 table, byte-exact vs MAIN16.DLL 2026-10-09) plus
// the editor-recorder validation band: the recorders assert against a
// staged/offstage actor table ("Trying to ... offstage character" strings
// live in the FUN_1148_* recorder band, HHI_FORMAT.md:247-258), so dispatch
// maintains actors keyed by slot exactly as the op-18 records name them.
//
// State fields per opcode (HHI_FORMAT.md §4, field order re-keyed per
// readout 002 — pose is the 5th field, mood the 6th):
//   op 18 record `slot x y z pose mood` → position/pose/mood/z (raw signed
//        stage pixels; negatives are offstage and pass through unclamped —
//        placement.rs law, bioclass stages `6 -102 43 …`).
//   op 3 `slot x y` → absolute position.
//   op 15 `slot x y pose` → the ABSOLUTE walk start + POSE entry (readout
//        002 §1/§2: golden glide (237,54) → (115,50); the port's former
//        delta reading materialized (−122,−4) — mirrored, wrong side).
//   op 1 `slot pose`; op 2 `charId moodId` [VERIFY]; op 4 `slot facing`.
//   op 16 `slot state` → visibility (v0 applies AT DISPATCH — the doc notes
//        the real engine applies it at the para's speech completion,
//        FUN_1158_2daa +0x92, main16_raw.c:30228-30242; flagged in dispatch).
//   op 19 `slot state` → actor state (recorder FUN_1148_2dee).
//
// THE ACTION END/RESTORE LAW (owner 2026-11-01: "animations that play,
// then return them to their last stance + mood (mood affects eyes and
// base mouth, it is described in HHI files)"): an op-1 action runs for
// the ACTN script's own engine duration — `total_ticks`, the queued
// SetCel+Wait chain: op-0 cel frames post api+0x0c = SetCel + Wait(−1×
// speed) (`1020:1b35`; the invisible-actor arm posts api+0x24(1) = the
// SAME 1×speed, `1178:0420`), op-3 waits post api+0x24 = n×speed
// (`1020:1cca`), and the runner posts ALL frames in one pass
// (`1178:0501-0519`) — so the script self-terminates at
// fire + total_ticks(6) (zero corpus scripts carry the op-2 STOP frame).
// At that end the composite writer's NORMAL selection resumes: the actor
// table IS the stance store (the action path `1120:11f1` → its composite
// writer `1050:121b` writes only the legs proxy view+0x08 + the body; it
// never writes the table), so the resume re-stamps the LAST stance
// (body base+2, `1050:0425`) and re-applies the mood overlays — the EXPR
// eye base+10+w1(mood) and the EXPR.w2 mouth set — from the snapshot
// taken at fire. A state op for the char (2/4/16/19 — the armed-op set)
// or a restage ends the action EARLY (the existing clear law); the
// snapshot restore and the op's own update then compose exactly as the
// pre-action state would have.
//
// THE CYCLING DRAW LAW (the unfrozen handler, ticket A2 run
// 20261102-1424): while the action is live the actor's body shows the
// script's k-th SetCel frame — [`action_frame_cel`] walks the runner's
// one-pass queue: every cel frame holds 6 ticks from its queue position
// (`1020:1b35`), a wait frame holds the PREVIOUS cel for n×6 ticks
// (`1020:1cca`) — for a pure-cel script this is exactly k = (tick −
// fire)/6 over the frame list. Golden: 005 2fps f50-53 alternates two
// 'get angry and scream' torso poses (the L4 correction; readout
// 000 §3.3's "static" verdict scanned f36-45, stopping before f50).
//
// Scene/backdrop: `scene_backdrop_cel` (hwh-host::placement, [VERIFY]
// frame-verified law (scene+24)×10) with scene 68 special-cased to no
// backdrop (cel 920 does not exist in the SCENES* corpus — readout 006).
#![allow(dead_code)]

use std::collections::BTreeMap;

/// THE MOVE STEPPER SPEED (LAW #7 — MAIN16 `1178:0624`, tickets/016
/// §33i/§33k, `.stash/recomp/docs/WALK_STEPPER_SPEC.md` §6): the walk job's
/// step divisor `job+0x2b`. No MAIN16-side writer exists (exhaustive static
/// sweep) — [INFERENCE] engine-side init from actor `thing+0x2b`, default
/// 8. Demo crosscheck: Matt (237,54)→(115,50), dist 122.07, speed 8 →
/// N=15. [VERIFY] a per-actor speed override in the corpus.
pub const WALK_SPEED: u16 = 8;

/// THE MOVE STEPPER (LAW #7 — MAIN16 `1178:0624`): N = trunc(dist/speed)
/// over dist = √(dx²+dy²); the glide then walks one step per tick,
/// `x_i = x0 + (x1−x0)·i/N` (16-bit imul/idiv, C truncation, i = 1..N
/// INCLUSIVE — endpoint exact), LINEAR, no easing. Integer-honest here:
/// `isqrt(dx²+dy²)/WALK_SPEED` — `floor(isqrt(S)/s) == trunc(√S/s)` because
/// the interval [m/s, (m+1)/s) over m = isqrt(S) has width 1/s < 1 and can
/// only contain the integer m/s. Susan's corpus move (326,30)→(247,9):
/// dist √6682 ≈ 81.7 → N = 10; Matt's demo walk-in → N = 15.
pub fn stepper_ticks(from: (i16, i16), to: (i16, i16)) -> u16 {
    let dx = (i32::from(to.0) - i32::from(from.0)).unsigned_abs() as u64;
    let dy = (i32::from(to.1) - i32::from(from.1)).unsigned_abs() as u64;
    let s = dx * dx + dy * dy;
    (isqrt(s) / u64::from(WALK_SPEED)) as u16
}

/// Integer floor square root (Newton, exact at the fixpoint).
fn isqrt(s: u64) -> u64 {
    if s < 2 {
        return s;
    }
    let mut x = s;
    let mut y = x.div_ceil(2);
    while y < x {
        x = y;
        y = (x + s / x) / 2;
    }
    x
}

/// The armed speech mouth (readout 000 §2): the op-7 speaker bound to its
/// measured para window — ONE type with [`crate::mouth::MouthArm`], whose
/// module owns the open/closed evaluation law. Re-exported here because the
/// engine state carries it.
pub use crate::mouth::MouthArm;

/// The op-15 record awaiting its op-3 landing (the walk-in pair, readout
/// 002 §1): the op-15's `(x, y)` are the ABSOLUTE walk START and `pose`
/// its POSE entry. When the paired op-3 lands (same para line), the port
/// arms ONE glide `from = (x, y)`, `to = op-3 (x, y)` over the STEPPER's
/// N = trunc(dist/speed) ticks ([`stepper_ticks`], LAW #7 — MAIN16
/// `1178:0624`), starting at the walk line's ARRIVAL (the op-15's own
/// stamp is the glide's t0 — the direct-apply fallback in tests).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct PendingWalk {
    pub slot: i16,
    pub x: i16,
    pub y: i16,
    pub pose: i16,
    /// The op-15's stamp — the glide's t0.
    pub stamp: u16,
    /// The op-15's entering state (the actor was absent/hidden) — the
    /// paired op-3's glide carries it as its W46-RINGPRIM `entered`.
    pub entered: bool,
}

/// One 33e armed state op awaiting its caption-boundary fire (recomp
/// `PendingStateOp`, `hwh-logic/src/state_ops.rs:53-66` + the SlotDrain):
/// the engine arms the op into a per-kind slot of the actor's state
/// record and fires it ONCE at the guarded boundary crossing. op-2's
/// payload is both the mood value and the pose-list index; op-4's
/// ("Facing" in the parser — a legacy misnomer) payload is the pose-list
/// index only.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct PendingStateOp {
    /// Absolute tick of the caption boundary that fires this op.
    pub fire_tick: u16,
    /// The HHI opcode (2 = mood, 4 = facing/pose — the armed-slot kinds,
    /// recomp `JobKind::from_state_op`).
    pub op: u8,
    pub slot: i16,
    pub payload: i16,
}

/// One line's 33e fire cue (the word-group fire law, round 125): the
/// `(op, arg0)` record arms at its dispatch and fires at `fire` — the
/// head of the word-group its CONSUMED-TEXT char rides
/// (`dispatch::snap_state_fire` over the run rows' group onsets; the
/// recomp `arm_text_tick` + `snap_state_fire`, play_hhi.rs:2493-2509 /
/// :2664-2674, in its char-ride form).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct FireCue {
    pub op: u8,
    pub arg0: i16,
    pub fire: u16,
}

/// One armed linear glide — the engine's walk stepper job (LAW #7, MAIN16
/// `1178:0624`): the actor's DRAWN position walks `from → to` in
/// N = [`stepper_ticks`]`((from),(to))` steps, ONE STEP PER TICK from
/// `start` (catch-up bursts legal on the pump — the port's per-tick
/// recompose evaluates the same integer schedule, `hh16_raw.c:7187-7580`),
/// `x_i = from.0 + (to.0−from.0)·i/N` with C truncation, i = 1..N
/// INCLUSIVE (endpoint exact), LINEAR — no easing. ticks = 0 (dist < speed)
/// is the instant landing: position_at returns `to` from `start` on.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Glide {
    pub slot: i16,
    pub from: (i16, i16),
    pub to: (i16, i16),
    pub start: u16,
    pub ticks: u16,
    /// W46-RINGPRIM: the walk JOINED from offstage — the actor was
    /// absent/hidden when the walk materialized (the recomp's
    /// boundary-crossing entrance predicate: the whole-cast restage
    /// FUN_1170_1d5a runs at this walk's completion). The port keys it
    /// on the materialization entering state (the landed op-15 absolute
    /// start law makes the glide's `from` onscreen for corpus walk-ins;
    /// the recomp's `job.x0` offstage test is its own start-law's
    /// equivalent).
    pub entered: bool,
    /// THE WALK-V2 PIN PHASE (REMEASURE-WAVES — recomp `WalkState::
    /// hold_until`, play_hhi.rs:1462-1468 + `WalkDriver::arm` :1626-1660):
    /// the position stays PINNED at `from` (the START rec) while elapsed
    /// < `hold`; the translation releases at `start + hold`. 0 = no pin
    /// (the v1 shape and every dispatch-anchored window).
    pub hold: u16,
    /// The pre-advanced steps of a dispatch-anchored tabled window
    /// (recomp `arm()` :1636-1643: skip = floor((dispatch−release)/2)
    /// capped at N — the golden walk already ran them; they count
    /// toward the schedule/completion only, the drawn position stays at
    /// `from` until the first post-arm step lands, the recomp `cur`
    /// law play_hhi.rs:1449-1460).
    pub skip: u16,
    /// The τ=2 half-rate step pacing (recomp `vm.set_timescale(profile.
    /// timescale)` :1656-1657 — one step per 2 ticks, the measured
    /// golden 4.07px/t; `ticks` then carries hold + 2·(N−skip)). False
    /// = the frozen one-step-per-tick drain verbatim.
    pub pace2: bool,
}

/// One armed walk's §1 bank-pacer state (REMEASURE-WAVES — recomp
/// `WalkState`'s pacer fields, play_hhi.rs:1470-1490: `bank`, `pace_ix`,
/// `pace_next`, `paced`, `cleared`; the deferred art stop = the release
/// pin `art_stop()` :1492-1501). Keyed by walk slot; leaves with its
/// glide ([`EngineState::drain_walk_ends`]).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct WalkBank {
    pub slot: i16,
    /// The window's §1 walk-family bank, census draw order (empty banks
    /// never arm — they draw nothing and the family law renders).
    pub bank: &'static [i16],
    /// The next tick the pacer draws (armed+1 — recomp :1652).
    pub pace_next: u16,
    pub pace_ix: usize,
    /// Whether the pacer has drawn at all (only then does the release
    /// crossing carry a clear).
    pub paced: bool,
    /// The release crossing emitted (once).
    pub cleared: bool,
    /// True when the arm came from a release > dispatch window (the
    /// deferred class: the pacer draws IN PLACE at the START rec and
    /// stops at the release).
    pub deferred: bool,
    /// The last tick the pacer may draw: the release pin for the
    /// deferred class, unbounded for dispatch-anchored walks (the art
    /// rides the moving window to the walk end, where the restage
    /// clears it — recomp `art_stop` :1492-1501).
    pub art_stop: u16,
}

/// The v2 DRAWN step index at `elapsed` ticks past `start` (recomp
/// `WalkDriver::tick` :1698-1745 — the VM drains one record group per
/// tick past the release pin, the trailing wait(−1) scaled by the τ=2
/// profile timescale: post-arm step `skip+j` lands at `hold + 2j − 1`).
/// Until the first post-arm step lands (elapsed ≤ hold) the drawn
/// position is `from` — the START rec — even for a pre-advanced arm:
/// "a pre-advanced arm reports its from-point until a real step lands"
/// (the recomp `cur` law, play_hhi.rs:1449-1460 — the golden-past
/// steps never wrote the stage). `n` = the full step count (the v1
/// stepper N), `skip` the pre-advanced steps.
fn paced_step_index(elapsed: u32, hold: u16, skip: u16, n: u32) -> u32 {
    let hold = u32::from(hold);
    let landed = if elapsed > hold {
        (elapsed - hold).div_ceil(2)
    } else {
        0
    };
    if landed == 0 {
        0
    } else {
        u32::from(skip) + landed.min(n.saturating_sub(u32::from(skip)))
    }
}

impl Glide {
    /// The drawn stage position at `tick` — the stepper's i-th step
    /// (16-bit-safe elapsed; the integer schedule IS the engine's
    /// per-step truncation, LAW #7). ticks = 0 lands instantly.
    /// The v2 shape (`pace2`): the position pins at `from` through the
    /// hold phase, then steps at the half rate — step `skip+j` lands at
    /// elapsed `hold + 2j − 1` (the recomp VM's τ=2 wait law), so
    /// `ticks` carries `hold + 2·(N−skip)` and the drawn step index is
    /// [`paced_step_index`]. The v1 shape evaluates the same integer
    /// schedule one step per tick, byte-identical.
    pub fn position_at(&self, tick: u16) -> (i32, i32) {
        let elapsed = tick.wrapping_sub(self.start) as i32;
        if elapsed >= self.ticks as i32 {
            return (self.to.0 as i32, self.to.1 as i32);
        }
        let e = elapsed.max(0) as u32;
        // The interpolation denominator = the FULL step count N (the v1
        // `ticks`; v2 derives it: ticks = hold + 2·(N−skip)).
        let (step_i, denom): (u32, i32) = if self.pace2 {
            let full = (self.ticks.saturating_sub(self.hold)) as u32 / 2 + u32::from(self.skip);
            (
                paced_step_index(e, self.hold, self.skip, full),
                full.max(1) as i32,
            )
        } else {
            (e, i32::from(self.ticks.max(1)))
        };
        let dx = self.to.0 as i32 - self.from.0 as i32;
        let dy = self.to.1 as i32 - self.from.1 as i32;
        let step = step_i as i32;
        (
            self.from.0 as i32 + dx * step / denom,
            self.from.1 as i32 + dy * step / denom,
        )
    }
}

/// One TIMED frame of a live action's queue (the runner's one-pass
/// SetCel/Wait chain, `1178:0501-0519`): `cel` = the SetCel the frame
/// posts (`None` = a pure op-3 wait, `1020:1cca` — it holds the PREVIOUS
/// cel), `ticks` = how long the queue stalls here (cel = 1×speed = 6 via
/// api+0x0c `1020:1b35`; wait = n×speed). Zero-tick frames (snd, the
/// actor-command timed move) never enter — they stall nothing and draw
/// nothing.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ActionFrame {
    pub cel: Option<u32>,
    pub ticks: u32,
}

/// One active op-1 ACTION (readout 000 §3.3/§4, ticket 001; the CYCLING
/// draw law is the module header's second paragraph): the script's timed
/// frame queue + its engine duration, and the actor's body shows the
/// queue's k-th SetCel frame at `tick` ([`action_frame_cel`]).
///
/// FIELD LAW — plain decoded data, no encoding (the former encoded
/// `body_cel` word — `cel + ACTION_CEL_STRIDE × total_ticks` — existed
/// only because the L4 lane froze the op-1 handler; ticket A2 replaced it
/// with these fields exactly as the encode's own doc instructed). The cel
/// ids are the resolved BODY cels (the design's action's op-0 args,
/// remapped `(actnId/100)×1000 + arg%1000`, `1070:1b5b-1b9b` — X=5
/// torso-only cels, 13500-class). The LEGS underlay {design}003/004 is
/// NOT stored: it is derived at draw time from the same +50 arm predicate
/// (`1050:12af-12d7` cel = charId×1000 + (arm ? 4 : 3)). The queue is
/// non-empty and leads with a cel by construction: the op-1 handler arms
/// only a script that resolves ≥1 cel frame
/// (`CelResolver::action_script`), and a zero-queue script cannot arm.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ActiveAction {
    /// The timed queue in play order (one [`ActionFrame`] per
    /// queue-stalling frame; non-empty).
    pub frames: Vec<ActionFrame>,
    /// The script's engine duration in ticks at the default speed 6
    /// (Σ frame ticks: cel = 1×speed via api+0x0c `1020:1b35`, wait =
    /// n×speed via api+0x24 `1020:1cca`, snd = 0) — the END LAW's Δ: the
    /// action ends at fire + total_ticks. The last queue frame holds
    /// [fire+total−its ticks, fire+total), so the stance resumes AT
    /// fire+total.
    pub total_ticks: u32,
    /// The script's snd schedule at queue offsets —
    /// `(fire + offset, snd id)`; the walk emits the SoundCues
    /// (scout-iaction-sfx; the runner posts each through the strict
    /// thing queue at its script position, 0 ticks).
    pub snds: Vec<(u32, u16)>,
}

impl ActiveAction {
    /// The FIRST cel id in the queue (the static pre-cycling draw — the
    /// fire tick's body). `None` = the queue stalls before any SetCel
    /// (leading pure waits); the draw clamps to the first SOME cel per
    /// the ticket's static-first-cel arm, and a queue with NO cel at all
    /// cannot arm (`CelResolver::action_script` refuses it).
    pub fn first_cel(&self) -> Option<u32> {
        self.frames.iter().find_map(|f| f.cel)
    }
}

/// THE CYCLING DRAW LAW (pure; module header "THE CYCLING DRAW LAW"): the
/// body cel id a live action shows at `tick`. `fire` = the op-1's apply
/// stamp; `tick` = the recompose cursor (16-bit space — the same
/// wrap-safe subtraction as the END law). Walks the runner's ONE-PASS
/// queue in play order: each frame occupies [acc, acc+ticks) from the
/// queue's own accumulation; the LAST SetCel whose window contains the
/// elapsed time is the shown cel (a pure wait extends the previous
/// cel's hold, `1020:1cca`). For a pure-cel script every frame holds 6
/// ticks and this is exactly k = (tick − fire)/6 over the cel frames
/// (the golden f50-53 alternation is such a schedule). A tick behind the
/// fire stamp wraps to a huge elapsed — the END law expires such a record
/// before any draw, and the ≥ total clamp arms there (last shown cel).
/// Any queue prefix before the first SetCel (leading pure waits) shows
/// the FIRST cel (the ticket's static-first-cel arm — corpus-unreachable:
/// every script's first timed frame is a cel, pinned by the hwh-assets
/// census). `None` = the queue carries no SetCel at all (cannot arm —
/// unreachable through the handler).
pub fn action_frame_cel(act: &ActiveAction, fire: u16, tick: u16) -> Option<u32> {
    let elapsed = tick.wrapping_sub(fire) as u32;
    let mut shown = act.first_cel()?;
    let mut acc: u32 = 0;
    for f in &act.frames {
        if elapsed < acc {
            break;
        }
        if let Some(cel) = f.cel {
            shown = cel;
        }
        acc += f.ticks;
    }
    Some(shown)
}

/// The stance a live action restores at its end (the module-header END/
/// RESTORE law): pose + mood + facing + the materialization facing (the
/// +50 arm key — without it the restored body could flip mirror family).
/// Position/z/visibility/state are NOT stance: moves during the action
/// stand (the engine's action path never touches them either).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct StanceSnapshot {
    pub pose: i16,
    pub mood: i16,
    pub facing: i16,
    pub mat_facing: i16,
}

impl StanceSnapshot {
    /// The stance fields of `a` — the values the composite writers read
    /// (resolved_pose ← pose+mood; armed ← facing vs mat_facing).
    fn of(a: &ActorState) -> StanceSnapshot {
        StanceSnapshot {
            pose: a.pose,
            mood: a.mood,
            facing: a.facing,
            mat_facing: a.mat_facing,
        }
    }
}

/// The lifecycle record of one op-1 action (the view the END/RESTORE law
/// exposes): what began, when, and what it returns to. `cel` is the FIRST
/// cel (decoded — the queue's cycling schedule rides the live
/// `ActiveAction` on the actor); `legs` is the decoded underlay id.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ActionState {
    /// The FIRST action body cel (the X=5 torso band, e.g. 13500).
    pub cel: u32,
    /// The legs underlay id at fire: {design}003/004 by the FIRE-TIME arm
    /// (`1050:12af-12d7`).
    pub legs: u32,
    /// The fire tick (the op-1's apply stamp).
    pub started: u16,
    /// The stance restored at fire + total (the snapshot taken at fire).
    pub restore: StanceSnapshot,
}

/// One staged actor's engine record (the op-18 fields plus the actionset
/// state the later ops mutate).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ActorState {
    pub slot: i16,
    /// Raw signed stage pixels; offstage negatives legal (placement.rs law).
    pub x: i16,
    pub y: i16,
    pub pose: i16,
    pub mood: i16,
    /// Z-order: overlapping pixels resolve to the higher z (compositor law).
    pub z: i16,
    /// op 4 facing (`0` front, `1` left, `2` right, `3` back — doc "approx").
    pub facing: i16,
    /// field35 — the facing AT MATERIALIZATION (readout 002 §2: the +50 arm
    /// law is `+50 ⇔ field37 ≠ field35`, MAIN16 `1050:1fd7`): 0 for an
    /// op-18-staged actor (Gary school: staged OFF → op-4 6|2 ON → op-4
    /// 6|0 OFF); the UNSET WALK MARKER for an op-15/op-3 walk
    /// materialization — the op-15's materialized facing ≠ field35's
    /// staged default (readout 002 §2), and every demo op-4 (0/1/2) stays
    /// ≠ it, so the walk-in Matt's arm is ON from materialization THROUGH
    /// all his school poses (13152 → 13252 → 13152 → 13352, all +50).
    pub mat_facing: i16,
    /// op 16 visibility (v0: applied at dispatch — see module header).
    pub visible: bool,
    /// op 19 actor state.
    pub state: i16,
    /// The actor's ACTR design (scout-cast §5 — the RF-driven design law):
    /// resolved ONCE at staging from the play's Char table
    /// ([`EngineState::cast`], `cel_resolution::resolve_design`) and stored
    /// here — the cel law keys `design×1000 + variant×100 + pose(+50)`
    /// (MAIN16 `1050:1e3b`) on THIS id. 0 = unresolved (no ACTR row): the
    /// resolver's body query misses honestly and the actor never draws.
    pub design: u32,
    /// The active op-1 action (the CYCLING queue — see [`ActiveAction`]).
    /// Set by op 1, REPLACED by the next
    /// op 1, CLEARED by the next state op for this char (2 mood / 4 facing
    /// / 16 visibility-exit / 19 actor state — the armed-op set) and by
    /// restage (the actor table rebuilds). While set, the compositor draws
    /// the {design}003/004 legs underlay beneath the CYCLING action body
    /// ([`action_frame_cel`] — 6 ticks per SetCel, `1020:1b35`) and the
    /// speech mouth overlay is SUPPRESSED (golden: Dr X
    /// post-action frames f268-271 show ZERO changes despite his para
    /// running ~195 more ticks — readout 000 §3.3).
    pub action: Option<ActiveAction>,
    /// The fire tick of the live action (the END/RESTORE law): stamped by
    /// EVERY `EngineState::actor_mut(slot, (0, 0))` call — the state-op
    /// family sentinel (ops 1/2/4/16/19; corpus-unique: zero op-3/op-15
    /// records target (0,0), so moves never re-stamp a live fire). The
    /// op-1's OWN actor_mut call stamps `state.last_tick` = the op-1's
    /// apply stamp, BEFORE the handler assigns `.action` — so a live
    /// action's fire is exactly its op-1's stamp, survives mid-action
    /// moves (op-3/op-15 pass real coordinates), and a REPLACING op-1
    /// re-stamps (the new script starts from its own stamp).
    pub action_fire: Option<u16>,
    /// The stance captured at the action's fire — what the END/RESTORE law
    /// puts back at fire + total. Refreshed only while NO action is
    /// live (the pre-fire fields; actions never write the stance fields,
    /// so this is stable across the whole action and any same-slot
    /// chained op-1s).
    pub pre_action_stance: Option<StanceSnapshot>,
    /// W43-RING: the actor's position in the engine's 0x5648
    /// animation-thing ring (recomp `host_player.rs:101-108`): ascending
    /// seq = draw order (oldest BOTTOM, newest TOP). Stamped `++counter`
    /// at every stage entry — the op-8 opener placements in LIST order
    /// (recomp `opening_place` :3012-3034), an op-3 place / op-15 walk-in
    /// materialization of an offstage (absent or hidden) actor (recomp
    /// `move_to` :2744-2762, `abspos` :1083-1100), an op-16 re-show
    /// (recomp visibility drain :1516-1535) — and re-stamped SLOT-ASC
    /// ONLY at boundary-crossing entrance completions (the whole-cast
    /// restage FUN_1170_1d5a; w46-ringprim: parks/places/shots never
    /// restamp, recomp `shot` :2866-2905). The op-18 record z is never
    /// read by the engine draw path — NO z exists in it.
    pub ring_seq: u64,
    /// wave-21 op-12 facing latch (recomp `slot_state` :3035-3053):
    /// `<< 12 slot state >>` is an ABSOLUTE STAGE FACING — state 1 = face
    /// RIGHT, 2 = LEFT — recorded at DISPATCH here; it renders only once
    /// promoted into [`ActorState::facing_applied`] (the first speech
    /// stop/start strictly after dispatch — strict `<` — or the walk-end
    /// restage). v110 plays carry zero op-12 records, so this stays None
    /// there and the landed +50 arm law runs verbatim.
    pub op12_facing: Option<bool>,
    /// The op-12 dispatch tick (the strict-`<` promotion guard).
    pub op12_at: u16,
    /// The RENDERED op-12 facing: the latch promoted by the first later
    /// speech stop/start (recomp `speak_stop` :3084-3102 +
    /// `set_speak_state` :2653-2702) or the walk-end restage
    /// (`walk_end_restage` :1148-1187). When Some and the design has a
    /// measured authored base side ([`crate::state_ops::
    /// base_side_is_right`]) this — not the +50 arm — selects the drawn
    /// FILE: base family/frame when the applied side equals the authored
    /// side, the +50 twin when it contradicts.
    pub facing_applied: Option<bool>,
    /// The 33e pose-family commit, PERSISTENT form (the recomp
    /// immediate-path `pose_family`/`slot_pose` — `player.rs::mood`
    /// :2714-2743 + `commit_slot_pose` :1289-1313): the (family, frame)
    /// an UNPAGED line's op-2/op-4 commits; select_actor_art consumes it
    /// with top commit precedence. Never cleared by speech.
    pub pose_commit: Option<(i32, u32)>,
    /// The 33e pose-family commit, FIRED form (the recomp `talk_family` +
    /// `op_frame` — `fire_state_op` :1466-1510): speech-scoped — the fired
    /// op's commit, CLEARED at every speak span start (recomp
    /// `set_speak_state`: `talk_family = None; op_frame = None` for every
    /// actor).
    pub talk_commit: Option<(i32, u32)>,
    /// Per-instance initial facing — the FUN_1170_1c97 membership law
    /// (recomp `player.rs` `mirror_init` :223-236, writes :2914/:3028):
    /// true = the pre-mirrored idle twin (`..52`), false = facing right
    /// (`..02`). Defaults true (the corpus-constant projection: bioclass
    /// Gary 16152 / Susan 15152 whole-timeline pixel fits; demo Matt
    /// 13152). Rewritten by the op-8 opening placements (in-list → false:
    /// "starts on-stage, facing right", recomp `opening_place` :3012-3034)
    /// and by post-opening op-18 shot restages (the placement list IS the
    /// membership — listed → false, everyone else re-takes the mirrored
    /// initial, recomp `shot` :2912-2916). A v110 play's FIRST shot stages
    /// before any opener, so it only sets the cast and the mirrored
    /// initial stands (recomp `shot` :2906-2911 comment). Consumed ONLY by
    /// the v110 mirror fallback expression for the exception bodies
    /// 13/15/16 (see [`ActorState::v110_mirrored`]) — the op-12 applied
    /// latch outranks it, and the ring/op-12 machinery never reads it.
    pub mirror_init: bool,
    /// The actor completed a speak span (recomp `has_spoken`, set at the
    /// span's stop; never cleared). Selects the recomp `shot_pose` tier of
    /// the v110 family fallback over the listening-initial `(design, 0)`
    /// binding — the port's landed record-pose law IS the `shot_pose` tier,
    /// so only the pre-speech `(design, 0)` consult (and the talking
    /// `(design, -1)` consult) can move art, and only where the DB-residue
    /// table binds.
    pub has_spoken: bool,
    /// THE WALK-CEL SLOT (REMEASURE-WAVES — recomp `Player::set_walk_cel`
    /// :1181-1191, the v2 bank pacer's draw): the bank id the §1 pacer
    /// holds for this actor, drawn through select_actor_art's action_cel
    /// precedence (:524-531 — the id is ABSOLUTE, no family/frame/mirror
    /// law applies; an RF-absent id falls through to the family law).
    /// Last-writer-wins; the release crossing and the walk-end restage
    /// clear it (wave-26b :1152-1155 — a held act cel does not survive
    /// the restage; the release clear :1253-1264 — at the release tick
    /// the pacer STOPS, the family law draws the walk/stand art through
    /// the translation).
    pub walk_cel: Option<u32>,
    /// THE W42 CENSUS MOUTH STATE (REMEASURE-WAVES — recomp
    /// `StageActor::mouth_v20`/`mouth_class` :258-262): the per-utterance
    /// openness and the cached viseme class for a census-covered body.
    /// `class = None` = unstaged — NOTHING draws before the stream's
    /// first event (the observed first census row). The cache HOLDS
    /// across silence (never reset by a close — the census's 99.1%
    /// silent-hold law) and survives restages (record state; the
    /// [`Persisted`] tuple carries it).
    pub mouth_v20: u8,
    pub mouth_class: Option<u8>,
    /// The op-4 fam timeline the census selector re-reads per draw
    /// (recomp `mouth_fam` :267 + `mouth_fam_write` :1276-1281: the
    /// script op `<< 4 actor k >>` sets the record's mood field; the
    /// mouth fam = k+1, census-proven at the embedded fires — `<< 4 8 3
    /// >>` flips JJ to the fam-4 twin at census 1431). Default fam 1.
    pub mouth_fam: Option<u8>,
}

/// The unset walk-marker facing: an op-15/op-3 walk materialization stores
/// this in field35 — no real facing (0/1/2) equals it, so the +50 arm is
/// ON from materialization through any op-4 (readout 002 §2).
pub const WALK_MAT_FACING: i16 = -1;

impl ActorState {
    /// Build from an op-18 staging record (the staging fields are the
    /// record's ground truth; actionset fields start at their defaults).
    /// The design comes from the play's cast table (0 when the slot has no
    /// resolved ACTR row).
    pub fn from_placement(p: hwh_host::Placement, design: u32) -> ActorState {
        ActorState {
            slot: p.slot,
            x: p.x,
            y: p.y,
            pose: p.pose,
            mood: p.mood,
            z: p.z,
            facing: 0,
            mat_facing: 0,
            visible: true,
            state: 0,
            design,
            action: None,
            action_fire: None,
            pre_action_stance: None,
            ring_seq: 0,
            op12_facing: None,
            op12_at: 0,
            facing_applied: None,
            pose_commit: None,
            talk_commit: None,
            mirror_init: true,
            has_spoken: false,
            walk_cel: None,
            mouth_v20: 0,
            mouth_class: None,
            mouth_fam: None,
        }
    }

    /// The +50 arm (readout 002 §2): ON ⇔ the current facing ≠ the
    /// materialization facing (`1050:1fd7`). Gary school: staged (0,0) →
    /// off (16102); op-4 6|2 → 2≠0 on (16152); op-4 6|0 → 0=0 off (16102).
    /// Matt: walk materialization mat = the unset marker → ON always
    /// (13152 → 13252 → 13152 → 13352, all +50).
    pub fn armed(&self) -> bool {
        self.facing != self.mat_facing
    }

    /// The mood re-select (readout 002 §2): a measured mood row re-selects
    /// the POSE ENTRY (first-op-2-per-line mood — the walk drops same-line
    /// re-arms). Demo-scoped measured rows, design 13 only: 11→X2 (pose 1),
    /// 16→X3 (pose 2), 18→X1 (pose 0); unmapped moods (4/2 for Matt, every
    /// Gary mood) leave the staged pose — never generalized.
    pub fn resolved_pose(&self) -> i16 {
        crate::cel_resolution::mood_pose_of(self.design, self.mood).unwrap_or(self.pose)
    }

    /// The op-12 mirror law (wave-21, recomp `actor_mirrored` /
    /// select_actor_art's applied-latch arm): an APPLIED facing latch
    /// selects the drawn FILE against the body's authored base side —
    /// `applied != base` draws the +50 twin, `applied == base` the base
    /// frames. Unlatched actors and unmeasured bodies keep the landed +50
    /// arm law verbatim (`armed()` — v110 whole-timeline truth, and the
    /// v100 pre-latch default).
    pub fn op12_mirrored(&self) -> Option<bool> {
        self.facing_applied
            .zip(crate::state_ops::base_side_is_right(self.design))
            .map(|(right, base_right)| right != base_right)
    }

    /// The v110 mirror fallback expression (recomp `select_actor_art`
    /// :669-674 / `actor_mirrored` :736-738, verbatim): the 0563
    /// own-speak window plus the bodies 13/15/16 (Matt/Susan/Gary)
    /// instrument-derived exception — their initial-facing values are
    /// stack-garbled in the decomp (1060:1c97), so they render the
    /// pre-mirrored twins the whole timeline while `mirror_init` stands
    /// (the bioclass 16152/15152 and demo 13152 whole-timeline pixel
    /// fits; the school-window VM template matches for Matt). `speaking`
    /// = the actor is inside its own speak span (the port's armed mouth
    /// window). The op-12 applied latch outranks this at every consumer
    /// ([`ActorState::op12_mirrored`]).
    pub fn v110_mirrored(&self, speaking: bool) -> bool {
        speaking || (matches!(self.design, 13 | 15 | 16) && self.mirror_init)
    }

    /// THE END LAW test: has the live action's script run out by `now`?
    /// elapsed = now − fire (16-bit-safe); the last queue frame holds
    /// [fire+total−its ticks, fire+total), so the stance resumes AT fire+total.
    fn action_expired_at(&self, now: u16) -> bool {
        match (&self.action, self.action_fire) {
            (Some(act), Some(fire)) => {
                now.wrapping_sub(fire) as u32 >= act.total_ticks
            }
            _ => false,
        }
    }

    /// The RESTORE half of the END/RESTORE law: put the fire-time stance
    /// back and clear the lifecycle. True when it fired. Called at every
    /// [`EngineState::actor_mut`] entry (the op lands on the restored
    /// state) and from [`EngineState::expire_due_actions`].
    pub fn expire_due_action(&mut self, now: u16) -> bool {
        if !self.action_expired_at(now) {
            return false;
        }
        if let Some(snap) = self.pre_action_stance {
            self.pose = snap.pose;
            self.mood = snap.mood;
            self.facing = snap.facing;
            self.mat_facing = snap.mat_facing;
        }
        self.action = None;
        self.action_fire = None;
        true
    }

    /// The lifecycle VIEW as of `now`: `None` = no live action (never
    /// fired, already cleared by a state op / restage, or EXPIRED by the
    /// end law as of `now`). `cel` is the DECODED FIRST cel (the fire
    /// tick's body — the queue's cycling frames ride the live
    /// `ActiveAction` itself); `legs` keys the FIRE-TIME arm (the
    /// snapshot's facing pair), `restore` is the captured stance.
    pub fn action_lifecycle(&self, now: u16) -> Option<ActionState> {
        let act = self.action.as_ref()?;
        if self.action_expired_at(now) {
            return None;
        }
        let fire = self.action_fire?;
        let snap = self.pre_action_stance?;
        let design = self.design;
        Some(ActionState {
            cel: act.first_cel()?,
            legs: crate::cel_resolution::action_legs_id(
                design,
                snap.facing != snap.mat_facing,
            ),
            started: fire,
            restore: snap,
        })
    }
}

/// The engine state the dispatch walk maintains.
#[derive(Debug, Clone, Default)]
pub struct EngineState {
    /// Current scene id (the last op-18 `sceneId`).
    pub scene: i16,
    /// Resolved backdrop cel id; `None` = no-backdrop scene (68) or a scene
    /// whose (scene+24)×10 cel does not exist in the SCENES* corpus.
    pub backdrop_cel: Option<u32>,
    /// Resolved dressing cel id (row×10+1 — the engine's `[this+0x2c]`
    /// overlay field at MAIN16 `1178:1009..1023`, readout 000 §3): carried
    /// as backdrop+1; `None` = no-backdrop scene (68) or an unresolvable
    /// backdrop row. Whether the +1 cel actually exists keys the DRAW at
    /// resolution time (cel-exists law, readout 000 §2) — a missing cel
    /// resolves to no dressing, never an invented blit.
    pub dressing_cel: Option<u32>,
    /// The missing-backdrop placeholder-fill arm (the recomp shot law,
    /// `player.rs::stage_fill`): true when the current op-18's REAL
    /// feature (≠ the 68 stage clear) addresses a SCNE record absent from
    /// the RF corpus — the stage composes over the flat placeholder GRAY
    /// (the realized nearest entry to (113,111,111),
    /// `CelResolver::missing_fill_index`) instead of the near-black canvas
    /// fill. `false` = backdrop present or the explicit 68 clear (BLACK —
    /// demo 3135..3227, 005 1845/2430/3930 agree). Set by the dispatch
    /// op-18 arm; never set by direct-apply callers (default false).
    pub stage_fill_gray: bool,
    /// Actor table keyed by slot (op-18 rebuild + actionset mutation).
    pub actors: BTreeMap<i16, ActorState>,
    /// The play's cast (scout-cast §5): slot → ACTR design, resolved ONCE
    /// at walk start from the play's Char blocks through
    /// `cel_resolution::resolve_design` (the RF identity-tuple law).
    /// Staging ([`EngineState::restage`] + [`EngineState::actor_mut`])
    /// stamps each actor's `design` from here; 0 = unresolved (the honest
    /// miss — the actor never draws). Direct-apply tests seed it by hand
    /// (or via [`EngineState::load_cast`]).
    pub cast: BTreeMap<i16, u32>,
    /// The cast-resolution gaps: every Char slot whose design did not
    /// resolve (`resolve_cast`'s honest miss report — the actor never
    /// stages art; the id is never invented).
    pub cast_misses: Vec<String>,
    /// Tick stamp of the most recently applied command (integer counter
    /// view — the pump itself lives in the host; PLAN.md:25-31 no clocks).
    pub last_tick: u16,
    /// Commands applied so far (the walk's census).
    pub applied: usize,
    /// The active op-9 title surface: (display text, until-tick). LAW #1
    /// (scout-fseriallaws): the overlay lives the title LINE — set by op 9
    /// with the R3 hold (`line_text_after` → stamp+60) or the PROVISIONAL
    /// persist sentinel (final-line persistence; the walk binds every
    /// non-final text-less title to its line's completion at close_line);
    /// CLEARED BY RESTAGE — a scene change replaces the overlay (golden:
    /// title 2 vanishes exactly at the scene-20 shot, f00114 t3255).
    pub title_active: Option<(String, u16)>,
    /// The armed speech mouth (readout 000 §2) — see [`MouthArm`]. Cleared
    /// by restage (the engine's composite reset, `1050:2248`), replaced by
    /// the next bound op-7; its window end disarms the DRAW.
    pub mouth: Option<MouthArm>,
    /// The op-15 delta awaiting its op-3 (readout §3.3) — see
    /// [`PendingWalk`]. Cleared by restage or consumed by the matching op 3.
    pub pending_walk: Option<PendingWalk>,
    /// The armed glides (readout §3.3: the op-15/op-3 walk-in) — see
    /// [`Glide`]. Cleared by restage.
    pub glides: Vec<Glide>,
    /// The para window the current line rides in ([start, end) — set by the
    /// walk when a bound op-7 opens a para, readout 002 §1). The walk-in's
    /// glide start = window start − [`crate::timeline::SPEECH_LEAD_TICKS`]
    /// (the engine fires the line's move ops at the line's ARRIVAL). Cleared
    /// by restage and by an unbound op-7.
    pub para_window: Option<(u16, u16)>,
    /// The line's armed mood slots (the engine's ArmStateOp drops a
    /// same-class re-arm while the slot is armed — `1160:0345-034a`,
    /// readout 002 §1: the FIRST op-2 per line wins). Cleared per line
    /// (each op-7) and by restage.
    pub line_armed_moods: std::collections::BTreeSet<i16>,
    /// Runtime para-window oracle (durations.json) for NON-demo plays; when
    /// set it takes precedence over the baked demo table at the op-7
    /// binding (absent-SVTTS LUT replay, `paras::RuntimeWindows`).
    pub para_lut: Option<crate::paras::RuntimeWindows>,
    /// The walk's bound RUN row ranges `(lo_row, hi_row)` into
    /// `para_lut.segs`, in walk order (PARITY-REFREEZE: the caption
    /// stream's membership). A run-bound para holds its caption pages
    /// across the rows' transcription slack INSIDE the run and CLEARS at
    /// the run's last row end (the golden clears at every caption-stream
    /// end — para tails — pixel-probed ×3; exact-bound paras are their own
    /// single-row stream and never extend). Recorded at the pre-begin
    /// resolve (the bind consumes `used` exactly once there), reset per
    /// walk with the state.
    pub lut_runs: Vec<(usize, usize)>,
    /// The op-5 caption page surface (the DEMO page LUT, `captions::page_at`)
    /// is demo-corpus data: non-demo plays have no page transcription, so
    /// the walk disables the surface rather than drawing wrong content
    /// (ticket 001 — the absent-LUT state; [VERIFY] paging law stays open).
    pub captions_enabled: bool,
    /// THE INJECTED caption pages (ticket A1 — the owner's finding #2):
    /// pages the walk armed for the paras the runtime-LUT page path cannot
    /// draw — INJECTED paras (their table row is a sentinel marker, so
    /// `captions::runtime_page_at` never matches real ticks), FLOORED paras
    /// (no table row at all) and STAGE DIRECTIONS (their row was markered
    /// by the injection builder even though the direction never speaks).
    /// Each para's text pages over ITS EXECUTED window
    /// ([`captions::pages_over_window`] — the restored chop paging law).
    /// WAVE-2
    /// CLEAR LAW: under injection these pages are the caption source —
    /// the dispatch gates the runtime-LUT arm on `injected.is_empty()`,
    /// so a base row can never paint an armed gap (the bioclass
    /// never-clears defect); with no injection the field stays empty and
    /// the demo LUT / runtime-LUT paths run byte-identical (the
    /// zero-delta gate).
    pub caption_pages: Vec<crate::captions::RuntimePage>,
    /// The walk's stream-context feed for the op-9 SURFACE law (LAW #1):
    /// TRUE iff the line carries meaningful text AFTER the op-9 — that
    /// title takes the R3 hold (stamp+60; the demo/005 T1 anchor). A
    /// text-less title arms the PROVISIONAL persist sentinel, which the
    /// walk binds to the line's completion at close_line unless every
    /// later line is bare async riders (final-line persistence — THE END).
    /// The walk sets it per segment (it owns the stream adjacency); the
    /// engine field defaults false.
    pub line_text_after: bool,
    /// The walk's stream-context feed for the PLAY-OPEN POSTER law
    /// (PARITY-2, golden original-bioclass): TRUE while the walk applies
    /// the play's OPENING line unit (line index 0). A TEXT-LESS op-9 in
    /// that line is the theater's play-open surface — the original stages
    /// the scene and draws the title while waiting for the user's click,
    /// and the title clears when playback begins (bioclass golden frames
    /// p00036-p00385 show the title only pre-click; the yellow-pixel count
    /// drops 282→168 at frame 386, and durations.json playback_start_s
    /// 13.23 = frame 396.9 — zero title at any frame ≥ 386). In the walk
    /// window (playback, tick 0 = the click) that surface is therefore
    /// already cleared: the op-9 arms the overlay with `until = draw
    /// tick` (never visible). The op-8 opener titles (v100 user plays,
    /// jjfood golden f010: title VISIBLE during playback) never pass this
    /// arm, and an op-9 with text after keeps the R3 hold — untouched.
    /// The walk sets it per line unit (it owns the line index); the
    /// engine field defaults false.
    pub play_open_line: bool,
    /// The play's title-band cap top in WINDOW rows (readout 000 §4: the
    /// band is per-play measured — demo 134 [readout 002 §1 law]; 005 110
    /// = its crop rows 88..119 + the stage origin 21). See
    /// `hwh_host::text::draw_title`.
    pub title_band_origin: i32,
    /// The W43-RING monotone stamp counter — the 0x5648 ring position
    /// source (recomp `Player::ring_counter` :874-878). Tail-appended at
    /// every stage entry; re-stamped slot-ASC at boundary-crossing
    /// entrance completions.
    pub ring_counter: u64,
    /// The 33e armed state ops awaiting their caption-boundary fires
    /// (recomp `Player::pending_state_ops` + the SlotDrain, SLICE 33e):
    /// an op-2/op-4 of a page-bound para line arms here at dispatch and
    /// fires ONCE at its boundary crossing ([`EngineState::
    /// drain_due_state_ops`]). A same-(kind, slot) re-arm REPLACES the
    /// still-pending record (the engine's armed-slot cancel law,
    /// FUN_1158_02ea's drain pass `1160:0389`).
    pub pending_state_ops: Vec<PendingStateOp>,
    /// THE V100 CORPUS GATE (PARITY-7 — the recomp's own falsifier,
    /// play_hhi.rs:2231-2236 "demo's Matt band is the falsifier:
    /// committing there = +33 MAE bands"): the 33e pose-family commits
    /// and the boundary fires are the corpus v100 slice (the measured
    /// rosters — jjfood/philned/005); the v110 plays (demo/bioclass)
    /// keep the landed immediate stamps and art laws verbatim. Set once
    /// at walk start from the play header version.
    pub corpus_v100: bool,
    /// The play's first staging happened (recomp `opening_staged`,
    /// player.rs:2915/:2919): op-8 opener placements set it per record;
    /// the op-18 shot's membership rewrite of [`ActorState::mirror_init`]
    /// runs ONLY once it stands, so a v110 play's first (pre-Speak) shot
    /// stages the cast without a facing rewrite and the mirrored initial
    /// stands. Set by [`EngineState::restage`] after the rewrite decision.
    pub opening_staged: bool,
    /// The current line's 33e fire schedule (the walk's per-line arm map
    /// — the wave-30 arm-timing law): `(op, arg0) → fire tick` for the
    /// line's op-2/op-4 records, set by the walk when the line is a
    /// page-bound para and consumed by the dispatch arms. Empty = the
    /// landed immediate behavior (every non-LUT walk and every
    /// unbound/silent line — byte-identical).
    pub fire_sched: Vec<FireCue>,
    /// THE WALK-V2 SCHEDULING DATA (REMEASURE-WAVES — recomp
    /// `WalkDriver::profile`, play_hhi.rs:1503-1521): the per-play
    /// measured windows + the half-rate timescale; the frozen default
    /// keeps the port's landed one-step-per-tick stepper verbatim. Set
    /// once at walk start from the play-keyed selection
    /// ([`crate::walk::active_profile`]).
    pub walk_profile: crate::walk::WalkProfile,
    /// The active §1 bank pacers (one per walking actor with a non-empty
    /// census bank — see [`WalkBank`]).
    pub walk_banks: Vec<WalkBank>,
    /// THE TTS-ANCHORED FLIP-WINDOW SCOPE (REMEASURE-WAVES): the
    /// demo-measured audio windows ([`crate::walk::flip_window`]) are
    /// active for this play — the mouth arm overrides its window per
    /// speaker. The recomp's census mouth plays (jjfood/philned)
    /// intercept before the generic path; the port keys the same set.
    pub mouth_flip_windows: bool,
    /// THE W42 CENSUS MOUTH STREAMS (REMEASURE-WAVES — recomp
    /// `Player::mouth_law`): the play-keyed per-body event streams; when
    /// set, the census law OWNS the mouth lane for covered bodies (the
    /// viseme band never draws there). `None` = the frozen paths.
    pub mouth_census: Option<&'static [crate::mouth::MouthStream]>,
    /// THE TALKCEL LAW (the W43 facing records + the SPEC B fam arms +
    /// the W50 delivery fam-band — recomp `Player::talkcel_law` :925,
    /// wired by [`crate::talkcel::TalkCelProfile`] selection,
    /// play_hhi.rs:491-497): the play-keyed profile; the body-art twin,
    /// record-fam and delivery tiers read it per draw. `None` = the
    /// frozen paths byte-exact (every non-census play).
    pub talk_cel: Option<&'static crate::talkcel::TalkCelProfile>,
}

/// The stage pane width the ring's boundary-crossing predicate keys on
/// (recomp `player.rs::STAGE_W` :21-22): a glide whose SOURCE x lies
/// outside [0, 640) is a boundary-crossing ENTRANCE — its completion
/// restages the whole-cast ring slot-ASC (w46-ringprim).
pub const RING_STAGE_W: i32 = 640;

/// The record fields an op-18/op-8 rebuild preserves (recomp `shot`
/// rewrites the staging fields only — the ring seq, the op-12 latch set,
/// the applied facing, the pose-family commits and the W42 census mouth
/// state ride across; the class cache is thing state, it survives).
type Persisted = (
    u64,
    Option<bool>,
    u16,
    Option<bool>,
    Option<(i32, u32)>,
    Option<(i32, u32)>,
    bool,
    u8,
    Option<u8>,
    Option<u8>,
);

/// The W42 census mouth init for a staged actor (recomp
/// `MouthProfile::stage_all` :152-166 + the StageActor defaults): a
/// census-covered body takes its stream's authored rest v20 with the
/// class UNSTAGED (nothing draws before the stream's first event — the
/// golden shows no piece before a body's first row); uncovered bodies
/// default to the closed rest, also unstaged.
fn census_mouth_init(
    streams: Option<&[crate::mouth::MouthStream]>,
    design: u32,
) -> (u8, Option<u8>) {
    match streams.and_then(|s| s.iter().find(|st| st.body == design)) {
        Some(st) => (st.init_v20, None),
        None => (0, None),
    }
}

impl EngineState {
    pub fn new() -> EngineState {
        // The demo defaults (the corpus law): the caption page LUT ON, the
        // demo title band. Non-demo walks overwrite both: the band through
        // the per-play global (cel_resolution::set_title_band_origin — the
        // bins select before walking; readout 000 §4 measured 005 = 110).
        EngineState {
            captions_enabled: true,
            title_band_origin: crate::cel_resolution::title_band_origin(),
            ..EngineState::default()
        }
    }

    /// Load the play's cast (scout-cast §5): resolve every Char block to
    /// its ACTR design (the RF identity-tuple law) into [`Self::cast`],
    /// recording the unresolved slots in [`Self::cast_misses`]. Called by
    /// the walk before the first op-18; direct-apply tests may call it
    /// with the real play or seed `cast` by hand.
    pub fn load_cast(&mut self, play: &hwh_hhi::Play, db: &hwh_assets::cast::CastDb) {
        let (cast, misses) = crate::cel_resolution::resolve_cast(play, db);
        self.cast = cast;
        self.cast_misses = misses;
    }

    /// The W43-RING tail-append (recomp `Player::ring_enter` :1108-1122,
    /// the ctor's enter path HH16 1020:06c4-071e): a thing created/staged
    /// mid-scene (op-8 opening placement, op-15 offstage walk-in, op-3
    /// place of an offstage actor, re-show) becomes the NEWEST — TOP
    /// until the next restage re-stamps (SPEC §1.5).
    pub fn ring_enter(&mut self, slot: i16) {
        self.ring_counter += 1;
        if let Some(a) = self.actors.get_mut(&slot) {
            a.ring_seq = self.ring_counter;
        }
    }

    /// The restage re-stamp (recomp `Player::ring_restage` :1123-1134 —
    /// w43-ring SPEC §1.5): at a boundary-crossing entrance completion
    /// the onstage cast's ring positions re-establish in SLOT-ASC order
    /// (the BTreeMap IS slot-ASC). The golden stack — Tiffanie(3) bottom
    /// → Chuck(6) → Billie(7) → JJ(8) → Lucille(10) top — is exactly
    /// slot-ASC and is stable across restages by construction.
    pub fn ring_restage(&mut self) {
        for a in self.actors.values_mut() {
            if a.visible {
                self.ring_counter += 1;
                a.ring_seq = self.ring_counter;
            }
        }
    }

    /// The walk-end restage (recomp `Player::walk_end_restage` :1148-1187,
    /// wave-26 timing): the walk-job completion notify restages the slot —
    /// the stored op-12 latch consumes HERE (strict `<` keeps a same-tick
    /// latch unpromoted), and the W46-RINGPRIM slot-ASC re-stamp fires
    /// ONLY on boundary-crossing ENTRANCE completions (a walk that JOINED
    /// from offstage — source x outside the stage pane). An
    /// onscreen→onscreen walk never re-stamps: the entry order stands;
    /// parks/places/shots leave the ring untouched.
    pub fn walk_end_restage(&mut self, slot: i16, entered: bool) {
        let now = self.last_tick;
        if let Some(a) = self.actors.get_mut(&slot) {
            if a.op12_at < now {
                if let Some(right) = a.op12_facing {
                    a.facing_applied = Some(right);
                }
            }
            // wave-26b (recomp `walk_end_restage` :1152-1155): the restage
            // repaints the sprite-table id slot — a held walk/act cel does
            // not survive it (last writer wins; the family law returns).
            a.walk_cel = None;
        }
        if entered {
            self.ring_restage();
        }
    }

    /// The glide-completion drain (the port's walk-end notify): every
    /// armed glide whose stepper ran out by `now` restages its slot and
    /// leaves the table (the engine's job drop — both the translation and
    /// the runner done, play_hhi.rs:1748-1760). `entered` = the glide's
    /// SOURCE x offstage (recomp `slot.job.x0 < 0 || x0 >= STAGE_W`).
    /// The slot's bank pacer leaves with its walk (the active vec drop,
    /// recomp `walks.active.retain` :1763).
    pub fn drain_walk_ends(&mut self, now: u16) {
        let mut done = Vec::new();
        self.glides.retain(|g| {
            let elapsed = now.wrapping_sub(g.start);
            if elapsed >= g.ticks {
                done.push((g.slot, g.entered));
                false
            } else {
                true
            }
        });
        if !done.is_empty() {
            self.walk_banks
                .retain(|b| !done.iter().any(|(s, _)| *s == b.slot));
        }
        for (slot, entered) in done {
            self.walk_end_restage(slot, entered);
        }
    }

    /// THE §1 BANK PACER DRAIN (REMEASURE-WAVES — recomp
    /// `WalkDriver::tick` :1698-1745, the caller seam play_hhi.rs:2998-3010):
    /// per active walk, one bank draw per [`crate::walk::WALK_SLOT_HOLD`]
    /// ticks while the pacer is due and inside its art window — IN PLACE
    /// at the START rec during a deferred release pin, on the moving
    /// window for dispatch-anchored walks. The draw lands directly on the
    /// actor's [`ActorState::walk_cel`] slot (the recomp
    /// `set_walk_cel` :1181-1191); an RF-absent id falls through at the
    /// recompose seam (the loader's silent skip). The release crossing
    /// (deferred, once): the pacer stops — its held id drops so the
    /// family law draws the walk/stand art through the translation
    /// (recomp `clear_walk_cel` :1253-1264; golden JJ@4701 = family
    /// stand 8354 mid-corridor).
    pub fn tick_walk_bank(&mut self, now: u16) {
        for b in &mut self.walk_banks {
            let slot = b.slot;
            // Due: past the next pace tick (inclusive) and inside the art
            // window `now <= art_stop` (u16::MAX = the unbounded
            // dispatch-anchored window). Comparisons are wrap-aware.
            let due = !b.bank.is_empty()
                && now.wrapping_sub(b.pace_next) < 0x8000
                && (b.art_stop == u16::MAX || b.art_stop.wrapping_sub(now) < 0x8000);
            if due {
                let cel = b.bank[b.pace_ix % b.bank.len()];
                b.pace_ix += 1;
                b.pace_next = b.pace_next.wrapping_add(crate::walk::WALK_SLOT_HOLD as u16);
                b.paced = true;
                if let Some(a) = self.actors.get_mut(&slot) {
                    a.walk_cel = Some(cel as u32);
                }
            }
            // The release crossing: `now > art_stop`, once.
            let clear = b.deferred
                && !b.cleared
                && b.art_stop != u16::MAX
                && now != b.art_stop
                && now.wrapping_sub(b.art_stop) < 0x8000;
            if clear {
                b.cleared = true;
                if b.paced {
                    if let Some(a) = self.actors.get_mut(&slot) {
                        a.walk_cel = None;
                    }
                }
            }
        }
    }

    /// THE W42 CENSUS MOUTH EVENT DRAIN (REMEASURE-WAVES — recomp
    /// `MouthProfile::advance` :150-167, driven by `apply_mouth_updates`
    /// play_hhi.rs:3068-3087 "after the step INTO the tick and before the
    /// render that shows it — the frame at tick carries the state"): per
    /// covered actor, the event prefix ≤ `now` folds in stream order — a
    /// V20 event writes the per-utterance openness and resets the cached
    /// class to 0 (the lawfit §3 rest law); a Class event is the
    /// change-cache write (`cb2+0x99`, 1050:07ab — a draw happens only on
    /// a class CHANGE; holds are silent and the cache is NEVER reset by a
    /// close, the census's 99.1% silent-hold law). The recomp pumps
    /// tick-by-tick and consumes exact-tick events; the port's snapshot
    /// surface jumps between crossings, so the drain consumes the whole
    /// ≤-now prefix — the fold is prefix-idempotent (piecewise-constant
    /// hold), so every rendered tick reads the same state the recomp's
    /// pump would hold there. Inert on plays without census streams.
    pub fn tick_mouth_census(&mut self, now: u16) {
        let Some(streams) = self.mouth_census else {
            return;
        };
        let now = u64::from(now);
        for a in self.actors.values_mut() {
            let Some(st) = streams.iter().find(|st| st.body == a.design) else {
                continue;
            };
            let upto = st.evs.partition_point(|e| e.0 <= now);
            for &(_t, is_v20, val) in &st.evs[..upto] {
                if is_v20 {
                    a.mouth_v20 = val;
                    a.mouth_class = Some(0);
                } else if a.mouth_class != Some(val) {
                    a.mouth_class = Some(val);
                }
            }
        }
    }

    /// The wave-21 op-12 latch promotion at a speech stop/start (recomp
    /// `speak_stop` :3084-3102 + `set_speak_state`'s funnel :2681-2701):
    /// EVERY pending latch dispatched strictly before `now` renders.
    /// Idempotent; inert on plays with no op-12.
    pub fn promote_latches(&mut self, now: u16) {
        for a in self.actors.values_mut() {
            if a.op12_at < now {
                if let Some(right) = a.op12_facing {
                    a.facing_applied = Some(right);
                }
            }
        }
    }

    /// The fired-commit speech teardown (recomp `set_speak_state`
    /// :2653-2668): every speak span start clears the FIRED pose-family
    /// commit (the frame pin rides the reset). The PERSISTENT
    /// [`ActorState::pose_commit`] is untouched (the golden park holds
    /// through every later speech).
    pub fn clear_talk_commits(&mut self) {
        for a in self.actors.values_mut() {
            a.talk_commit = None;
        }
    }

    /// Arm one state op for its boundary fire (recomp
    /// `SlotDrain::enqueue` + the armed-slot cancel law): a pending
    /// same-(op, slot) record is REPLACED.
    pub fn enqueue_state_op(&mut self, op: PendingStateOp) {
        self.pending_state_ops
            .retain(|p| !(p.op == op.op && p.slot == op.slot));
        self.pending_state_ops.push(op);
    }

    /// The 33e fire drain (recomp `advance_capped`'s armed-slot fires —
    /// the FUN_1158_02ea drain pass `1160:03d1`, fire-once): apply every
    /// op whose boundary has crossed by `now`, in arm order. The fired
    /// payload goes through the per-roster pose-list map
    /// ([`crate::state_ops::family_binding`]); op-2 additionally records
    /// the mood; the commit rides [`ActorState::talk_commit`] with its
    /// measured park frame ([`crate::state_ops::op_commit_frame`]).
    pub fn drain_due_state_ops(&mut self, now: u16) {
        let mut due = Vec::new();
        self.pending_state_ops.retain(|p| {
            if now.wrapping_sub(p.fire_tick) < 0x8000 {
                due.push(*p);
                false
            } else {
                true
            }
        });
        for op in due {
            let fam = self
                .actors
                .get(&op.slot)
                .and_then(|a| crate::state_ops::family_binding(a.design, i32::from(op.payload)));
            if let Some(a) = self.actors.get_mut(&op.slot) {
                match op.op {
                    2 => {
                        a.mood = op.payload;
                    }
                    // The fired op-4 ("Facing" — a pose in disguise) writes
                    // the landed facing field at the FIRE tick (the port's
                    // +50 arm law keeps its timing, now boundary-true).
                    // Payload 0 is the NEUTRAL REVERT: it COMMITS its own
                    // roster fam (the census: (15,0)→f4 = 15452 "the cap
                    // kid listening", (8,0)→f1 = 8104, (16,0)→f6) — the
                    // bioclass 33e base window (1376+) rides this commit,
                    // not the base pose. Non-zero payloads leave any
                    // standing commit in place; the W42 census fam rides
                    // the fire (recomp `fire_state_op` :1481-1487 — the
                    // mouth fam = k+1 re-read per draw).
                    4 => {
                        a.facing = op.payload;
                        a.mouth_fam = Some(op.payload.saturating_add(1).clamp(1, 4) as u8);
                        if op.payload == 0 && fam.is_none() {
                            a.talk_commit = None;
                        }
                    }
                    _ => {}
                }
                if let Some(f) = fam {
                    let frame = crate::state_ops::op_commit_frame(a.design, f, now).unwrap_or(2);
                    a.talk_commit = Some((f, frame));
                }
            }
        }
    }

    /// The line's 33e fire schedule lookup: the fire tick for a
    /// `(op, arg0)` record, or None when the line is not scheduled (the
    /// immediate behavior — every non-LUT walk and unbound line).
    pub fn scheduled_fire(&self, op: u8, arg0: i16) -> Option<u16> {
        self.fire_sched
            .iter()
            .find(|c| c.op == op && c.arg0 == arg0)
            .map(|c| c.fire)
    }

    /// Consume the line's first matching fire cue (dispatch-side
    /// bookkeeping so a duplicate record cannot re-take the same tick).
    pub fn take_scheduled_fire(&mut self, op: u8, arg0: i16) -> Option<u16> {
        let ix = self
            .fire_sched
            .iter()
            .position(|c| c.op == op && c.arg0 == arg0)?;
        Some(self.fire_sched.remove(ix).fire)
    }

    /// Apply an op-18 shot: set the scene, REBUILD the actor table from the
    /// shot's records (the short form `<< 18 68 0 >>` clears the stage),
    /// resolve the backdrop cel. Law: the shot header is the engine's
    /// scene-change + stage-clear+restage primitive (HHI_FORMAT.md:140-146).
    ///
    /// The rebuild PRESERVES the record fields the op-18 never rewrites
    /// (recomp `shot` :2866-2905 rewrites x/y/pose/mood/shot_pose/visible
    /// only): the ring seq, the op-12 latch set, the applied facing and
    /// the pose-family commits ride across. A slot FIRST staged here keeps
    /// the spawn values (seq 0 — the shot never writes ring_seq,
    /// w46-ringprim).
    pub fn restage(&mut self, shot: &hwh_host::Shot) {
        self.scene = shot.scene_id;
        // A scene change replaces the title overlay (see field doc — the
        // op-9 hold does NOT survive a restage; golden f00114 t3255).
        self.title_active = None;
        // The composite reset drops the speech mouth + any armed movement
        // (the engine's hide-path band purge `FUN_1050_235e` + composite
        // reset `1050:2248`, readout 000 §1.2/§1.3). The armed 33e state
        // ops and the line's fire schedule are line-scoped — a restage
        // clears both (the engine's composite reset).
        self.mouth = None;
        self.pending_walk = None;
        self.glides.clear();
        self.para_window = None;
        self.line_armed_moods.clear();
        self.pending_state_ops.clear();
        self.fire_sched.clear();
        // The record fields the shot never rewrites ride the rebuild (see
        // the method doc — recomp `shot` rewrites the staging fields only).
        let prior: std::collections::BTreeMap<i16, Persisted> =
            self.actors
                .iter()
                .map(|(slot, a)| {
                    (
                        *slot,
                        (
                            a.ring_seq,
                            a.op12_facing,
                            a.op12_at,
                            a.facing_applied,
                            a.pose_commit,
                            a.talk_commit,
                            a.has_spoken,
                            a.mouth_v20,
                            a.mouth_class,
                            a.mouth_fam,
                        ),
                    )
                })
                .collect();
        self.actors.clear();
        // THE PER-INSTANCE FACING MEMBERSHIP LAW (the 1170:1c97 restage
        // form, recomp `shot` :2906-2919): the placement list IS the
        // membership — listed actors face right (0563 param 0 → the +0x10
        // idle twin), everyone else re-takes the mirrored initial. The
        // rewrite runs ONLY once the play's first staging stands
        // (`opening_staged` — a v110 play's pre-Speak first shot has no
        // opener source and stages without a facing rewrite, so the
        // mirrored initial stands there; v100 plays staged it at op-8).
        // Unlisted actors leave the table entirely (this rebuild's
        // convention — their later re-creation re-takes the mirrored
        // default). `opening_staged` is set AFTER the decision.
        let rewrite_facing = self.opening_staged;
        let census = self.mouth_census;
        for rec in &shot.actors {
            let design = self.cast.get(&rec.slot).copied().unwrap_or(0);
            let mut a = ActorState::from_placement(*rec, design);
            if rewrite_facing {
                a.mirror_init = false;
            }
            (a.mouth_v20, a.mouth_class) = census_mouth_init(census, design);
            if let Some(&(
                ring_seq,
                op12_facing,
                op12_at,
                facing_applied,
                pose_commit,
                talk_commit,
                has_spoken,
                mouth_v20,
                mouth_class,
                mouth_fam,
            )) = prior.get(&rec.slot)
            {
                a.ring_seq = ring_seq;
                a.op12_facing = op12_facing;
                a.op12_at = op12_at;
                a.facing_applied = facing_applied;
                a.pose_commit = pose_commit;
                a.talk_commit = talk_commit;
                a.has_spoken = has_spoken;
                a.mouth_v20 = mouth_v20;
                a.mouth_class = mouth_class;
                a.mouth_fam = mouth_fam;
            }
            self.actors.insert(rec.slot, a);
        }
        self.opening_staged = true;
        // Scene 68 = the no-backdrop scene (placement::scene_backdrop_cel
        // header law: its cel 920 does not exist; dispatcher special-case).
        if shot.scene_id == 68 {
            self.backdrop_cel = None;
        } else {
            let cel = hwh_host::scene_backdrop_cel(shot.scene_id);
            self.backdrop_cel = Some(cel);
        }
        // Dressing = row×10+1 (MAIN16 `1178:1009..1023`, readout 000 §3) —
        // arithmetic identity with the row×10 backdrop; cel-existence keys
        // the draw at resolution time (cel_resolution::scene_dressing).
        self.dressing_cel = self.backdrop_cel.map(|cel| cel + 1);
    }

    /// Apply an op-8 play-opener (the user-authored plays, header v100):
    /// the ROW-SPACE restage — backdrop `row×10` (placement::
    /// opener_backdrop_cel; NEVER the op-18 +24 law), dressing row×10+1,
    /// the opener's records staged with z/pose/mood 0, and the title
    /// armed (B does not gate it — jjfood f010 shows the title with B=0;
    /// scout-j-scenes §3/§5). The title's `until` rides the LAW-1
    /// line-window machinery via the walk's title handling (the dispatch
    /// op-8 arm counts as a title op); this method arms the OVERLAY the
    /// same way op-9 does at draw time.
    pub fn restage_opener(&mut self, opener: &hwh_host::placement::Opener) {
        self.scene = opener.row;
        // The composite reset + title clear — the same law as restage
        // (the opener IS a scene-set + stage-build primitive).
        self.title_active = None;
        self.mouth = None;
        self.pending_walk = None;
        self.glides.clear();
        self.para_window = None;
        self.line_armed_moods.clear();
        self.pending_state_ops.clear();
        self.fire_sched.clear();
        let prior: std::collections::BTreeMap<i16, Persisted> =
            self.actors
                .iter()
                .map(|(slot, a)| {
                    (
                        *slot,
                        (
                            a.ring_seq,
                            a.op12_facing,
                            a.op12_at,
                            a.facing_applied,
                            a.pose_commit,
                            a.talk_commit,
                            a.has_spoken,
                            a.mouth_v20,
                            a.mouth_class,
                            a.mouth_fam,
                        ),
                    )
                })
                .collect();
        self.actors.clear();
        // THE 1c97 MEMBERSHIP BOOLEAN, OPENER FORM (recomp `opening_place`
        // :3012-3034, no `opening_staged` gate — the opener IS the play's
        // first staging and its actor-ref list is the membership): in-list
        // = facing-right initial ("starts on-stage, facing right"); the
        // play's later op-18 shots then rewrite membership per
        // [`EngineState::restage`]. The v110 plays carry no op-8 (their
        // first staging is the pre-Speak shot), so this arm is v100-only
        // by construction.
        let census = self.mouth_census;
        for rec in &opener.actors {
            let design = self.cast.get(&rec.slot).copied().unwrap_or(0);
            let mut a = ActorState::from_placement(*rec, design);
            a.mirror_init = false;
            (a.mouth_v20, a.mouth_class) = census_mouth_init(census, design);
            if let Some(&(
                ring_seq,
                op12_facing,
                op12_at,
                facing_applied,
                pose_commit,
                talk_commit,
                has_spoken,
                mouth_v20,
                mouth_class,
                mouth_fam,
            )) = prior.get(&rec.slot)
            {
                a.ring_seq = ring_seq;
                a.op12_facing = op12_facing;
                a.op12_at = op12_at;
                a.facing_applied = facing_applied;
                a.pose_commit = pose_commit;
                a.talk_commit = talk_commit;
                a.has_spoken = has_spoken;
                a.mouth_v20 = mouth_v20;
                a.mouth_class = mouth_class;
                a.mouth_fam = mouth_fam;
            }
            self.actors.insert(rec.slot, a);
            // W43-RING: the opening placement CREATES the thing —
            // tail-append in op-8 LIST order, TOP until the first restage
            // (recomp `opening_place` :3030-3033; SPEC §1.5).
            self.ring_enter(rec.slot);
        }
        self.opening_staged = true;
        let cel = hwh_host::placement::opener_backdrop_cel(opener.row);
        self.backdrop_cel = (cel > 0).then_some(cel as u32);
        self.dressing_cel = self.backdrop_cel.map(|c| c + 1);
    }

    /// Actor accessor used by the actionset ops. `create_at` materializes a
    /// default record for a slot an actionset names before any op-18 staged
    /// it (the corpus drives unstaged slots: demo scene 20 stages only slot
    /// 6, then op 15/3/19/2 drive slot 3 — Matt entering offstage; the
    /// engine's own recorder band validates staged/offstage per play, so
    /// the walk must tolerate the unstaged case without dropping the op).
    ///
    /// THE ACTION HOOKS (the module-header END/RESTORE law; the only
    /// state-write paths the L4 lane owns with dispatch.rs frozen):
    ///   1. EXPIRE FIRST — an action whose script ran out before this op
    ///      restores its snapshot here, so every op (including a plain
    ///      op-3 move) lands on the restored stance and its recompose
    ///      re-applies the mood overlays (eye/mouth) from the table.
    ///   2. THE (0,0) SENTINEL — ops {1, 2, 4, 16, 19} all pass
    ///      `create_at == (0, 0)` (ops 3/15 pass the real coordinates;
    ///      zero corpus moves target (0,0), verified across every .hhi in
    ///      the tree). The stamp is `state.last_tick` = the op's own apply
    ///      stamp. For the op-1 this is the FIRE TICK — the handler
    ///      assigns `.action` immediately after, before any other access.
    pub fn actor_mut(&mut self, slot: i16, create_at: (i16, i16)) -> &mut ActorState {
        let now = self.last_tick;
        let design = self.cast.get(&slot).copied().unwrap_or(0);
        let (mv20, mclass) = census_mouth_init(self.mouth_census, design);
        let entry = self.actors.entry(slot).or_insert_with(|| ActorState {
            slot,
            x: create_at.0,
            y: create_at.1,
            pose: 0,
            mood: 0,
            z: 0,
            facing: 0,
            mat_facing: 0,
            visible: true,
            state: 0,
            design,
            action: None,
            action_fire: None,
            pre_action_stance: None,
            ring_seq: 0,
            op12_facing: None,
            op12_at: 0,
            facing_applied: None,
            pose_commit: None,
            talk_commit: None,
            mirror_init: true,
            has_spoken: false,
            walk_cel: None,
            mouth_v20: mv20,
            mouth_class: mclass,
            mouth_fam: None,
        });
        entry.expire_due_action(now);
        if create_at == (0, 0) {
            entry.action_fire = Some(now);
            if entry.action.is_none() {
                entry.pre_action_stance = Some(StanceSnapshot::of(entry));
            }
        }
        entry
    }

    /// Bulk END-law sweep at the CURRENT cursor (`self.last_tick`): every
    /// actor whose action's script ran out restores its snapshot. The
    /// walk's surface arms (in-loop AND the post-loop drain, dispatch.rs)
    /// call this before every recompose, so an expired-but-untouched
    /// action never keeps drawing its body — the state law here is
    /// authoritative and the draw catches up at every rendered tick.
    pub fn expire_due_actions(&mut self) {
        let now = self.last_tick;
        // The speak-span completion stamp (the recomp `has_spoken`, set at
        // the span's stop — never cleared): the armed mouth's window end
        // crossing marks its speaker as spoken. Consumed by the v110
        // family-binding fallback tiers (the recomp `shot_pose` vs the
        // listening-initial `(design, 0)` tier split).
        if let Some(m) = &self.mouth {
            if now >= m.end {
                if let Some(a) = self.actors.get_mut(&m.slot) {
                    a.has_spoken = true;
                }
            }
        }
        for a in self.actors.values_mut() {
            a.expire_due_action(now);
        }
    }

    /// LAW #6's block input: the max end tick (fire + total_ticks) over
    /// every LIVE action at `now` — the tick the stance is back. The walk
    /// snapshots this at each line's begin (`Timeline::set_line_action_block`);
    /// a cleared/expired action contributes nothing. total_ticks is a u32
    /// queue sum (corpus scripts ≤ a few hundred ticks) — the u16 wrap
    /// add truncates only a ≥65536-tick script, unreachable in the corpus.
    pub fn live_action_block(&self, now: u16) -> Option<u16> {
        let mut block: Option<u16> = None;
        for a in self.actors.values() {
            let (Some(act), Some(fire)) = (&a.action, a.action_fire) else {
                continue;
            };
            if now.wrapping_sub(fire) as u32 >= act.total_ticks {
                continue; // expired at `now` — the stance is already back
            }
            let end = fire.wrapping_add(act.total_ticks.min(u16::MAX as u32) as u16);
            block = Some(match block {
                Some(b) => b.max(end),
                None => end,
            });
        }
        block
    }
}

#[cfg(test)]
mod walk_v2_tests {
    use super::*;

    /// The v2 schedule law (recomp `WalkDriver::tick` :1698-1745 at the
    /// τ=2 profile timescale): the pin phase holds `from` (the START
    /// rec), step j lands at elapsed hold+2j−1, the end drain fires at
    /// hold+2(N−skip). JJ's census entrance: arm 451, release 631
    /// (hold 180), N=23 → steps at 632/634/…, arrival 677.
    #[test]
    fn deferred_window_pins_then_halfrate_walks() {
        let g = Glide {
            slot: 8,
            from: (379, 13),
            to: (192, 41),
            start: 451,
            ticks: 180 + 2 * 23,
            entered: false,
            hold: 180,
            skip: 0,
            pace2: true,
        };
        // Pin phase: the START rec verbatim (dx negative → step 1 moves
        // −8 px); the drawn position sits at `from` through 631.
        assert_eq!(g.position_at(451), (379, 13));
        assert_eq!(g.position_at(631), (379, 13));
        // Step 1 at 632 = from + Δ·1/23 (trunc): Δx = −187.
        assert_eq!(g.position_at(632), (379 - 187 / 23, 13 + 28 / 23));
        // The hold between steps: still step 1 at 633.
        assert_eq!(g.position_at(633), g.position_at(632));
        // Step 2 at 634.
        assert_eq!(g.position_at(634), (379 - 2 * 187 / 23, 13 + 2 * 28 / 23));
        // Arrival: step N lands at hold+2N−1, the endpoint exact from
        // start+ticks (the drain tick).
        assert_eq!(g.position_at(676), (192, 41));
        assert_eq!(g.position_at(677), (192, 41));
    }

    /// The dispatch-anchored pre-advance (recomp `arm()` :1636-1643):
    /// skip counts the golden-past steps toward the schedule only; the
    /// drawn position starts at `from` and the walk ends after 2(N−skip)
    /// ticks (the recomp `cur` law play_hhi.rs:1449-1460).
    #[test]
    fn preadvanced_window_starts_drawn_at_from() {
        let g = Glide {
            slot: 8,
            from: (100, 50),
            to: (284, 50),
            start: 675,
            ticks: 2 * (23 - 20),
            entered: false,
            hold: 0,
            skip: 20,
            pace2: true,
        };
        assert_eq!(g.position_at(675), (100, 50), "the golden-past steps never wrote the stage");
        // Step 21 (the first post-arm step) at 676, held at 677.
        assert_eq!(g.position_at(676), (100 + 184 * 21 / 23, 50));
        assert_eq!(g.position_at(677), g.position_at(676));
        // Step 22 at 678, step 23 (the endpoint) at 680; the drain at 681.
        assert_eq!(g.position_at(678), (100 + 184 * 22 / 23, 50));
        assert_eq!(g.position_at(680), (284, 50));
        assert_eq!(g.position_at(681), (284, 50));
    }

    /// The v1 shape is byte-exact through the same position_at (the
    /// frozen falsifier): one step per tick, no pin.
    #[test]
    fn v1_glide_is_byte_identical_under_default_fields() {
        let g = Glide {
            slot: 1,
            from: (0, 0),
            to: (100, 0),
            start: 10,
            ticks: 12,
            entered: false,
            hold: 0,
            skip: 0,
            pace2: false,
        };
        assert_eq!(g.position_at(10), (0, 0));
        assert_eq!(g.position_at(16), (50, 0));
        assert_eq!(g.position_at(21), (91, 0));
        assert_eq!(g.position_at(22), (100, 0));
    }

    /// The §1 bank pacer (recomp `WalkDriver::tick` :1698-1745): draws
    /// every 45 ticks from arm+1 inside the art window (the deferred
    /// release pin stops it), the release crossing drops the held cel
    /// once (only if the pacer drew), and the walk-end restage clears
    /// the slot.
    #[test]
    fn bank_pacer_draws_holds_and_clears_at_release() {
        let mut st = EngineState::new();
        let a = st.actor_mut(8, (192, 41));
        a.visible = true;
        let bank: &'static [i16] = &[8519, 8104];
        st.walk_banks.push(WalkBank {
            slot: 8,
            bank,
            pace_next: 4641,
            pace_ix: 0,
            paced: false,
            cleared: false,
            deferred: true,
            art_stop: 4690,
        });
        st.tick_walk_bank(4640); // before pace_next: nothing
        assert_eq!(st.actors[&8].walk_cel, None);
        st.tick_walk_bank(4641); // draw 1: 8519
        assert_eq!(st.actors[&8].walk_cel, Some(8519));
        st.tick_walk_bank(4685); // not due (next 4686)
        assert_eq!(st.actors[&8].walk_cel, Some(8519));
        st.tick_walk_bank(4686); // draw 2: 8104
        assert_eq!(st.actors[&8].walk_cel, Some(8104));
        st.tick_walk_bank(4690); // the art window's last tick (hold)
        assert_eq!(st.actors[&8].walk_cel, Some(8104));
        st.tick_walk_bank(4691); // the release crossing: the held id drops
        assert_eq!(st.actors[&8].walk_cel, None);
        st.tick_walk_bank(4692); // once
        assert_eq!(st.actors[&8].walk_cel, None);
        // The walk-end restage clears (wave-26b) and drops the pacer.
        st.glides.push(Glide {
            slot: 8,
            from: (192, 41),
            to: (262, 39),
            start: 4691,
            ticks: 16,
            entered: false,
            hold: 0,
            skip: 0,
            pace2: true,
        });
        st.last_tick = 4707;
        st.drain_walk_ends(4707);
        assert!(st.walk_banks.is_empty());
        assert_eq!(st.actors[&8].walk_cel, None);
    }

    /// An unpaced release crossing drops nothing (the recomp
    /// `if slot.paced` guard :1727-1736 — the family law already drew).
    #[test]
    fn unpaced_release_clears_nothing() {
        let mut st = EngineState::new();
        st.actor_mut(3, (339, 29));
        let bank: &'static [i16] = &[3135, 3144, 3154];
        st.walk_banks.push(WalkBank {
            slot: 3,
            bank,
            pace_next: 4591,
            pace_ix: 0,
            paced: false,
            cleared: false,
            deferred: true,
            art_stop: 4616,
        });
        st.tick_walk_bank(4700); // past art_stop, never drew
        assert_eq!(st.actors[&3].walk_cel, None);
        assert!(st.walk_banks[0].cleared, "the crossing fired once");
    }
}

#[cfg(test)]
mod mirror_init_tests {
    use super::*;

    fn placement(slot: i16) -> hwh_host::Placement {
        hwh_host::Placement { slot, x: 10, y: 20, z: 1, pose: 2, mood: 0 }
    }

    fn shot(scene: i16, slots: &[i16]) -> hwh_host::Shot {
        hwh_host::Shot { scene_id: scene, actors: slots.iter().map(|s| placement(*s)).collect() }
    }

    /// The 1c97 law: the mirrored initial stands until a membership
    /// rewrite; the FIRST shot of a v110 play (no opener) stages the cast
    /// without one; every LATER shot rewrites (listed → false, and the
    /// unlisted leave the table — their re-creation re-takes the
    /// mirrored default); the op-8 opener form writes in-list → false
    /// outright.
    #[test]
    fn v110_first_shot_keeps_the_mirrored_initial_later_shots_rewrite() {
        let mut st = EngineState::new();
        st.restage(&shot(36, &[6, 5, 10]));
        // The pre-Speak first shot: no rewrite — the mirrored initial
        // stands for EVERY listed actor (bioclass Gary 16152 / Susan
        // 15152).
        assert!(st.actors.values().all(|a| a.mirror_init));
        assert!(st.opening_staged, "the first staging set the flag");
        // The second shot lists slot 6 only: listed → facing right.
        st.restage(&shot(20, &[6]));
        assert!(!st.actors[&6].mirror_init, "listed restage slot faces right");
        assert!(!st.actors.contains_key(&5), "unlisted leave the table");
        // The unlisted actor's re-creation (a later move) re-takes the
        // mirrored initial — the recomp out-list arm.
        st.actor_mut(5, (1, 1));
        assert!(st.actors[&5].mirror_init);
    }

    #[test]
    fn opener_writes_inlist_facing_right_and_arms_the_rewrite() {
        let mut st = EngineState::new();
        let opener = hwh_host::placement::Opener {
            row: 11,
            flag_b: 0,
            title: String::new(),
            actors: vec![placement(4), placement(1)],
        };
        st.restage_opener(&opener);
        assert!(st.actors.values().all(|a| !a.mirror_init), "in-list faces right");
        assert!(st.opening_staged);
        // The play's first op-18 shot then REWRITES membership (v100's
        // opener armed the flag before it).
        st.restage(&shot(3, &[3]));
        assert!(!st.actors.contains_key(&4) && !st.actors.contains_key(&1));
        assert!(!st.actors[&3].mirror_init);
    }

    /// The v110 mirror fallback expression (recomp select_actor_art
    /// :669-674, verbatim): speaking mirrors any body; bodies 13/15/16
    /// mirror the whole timeline while `mirror_init` stands; every other
    /// silent body stays unmirrored.
    #[test]
    fn v110_mirrored_is_the_speak_window_plus_the_13_15_16_exception() {
        let mut a = ActorState::from_placement(placement(6), 16);
        assert!(a.v110_mirrored(false), "bioclass Gary 16152 whole-timeline");
        a.mirror_init = false;
        assert!(!a.v110_mirrored(false), "post-listing Gary silences unmirrored");
        assert!(a.v110_mirrored(true), "the 0563 own-speak window mirrors");
        let mut matt = ActorState::from_placement(placement(3), 13);
        assert!(matt.v110_mirrored(false), "demo Matt 13152 whole-timeline");
        matt.mirror_init = false;
        assert!(!matt.v110_mirrored(false));
        let stella = ActorState::from_placement(placement(10), 20);
        assert!(!stella.v110_mirrored(false), "Stella: speak window only");
        assert!(stella.v110_mirrored(true));
    }

    /// The speak-span completion stamp: the armed mouth's window end
    /// crossing marks the speaker spoken (never cleared).
    #[test]
    fn expired_mouth_window_stamps_has_spoken() {
        let mut st = EngineState::new();
        st.actor_mut(5, (1, 1));
        st.mouth = Some(crate::mouth::MouthArm::uniform(5, 100, 200));
        st.last_tick = 199;
        st.expire_due_actions();
        assert!(!st.actors[&5].has_spoken, "mid-span: not yet spoken");
        st.last_tick = 200;
        st.expire_due_actions();
        assert!(st.actors[&5].has_spoken, "the span completed");
        st.last_tick = 400;
        st.expire_due_actions();
        assert!(st.actors[&5].has_spoken, "never cleared");
    }
}
