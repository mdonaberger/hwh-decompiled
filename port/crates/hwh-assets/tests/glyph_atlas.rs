//! font.bin decoder gates (ticket 003, readout 002 §2): the frozen format —
//! `[count u32][count × (code,w,h,off) u32][coverage 0/255, 15-row band,
//! offsets chained][count × i16 adv, 1/16 px]` — pinned against the frozen
//! oracle input, plus the decoder's refusal laws.

mod common;

use hwh_assets::glyph_atlas::GlyphAtlas;

const FONT_BIN: &str = "golden/macos9/sessions/original-bioclass/font/font.bin";

fn frozen() -> Vec<u8> {
    std::fs::read(common::repo_root().join(FONT_BIN)).expect("font.bin is a frozen oracle input")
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
fn file_advance_table_is_parseable_but_not_used_for_drawing() {
    let atlas = GlyphAtlas::decode(&frozen()).expect("decode");
    // The bioclass-carved table's known-unreliable values (readout 002 §2)
    // are readable for [VERIFY] cross-checks...
    assert_eq!(atlas.file_advance_16(b'F'), Some(44), "'F' 2.75 px — the carved table's known-bad value");
    assert_eq!(atlas.file_advance_16(b'I'), Some(32), "'I' 2.00 px");
    // ...but drawing uses the natural TNR-14 table (tnr14_adv), where 'F'
    // is a real 14px-class advance.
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
        let sum16: i32 = text.bytes().map(|b| hwh_assets::tnr14_adv::advance_16(b)).sum();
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
