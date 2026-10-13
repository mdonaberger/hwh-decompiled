//! The MAIN16 walk stepper — the walk-job interpolator (MAIN16 1178:0624)
//! and its op-list runner (1178:03c8).
//!
//! Cadence law (1178:0624, speed chop at 1000:0ce7): with dx = x1−x0,
//! dy = y1−y0, `dist = sqrt(dx²+dy²)` and `N = trunc(dist / speed)`.
//! The x87 path computes dist as a double, divides by the speed word and
//! chop-truncates into the 16-bit job field +0x2d — for every i16
//! magnitude the f64 `sqrt`/`div`/`trunc` sequence below is an exact
//! match (i16 inputs are exact in f64; both sqrt and div round-to-nearest
//! exactly like fsqrt/fdiv).
//!
//! Per-step law (1178:0770-07b4 idiom): `x_i = x0 + (x1−x0)·i / N` with
//! the product in 32 bits (16-bit imul) and a truncating division (x86
//! idiv truncates toward zero; Rust's `i32 /` is identical), stepped for
//! i = 1..=N INCLUSIVE (loop guard `cmp N, si; jge`), ONE step per
//! engine tick. Step N lands exactly on (x1, y1); the completion notify
//! api+0x2c(elem, −1, 0, 0xffff) fires at 07e7 after the Nth apply.
//!
//! Job fields (ctor 10a8:025c): +0x11 cel selector, +0x12 has-program,
//! +0x17 op-list cursor, +0x19 mult, +0x1b..+0x21 x0/y0/x1/y1, +0x23
//! dist (double), +0x2b speed, +0x2d N. The corpus speed is pinned at 8
//! (demo pair (237,54)→(115,50) → N=15; jjfood walk-in Δ(395,5) → N=49).
//!
//! Op-list runner (1178:03c8): records of stride 8 — dword @+0, tag u16
//! @+4, param i16 @+6 — dispatched one per tick through the five-handler
//! table {0420, 0484, 04ad, 04b3, 04d8}: tag 0 = SetCel
//! (api+0x0c(elem, param + (cel_selector ? 250 : 0)); 250 = the
//! walk-pose cel block), tag 1 = api+0x30, tag 2 = HALT, tag 3 = wait
//! (api+0x24 → prop3 = −param), tag 4 = stop-walk. Cursor = job+0x17;
//! cursor past the end frees the job with the completion notify
//! api+0x2c(elem, far 1058:1dab, cursor | −1).
//!
//! Walk-anchor law (closes the 2026-10-13 direction divergence, oracle:
//! golden/macos9/sessions/user-corpus-captures/jjfood/analysis/
//! walk_oracle_results.md). The op-15 record args are RELATIVE to the
//! actor's staged position: the walk TARGET = staged + (dx, dy) — the
//! arm side runs an anchor calculator (FUN_1148_27d6 decomp main16_raw.c
//! :25911 wires the calculator result into job+0x48; calculators
//! 1120:152a kind 0 / 1120:1472 kind≠0 = base − origin +
//! find(id)->+0x42/+0x3e over the pose-def array) and the outcome is
//! arithmetic-exact on all four corpus walk-ins: −47+395=348 (Lucille),
//! −67+395=328 (Chuck), −56+395=339 (Tiffanie), −262+395=133 (Charlotte,
//! philned); view y likewise (staged_y − dy = pin_y). The walk START is
//! NOT the staged spot: the run executor 10a8:0556 takes FROM = the
//! current pos for a visible thing (@057f-058b) but the offstage entry
//! anchor otherwise (@0591-05de) — op-15 parses side = (op==1) → 0, so
//! the getter is 1058:0500 which reads the group's default entry x
//! (+0x12) unconditionally (@0528; the +0x14 left/right selector variant
//! 1058:046c serves op-1 enter records). Measured/derived entry anchors:
//! Lucille −47 (measured cast default; enters offstage-LEFT walking
//! RIGHT), Chuck 723, Tiffanie 734, Charlotte 528 (pin+395; philned bbox
//! ≈523-573) — the right-side trio enters offstage-RIGHT walking LEFT
//! and satisfies entry = 790 − |staged_x| (stage-designer mirror;
//! [INFERENCE]). N stays side-invariant: |Δ| = 395.03 for all three
//! jjfood walk-ins → N=49 at speed 8. The recorder text "enters from
//! offstage left/right" (11c0:1b48/1b63 via 10a8:0320) is replay TEXT
//! only — chosen by the side byte, never drives geometry.
//!
//! Pure model: no I/O, no pixels, no host types.

/// The corpus walk speed (thing job field +0x2b): pinned by the demo
/// pair (237,54)→(115,50) at speed 8 → N=15 (WALK_CADENCE_0624.md) and
/// the jjfood walk-in Δ(395,5) → N=49 (user-corpus-captures/jjfood
/// walk-oracle results). The engine init is per-actor; every captured
/// walk runs at 8.
pub const WALK_SPEED: i16 = 8;

/// One walk job (1178:0624): the interpolation state plus the op-list
/// cursor. `i` counts drained steps; step() is the ONE-STEP-PER-TICK
/// driver entry.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct WalkJob {
    pub x0: i16,
    pub y0: i16,
    pub x1: i16,
    pub y1: i16,
    /// Job +0x2b — divisor of the cadence law.
    pub speed: i16,
    /// Job +0x2d — `trunc(dist / speed)`; 0 = completion without steps.
    pub n: i16,
    /// Steps drained so far (0..=n).
    pub i: i16,
    /// Set once the final step landed (or n == 0 was drained): the
    /// api+0x2c completion has fired.
    done: bool,
}

impl WalkJob {
    /// Ctor (10a8:025c): derive N from the endpoints and the speed.
    pub fn new(x0: i16, y0: i16, x1: i16, y1: i16, speed: i16) -> WalkJob {
        let n = WalkJob::steps_between(x0, y0, x1, y1, speed);
        WalkJob { x0, y0, x1, y1, speed, n, i: 0, done: false }
    }

    /// 1178:0624 N derivation: `trunc(sqrt(dx²+dy²) / speed)`. speed ≤ 0
    /// yields 0 (no engine-observed case; defensive against the div-by-0
    /// the x87 would raise). The f64→i16 cast saturates, mirroring the
    /// 16-bit job field.
    pub fn steps_between(x0: i16, y0: i16, x1: i16, y1: i16, speed: i16) -> i16 {
        if speed <= 0 {
            return 0;
        }
        let dx = i32::from(x1) - i32::from(x0);
        let dy = i32::from(y1) - i32::from(y0);
        let dist = ((dx * dx + dy * dy) as f64).sqrt();
        (dist / f64::from(speed)).trunc() as i16
    }

    /// Step i of the interpolation (1178:0770-07b4): `x0 + (x1−x0)·i / N`
    /// with the product widened to 32 bits and a truncating division
    /// (toward zero — x86 idiv semantics, NOT floor). i = 0 returns the
    /// start; i = N lands exactly on (x1, y1).
    pub fn position(&self, i: i16) -> (i16, i16) {
        let n = i32::from(self.n.max(1));
        let i = i32::from(i);
        let x = i32::from(self.x0) + (i32::from(self.x1) - i32::from(self.x0)) * i / n;
        let y = i32::from(self.y0) + (i32::from(self.y1) - i32::from(self.y0)) * i / n;
        (x as i16, y as i16)
    }

    /// ONE step per engine tick (1178:0624 loop, i = 1..=N inclusive).
    /// `None` once complete — including the n == 0 walk, which completes
    /// without moving (the loop body never runs; the notify fires).
    pub fn step(&mut self) -> Option<(i16, i16)> {
        if self.done {
            return None;
        }
        if self.n == 0 {
            self.done = true;
            return None;
        }
        self.i += 1;
        let p = self.position(self.i);
        if self.i >= self.n {
            self.done = true;
        }
        Some(p)
    }

    /// The api+0x2c completion state (07e7).
    pub fn done(&self) -> bool {
        self.done
    }

    /// The full step table i = 1..=N (the burst the engine compiles into
    /// the thing VM through api+0x1c ABSPOS appends).
    pub fn steps(&self) -> Vec<(i16, i16)> {
        (1..=self.n).map(|i| self.position(i)).collect()
    }
}

/// One op-list record (1178:03c8 stride-8 entry, tag/param halves).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct OpRecord {
    pub tag: u16,
    pub param: i16,
}

/// The host-visible effect of one runner tick.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum OpEffect {
    /// tag 0 — SetCel: api+0x0c(elem, param + (cel_selector ? 250 : 0));
    /// 0xfa = the walk-pose cel block selected by job+0x11.
    SetCel(i16),
    /// tag 1 — api+0x30(elem, param).
    Api30(i16),
    /// tag 2 — HALT: the runner stops and never resumes.
    Halt,
    /// tag 3 — wait: api+0x24(elem, −param) → prop3 = −param; a pacing
    /// record that consumes its dispatch tick.
    Wait(i16),
    /// tag 4 — stop-walk: cancels the interpolation; the list keeps
    /// consuming until HALT or end.
    StopWalk,
}

/// The walk job's op-list program (1178:03c8): one record per tick, the
/// five-handler dispatch, HALT/end completion.
#[derive(Clone, Debug)]
pub struct OpList {
    records: Vec<OpRecord>,
    cursor: usize,
    /// Job +0x11 — biases tag-0 SetCel params by the 250 walk-pose block.
    cel_selector: bool,
    halted: bool,
}

impl OpList {
    pub fn new(records: Vec<OpRecord>, cel_selector: bool) -> OpList {
        OpList { records, cursor: 0, cel_selector, halted: false }
    }

    /// Job +0x17 — the record cursor.
    pub fn cursor(&self) -> usize {
        self.cursor
    }

    pub fn halted(&self) -> bool {
        self.halted
    }

    /// ONE record per engine tick (1178:03c8). `None` once a HALT ran or
    /// the cursor passed the end — the host fires the completion notify
    /// api+0x2c(elem, far 1058:1dab, cursor | −1) on that transition.
    /// A tag outside the five-handler table stops the run (the dispatch
    /// has no sixth handler; the engine's table walk falls through).
    pub fn tick(&mut self) -> Option<OpEffect> {
        if self.halted || self.cursor >= self.records.len() {
            return None;
        }
        let rec = self.records[self.cursor];
        self.cursor += 1;
        Some(match rec.tag {
            0 => OpEffect::SetCel(rec.param + if self.cel_selector { 250 } else { 0 }),
            1 => OpEffect::Api30(rec.param),
            2 => {
                self.halted = true;
                OpEffect::Halt
            }
            3 => OpEffect::Wait(rec.param),
            4 => OpEffect::StopWalk,
            _ => {
                self.halted = true;
                OpEffect::Halt
            }
        })
    }
}

/// Per-actor offstage entry anchor x — the VM group's default entry field
/// (+0x12; getter 1058:0500 reads it unconditionally for op-15 walks,
/// side=0). Corpus-frozen values (see the module-header anchor law):
/// unlisted slots yield `None` and the caller keeps the staged position
/// (engine behavior when the group field is unset, cf. the
/// 1058:046c @0481-0499 gate structure that returns early without an
/// entry point).
pub fn corpus_entry_x(char_id: i32) -> Option<i16> {
    let x = match char_id {
        10 => -47, // Lucille: measured cast default; enters offstage-LEFT
        6 => 723,  // Chuck: pin 328 + 395; enters offstage-RIGHT
        3 => 734,  // Tiffanie: pin 339 + 395; enters offstage-RIGHT
        5 => 528,  // Charlotte (philned): pin 133 + 395; bbox ≈523-573
        _ => return None,
    };
    Some(x)
}

/// Per-actor staged rest spot (the VM thing +0x28 at the walk arm — the
/// anchor calculators' `base`): the corpus cast's offstage rest points.
/// Lucille's is measured (cast default, oracle walk-in #1); the rest are
/// the law's exact inverse, pin − (395, dy) with the player view y −= dy.
/// Unlisted slots yield `None` and the caller keeps the actor's current
/// position (the cast table is per-actor VM data with no recovered
/// loader; PROGRESS addendum 2026-10-13).
pub fn corpus_staged_pos(char_id: i32) -> Option<(i16, i16)> {
    match char_id {
        10 => Some((-47, 22)),  // Lucille: measured cast default
        6 => Some((-67, 21)),   // Chuck: pin (328,16) − Δ(395,−5)
        3 => Some((-56, 34)),   // Tiffanie: pin (339,29) − Δ(395,−5)
        5 => Some((-262, 98)),  // Charlotte (philned): pin (133,48) − (395,−50)
        _ => None,
    }
}
#[cfg(test)]
mod tests {
    use super::*;

    /// Demo walk pair (WALK_CADENCE_0624.md cross-check): (237,54) →
    /// (115,50) at speed 8 → dx=−122, dy=−4, dist=√14900≈122.0655 →
    /// N=15; the full per-step table with 16-bit C-trunc math.
    #[test]
    fn demo_pair_n15_full_table() {
        let job = WalkJob::new(237, 54, 115, 50, 8);
        assert_eq!(job.n, 15);
        let expected = [
            (229, 54),
            (221, 54),
            (213, 54),
            (205, 53),
            (197, 53),
            (189, 53),
            (181, 53),
            (172, 52),
            (164, 52),
            (156, 52),
            (148, 52),
            (140, 51),
            (132, 51),
            (124, 51),
            (115, 50),
        ];
        assert_eq!(job.steps(), expected, "step table 1..=15, C-trunc");
        // Endpoint exactness: step N lands ON the target.
        assert_eq!(expected[14], (115, 50));
    }

    /// jjfood walk-in Δ(395,5) from the Lucille cast default (−47,22):
    /// dist=√156050≈395.0316 → N=49 at speed 8; one step per tick to
    /// completion; step 49 lands on (348,17).
    #[test]
    fn jjfood_walk_in_n49_steps_to_completion() {
        let mut job = WalkJob::new(-47, 22, 348, 17, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.position(24), (146, 20), "mid-walk C-trunc spot");
        let mut landed = Vec::new();
        while let Some(p) = job.step() {
            landed.push(p);
        }
        assert_eq!(landed.len(), 49, "i = 1..=N inclusive");
        assert_eq!(landed[0], (-39, 22), "first step: −47 + 395/49");
        assert_eq!(*landed.last().unwrap(), (348, 17), "endpoint exact");
        assert!(job.done());
        assert_eq!(job.step(), None, "post-completion steps are None");
    }

    /// The truncation is toward zero (x86 idiv), not floor: a 1px move
    /// over N steps holds the start coordinate until the final step from
    /// BOTH directions.
    #[test]
    fn truncation_is_toward_zero_not_floor() {
        let down = WalkJob::new(10, 10, 10, 11, 8); // dist 1 < speed → N=0
        assert_eq!(down.n, 0);
        // Force a sub-speed-per-step drift: 3px over 15 steps at speed 8
        // → dist 3 → N=0 too, so build the case directly through
        // position(): dy=1 with n=3 rounds 1/3 → 0 (toward zero).
        let mut job = WalkJob::new(0, 0, 0, 1, 1);
        job.n = 3; // what the law would derive at dist≈3, speed 1
        assert_eq!(job.position(1), (0, 0), "1/3 truncates to 0");
        assert_eq!(job.position(2), (0, 0), "2/3 truncates to 0");
        assert_eq!(job.position(3), (0, 1), "3/3 exact");
        let mut job = WalkJob::new(0, 1, 0, 0, 1);
        job.n = 3;
        assert_eq!(job.position(1), (0, 1), "−1/3 truncates to 0 (not −1)");
        assert_eq!(job.position(2), (0, 1), "−2/3 truncates to 0 (not −1)");
        assert_eq!(job.position(3), (0, 0), "−3/3 exact");
    }

    #[test]
    fn zero_length_and_bad_speed_complete_without_steps() {
        let mut still = WalkJob::new(5, 6, 5, 6, 8);
        assert_eq!(still.n, 0);
        assert_eq!(still.step(), None, "n == 0: completion, no movement");
        assert!(still.done());
        let mut bad = WalkJob::new(0, 0, 300, 40, 0);
        assert_eq!(bad.n, 0, "speed ≤ 0 is defensive: no steps");
        assert_eq!(bad.step(), None);
    }

    /// N derivation cross-checks: bioclass 88px move Δ(−88,4) →
    /// dist √7760 ≈ 88.09 → N=11 (WALK_CADENCE_0624.md); jjfood
    /// walk-OUT (348,17)→(−45,35) → dist √(393²+18²) ≈ 393.4 → N=49.
    #[test]
    fn cadence_matches_corpus_walks() {
        assert_eq!(WalkJob::steps_between(139, 32, 51, 36, 8), 11);
        assert_eq!(WalkJob::steps_between(348, 17, -45, 35, 8), 49);
    }

    #[test]
    fn op_list_runs_one_record_per_tick_with_cel_bias() {
        let mut list = OpList::new(
            vec![
                OpRecord { tag: 0, param: 1 },
                OpRecord { tag: 3, param: 30 },
                OpRecord { tag: 4, param: 0 },
                OpRecord { tag: 0, param: 2 },
                OpRecord { tag: 1, param: 7 },
            ],
            true,
        );
        assert_eq!(list.cursor(), 0);
        assert_eq!(list.tick(), Some(OpEffect::SetCel(251)), "1 + 250 block bias");
        assert_eq!(list.cursor(), 1);
        assert_eq!(list.tick(), Some(OpEffect::Wait(30)), "prop3 pacing record");
        assert_eq!(list.tick(), Some(OpEffect::StopWalk));
        assert_eq!(list.tick(), Some(OpEffect::SetCel(252)), "2 + 250");
        assert_eq!(list.tick(), Some(OpEffect::Api30(7)));
        assert_eq!(list.tick(), None, "cursor past end: completion");
        assert_eq!(list.tick(), None);
    }

    #[test]
    fn op_list_unbiased_cel_and_halt() {
        let mut list = OpList::new(
            vec![
                OpRecord { tag: 0, param: 4 },
                OpRecord { tag: 2, param: 0 },
                OpRecord { tag: 1, param: 9 },
            ],
            false,
        );
        assert_eq!(list.tick(), Some(OpEffect::SetCel(4)), "no selector: no bias");
        assert_eq!(list.tick(), Some(OpEffect::Halt));
        assert!(list.halted());
        assert_eq!(list.tick(), None, "HALT stops the run for good");
    }

    /// The op-15 walk-anchor law, all four corpus walk-ins: target =
    /// staged + (dx, dy) (player view: y −= dy), start = the per-actor
    /// entry anchor (`corpus_entry_x`), N = trunc(|Δ|/8) = 49 for every
    /// jjfood/philned walk-in. Direction flips with the entry side:
    /// Lucille walks RIGHT from −47; Chuck/Tiffanie/Charlotte walk LEFT
    /// from their right-side anchors.
    #[test]
    fn op15_entry_anchor_law_walk_ins() {
        // Walk-in #1, Lucille (slot 10): staged (−47,22), pin (348,17).
        assert_eq!(corpus_entry_x(10), Some(-47));
        let mut job = WalkJob::new(-47, 22, -47 + 395, 22 - 5, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.step(), Some((-39, 22)), "rightward first step");
        assert_eq!(job.step(), Some((-31, 22)), "Δy·2=−10/49 still 0");
        // Walk-in #2, Chuck (slot 6): staged (−67,21), pin (328,16).
        assert_eq!(corpus_entry_x(6), Some(723));
        let mut job = WalkJob::new(723, 21, -67 + 395, 21 - 5, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.step(), Some((715, 21)), "LEFTWARD first step");
        assert_eq!(job.step(), Some((707, 21)), "Δy·2=−10/49 still 0");
        assert_eq!(job.position(24), (530, 19), "mid-walk C-trunc");
        while job.step().is_some() {}
        assert_eq!(job.step(), None);
        // Walk-in #3, Tiffanie (slot 3): staged (−56,34), pin (339,29).
        assert_eq!(corpus_entry_x(3), Some(734));
        let job = WalkJob::new(734, 34, -56 + 395, 34 - 5, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.position(1), (726, 34));
        assert_eq!(job.position(49), (339, 29), "lands on the pin");
        // Charlotte (philned, slot 5): staged (−262,98), pin (133,48),
        // dy=50 → dist=√(395²+50²)≈398.3 → N=49.
        assert_eq!(corpus_entry_x(5), Some(528));
        let job = WalkJob::new(528, 98, -262 + 395, 98 - 50, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.position(49), (133, 48));
        // Unlisted slots keep the actor's current position.
        assert_eq!(corpus_entry_x(1), None);
        assert_eq!(corpus_entry_x(8), None);
        // Staged rest spots (the anchor calculators' base): measured
        // Lucille; pin − Δ for the derived trio.
        assert_eq!(corpus_staged_pos(10), Some((-47, 22)));
        assert_eq!(corpus_staged_pos(6), Some((-67, 21)));
        assert_eq!(corpus_staged_pos(3), Some((-56, 34)));
        assert_eq!(corpus_staged_pos(5), Some((-262, 98)));
        assert_eq!(corpus_staged_pos(1), None);
    }

    /// Walk-out B stays a from-current-pos walk (op-3 MoveTo, the
    /// 10a8:0556 visible branch @057f-058b): Lucille (348,17) → (−45,35),
    /// N=49, leftward — the driver's op-3 path needs no entry anchor.
    #[test]
    fn op3_walk_out_keeps_from_current_pos() {
        let mut job = WalkJob::new(348, 17, -45, 35, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.step(), Some((340, 17)), "leftward, y step <1");
    }
}
