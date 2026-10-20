//! W55 title lane — the corpus title cards, runtime-rendered over the stage.
//!
//! Census/spec: `recomp/target/w55-title/FINDINGS.md` (+ `census_title.json`);
//! atlas facts: the harvest lane's `ATLAS.md` (BAND_PAD_UP band law).
//! Corpus: 8 cards / 5 plays (FINDINGS §1), one mechanism (FINDINGS §0/§3):
//! display-size text through the engine's glyph-cache channel, drawn as a
//! centered block at a FIXED band, held from its fire tick until the owning
//! para's next visual event. The atlas reuses the caption-atlas binary
//! format VERBATIM (`crate::text` module docs: u32 count LE, count ×
//! {u32 char, i32 w, i32 h, u32 offset}, coverage blob, optional trailing
//! count × i16 adv_q4 table); glyphs are FACE-ink coverage masks harvested
//! from the golden cards, all sharing one band whose row 0 sits
//! [`TITLE_BAND_PAD_UP`] above the line's ink top.
//!
//! Placement law (FINDINGS §2, machine-validated ±4 px by census_title.py):
//! block ink-top raw y 172 (one blank first line when the record carries the
//! leading `\r` escape), line pitch 45 raw px, horizontally centered on the
//! 640-wide canvas, ink = yellow-green face (216,222,87) + a near-black
//! drop shadow offset down-right ~3 raw px. z: after the actor ring pass,
//! BEFORE captions (FINDINGS §2 "z: over the actors", §3 "one compositor
//! stamp after the actor/ring pass, before captions") — the wiring stamps
//! this layer between the actor and caption passes of
//! `Player::render`'s background → actor → text flatten (the title-stamp
//! block in `Player::render`: `card.stamp` into the text layer).
//!
//! Hold/clear law lives in the wiring (the sibling's title field + LUT
//! page-1 bind), NOT here — the style·TPS term paces the stream, not the
//! paint (FINDINGS §2). The 005 act-2 reprise card must paint 0 scored
//! rows in the golden (FINDINGS §4) — a wiring concern; this module only
//! renders what it is told, when asked.
//!
//! Color plumbing mirrors the caption lane: the port is 8-bit indexed, so
//! ink lands as PALETTE INDICES resolved once against the scene palette
//! with the caption family's weighted nearest-match law
//! (the `caption_color` search in `Player::new`:
//! |dr|·2 + |dg|·3 + |db|, first entry wins ties).
//! The face target is the census face color. The shadow target is the
//! PER-PLAY measured row ([`title_measured_shadow_rgb`], default
//! [`TITLE_SHADOW_RGB`]) — and its search EXCLUDES the text layer's
//! transparent index ([`TEXT_LAYER_TRANSPARENT_IDX`]): the plain law
//! resolves the black-class shadow to realized entry 255, which IS the
//! text layer's transparent index, so the pass died at the composite (the
//! w58 collision — full proof at [`nearest_palette_weighted_excluding`]).
//! No palette slot is added — the corpus scenes' own palettes carry the
//! title family (the original rendered the cards through those palettes;
//! FINDINGS §3.4).
//!
//! Word-wrap: NONE as a law. philned's two-line card is authored — carried
//! as data via an embedded `\r` (`Phil and Ned's Excellent Space\rAdventure`)
//! per FINDINGS §2 ("carried as data (two lines), not as a wrap law").
//! The only wrap here is the defensive overflow guard mirroring the caption
//! lane's margin guard (`Player::render`'s caption wrap, `max_w =
//! STAGE_W - 48`): a line
//! measuring wider than [`TITLE_MAX_LINE_W`] is greedy-wrapped at spaces at
//! stamp time. The corpus never triggers it.

use std::collections::BTreeMap;

use crate::framebuf::Frame;
use hwh_assets::palette::{Palette256, Rgb};

// ---------------------------------------------------------------------------
// Census constants — every value derived in the comment blocks below
// (FINDINGS §2/§3; census_title.json cards; golden/baselines/demo.meta.json).
//
// Canvas mapping (the frozen registration law, golden/baselines/demo.meta.json):
//   golden_crop "316,84,957,539" is a CROP BOX (left, top, right, bottom) —
//   957/539 are edges, not sizes; the frozen resampler crops the video to it
//   and resamples straight to 455×640 (the canvas size,
//   `STAGE_W`/`STAGE_H`), so
//   canvas = raw − (316, 84) 1:1 on BOTH axes (the 641→640 width resample is
//   sub-pixel; wave-10 stage-term note: "with 1:1 canvas registration …").
//   Cross-check: caption ink "desktop rows 397..409" − 84 = 313..325 canvas,
//   matching the landed caption y0=311 band (`Player::render`'s caption
//   draw, `y0 = 311`).
//   (FINDINGS §3's parenthetical "canvas y≈74 / pitch ≈38" compressed this
//   crop box into a 455/539 vertical squeeze — refuted by the frozen chain;
//   the §2 BOX NUMBERS are the law and map 1:1.)
// ---------------------------------------------------------------------------

/// Canvas y of the title block's INK top (the first rendered line; a leading
/// `\r` consumes one [`TITLE_PITCH`] BEFORE it as the blank first line).
///
/// Derivation: ink top raw 172 (bioclass/005 measured exactly; jjfood/
/// philned/THE END at 173 = ±1 px cap-height noise across glyphs) − 84
/// crop-top = **88**. A leading `\r` shifts the measured ink top to raw 218
/// (demo, both cards) = +46: one blank line at the 45 pitch puts that
/// line-top at 88+45 = 133, whose ink lands at 133+1 = 134 canvas = raw 218
/// — the same ±1 cap noise class as the 172/173 spread on non-`\r` cards
/// (FINDINGS §3 law: "`\r` = one blank line", pitch 45).
pub const TITLE_TOP_Y: i32 = 88;

/// Canvas line pitch. 45 raw px at 1:1 registration → **45**
/// (FINDINGS §2 "line pitch 45 raw px"; philned L1→L2 173→218 raw).
pub const TITLE_PITCH: i32 = 45;

/// Shadow stamp offset, canvas px (down-right). Census §2: "dark drop
/// shadow offset down-right ~3 raw px"; the harvest lane's restamp-vs-golden
/// fit (per-line atlas restamp against the golden face mask, ATLAS.md,
/// n=5 measurable cards) medians **(3, 4)** raw=canvas — dy median 4 with
/// per-card spread 3–5 (the census's ~3 eyeballed the whole band start;
/// the restamp fit is the direct estimator of the stamp offset). 1:1
/// registration → **(3, 4)**.
pub const TITLE_SHADOW_OFFSET: (i32, i32) = (3, 4);

/// Headroom rows the harvest bakes into every glyph band: bitmap row 0 =
/// line ink top − 5 (the harvest lane's BAND_PAD_UP, ATLAS.md — room for
/// round-letter overshoot; per-glyph vertical anchors are natural rows
/// inside the shared band). The stamp therefore places the bitmap top at
/// ink-top − 5 = [`TITLE_TOP_Y`] − 5 = 83.
pub const TITLE_BAND_PAD_UP: i32 = 5;

/// Face ink target RGB. Census §2/FINDINGS: the card face is (216,222,87)±25
/// on every card in every capture (zoom-remeasured mean ≈ (215–217, 227,
/// 85); the harvest lane's independent measure (215,228,84) agrees —
/// ATLAS.md). The target only feeds palette-index resolution; the whole
/// band resolves to the same nearest entry.
pub const TITLE_FACE_RGB: Rgb = Rgb::new(216, 222, 87);

/// Shadow ink target RGB, the DEFAULT (philned + demo-open; their goldens'
/// shadow measures black — w57-carve FINDINGS §7). Measured on the 2× card
/// zooms: the face-adjacent dark band is near-black — modal values ≤ (10, 8, 5)
/// per channel across all seven cards (h264 noise around black; the harvest
/// lane measures ~(7,8,0) — ATLAS.md).
///
/// The other corpus cards carry MEASURED rows in [`title_measured_shadow_rgb`]
/// (the exitride data-row precedent): 005 (9,0,3), demo-school (19,16,8).
///
/// Resolution NEVER returns the text layer's transparent index
/// ([`TEXT_LAYER_TRANSPARENT_IDX`]) — the w58 collision (proof at
/// [`nearest_palette_weighted_excluding`]): the plain law lands the black
/// shadow on realized entry 255, which the composite drops. Through the
/// fixed search the default black resolves to entry 241 (8,0,3).
pub const TITLE_SHADOW_RGB: Rgb = Rgb::new(0, 0, 0);

/// The text layer's transparent index — the composite seam this lane
/// resolves against. `SceneLayers::new` fills all three layer buffers with
/// 255 and `Player::render` refills them with 255 every frame
/// (player.rs:1432 `SceneLayers::new` fill, 1914-1916 `Player::render`
/// refill); `SceneLayers::flatten_into` blits the text
/// layer last through `Frame::blit_frame`, which SKIPS 255 ("Blit raw index
/// rows (skip 255)", framebuf.rs) — a text-layer pixel of 255 lets the
/// actor/background layers show through (the layers.rs flatten test).
pub const TEXT_LAYER_TRANSPARENT_IDX: u8 = 255;

/// THE MEASURED-ROW KEYER (w60-S4): the `contains` predicates keying
/// every measured title row, ONE home — this file's shadow table
/// ([`title_measured_shadow_rgb`]) and player.rs's onset/clear rows
/// (`title_measured_onset` / `title_measured_clear_row`) dispatch
/// through these instead of carrying verbatim copies (the w60 review
/// S4: key drift between the tables would be silent, since each
/// matcher's `None` fallthrough is legal). Each predicate keys exactly
/// ONE corpus card; the row fns keep their own dispatch order and
/// fallthrough, so the key semantics are unchanged verbatim.
pub(crate) mod title_keys {
    /// 005 `The\sAdventures\sof\s005` (the act-2 reprise shares the text).
    pub(crate) fn adventures_005(text: &str) -> bool {
        text.contains("Adventures") && text.contains("005")
    }

    /// demo-school ` \rThe\sNext\sDay\sAt\School...\0 0`.
    pub(crate) fn school(text: &str) -> bool {
        text.contains("School")
    }

    /// demo-open ` \rFriends\sForever?\0 0`.
    pub(crate) fn friends_open(text: &str) -> bool {
        text.contains("Friends")
    }

    /// philned `Phil and Ned's Excellent Space Adventure`.
    pub(crate) fn excellent_space(text: &str) -> bool {
        text.contains("Excellent Space")
    }
}

/// MEASURED per-play shadow color rows (w58; the w57-carve FINDINGS §7
/// what-if measured the golden's own shadow colors — the exitride/
/// `title_measured_onset` data-lane precedent). Keys are distinctive
/// substrings of the RAW payload (escapes intact — the same text
/// [`TitleCard::new`] receives; `contains` beats equality, the
/// `title_measured_onset` keying law — the predicates live ONCE in the
/// [`title_keys`] module, shared with player.rs's onset/clear rows):
/// - 005 `The\sAdventures\sof\s005` → (9,0,3),
/// - demo-school ` \rThe\sNext\sDay\sAt\School...\0 0` → (19,16,8),
/// - philned `Phil and Ned's Excellent Space Adventure` and demo-open
///   ` \rFriends\sForever?\0 0` measured black — the [`TITLE_SHADOW_RGB`]
///   default, no row.
/// The targets feed the skip-255 palette search
/// ([`TitleCard::set_palette_indices`]); they realize to entries 241
/// (8,0,3) / 231 (16,14,16) on the corpus palette (census:
/// target/w58-shadow/shadow_whatif.py).
fn title_measured_shadow_rgb(text: &str) -> Rgb {
    if title_keys::adventures_005(text) {
        return Rgb::new(9, 0, 3);
    }
    if title_keys::school(text) {
        return Rgb::new(19, 16, 8);
    }
    TITLE_SHADOW_RGB
}

/// Coverage byte threshold for the glyph blit. The caption lane passes
/// 128 to `FontAtlas::draw_text` (`Player::render`'s caption draw) — the title lane
/// MEASURES its own: the w56 offline sweep (stamp at thr×dx against the
/// golden band, the frozen 250×125 row metric) put 64/32 at a flat
/// optimum (6.31 @128 → 5.53 @64 on 005's tick-100 row; ink density
/// 3309 px vs the golden's 3378 — the harvest's majority-vote coverage
/// runs ~0.7 in stroke interiors, so 128 pinholes them; 32 only adds
/// AA skirt).
pub const TITLE_COVERAGE_THRESHOLD: u8 = 64;

/// Defensive wrap guard, canvas px: `STAGE_W - 48`, the caption lane's
/// overflow-margin law (`Player::render`'s caption wrap, `max_w`).
/// STAGE_W = 640 ([`crate::player::STAGE_W`]).
pub const TITLE_MAX_LINE_W: i32 = crate::player::STAGE_W as i32 - 48;

/// Measured center bias, canvas px: the census's ink centers sit LEFT of
/// the canvas midline (FINDINGS §2 "center-x 632–636 raw" = 316–320
/// canvas, mean ≈ 317.3 — the engine centers the ADVANCE width, whose
/// bearings push ink left). Clean-basis sweeps at thr 64 (no-card base
/// frames rebuilt from post-clear samples): 005's tick-100 row 6.55 →
/// 5.80 at dx −2; demo school 12.72 → 11.96 at dx −4 — the shared
/// optimum is −3.
pub const TITLE_CENTER_BIAS: i32 = -3;

// ---------------------------------------------------------------------------
// TitleAtlas — the caption-atlas binary format, re-parsed locally
// (crate::text::FontAtlas has no public from-bytes constructor and its
// fields are private; text.rs cannot be touched by this lane). The format
// rules below mirror text.rs:23-55 exactly.
// ---------------------------------------------------------------------------

pub struct TitleAtlas {
    glyphs: BTreeMap<char, TitleGlyph>,
}

pub struct TitleGlyph {
    pub w: i32,
    pub h: i32,
    /// Horizontal advance in 1/16 px. `None` for legacy atlases without the
    /// trailing table — falls back to `w << 4` (text.rs:16-22).
    pub adv_q4: Option<i32>,
    /// w*h coverage bytes (0-255), face-ink masks; the space entry is
    /// ink-less (w=h=0) and rides its table advance (ATLAS.md).
    pub data: Vec<u8>,
}

impl TitleGlyph {
    fn adv_q4(&self) -> i32 {
        self.adv_q4.unwrap_or(self.w << 4)
    }
}

impl TitleAtlas {
    /// Parse the caption-format atlas from bytes (format: `crate::text`
    /// module docs; rules mirror text.rs:23-55 verbatim):
    /// `u32 count LE` · `count × {u32 char, i32 w, i32 h, u32 offset}` ·
    /// blob of `w*h` coverage bytes per glyph at `hdr + offset` · optional
    /// trailing `count × i16 LE` adv_q4 table, present **iff** the bytes
    /// after the blob are exactly `count*2`, applied in header order
    /// (header order == char-ascending order, as text.rs assumes via its
    /// BTreeMap iteration). `char` truncates to the low byte exactly like
    /// text.rs:37 (`u32 … as u8 as char`) — the corpus glyph set is ASCII.
    pub fn parse(data: &[u8]) -> Result<TitleAtlas, String> {
        if data.len() < 4 {
            return Err("title-atlas truncated".into());
        }
        let count = u32::from_le_bytes([data[0], data[1], data[2], data[3]]) as usize;
        let mut glyphs = BTreeMap::new();
        let hdr = 4 + count * 16;
        let mut blob_end = hdr;
        for i in 0..count {
            let o = 4 + i * 16;
            let ch = u32::from_le_bytes([
                data[o],
                data[o + 1],
                data[o + 2],
                data[o + 3],
            ]) as u8 as char;
            let w = i32::from_le_bytes([
                data[o + 4],
                data[o + 5],
                data[o + 6],
                data[o + 7],
            ]);
            let h = i32::from_le_bytes([
                data[o + 8],
                data[o + 9],
                data[o + 10],
                data[o + 11],
            ]);
            let off =
                u32::from_le_bytes([data[o + 12], data[o + 13], data[o + 14], data[o + 15]])
                    as usize;
            // Negative w*h multiplies positive (w<0 AND h<0), which would
            // slip past the range check below and poison the `w << 4`
            // advance fallback — reject the box outright. Unreachable with
            // the frozen embedded asset, but this is a parser.
            if w < 0 || h < 0 {
                return Err(format!("glyph {ch}: negative box"));
            }
            let len = (w * h) as usize;
            if hdr + off + len > data.len() {
                return Err(format!("glyph {ch} out of range"));
            }
            blob_end = blob_end.max(hdr + off + len);
            glyphs.insert(
                ch,
                TitleGlyph { w, h, adv_q4: None, data: data[hdr + off..hdr + off + len].to_vec() },
            );
        }
        // Optional trailing advance table — text.rs:50-58's presence law.
        // One condition is the whole law: blob_end <= data.len() holds by
        // construction (the glyph loop's range check caps every
        // hdr+off+len), so the former `>=` conjunct was redundant.
        if count > 0 && data.len() - blob_end == count * 2 {
            for (i, (_ch, g)) in glyphs.iter_mut().enumerate() {
                let a =
                    i16::from_le_bytes([data[blob_end + i * 2], data[blob_end + i * 2 + 1]]);
                g.adv_q4 = Some(a as i32);
            }
        }
        Ok(TitleAtlas { glyphs })
    }

    /// The frozen artifact: `recomp/crates/hwh-host/assets/title-atlas.bin`
    /// (the harvested golden-card face atlas), embedded — the goldendiff
    /// gate flags are frozen, so embedding is the only byte-safe delivery.
    pub fn embedded() -> Result<TitleAtlas, String> {
        Self::parse(include_bytes!("../assets/title-atlas.bin"))
    }

    pub fn len(&self) -> usize {
        self.glyphs.len()
    }

    pub fn is_empty(&self) -> bool {
        self.glyphs.is_empty()
    }

    pub fn glyph(&self, ch: char) -> Option<&TitleGlyph> {
        self.glyphs.get(&ch)
    }

    /// Width of `text` when drawn: Σ adv_q4 rounded from the 1/16 px pen —
    /// the `FontAtlas::text_width` law (text.rs:92-101); a missing glyph
    /// contributes the same 4-px space gap (text.rs:82-84). The corpus atlas
    /// carries all 40 corpus glyphs incl. an ink-less space entry with its
    /// measured advance (FINDINGS §3 census `glyph_coverage`; ATLAS.md), so
    /// the fallback never fires on corpus cards.
    pub fn line_width(&self, text: &str) -> i32 {
        let mut pen: i32 = 0;
        for ch in text.chars() {
            pen += self.glyph(ch).map(|g| g.adv_q4()).unwrap_or(4 << 4);
        }
        (pen + 8) >> 4
    }

    /// The line's INK extent in whole px — the rounded pen of the LAST
    /// inked glyph plus that glyph's bitmap width (the bearing past the
    /// final ink column is excluded). The census's placement law is
    /// measured on INK BOXES ("center-x 632–636 raw on every card" =
    /// 316–320 canvas, FINDINGS §2 "Horizontal"); centering on the
    /// advance sum sits right of that by the last glyph's right side
    /// bearing (the w56 A/B measured every corpus card ~2.5 px right of
    /// its golden ink box; the offline sweep's dx −2 optimum is exactly
    /// this term).
    pub fn line_ink_width(&self, text: &str) -> i32 {
        let mut pen: i32 = 0;
        let mut ink: i32 = 0;
        for ch in text.chars() {
            match self.glyph(ch) {
                Some(g) => {
                    ink = ((pen + 8) >> 4) + g.w;
                    pen += g.adv_q4();
                }
                None => pen += 4 << 4,
            }
        }
        ink
    }

    /// One text line, pen-advanced glyph stamps (the `draw_text` law,
    /// text.rs:74-90): the pen accumulates in 1/16 px, each glyph blits at
    /// the rounded pen `(pen + 8) >> 4`, coverage > [`TITLE_COVERAGE_THRESHOLD`]
    /// writes `color_idx`.
    fn draw_line(&self, frame: &mut Frame, x: i32, y: i32, text: &str, color_idx: u8) {
        let mut pen: i32 = 0;
        for ch in text.chars() {
            match self.glyph(ch) {
                Some(g) => {
                    self.draw_glyph(frame, g, x + ((pen + 8) >> 4), y, color_idx);
                    pen += g.adv_q4();
                }
                None => pen += 4 << 4,
            }
        }
    }

    fn draw_glyph(&self, frame: &mut Frame, g: &TitleGlyph, x: i32, y: i32, color_idx: u8) {
        for gy in 0..g.h {
            for gx in 0..g.w {
                let cov = g.data[(gy * g.w + gx) as usize];
                if cov > TITLE_COVERAGE_THRESHOLD {
                    frame.set(x + gx, y + gy, color_idx);
                }
            }
        }
    }
}

// ---------------------------------------------------------------------------
// TitleCard — one card's lines + resolved ink indices.
// ---------------------------------------------------------------------------

pub struct TitleCard {
    lines: Vec<String>,
    /// The final rendered lines — the defensive wrap expanded — computed
    /// ONCE at [`TitleCard::set_palette_indices`] (the finalize step) and
    /// only read per [`TitleCard::stamp`] (stamp runs every frame while a
    /// card is up, so it must not re-clone the lines). The corpus never
    /// wraps (widest authored line 396 px vs the [`TITLE_MAX_LINE_W`] 592
    /// guard), so the computed-once lines are the rendered lines.
    layout: Vec<String>,
    face_idx: u8,
    shadow_idx: u8,
    /// This card's shadow target (the [`title_measured_shadow_rgb`] row or
    /// the [`TITLE_SHADOW_RGB`] default), captured from the raw payload at
    /// [`TitleCard::new`] and consumed by [`TitleCard::set_palette_indices`].
    shadow_rgb: Rgb,
}

impl TitleCard {
    /// Apply the corpus text law to a raw script payload (FINDINGS §1/§2;
    /// escapes are literal backslash sequences in the script bytes —
    /// parse.rs:537-556 captures `post` verbatim and its `unescape`
    /// (parse.rs:57-61) defines `\s` → space, `\0` → removed):
    /// - the `\0` terminator (escape or bare NUL) and everything after it is
    ///   dropped (` \rFriends\sForever?\0 0` → head ` \rFriends\sForever?`),
    /// - framing whitespace of the payload is trimmed (interior spaces are
    ///   ink — never trimmed),
    /// - a LEADING `\r` = ONE blank first line (demo's two cards sit at ink
    ///   top 218 raw = one pitch below the 172 band while every card without
    ///   it sits at 172-173; FINDINGS §2 "the leading `\r` escape = one
    ///   blank first line"),
    /// - an EMBEDDED `\r` = a line break (philned's authored two-line split
    ///   rides this; FINDINGS §2 "carried as data (two lines)"),
    /// - `\s` = space.
    /// Both the literal two-char escapes and bare control chars are honored.
    pub fn new(text: &str) -> TitleCard {
        let head = text.split("\\0").next().unwrap_or(text);
        let head = head.split('\0').next().unwrap_or(head);
        let head = head.trim();
        let mut lines: Vec<String> = vec![String::new()];
        let mut chars = head.chars().peekable();
        while let Some(c) = chars.next() {
            match c {
                '\\' => match chars.next() {
                    Some('r') => lines.push(String::new()),
                    Some('s') => lines.last_mut().unwrap().push(' '),
                    Some('0') => {} // stray terminator escape: dropped
                    Some(other) => {
                        lines.last_mut().unwrap().push('\\');
                        lines.last_mut().unwrap().push(other);
                    }
                    None => lines.last_mut().unwrap().push('\\'),
                },
                '\r' => lines.push(String::new()),
                other => lines.last_mut().unwrap().push(other),
            }
        }
        TitleCard {
            lines,
            layout: Vec::new(),
            face_idx: 0,
            shadow_idx: 0,
            shadow_rgb: title_measured_shadow_rgb(text),
        }
    }

    pub fn lines(&self) -> &[String] {
        &self.lines
    }

    /// Resolve both ink indices against the scene palette — the caption
    /// lane's mechanism (resolved once in `Player::new`, the
    /// `caption_color` search),
    /// weighted law |dr|·2 + |dg|·3 + |db|, first entry wins ties. The face
    /// uses the plain law; the SHADOW uses this card's measured target
    /// ([`Self::shadow_rgb`]) with the text layer's transparent index
    /// excluded (the w58 collision — see
    /// [`nearest_palette_weighted_excluding`]). This is the card's FINALIZE
    /// step: it also computes the wrapped [`Self::layout`] once, so the
    /// per-frame stamp only reads it. Must be called before
    /// [`TitleCard::stamp`]; the default 0 would paint palette entry 0 and
    /// an empty layout draws nothing.
    pub fn set_palette_indices(&mut self, pal: &Palette256, atlas: &TitleAtlas) {
        self.face_idx = nearest_palette_weighted(pal, TITLE_FACE_RGB);
        self.shadow_idx = nearest_palette_weighted_excluding(
            pal,
            self.shadow_rgb,
            TEXT_LAYER_TRANSPARENT_IDX,
        );
        self.layout = self.layout(atlas);
    }

    pub fn face_idx(&self) -> u8 {
        self.face_idx
    }

    pub fn shadow_idx(&self) -> u8 {
        self.shadow_idx
    }

    /// Stamp the card onto the stage canvas: per rendered line, the shadow
    /// pass at (x+dx, y+dy) then the face pass at (x, y) — face wins where
    /// they overlap (the two-pass order). Placement: ink-top block anchor
    /// [`TITLE_TOP_Y`] with the harvest band's [`TITLE_BAND_PAD_UP`]
    /// headroom (bitmap top = 88−5 = 83 canvas), pitch [`TITLE_PITCH`] (a
    /// blank line — the leading `\r` law — consumes its pitch and draws
    /// nothing), x = centered on the line's INK extent
    /// ([`TitleAtlas::line_ink_width`] — the census measures the placement
    /// law on ink boxes, FINDINGS §2 "Horizontal: centered on the stage
    /// canvas"; the advance-sum center ran ~2.5 px right on every corpus
    /// card in the w56 A/B). Lines wider than [`TITLE_MAX_LINE_W`] hit
    /// the documented defensive wrap (never on corpus data) — expanded
    /// once at [`Self::set_palette_indices`], so this per-frame path
    /// allocates nothing.
    pub fn stamp(&self, atlas: &TitleAtlas, frame: &mut Frame) {
        for (i, line) in self.layout.iter().enumerate() {
            if line.is_empty() {
                continue;
            }
            let y = TITLE_TOP_Y - TITLE_BAND_PAD_UP + i as i32 * TITLE_PITCH;
            let w = atlas.line_ink_width(line);
            let x = (crate::player::STAGE_W as i32 - w) / 2 + TITLE_CENTER_BIAS;
            let (dx, dy) = TITLE_SHADOW_OFFSET;
            atlas.draw_line(frame, x + dx, y + dy, line, self.shadow_idx);
            atlas.draw_line(frame, x, y, line, self.face_idx);
        }
    }

    /// Final rendered lines: the card's lines with the defensive wrap
    /// expanded. A line over [`TITLE_MAX_LINE_W`] is greedy-wrapped at
    /// spaces (a word longer than the guard is kept whole and overflows —
    /// never splitting ink). Corpus data never reaches here: every corpus
    /// line fits (widest = philned L1 at 396 canvas px, FINDINGS §2).
    /// Called once, from [`Self::set_palette_indices`] — never per frame.
    fn layout(&self, atlas: &TitleAtlas) -> Vec<String> {
        let mut out = Vec::with_capacity(self.lines.len());
        for line in &self.lines {
            if atlas.line_width(line) <= TITLE_MAX_LINE_W {
                out.push(line.clone());
                continue;
            }
            let mut cur = String::new();
            for word in line.split(' ') {
                let cand_w = if cur.is_empty() {
                    atlas.line_width(word)
                } else {
                    atlas.line_width(&cur) + atlas.line_width(" ") + atlas.line_width(word)
                };
                if !cur.is_empty() && cand_w > TITLE_MAX_LINE_W {
                    out.push(std::mem::take(&mut cur));
                }
                if !cur.is_empty() {
                    cur.push(' ');
                }
                cur.push_str(word);
            }
            out.push(cur);
        }
        out
    }
}

/// Nearest palette entry to `target` by the caption family's weighted
/// distance |dr|·2 + |dg|·3 + |db| — the `caption_color` search law
/// in `Player::new` (first entry wins ties via strict `<`). For a
/// black-class target this is exactly the `black_idx` luminance search
/// in `Player::new` (r·2 + g·3 + b, minimized) — which is WHY the plain
/// law cannot serve the title shadow (see below). The face target still
/// routes here.
pub fn nearest_palette_weighted(pal: &Palette256, target: Rgb) -> u8 {
    nearest_weighted(pal, target, None)
}

/// [`nearest_palette_weighted`] with one index EXCLUDED — the title
/// shadow's resolution law, and the w58 fix.
///
/// THE COLLISION, proven (w57-carve FINDINGS §7/§3.1 + this census):
/// 1. The two-pass stamp writes into the TEXT LAYER buffer
///    (player.rs:2612 `card.stamp(atlas, &mut self.layers.text.buffer)`).
///    All three layer buffers are filled with 255 at construction
///    (player.rs:1432 `SceneLayers::new(STAGE_W, STAGE_H, 255)`) and
///    refilled with 255 every frame (player.rs:1914-1916).
/// 2. The composite (`SceneLayers::flatten_into`, layers.rs) blits the text
///    layer LAST through `Frame::blit_frame`, which SKIPS 255 (framebuf.rs:
///    "Blit raw index rows (skip 255)") — a text-layer pixel of 255 lets
///    the actor/background layers show through (layers.rs flatten test).
/// 3. The realized palette (MAIN.RF `clut 999` through `palette::realize`)
///    has pal[0] = (255,255,255) WHITE and pal[255] = (0,0,0) BLACK — entry
///    255 is the engine's sprite-outline slot (im08.rs:27-29: "pixel index 0
///    maps to realized palette slot 255 (black)"; the palette.rs header:
///    "0→black, 255→white/black" names the SPRITE-index convention, the
///    realized SLOT 255 is the black outline).
/// 4. So the plain weighted law on any black-class shadow target resolves
///    EXACTLY to index 255 (d = 0, unique — the runner-up is 241 (8,0,3) at
///    d = 19; census over the realized clut: target/w58-shadow/
///    shadow_whatif.py): shadow_idx == the text layer's transparent index.
///    Every shadow pixel stamps 255 and dies at the composite — the
///    measured face-only render (philned: zero dark-ink px over busy actor
///    art; 005: the diff spares art px like (190,136,71), FINDINGS §3.1),
///    which the face-only stamp sim reproduces at Δ = 0.0000 (FINDINGS §2).
/// 5. The fix is the minimal seam change: skip the transparent index in the
///    shadow's search. Shadow ink lands on the nearest REAL entry instead —
///    241 (8,0,3) for the black targets, 231 (16,14,16) for school — and
///    renders. Offline validation of the fixed composite (exact sips chain,
///    slide-min, shadow_whatif.py): 005 5.5161→5.4213, philned
///    6.4257→6.3928, demo-open 4.7608→4.6293, school 4.2237→4.2019 — every
///    play improves, zero regressed rows. The face resolution is unchanged
///    (216,222,87 → 53 (217,231,65) with or without the exclusion).
pub fn nearest_palette_weighted_excluding(pal: &Palette256, target: Rgb, skip: u8) -> u8 {
    nearest_weighted(pal, target, Some(skip))
}

/// The shared weighted scan behind both laws above: |dr|·2 + |dg|·3 + |db|
/// over the palette, first entry wins ties via strict `<`, with one index
/// optionally EXCLUDED (`skip == Some(i)` — the title shadow's skip of the
/// text layer's transparent index; `None` scans every entry).
fn nearest_weighted(pal: &Palette256, target: Rgb, skip: Option<u8>) -> u8 {
    let mut best = if skip == Some(0) { 1 } else { 0 };
    let mut best_d = i32::MAX;
    for (i, c) in pal.iter().enumerate() {
        if skip == Some(i as u8) {
            continue;
        }
        let d = (c.r as i32 - target.r as i32).abs() * 2
            + (c.g as i32 - target.g as i32).abs() * 3
            + (c.b as i32 - target.b as i32).abs();
        if d < best_d {
            best_d = d;
            best = i as u8;
        }
    }
    best
}

// ---------------------------------------------------------------------------
// Tests — synthetic 2-glyph atlas (the real assets/title-atlas.bin belongs
// to the harvest lane; every law here is format/placement, independent of
// the harvested ink). The synthetic band has NO pad headroom of its own —
// tests assert BITMAP positions (ink top = TITLE_TOP_Y − TITLE_BAND_PAD_UP
// = 83), which is exactly what the harvest's padded bands render.
// ---------------------------------------------------------------------------

#[cfg(test)]
mod tests {
    use super::*;

    /// 'A': 4×5 all-coverage(255), adv_q4 = 32 (2.0 px) — 5 tall so the
    /// (3,4) shadow offset still produces a 1-px overlap row for the
    /// face-wins assertion.
    /// 'B': 2×1 all-coverage(255), adv_q4 = 40 (2.5 px — exercises the
    /// q4 pen rounding).
    fn atlas_bytes() -> Vec<u8> {
        let mut b = Vec::new();
        b.extend_from_slice(&2u32.to_le_bytes()); // count
        for (ch, w, h, off) in [('A', 4, 5, 0u32), ('B', 2, 1, 20u32)] {
            b.extend_from_slice(&(ch as u32).to_le_bytes());
            b.extend_from_slice(&(w as i32).to_le_bytes());
            b.extend_from_slice(&(h as i32).to_le_bytes());
            b.extend_from_slice(&off.to_le_bytes());
        }
        b.extend_from_slice(&[255u8; 20]); // 'A' blob
        b.extend_from_slice(&[255u8, 255]); // 'B' blob
        b.extend_from_slice(&32i16.to_le_bytes()); // adv table, header order
        b.extend_from_slice(&40i16.to_le_bytes());
        b
    }

    fn atlas() -> TitleAtlas {
        TitleAtlas::parse(&atlas_bytes()).unwrap()
    }

    fn frame() -> Frame {
        Frame::new(crate::player::STAGE_W, 300, 255)
    }

    /// A flat filler palette. [`TitleCard::set_palette_indices`] is the
    /// mandatory finalize step before [`TitleCard::stamp`] (it computes the
    /// wrapped layout); these tests pin the ink indices directly afterwards.
    fn flat_pal() -> [Rgb; 256] {
        [Rgb::new(128, 128, 128); 256]
    }

    /// Bitmap top of line 0 (ink top 88 − band pad 5).
    const TOP: i32 = TITLE_TOP_Y - TITLE_BAND_PAD_UP;

    #[test]
    fn parse_roundtrip_with_adv_table() {
        let a = atlas();
        assert_eq!(a.len(), 2);
        let g = a.glyph('A').unwrap();
        assert_eq!((g.w, g.h), (4, 5));
        assert_eq!(g.adv_q4, Some(32));
        assert_eq!(g.data, vec![255u8; 20]);
        let g = a.glyph('B').unwrap();
        assert_eq!((g.w, g.h), (2, 1));
        assert_eq!(g.adv_q4, Some(40));
        assert!(a.glyph('Z').is_none());
    }

    #[test]
    fn parse_legacy_without_adv_table_falls_back_to_w() {
        let mut b = atlas_bytes();
        let n = b.len();
        b.truncate(n - 4); // drop the 2×i16 table → legacy bin
        let a = TitleAtlas::parse(&b).unwrap();
        assert_eq!(a.glyph('A').unwrap().adv_q4, None);
        // fallback adv = w<<4: 'A' → 64 q4 = 4 px
        assert_eq!(a.line_width("A"), 4);
    }

    #[test]
    fn parse_rejects_truncated_blob() {
        let mut b = atlas_bytes();
        b.truncate(b.len() - 10);
        assert!(TitleAtlas::parse(&b).is_err());
        assert!(TitleAtlas::parse(&[0, 0]).is_err());
    }

    #[test]
    fn new_law_terminator_space_and_breaks() {
        // demo record 2: ` \rFriends\sForever?\0 0` post payload
        let c = TitleCard::new(" \\rFriends\\sForever?\\0 0");
        assert_eq!(c.lines(), ["", "Friends Forever?"]);
        // bioclass: ` Biology\sClass\0 0`
        let c = TitleCard::new(" Biology\\sClass\\0 0");
        assert_eq!(c.lines(), ["Biology Class"]);
        // embedded \r = break
        assert_eq!(TitleCard::new("Phil and Ned's Excellent Space\\rAdventure").lines(),
            ["Phil and Ned's Excellent Space", "Adventure"]);
        // bare control chars honored too
        assert_eq!(TitleCard::new("a\rb").lines(), ["a", "b"]);
        // no escapes: single line
        assert_eq!(TitleCard::new("THE END").lines(), ["THE END"]);
    }

    #[test]
    fn q4_pen_rounding_positions_glyphs() {
        // "AB": 'A' at pen 0 → x+0; pen 32 → 'B' at (32+8)>>4 = 2 → x+2.
        // INK extent = B's pen 2 + B.w 2 = 4 → x0 = (640−4)/2 − 3 = 315
        // (advance sum 5 stays the wrap metric's, not the centering's).
        let a = atlas();
        assert_eq!(a.line_width("AB"), 5);
        assert_eq!(a.line_ink_width("AB"), 4);
        let mut f = frame();
        let mut c = TitleCard::new("AB");
        c.set_palette_indices(&flat_pal(), &a);
        c.face_idx = 1;
        c.shadow_idx = 2;
        c.stamp(&a, &mut f);
        let px = |x: i32, y: i32| f.pixels[(y * f.width as i32 + x) as usize];
        // 'A' (4 wide) face at x 315..318, y TOP..TOP+4
        assert_eq!(px(315, TOP), 1);
        assert_eq!(px(318, TOP + 4), 1);
        // 'B' face at x 315+2=317..318, y TOP (2 wide, 1 tall) — overlaps
        // A's box; both face idx.
        assert_eq!(px(317, TOP), 1);
        assert_eq!(px(318, TOP), 1);
        // pen check: B's left column is exactly 2 px right of A's
        // (q4 40/16 = 2.5 → rounded 2, not 3).
        // shadow band starts (3,4) down-right: 'A' shadow x 318..321, y TOP+4..
        assert_eq!(px(319, TOP + 4), 2, "shadow-only pixel right of the face ink");
    }

    #[test]
    fn two_pass_shadow_offset_and_face_wins_overlap() {
        let a = atlas();
        let mut f = frame();
        let mut c = TitleCard::new("A"); // ink 4 → x = (640−4)/2 − 3 = 315
        c.set_palette_indices(&flat_pal(), &a);
        c.face_idx = 1;
        c.shadow_idx = 2;
        c.stamp(&a, &mut f);
        let px = |x: i32, y: i32| f.pixels[(y * f.width as i32 + x) as usize];
        // face box x 315..318, y TOP..TOP+4; shadow box x 318..321, TOP+4..
        assert_eq!(px(315, TOP), 1);
        assert_eq!(px(318, TOP + 4), 1, "overlap cell must be face (face pass is second)");
        assert_eq!(px(318, TOP + 2), 1, "face-only above the overlap");
        assert_eq!(px(319, TOP + 4), 2, "shadow-only right of face");
        assert_eq!(px(318, TOP + 5), 2, "shadow-only below face");
        assert_eq!(px(321, TOP + 8), 2, "shadow bottom-right corner");
        assert_eq!(px(322, TOP + 8), 255, "nothing right of the shadow");
    }

    #[test]
    fn centered_x_math() {
        let a = atlas();
        let mut f = frame();
        let mut c = TitleCard::new("B"); // ink 2 → x = (640−2)/2 − 3 = 316
        c.set_palette_indices(&flat_pal(), &a);
        c.face_idx = 1;
        c.shadow_idx = 2;
        c.stamp(&a, &mut f);
        let px = |x: i32, y: i32| f.pixels[(y * f.width as i32 + x) as usize];
        assert_eq!(px(316, TOP), 1, "left ink col at (640-2)/2 - 3");
        assert_eq!(px(317, TOP), 1);
        assert_eq!(px(315, TOP), 255, "one left of the centered block");
        // shadow shifted (3,4)
        assert_eq!(px(319, TOP + 4), 2);
    }

    #[test]
    fn blank_line_consumes_pitch_and_draws_nothing() {
        let a = atlas();
        let mut f = frame();
        let mut c = TitleCard::new(" \\rB"); // lines ["", "B"] — the demo law
        c.set_palette_indices(&flat_pal(), &a);
        c.face_idx = 1;
        c.shadow_idx = 2;
        c.stamp(&a, &mut f);
        let px = |x: i32, y: i32| f.pixels[(y * f.width as i32 + x) as usize];
        // nothing in the first line's band (rows TOP..TOP+1 at the B columns)
        for y in TOP..TOP + 2 {
            assert_eq!(px(316, y), 255, "row {y} must be blank");
        }
        // second line one pitch down ("B" ink 2 wide → x = 316)
        assert_eq!(px(316, TOP + TITLE_PITCH), 1);
        assert_eq!(px(319, TOP + TITLE_PITCH + 4), 2);
        // (documented residual: golden demo ink top raw 218 → canvas 134;
        // the blank-line-at-pitch law puts the line-top at 133, ink 218 =
        // 133+1 — the same ±1 cap noise as the 172/173 spread, FINDINGS §2.)
    }

    #[test]
    fn pitch_stacks_rendered_lines() {
        let a = atlas();
        let mut f = frame();
        let mut c = TitleCard::new("B\\rB");
        c.set_palette_indices(&flat_pal(), &a);
        c.face_idx = 1;
        c.shadow_idx = 2;
        c.stamp(&a, &mut f);
        let px = |x: i32, y: i32| f.pixels[(y * f.width as i32 + x) as usize];
        assert_eq!(px(316, TOP), 1);
        assert_eq!(px(316, TOP + TITLE_PITCH), 1, "line 2 at top + one pitch");
        assert_eq!(px(316, TOP + 2 * TITLE_PITCH), 255, "no third line");
    }

    #[test]
    fn defensive_wrap_fires_only_past_the_guard() {
        let a = atlas();
        // 350 "A " words: width 350·2 + 349·4 = 2096 > 592 → wraps. Greedy
        // fit: 6k−4 ≤ 592 → 99 words (590 px) per full line → 99+99+99+53.
        let line: String = std::iter::repeat("A ").take(350).collect();
        let mut f = frame();
        let mut c = TitleCard::new(line.trim_end());
        c.set_palette_indices(&flat_pal(), &a);
        c.face_idx = 1;
        c.shadow_idx = 2;
        c.stamp(&a, &mut f);
        let px = |x: i32, y: i32| f.pixels[(y * f.width as i32 + x) as usize];
        for (i, off) in [0, 1, 2, 3].iter().enumerate() {
            assert_eq!(px(316, TOP + off * TITLE_PITCH), 1, "wrapped line {i}");
        }
        assert_eq!(px(316, TOP + 4 * TITLE_PITCH), 255, "no fifth line");
        // a single over-long WORD is kept whole (no mid-word break): 400 A's
        // = 800 px on one overflowing line.
        let mut f2 = frame();
        let word: String = std::iter::repeat('A').take(400).collect();
        let mut c2 = TitleCard::new(&word);
        c2.set_palette_indices(&flat_pal(), &a);
        c2.face_idx = 1;
        c2.shadow_idx = 2;
        c2.stamp(&a, &mut f2);
        let px2 = |x: i32, y: i32| f2.pixels[(y * f2.width as i32 + x) as usize];
        assert_eq!(px2(319, TOP), 1, "unbreakable word stays on line 1");
        assert_eq!(px2(319, TOP + TITLE_PITCH), 255, "no wrap of a spaceless line");
    }

    #[test]
    fn palette_resolution_weighted_law() {
        // background entries far from both targets (default Rgb is black,
        // which would win the shadow search at index 0)
        let mut pal = [Rgb::new(128, 128, 128); 256];
        pal[3] = Rgb::new(5, 5, 5);
        pal[9] = Rgb::new(0, 0, 0);
        pal[7] = Rgb::new(216, 222, 87);
        pal[8] = Rgb::new(210, 220, 90); // close but farther under 2/3/1 weights
        assert_eq!(nearest_palette_weighted(&pal, TITLE_FACE_RGB), 7);
        // shadow: exact black at 9 beats the near-black at 3
        assert_eq!(nearest_palette_weighted(&pal, TITLE_SHADOW_RGB), 9);
        // tie → first (lower index) wins, the caption law's strict <
        let mut tie = [Rgb::new(128, 128, 128); 256];
        tie[10] = Rgb::new(1, 0, 0);
        tie[11] = Rgb::new(0, 0, 2); // |dr|·2 = 2 and |db| = 2 — a real tie
        assert_eq!(nearest_palette_weighted(&tie, Rgb::new(0, 0, 0)), 10);
        // end-to-end: set_palette_indices stores both (the atlas argument
        // only feeds the layout computation this test doesn't assert on)
        let mut c = TitleCard::new("A");
        c.set_palette_indices(&pal, &atlas());
        assert_eq!(c.face_idx(), 7);
        assert_eq!(c.shadow_idx(), 9);
    }

    #[test]
    fn shadow_resolution_never_returns_the_text_layers_transparent_index() {
        // The realized palette's near-black neighborhood (census over MAIN.RF
        // clut 999 realized — target/w58-shadow/shadow_whatif.py): pal[0] is
        // WHITE, pal[255] is the sprite-outline BLACK slot, and the nearest
        // REAL entries under the weighted law are 241 (8,0,3) d=19,
        // 234 (16,0,0) d=32, 22 (0,8,8) d=32 (first wins that tie).
        let mut pal = [Rgb::new(128, 128, 128); 256];
        pal[0] = Rgb::new(255, 255, 255);
        pal[255] = Rgb::new(0, 0, 0);
        pal[241] = Rgb::new(8, 0, 3);
        pal[234] = Rgb::new(16, 0, 0);
        pal[22] = Rgb::new(0, 8, 8);
        pal[231] = Rgb::new(16, 14, 16);
        pal[53] = Rgb::new(217, 231, 65);
        // the plain caption law DOES resolve black to 255 — the collision
        // this lane fixes (kept here as the documented regression tripwire)
        assert_eq!(nearest_palette_weighted(&pal, TITLE_SHADOW_RGB), 255);
        // the fix: the shadow search skips the transparent index
        assert_eq!(
            nearest_palette_weighted_excluding(
                &pal,
                TITLE_SHADOW_RGB,
                TEXT_LAYER_TRANSPARENT_IDX
            ),
            241
        );
        // 255 is skipped even when it TIES the best real entry
        let mut tie = [Rgb::new(5, 5, 5); 256];
        tie[255] = Rgb::new(4, 5, 5);
        assert_eq!(
            nearest_palette_weighted_excluding(&tie, Rgb::new(0, 0, 0), 255),
            0
        );
        // face is unchanged by the exclusion (217,231,65 → 53 either way)
        assert_eq!(nearest_palette_weighted(&pal, TITLE_FACE_RGB), 53);
        assert_eq!(
            nearest_palette_weighted_excluding(&pal, TITLE_FACE_RGB, 255),
            53
        );
        // end-to-end: set_palette_indices stores a renderable shadow index
        let mut c = TitleCard::new(" \\rFriends\\sForever?\\0 0");
        c.set_palette_indices(&pal, &atlas());
        assert_eq!(c.face_idx(), 53);
        assert_eq!(c.shadow_idx(), 241);
        assert_ne!(c.shadow_idx(), TEXT_LAYER_TRANSPARENT_IDX);
        // the school row resolves to its own entry, not the black one
        let mut s = TitleCard::new(" \\rThe\\sNext\\sDay\\sAt\\School...\\0 0");
        s.set_palette_indices(&pal, &atlas());
        assert_eq!(s.shadow_idx(), 231);
    }

    #[test]
    fn shadow_rows_key_the_golden_colors() {
        // the w58 data rows (the exitride precedent): distinctive substrings
        // of the RAW payload — the same text TitleCard::new receives
        assert_eq!(
            title_measured_shadow_rgb("The\\sAdventures\\sof\\s005"),
            Rgb::new(9, 0, 3)
        );
        assert_eq!(
            title_measured_shadow_rgb(" \\rThe\\sNext\\sDay\\sAt\\School...\\0 0"),
            Rgb::new(19, 16, 8)
        );
        // philned + demo-open goldens measured black — the default, no row
        assert_eq!(
            title_measured_shadow_rgb("Phil and Ned's Excellent Space Adventure"),
            TITLE_SHADOW_RGB
        );
        assert_eq!(
            title_measured_shadow_rgb(" \\rFriends\\sForever?\\0 0"),
            TITLE_SHADOW_RGB
        );
        // an unrelated payload never keys a row
        assert_eq!(title_measured_shadow_rgb("Biology\\sClass"), TITLE_SHADOW_RGB);
        // new() carries the row into the card
        let c = TitleCard::new("The\\sAdventures\\sof\\s005\\0 0");
        assert_eq!(c.shadow_rgb, Rgb::new(9, 0, 3));
        let c = TitleCard::new(" \\rFriends\\sForever?\\0 0");
        assert_eq!(c.shadow_rgb, TITLE_SHADOW_RGB);
    }

    #[test]
    fn embedded_atlas_parses() {
        // The LANDED harvest asset (w56): assets/title-atlas.bin, exactly
        // the 40-glyph corpus charset below + an ink-less space entry
        // (ATLAS.md). This is the only runtime tripwire on the embedded
        // bytes — it must trip loudly, not tolerate a truncated atlas.
        let a = TitleAtlas::embedded().expect("embedded title atlas parses");
        assert_eq!(
            a.len(),
            40,
            "embedded atlas carries {} glyphs, expected the 40-glyph corpus set (ATLAS.md)",
            a.len()
        );
        for ch in " ',.05?ABCDEFHIJNOPSTacdefghilnoprstuvxy".chars() {
            let g = a
                .glyph(ch)
                .unwrap_or_else(|| panic!("corpus glyph {ch:?} missing from the embedded atlas"));
            // the space entry is deliberately ink-less (w=h=0, ATLAS.md)
            if ch != ' ' {
                assert!(g.w > 0 && g.h > 0, "glyph {ch:?} has empty box");
            }
        }
    }
}
