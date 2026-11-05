//! Cast-database loader gates (scout-cast §1/§2, 2026-11-05): the ACTR
//! table decodes all 22 designs (id = design, contiguous cross-stem), POSE
//! all 88 (design, pose 0..3) rows with X = pose + 1 on every row, EXPR
//! all 440 six-byte rows (22 designs × 20 moods + the ACTORS1 design-0
//! id-1..20 default run), zero decode misses, exact consumption. Spot rows
//! pin the wire against the port's measured tables (readout 002 §2 /
//! readout-1653/000 §4 — byte-identical, the demo zero-delta gate).

mod common;

use common::repo_root;
use hwh_assets::{cast, Assets};

/// The ACTR kid names by design (scout-cast §1 table, RF-verified).
const ACTR_NAMES: &[(u32, &str)] = &[
    (1, "Larry"),
    (2, "Sid"),
    (3, "Tiffanie"),
    (4, "Artie"),
    (5, "Charlotte"),
    (6, "Chuck"),
    (7, "Billie"),
    (8, "JJ"),
    (9, "Bev"),
    (10, "Lucille"),
    (11, "Gus"),
    (12, "Lilly"),
    (13, "Matt"),
    (14, "Jenny"),
    (15, "Susan"),
    (16, "Gary"),
    (17, "Ruth"),
    (18, "Glenn"),
    (19, "Baby"),
    (20, "Stella"),
    (21, "Anna"),
    (22, "Ed"),
];

#[test]
fn the_cast_database_loads_the_full_corpus_census() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let db = cast::load(&assets);
    assert!(
        db.misses.is_empty(),
        "zero decode/duplicate failures: {:?}",
        db.misses
    );
    // ACTR: ids 1..22, one row per design.
    assert_eq!(db.actrs.len(), 22, "22 ACTR designs");
    assert_eq!(db.actrs.keys().copied().min(), Some(1));
    assert_eq!(db.actrs.keys().copied().max(), Some(22));
    for (design, name) in ACTR_NAMES {
        assert_eq!(
            db.actrs.get(design).map(|a| a.name.as_str()),
            Some(*name),
            "ACTR {} names {}",
            design,
            name
        );
    }
    // POSE: 4 rows per design, 22 designs = 88 (the design-0 id band has
    // no POSE rows — ACTORS1 carries exactly 40 = 10 designs × 4).
    assert_eq!(db.poses.len(), 88, "88 POSE rows");
    for design in 1..=22u32 {
        for pose in 0..4u16 {
            let row = db
                .poses
                .get(&(design, pose))
                .unwrap_or_else(|| panic!("POSE ({}, {}) missing", design, pose));
            assert_eq!(
                row.x as u32,
                pose as u32 + 1,
                "POSE ({}, {}): X = pose + 1 (the universal corpus law, 88/88)",
                design,
                pose
            );
        }
    }
    // EXPR: 22 × 20 rows under designs 1..22 + the 20-row design-0 run.
    assert_eq!(db.exprs.len(), 460, "440 design rows + the 20 design-0 rows");
    for design in 1..=22u32 {
        for mood in 1..=20u16 {
            assert!(
                db.exprs.contains_key(&(design, mood)),
                "EXPR ({}, {}) missing",
                design,
                mood
            );
        }
    }
    assert!(db.exprs.contains_key(&(0, 1)), "the ACTORS1 id-1..20 default run loads under design 0");
    assert!(!db.exprs.contains_key(&(0, 21)), "the default run is exactly 20 rows");
}

#[test]
fn the_actr_identity_tuple_pins_the_demo_and_bioclass_kids() {
    // The staged kids' identity words (scout-cast §1/§5 — the design law):
    // Gus (11, 8, 7, 9) → 11; Susan (6, 19, 3, 8) → 15; Gary (8, 7, 4, 7)
    // → 16; Stella (3, 15, 1, 0) → 20. The demo's Char rows 1..12 are
    // these rows VERBATIM (all four fields).
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let db = cast::load(&assets);
    let tuple = |d: u32| {
        let a = db.actrs.get(&d).expect("design row");
        (a.body(), a.voice(), a.pose_group(), a.costume())
    };
    assert_eq!(tuple(11), (11, 8, 7, 9), "Gus");
    assert_eq!(tuple(15), (6, 19, 3, 8), "Susan");
    assert_eq!(tuple(16), (8, 7, 4, 7), "Gary");
    assert_eq!(tuple(20), (3, 15, 1, 0), "Stella");
    assert_eq!(tuple(12), (23, 11, 12, 0), "Lilly — her demo art is design 12");
    assert_eq!(tuple(13), (20, 5, 8, 5), "Matt");
}

#[test]
fn the_pose_and_expr_rows_match_the_measured_demo_tables() {
    // The port's former hard-coded POSE_VARIANTS rows (designs 12/13/16,
    // readout law 4) are byte-identical to the RF rows.
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let db = cast::load(&assets);
    for design in [12u32, 13, 16] {
        for pose in 0..4u16 {
            assert_eq!(
                db.poses.get(&(design, pose)).map(|r| r.x),
                Some(pose + 1),
                "POSE ({}, {}) matches the measured X = pose + 1 row",
                design,
                pose
            );
        }
    }
    // The port's former EXPR_OVERLAYS rows (law 9) are byte-identical:
    // design 12 moods 1/4/14 → (0,1)/(7,0)/(7,2); design 13 moods
    // 1/3/4/11/16/18; design 16 moods 2/3/6/7/11 (mood 7 is the
    // independent golden cross-validation, eye 16419).
    let expr = |d: u32, m: u16| db.exprs.get(&(d, m)).map(|r| (r.w1, r.w2));
    assert_eq!(expr(12, 1), Some((0, 1)));
    assert_eq!(expr(12, 4), Some((7, 0)));
    assert_eq!(expr(12, 14), Some((7, 2)));
    assert_eq!(expr(13, 1), Some((0, 1)));
    assert_eq!(expr(13, 3), Some((5, 2)));
    assert_eq!(expr(13, 4), Some((7, 0)));
    assert_eq!(expr(13, 11), Some((3, 0)));
    assert_eq!(expr(13, 16), Some((4, 2)));
    assert_eq!(expr(13, 18), Some((10, 1)));
    assert_eq!(expr(16, 2), Some((3, 2)));
    assert_eq!(expr(16, 3), Some((5, 2)));
    assert_eq!(expr(16, 6), Some((9, 0)));
    assert_eq!(expr(16, 7), Some((9, 2)));
    assert_eq!(expr(16, 11), Some((3, 0)));
    // Per-design deviation pins (scout-cast §2): rows must be loaded per
    // design, not unified.
    assert_ne!(expr(11, 10), expr(15, 10), "mood 10 deviates per design");
    assert_ne!(expr(16, 12), expr(11, 12), "mood 12 deviates per design");
    // POSE prose names (evidence): design 16's four rows.
    assert_eq!(db.poses.get(&(16, 0)).map(|r| r.name.as_str()), Some("with his hands in his pockets"));
    assert_eq!(db.poses.get(&(16, 3)).map(|r| r.name.as_str()), Some("on the phone"));
}
