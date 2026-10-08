//! render_scene — composite the recorded video scene (ticket 010/012 work
//! product + golden-source verification):
//!   bg Im08 350 (500x250) → actors 13102 + 11102 → fg Im08 351 at anchor.
//! Scene canvas: 500x250 (the stage scales it to 640x320 in-guest; we render
//! native and compare against the video at matched scale).
//!
//! Usage: cargo run -p hwh-host --bin render_scene -- <out.png>

use hwh_assets::{palette, pngenc, ResourceLibrary};
use hwh_host::Frame;
use std::path::Path;

fn main() {
    let out = std::env::args().nth(1).unwrap_or_else(|| "/tmp/scene.png".into());
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let lib = ResourceLibrary::load_dir(&root.join("iso_extract")).expect("load forks");
    let pal = palette::realize(&lib.clut999().expect("clut 999"));

    let bg = lib.im08(b"Im08", 350).expect("Im08 350");
    let fg = lib.im08(b"Im08", 351).expect("Im08 351");
    let a1 = lib.im08(b"Im08", 13102).expect("Im08 13103");
    let a2 = lib.im08(b"Im08", 11102).expect("Im08 11103");
    println!(
        "bg {}x{} anchor({},{}) | fg {}x{} anchor({},{}) | a1 {}x{} | a2 {}x{}",
        bg.width, bg.height, bg.anchor_x, bg.anchor_y,
        fg.width, fg.height, fg.anchor_x, fg.anchor_y,
        a1.width, a1.height, a2.width, a2.height
    );

    let mut frame = Frame::new(500, 250, 255);
    frame.blit(&bg, (0, 0), 500, 250);

    // Actor placement: match the video (green-jacket at ~x150, punk at ~x270,
    // feet near the counter top edge y≈150 in 500x250 scene coords; scaled
    // to ~190px tall to match the video's actor height ≈ 237 guest px at the
    // 640x320 stage scale → 237*250/320 ≈ 185 scene px).
    // Measured from the video (scene px): green-jacket (165,30) h185; punk (260,28) h185.
    let a1_h = 185u32;
    let a1_w = a1.width as u32 * a1_h / a1.height as u32;
    frame.blit(&a1, (165, 30), a1_w, a1_h);
    let a2_h = 185u32;
    let a2_w = a2.width as u32 * a2_h / a2.height as u32;
    frame.blit(&a2, (255, 28), a2_w, a2_h);

    // fg counter at anchor (bottom-anchored: 25 + 232 = 257 > 250 → try y=18)
    frame.blit(&fg, (fg.anchor_x as i32, 250 - 232), fg.width, fg.height);

    let rgb = frame.to_rgb(&pal);
    assert!(pngenc::write_rgb(Path::new(&out), &rgb, 500, 250));
    println!("wrote {}", out);
}
