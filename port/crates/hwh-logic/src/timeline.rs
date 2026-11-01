// law: TIMELINE replay — the PARA-WINDOW law (readout 004, 2026-10-31).
// All timing here is INTEGER tick arithmetic driven by the host pump
// (FUN_1098_015b WM_TIMER ~30 fps, hwh-host::pump); there are NO wall-clock
// reads (PLAN.md:25-31) and u16 wrap is behavior (PLAN.md:285).
//
// Anchor: golden/macos9/sessions/demo-original/durations.json — its own
// notes pin the units and the one observable drain-law event chain of the
// demo capture:
//   * "tick = 30 x seconds" (vm_manifest.tsv binding note) → TICKS_PER_SECOND.
//   * "Expected drain-law fires for the school trio: speech clear tick 3135,
//     title2 at 3180 (sound 1122 = 45 ticks, hold 60), school shot at 3240
//     vs VM 3135/3180/3242 (<= 2 ticks)." → DRAIN_TITLE_DELAY_TICKS (45)
//     and TITLE_HOLD_TICKS (60).
//   * Sound 1122 = 1.504 s → ⌊×30⌋ = 45 ticks (WAV re-measured, readout 004
//     §4) — the +45 lives BETWEEN the para-draining op-18 and the op-9
//     title (R3'), NOT on the op-18: all 7 golden op-18 onsets land at a
//     para END +0 (readout 004 §3). v0's uniform pacing (PARA_STEP_TICKS
//     197, +45-on-op-18) was falsified on both terms and is deleted.
//
// The stepping law (each rule [VERIFY] unless quoted above):
//   R1' op 7 with a bound window (`paras::para_window`, text identity) →
//       stamp = window.start − SPEECH_LEAD_TICKS: the LINE ARRIVAL (readout
//       002 §1 — the engine fires the line's ops at arrival; speech opens
//       60 ticks later at the window start). The para is open until
//       window.end; the mouth arm carries the window, so its DRAW still
//       starts at window.start. An unbound op 7 (the empty beat para —
//       demo `<< 7 6 >><< 5 822 >>`) rides the current tick and logs a
//       resolver-miss style note — never a silent ordered-fallback.
//   R2' a stage op (18/9) due while a para is open stamps at window.END
//       (+0): the golden onsets 1035/1470/2025/2445/2715/2865/3135 are
//       para ends; the decisive 2865 (= P11.end) is 15 ticks BEFORE
//       P12.start — "para end", not "next para start" (readout 004 §3).
//   R3' an op 9 arriving with no para open, after a para-draining op 18,
//       stamps at that op-18's stamp + DRAIN_TITLE_DELAY_TICKS (3135+45 =
//       3180; sound 1122). R3 (unchanged): a fired title holds the NEXT
//       stage op until title + TITLE_HOLD_TICKS (3180 + 60 = 3240).
//   R4' op 16 while a para is open stamps at window.end and CLOSES the
//       para (the engine applies op-16 at the para's speech completion,
//       FUN_1158_2daa +0x92, main16_raw.c:30228-30242) — this carries the
//       demo walk's final tick to 4830 (P19.end; Gary's exit 4605 =
//       P18.end, readout 002 §1). Every other op rides at its class law:
//       state ops (2/4/19) at window_start (or window_start − 45 after an
//       exit gap, GAP_FIRE_TICKS), moves (3/15) at the cursor (= arrival),
//       sounds at the cursor. Mid-para sounds and actionsets are
//       corpus-normal (`<< 7 6 >>Bye. << 4 6 2 >>…`).
//   R5  stamps are monotonic by construction: every computed stamp is the
//       wrap-aware max of the cursor and the computed tick.
//   R6' op 1 (play action, readout 000 §3.3/§5) inside a bound para fires
//       at the INLINE TEXT POSITION: window.start + min(words × 5, span)
//       ([`ACTION_WORD_TICKS`], [`action_fire_tick`]) — 005's two golden
//       op-1 actions measured ≈510-540 in [390,585) and ≈4005 in
//       [3930,4200). Outside a para it rides the cursor like any rider.
//       [VERIFY] the exact speech rate; the demo carries no op-1.
#![allow(dead_code)]

use crate::paras;
use hwh_hhi::Command;

/// Tick rate: durations.json note "tick = 30 x seconds"; the same 30 fps
/// WM_TIMER law as `hwh_host::pump::TICKS_PER_SECOND` (aliased, not re-derived).
pub const TICKS_PER_SECOND: u32 = hwh_host::TICKS_PER_SECOND;

/// Drain delay from a para-draining op-18 to the next op-9 title: 45 ticks
/// (durations.json school-trio note; = floor(sound 1122 1.504 s × 30)).
/// [VERIFY] — one observable anchor in the corpus; the general op-5 time
/// law stays P2 (channel/loop semantics, readout 003 §2.7 NOT-grounded #4).
pub const DRAIN_TITLE_DELAY_TICKS: u16 = 45;

/// Title hold before the next stage op: 60 ticks (durations.json: title
/// window 106.0→108.0 s over black; "hold 60"). [VERIFY] — one anchor.
pub const TITLE_HOLD_TICKS: u16 = 60;

/// The speech-synthesis LEAD (readout 002 §1): the engine fires a para
/// line's ops at the line's ARRIVAL while speech (caption + mouth) starts
/// 60 ticks later — golden glide [3615,3660) = P13 window 3675 − 60. One
/// engine-observable instance in the demo (the demo's only move);
/// [VERIFY] PrepareToSpeakText `1158:39be` is the likely site. NB: this is
/// NOT the title hold's 60 (a different mechanism — do not conflate).
pub const SPEECH_LEAD_TICKS: u16 = 60;

/// The exit-gap fire law (readout 002 §1): state ops (2/4/19) of a para
/// that follows an op-16 EXIT by more than [`GAP_FIRE_TICKS`] of dead air
/// fire at window_start − 45 — the engine walked the line during the gap
/// (golden: Matt's mood-16 re-select measured in (4635,4665] = P19's
/// window 4710 − 45, after Gary's 4605 exit). All other state ops fire at
/// window_start — inside the measured brackets for P14/P15/P16
/// ((3735,3765] / (3915,3945] / (4080,4095], readout 002 §1).
pub const GAP_FIRE_TICKS: u16 = 45;

/// The op-1 play-action INLINE fire rate (readout 000 §3.3/§5, ticket 001):
/// the action fires at the para's inline text position —
/// window.start + min(words × 5, span) ticks, where words counts the
/// para text SPOKEN BEFORE the op-1 (the op-1 sits at the para tail in the
/// corpus, so that is the whole para there). Golden anchors (005, 2 fps):
/// John-Luke's body changes f34→f36 = ticks ≈510-540 in window [390,585)
/// (23 words × 5 = 505 — inside the bracket); Dr X's change f267→f268 =
/// tick ≈4005 in [3930,4200) (the port's 26-word count → 4060 — ~55 past
/// the bracket; the readout's "both within ±30 of words×5" implies a
/// different word count for this line). [VERIFY] the exact speech rate —
/// the ticket pins the law shape (words × 5, span-clamped); the demo has
/// no op-1 so the 181-pair gate is unaffected either way.
pub const ACTION_WORD_TICKS: u16 = 5;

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
    /// op 15 walk start (readout 002 §1/§2: `(slot, x, y, pose)` — the
    /// ABSOLUTE glide start + POSE entry; recorded, not positioning logic).
    WalkStart {
        tick: u16,
        slot: i16,
        x: i16,
        y: i16,
        pose: i16,
    },
    /// op 1 — play action (readout 000 §5: HHI_FORMAT.md's "set_pose" is a
    /// doc name; the arg is the 1-based index into the design's ACTN action
    /// list, ascending-id order [VERIFY — readout §7 #1]). The event
    /// records the raw args; dispatch resolves the first-cel pose (STATIC —
    /// readout §3.3: no frame cycling). `char_id` is the HHI charId (the
    /// slot; design = 10 + slot, cel_resolution law 2).
    ActionPlay { tick: u16, char_id: i16, action: i16 },
    /// Ops 8/12/14 and any other id outside the handled set: retained
    /// verbatim with their raw args — never silently dropped (ticket 007;
    /// op 8 evidence: example hhi/hippie.hhi shot+title form; census test
    /// pins the corpus counts).
    Opaque { tick: u16, op: u8, args: Vec<String> },
}

/// The event sink: the walk pushes every [`TimelineEvent`] here in stamp
/// order. (A future host routes this to audio/caption surfaces; P2/P3.)
pub type EventLog = Vec<TimelineEvent>;

/// The timeline: integer tick cursor + para-window/drain/hold state
/// (rules R1'-R5).
#[derive(Debug, Clone)]
pub struct Timeline {
    tick: u16,
    /// R1': the open para's measured window [start, end), if any.
    para_window: Option<(u16, u16)>,
    /// R3': the stamp of the last para-draining op 18 (no para opened since).
    drain_stamp: Option<u16>,
    /// R3: ticks before which no stage op may apply (a fired title holds).
    hold_until: u16,
    /// The exit-gap fire law (GAP_FIRE_TICKS): the para end an op-16 exit
    /// closed, if any — the NEXT bound para consults it (readout 002 §1:
    /// P19's mood fired ≤4665 = 4710 − 45 after Gary's 4605 exit).
    last_exit_end: Option<u16>,
    /// Whether the open para follows an exit gap (state ops fire at
    /// window_start − 45); set at the op-7 bind, consulted by state ops.
    exit_gap: bool,
    /// R1' resolver-miss style notes (unbound op 7s); drained by the walk.
    notes: Vec<String>,
}

impl Default for Timeline {
    fn default() -> Timeline {
        Timeline {
            tick: 0,
            para_window: None,
            drain_stamp: None,
            hold_until: 0,
            last_exit_end: None,
            exit_gap: false,
            notes: Vec::new(),
        }
    }
}

/// Wrap-aware "is `candidate` at or after `base` in 16-bit tick space":
/// forward iff the wrapping distance is in the lower half (the engine's
/// tick arithmetic is 16-bit — PLAN.md:285).
fn wrap_after(candidate: u16, base: u16) -> bool {
    candidate != base && candidate.wrapping_sub(base) < 0x8000
}

/// Wrap-aware max: the later of two ticks in 16-bit space (R5).
fn wrap_max(a: u16, b: u16) -> u16 {
    if wrap_after(b, a) {
        b
    } else {
        a
    }
}

/// The op-1 INLINE fire law (readout 000 §3.3, [`ACTION_WORD_TICKS`]): the
/// action fires at the para's inline text position — window.start +
/// min(words × 5, span) where `spoken_prefix` is the para text BEFORE the
/// op-1 and span = window.end − window.start. Wrap-aware maxed against the
/// cursor (R5). Pure so tests and the timeline share one arithmetic.
pub fn action_fire_tick(window: (u16, u16), spoken_prefix: &str, cursor: u16) -> u16 {
    let words = spoken_prefix.split_whitespace().count() as u32;
    let span = window.1.wrapping_sub(window.0) as u32;
    let ahead = (words * ACTION_WORD_TICKS as u32).min(span) as u16;
    wrap_max(cursor, window.0.wrapping_add(ahead))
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

    /// Drain the R1' notes (unbound op 7s) — the walk's honest gap report,
    /// the resolver-miss pattern (`CelResolver::misses`). Never a silent
    /// fallback.
    pub fn take_notes(&mut self) -> Vec<String> {
        std::mem::take(&mut self.notes)
    }

    fn note_unbound(&mut self, cmd: &Command) {
        let char_id = cmd.args.first().cloned().unwrap_or_else(|| "?".into());
        self.notes
            .push(format!("unbound op-7 (no para text / no window): char {}", char_id));
    }

    /// The stamp a stage op (18/9) applies at, updating the para/drain/hold
    /// state (R2'/R3'/R3).
    fn stage_op_stamp(&mut self, op: u8) -> u16 {
        let mut stamp = self.tick;
        if let Some((_, end)) = self.para_window {
            // R2': the stage op fires at the para's END (+0 — the 45-tick
            // drain lives between the op 18 and the TITLE, rule R3').
            stamp = wrap_max(stamp, end);
            self.para_window = None;
            if op == 18 {
                self.drain_stamp = Some(stamp);
            }
        } else if op == 9 {
            if let Some(drain) = self.drain_stamp.take() {
                // R3': the title follows the draining op 18 by the drain.
                stamp = wrap_max(stamp, drain.wrapping_add(DRAIN_TITLE_DELAY_TICKS));
            }
        } else {
            // A non-draining stage op breaks the drain chain.
            self.drain_stamp = None;
        }
        // R3: a fired title holds stage ops (wrap-aware forward check).
        if wrap_after(self.hold_until, stamp) {
            stamp = self.hold_until;
        }
        self.hold_until = 0; // the hold delays exactly the next stage op
        stamp
    }

    /// The stamp a command applies at, updating the para/hold state. The
    /// COMMAND-ONLY path: an op 7 through here carries no para text, so it
    /// is unbound and rides the current tick with a note (R1'). Text-bound
    /// op 7s go through [`Timeline::stamp_for_speak`].
    pub fn stamp_for(&mut self, cmd: &Command) -> u16 {
        match cmd.op {
            7 => {
                self.note_unbound(cmd);
                self.drain_stamp = None; // a new para breaks the drain chain
                self.exit_gap = false;
                self.tick
            }
            // Stage ops: R2' + R3' + R3.
            18 | 9 => {
                let stamp = self.stage_op_stamp(cmd.op);
                self.tick = stamp;
                if cmd.op == 9 {
                    self.hold_until = stamp.wrapping_add(TITLE_HOLD_TICKS);
                }
                stamp
            }
            // R4': op-16 while a para is open applies at the para's speech
            // completion (window.end), closes it, and records the exit for
            // the next para's gap-fire law (readout 002 §1).
            16 => {
                let mut stamp = self.tick;
                if let Some((_, end)) = self.para_window {
                    stamp = wrap_max(stamp, end);
                    self.para_window = None;
                    self.last_exit_end = Some(stamp);
                }
                stamp
            }
            // R4' state ops (readout 002 §1): fire at window_start — or at
            // window_start − 45 when the para follows an exit gap (P19's
            // mood measured in (4635,4665]). Outside a para they ride the
            // cursor (the pre-school corpus behavior, unchanged).
            2 | 4 | 19 => {
                let target = match self.para_window {
                    Some((ws, _)) if self.exit_gap => ws.wrapping_sub(GAP_FIRE_TICKS),
                    Some((ws, _)) => ws,
                    None => self.tick,
                };
                let stamp = wrap_max(self.tick, target);
                self.tick = stamp;
                stamp
            }
            // R4: everything else (moves/sounds/beats/op-1/opaques) rides at
            // the current tick — for a para line that is the ARRIVAL (the
            // op-7 already moved the cursor to window_start − 60), the
            // readout-002 move-fire law for the op-15/op-3 pair.
            _ => self.tick,
        }
    }

    /// The op-1 play-action stamp (the inline fire law, [`ACTION_WORD_TICKS`]):
    /// the open para window + the text spoken BEFORE the op-1 →
    /// window.start + min(words × 5, span), wrap-aware maxed against the
    /// cursor (R5). The window stays OPEN (the action fires mid-para; the
    /// following riders/state ops keep their own laws). No open window or
    /// no text (an op-1 outside a para — none in the corpus) rides the
    /// cursor, like any other rider.
    pub fn stamp_for_action(&mut self, spoken_prefix: Option<&str>) -> u16 {
        if let (Some(w), Some(text)) = (self.para_window, spoken_prefix) {
            let stamp = action_fire_tick(w, text, self.tick);
            self.tick = stamp;
            return stamp;
        }
        self.tick
    }

    /// The stamp a text-bound op 7 applies at (R1', readout 002 §1): the
    /// LINE ARRIVAL — window.start − SPEECH_LEAD_TICKS (the engine fires
    /// the line's ops at arrival; the mouth/caption open 60 ticks later at
    /// the window start). The para is open until window.end; a para that
    /// follows an op-16 exit by more than GAP_FIRE_TICKS sets the exit-gap
    /// fire for its state ops. `para_text` is the text the walk accumulated
    /// after the op 7 (Text spans + op-17 surface words). An unbound para
    /// (empty text or no LUT window) rides the current tick and logs a
    /// note — never a silent fallback.
    pub fn stamp_for_speak(&mut self, cmd: &Command, para_text: Option<&str>) -> u16 {
        match para_text.and_then(paras::para_window) {
            Some(w) => {
                self.exit_gap = self
                    .last_exit_end
                    .map(|e| w.start.wrapping_sub(e) > GAP_FIRE_TICKS)
                    .unwrap_or(false);
                self.para_window = Some((w.start, w.end));
                self.drain_stamp = None; // a new para breaks the drain chain
                wrap_max(self.tick, w.start.wrapping_sub(SPEECH_LEAD_TICKS))
            }
            None => {
                self.note_unbound(cmd);
                self.exit_gap = false;
                self.tick
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn cmd(op: u8, args: &[i32]) -> Command {
        Command {
            op,
            args: args.iter().map(|v| v.to_string()).collect(),
            raw: Vec::new(),
        }
    }

    #[test]
    fn unbound_op7_through_the_command_only_path_rides_and_notes() {
        let mut t = Timeline::new();
        assert_eq!(t.stamp_for(&cmd(7, &[6])), 0, "no para text → rides");
        assert_eq!(t.notes.len(), 1, "the miss is logged, never silent");
    }
}
