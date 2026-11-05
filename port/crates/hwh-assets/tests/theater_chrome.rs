//! The theater-chrome census gates (scout-mouth-chrome §B, wave 4): MAIN.RF
//! Im08 931 (PLAY) / 932 (PAUSE) — the seg-13 play/pause control object's
//! art, 30×33 gold angled ovals at anchor (0,0), 990/990 px opaque (the
//! cel carries the projector body's dark pixels) — plus the 22×25 small
//! variants 933/934 the ctor hands the same control. The realized-RGB
//! class pins (gold oval, green triangle, red bars) come from the probe
//! census: 931/933 red 0 / green 118 / gold 64; 932/934 red 7 / green 103
//! / gold 67. Pins the assets against corpus drift.

mod common;

use common::repo_root;
use hwh_assets::{im08, Assets, RfFile, Rgb};

/// The realized-RGB pixel-class census the scout's probe used: red bars
/// (r>200, g<110, b<110), the green triangle (g>200, r>190, b<160), the
/// gold oval (r>240, g>180, b<210) — transparent 255 skipped.
fn class_census(img: &hwh_assets::Im08Image, realized: &[Rgb; 256]) -> (usize, usize, usize) {
    let mut red = 0usize;
    let mut green = 0usize;
    let mut gold = 0usize;
    for &p in &img.pixels {
        if p == 255 {
            continue;
        }
        let c = realized[p as usize];
        if c.r > 200 && c.g < 110 && c.b < 110 {
            red += 1;
        }
        if c.g > 200 && c.r > 190 && c.b < 160 {
            green += 1;
        }
        if c.r > 240 && c.g > 180 && c.b < 210 {
            gold += 1;
        }
    }
    (red, green, gold)
}

#[test]
fn the_projector_button_assets_carry_the_control_object_art() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let realized = assets.realized();
    let rf = RfFile::open(&root.join("iso_extract/MAIN.RF")).expect("MAIN.RF open");

    for (id, w, h, opaque, classes) in [
        (931i16, 30u32, 33u32, 990usize, (0, 118, 64)), // PLAY: gold oval + green triangle
        (932, 30, 33, 990, (7, 103, 67)),               // PAUSE: gold oval + red bars
        (933, 22, 25, 434, (0, 118, 64)),               // small triangle
        (934, 22, 25, 434, (7, 103, 67)),               // small red bars (spare)
    ] {
        let res = rf
            .find("Im08", id)
            .unwrap_or_else(|| panic!("MAIN.RF Im08 {id} missing (scout-mouth-chrome §B.1)"));
        let data = rf.data_of(res).expect("resource data");
        let img = im08::decode(&data).expect("decode");
        assert_eq!((img.width, img.height), (w, h), "Im08 {id} dims");
        assert_eq!((img.anchor_x, img.anchor_y), (0, 0), "Im08 {id} anchor");
        let n_opaque = img.pixels.iter().filter(|&&p| p != 255).count();
        assert_eq!(n_opaque, opaque, "Im08 {id} opaque px (990 = fully opaque)");
        assert_eq!(
            class_census(&img, realized),
            classes,
            "Im08 {id} realized-RGB class census (gold/red/green)"
        );
    }
    // The drawn state is the PAUSE oval — TheaterChrome::load resolves it
    // through the same (stem, id) lookup (hwh-host compositor law; the
    // PLAY state is [VERIFY] — no port pause UI).
    let pause = assets.im08("MAIN", 932).expect("MAIN Im08 932 decodes");
    assert_eq!((pause.width, pause.height), (30, 33));
}
