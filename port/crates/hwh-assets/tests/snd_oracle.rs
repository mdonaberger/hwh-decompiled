//! Oracle gate (ticket 004 §3): decode named `snd ` resources from
//! `iso_extract/SOUND1.RF`, write WAVs, and require byte-identity against
//! `extracted/SOUND1/sounds/` (note: names contain spaces — handled in code).

mod common;

use common::repo_root;
use hwh_assets::{Assets, wav};
use std::path::PathBuf;

/// (rf stem, resource id, oracle path under extracted/)
const FIXTURES: &[(&str, i16, &str)] = &[
    ("SOUND1", 201, "SOUND1/sounds/Alarm_ burglar_fire_201.wav"),
    ("SOUND1", 202, "SOUND1/sounds/Alarm_ car_202.wav"),
    ("SOUND1", 213, "SOUND1/sounds/Bell_ cash register_213.wav"),
];

#[test]
fn snd_fixtures_wav_byte_identical() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let tmp = std::env::temp_dir().join(format!("hwh-snd-oracle-{}", std::process::id()));
    let _ = std::fs::create_dir_all(&tmp);

    for (stem, id, oracle_rel) in FIXTURES {
        let wav_data = assets
            .snd(stem, *id)
            .unwrap_or_else(|| panic!("decode snd {}#{}", stem, id));

        let oracle_path: PathBuf = root.join("extracted").join(oracle_rel);
        let oracle_bytes = std::fs::read(&oracle_path)
            .unwrap_or_else(|e| panic!("read {}: {}", oracle_path.display(), e));

        let out_path = tmp.join(format!("{}_{}.wav", stem, id));
        assert!(
            wav::write(&out_path, &wav_data),
            "write {} failed",
            out_path.display()
        );
        let ours = std::fs::read(&out_path).expect("read written wav");

        assert_eq!(
            ours.len(),
            oracle_bytes.len(),
            "{}#{}: wav size {} != oracle {}",
            stem,
            id,
            ours.len(),
            oracle_bytes.len()
        );
        assert_eq!(
            ours,
            oracle_bytes,
            "{}#{}: WAV differs from oracle {}",
            stem,
            id,
            oracle_path.display()
        );
    }

    let _ = std::fs::remove_dir_all(&tmp);
}
