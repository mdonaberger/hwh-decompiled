//! Shared test helpers: repo-root resolution via HWH_ROOT
//! (default: the cargo manifest's grandparent — port/crates/hwh-assets/../../..).

use std::path::PathBuf;

pub fn repo_root() -> PathBuf {
    std::env::var_os("HWH_ROOT")
        .map(PathBuf::from)
        .unwrap_or_else(|| {
            PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../..")
        })
}
