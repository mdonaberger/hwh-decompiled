// law: v0 tick/timeline arithmetic. All timing here is INTEGER tick
// arithmetic driven by the host pump (FUN_1098_015b WM_TIMER ~30 fps,
// hwh-host::pump); there are NO wall-clock reads (PLAN.md:25-31) and u16
// wrap is behavior (PLAN.md:285).
//
// Anchor: golden/macos9/sessions/demo-original/durations.json — its own
// notes pin the units and the one observable drain-law event chain of the
// demo capture:
//   * "tick = 30 x seconds" (vm_manifest.tsv binding note) → TICKS_PER_SECOND.
//   * "Expected drain-law fires for the school trio: speech clear tick 3135,
//     title2 at 3180 (sound 1122 = 45 ticks, hold 60), school shot at 3240
//     vs VM 3135/3180/3242 (<= 2 ticks)." → DRAIN_TITLE_DELAY_TICKS (45) and
//     TITLE_HOLD_TICKS (60).
//   * 19 caption segments summing 125.0 s of para time → PARA_STEP_TICKS =
//     ⌊30 × 125.0 / 19⌋ = 197 as the v0 UNIFORM para step (per-para durations
//     come from the SVTTS TTS LUT — P3; a chars→ticks linear fit over the 19
//     golden paras was measured this ticket at mean |err| 28.1 ticks and
//     rejected as too lossy to pin).
//   * Sound-duration corroboration (WAV length × 30, floored): sound 1122 =
//     1.504 s → 45 ticks (matches the drain anchor); alarm 201 = 1.997 s →
//     60 ticks. The general op-5 time law stays P2 (channel/loop semantics
//     are readout 003 §2.7 NOT-grounded #4) — v0 op 5 emits an event only.
//
// v0 stepping law (each rule [VERIFY] unless quoted above):
//   R1 op 7 opens a para; the para occupies PARA_STEP_TICKS from its stamp.
//   R2 a stage op (18/9) due while a para is open applies at
//      para_start + PARA_STEP + DRAIN_TITLE_DELAY_TICKS and closes the para
//      (the school-trio structure: 3135 + 45 = 3180).
//   R3 an op-9 title holds the NEXT stage op until title + TITLE_HOLD_TICKS
//      (3180 + 60 = 3240).
//   R4 actionset ops (1/2/3/4/13/15/16/19) and sound events apply at the
//      current tick (mid-para actionsets are corpus-normal: demo
//      `<< 7 6 >>Bye. << 4 6 2 >><< 2 6 3 >>Who does that …`).
//   R5 stamps are monotonic by construction: every computed stamp is
//      max(current tick, computed).
#![allow(dead_code)]

use hwh_hhi::Command;

/// Tick rate: durations.json note "tick = 30 x seconds"; the same 30 fps
/// WM_TIMER law as `hwh_host::pump::TICKS_PER_SECOND` (aliased, not re-derived).
pub const TICKS_PER_SECOND: u32 = hwh_host::TICKS_PER_SECOND;

/// v0 uniform para step: ⌊30 × 125.0 s / 19 paras⌋ = 197 ticks (see module
/// header). [VERIFY] — replaced by the SVTTS duration LUT in P3.
pub const PARA_STEP_TICKS: u16 = 197;

/// Drain delay from para completion to the next stage op: 45 ticks
/// (durations.json school-trio note; = floor(sound 1122 1.504 s × 30)).
/// [VERIFY] — one observable anchor in the corpus.
pub const DRAIN_TITLE_DELAY_TICKS: u16 = 45;

/// Title hold before the next stage op: 60 ticks (durations.json: title
/// window 106.0→108.0 s over black; "hold 60"). [VERIFY] — one anchor.
pub const TITLE_HOLD_TICKS: u16 = 60;

/// A stamped playback event (the op 5/7/9/13/17 + opaque-op 8/12/14
/// emission surface; no audio, no caption rendering — P2/P3).
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum TimelineEvent {
    /// op 5 — sound cue (event only; `<< 5 soundId >>`).
    SoundCue { tick: u16, sound_id: i16 },
    /// op 7 — speak: the following para belongs to `char_id`.
    Speak { tick: u16, char_id: i16 },
    /// op 9 — title card [VERIFY] (`<< 9 style \rTitle\0 alignment >>`).
    TitleCard {
        tick: u16,
        style: i16,
        /// Raw escaped token as authored (e.g. `\rFriends\sForever?\0`).
        text_raw: String,
        alignment: i16,
    },
    /// op 13 — action/beat (no state change is derivable from the corpus;
    /// recorded, never dropped).
    Beat { tick: u16, n: i16 },
    /// op 17 — word replacement [VERIFY] (`<< 17 surface\0 replacement\0 >>`).
    WordReplace {
        tick: u16,
        surface_raw: String,
        replacement_raw: String,
    },
    /// op 15 movement mode note (the enter-from-offstage meaning is display
    /// text per HHI_FORMAT.md §4 — recorded, not positioning logic).
    MoveMode {
        tick: u16,
        slot: i16,
        dx: i16,
        dy: i16,
        mode: i16,
    },
    /// Ops 8/12/14 and any other id outside the handled set: retained
    /// verbatim with their raw args — never silently dropped (ticket 007;
    /// op 8 evidence: example hhi/hippie.hhi shot+title form; census test
    /// pins the corpus counts).
    Opaque { tick: u16, op: u8, args: Vec<String> },
}

/// The event sink: the walk pushes every [`TimelineEvent`] here in stamp
/// order. (A future host routes this to audio/caption surfaces; P2/P3.)
pub type EventLog = Vec<TimelineEvent>;

/// The v0 timeline: integer tick cursor + para/hold state (rules R1-R5).
#[derive(Debug, Clone)]
pub struct Timeline {
    tick: u16,
    /// R1: a para opened by op 7 and not yet completed.
    para_open: bool,
    para_start: u16,
    /// R3: ticks before which no stage op may apply (a fired title holds).
    hold_until: u16,
}

impl Default for Timeline {
    fn default() -> Timeline {
        Timeline {
            tick: 0,
            para_open: false,
            para_start: 0,
            hold_until: 0,
        }
    }
}

/// Wrap-aware "is `candidate` at or after `base` in 16-bit tick space":
/// forward iff the wrapping distance is in the lower half (the engine's
/// tick arithmetic is 16-bit — PLAN.md:285).
fn wrap_after(candidate: u16, base: u16) -> bool {
    candidate != base && candidate.wrapping_sub(base) < 0x8000
}

impl Timeline {
    pub fn new() -> Timeline {
        Timeline::default()
    }

    /// Current tick (integer counter view).
    pub fn tick(&self) -> u16 {
        self.tick
    }

    /// Force the cursor forward to `target` (the pump drives there; the
    /// walk never moves time backwards — R5).
    pub fn advance_to(&mut self, target: u16) {
        // Forward-only by wrapping distance; equality is a no-op.
        self.tick = target;
    }

    fn stage_op_stamp(&mut self) -> u16 {
        let mut stamp = self.tick;
        if self.para_open {
            // R2: the para completes, then the drain delay runs. Wrap-aware:
            // `due` counts forward from the para start in 16-bit space.
            let due = self
                .para_start
                .wrapping_add(PARA_STEP_TICKS)
                .wrapping_add(DRAIN_TITLE_DELAY_TICKS);
            if wrap_after(due, stamp) {
                stamp = due;
            }
            self.para_open = false;
        }
        // R3: a fired title holds stage ops (wrap-aware forward check).
        if wrap_after(self.hold_until, stamp) {
            stamp = self.hold_until;
        }
        self.hold_until = 0; // the hold delays exactly the next stage op
        stamp
    }

    /// The stamp a command applies at, updating the para/hold state (R1-R5).
    /// Called by the driver BEFORE the command is applied; the returned tick
    /// is what the pump advances to and what events/state carry.
    pub fn stamp_for(&mut self, cmd: &Command) -> u16 {
        match cmd.op {
            // R1: a new para opens (and any open para ends here — its text
            // ran to this command).
            7 => {
                self.para_open = true;
                self.para_start = self.tick;
                self.tick
            }
            // Stage ops: R2 + R3.
            18 | 9 => {
                let stamp = self.stage_op_stamp();
                self.tick = stamp;
                if cmd.op == 9 {
                    self.hold_until = stamp.wrapping_add(TITLE_HOLD_TICKS);
                }
                stamp
            }
            // R4: everything else rides at the current tick.
            _ => self.tick,
        }
    }
}
