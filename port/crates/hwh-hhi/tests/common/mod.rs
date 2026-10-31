//! Shared test helpers: repo-root resolution via HWH_ROOT
//! (default: the cargo manifest's grandparent — port/crates/hwh-hhi/../../..).

use std::path::PathBuf;

pub fn repo_root() -> PathBuf {
    std::env::var_os("HWH_ROOT")
        .map(PathBuf::from)
        .unwrap_or_else(|| {
            PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../..")
        })
}

/// The seven round-trip fixtures (HHI_FORMAT law corpus).
pub const FIXTURES: &[&str] = &[
    "demo.hhi",
    "bioclass.hhi",
    "example hhi/005.hhi",
    "example hhi/hippie.hhi",
    "example hhi/Brndead.hhi",
    "example hhi/philned.hhi",
    "example hhi/jjfood.hhi",
];

pub fn read_fixture(name: &str) -> Vec<u8> {
    let path = repo_root().join(name);
    std::fs::read(&path)
        .unwrap_or_else(|e| panic!("cannot read fixture {}: {}", path.display(), e))
}
