// law: the THEATER TEXT layer (readout 002, ticket 003) — TWO surfaces;
// draw depths per the OWNER RULING 2026-11-05 (round-5 demo-sv.mp4
// review, REVERSING the CEO behind-actors z ruling, readout 003 §Evidence
// #7): the TITLE ink draws TOPMOST — the very last compose stage, above
// backdrop, dressing, actors and chrome (`compose` stage 7); the CAPTION
// draws over chrome at stage 6, under the title (the two bands never
// overlap: caption rows 312+, title band ≤ 175).
// One centered-line law each (readout 002 §1/§2):
//
// * CAPTION (op-5): the loaded caption atlas at 1:1 — wave-2: the OWNER'S
//   Comic Sans face (font-comicsans-10px.bin; the frozen TNR-14 font.bin
//   stays an untouched oracle), advancing by the ATLAS-CARRIED hmtx
//   advances (`GlyphAtlas::advance_16` — the file table is the pen law),
//   band-top row 312, pen₀ = 320 − Σadv/2 + 1 px, color realized slot 61
//   (203,217,163). Coverage threshold > 128.
// * TITLE (op-9): the owner's Comic Sans title atlas (crate::title_atlas,
//   generated at the owner's ~80 % title size — gen_comicsans_title_atlas.py,
//   PIL size 36, cap 24), pen₀ = 320 − Σadv/2 − 1.5 px, each glyph at its
//   own ink-derived top row (cap 137 / x-height 144 / '.' 156 — measured
//   at the generated size, the block CENTERED in the golden 134..163
//   band; owner size ruling 2026-11-05), color realized slot 53
//   (217,231,65).
//
// All arithmetic is fixed-point integer (1/16 px captions, 1/2 px titles)
// with round-half-up at the pixel step — identical to the measurement
// instrument (evidence/003), never float. The pen advances per glyph even
// when the glyph is uncovered (space, or a byte outside the generated
// ASCII table — control bytes advance nothing).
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
/// PER-PLAY ink does not exist (VIS-5, 2026-11-08): the same play draws
/// sage here and olive in `original-bioclass` — the olive is that
/// session's rendition state, byte-unreachable from the repo (parked
/// VM-CAPTURE); every measured VM-capture session (demo, bioclass,
/// theater-idle) shows this slot's ink.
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
    /// op-9 title line for the current tick (the generated comic atlas —
    /// static data).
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

/// Draw one title line from the generated comic atlas (crate::title_atlas)
/// at the law geometry (module header), at `band_origin` = the WINDOW ROW
/// of the play's measured golden cap top (readout 000 §4: the band is
/// per-play measured — demo 134 [readout 002 §1 law]; 005 cap top 110 =
/// its crop rows 88..119 + the stage origin 21, evidence/001/carve_ext.py).
/// Glyph tops in the atlas are DEMO-band coordinates — the 36 px block
/// CENTERED in the golden 134..163 band (cap top 137, baseline ink row
/// 160; owner size ruling 2026-11-05) — and each glyph lands at
/// `g.top + (band_origin − 134)`, i.e. the smaller block keeps its
/// centered place within each play's golden band.
///
/// Coverage law: the generated table carries EVERY printable ASCII char
/// (32..=126 — space advance-only), so nothing printable skips. Non-ASCII
/// and control bytes draw nothing (control bytes advance nothing, the
/// single-line law). Returns the ink extent.
pub fn draw_title(fb: &mut Framebuffer, text: &str, band_origin: i32) -> InkExtent {
    let band_shift = band_origin - 134;
    let mut ext = InkExtent::none();
    // Σadv in 1/2 px over the printable line (the generated HMTX pitches;
    // spaces included, control chars advance nothing — see the draw loop).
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
                    if bits & (0x8000_0000_0000_0000u64 >> col) != 0 {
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

// (The old combined `draw_text_layer` stage-6 entry is gone: the title and
// caption draw at different compose depths inside `compose` — since the
// owner ruling 2026-11-05 the title is the TOPMOST stage (7, above
// actors/chrome; it REVERSES the CEO behind-actors ruling) and the caption
// draws at stage 6 — so a single entry point no longer exists.)

// ===========================================================================
// THE TEXT OVERLAY surface (round 45) — the MarkerFeltThin-Plain face's
// draw entry, the FIRST consumer of hwh_assets::Face::MarkerFelt. Engine
// law: MAIN16 creates the overlay face through the engine API vtable
// `[0x4f0c]+0x138` with a 17-word template whose call-time SIZE word is 9
// and whose two consumers share the (36 / 45 / 1 / style |= 0x10)
// postlude — `hwh_logic::overlay` (port/docs/OVERLAY-LANE.md). The
// engine's stage geometry and ink color for the overlay are NOT pinned
// (no .hhi op arms it; the two engine consumers are statically
// unreferenced — see the doc), so GEOMETRY AND SLOT ARE CALLER-SUPPLIED
// here: nothing is invented. What IS law and is locked by this function:
// the face (Face::MarkerFelt — the owner-TTF atlas, FONT-LAW §5 v3), the
// ATLAS-CARRIED hmtx pen (1/16 px, round-half-up per glyph — the same
// instrument arithmetic as the caption/title draws), and the single-line
// coverage rule (printable ASCII 32..=126 only; control bytes draw
// nothing and advance nothing; non-ASCII bytes draw nothing but advance
// the atlas's missing-glyph convention 80/16 px — `GlyphAtlas::advance_16`).
pub fn draw_overlay(
    fb: &mut Framebuffer,
    text: &str,
    pen_x_16: i32,
    band_top: i32,
    ink_slot: u8,
) -> InkExtent {
    let atlas = hwh_assets::faces::Face::MarkerFelt.atlas();
    let mut ext = InkExtent::none();
    let mut pen_16 = pen_x_16;
    for ch in text.bytes() {
        if ch < 0x20 {
            continue; // control bytes draw nothing and advance nothing
        }
        if let Some(g) = atlas.glyph(ch) {
            let px = (pen_16 + 8) >> 4; // round half up
            let w = g.width as i32;
            let h = g.height as i32;
            for row in 0..h {
                for col in 0..w {
                    if g.bit(col as u32, row as u32) {
                        let (x, y) = (px + col, band_top + row);
                        if x >= 0
                            && y >= 0
                            && x < fb.width() as i32
                            && y < fb.height() as i32
                        {
                            let w = fb.width() as usize;
                            fb.plane_mut()[y as usize * w + x as usize] = ink_slot;
                        }
                        ext.note(x, y);
                    }
                }
            }
        }
        pen_16 += atlas.advance_16(ch);
    }
    ext
}
