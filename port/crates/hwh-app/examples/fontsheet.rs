// The font-bin census: decode every session atlas bin, report coverage
// over ASCII 32..126, and render one sheet: a row per bin with its own
// glyphs + gaps marked. The original's face names are byte-cited in
// port/docs/FONT-LAW.md (ConfigureGPortModule tables + MAIN16's Times /
// MarkerFeltThin-Plain sites).
use hwh_assets::{png, GlyphAtlas};

fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() {
        root.pop();
    }
    let dir = root.join("golden/macos9/sessions/original-bioclass/font");
    let bins = [
        "font.bin",
        "font-comicsans-10px.bin",
        "font-helv12-bold.bin",
        "font-helv12-bold-10px.bin",
        "font-helv12-bold-11px.bin",
        "font-helv12-bold-14px.bin",
        "font-helv13-s090.bin",
        "font-times14-carvedadv.bin",
        "font-editor-specimen.bin",
        "font_editor.bin",
        "font_specimen.bin",
    ];
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let entries = assets.realized();
    // sheet: one row per bin, 95 cells of 12x16
    let cw = 12u32;
    let ch = 22u32;
    let mut plane = vec![255u8; (cw * 96 * ch * bins.len() as u32) as usize];
    let stride = cw * 96;
    let mut row_y = 0u32;
    for name in bins {
        let p = dir.join(name);
        let Ok(bytes) = std::fs::read(&p) else {
            println!("{name}: MISSING");
            continue;
        };
        match GlyphAtlas::decode(&bytes) {
            Ok(a) => {
                let mut have = [false; 96];
                for g in a.glyphs() {
                    if (32..=126).contains(&g.code) {
                        have[(g.code - 32) as usize] = true;
                    }
                }
                let n = have.iter().filter(|&&b| b).count();
                println!(
                    "{name}: {} glyphs, {}/95 printable, first='{}' last='{}'",
                    a.count(),
                    n,
                    a.glyphs().first().map(|g| g.code as char).unwrap_or('?'),
                    a.glyphs().last().map(|g| g.code as char).unwrap_or('?')
                );
                for g in a.glyphs() {
                    if !(32..=126).contains(&g.code) {
                        continue;
                    }
                    let cx = (g.code as u32 - 32) * cw;
                    for r in 0..g.height.min(ch - 2) {
                        for c in 0..g.width.min(cw - 1) {
                            if g.bit(c, r) {
                                let y = row_y * ch + r;
                                plane[(y * stride + cx + c) as usize] = 0;
                            }
                        }
                    }
                }
                for (i, &h) in have.iter().enumerate() {
                    if !h {
                        let cx = i as u32 * cw;
                        for r in 0..3 {
                            for c in 0..6 {
                                let y = row_y * ch + ch - 4 + r;
                                plane[(y * stride + cx + c) as usize] = 0xa0;
                            }
                        }
                    }
                }
                row_y += 1;
            }
            Err(e) => println!("{name}: DECODE FAIL {e}"),
        }
    }
    let out = root.join(".omc/org/20261104-2119/readouts/fontsheet.png");
    png::write_indexed(
        out.as_path(),
        &plane,
        stride,
        row_y * ch,
        entries,
        None,
    );
    println!("sheet: {}", out.display());
}
