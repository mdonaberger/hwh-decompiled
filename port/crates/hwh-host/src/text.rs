// law: the THEATER TEXT layer (readout 002, ticket 003) — TWO surfaces at
// DIFFERENT compose depths since the CEO z ruling (readout 003 §Evidence
// #7, golden f00002: Gary's head/phone occlude the title ink):
//   stage 3: TITLE, behind the actors (drawn by `compose` over the
//   backdrop, under the actor band);
//   stage 7: CAPTION, the topmost surface (over actors, dressing, chrome).
// One centered-line law each (readout 002 §1/§2):
//
// * CAPTION (op-5): `font.bin` TNR-14 glyphs at 1:1, natural TNR-14
//   advances (hwh_assets::tnr14_adv — the carved file table is unreliable,
//   see glyph_atlas header), band-top row 312, pen₀ = 320 − Σadv/2 + 1 px,
//   color realized slot 61 (203,217,163). Coverage threshold > 128.
// * TITLE (op-9): the carved title atlas (crate::title_atlas), pen₀ =
//   320 − Σadv/2 − 1.5 px, each glyph at its carved top row (cap 134 /
//   x-height 143 / '.' 158), color realized slot 53 (217,231,65).
//
// All arithmetic is fixed-point integer (1/16 px captions, 1/2 px titles)
// with round-half-up at the pixel step — identical to the measurement
// instrument (evidence/003), never float. The pen advances per glyph even
// when the glyph is uncovered (space, or a char outside the carved title
// alphabet — see the title_atlas [VERIFY] fallback note).
//
// The engine draws text through the seg-1138 TextEngine band (TextEngineCtor
// 02d2 / Measure 0db2 / Draw 111d / DrawRect 1213 / WordWrap 1395, readout
// 002 §3) over the seg-1018 glyph cache; the frozen atlases are the only
// reproducible glyph source (no FONT/NFNT/sfnt resource exists in any RF).
#![allow(dead_code)]

use crate::framebuffer::Framebuffer;
use crate::title_atlas;
use hwh_assets::{GlyphAtlas, tnr14_adv};

/// Caption band-top row: atlas row 0 lands here (caps on 313, baseline
/// 322, descenders 325/326 — readout 002 §2).
pub const CAPTION_BAND_TOP: i32 = 312;

/// Caption pen bearing: pen₀ = 320 − Σadv/2 + 1 px (readout 002 §2).
pub const CAPTION_PEN_DX_16: i32 = 16; // 1 px in 1/16 units

/// Caption center column (both surfaces center on the 640-wide plane's 320).
pub const CENTER_X: i32 = 320;

/// Realized palette slot of the caption ink (203,217,163) — readout 002 §2.
pub const CAPTION_SLOT: u8 = 61;

/// Realized palette slot of the title ink (217,231,65) — readout 002 §1.
pub const TITLE_SLOT: u8 = 53;

/// Title pen bearing: pen₀ = 320 − Σadv/2 − 1.5 px (probe-pinned module
/// header in title_atlas; dx 0 measures 24.52 vs the published 8.94 on the
/// clean black probe).
pub const TITLE_PEN_DX_2: i32 = title_atlas::TITLE_PEN_DX_2;

/// One frame's text surfaces, resolved by the playback band (hwh-logic):
/// at most one caption line and one title line, both centered.
#[derive(Debug, Clone)]
pub struct TextLayer {
    /// op-5 caption line for the current tick, with its runtime atlas.
    pub caption: Option<CaptionLine>,
    /// op-9 title line for the current tick (carved atlas — static data).
    pub title: Option<String>,
}

/// A caption line bound to its (runtime-loaded) glyph atlas.
#[derive(Debug, Clone)]
pub struct CaptionLine {
    pub text: String,
}

impl TextLayer {
    pub fn none() -> TextLayer {
        TextLayer {
            caption: None,
            title: None,
        }
    }
}

/// Ink extent of a draw: (first_col, last_col, first_row, last_row,
/// ink_pixels). All counts are drawn pixels (slot writes), not requests.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct InkExtent {
    pub first_col: i32,
    pub last_col: i32,
    pub first_row: i32,
    pub last_row: i32,
    pub pixels: u32,
}

impl InkExtent {
    fn none() -> InkExtent {
        InkExtent {
            first_col: i32::MAX,
            last_col: i32::MIN,
            first_row: i32::MAX,
            last_row: i32::MIN,
            pixels: 0,
        }
    }
    fn note(&mut self, x: i32, y: i32) {
        self.first_col = self.first_col.min(x);
        self.last_col = self.last_col.max(x);
        self.first_row = self.first_row.min(y);
        self.last_row = self.last_row.max(y);
        self.pixels += 1;
    }
}

/// Draw one caption line at the law geometry (module header). Glyphs land
/// clipped to the plane; the pen advances by the natural TNR-14 advance of
/// every char (1/16 px, round-half-up per glyph). Returns the ink extent.
pub fn draw_caption(fb: &mut Framebuffer, atlas: &GlyphAtlas, text: &str) -> InkExtent {
    let mut ext = InkExtent::none();
    // Σadv in 1/16 px over the printable line (control chars advance
    // nothing — see the draw loop).
    let total: i32 = text
        .bytes()
        .filter(|&b| b >= 0x20)
        .map(|b| tnr14_adv::advance_16(b))
        .sum();
    let mut pen_16 = (CENTER_X << 4) - total / 2 + CAPTION_PEN_DX_16;
    for ch in text.bytes() {
        if ch < 0x20 {
            continue; // control chars (e.g. the op-9-style CR) draw nothing
        }                  // and advance nothing in single-line rendering
        if ch != b' ' {
            if let Some(g) = atlas.glyph(ch) {
                let px = (pen_16 + 8) >> 4; // round half up
                let py = CAPTION_BAND_TOP;
                let w = g.width as i32;
                let h = g.height as i32;
                for row in 0..h {
                    for col in 0..w {
                        if g.bit(col as u32, row as u32) {
                            let (x, y) = (px + col, py + row);
                            if x >= 0
                                && y >= 0
                                && x < fb.width() as i32
                                && y < fb.height() as i32
                            {
                                let w = fb.width() as usize;
                                fb.plane_mut()[y as usize * w + x as usize] = CAPTION_SLOT;
                            }
                            ext.note(x, y);
                        }
                    }
                }
            }
        }
        pen_16 += tnr14_adv::advance_16(ch);
    }
    ext
}

/// Draw one title line from the carved atlas at the law geometry (module
/// header). Chars outside the carved alphabet advance but do not draw
/// ([VERIFY] fallback recipe in title_atlas). Returns the ink extent.
pub fn draw_title(fb: &mut Framebuffer, text: &str) -> InkExtent {
    let mut ext = InkExtent::none();
    // Σadv in 1/2 px over the printable line (carved pitches; spaces
    // included, control chars advance nothing — see the draw loop).
    let total: i32 = text
        .bytes()
        .filter(|&b| b >= 0x20)
        .map(|b| title_atlas::advance_2(b))
        .sum();
    let mut pen_2 = (CENTER_X << 1) - total / 2 + TITLE_PEN_DX_2;
    for ch in text.bytes() {
        if ch < 0x20 {
            continue; // control chars (the op-9 `\r` prefix) draw nothing
        }                  // and advance nothing in single-line rendering
        if let Some(g) = title_atlas::glyph(ch) {
            let px = (pen_2 + 1) >> 1; // round half up
            let py = g.top;
            let w = g.width as i32;
            let h = g.rows.len() as i32;
            for row in 0..h {
                let bits = g.rows[row as usize];
                for col in 0..w {
                    if bits & (0x8000_0000u32 >> col) != 0 {
                        let (x, y) = (px + col, py + row);
                        if x >= 0
                            && y >= 0
                            && x < fb.width() as i32
                            && y < fb.height() as i32
                        {
                            let w = fb.width() as usize;
                            fb.plane_mut()[y as usize * w + x as usize] = TITLE_SLOT;
                        }
                        ext.note(x, y);
                    }
                }
            }
        }
        pen_2 += title_atlas::advance_2(ch);
    }
    ext
}

// (The old combined `draw_text_layer` stage-6 entry is gone: since the CEO
// z ruling the title and caption draw at different compose depths — title
// at stage 3 behind the actors inside `compose`, caption at stage 7 — so a
// single "over everything" entry point no longer exists.)
