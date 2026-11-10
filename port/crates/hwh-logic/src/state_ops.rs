//! The recomp's VM-verified state-op staging tables (PARITY-7 migration,
//! `git show 3d326120` — the pin engine's waves 20-27 laws), ported
//! law-for-law from:
//! - `recomp/crates/hwh-assets/src/db.rs::family_binding` / `::op_frame_binding`
//!   (the SLICE 33e DB-residue pose-family + frame bindings),
//! - `recomp/crates/hwh-logic/src/state_ops.rs::base_side_is_right`
//!   (the wave-21 facing law's authored base-side table).
//!
//! These are STOP-CONDITION tables: the corpus serializes no binding for
//! them (the recomp's exhaustive census — ACTN body-op art families, EXPR
//! face/word, ACTR counts, POSE captions — found none), so the
//! golden-verified pairs live here verbatim, scoped and cited. Unobserved
//! pairs return `None` and every caller keeps its landed law byte-exact.

/// The DB-residue family binding: (roster, canonical payload) → the art
/// pose slot the engine commits for a fired op (the ×100 family base).
///
/// Recomp `hwh-assets/src/db.rs:491-556` verbatim. Measured from the
/// golden cel timelines (JJCelId sweep_c cel locks NCC ≥ 0.88 + the 33e
/// art-timeline instrument + chuckmeasure REPORT §0/§4).
#[must_use]
pub fn family_binding(roster: u32, payload: i32) -> Option<i32> {
    match (roster, payload) {
        // bioclass surprised beat (face-asm/FINDINGS.md, 2026-10-15):
        // the mood-8 op @3150 → cel 20302 held to the capture end.
        (20, 8) => Some(3),
        (15, -1) => Some(4), // bioclass: the cap kid's TALK = the same 15452
        (16, -1) => Some(6), // bioclass: the farleft's TALK = the same 16502
        (20, 0) => Some(7),  // bioclass: the listening idle = family 7 (20702)
        (15, 0) => Some(4),  // bioclass: the cap kid listening = 15452
        (20, 2) => Some(3),  // Stella `<< 4 10 2 >>` @1637 → 20352+20354 @~1671
        (15, 3) => Some(3),  // Susan `<< 2 5 3 >>` @1143 → 15352 @~1176
        (15, 2) => Some(1),  // Susan `<< 4 5 2 >>` @1206 → revert 15152 @~1376
        (16, 1) => Some(2),  // Gary  `<< 4 6 1 >>` @988  → 16252 @~1000
        (16, 4) => Some(3),  // Gary  `<< 2 6 4 >>` @1049 → pointing 16352 @~1072
        (13, 1) => Some(2),  // Matt  `<< 4 3 1 >>` → 13252 turn-away
        // wave-20 jjfood roster (JJCelId sweep_c cel locks — REPORT.md §5).
        (7, 3) => Some(1),   // Billie mood 3 @2151,2691 → 7140 (.994)
        (7, 6) => Some(3),   // Billie mood 6 @1476.. → 7330 (.994)
        (7, 9) => Some(1),   // Billie mood 9 @3126,3621,3831 → 7140 (.994)
        (7, 12) => Some(2),  // Billie mood 12 @3981,4341,5166 → 7240 (.993)
        (8, 5) => Some(3),   // J.J. mood 5 @1821,2511,3981 → 8354(M)/8304
        (10, 3) => Some(2),  // Lucille mood 3 @2151 → 10241 (.993)
        (8, 0) => Some(1),   // J.J. face 0 @2691,3126,4341 → 8104/8154(M)
        (8, 3) => Some(3),   // J.J. face 3 @1551,1596,2151,3831 → 8354(M)
        (10, 1) => Some(2),  // Lucille face 1 @2511..6066 ×10 → 10290(M)
        // wave-26 jjfood Chuck park (chuckmeasure REPORT §0/§4): the raw
        // block `<<4 6 2>><<3 6 25 13>><<12 6 1>>` — the op-4 payload 2
        // commits family 3; the golden parked cel 6354 is its mirrored
        // member (6304↔6354 mirror-exact).
        (6, 2) => Some(3),
        _ => None, // unobserved (e.g. Susan `<< 4 5 0 >>` art-invisible)
    }
}

/// The DB-residue frame binding: (roster, family) → the unmirrored park
/// frame for an op-driven pose-family commit.
///
/// Recomp `hwh-assets/src/db.rs:606-620` verbatim (JJCel lane,
/// recomp/target/jjcel). The mirror window draws the +50 twin (frames
/// 51-99 are the pre-mirrored resources). `None` = unmeasured pair: the
/// base frame law (frame 2/52) stands byte-identically.
#[must_use]
pub fn op_commit_frame(roster: u32, family: i32, tick: u16) -> Option<u32> {
    // The census-pinned frames are SPAN art (golden 2fps rows): 7140/7330
    // are the interrogation-portrait frames of Billie (zoom 1476–1830 =
    // golden f00098–f00122); outside the span the same fam rides the
    // full-figure frame 1 (7101, golden title f00020). Lucille's 41/40
    // census rows (@1596/@2151, @1821) key their measured zoom windows.
    let in_zoom = (1476..=1830).contains(&tick);
    let lucille_2 = (1596..=1660).contains(&tick) || (2151..=2215).contains(&tick);
    match (roster, family) {
        (7, 1) | (7, 2) => Some(if in_zoom { 40 } else { 1 }), // 7140 zoom / 7101 full
        (7, 3) => Some(if in_zoom { 30 } else { 1 }),           // 7330 zoom / 7310 full
        (8, 1) | (8, 2) | (8, 3) | (8, 4) => Some(4), // every measured J.J. cel is f04
        (6, 3) => Some(4),           // golden parked 6354 = family 3 f54 twin
        (10, 2) => Some(if lucille_2 { 41 } else { 1 }),
        (10, 3) => Some(if (1821..=1881).contains(&tick) { 40 } else { 1 }),
        _ => None, // unmeasured (e.g. Lucille family 1)
    }
}

/// The wave-21 FACING LAW's authored base side per art body: which side
/// the body's BASE frame files face (the +50 twins face the other side).
///
/// Recomp `hwh-logic/src/state_ops.rs::base_side_is_right` verbatim —
/// measured from the golden cel timelines (FacingMeasure REPORT §2
/// eye-white centroids; chuckmeasure REPORT §0; FacingLand join).
/// `None` = unmeasured body → the caller keeps the v110 fallback
/// expression verbatim (demo/bioclass carry ZERO op-12 records, so the
/// facing path is dormant there).
#[must_use]
pub fn base_side_is_right(body: u32) -> Option<bool> {
    match body {
        7 => Some(true),   // Billie: RIGHT (17/17 clean golden rows base)
        8 => Some(false),  // J.J.: LEFT (14/14 clean rows)
        10 => Some(false), // Lucille: LEFT (15/15 clean rows)
        3 => Some(false),  // Tiffanie: LEFT weak (1/1 twin row, lying cel)
        6 => Some(false),  // Chuck: LEFT (41/41 clean golden rows)
        1 => Some(true),   // philned Ned: RIGHT (4/5)
        4 => Some(false),  // philned Phil: LEFT (19/19)
        5 => Some(true),   // philned Charlotte: RIGHT (10/10)
        _ => None,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The recomp's own table oracles (state_ops.rs tests / db.rs tests).
    #[test]
    fn op_commit_frame_is_the_measured_jjfood_table() {
        // Census ticks (golden 2fps rows): portrait-span frames.
        assert_eq!(op_commit_frame(7, 1, 1476), Some(40));
        assert_eq!(op_commit_frame(7, 2, 1596), Some(40));
        assert_eq!(op_commit_frame(7, 3, 1821), Some(30));
        assert_eq!(op_commit_frame(8, 1, 40), Some(4));
        assert_eq!(op_commit_frame(8, 4, 1596), Some(4));
        assert_eq!(op_commit_frame(10, 2, 2151), Some(41));
        assert_eq!(op_commit_frame(10, 3, 1821), Some(40));
        assert_eq!(op_commit_frame(6, 3, 2685), Some(4));
        // Outside the measured zoom spans the fam rides the full-figure
        // frame 1 (7101 — golden title f00020).
        assert_eq!(op_commit_frame(7, 1, 40), Some(1));
        assert_eq!(op_commit_frame(7, 1, 1831), Some(1));
        assert_eq!(op_commit_frame(10, 2, 100), Some(1));
        assert_eq!(op_commit_frame(7, 4, 1476), None, "unmeasured: base 2/52 law");
        assert_eq!(op_commit_frame(13, 2, 100), None, "demo Matt: no frame table");
    }

    #[test]
    fn family_binding_is_the_measured_table() {
        assert_eq!(family_binding(20, 8), Some(3));
        assert_eq!(family_binding(15, -1), Some(4));
        assert_eq!(family_binding(16, -1), Some(6));
        assert_eq!(family_binding(20, 0), Some(7));
        assert_eq!(family_binding(15, 3), Some(3));
        assert_eq!(family_binding(16, 1), Some(2));
        assert_eq!(family_binding(16, 4), Some(3));
        assert_eq!(family_binding(13, 1), Some(2));
        assert_eq!(family_binding(7, 12), Some(2));
        assert_eq!(family_binding(8, 5), Some(3));
        assert_eq!(family_binding(10, 1), Some(2));
        assert_eq!(family_binding(6, 2), Some(3));
        assert_eq!(family_binding(8, 2), None, "unobserved JJ payload 2");
    }

    #[test]
    fn base_side_table_is_the_measured_authored_facing_data() {
        assert_eq!(base_side_is_right(7), Some(true));
        assert_eq!(base_side_is_right(8), Some(false));
        assert_eq!(base_side_is_right(10), Some(false));
        assert_eq!(base_side_is_right(3), Some(false));
        assert_eq!(base_side_is_right(6), Some(false));
        assert_eq!(base_side_is_right(1), Some(true));
        assert_eq!(base_side_is_right(4), Some(false));
        assert_eq!(base_side_is_right(5), Some(true));
        assert_eq!(base_side_is_right(13), None, "v110 fallback stays alive");
        assert_eq!(base_side_is_right(15), None);
        assert_eq!(base_side_is_right(16), None);
        assert_eq!(base_side_is_right(20), None);
    }
}
