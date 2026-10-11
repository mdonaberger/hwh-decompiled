//! Dev helper: dump the decoded pixels of Im08 1101 as a raw binary fixture
//! (used by tests/assets.rs as the byte-exact oracle).
//!
//! Usage: cargo run -p hwh-assets --example dump1101 -- <out.bin>

use std::path::Path;

fn main() {
    let out = std::env::args().nth(1).expect("usage: dump1101 <out.bin>");
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let lib = hwh_assets::ResourceLibrary::load_dir(&root.join("iso_extract"))
        .expect("load forks");
    let data = lib.resource(b"Im08", 1101).expect("Im08 1101");
    let img = hwh_assets::im08::decode(data).expect("decode");
    std::fs::write(&out, &img.pixels).expect("write fixture");
    eprintln!(
        "wrote {} bytes ({}x{}, anchor=({},{}), row_bytes={}, mask={})",
        img.pixels.len(),
        img.width,
        img.height,
        img.anchor_x,
        img.anchor_y,
        img.row_bytes,
        img.mask.as_ref().map(|m| m.spans.len()).unwrap_or(0)
    );
}
