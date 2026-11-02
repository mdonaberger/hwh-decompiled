// law: THE SPEECH-BOUND MOUTH-CEL DRIVER (readout 000 §2, 2026-10-31 —
// PARAMOUNT actor-realization law). During the SPEAKER's para window the
// engine draws a band-30 mouth overlay over the CLOSED body, toggling at
// per-word cadence; golden-validated composite-independently on two
// speakers (Gary P2/P10, Matt P6 — toggle ticks + exact overlay dest
// measured, readout §2.2; repro mouth_law_measure.py §1-3).
//
// The engine mechanism (asm, readout §2.1): StartSpeech `FUN_1158_1e01`
// posts the para into the thing-VM queue; the viseme select
// `FUN_1050_0774` (`1050:07e6-080a`) maps the per-word SVTTS phoneme
// class → si ∈ {0..4} and redraws `base + st[+0x20]×5 + 30 + si` on the
// view+0x73 proxy ONLY when the si changed; `FUN_1050_086b` resets to
// set-frame 0 (closed). The overlay dest is the standard blit law with
// the MOUTH cel's OWN Im08 anchor (readout §2.1 item 5): golden
// Gary bbox (304,125) = the anchor-law dest (303,126) exact; Matt bbox
// (316,132) = dest exact.
//
// THE PORT LAW v1 (SVTTS-absent doctrine, PLAN.md Phase 3; the ticket-001
// law sentence): the exact viseme stream is SVTTS-derived (the DLL never
// shipped) and golden's own stream is audio-irregular — e.g. Gary P2 shows
// OPEN at both t990 AND t1005 (two consecutive word slots), which NO
// uniform binary per-word alternation can produce (parity argument: four
// consecutive 15-tick parity flips then a non-flip are contradictory span
// constraints). The honest port law, never fitted to toggle ticks:
//   * uniform word timing over the PARA WINDOW: span = (end − start) /
//     word_count (integer floor, min 1), word_count = whitespace-split
//     tokens of the para text (the PARA_WINDOWS oracle key);
//   * phase: OPEN on even word slots (speech opens the mouth at the window
//     start), CLOSED on odd slots;
//   * OPEN draws the overlay cel `{design}{X}{30 + set×5 + shape}` with
//     set = the mood's EXPR w2 (law 9 — `cel_resolution::mouth_set_of`;
//     0 when the mood is unmapped) and shape si=2; CLOSED draws NOTHING.
//     (The set was the constant 0 in v1 — the per-mood w2 is now measured:
//     readout-1653/000 §4, 5/5 windows incl. Gary mood 7 → set 2, whose
//     16442 (14×15) fits his measured 13×13 toggle box. The set rides the
//     ACTOR'S MOOD, not the speaker's window: unmapped mood → set 0, never
//     an invented row. The one prescribed fallback — ticket 001: if the
//     school rows regress on the w2 change, apply w2 to design 12 only —
//     stays armed behind the G2.1 gate; do not iterate beyond it.)
//   (The readout §2.2 page-anchored variant — LUT pages as sub-windows —
//   was implemented, measured, and shelved: it scores 10/20 on the §4
//   discriminating ticks vs 9/20 for this para-uniform law — noise either
//   way; the ticket's literal law sentence ships.)
//
// Golden agreement of the shipped law (evidence/001/mouth_toggle.py):
// Gary P2 5/7, Matt P6 1/5, Gary P10 2/8 of the readout §4 discriminating
// ticks — the misses are exactly the audio-viseme gap [VERIFY] #1. An
// always-open driver scores 13/20 and an always-closed 7/20 on the same
// set, so per-tick golden agreement does NOT discriminate the laws — what
// discriminates (and passes) is the WINDOW law: the mouth moves ONLY
// inside the speaker's para window (golden: the idle box is pixel-identical
// across the whole narrator window, MAE 0.000, readout §2.2), the open/
// closed region mechanics, and the anchor-law dest. The per-tick stream
// stays [VERIFY] #1 for the viseme-stream ticket.
//
// NEVER the +50 body during speech: golden-falsified (readout §2.2,
// evidence §5: the drawn body stays CLOSED cel 16402, MAE 13.18 vs 35.00
// for 16452). The mouth arm touches NO body state.
#![allow(dead_code)]

use crate::paras;

/// The armed speech mouth: the op-7 speaker (char id == the staged slot in
/// the demo cast, readout §2.3) bound to its measured para window. One type
/// with the engine state's field (state.rs re-exports this).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct MouthArm {
    pub slot: i16,
    /// Window start, ticks (durations.json ×30 — the oracle).
    pub start: u16,
    /// Window end, ticks (exclusive).
    pub end: u16,
}

/// The OPEN viseme shape si (the ticket law: `{design}{X}{30+set×5+2}` —
/// Gary set 0 → 16432 anchor (188,70), set 2 → 16442; Matt 13432 (101,68),
/// all header-read from the corpus). Which of the 5 shapes at which tick is
/// SVTTS-derived [VERIFY] #1; si=2 is the ticket's pinned v1 shape.
pub const MOUTH_SHAPE: u32 = 2;

/// The mouth overlay cel id for a resolved body BASE and the mood's viseme
/// SET (the EXPR w2, `cel_resolution::mouth_set_of` — the former constant
/// MOUTH_SET 0 generalized to the measured per-mood data, law 9): cel =
/// base + set×5 + 30 + shape (asm `1050:21f5-2229`). The base carries the
/// +50 arm per `FUN_1050_1dfd` @ MAIN16 `1050:1e3b-1e4f`, so a facing-1
/// speaker draws the +50 mouth twins (e.g. Matt facing 1 → 13182).
pub fn mouth_cel_id(base: u32, set: u32) -> u32 {
    base + set * 5 + 30 + MOUTH_SHAPE
}

/// The mouth state at golden `tick` for the armed window [start, end):
/// `Some(true)` = OPEN (draw the overlay), `Some(false)` = CLOSED (draw
/// nothing), `None` = outside the window (the arm is disarmed at window
/// end — the mouth moves ONLY inside the speech window). Comparisons are
/// plain integers: the demo's tick space is monotonic and far from the u16
/// wrap (PLAN.md:285 wrap is behavior, but no demo window straddles it).
pub fn mouth_open_at(arm: &MouthArm, tick: u16) -> Option<bool> {
    if tick < arm.start || tick >= arm.end {
        return None;
    }
    let text = paras::PARA_WINDOWS
        .iter()
        .find(|w| w.start == arm.start && w.end == arm.end)
        .map(|w| w.key)
        .unwrap_or("");
    let words = text.split_whitespace().count().max(1) as u32;
    let span = ((arm.end - arm.start) as u32 / words).max(1);
    let slot = (tick - arm.start) as u32 / span;
    Some(slot.is_multiple_of(2))
}

#[cfg(test)]
mod tests {
    use super::*;

    fn arm(start: u16, end: u16) -> MouthArm {
        MouthArm { slot: 6, start, end }
    }

    #[test]
    fn outside_the_window_is_none() {
        let a = arm(930, 1035);
        assert_eq!(mouth_open_at(&a, 929), None, "before the window");
        assert_eq!(mouth_open_at(&a, 1035), None, "end is exclusive");
        assert_eq!(mouth_open_at(&a, 2000), None);
    }

    #[test]
    fn gary_p2_opens_at_the_window_start_and_alternates() {
        // Law table: 7 words × 15 ticks over [930,1035). The readout §4
        // golden table is o c o c o o c — the law diverges at 1005/1020
        // (the audio-viseme gap [VERIFY] #1, proved unmatchable by any
        // uniform binary law — module header).
        let a = arm(930, 1035);
        let got: Vec<bool> = (930..=1020)
            .step_by(15)
            .map(|t| mouth_open_at(&a, t).unwrap())
            .collect();
        assert_eq!(got, vec![true, false, true, false, true, false, true]);
    }

    #[test]
    fn matt_p6_uniform_word_slots() {
        // P6: 22 words over [1470,1710) → span 10; OPEN on even slots.
        // Golden §4 measured 1485 o, 1501 o2, 1515 o, 1530 c, 1545 o2 —
        // the law matches 1515 only (1/5); the rest is the viseme-stream
        // gap [VERIFY] #1.
        let a = MouthArm { slot: 3, start: 1470, end: 1710 };
        assert_eq!(mouth_open_at(&a, 1485), Some(false), "slot 1");
        assert_eq!(mouth_open_at(&a, 1501), Some(false), "slot 3");
        assert_eq!(mouth_open_at(&a, 1515), Some(true), "slot 4");
        assert_eq!(mouth_open_at(&a, 1530), Some(true), "slot 6");
        assert_eq!(mouth_open_at(&a, 1545), Some(false), "slot 7");
    }

    #[test]
    fn school_window_uses_the_para_text_word_count() {
        // P13 "Hey man, what's going on?" = 5 words over [3675,3765) →
        // 18-tick slots; the mouth opens at the window start.
        let a = MouthArm { slot: 3, start: 3675, end: 3765 };
        assert_eq!(mouth_open_at(&a, 3675), Some(true), "slot 0 = open");
        assert_eq!(mouth_open_at(&a, 3693), Some(false), "90/5 = 18-tick slots");
        assert_eq!(mouth_open_at(&a, 3711), Some(true));
    }

    #[test]
    fn mouth_cel_rides_the_base_including_the_plus50_arm() {
        // asm `1050:1e3b`: the base carries the +50 arm, so the mouth band
        // resolves inside the SAME family (Matt facing 1 → 13182, which
        // exists in ACTORS2 — band census 80-94 = the +50 mouth twins).
        // Set 0 = the corpus default (unmapped mood); set 2 = Gary's
        // measured w2 at his demo moods (law 9).
        assert_eq!(mouth_cel_id(16400, 0), 16432);
        assert_eq!(mouth_cel_id(13400, 0), 13432);
        assert_eq!(mouth_cel_id(13150, 0), 13182);
        assert_eq!(mouth_cel_id(16400, 2), 16442, "Gary mood 7 set 2 (law 9)");
    }
}
