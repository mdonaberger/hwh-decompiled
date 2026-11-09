//! font.bin decoder gates (ticket 003, readout 002 §2): the frozen format —
//! `[count u32][count × (code,w,h,off) u32][coverage 0/255, 15-row band,
//! offsets chained][count × i16 adv, 1/16 px]` — pinned against the frozen
//! oracle input, plus the decoder's refusal laws.

mod common;

use hwh_assets::glyph_atlas::GlyphAtlas;

const FONT_BIN: &str = "golden/macos9/sessions/original-bioclass/font/font.bin";
/// The WAVE-2 caption atlas (the owner's face) — what
/// `Assets::font_atlas` loads; the frozen TNR-14 file above stays an
/// untouched oracle input beside it.
const COMIC_BIN: &str = "golden/macos9/sessions/original-bioclass/font/font-comicsans-10px.bin";

fn frozen() -> Vec<u8> {
    std::fs::read(common::repo_root().join(FONT_BIN)).expect("font.bin is a frozen oracle input")
}

fn comic() -> Vec<u8> {
    std::fs::read(common::repo_root().join(COMIC_BIN))
        .expect("the comic caption atlas is committed data")
}

/// The WAVE-2 atlas gates (gen_comicsans_atlas.py — the ticket-031 PIL
/// recipe on `fonts/comic-sans-10px.otf` at size 10, threshold >100→255):
/// the format law holds, full ASCII 32..=126, the 15-row band with the
/// baseline at row 10, and the pinned hmtx advances. sha256
/// a8ba4ff2d34b78b943211bd983c336328fbee8004d1980527c86747c4bf4dc4a.
#[test]
fn comic_atlas_decodes_to_95_band_glyphs_with_carried_advances() {
    let atlas = GlyphAtlas::decode(&comic()).expect("the comic file satisfies the format law");
    assert_eq!(atlas.count(), 95, "full ASCII 32..=126");
    for (i, g) in atlas.glyphs().iter().enumerate() {
        assert_eq!(g.code as usize, 32 + i, "codes ascend from space");
        assert_eq!(g.height, 15, "the 15-row caption band (rows 312..326)");
    }
    assert_eq!(atlas.glyphs()[0].code, b' ');
    assert_eq!(atlas.glyphs()[94].code, b'~');
    // The band geometry (the generator's report): caps top = band row 3,
    // baseline row 10 (baseline-anchored letters ink through row 9),
    // descenders stop at band row 12 — nothing leaves the band.
    let cap_rows: Vec<u32> = atlas
        .glyphs()
        .iter()
        .filter(|g| g.code.is_ascii_uppercase())
        .filter_map(|g| (0..g.height).find(|&row| (0..g.width).any(|col| g.bit(col, row))))
        .collect();
    assert_eq!(cap_rows.iter().min().copied(), Some(3), "comic caps top = band row 3 (screen 315)");
    // Baseline law: every baseline letter (n, o, p…) bottoms at row 9 or
    // past it; nothing inks past row 12.
    let n = atlas.glyph(b'n').expect("n");
    let n_bottom = (0..n.height).rev().find(|&row| (0..n.width).any(|col| n.bit(col, row)));
    assert_eq!(n_bottom, Some(9), "'n' bottoms on the baseline row 10's row 9");
    for g in atlas.glyphs() {
        let bottom = (0..g.height)
            .rev()
            .find(|&row| (0..g.width).any(|col| g.bit(col, row)));
        assert!(bottom.unwrap_or(0) <= 12, "code {}: descender past band row 12", g.code);
    }
    // Space: the ticket-031 4px all-zero box; the advance carries 3.31 px.
    let sp = atlas.glyph(b' ').expect("space");
    assert_eq!((sp.width, sp.height), (4, 15));
    assert_eq!(sp.ink_pixels(), 0, "the space box carries no ink");
    assert_eq!(atlas.advance_16(b' '), 53);
    // Pinned hmtx advances (the draw law) + binary coverage sanity.
    assert_eq!(atlas.advance_16(b'A'), 107);
    assert_eq!(atlas.advance_16(b'F'), 85);
    assert_eq!(atlas.advance_16(b'W'), 160, "the widest cap, 10.0 px");
    assert_eq!(atlas.advance_16(b'i'), 43);
    let bytes = comic();
    let total_cov: usize = atlas
        .glyphs()
        .iter()
        .map(|g| (g.width * g.height) as usize)
        .sum();
    assert_eq!(
        bytes.len(),
        4 + 95 * 16 + total_cov + 95 * 2,
        "the tail holds exactly 95 i16 advances (95 glyphs → 7609 B)"
    );
}

/// The caption-face law (FONT-LAW.md §5 v4, owner 2026-11-07: "something
/// like Garamond or Times"): Times New Roman 14, embedded as
/// font-times14.bin — NOT the frozen font.bin, whose glyph bits are a
/// casual single-story face despite the filename.
#[test]
fn font_atlas_loads_the_serif_caption_face() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let atlas = assets.font_atlas().expect("the caption atlas loads");
    assert_eq!(atlas.glyph(b'A').unwrap().width, 10, "the Times-14 face");
    // The atlas tail == the natural pen law (tnr14_adv), so pen and
    // atlas can never disagree.
    for code in b"AToday sdrg 89" {
        assert_eq!(
            atlas.advance_16(*code),
            hwh_assets::tnr14_adv::advance_16(*code),
            "{:?}: atlas advance == tnr14 pen",
            *code as char
        );
    }
    let comic = GlyphAtlas::decode(&comic()).expect("decode");
    assert_eq!(comic.glyph(b'A').unwrap().width, 5, "the comic atlas decodes beside it");
    let marker = hwh_assets::faces::Face::MarkerFelt.atlas();
    assert_eq!(marker.count(), 95, "the text-overlay face decodes beside them");
}

/// THE APOSTROPHE CELL LAW (VIS-1, round 90): the tick glyph's cell
/// carries its natural 1 px left bearing (blank col 0, ink col 1, band
/// rows 1..4 — top-aligned at cap height, a STRAIGHT vertical tick).
/// Without the pad the tick lands ON the preceding "I"'s serif ("I˘m"
/// collision; the golden f00136 shows a 1 px gap on each side of the
/// tick). Eyeball-adjacent quote glyphs pinned beside it.
#[test]
fn the_apostrophe_cell_carries_its_left_bearing_tick() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let atlas = assets.font_atlas().expect("the caption atlas loads");
    let apos = atlas.glyph(b'\'').expect("the tick glyph");
    assert_eq!((apos.width, apos.height), (2, 15), "1 px bearing + 1 px tick");
    let ink_cols: Vec<u32> = (0..apos.width)
        .filter(|&c| (0..apos.height).any(|r| apos.bit(c, r)))
        .collect();
    assert_eq!(ink_cols, vec![1], "col 0 blank (the bearing), the tick on col 1");
    let ink_rows: Vec<u32> = (0..apos.height)
        .filter(|&r| (0..apos.width).any(|c| apos.bit(c, r)))
        .collect();
    assert_eq!(ink_rows, vec![1, 2, 3, 4], "cap-height tick, band rows 1..4");
    // One straight column: every inked row inks exactly the same col.
    for r in ink_rows {
        assert!(
            (0..apos.width).all(|c| apos.bit(c, r) == (c == 1)),
            "the tick stays a single straight column"
        );
    }
    // Eyeball-adjacent quote glyphs: '"' (2 px ink + bearing), '`' and
    // ',' keep their bearing too; the draw's collision partners 'I'/'n'
    // carry bearing 0 so only the tick moves.
    for (ch, w, first_ink) in [(b'"', 5, 1), (b'`', 3, 1), (b',', 3, 1), (b'I', 4, 0), (b'n', 7, 0)] {
        let g = atlas.glyph(ch).expect("glyph present");
        assert_eq!(g.width, w, "{:?} cell width", ch as char);
        let got = (0..g.width).find(|&c| (0..g.height).any(|r| g.bit(c, r)));
        assert_eq!(got, Some(first_ink), "{:?}: ink sits right of the bearing pad", ch as char);
    }
}

#[test]
fn frozen_file_decodes_to_95_band_glyphs() {
    let atlas = GlyphAtlas::decode(&frozen()).expect("the frozen file satisfies the format law");
    assert_eq!(atlas.count(), 95, "readout 002 §2: 95 glyphs");
    // Codes are ASCII 32..=126, ascending (binary-search lookup depends on it).
    for (i, g) in atlas.glyphs().iter().enumerate() {
        assert_eq!(g.code as usize, 32 + i, "codes ascend from space");
        assert_eq!(g.height, 15, "the 15-row caption band (rows 312..326)");
    }
    assert_eq!(atlas.glyphs()[0].code, b' ');
    assert_eq!(atlas.glyphs()[94].code, b'~');
}

#[test]
fn coverage_is_binary_and_offset_chain_holds() {
    let bytes = frozen();
    let atlas = GlyphAtlas::decode(&bytes).expect("decode");
    // The decoder itself refuses non-binary coverage and a broken chain —
    // reaching this point proves both held. Re-derive the chain + binaries
    // from the raw bytes so the FORMAT is pinned, not just the decoder.
    let count = 95usize;
    let mut off = 0u32;
    for i in 0..count {
        let at = 4 + i * 16;
        let code = u32::from_le_bytes(bytes[at..at + 4].try_into().unwrap());
        let w = u32::from_le_bytes(bytes[at + 4..at + 8].try_into().unwrap());
        let h = u32::from_le_bytes(bytes[at + 8..at + 12].try_into().unwrap());
        let got = u32::from_le_bytes(bytes[at + 12..at + 16].try_into().unwrap());
        assert_eq!(got, off, "offset chain off[{}] = off[{}]+w·h", i, i - 1);
        let data0 = 4 + count * 16;
        for &b in &bytes[data0 + off as usize..data0 + (off + w * h) as usize] {
            assert!(b == 0 || b == 255, "coverage must stay 0/255 (the >128 trap)");
        }
        let g = atlas.glyph(code as u8).expect("code present");
        assert_eq!((g.width, g.height), (w, h));
        off += w * h;
    }
    // Tail: 95 × i16 advances (1/16 px), starting right after the coverage.
    let tail = 4 + count * 16 + off as usize;
    assert_eq!(bytes.len() - tail, 190, "95 × 2 bytes of advances");
}

#[test]
fn file_advance_tables_and_their_laws() {
    // The FROZEN TNR-14 file's bioclass-carved table: readable for
    // [VERIFY] cross-checks only (readout 002 §2 — known-unreliable values
    // for chars bioclass rarely drew), NEVER the draw law.
    let frozen = GlyphAtlas::decode(&frozen()).expect("decode");
    assert_eq!(frozen.file_advance_16(b'F'), Some(44), "'F' 2.75 px — the carved table's known-bad value");
    assert_eq!(frozen.file_advance_16(b'I'), Some(32), "'I' 2.00 px");
    // The WAVE-2 comic atlas (what Assets::font_atlas loads): its trailing
    // table is HMTX-DERIVED (gen_comicsans_atlas.py, round-half-up of
    // units·10·16/upm) and IS the draw law — GlyphAtlas::advance_16.
    let comic = GlyphAtlas::decode(&comic()).expect("decode");
    assert_eq!(comic.file_advance_16(b'A'), Some(107), "'A' 6.69 px — the pinned hmtx advance");
    assert_eq!(comic.file_advance_16(b' '), Some(53), "space 3.31 px");
    assert_eq!(comic.advance_16(b'A'), 107, "the draw law reads the carried table");
    // A char outside the atlas (never drawn) advances by the missing-
    // glyph convention, 80 = 5.0 px.
    assert_eq!(comic.advance_16(0), 80, "missing-glyph fallback");
    // The natural TNR-14 measurement table (retained for the golden-ink
    // corroboration gate below) carries a real 14px-class 'F' advance.
    assert!(
        hwh_assets::tnr14_adv::advance_16(b'F') > 100,
        "natural 'F' advance ≈ 9 px × 16, not the carved 2.75 px"
    );
}

#[test]
fn decoder_refuses_broken_laws() {
    // Truncation before the record table.
    let good = frozen();
    assert!(GlyphAtlas::decode(&good[..20]).is_err());
    // A broken offset chain: bump rec[2]'s offset.
    let mut bad = frozen();
    bad[4 + 2 * 16 + 12] ^= 0x01;
    assert!(GlyphAtlas::decode(&bad).is_err());
    // Non-binary coverage (the >128 trap): set one coverage byte to 7.
    let mut bad2 = frozen();
    let off0 = u32::from_le_bytes(bad2[4 + 12..4 + 16].try_into().unwrap()) as usize;
    let data0 = 4 + 95 * 16;
    bad2[data0 + off0] = 7;
    assert!(GlyphAtlas::decode(&bad2).is_err());
}

#[test]
fn natural_advance_table_reproduces_the_frame_measured_page_widths() {
    // Readout 002 §2 + the ticket-003 frame reads: natural TNR-14 (×0.99,
    // 1/16 px) advance sums vs the golden ink widths, the ± 8 px law. The
    // pinned pages below carry both a window and the MEASURED ink width.
    let pages: &[(&str, i32)] = &[
        // (page text, measured golden ink width in px)
        ("Gary's parents just left for the evening and he thought this might be the", 395),
        ("to ask Lilly to be his date.", 141),
        ("Hello, is this Lilly?  This is Gary.", 178),
        ("Oh, hi Gary. What's up?", 133),
        ("I was...uh, just wondering, uh... if you would like to...", 290),
        ("Could you hold on for a minute  Gary, I have another call.", 322),
        ("Hey, Lilly?  This is Matt.", 135),
        ("I was calling to see if you wanted to come to the dance with me on", 371),
        ("Matt!!?  I'd love to!", 106),
        ("Great, babe.  Saturday I'll pick you up at seven.", 262),
        ("See you at school tomorrow.  Bye.", 191),
        ("Who does that Matt think he is.  He knew I was going to ask Lilly out.", 388),
        ("He makes me so mad!", 122),
    ];
    for (text, measured) in pages {
        let sum16: i32 = text.bytes().map(hwh_assets::tnr14_adv::advance_16).sum();
        let sum = sum16 as f64 / 16.0;
        assert!(
            (sum - *measured as f64).abs() <= 8.0,
            "page {:?}: advance sum {} vs measured ink width {}",
            text,
            sum,
            measured
        );
    }
}
