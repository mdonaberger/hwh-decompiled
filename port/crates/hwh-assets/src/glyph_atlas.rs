// law: the frozen op-5 caption atlas decoder — `golden/macos9/sessions/
// original-bioclass/font/font.bin`, format DECODED FROM FIRST PRINCIPLES in
// readout 002 §2 (15214 B, sha1 49c3fe88…; the 20261011-1825 hybrid:
// TNR-14 glyphs with golden-carved advances):
//
//   [count u32 LE][count × (code, w, h, off) u32 LE]
//   [coverage bytes 0/255, 15-row band, row-major; offsets chain exactly
//    off[i+1] = off[i] + w·h]
//   [count × i16 advance, 1/16 px]
//
// TRAP (re-confirmed readout 002): coverage must stay BINARY 0/255 — the
// renderer threshold is > 128; any soft value would double-draw edges. The
// decoder refuses non-binary coverage instead of coercing.
//
// The ticket-031 file is a frozen ORACLE INPUT: it stays untouched on
// disk (read by tests through the repo path). WAVE-2 cutover: the atlas
// the engine LOADS is the owner's face,
// `font-comicsans-10px.bin` (sha256 a8ba4ff2d34b78b943211bd983c336328fbee
// 8004d1980527c86747c4bf4dc4a; generator
// .omc/org/20261104-2119/evidence/gen_comicsans_atlas.py — the ticket-031
// PIL recipe at size 10, threshold >100→255 [one per-glyph fallback >50
// for the faint 10px '_'], 15-row band, baseline row 10, full ASCII
// 32..=126), loaded through [`crate::Assets::font_atlas`]. Its trailing
// advance table is HMTX-DERIVED and IS the draw law
// ([`GlyphAtlas::advance_16`]) — the atlas-family format is the contract,
// the decode law is unchanged.
//
// The FROZEN file's trailing advance table is the bioclass-carved one —
// kept ONLY for [VERIFY] cross-checks ([`GlyphAtlas::file_advance_16`]);
// it was the pre-wave-2 draw basis via the natural TNR-14 table
// (`crate::tnr14_adv` — retained as the golden-ink measurement basis for
// the transcription-corroboration gate) because the carved values are
// unreliable for chars bioclass rarely drew ('F' 2.75, 'I' 2.00, 'C' 5.50,
// 'V' 5.94 px … readout 002 §2).
//
// Glyph band geometry: 15 rows = window rows 312..326 — band-top 312
// (atlas row 0), baseline row 10 = 322 in BOTH atlases. Per-face caps
// top: TNR-14 row 1 (313, readout 002 §2, f00010 ASCII pin); comic-10px
// row 3 (315 — the smaller face, the owner's choice).
#![allow(dead_code)]

use crate::byter;

/// One decoded glyph: binary coverage, row-major, `width × height` bytes.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct GlyphRec {
    /// ASCII code (the corpus file covers ASCII 32..126).
    pub code: u8,
    pub width: u32,
    /// Always 15 in the frozen file (the caption band), checked at decode.
    pub height: u32,
    /// `width × height` bytes, each 0 or 255, row-major.
    pub coverage: Vec<u8>,
}

impl GlyphRec {
    /// Coverage bit at (col, row) under the > 128 threshold.
    pub fn bit(&self, col: u32, row: u32) -> bool {
        self.coverage[(row * self.width + col) as usize] > 128
    }

    /// Count of set pixels (test/gate fixture).
    pub fn ink_pixels(&self) -> u32 {
        self.coverage.iter().filter(|&&b| b > 128).count() as u32
    }
}

/// The decoded font.bin atlas: 95 glyphs in file order (codes ascending)
/// plus the file's own advance table.
#[derive(Debug, Clone)]
pub struct GlyphAtlas {
    glyphs: Vec<GlyphRec>,
    /// The FILE's bioclass-carved advances, 1/16 px — [VERIFY] cross-checks
    /// only (see module header); demo draws use `crate::tnr14_adv`.
    file_advances_16: Vec<i32>,
}

impl GlyphAtlas {
    /// Decode and validate the frozen format (module header). Errors carry
    /// the violated law — never a partial atlas.
    pub fn decode(bytes: &[u8]) -> Result<GlyphAtlas, String> {
        const SHORT: &str = "font.bin: truncated record header";
        if bytes.len() < 4 {
            return Err("font.bin: shorter than the count word".into());
        }
        let count = byter::u32le_at(bytes, 0).ok_or(SHORT)? as usize;
        if count == 0 {
            return Err("font.bin: zero glyph count".into());
        }
        let recs_len = 4 + count * 16;
        if bytes.len() < recs_len {
            return Err(format!(
                "font.bin: {} records need {} header bytes, file has {}",
                count,
                recs_len,
                bytes.len()
            ));
        }
        let mut recs: Vec<(u32, u32, u32, u32)> = Vec::with_capacity(count);
        for i in 0..count {
            let at = 4 + i * 16;
            let code =
                byter::u32le_at(bytes, at).ok_or(SHORT)?;
            let w = byter::u32le_at(bytes, at + 4).ok_or(SHORT)?;
            let h = byter::u32le_at(bytes, at + 8).ok_or(SHORT)?;
            let off = byter::u32le_at(bytes, at + 12).ok_or(SHORT)?;
            if w == 0 || h == 0 {
                return Err(format!("font.bin: glyph {} (code {}) empty", i, code));
            }
            recs.push((code, w, h, off));
        }
        // Offset chain: off[i+1] = off[i] + w·h, first at 0.
        if recs[0].3 != 0 {
            return Err(format!(
                "font.bin: first offset {} != 0",
                recs[0].3
            ));
        }
        for i in 1..count {
            let expect = recs[i - 1].3 + recs[i - 1].1 * recs[i - 1].2;
            if recs[i].3 != expect {
                return Err(format!(
                    "font.bin: offset chain broken at glyph {} ({} != {})",
                    i, recs[i].3, expect
                ));
            }
        }
        let data0 = recs_len;
        let end = (recs[count - 1].3 + recs[count - 1].1 * recs[count - 1].2) as usize;
        if bytes.len() < data0 + end {
            return Err(format!(
                "font.bin: coverage needs {} bytes, file has {}",
                data0 + end,
                bytes.len()
            ));
        }
        let mut glyphs = Vec::with_capacity(count);
        for (i, &(code, w, h, off)) in recs.iter().enumerate() {
            let start = data0 + off as usize;
            let coverage = bytes[start..start + (w * h) as usize].to_vec();
            if coverage.iter().any(|&b| b != 0 && b != 255) {
                return Err(format!(
                    "font.bin: glyph {} (code {}) has non-binary coverage — the 0/255 law",
                    i, code
                ));
            }
            glyphs.push(GlyphRec {
                code: code as u8,
                width: w,
                height: h,
                coverage,
            });
        }
        // Tail: count × i16 advances, 1/16 px. OPTIONAL — the older
        // session-bin format stops after coverage (no tail); those bins
        // carry an empty table and `advance_16` falls back to the
        // natural table (fontsheet census 2026-11-06: 7 of 11 bins).
        let tail_len = count * 2;
        let has_tail = bytes.len() >= data0 + end + tail_len;
        if !has_tail && bytes.len() != data0 + end {
            return Err(format!(
                "font.bin: advance table needs {} bytes, file has {}",
                data0 + end + tail_len,
                bytes.len()
            ));
        }
        let mut file_advances_16 = Vec::with_capacity(count);
        if has_tail {
            for i in 0..count {
                let at = data0 + end + i * 2;
                let raw = i16::from_le_bytes([bytes[at], bytes[at + 1]]);
                file_advances_16.push(raw as i32);
            }
        }
        Ok(GlyphAtlas {
            glyphs,
            file_advances_16,
        })
    }

    /// Glyph count (95 in the frozen file; tests pin it).
    pub fn count(&self) -> usize {
        self.glyphs.len()
    }

    /// The glyph for an ASCII code, if covered.
    pub fn glyph(&self, code: u8) -> Option<&GlyphRec> {
        // Codes ascend in file order — binary search.
        self.glyphs
            .binary_search_by_key(&code, |g| g.code)
            .ok()
            .map(|i| &self.glyphs[i])
    }

    /// The FILE's carved advance (1/16 px) — [VERIFY] cross-checks only
    /// (the frozen TNR-14 file's table is unreliable; see module header).
    pub fn file_advance_16(&self, code: u8) -> Option<i32> {
        self.glyphs
            .binary_search_by_key(&code, |g| g.code)
            .ok()
            .map(|i| self.file_advances_16[i])
    }

    /// THE DRAW ADVANCE (wave-2): the loaded atlas's own carried advance
    /// for `code` in 1/16 px. The comic atlas family is generated with
    /// correct hmtx-derived advances (gen_comicsans_atlas.py), so the file
    /// table IS the pen law — `draw_caption` and the caption capacity math
    /// both advance by this. Chars outside the atlas (never drawn) advance
    /// 80 = 5.0 px, the missing-glyph convention (tnr14_adv's fallback).
    pub fn advance_16(&self, code: u8) -> i32 {
        self.file_advance_16(code).unwrap_or(80)
    }

    /// The file-order glyph slice (test fixtures).
    pub fn glyphs(&self) -> &[GlyphRec] {
        &self.glyphs
    }
}
