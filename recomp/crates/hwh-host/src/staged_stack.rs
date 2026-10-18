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
//! jjfood (`profile_for`, the mouth/talkcel filename convention); the arm
//! fires only at the WALK-END RESTAGE whose record position equals the
//! census park record (85,19) — her earlier 3881 restage (the (339,29)
//! ported spot) does NOT arm, and every other play/body keeps the frozen
//! family path byte-for-byte.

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
    pub base: i16,
    /// The eye overlay piece + its offset from the origin: 3365 at
    /// +(82,29) — the MEASURED lock (226,62) m24 1.000 pins it over the
    /// disagreeing anchor tables (inventory (82,29) vs raw RF (93,29),
    /// SPEC §7.1: "verify the drawn TL by NCC on the render").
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
        base: 3352,
        eye: (3365, (82, 29)),
        park: (85, 19),
    }],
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
/// (the bioclass/demo/005 hard byte gates; philned carries no body 3).
pub fn profile_for(script: &std::path::Path) -> Option<&'static StagedStackProfile> {
    let name = script
        .file_name()
        .map(|n| n.to_string_lossy().to_lowercase())
        .unwrap_or_default();
    if name.contains("jjfood") {
        Some(&JJFOOD_PROFILE)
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
        assert_eq!(st.base, 3352, "block-3 mirrored idle, not the 3152 twin");
        assert_eq!(st.eye, (3365, (82, 29)), "the measured lock (226,62)");
        assert_eq!(st.park, (85, 19), "the 4590 move 3 85 19 target");
        for id in [st.base, st.eye.0] {
            assert!(
                lib().resource(b"Im08", id).is_some(),
                "Im08 {id} must exist in the fork"
            );
        }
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

    /// Play keying (the byte gates): only jjfood wires the law.
    #[test]
    fn profile_keying_is_jjfood_only() {
        assert!(profile_for(std::path::Path::new("/x/jjfood.hhi")).is_some());
        assert!(profile_for(std::path::Path::new("/x/JJFOOD.HHI")).is_some());
        for play in ["bioclass.hhi", "demo.hhi", "005.hhi", "philned.hhi"] {
            assert!(
                profile_for(std::path::Path::new(&format!("/x/{play}"))).is_none(),
                "{play} must stay on the frozen path"
            );
        }
    }
}
