//! font_debug — renders a sentence through FontAtlas and dumps per-glyph
//! stats, to compare 1:1 against the python reference render.

use hwh_host::text::FontAtlas;
use hwh_host::framebuf::Frame;
use std::path::Path;

fn main() {
    let sentence = "Today was the day that Susan had been dreading all year.";
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let font_path = root.join("golden/macos9/sessions/original-bioclass/font/font.bin");
    let atlas = FontAtlas::load(&font_path).expect("load font.bin");
    println!("glyphs: {}", atlas.len());

    let mut total_lit = 0usize;
    for ch in sentence.chars() {
        match atlas.glyph(ch) {
            Some(g) => {
                let lit = g.data.iter().filter(|&&b| b > 128).count();
                print!("{ch}: {}x{} lit={} | ", g.w, g.h, lit);
                total_lit += lit;
            }
            None => print!("{ch}: MISSING | "),
        }
    }
    println!("\ntotal lit: {total_lit}");

    // render to PNG
    let mut frame = Frame::new(500, 40, 0);
    let w = atlas.text_width(sentence);
    atlas.draw_text(&mut frame, (500 - w) / 2, 10, sentence, 255, 128);
    let rgb = frame.to_rgb(&hwh_assets::palette::grayscale_fallback());
    assert!(hwh_assets::pngenc::write_rgb(
        &root.join("recomp/target/font_debug.png").as_path().with_file_name("font_debug.png"),
        &rgb, 500, 40
    ));
    println!("wrote font_debug.png");
}
