// law: ticket 005 acceptance gate 3 — for each named fixture, parse +
// re-serialize + byte-compare against the original file (the `cmp`
// equivalent: length + every byte), then report per-fixture stats and the
// corpus verdict. Fixtures are the two root sample plays plus the five
// `example hhi/` plays (ticket 005 corrects the count from 004's "three").

use std::path::PathBuf;

const FIXTURES: &[&str] = &[
    "demo.hhi",
    "bioclass.hhi",
    "example hhi/005.hhi",
    "example hhi/hippie.hhi",
    "example hhi/Brndead.hhi",
    "example hhi/philned.hhi",
    "example hhi/jjfood.hhi",
];

fn repo_root() -> PathBuf {
    std::env::var_os("HWH_ROOT")
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../.."))
}

fn main() -> std::process::ExitCode {
    let root = repo_root();
    let mut passed = 0usize;
    let mut failed = 0usize;
    for fixture in FIXTURES {
        let path = root.join(fixture);
        let original = match std::fs::read(&path) {
            Ok(b) => b,
            Err(e) => {
                eprintln!("{}: cannot read {}: {}", fixture, path.display(), e);
                failed += 1;
                continue;
            }
        };
        let play = match hwh_hhi::Play::parse(&original) {
            Ok(p) => p,
            Err(e) => {
                eprintln!("{}: parse FAILED: {}", fixture, e);
                failed += 1;
                continue;
            }
        };
        let serialized = play.serialize();
        if serialized != original {
            let first_diff = serialized
                .iter()
                .zip(original.iter())
                .position(|(a, b)| a != b)
                .unwrap_or(serialized.len().min(original.len()));
            eprintln!(
                "{}: round-trip MISMATCH at byte {} (serialized {} B, original {} B)",
                fixture,
                first_diff,
                serialized.len(),
                original.len()
            );
            failed += 1;
            continue;
        }
        println!(
            "{} OK ({} bytes, {} chars, {} commands, {} map slots)",
            fixture,
            original.len(),
            play.characters().count(),
            play.command_count(),
            play.map_slot_count()
        );
        passed += 1;
    }
    if failed == 0 && passed == FIXTURES.len() {
        println!("hhi round-trip {}/{}", passed, FIXTURES.len());
        std::process::ExitCode::SUCCESS
    } else {
        eprintln!("hhi round-trip {}/{} ({} failed)", passed, FIXTURES.len(), failed);
        std::process::ExitCode::FAILURE
    }
}
