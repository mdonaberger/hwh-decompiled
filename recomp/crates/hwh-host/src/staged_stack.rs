//! W48 staged-stack lane — the census-pinned PARKED body stack (the
//! talkcel/mouthlaw pattern: the golden measurement IS the data).
//!
//! Law (census `target/w47-tiffart/SPEC.md` §5 A2): after her walk
//! completion to the counter (jjfood's 4590 `move 3 85 19`, restaged at
//! 4677), golden's staged state for body 3 is her tick-0 tableau stack —
//! base **3352** (block-3 arms-crossed idle, mirrored) + eye overlay
//! **3365** at origin+(82,29) + the mouth strip 3390 the mouth law already
//! draws — byte-exact from t4746 through the capture end. The port's
//! family law parks the block-1 twin 3152 without the eye (the "ghost
//! pair"), because its staged body-3 state was never block 3 (the port t0
//! opening places only JJ + Billie; the five-figure tableau is the A3
//! lane).
//!
//! The stack REPLACES the ghost (nothing is killed): the base override is
//! a census-pinned cel id at the existing draw site (the own-anchor law
//! lands it — 3152's (173,50) and 3352's (165,51) are each origin + their
//! own anchor), and the eye rides the same verbatim-anchor blit law as the
//! mouth patch. The mouth stream is untouched (3390 is correct today).
//!
//! SCOPING (the bioclass hard byte gate): the profile is wired only for
//! the census plays (`profile_for`, the mouth/talkcel filename
//! convention); the arm fires only at the WALK-END RESTAGE whose record
//! position equals the census park record (85,19) — her earlier 3881
//! restage (the (339,29) ported spot) does NOT arm, and every other
//! play/body keeps the frozen family path byte-for-byte. W52: philned
//! carries the two park-art stacks (bodies 1/4, `base: None` — the
//! current draw stays and only the census piece composites; the
//! `stack()` find is per body, so the sticky arm at the first park
//! carries the origin-relative piece to the second — the offset is the
//! piece's own anchor, park-invariant by the verbatim-anchor law).

use crate::player::StageActor;

/// One census body's staged stack: the base cel override + the eye overlay
/// piece at its offset from the draw origin (record + ACTOR_K). The mouth
/// strip is NOT carried — the mouth law already draws it byte-exact
/// (census §3: "NOT a defect").
pub struct StagedStack {
    pub body: u32,
    /// The parked base cel (absolute Im08 id). Census TL (165,51) =
    /// origin (144,33) + the cel's OWN anchor (21,18) — no new placement
    /// law; the existing path already draws 3152 at (173,50) the same way.
    /// `None` (W52) = the current draw STAYS as the base (the record-fam/
    /// family path is already the census block there — only the piece is
    /// missing); the jjfood row keeps `Some` verbatim.
    pub base: Option<i16>,
    /// The eye overlay piece + its offset from the origin: 3365 at
    /// +(82,29) — the MEASURED lock (226,62) m24 1.000 pins it over the
    /// disagreeing anchor tables (inventory (82,29) vs raw RF (93,29),
    /// SPEC §7.1: "verify the drawn TL by NCC on the render"). The W52
    /// rows carry the piece's OWN RF anchor as the offset (the two tables
    /// agree there; see the PHILNED table's census math).
    pub eye: (i16, (i32, i32)),
    /// The park record (the walk target in stage coords): the stack arms
    /// at the walk-end restage whose actor position equals this.
    pub park: (i32, i32),
}

/// Per-play staged-stack law (the [`crate::talkcel::TalkCelProfile`]
/// shape). `None`-wired plays never arm a stack — the frozen path.
pub struct StagedStackProfile {
    pub stacks: &'static [StagedStack],
}

/// jjfood — the w47-tiffart census stack (body 3, the tail park).
pub static JJFOOD_PROFILE: StagedStackProfile = StagedStackProfile {
    stacks: &[StagedStack {
        body: 3,
        base: Some(3352),
        eye: (3365, (82, 29)),
        park: (85, 19),
    }],
};

/// philned — the W52 park-art stacks (target/w51-walk FINDINGS lever 2,
/// the §3 wrong-cel verdicts + this wave's
/// `target/w52-walk/park_tail_probe.json` tail probe). The parks whose
/// golden draw composites a pose/face PIECE over the standing base the
/// port already draws — the census ids are PIECES (1204: 118×92/5272 px
/// inside the 312×158 body; 4139: 42×72/1696 px head piece), so the
/// whole-art timeline carrier is refuted (the w52-walk first-post A/B:
/// whole-art rows erased the body, +0.24 play) and the stack composite
/// is the minimal carrier. `base: None` — the record-fam/family draw is
/// already the census block (1202/4402; the A/B golden-vs-pre box MAE
/// 10.9/17.4 = exactly the missing piece's pixels).
///
/// The offsets are the piece's OWN RF anchor — the census locks minus
/// the draw origin (record + ACTOR_K (59,14)) land on it EXACTLY for
/// every measured park (the verbatim-anchor law, the 3365 precedent
/// with both anchor tables agreeing):
///   * Ned (body 1), piece 1204, offset (96,8): the (18,52) park lock
///     (173,74) − origin (77,66) = (96,8); the (−17,74) park lock
///     (138,96) − origin (42,88) = (96,8) — the same offset, so the ONE
///     sticky stack arms at the 6165 restage and the piece follows the
///     actor to the second park (the golden holds 1204 to t6905 and
///     again t6980 through the static tail; the w51-lane ticketed
///     6920–6965 weak-lock transient is the named residual). The
///     census's 1237 arrival-stride flick (0.911/0.904, the [6455,6470)
///     frame) is NOT carried — the piece rides the walker through the
///     6440–6455 walk-in and the flick stays the ±1-frame residual.
///   * Phil (body 4), piece 4139, offset (55,34): the (241,81) park lock
///     (355,129) − origin (300,95) = (55,34) (the census locks
///     0.9469/0.959 at t6350/6365/6380). The golden's tail cycles the
///     fam face pieces {4135..4138} from t6395 (the probe: 4138@0.993 at
///     6395/6515/6590) — the static 4139 holds the censused park-in pose
///     and the cycle is the named residual (unpriced by the census).
pub static PHILNED_PROFILE: StagedStackProfile = StagedStackProfile {
    stacks: &[
        StagedStack { body: 1, base: None, eye: (1204, (96, 8)), park: (18, 52) },
        StagedStack { body: 4, base: None, eye: (4139, (55, 34)), park: (241, 81) },
    ],
};

impl StagedStackProfile {
    /// The stack for `body`, if this play carries one.
    pub fn stack(&self, body: u32) -> Option<&'static StagedStack> {
        self.stacks.iter().find(|s| s.body == body)
    }

    /// Arm at the walk-end restage (the park site): the covered body whose
    /// post-walk record position IS the census park. Sticky — the tail
    /// park holds through the capture end (golden: byte-exact from t4746,
    /// census §2; no later restage exists for the body).
    pub fn arm_at_restage(&self, a: &mut StageActor) {
        if let Some(st) = self.stack(a.body) {
            if (a.x, a.y) == st.park {
                a.staged_stack = true;
            }
        }
    }
}

/// Play-keyed profile selection (the mouth/talkcel filename convention).
/// `None` = the frozen family path, byte-exact for every non-census play
/// (the bioclass/demo/005 hard byte gates). jjfood: the w48 census stack
/// (body 3). philned (W52): the two park-art stacks (bodies 1/4).
pub fn profile_for(script: &std::path::Path) -> Option<&'static StagedStackProfile> {
    let name = script
        .file_name()
        .map(|n| n.to_string_lossy().to_lowercase())
        .unwrap_or_default();
    if name.contains("jjfood") {
        Some(&JJFOOD_PROFILE)
    } else if name.contains("philned") {
        Some(&PHILNED_PROFILE)
    } else {
        None
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::player::StageActor;

    fn actor(body: u32) -> StageActor {
        StageActor {
            char_id: 1,
            body,
            x: 0,
            y: 0,
            ring_seq: 0,
            visible: true,
            pose: 1,
            shot_pose: 1,
            mood: 0,
            speaking: false,
            has_spoken: false,
            first_para: false,
            talk_family: None,
            op_frame: None,
            facing: None,
            facing_at: 0,
            facing_applied: None,
            mirror_init: true,
            mouth: None,
            mouth_v20: 0,
            mouth_class: None,
            mouth_fam: None,
            facing_record: None,
            action: None,
            action_cel: None,
            pending_acts: Vec::new(),
            slot_pose: None,
            mouth_flip: false,
            pose_family: None,
            staged_stack: false,
        }
    }

    fn lib() -> &'static hwh_assets::ResourceLibrary {
        static LIB: std::sync::LazyLock<hwh_assets::ResourceLibrary> =
            std::sync::LazyLock::new(|| {
                hwh_assets::ResourceLibrary::load_dir(&std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../../iso_extract"))
                    .expect("load forks")
            });
        &LIB
    }

    /// The census table (SPEC §2/§5): base 3352 at TL (165,51) =
    /// (144,33)+(21,18) own-anchor; eye 3365 at (226,62) = origin+(82,29);
    /// park = the 4590 walk target (85,19). The ids must exist in the RF
    /// (the silent-skip law would hide a typo).
    #[test]
    fn jjfood_stack_table_matches_the_census() {
        let law = profile_for(std::path::Path::new("/x/jjfood.hhi")).expect("jjfood wired");
        let st = law.stack(3).expect("body 3 carried");
        assert_eq!(st.base, Some(3352), "block-3 mirrored idle, not the 3152 twin");
        assert_eq!(st.eye, (3365, (82, 29)), "the measured lock (226,62)");
        assert_eq!(st.park, (85, 19), "the 4590 move 3 85 19 target");
        for id in [st.base.unwrap(), st.eye.0] {
            assert!(
                lib().resource(b"Im08", id).is_some(),
                "Im08 {id} must exist in the fork"
            );
        }
    }

    /// The W52 philned park stacks (target/w51-walk FINDINGS lever 2):
    /// `base: None` (the record-fam/family draw stays) + the census
    /// pieces at their own-anchor offsets; the ids must exist in the RF.
    #[test]
    fn philned_park_stacks_match_the_census() {
        let law = profile_for(std::path::Path::new("/x/philned.hhi")).expect("philned wired");
        let ned = law.stack(1).expect("Ned carried");
        assert_eq!(ned.base, None, "the record draw stays as the base");
        assert_eq!(ned.eye, (1204, (96, 8)), "the piece's own anchor = both park locks");
        assert_eq!(ned.park, (18, 52), "the 6165 restage park");
        let phil = law.stack(4).expect("Phil carried");
        assert_eq!(phil.base, None);
        assert_eq!(phil.eye, (4139, (55, 34)), "the (355,129) lock − origin (300,95)");
        assert_eq!(phil.park, (241, 81), "the 6345 restage park");
        for id in [ned.eye.0, phil.eye.0] {
            assert!(
                lib().resource(b"Im08", id).is_some(),
                "Im08 {id} must exist in the fork"
            );
        }
        // The anchor law: the piece offset is park-invariant — the
        // second Ned park's lock lands on the same offset.
        let origin_b = (-17 + 59, 74 + 14);
        assert_eq!(
            (138 - origin_b.0, 96 - origin_b.1),
            (96, 8),
            "the (−17,74) park lock on the same offset"
        );
        assert!(law.stack(5).is_none(), "the fox carries no stack");
    }

    /// The arm is the park-site law: her 4677 restage (position == the
    /// park record) arms; her 3881 ported-spot restage ((339,29) — the
    /// census mid-play negative, golden draws NOTHING there) does not;
    /// another body at the same park does not.
    #[test]
    fn arm_fires_only_at_the_census_park_site() {
        let law = profile_for(std::path::Path::new("/x/jjfood.hhi")).expect("jjfood wired");
        let mut tiff = actor(3);
        tiff.x = 339;
        tiff.y = 29;
        law.arm_at_restage(&mut tiff);
        assert!(!tiff.staged_stack, "the 3881 ported-spot restage must not arm");
        tiff.x = 85;
        tiff.y = 19;
        law.arm_at_restage(&mut tiff);
        assert!(tiff.staged_stack, "the 4677 counter park arms");
        // Sticky: a later non-park restage cannot un-arm (the tail holds).
        tiff.x = 0;
        tiff.y = 0;
        law.arm_at_restage(&mut tiff);
        assert!(tiff.staged_stack, "the park is sticky through the capture end");
        let mut jj = actor(8);
        (jj.x, jj.y) = (85, 19);
        law.arm_at_restage(&mut jj);
        assert!(!jj.staged_stack, "per-body keying: only body 3 carries the stack");
    }

    /// Play keying (the byte gates): jjfood + philned wire the law.
    #[test]
    fn profile_keying_is_census_plays_only() {
        assert!(profile_for(std::path::Path::new("/x/jjfood.hhi")).is_some());
        assert!(profile_for(std::path::Path::new("/x/JJFOOD.HHI")).is_some());
        assert!(profile_for(std::path::Path::new("/x/philned.hhi")).is_some());
        for play in ["bioclass.hhi", "demo.hhi", "005.hhi"] {
            assert!(
                profile_for(std::path::Path::new(&format!("/x/{play}"))).is_none(),
                "{play} must stay on the frozen path"
            );
        }
    }
}
