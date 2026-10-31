//! Shared test helpers: repo-root resolution via HWH_ROOT
//! (default: the cargo manifest's grandparent — port/crates/hwh-logic/../../..).
//! The asset store and the resolver borrow it in the same test scope —
//! no leaks, no globals.

use std::path::PathBuf;

pub fn repo_root() -> PathBuf {
    std::env::var_os("HWH_ROOT")
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../.."))
}

// Parse a `<< op args >>` command literal for tests.
#[allow(dead_code)]
pub fn cmd(op: u8, args: &[i32]) -> hwh_hhi::Command {
    hwh_hhi::Command {
        op,
        args: args.iter().map(|v| v.to_string()).collect(),
        raw: format!(
            "<< {}{} >>",
            op,
            args.iter()
                .map(|v| format!(" {}", v))
                .collect::<String>()
        )
        .into_bytes(),
    }
}
