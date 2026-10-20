//! ACTN action-program runner (self-contained law — the lost 2026-10-15
//! findings doc's §5-6; the law text survives here and in the actn.rs/
//! player.rs cites, re-derived from the golden capture).
//!
//! A mood op whose (body, mood) has an ACTN record — and, wave-26, the
//! act verbs op-1/op-19 (`Command::Pose`/`Command::Action`, both the
//! ACTN id `roster*100 + payload`) — run the authored op stream on that
//! actor, per the seg-1178 runner law (actn.rs cites): the runner
//! TRANSCRIBES each op into thing-stream records and the VM drains one
//! record group per tick; op 0 SetCel swaps the whole-body cel to the
//! authored absolute Im08 id; op 1 = the face verb (the talk-family
//! decade selector — already carried by the state-op fire's
//! `talk_family`, so the runner records it but the selector consumes
//! `talk_family`); op 3 Wait holds N ticks. Program end clears the cel
//! override and the actor returns to the family/frame selection law.
//!
//! CADENCE (wave-26, measured — recomp/target/chucktail/
//! q1_speech_cels.json): the golden ACTN 603 "sip from coconut" stream
//! (Chuck, para 21) advances EXACTLY one walk-cycle cel per 5 engine
//! ticks with the Face ops consuming ZERO — the golden 15-tick frames
//! lock SetCel ordinals #1/#4/#7/#10/#12/#15/#18 (6517/6520/6523/6526/
//! 6523/6520/6517) at 3156/3171/3186/3201/3216±4/3231/3246±4, i.e.
//! +3 cels per 15-tick frame (5 ticks/cel; the two Faces in the
//! idx1→idx6 span ride free: 3 cels + 2 Faces = 15 ticks). Mechanically
//! this is the transcription law: SetCel appends cel + wait(−1), and a
//! NEGATIVE wait scales by the thing timescale (anim.rs op3: `w >= 0 ?
//! w : -w * timescale`) — the measured corpus τ = 5; the Face verb
//! (api+0x30) appends NO record, so it costs no stream tick. A literal
//! Wait op (api+0x24, arg ≥ 0) holds its arg verbatim (unscaled — the
//! w ≥ 0 branch; ACTN 605 "stare" carries the corpus's only one: 6).

use hwh_assets::actn::{ActnOp, RunnerTag, runner_tag};

/// The act lane's SetCel pacing — the thing TIMESCALE the transcribed
/// wait(−1) scales by (anim.rs op3: `w >= 0 ? w : -w * timescale`).
/// PER-PLAY corpus pacing data (bounded-open writer, the same class as
/// `walk::DEFAULT_THING_SPEED`'s corpus-fit 8 vs the ctor 20), carried
/// on the arm (`Player::actn_cel_ticks`, stamped by play_hhi):
///
/// - **jjfood = 5** — the strict 7-lock fit (recomp/target/chucktail/
///   q1_speech_cels.json): SetCel ordinals #1/#4/#7/#10/#12/#15/#18
///   (6517/6520/6523/6526/6523/6520/6517) at 3156/3171/3186/3201/
///   3216±4/3231/3246±4 with the arm at the text position S=3151 —
///   c=5 is the ONLY constant with a nonempty S intersection (c=4
///   goes disjoint at #1-vs-#10, 1t/op at #1-vs-#4), Faces free.
/// - **default = 1** — the zero-init semantics (the wait still defers
///   one wall tick per pass) + wave-36's bioclass human video review
///   (~1t/op on the ACTN 2002 cry); the bioclass golden capture cannot
///   arbitrate cel flips (the 165xx/205xx act cels never lock above
///   NCC ≈0.61/0.35 anywhere near the dispatch windows — measured
///   2026-10-16, half-scale sweep), so the human calibration stands.
pub const ACTN_CEL_TICKS_JJFOOD: u32 = 5;

pub struct ActionRun {
    /// Op-1 PlaySnd args (the `snd ` ids), set by the Face arm and
    /// drained by the caller each tick (the runner holds no player
    /// reference - the 1994-simple pending slot).
    pub pending_snd: Option<i16>,
    pub ops: Vec<ActnOp>,
    pub pc: usize,
    pub wait: u32,
    /// The per-play SetCel divisor (the thing timescale; see
    /// [`ACTN_CEL_TICKS_JJFOOD`] for the measured values).
    pub cel_ticks: u32,
}

impl ActionRun {
    /// Advance one tick. Returns the authored cel id to draw this tick
    /// (the last SetCel), if the program is running.
    pub fn tick(&mut self) -> Option<i32> {
        if self.wait > 0 {
            self.wait -= 1;
            return None; // hold: the caller keeps the last cel
        }
        while self.pc < self.ops.len() {
            let op = self.ops[self.pc];
            self.pc += 1;
            match runner_tag(op.op) {
                Some(RunnerTag::SetCel) => {
                    // The transcribed cel + wait(−1) group: the cel draws
                    // NOW and the next op drains cel_ticks later (the
                    // thing timescale, module header).
                    self.wait = self.cel_ticks.max(1) - 1;
                    return Some(op.arg as i32);
                }
                Some(RunnerTag::Face) => {
                    // Tag 1 = PlaySnd (the landed 01:18 cry law, 33901970:
                    // ACTN 2002's Face op plays snd 20005 — the arg is
                    // the `snd ` resource id, stored verbatim). The verb
                    // appends NO stream record = ZERO ticks (the measured
                    // jjfood cadence: 3 cels + 2 Faces = 15 ticks; the
                    // pre-change tick-consuming Face was wrong by the
                    // 7-lock fit). The api+0x30 face-piece PLACEMENT for
                    // present Im08 ids (e.g. the roster-8 8001) = the
                    // documented follow-up — RF-absent ids (Chuck's
                    // 6003-6008) draw nothing, the silent-skip law.
                    self.pending_snd = Some(op.arg as i16);
                }
                Some(RunnerTag::Wait) => {
                    // api+0x24 with a non-negative arg: prop3 = −arg, the
                    // VM holds arg ticks verbatim (unscaled).
                    self.wait = op.arg.saturating_sub(1) as u32;
                    return None; // the Wait op consumes its first tick
                }
                Some(RunnerTag::Halt) | Some(RunnerTag::Stop) | None => {
                    self.pc = self.ops.len();
                    return None;
                }
            }
        }
        None
    }

    pub fn finished(&self) -> bool {
        self.pc >= self.ops.len() && self.wait == 0
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn run(ops: &[(u16, u16)]) -> ActionRun {
        ActionRun {
            pending_snd: None,
            ops: ops.iter().map(|&(op, arg)| ActnOp { op, arg }).collect(),
            pc: 0,
            wait: 0,
            cel_ticks: 5,
        }
    }

    /// The measured cadence on the REAL ACTN 603 op stream (the sip:
    /// 20 SetCels + 5 Faces, actndump/dump.txt line 4): one cel per 5
    /// ticks, Faces free. Hand-derived tick table (arm = tick 0, first
    /// `tick()` call = tick 1): 6516@1, 6517@6, [F6005], 6518@11,
    /// 6519@16, [F6006], 6520@21, 6521@26, 6522@31, 6523@36, [F6007],
    /// 6524@41, 6525@46, 6526@51, 6527@56, 6523@61, [F6008], 6522@66,
    /// 6521@71, [F6003], 6520@76, 6519@81, 6518@86, 6517@91, 6516@96,
    /// finished by tick 101. The golden frames lock ordinals #1/#4/#7/
    /// #10/#12/#15/#18 at 3156/3171/3186/3201/3216±4/3231/3246±4 —
    /// 6517's two visits 90 ticks apart (3156→3246) vs the table's
    /// 6→91: the ±4 name-snap + the golden arm at its speech-paced text
    /// position (~3151, q1_speech_cels) vs the port's para dispatch.
    #[test]
    fn actn603_cadence_is_one_cel_per_five_ticks_faces_free() {
        let ops: Vec<ActnOp> = lib_actn603().expect("ACTORS1 fork present");
        assert_eq!(ops.len(), 25, "actndump: the sip carries 25 ops");
        assert_eq!(
            ops.iter().filter(|o| o.op == 1).count(),
            5,
            "five Face verbs (6005/6006/6007/6008/6003)"
        );
        let mut r = ActionRun { pending_snd: None, ops, pc: 0, wait: 0, cel_ticks: 5 };
        let mut drew: Vec<(u64, i32)> = Vec::new();
        let mut snds = 0;
        for t in 1..=200u64 {
            if let Some(cel) = r.tick() {
                drew.push((t, cel));
            }
            if let Some(s) = r.pending_snd.take() {
                snds += 1;
                assert!(
                    [6005i16, 6006, 6007, 6008, 6003].contains(&s),
                    "unexpected face arg {s}"
                );
            }
            if r.finished() {
                assert_eq!(t, 100, "the last cel's 5-tick hold ends the program at 96+4");
                break;
            }
        }
        let at = |t: u64| drew.iter().find(|(tt, _)| *tt == t).map(|(_, c)| *c);
        assert_eq!(at(1), Some(6516));
        assert_eq!(at(6), Some(6517), "golden 3156 lock (arm + 5)");
        assert_eq!(at(21), Some(6520), "golden 3171 lock (arm + 20)");
        assert_eq!(at(36), Some(6523), "golden 3186 lock (arm + 35)");
        assert_eq!(at(51), Some(6526), "golden 3201 lock (arm + 50)");
        assert_eq!(at(61), Some(6523), "the revisit (golden 3216±4)");
        assert_eq!(at(76), Some(6520), "golden 3231 lock");
        assert_eq!(at(91), Some(6517), "the second 6517 (golden 3246±4)");
        assert_eq!(at(96), Some(6516), "the walk rest");
        assert_eq!(drew.len(), 20, "every SetCel drew exactly once");
        assert_eq!(snds, 5, "each Face verb fired its pending_snd once (the 01:18 law)");
    }

    /// The literal Wait op holds its arg VERBATIM (unscaled — the w ≥ 0
    /// branch of the op3 law), then the stream resumes at the divisor.
    /// ACTN 605 "stare" = SetCel 6540, SetCel 6541, Wait 6 (actndump):
    /// 6540@1 (hold 2-5), 6541@6 (hold 7-10), the Wait consumes tick 11
    /// and holds 12-16 (6 ticks total), finished at 17.
    #[test]
    fn wait_arg_holds_verbatim_then_stream_resumes() {
        let mut r = run(&[(0, 6540), (0, 6541), (3, 6)]);
        assert_eq!(r.tick(), Some(6540), "tick 1");
        for t in 2..=5 {
            assert_eq!(r.tick(), None, "tick {t} holds 6540");
        }
        assert_eq!(r.tick(), Some(6541), "tick 6");
        for t in 7..=10 {
            assert_eq!(r.tick(), None, "tick {t} holds 6541");
        }
        assert!(!r.finished(), "the Wait still holds");
        assert_eq!(r.tick(), None, "tick 11: the Wait op's own tick");
        for t in 12..=16 {
            assert_eq!(r.tick(), None, "tick {t} holds (Wait arg 6, verbatim)");
        }
        assert_eq!(r.tick(), None, "tick 17: stream exhausted");
        assert!(r.finished());
    }

    fn lib_actn603() -> Option<Vec<ActnOp>> {
        let dir = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../..")
            .join("iso_extract");
        if !dir.exists() {
            eprintln!("skipping: iso_extract/ not present (gitignored)");
            return None;
        }
        let lib = ResourceLibrary::load_dir(&dir).expect("load forks");
        let d = lib.resource(b"ACTN", 603)?;
        hwh_assets::actn::decode_actn(603, d).map(|a| a.ops)
    }

    use hwh_assets::rsrc::ResourceLibrary;
}
