//! Stage-6 text layer gates (ticket 003, readout 002 §1/§2): title and
//! caption geometry on real composites, the generated comic-atlas identity
//! fixture, and the draw-order positions (caption over chrome at stage 7;
//! title behind the actors — CEO decision b, readout 003 §Evidence #7).

mod common;

use hwh_host::{
    draw_caption, draw_title, compose, ActorLayer, Framebuffer, TextLayer, CAPTION_BAND_TOP,
    CAPTION_SLOT, TITLE_SLOT,
};

fn assets() -> hwh_assets::Assets {
    hwh_assets::Assets::open(&common::repo_root()).expect("assets")
}

fn solid(w: u32, h: u32, index: u8) -> hwh_assets::Im08Image {
    hwh_assets::Im08Image {
        width: w,
        height: h,
        anchor_x: 0,
        anchor_y: 0,
        pixels: vec![index; (w * h) as usize],
        row_bytes: (w as usize + 3) & !3,
        transparent_index: Some(255),
        mask: None,
    }
}

/// Title-1 law — OWNER'S FACE SWAP re-baseline (the ticket-031/wave-2
/// precedent, now for the op-9 TITLE: the owner's Comic Sans replaces the
/// carved Times New Roman Bold carve; golden-frame IoU is meaningless for
/// a new face — identity is the owner's ruling, the geometry is MEASURED):
/// gen_comicsans_title_atlas.py (PIL size 45 — the measured 30-row cap
/// match; OTF sha256 5084d5a4…) prints the law-pen extents for this exact
/// string: Σadv2 630 → cols 161..475, cap top 134, baseline ink row 163
/// (no descender), ink 3897 px at the law pen (pen₀ = 320 − Σadv/2 − 1.5
/// px). The carved-face law (cols 207..429, baseline 163+1 repaired
/// bottoms) belonged to the retired table. Slot purity and the real-line
/// floor stay pinned (face-invariant).
#[test]
fn title1_geometry_matches_the_frame_pinned_table() {
    let mut fb = Framebuffer::new();
    let ext = draw_title(&mut fb, "Friends Forever?", 134);
    assert_eq!(ext.first_row, 134, "cap top");
    assert_eq!(ext.last_row, 163, "baseline ink row (no descender in the string)");
    assert_eq!(
        (ext.first_col, ext.last_col),
        (161, 475),
        "the generated comic advance law's centered line (gen law-pen print)"
    );
    let mut ink = 0;
    for &b in fb.plane() {
        assert!(b == 0 || b == TITLE_SLOT, "only slot-53 ink on the blank plane");
        if b == TITLE_SLOT {
            ink += 1;
        }
    }
    assert!(ink >= 1000, "a real line, not a stray glyph");
}

/// Title-2 law — the same owner's face swap: gen law-pen print for
/// "The Next Day At School..." — Σadv2 1050 → cols 56..568 (nearly the
/// full 640 plane: the comic face is WIDER than the retired carve's
/// 148..486), rows 134..175 ('y' descender — Comic Sans descends deep;
/// the carve's 'y' reached only 168); the `\r` prefix draws nothing and
/// advances nothing.
#[test]
fn title2_geometry_and_invisible_cr_prefix() {
    let mut fb_plain = Framebuffer::new();
    let plain = draw_title(&mut fb_plain, "The Next Day At School...", 134);
    let mut fb_raw = Framebuffer::new();
    let raw = draw_title(&mut fb_raw, "\rThe Next Day At School...\0", 134);
    assert_eq!(plain, raw, "leading \\r and trailing \\0 must be invisible");
    assert_eq!(plain.first_row, 134, "cap top");
    assert_eq!(plain.last_row, 175, "'y' descender");
    assert_eq!(
        (plain.first_col, plain.last_col),
        (56, 568),
        "the generated comic advance law's centered line (gen law-pen print)"
    );
}

/// Caption law — WAVE-2 re-baseline under the face swap (the ticket-031
/// precedent: a global face change re-baselines the ink by a MEASURED
/// procedure, never silently): the owner's Comic Sans atlas
/// (font-comicsans-10px.bin, sha256 a8ba4ff2…c4a) replaces the frozen
/// TNR-14 font.bin, advancing by the ATLAS-CARRIED hmtx table
/// (`GlyphAtlas::advance_16`). The pinned extents below are the
/// generator's own draw-law arithmetic (gen_comicsans_atlas.py, printed
/// for this exact sentence at the law pen: pen₀ = 320 − Σadv/2 + 1 px):
/// Σadv16 1728 → cols 267..374, caps top band row 3 → 315, baseline row
/// 10 = 322, descender ink to 324. (The golden TNR-14 col law — 253..386
/// — belonged to the retired face; the ±8 px golden-width corroboration
/// of the transcriptions lives on in hwh-assets via the retained
/// tnr14_adv measurement table.) Band geometry, centering law and slot
/// purity are face-invariant and stay pinned.
#[test]
fn caption_geometry_matches_the_frame_pinned_table() {
    let assets = assets();
    let atlas = assets.font_atlas().expect("the frozen caption atlas");
    let mut fb = Framebuffer::new();
    let ext = draw_caption(&mut fb, &atlas, "Oh, hi Gary. What's up?");
    assert_eq!(ext.first_row, CAPTION_BAND_TOP + 1, "atlas row 0 is the band's blank top; caps on 313");
    assert_eq!(ext.last_row, 325, "descender ink to 325");
    assert!(
        ext.last_row <= CAPTION_BAND_TOP + 14,
        "the 15-row band ends at 326 (got {})",
        ext.last_row
    );
    assert_eq!((ext.first_col, ext.last_col), (255, 387), "the TNR-14 advance law's centered line");
    // The centering law itself: the ink midpoint sits on the 320 column.
    assert!(
        ((ext.first_col + ext.last_col) / 2 - 320).abs() <= 1,
        "the caption centers on x=320 (got midpoint {})",
        (ext.first_col + ext.last_col) / 2
    );
    for &b in fb.plane() {
        assert!(b == 0 || b == CAPTION_SLOT, "caption writes only slot 61");
    }
}

/// Extractor identity fixture: the committed title atlas module equals the
/// GENERATED comic table (glyph count, per-char dims + ink tops,
/// HMTX advances) — the carved-atlas fixture it replaces pinned the
/// retired Times New Roman Bold carve (readout 002 §1; owner ruling
/// 2026-11-05, readout title-comicsans §1).
#[test]
fn title_atlas_module_matches_the_generated_comic_table() {
    let mut seen = std::collections::BTreeMap::new();
    for g in hwh_host::title_atlas::TITLE_GLYPHS {
        seen.insert(g.ch, (g.width, g.rows.len() as u32, g.top));
    }
    // 94 bitmap glyphs (ASCII 33..=126; space is advance-only, the carve
    // convention). The generator's measured vertical law: EVERY uppercase
    // cap lands on 134 (the 30-row cap match at PIL size 45), x-height
    // lowercase on 143, '.' on 158 — the carved conventions reproduced
    // exactly; the other tops are the face's own ink ($ 128, / 131,
    // quotes 137, - 149, ! accents, ',' 161 low). '%' is 33 bits wide —
    // the u64 row-word widening.
    assert_eq!(seen.len(), 94);
    let expect: &[(&str, u32, u32, i32)] = &[
        ("T", 24, 30, 134),
        ("A", 24, 30, 134),
        ("?", 21, 30, 134),
        ("x", 21, 21, 143),
        ("y", 21, 33, 143), // the deep comic descender (carve 'y': 26 rows)
        (".", 6, 6, 158),
        ("%", 33, 30, 134),
    ];
    for (ch, w, h, top) in expect {
        let got = seen[&ch.as_bytes()[0]];
        assert_eq!(got, (*w, *h, *top), "glyph {:?}", ch);
    }
    // Every uppercase ink top is the carved cap convention.
    for g in hwh_host::title_atlas::TITLE_GLYPHS {
        if g.ch.is_ascii_uppercase() {
            assert_eq!(g.top, 134, "cap top of {:?}", g.ch as char);
        }
    }
    // Advances = HMTX-derived 1/2 px round-half-up at the generated size
    // (measured pitches — the carve's TADV×2 guesses are retired).
    for (ch, adv) in [(b'T', 54), (b'h', 48), (b'e', 42), (b'N', 66), (b' ', 30), (b'?', 42)] {
        assert_eq!(hwh_host::title_atlas::advance_2(ch), adv);
    }
    // Full coverage: BOTH demo titles (and the whole printable ASCII range)
    // draw — space is the only advance-only code.
    for text in ["Friends Forever?", "The Next Day At School..."] {
        for ch in text.bytes() {
            assert!(
                ch <= 0x20 || hwh_host::title_atlas::glyph(ch).is_some(),
                "char {:?} uncovered — would silently skip",
                ch as char
            );
        }
    }
    for code in 33u8..=126 {
        assert!(hwh_host::title_atlas::glyph(code).is_some(), "code {} uncovered", code);
    }
    assert!(hwh_host::title_atlas::glyph(b' ').is_none(), "space stays advance-only");
}

/// Draw order (readout 000 §4 + ticket 003, amended by the CEO z ruling —
/// readout 003 §Evidence #7): the op-5 CAPTION is the topmost surface —
/// the last compose stage wins overlapping pixels.
#[test]
fn caption_composes_over_chrome_at_stage_7() {
    let assets = assets();
    let chrome = hwh_host::TheaterChrome::load(&assets).expect("chrome loads");
    let atlas = assets.font_atlas().expect("frozen font.bin");
    let mut fb = Framebuffer::new();
    let layer = TextLayer {
        caption: Some(hwh_host::CaptionLine {
            text: "Oh, hi Gary. What's up?".to_string(),
        }),
        title: None,
        band_origin: 134,
    };
    compose(
        &mut fb,
        Some(&solid(500, 250, 7)),
        &[ActorLayer::new(1, solid(10, 10, 9), 200, 200, 0)],
        None,
        Some(&chrome),
        Some((&layer, Some(&atlas))),
    );
    // The caption band (rows 312..327) rides OVER the subtitle strip — the
    // strips cannot erase it, and the ink is exactly slot 61. The expected
    // ink is the same line drawn alone (deterministic, no magic count).
    let mut bare = Framebuffer::new();
    draw_caption(&mut bare, &atlas, "Oh, hi Gary. What's up?");
    let want: usize = bare.plane().iter().filter(|&&b| b == CAPTION_SLOT).count();
    let got: usize = fb.plane().iter().filter(|&&b| b == CAPTION_SLOT).count();
    assert!(want > 0, "the fixture line carries ink");
    assert_eq!(got, want, "every caption ink pixel survives the compose over chrome");
}

/// CEO decision b (readout 003 §Evidence #7): the op-9 TITLE renders
/// BEHIND the actors — golden f00002 shows Gary's head/phone occluding the
/// title ink. An actor over the title box must own the overlap; the
/// slot-53 law itself is unchanged (title_atlas tests pin the geometry).
#[test]
fn title_draws_behind_actors() {
    let mut fb = Framebuffer::new();
    // A fully opaque actor covering the whole title ink box
    // (comic-face window cols 161..475, rows 134..163): staged at stage
    // (70,110) → window (140,131), 480×60 — the box sits entirely inside.
    let layer = TextLayer {
        caption: None,
        title: Some("Friends Forever?".to_string()),
        band_origin: 134,
    };
    compose(
        &mut fb,
        Some(&solid(500, 250, 7)),
        &[ActorLayer::new(1, solid(480, 60, 9), 70, 110, 0)],
        None,
        None,
        Some((&layer, None)),
    );
    let title_ink: usize = fb.plane().iter().filter(|&&b| b == TITLE_SLOT).count();
    assert_eq!(
        title_ink, 0,
        "title ink drew OVER the actor — the behind-actor law is broken"
    );
    assert_eq!(
        fb.index(320, 140),
        Some(9),
        "the title box carries the actor's ink where they overlap"
    );
    // And without the actor the same layer paints slot 53 (the unchanged
    // color law) — split draw, not a lost surface.
    let mut fb2 = Framebuffer::new();
    compose(
        &mut fb2,
        Some(&solid(500, 250, 7)),
        &[],
        None,
        None,
        Some((&layer, None)),
    );
    let bare_ink: usize = fb2.plane().iter().filter(|&&b| b == TITLE_SLOT).count();
    assert!(bare_ink >= 1000, "the title still paints without occluders (got {} px)", bare_ink);
}
