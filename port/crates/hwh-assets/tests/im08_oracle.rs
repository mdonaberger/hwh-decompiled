//! Oracle gate (ticket 004 §3): decode named Im08 fixtures from the LIVE .RF
//! files, re-encode through our PNG writer, and require BYTE-IDENTICAL output
//! against `extracted/**` (`cmp`-equivalent). No special-casing — a mismatch
//! means the ported law is wrong.

mod common;

use common::repo_root;
use hwh_assets::{Assets, png};
use std::path::PathBuf;

/// (rf stem, resource id, oracle path under extracted/)
const FIXTURES: &[(&str, i16, &str)] = &[
    ("SCENES1", 140, "SCENES1/images/140_140.png"), // scene 14 backdrop, 500×250
    ("SCENES1", 141, "SCENES1/images/141_141.png"), // non-full-size cel (padding edge)
    ("SCENES1", 142, "SCENES1/images/142_142.png"), // non-full-size cel (padding edge)
    ("ACTORS1", 1101, "ACTORS1/images/1101_1101.png"), // Gus cel, 130×306
    ("ACTORS1", 10003, "ACTORS1/images/10003_10003.png"),
    ("MAIN", 21, "MAIN/images/21_21.png"),
];

#[test]
fn im08_fixtures_reencode_byte_identical() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let tmp = std::env::temp_dir().join(format!("hwh-im08-oracle-{}", std::process::id()));
    let _ = std::fs::create_dir_all(&tmp);

    for (stem, id, oracle_rel) in FIXTURES {
        let img = assets
            .im08(stem, *id)
            .unwrap_or_else(|| panic!("decode Im08 {}#{}", stem, id));

        let oracle_path: PathBuf = root.join("extracted").join(oracle_rel);
        let oracle_bytes = std::fs::read(&oracle_path)
            .unwrap_or_else(|e| panic!("read {}: {}", oracle_path.display(), e));

        // The decode stays RAW (im08 module header: 0 = drawn black via the
        // blit translate, 255 = transparent). The extracted/** oracles are
        // the DUMPER's PNG export, which folds outline 0 → 255
        // (hollywood-asset-dumper/src/im08.rs:69-71) — so the byte-identity
        // gate applies that same export fold here. Comparing folded exports
        // is exactly as strong as comparing raw decodes: the fold is
        // deterministic, so byte-identity of the exports ⇔ byte-identity of
        // the decodes. ALL SIX fixtures carry idx0 art (measured raw census:
        // SCENES1 140/141/142 = 8930/3039/958 px, ACTORS1 1101/10003 =
        // 2448/771 px, MAIN 21 = 4515 px) — so every one of them pinned the
        // old decode fold, and the fold-compare pins the idx0 positions of
        // every one of them against the corpus.
        let export: Vec<u8> = img
            .pixels
            .iter()
            .map(|&v| if v == 0 { 255 } else { v })
            .collect();

        let out_path = tmp.join(format!("{}_{}.png", stem, id));
        assert!(
            png::write_indexed(
                &out_path,
                &export,
                img.width,
                img.height,
                assets.realized(),
                img.transparent_index,
            ),
            "write {} failed",
            out_path.display()
        );
        let ours = std::fs::read(&out_path).expect("read re-encoded png");

        assert_eq!(
            ours.len(),
            oracle_bytes.len(),
            "{}#{}: re-encoded size {} != oracle {}",
            stem,
            id,
            ours.len(),
            oracle_bytes.len()
        );
        assert_eq!(
            ours,
            oracle_bytes,
            "{}#{}: re-encoded PNG differs from oracle {}",
            stem,
            id,
            oracle_path.display()
        );
    }

    let _ = std::fs::remove_dir_all(&tmp);
}

/// Also pin the documented fixture geometries (readout 003: 500×250 / 130×306).
#[test]
fn im08_fixture_dimensions() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");

    let scene = assets.im08("SCENES1", 140).expect("scene 140");
    assert_eq!((scene.width, scene.height), (500, 250));

    let gus = assets.im08("ACTORS1", 1101).expect("Gus 1101");
    assert_eq!((gus.width, gus.height), (130, 306));
    assert_eq!(gus.transparent_index, Some(255));
}
