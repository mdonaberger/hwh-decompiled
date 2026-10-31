//! Oracle gate (ticket 004 §3): the realized palette from `iso_extract/MAIN.RF`
//! clut 999 must equal, byte-for-byte, the 768-B PLTE chunk of
//! `extracted/MAIN/images/21_21.png` (read through our strict dialect decoder).

mod common;

use common::repo_root;
use hwh_assets::{Assets, png};

#[test]
fn realized_palette_matches_oracle_plte() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let realized = assets.realized();

    let oracle_path = root
        .join("extracted")
        .join("MAIN")
        .join("images")
        .join("21_21.png");
    let oracle = png::read_indexed(&std::fs::read(&oracle_path).expect("read oracle png"))
        .expect("decode oracle png");

    for i in 0..256 {
        assert_eq!(
            (realized[i].r, realized[i].g, realized[i].b),
            (
                oracle.palette[i].r,
                oracle.palette[i].g,
                oracle.palette[i].b
            ),
            "realized palette diverges from oracle PLTE at entry {}",
            i
        );
    }
}
