//! Shared test helpers: the repo-root resolution (HWH_ROOT, the
//! hwh-logic/hwh-host convention) and the shipped-play paths.

use std::path::PathBuf;

#[allow(dead_code)]
pub fn repo_root() -> PathBuf {
    std::env::var_os("HWH_ROOT")
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../.."))
}

/// The 5 shipped round-trip plays (ticket item 5): demo.hhi + bioclass.hhi
/// at the repo root, the three user-band plays under `example hhi/`.
#[allow(dead_code)]
pub fn shipped_plays() -> Vec<(&'static str, PathBuf)> {
    let root = repo_root();
    vec![
        ("demo", root.join("demo.hhi")),
        ("bioclass", root.join("bioclass.hhi")),
        ("005", root.join("example hhi/005.hhi")),
        ("jjfood", root.join("example hhi/jjfood.hhi")),
        ("philned", root.join("example hhi/philned.hhi")),
    ]
}
