//! The palette browser's corpus gates (round 227): every row and every
//! design the strips page through resolves REAL art — no blank wells in
//! the browsable universe.

mod common;

use common::repo_root;
use hwh_assets::Assets;
use hwh_logic::CelResolver;

/// THE SETTING PALETTE (round 227): rows 35..=66 (SCENES2 + SCENES3)
/// all resolve thumbs — the browser pages 35..66 and every well fills
/// (the tail page's blanks are the palette END, not missing art).
#[test]
fn every_setting_palette_row_resolves_a_thumb() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let mut resolver = CelResolver::new(&assets);
    for row in 35..=66i16 {
        let thumb = resolver
            .scene_thumb(row)
            .unwrap_or_else(|| panic!("scene_thumb({row}) missing — the palette would show a blank well"));
        assert!(thumb.width > 0 && thumb.height > 0, "scene_thumb({row}) degenerate");
    }
}

/// THE CHARACTER PALETTE (round 227): all 22 designs resolve their
/// portrait cels (the strip's page law: 11..22 then 1..10).
#[test]
fn every_character_palette_design_resolves_a_portrait() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let mut resolver = CelResolver::new(&assets);
    for design in 1..=22u32 {
        let cel = resolver
            .portrait_cel(design)
            .unwrap_or_else(|| panic!("portrait_cel({design}) missing — the palette would show a blank well"));
        assert!(cel.width > 0 && cel.height > 0, "portrait_cel({design}) degenerate");
    }
}
