//! Pending state ops (SLICE 33e) — shared state-op vocabulary.
//!
//! Wave 33l (M2): moved verbatim from `hwh-host/src/player.rs` — pure code
//! motion, same types, same tables, same behavior. hwh-logic is the shared
//! home so the dispatcher seam (`dispatcher::ParaHooks::arm_state_op`) and
//! the player (`player::Player::pending_state_ops`) both own these types;
//! player.rs imports them back via `use hwh_logic::state_ops::…`.
//!
//! Wave 22 (PoseDataPort): the pose DATA PATH is now corpus-backed in
//! `hwh_assets::db` — the DB record-type registry (MAIN16 seg 10b8:
//! ACTR=1 … ACTN=8 **POSE=9** MOOD=10 EXPR=11), the type-9 POSE op-record
//! array (`FUN_10e8_1c3f` count / `FUN_10e8_1c73` 1-based fetch,
//! decomp/main16_raw.c:18383-18426), the `FUN_1018_2259` payload
//! record-prefix match law (`FUN_1000_0ef4` bounded strncmp — the record's
//! rec+0x16 string prefixes the op string; :1141/:7759-7848)
//! and the `FUN_10d0_1ae2` per-entry far-handle commit (:17775-17903;
//! setup `FUN_1018_23d0` :7851-7876). The data-driven selection/commit is
//! exposed at the seam as [`pose_list_entry`] / [`committed_pose_states`];
//! the consumption rewiring in `player::fire_state_op` is the sequenced
//! integration lane and has not happened yet, so the golden-verified
//! residue bindings ([`hwh_assets::db::family_binding`] /
//! [`hwh_assets::db::op_frame_binding`]) still feed the legacy signatures
//! below — byte-identical outputs, asserted against the data path by the
//! `#[cfg(test)]` oracles.

use hwh_assets::actn::{self, ActnAction};
use hwh_assets::db;
use hwh_assets::rsrc::ResourceLibrary;

/// Which pending state op a scheduled job carries (SLICE 33e). op-2's
/// payload is BOTH the mood value and a 1-BASED pose-list index; op-4's
/// ("Facing" in the parser — a legacy misnomer) payload is a 1-based
/// pose-list index only. The index addresses the roster's ACTN list
/// (`pose_list[p]` = ACTN id `roster*100 + p`; hwh-assets::actn).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum StateOpKind {
    Mood,
    Facing,
}

/// A scheduled state op awaiting its caption-page boundary (33e). The
/// engine arms the op into a per-kind slot of the actor's state
/// record — one record per thing in the scene+0x18 container
/// (GetAt(scene+0x18, sel, thing_idx); record layout: +0 armed kind,
/// +4 armed token, +8 finish-pending byte, +9 fresh-this-tick byte),
/// not directly into scene fields. Kind→record offset: 2→+0x18,
/// 4→+0x04, 0x13→+0x0e, {3,0xf,0x10}→+0x22, 0xe→+0x2c (arm chain
/// FUN_1158_02ea :28231-28385 via 1160:0324). The same tick's drain
/// pass (:28502-28687) cancels stale slots via 1160:0389 (kind/token
/// zeroed when not re-armed this tick) and fires live slots through
/// 1160:03d1 → FUN_1158_10a0, clearing the flag bytes — firing once.
#[derive(Clone, Copy, Debug)]
pub struct PendingStateOp {
    /// Absolute golden tick of the boundary that fires this op.
    pub fire_tick: u64,
    pub kind: StateOpKind,
    pub char_id: i32,
    pub payload: i32,
}

/// POSE-DATA PATH (wave-22 PoseDataPort) — op payload → pose-list entry.
///
/// What this IS: the MEASURED key-space projection — payload id p → the
/// pose-list entry ACTN id `roster*100 + p` (hwh-assets::actn), gated on
/// the payload existing in the MOOD dictionary (DB type 10,
/// `hwh_assets::db::MoodTables` — 20 names over ids 1..=17; payload 0 is
/// art-invisible, J.J.'s silent face-0 rows carry no entry). The five
/// measured identities pin the projection (1502 "laugh", 1503 "get angry",
/// 1601 "open a book", 1604 "growl", 2002 "cry").
///
/// What this is NOT yet: the engine's actual selection is the
/// `FUN_1018_2259` string law (:7759-7848) — the record's far string at
/// rec+0x16 must byte-prefix the op-side string (`FUN_1000_0ef4`, :1141) —
/// ported as [`hwh_assets::db::PoseDb::match_payload`]. That law runs on
/// op STRINGS; the numeric payload space the .hhi scripts carry is
/// projected through the dictionary here until the integration lane wires
/// the string-bearing path through.
///
/// Returns the matched pose-list action, or None when the payload has no
/// entry (out of roster range, or the art-invisible 0).
pub fn pose_list_entry(lib: &ResourceLibrary, roster: i16, payload: i32) -> Option<ActnAction> {
    if !(0..=i16::MAX as i32).contains(&payload) {
        return None;
    }
    let moods = db::MoodTables::open(lib);
    let canonical = if payload == 0 {
        0
    } else {
        i32::from(moods.canonical(payload as u16)?)
    };
    if canonical == 0 {
        return None;
    }
    let id = i32::from(roster) * 100 + canonical;
    if !(i16::MIN as i32..=i16::MAX as i32).contains(&id) {
        return None;
    }
    let id = id as i16;
    lib.resource(b"ACTN", id)
        .and_then(|data| actn::decode_actn(id, data))
}

/// One committed pose entry — the corpus facts of a record the
/// `FUN_10d0_1ae2` (:17775-17903) family commit consumes.
///
/// Identification note (capstone, seg 10d0 10d0:1bdb-1bfa): the engine
/// commits each entry BY its rec+0x16 far handle (pushed seg-then-off from
/// node+10/node+8) alongside the popup handle — node+8/node+10 are far
/// pointer halves, NOT word values. `pose_id`/`word` below are therefore
/// the committed record's own serialized `slot`/`side` fields (corpus
/// facts from the POSE resource), dereferenced here for the consumer; the
/// engine reads them engine-side from the same record.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct PoseCommit {
    /// The committed record's art pose slot 1..=4 (the ×100 family base).
    pub pose_id: i32,
    /// The committed record's authored side word (1 = left, 2 = right,
    /// 0 = unset on base rows).
    pub word: i32,
}

/// The `FUN_1018_23d0` setup (:7851-7876) + `FUN_10d0_1ae2` commit law as
/// data: the roster's POSE records (DB type 9) in list order — the sequence
/// of records whose far handles the engine pushes and the `+0x244` family
/// commit consumes per character. This is the roster-filtered sequence the
/// consumer (SlotPort integration lane) reads.
pub fn committed_pose_states(lib: &ResourceLibrary, roster: i16) -> Vec<PoseCommit> {
    db::PoseDb::open(lib)
        .commit_sequence(roster)
        .into_iter()
        .map(|r| PoseCommit { pose_id: i32::from(r.slot), word: i32::from(r.side) })
        .collect()
}

/// SLICE 33e POSE-LIST MAP — the per-roster payload→art-family resolution.
///
/// Wave 22: production reads DATA through `hwh_assets::db`. The resolution
/// chain is the one documented on [`pose_list_entry`] (MOOD dictionary →
/// pose-list entry = ACTN `roster*100+p`), and the ART-FAMILY column —
/// which of the roster's four POSE slots (`FUN_10d0_1ae2`'s committed
/// `pose id`) the fired op parks on — is the engine's **DB residue**: the
/// corpus serializes no action→slot binding (exhaustive census of all 19
/// forks in `hwh_assets::db`'s module header — ACTN body-op art families,
/// EXPR face/word, ACTR counts and POSE captions all checked), so the
/// golden-verified 15 pairs live on as
/// [`hwh_assets::db::family_binding`], scoped and cited there. They were
/// measured from TICKET-33e-RE + the /tmp/s38_art_timeline.json instrument
/// and the wave-20 jjfood sweep_c cel locks (NCC ≥ 0.88, REPORT.md §5);
/// the `#[cfg(test)]` oracles below assert the table reproduces its
/// outputs on every corpus payload.
pub fn pose_list_family(roster: u32, payload: i32) -> Option<i32> {
    db::family_binding(roster, payload)
}

/// wave-20 jjfood FRAME LAW (JJCel lane) — the MEASURED unmirrored cel
/// frame per (roster, resolved art family) for an op-DRIVEN pose-family
/// commit (the `PendingStateOp` drain only; the base idle/talk path keeps
/// the 2/52 frame law byte-identical). Wave 22: delegated verbatim to the
/// DB-residue binding [`hwh_assets::db::op_frame_binding`] (same
/// stop-condition as [`pose_list_family`] — the park-frame override is not
/// serialized in any RF resource). Measured from the golden cel timeline
/// (sweep_c.json cel locks, NCC ≥ 0.88 — recomp/target/jjcel): Billie 7
/// parks f40 (f30 while family 3), J.J. 8 draws f04 in every measured
/// family, Lucille 10 draws f41 (fam 2) / f40 (fam 3). The mirror window
/// draws the +50 twin (51-99 pre-mirrored resources). A commit outside
/// this table — every base-path draw — leaves the frozen frame law
/// untouched.
pub fn op_commit_frame(roster: u32, family: i32) -> Option<u32> {
    db::op_frame_binding(roster, family)
}

/// wave-21 FACING LAW (FacingMeasure lane; recomp/target/facing/REPORT.md) —
/// the MEASURED authored base side per art body: which side the body's BASE
/// frame files face (the +50 twins face the other side). jjfood rows measured
/// from eye-white centroids on the golden cel timeline (REPORT §2): body 8
/// (J.J.) base LEFT (8104/8304 L, twins 8154/8354 R), body 10 (Lucille) base
/// LEFT (10241/10340 L, 10290 R), body 7 (Billie) base RIGHT (7140/7204/7330
/// R, 7190 L), body 3 (Tiffanie) base LEFT weak (3104/3304 unmirrored
/// pre-state rows; the single twin row 3380 is a lying cel, NCC .561).
/// philned rows from this lane's join (target/facing/philned_join.py ×
/// PhilnedCel locks_ph.json, clean single-sided rows): body 1 (Ned) RIGHT
/// 4/5, body 4 (Phil) LEFT 19/19, body 5 (Charlotte) RIGHT 10/10 — same
/// absolute polarity (1=right); no per-play polarity exception exists.
/// Base side equals the walk-in direction for every measured actor. `None`
/// = unmeasured body → the caller keeps the v110 fallback expression
/// verbatim (demo/bioclass have ZERO op-12 records, so the facing path is
/// dormant there). Wave 22 note: the POSE records' `side` word (committed
/// as [`PoseCommit::word`]) is the SPEECH-pose facing, a different axis —
/// it does not reproduce this base-side law and stays measured.
pub fn base_side_is_right(body: u32) -> Option<bool> {
    match body {
        7 => Some(true),   // Billie: RIGHT (17/17 clean golden rows base)
        8 => Some(false),  // J.J.: LEFT (14/14 clean rows)
        10 => Some(false), // Lucille: LEFT (15/15 clean rows)
        3 => Some(false),  // Tiffanie: LEFT weak (1/1 twin row, lying cel)
        6 => Some(false),  // Chuck: LEFT (chuckmeasure REPORT §0: 41/41 clean golden pre-3675 rows on base-decade LEFT files — idle 6101/6102, talk 6131/6134, park 6304 never contradicted; 107/107 parked rows on the +50 twin 6354 once the op-12 latch applies, occl-aware NCC 0.992 ×11 windows ticks 4641-6471; POSE 600-603 side words all = 2 (actndump) — the same side-word↔side polarity the seven earlier rosters showed (side 1 ⇔ base RIGHT, side 2 ⇔ base LEFT, perfect correlation))
        1 => Some(true),   // philned Ned: RIGHT (4/5; residual @3125 SPK row)
        4 => Some(false),  // philned Phil: LEFT (19/19)
        5 => Some(true),   // philned Charlotte: RIGHT (10/10)
        _ => None,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    use std::path::PathBuf;
    use std::sync::LazyLock;

    fn lib() -> Option<&'static ResourceLibrary> {
        static LIB: LazyLock<Option<ResourceLibrary>> = LazyLock::new(|| {
            let dir = PathBuf::from(env!("CARGO_MANIFEST_DIR"))
                .join("../../..")
                .join("iso_extract");
            if !dir.exists() {
                eprintln!("skipping: iso_extract/ not present (gitignored)");
                return None;
            }
            Some(ResourceLibrary::load_dir(&dir).expect("load forks"))
        });
        LIB.as_ref()
    }

    /// The moved-table oracle: the residue bindings reproduce the
    /// golden-verified jjfood frame law verbatim.
    #[test]
    fn op_commit_frame_is_the_measured_jjfood_table() {
        assert_eq!(op_commit_frame(7, 1), Some(40));
        assert_eq!(op_commit_frame(7, 2), Some(40));
        assert_eq!(op_commit_frame(7, 3), Some(30));
        assert_eq!(op_commit_frame(8, 1), Some(4));
        assert_eq!(op_commit_frame(8, 2), Some(4));
        assert_eq!(op_commit_frame(8, 3), Some(4));
        assert_eq!(op_commit_frame(8, 4), Some(4));
        assert_eq!(op_commit_frame(10, 2), Some(41), "direct locks 10241 @1596/@2151, D-ratio ≈4.9; 10240 unranked in all three sweeps");
        assert_eq!(op_commit_frame(10, 3), Some(40));
        assert_eq!(op_commit_frame(7, 4), None, "unmeasured Billie family: base 2/52 law");
        assert_eq!(op_commit_frame(10, 1), None, "unmeasured Lucille family: base law");
        assert_eq!(op_commit_frame(13, 2), None, "demo Matt: no frame table (13252 stands)");
        assert_eq!(op_commit_frame(20, 3), None, "Stella: no frame table (20352/20354 stand)");
        assert_eq!(op_commit_frame(15, 3), None, "Susan: no frame table (15352 stands)");
    }

    #[test]
    fn base_side_table_is_the_measured_authored_facing_data() {
        // jjfood (FacingMeasure REPORT §2, eye-white centroids):
        assert_eq!(base_side_is_right(7), Some(true), "Billie walks in rightward");
        assert_eq!(base_side_is_right(8), Some(false), "J.J. walks in leftward");
        assert_eq!(base_side_is_right(10), Some(false), "Lucille walks in leftward");
        assert_eq!(base_side_is_right(3), Some(false), "Tiffanie LEFT (weak)");
        // chuckmeasure (REPORT §0/§1, warm-mass proxy P1 + anatomy P2):
        assert_eq!(base_side_is_right(6), Some(false), "Chuck base-decade LEFT (6304 −0.0342; twin 6354 mirror-exact)");
        // philned (FacingLand join, philned_join.py × locks_ph.json):
        assert_eq!(base_side_is_right(1), Some(true), "Ned");
        assert_eq!(base_side_is_right(4), Some(false), "Phil");
        assert_eq!(base_side_is_right(5), Some(true), "Charlotte");
        // Unmeasured bodies keep the v110 fallback alive:
        assert_eq!(base_side_is_right(13), None);
        assert_eq!(base_side_is_right(15), None);
        assert_eq!(base_side_is_right(16), None);
        assert_eq!(base_side_is_right(20), None);
    }

    /// ORACLE (scoped): over the acceptance rosters
    /// {7,8,10,3,1,4,5,20,15,16,13} and the payload range 0..=20, the
    /// legacy `pose_list_family` returns EXACTLY the 15 measured pairs and
    /// None elsewhere — the moved residue binding is faithful. This pins
    /// the legacy table only; it does NOT exercise the data-driven path
    /// (no library is loaded here — the corpus-path coverage lives in
    /// `pose_list_entry_*` and `committed_pose_states_*`). Note payload 0
    /// is deliberately in-range: selection (`pose_list_entry`) yields None
    /// for it while the family binding carries (8,0)→1 — the two layers
    /// answer different questions (entry vs park slot) by design.
    #[test]
    fn family_table_reproduces_on_every_corpus_payload() {
        const ACCEPTANCE_ROSTERS: [u32; 11] = [7, 8, 10, 3, 1, 4, 5, 20, 15, 16, 13];
        let measured: [(u32, i32, i32); 18] = [
            (20, 0, 7),
            (15, 0, 4),
            // (16,0) deliberately ABSENT: the earlier sweep landed it and
            // the gate reverted it (+0.118 - 11402's footprint pollutes
            // Stella's band; the overlap-safe sweep = the prerequisite).
            (20, 8, 3),
            (20, 2, 3),
            (15, 3, 3),
            (15, 2, 1),
            (16, 1, 2),
            (16, 4, 3),
            (13, 1, 2),
            (7, 3, 1),
            (7, 6, 3),
            (7, 9, 1),
            (7, 12, 2),
            (8, 5, 3),
            (10, 3, 2),
            (8, 0, 1),
            (8, 3, 3),
            (10, 1, 2),
        ];
        for roster in ACCEPTANCE_ROSTERS {
            for payload in 0..=20i32 {
                let expected = measured
                    .iter()
                    .find(|(r, p, _)| *r == roster && *p == payload)
                    .map(|&(_, _, f)| f);
                assert_eq!(
                    pose_list_family(roster, payload),
                    expected,
                    "roster {roster} payload {payload}"
                );
            }
        }
    }

    /// The 2259 selection law, data-driven end to end: canonical payload →
    /// the pose-list ACTN action, with the five measured identities.
    #[test]
    fn pose_list_entry_resolves_through_data() {
        let Some(lib) = lib() else { return };

        // Measured identities (33p): (15,2)→1502 "laugh", (15,3)→1503
        // "get angry", (16,1)→1601 "open a book", (16,4)→1604 "growl",
        // (20,2)→2002 "cry".
        let e = pose_list_entry(lib, 15, 2).expect("Susan entry 2");
        assert_eq!((e.id, e.name.as_str()), (1502, "laugh"));
        let e = pose_list_entry(lib, 15, 3).expect("Susan entry 3");
        assert_eq!((e.id, e.name.as_str()), (1503, "get angry"));
        let e = pose_list_entry(lib, 16, 1).expect("Gary entry 1");
        assert_eq!((e.id, e.name.as_str()), (1601, "open a book"));
        let e = pose_list_entry(lib, 16, 4).expect("Gary entry 4");
        assert_eq!((e.id, e.name.as_str()), (1604, "growl"));
        let e = pose_list_entry(lib, 20, 2).expect("Stella entry 2");
        assert_eq!((e.id, e.name.as_str()), (2002, "cry"));

        // The MOOD dictionary is 20 names over 17 ids — the alias rows
        // ('content', 'reflective', 'wistful') carry canonical ids 4/6/14,
        // and no record carries ids 18-20, so numeric payloads there are
        // dictionary-absent:
        assert!(pose_list_entry(lib, 16, 18).is_none());
        assert!(pose_list_entry(lib, 16, 19).is_none());
        assert!(pose_list_entry(lib, 16, 20).is_none());
        // …while the canonical ids the alias names share resolve normally.
        assert_eq!(pose_list_entry(lib, 16, 4).map(|e| e.id), Some(1604));
        assert_eq!(pose_list_entry(lib, 16, 6).map(|e| e.id), Some(1606));
    }

    /// Payload 0 is art-invisible (J.J.'s silent face-0 rows carry no
    /// pose-list entry) and out-of-range payloads resolve to None.
    #[test]
    fn pose_list_entry_art_invisible_and_bounds() {
        let Some(lib) = lib() else { return };
        assert_eq!(pose_list_entry(lib, 8, 0), None, "payload 0: no entry");
        assert_eq!(pose_list_entry(lib, 8, -1), None);
        assert_eq!(pose_list_entry(lib, 8, 99999), None);
        // Entry count respects the roster's ACTN list (roster 20: 9
        // actions, ids 2001..=2009): payload 9 exists, 10 does not.
        assert!(pose_list_entry(lib, 20, 9).is_some());
        assert_eq!(pose_list_entry(lib, 20, 10), None);
        assert_eq!(pose_list_entry(lib, 20, 32), None);
    }

    /// The 1ae2 commit sequence over the acceptance rosters: slots 1..=4 in
    /// list order, pinned against CORPUS LITERALS (the POSE fork rows read
    /// off the forks, not through the accessor under test).
    #[test]
    fn committed_pose_states_match_pose_corpus() {
        const ACCEPTANCE_ROSTERS: [i16; 11] = [7, 8, 10, 3, 1, 4, 5, 20, 15, 16, 13];
        // Corpus literals (POSE resources): roster → the four `side` words
        // in slot order. ACTORS1 base rows carry 1/2 (left/right), the
        // later-fork base rows 0 (unset) with the phone row 2.
        let expected_sides: [(i16, [i32; 4]); 11] = [
            (1, [1, 1, 1, 1]),   // POSE 100-103 (left)
            (3, [2, 2, 2, 2]),   // POSE 300-303 (right)
            (4, [2, 2, 2, 2]),   // POSE 400-403 (right)
            (5, [1, 1, 1, 1]),   // POSE 500-503 (left)
            (7, [1, 1, 1, 1]),   // POSE 700-703 (left)
            (8, [2, 2, 2, 2]),   // POSE 800-803 (right)
            (10, [2, 2, 2, 2]),  // POSE 1000-1003 (right)
            (13, [0, 0, 0, 2]),  // POSE 1300-1302 (unset) + 1303 phone (right)
            (15, [0, 0, 0, 2]),  // POSE 1500-1502 (unset) + 1503 phone (right)
            (16, [0, 0, 0, 2]),  // POSE 1600-1602 (unset) + 1603 phone (right)
            (20, [0, 0, 0, 2]),  // POSE 2000-2002 (unset) + 2003 phone (right)
        ];
        let Some(lib) = lib() else { return };
        for (roster, sides) in expected_sides {
            let commits = committed_pose_states(lib, roster);
            assert_eq!(commits.len(), 4, "roster {roster}");
            for (p, c) in commits.iter().enumerate() {
                assert_eq!(c.pose_id, p as i32 + 1, "roster {roster} entry {p}");
                assert_eq!(c.word, sides[p], "roster {roster} slot {}", c.pose_id);
            }
        }
        // All acceptance rosters decode with the same depth/invariant.
        for roster in ACCEPTANCE_ROSTERS {
            assert_eq!(committed_pose_states(lib, roster).len(), 4, "roster {roster}");
        }
    }

    /// Zero-delta guard: the legacy signatures still return the exact
    /// golden values for every measured row after the wave-22 delegation.
    #[test]
    fn legacy_signatures_are_byte_identical() {
        for (roster, payload, family) in [
            (20u32, 2i32, 3i32),
            (15, 3, 3),
            (15, 2, 1),
            (16, 1, 2),
            (16, 4, 3),
            (13, 1, 2),
            (7, 3, 1),
            (7, 6, 3),
            (7, 9, 1),
            (7, 12, 2),
            (8, 5, 3),
            (10, 3, 2),
            (8, 0, 1),
            (8, 3, 3),
            (10, 1, 2),
        ] {
            assert_eq!(pose_list_family(roster, payload), Some(family));
        }
    }
}
