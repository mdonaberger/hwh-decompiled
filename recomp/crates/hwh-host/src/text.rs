//! Caption font atlas — glyphs harvested from the original's rendered
//! captions (see recomp/tools/font_extract/harvest.py), 13 px guest scale,
//! 1 byte coverage per pixel.
//!
//! Binary format (`font.bin`):
//!   u32 count
//!   count × { u32 char, i32 w, i32 h, u32 offset }   // offset into blob
//!   blob: w*h coverage bytes per glyph

use std::collections::BTreeMap;

pub struct FontAtlas {
    glyphs: BTreeMap<char, Glyph>,
}

pub struct Glyph {
    pub w: i32,
    pub h: i32,
    pub data: Vec<u8>,
}

impl FontAtlas {
    /// Load from `font.bin` (see module docs).
    pub fn load(path: &std::path::Path) -> Result<FontAtlas, String> {
        let d = std::fs::read(path).map_err(|e| format!("read {}: {e}", path.display()))?;
        if d.len() < 4 {
            return Err("font.bin truncated".into());
        }
        let count = u32::from_le_bytes([d[0], d[1], d[2], d[3]]) as usize;
        let mut glyphs = BTreeMap::new();
        let hdr = 4 + count * 16;
        for i in 0..count {
            let o = 4 + i * 16;
            let ch = u32::from_le_bytes([d[o], d[o + 1], d[o + 2], d[o + 3]]) as u8 as char;
            let w = i32::from_le_bytes([d[o + 4], d[o + 5], d[o + 6], d[o + 7]]);
            let h = i32::from_le_bytes([d[o + 8], d[o + 9], d[o + 10], d[o + 11]]);
            let off = u32::from_le_bytes([d[o + 12], d[o + 13], d[o + 14], d[o + 15]]) as usize;
            let len = (w * h) as usize;
            if hdr + off + len > d.len() {
                return Err(format!("glyph {ch} out of range"));
            }
            glyphs.insert(ch, Glyph { w, h, data: d[hdr + off..hdr + off + len].to_vec() });
        }
        Ok(FontAtlas { glyphs })
    }

    pub fn glyph(&self, ch: char) -> Option<&Glyph> {
        self.glyphs.get(&ch)
    }

    pub fn len(&self) -> usize {
        self.glyphs.len()
    }

    /// Draw `text` at (x,y) = top-left, mapping coverage to `color_idx`
    /// where coverage exceeds `threshold` (0-255). Returns advance width.
    pub fn draw_text(
        &self,
        frame: &mut crate::framebuf::Frame,
        x: i32,
        y: i32,
        text: &str,
        color_idx: u8,
        threshold: u8,
    ) -> i32 {
        let mut cx = x;
        for ch in text.chars() {
            match self.glyph(ch) {
                Some(g) => {
                    self.draw_glyph(frame, g, cx, y, color_idx, threshold);
                    // advance = glyph width: helvetica-12-bold bitmaps are
                    // x-tight and their natural side-bearings are NOT baked
                    // in, so the old +1 overshoot line width ~16%.
                    cx += g.w;
                }
                None => {
                    // missing glyph: space-width gap (space also falls here)
                    cx += 4;
                }
            }
        }
        cx - x
    }

    /// Width of `text` when drawn (for centering).
    pub fn text_width(&self, text: &str) -> i32 {
        text.chars()
            .map(|ch| {
                self.glyph(ch)
                    .map(|g| g.w)
                    .unwrap_or(4)
            })
            .sum()
    }

    fn draw_glyph(
        &self,
        frame: &mut crate::framebuf::Frame,
        g: &Glyph,
        x: i32,
        y: i32,
        color_idx: u8,
        threshold: u8,
    ) {
        for gy in 0..g.h {
            for gx in 0..g.w {
                let cov = g.data[(gy * g.w + gx) as usize];
                if cov > threshold {
                    frame.set(x + gx, y + gy, color_idx);
                }
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::FontAtlas;

    #[test]
    fn loads_committed_atlas() {
        let path = std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
            .join("../../../golden/macos9/sessions/original-bioclass/font/font.bin");
        if !path.exists() {
            eprintln!("atlas not present (gitignored golden/) — skip");
            return;
        }
        let atlas = FontAtlas::load(&path).expect("atlas loads");
        assert!(atlas.len() > 30, "atlas: {} glyphs", atlas.len());
        assert!(atlas.glyph('e').is_some());
        let w = atlas.text_width("Hello");
        assert!(w > 20 && w < 80, "width {w}");
    }
}

#[cfg(test)]
mod draw_tests {
    use super::FontAtlas;
    use crate::framebuf::Frame;

    #[test]
    fn draw_text_sets_pixels() {
        let path = std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
            .join("../../../golden/macos9/sessions/original-bioclass/font/font.bin");
        if !path.exists() { eprintln!("skip: no atlas"); return; }
        let atlas = FontAtlas::load(&path).unwrap();
        let mut f = Frame::new(200, 40, 0);
        atlas.draw_text(&mut f, 10, 10, "Today was the day", 200, 128);
        let lit = f.pixels.iter().filter(|&&p| p == 200).count();
        println!("lit pixels: {lit}");
        assert!(lit > 100, "draw_text set only {lit} pixels");
    }
}
