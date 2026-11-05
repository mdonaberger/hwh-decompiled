// law: the THEATER TEXT layer (readout 002, ticket 003) — TWO surfaces at
// DIFFERENT compose depths since the CEO z ruling (readout 003 §Evidence
// #7, golden f00002: Gary's head/phone occlude the title ink):
//   stage 3: TITLE, behind the actors (drawn by `compose` over the
//   backdrop, under the actor band);
//   stage 7: CAPTION, the topmost surface (over actors, dressing, chrome).
// One centered-line law each (readout 002 §1/§2):
//
// * CAPTION (op-5): the loaded caption atlas at 1:1 — wave-2: the OWNER'S
//   Comic Sans face (font-comicsans-10px.bin; the frozen TNR-14 font.bin
//   stays an untouched oracle), advancing by the ATLAS-CARRIED hmtx
//   advances (`GlyphAtlas::advance_16` — the file table is the pen law),
//   band-top row 312, pen₀ = 320 − Σadv/2 + 1 px, color realized slot 61
//   (203,217,163). Coverage threshold > 128.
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
use hwh_assets::GlyphAtlas;

/// Caption band-top row: atlas row 0 lands here (baseline row 10 = 322 in
/// every face; caps top per face — TNR-14 313, comic 315; descenders within
/// the 15-row band — readout 002 §2, gen_comicsans_atlas.py).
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
/// at most one caption line and one title line, both centered. The title
/// band origin = the WINDOW ROW of the play's measured cap top (readout
/// 000 §4: per-play — demo 134, 005 110; see [`draw_title`]).
#[derive(Debug, Clone)]
pub struct TextLayer {
    /// op-5 caption line for the current tick, with its runtime atlas.
    pub caption: Option<CaptionLine>,
    /// op-9 title line for the current tick (carved atlas — static data).
    pub title: Option<String>,
    /// The play's title-band cap top in window rows (per-play measured).
    pub band_origin: i32,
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
            band_origin: 134, // the demo band (readout 002 §1 law)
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
/// clipped to the plane; the pen advances by the ATLAS-CARRIED advance of
/// every char (1/16 px, round-half-up per glyph — wave-2: the file's own
/// hmtx table, `GlyphAtlas::advance_16`). Returns the ink extent.
pub fn draw_caption(fb: &mut Framebuffer, atlas: &GlyphAtlas, text: &str) -> InkExtent {
    let mut ext = InkExtent::none();
    // Σadv in 1/16 px over the printable line (control chars advance
    // nothing — see the draw loop).
    let total: i32 = text
        .bytes()
        .filter(|&b| b >= 0x20)
        .map(hwh_assets::tnr14_adv::advance_16)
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
        pen_16 += hwh_assets::tnr14_adv::advance_16(ch);
    }
    ext
}

/// Draw one title line from the carved atlas at the law geometry (module
/// header), at `band_origin` = the WINDOW ROW of the play's title-band cap
/// top (readout 000 §4: the band is per-play measured — demo cap top 134
/// [readout 002 §1 law]; 005 cap top 110 = its crop rows 88..119 + the
/// stage origin 21, evidence/001/carve_ext.py). Glyph tops in the atlas
/// are DEMO-band coordinates; each glyph lands at
/// `g.top + (band_origin − 134)`.
///
/// Fallback law (ticket 001 scope 3 — never blank, never crash): a char
/// outside the carved alphabet draws through the deterministic RASTERIZER
/// fallback — the caption atlas (font.bin, already loaded by the resolver)
/// glyph upscaled ×3 (integer nearest; the title face ≈3× the caption
/// face) with a ×3/4 horizontal squeeze (every 4th scaled column dropped;
/// the readout-002 PIL recipe's squeeze-0.75-class candidates, IoU
/// 0.61-0.69 — [VERIFY] fidelity, declared in the title_atlas module
/// header). Uppercase/digits land on the band cap top, lowercase on the
/// x-height (+9), punctuation on the baseline−6 (+18) — the carved atlas's
/// own top-row classes. With NO caption atlas the char advances without
/// drawing (the v0 law). Returns the ink extent.
pub fn draw_title(
    fb: &mut Framebuffer,
    text: &str,
    band_origin: i32,
    caption_atlas: Option<&GlyphAtlas>,
) -> InkExtent {
    let band_shift = band_origin - 134;
    let mut ext = InkExtent::none();
    // Σadv in 1/2 px over the printable line (carved pitches; spaces
    // included, control chars advance nothing — see the draw loop).
    let total: i32 = text
        .bytes()
        .filter(|&b| b >= 0x20)
        .map(title_atlas::advance_2)
        .sum();
    let mut pen_2 = (CENTER_X << 1) - total / 2 + TITLE_PEN_DX_2;
    for ch in text.bytes() {
        if ch < 0x20 {
            continue; // control chars (the op-9 `\r` prefix) draw nothing
        }                  // and advance nothing in single-line rendering
        if let Some(g) = title_atlas::glyph(ch) {
            let px = (pen_2 + 1) >> 1; // round half up
            let py = g.top + band_shift;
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
        } else if let Some(atlas) = caption_atlas {
            // THE RASTERIZER FALLBACK (module header): font.bin glyph,
            // ×3 nearest upscale, ×3/4 squeeze, class top row.
            if let Some(g) = atlas.glyph(ch) {
                let px = (pen_2 + 1) >> 1;
                let py = fallback_top(ch as char, band_origin);
                let scale = 3i32;
                let squeeze_keep = 3i32; // keep 3 of every 4 scaled columns
                for row in 0..g.height as i32 {
                    for srow in 0..scale {
                        for col in 0..g.width as i32 {
                            if !g.bit(col as u32, row as u32) {
                                continue;
                            }
                            for scol in 0..scale {
                                if scol >= squeeze_keep {
                                    continue; // the ×3/4 squeeze
                                }
                                let (x, y) = (px + col * scale + scol, py + row * scale + srow);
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
            }
        }
        pen_2 += title_atlas::advance_2(ch);
    }
    ext
}

/// The fallback glyph's top row by character class (the carved atlas's own
/// classes: caps/digits at the cap top, x-height lowercase +9, comma-class
/// punctuation at baseline−6 = cap+24−6).
fn fallback_top(ch: char, band_origin: i32) -> i32 {
    if ch.is_ascii_lowercase() {
        band_origin + 9
    } else if ch.is_ascii_punctuation() {
        band_origin + 18
    } else {
        band_origin
    }
}

// (The old combined `draw_text_layer` stage-6 entry is gone: since the CEO
// z ruling the title and caption draw at different compose depths — title
// at stage 3 behind the actors inside `compose`, caption at stage 7 — so a
// single "over everything" entry point no longer exists.)
