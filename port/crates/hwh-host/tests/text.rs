//! Stage-6 text layer gates (ticket 003, readout 002 §1/§2): title and
//! caption geometry on real composites, the generated comic-atlas identity
//! fixture, and the draw-order positions (caption over chrome at stage 6;
//! title TOPMOST over the actors — OWNER RULING 2026-11-05, which REVERSES
//! the behind-actors CEO decision b of readout 003 §Evidence #7).

mod common;

use hwh_host::{
    draw_caption, draw_title, compose, ActorLayer, Framebuffer, TextLayer, CAPTION_BAND_TOP,
    CAPTION_SLOT, TITLE_SLOT, CANVAS_FILL,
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

/// Title-1 law — OWNER SIZE RULING re-baseline (2026-11-05, round-5
/// demo-sv.mp4 review: the 45 px title was "just a bit too big"): the
/// atlas regenerated at PIL size 36 (cap 24, ~80 % of the 30-row cap),
/// the block CENTERED in the golden 134..163 band (cap top 137, baseline
/// ink row 160). gen_comicsans_title_atlas.py (OTF sha256 5084d5a4…)
/// prints the law-pen extents for this exact string: Σadv2 506 → cols
/// 192..444, rows 137..160 (no descender), ink 2604 px at the law pen
/// (pen₀ = 320 − Σadv/2 − 1.5 px). The 45 px atlas' law (cols 161..475,
/// rows 134..163, ink 3897 px) belonged to the superseded size. Slot
/// purity and the real-line floor stay pinned (size-invariant).
#[test]
fn title1_geometry_matches_the_frame_pinned_table() {
    let mut fb = Framebuffer::new();
    let ext = draw_title(&mut fb, "Friends Forever?", 134);
    assert_eq!(ext.first_row, 137, "cap top (36 px block centered in 134..163)");
    assert_eq!(ext.last_row, 160, "baseline ink row (no descender in the string)");
    assert_eq!(
        (ext.first_col, ext.last_col),
        (192, 444),
        "the 36 px advance law's centered line (gen law-pen print)"
    );
    let mut ink = 0;
    for &b in fb.plane() {
        assert!(b == 0 || b == TITLE_SLOT, "only slot-53 ink on the blank plane");
        if b == TITLE_SLOT {
            ink += 1;
        }
    }
    assert_eq!(ink, 2604, "the measured law-pen ink (a real line, not a stray glyph)");
}

/// Title-2 law — the same owner's size ruling: gen law-pen print for
/// "The Next Day At School..." — Σadv2 842 → cols 108..519 (was 56..568
/// at the 45 px size), rows 137..170 ('y' descender at 36 px; the 45 px
/// 'y' reached 175); the `\r` prefix draws nothing and advances nothing.
#[test]
fn title2_geometry_and_invisible_cr_prefix() {
    let mut fb_plain = Framebuffer::new();
    let plain = draw_title(&mut fb_plain, "The Next Day At School...", 134);
    let mut fb_raw = Framebuffer::new();
    let raw = draw_title(&mut fb_raw, "\rThe Next Day At School...\0", 134);
    assert_eq!(plain, raw, "leading \\r and trailing \\0 must be invisible");
    assert_eq!(plain.first_row, 137, "cap top");
    assert_eq!(plain.last_row, 170, "'y' descender");
    assert_eq!(
        (plain.first_col, plain.last_col),
        (108, 519),
        "the 36 px advance law's centered line (gen law-pen print)"
    );
}

/// THE CAPTION GAP LAW (VIS-1, round 90): on the demo's tick-3990 caption
/// line both apostrophe ticks ink ONE straight 4-row column (313..316,
/// cap-height top-aligned) at the GOLDEN tick columns — the golden
/// f00136 runs map 545→232 and 635→320 (window-relative 1.013 scale) —
/// and each tick's column carries ONLY tick ink (no hook below the
/// x-height: the "I˘m"/"didn˘t" breve look is void). The "I'm" tick
/// keeps a blank column on BOTH sides (the old draw fused it to the I
/// serif at col 231; that column now stays blank).
#[test]
fn caption_ticks_ink_one_straight_column_at_the_golden_columns() {
    let assets = assets();
    let atlas = assets.font_atlas().expect("the caption atlas loads");
    let mut fb = Framebuffer::new();
    let text = "Hey man, I'm sorry.  I didn't know it was so important.";
    let ext = draw_caption(&mut fb, &atlas, text);
    let w = fb.width() as usize;
    let band = CAPTION_BAND_TOP..CAPTION_BAND_TOP + 15;
    let col_ink = |x: i32| -> Vec<i32> {
        band.clone()
            .filter(|&y| fb.plane()[y as usize * w + x as usize] == CAPTION_SLOT)
            .collect()
    };
    // The two tick columns, pen+bearing computed (gold-mapped 232/320).
    for &t in &[232, 320] {
        let rows = col_ink(t);
        assert_eq!(
            rows,
            vec![313, 314, 315, 316],
            "tick column {}: one straight cap-height tick, nothing else",
            t
        );
    }
    // The old collision column (the tick used to fuse with the I serif
    // at 231) is now blank across the band.
    assert!(col_ink(231).is_empty(), "col 231 (the old fused tick) stays blank");
    // The "I'm" tick: blank columns on both sides (the golden zoom's gap).
    assert!(col_ink(233).is_empty(), "blank right of the I'm tick");
    // Line width: the golden measures 303 px on this page (VIS-88); the
    // trailing '.''s 1 px bearing closes the old 302 vs 303 delta.
    assert_eq!(ext.last_col - ext.first_col + 1, 303, "the golden line width");
}

/// Caption law (owner rulings 2026-11-05 + 2026-11-07): the caption/text
/// face is the SERIF font.bin — Times-class, EXTRACTED FROM the
/// original's session (readout 002 §2) — under the natural TNR-14 pen.
/// (Round-38 correction on record: the round-24 strips are NOT
/// MarkerFelt; MarkerFeltThin-Plain @0x8f64c is the TEXT OVERLAY face.)
/// The pinned extents are the long-standing golden-measured law for this
/// exact sentence: caps top band row 1 → 313, descender ink to 325,
/// cols 255..387 centered on x=320. Band geometry, centering law and
/// slot purity are face-invariant and stay pinned.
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
    assert_eq!((ext.first_col, ext.last_col), (254, 387), "the Times-14 advance+bearing law's centered line (gen_times14_atlas.py extent; the '?' cell carries its 1 px left bearing)");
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
    // convention). The generator's measured vertical law at the owner's
    // ~80 % size (PIL 36, cap 24): every uppercase cap lands on 137 — the
    // 24-row block CENTERED in the golden 134..163 band (owner size
    // ruling 2026-11-05) — x-height lowercase on 144, '.' on 156; the
    // other tops are the face's own ink ($ 132, / 134, quotes 139,
    // - 149, ! 137 accents, ',' 159 low). '%' is 27 bits wide here.
    assert_eq!(seen.len(), 94);
    let expect: &[(&str, u32, u32, i32)] = &[
        ("T", 19, 24, 137),
        ("A", 20, 24, 137),
        ("?", 17, 24, 137),
        ("x", 17, 17, 144),
        ("y", 17, 27, 144), // the comic descender (was 33 rows at 45 px)
        (".", 5, 5, 156),
        ("%", 27, 24, 137),
    ];
    for (ch, w, h, top) in expect {
        let got = seen[&ch.as_bytes()[0]];
        assert_eq!(got, (*w, *h, *top), "glyph {:?}", ch);
    }
    // Every uppercase ink top is the centered-band cap convention.
    for g in hwh_host::title_atlas::TITLE_GLYPHS {
        if g.ch.is_ascii_uppercase() {
            assert_eq!(g.top, 137, "cap top of {:?}", g.ch as char);
        }
    }
    // Advances = HMTX-derived 1/2 px round-half-up at the generated size
    // (measured pitches — the carve's TADV×2 guesses are retired).
    for (ch, adv) in [(b'T', 43), (b'h', 38), (b'e', 34), (b'N', 53), (b' ', 24), (b'?', 34)] {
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

/// Draw order (readout 000 §4 + ticket 003; depths per OWNER RULING
/// 2026-11-05): the op-5 CAPTION draws over the chrome (stage 6) but
/// UNDER the title ink (stage 7, the last stage) — the title wins any
/// overlap. The caption band (rows 312+) and the title band (≤ 175)
/// never overlap, so this gate pins the caption-over-chrome half.
#[test]
fn caption_composes_over_chrome_under_the_title() {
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
        CANVAS_FILL,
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

/// OWNER RULING 2026-11-05 (round-5 review; REVERSES CEO decision b,
/// readout 003 §Evidence #7): the op-9 TITLE renders TOPMOST — an actor
/// under the title box must NOT own the overlap; the slot-53 law itself
/// is unchanged (title_atlas tests pin the geometry).
#[test]
fn title_draws_topmost_over_actors() {
    // A fully opaque actor covering the whole title ink box (36 px comic
    // window cols 192..444, rows 137..160): staged at stage (70,110) →
    // window (140,131), 480×60 — the box sits entirely inside.
    let layer = TextLayer {
        caption: None,
        title: Some("Friends Forever?".to_string()),
        band_origin: 134,
    };
    // The bare title's own mask (the law geometry, no occluders).
    let mut bare = Framebuffer::new();
    draw_title(&mut bare, "Friends Forever?", 134);
    let want: usize = bare.plane().iter().filter(|&&b| b == TITLE_SLOT).count();
    assert!(want >= 1000, "the fixture line carries ink (got {} px)", want);
    let first_ink = bare.plane().iter().position(|&b| b == TITLE_SLOT).unwrap();

    let mut fb = Framebuffer::new();
    compose(
        &mut fb,
        CANVAS_FILL,
        Some(&solid(500, 250, 7)),
        &[ActorLayer::new(1, solid(480, 60, 9), 70, 110, 0)],
        None,
        None,
        Some((&layer, None)),
    );
    // EVERY title-ink pixel survives the actor pass UNDER the title.
    let got: usize = fb.plane().iter().filter(|&&b| b == TITLE_SLOT).count();
    assert_eq!(
        got, want,
        "the actor occluded title ink — the topmost-title law is broken"
    );
    assert_eq!(
        fb.plane()[first_ink], TITLE_SLOT,
        "the title ink lands at the law geometry over the actor"
    );
    // The actor's own ink is still present outside the title box (the
    // actor drew; the title rides OVER it, not instead of it).
    assert_eq!(fb.index(150, 185), Some(9), "actor ink below the title box");
}

// ===========================================================================
// TEXT OVERLAY (round 45) — the MarkerFeltThin-Plain draw entry's gates.
// Engine face/template law: hwh_logic::overlay + port/docs/OVERLAY-LANE.md.
// Geometry and ink slot are CALLER-SUPPLIED (unpinned in the corpus — see
// the doc); what these tests lock is the pen discipline: the ATLAS-CARRIED
// hmtx advances (1/16 px, round-half-up per glyph), the single-line
// coverage rule (control bytes draw nothing and advance nothing; non-ASCII
// draws nothing but advances), and slot purity.
#[test]
fn overlay_draw_advances_by_the_markerfelt_hmtx_pen() {
    use hwh_host::draw_overlay;

    let atlas = hwh_assets::faces::Face::MarkerFelt.atlas();
    // the pen law: Σ atlas-carried advances over "Today was" at 1/16 px
    // (T 108, o 93, d 97, a 120, y 105, ' ' 56, w 160, a 120, s 82
    // → 941 = 58.8 px).
    let want_total: i32 = "Today was".bytes().map(|b| atlas.advance_16(b)).sum();
    assert_eq!(want_total, 941, "the owner-TTF hmtx table for 'Today was'");

    let mut fb = Framebuffer::new();
    let ext = draw_overlay(&mut fb, "Today was", 16 * 10, 100, 7);
    // measured on the atlas (hmtx + coverage): 'T' cap top = band row 1,
    // 'y' descender = band row 14 (the 15-row band); pen₀ = 160/16 = 10
    // px where 'T' inks col 0 (its crossbar row 3), last glyph 's' pen
    // 1019/16 → px 64, width 5 → col 68.
    assert_eq!(ext.first_row, 101, "'T' cap top at band row 1");
    assert_eq!(ext.last_row, 114, "'y' descender at band row 14");
    assert_eq!(ext.first_col, 10, "'T' crossbar at pen px 10");
    assert_eq!(ext.last_col, 68, "'s' at pen px 64 + width 5 − 1");
    assert!(ext.pixels > 50, "a real multi-glyph line (got {} px)", ext.pixels);
    for &b in fb.plane() {
        assert!(b == 0 || b == 7, "only the caller's slot on the blank plane");
    }
}

#[test]
fn overlay_control_and_non_ascii_semantics() {
    use hwh_host::draw_overlay;

    let atlas = hwh_assets::faces::Face::MarkerFelt.atlas();
    let mut fb = Framebuffer::new();
    // CR draws nothing and advances nothing (single-line law, like the
    // caption/title surfaces); 'é' draws nothing but its TWO UTF-8 bytes
    // each advance the missing-glyph convention (2 × 80/16 = 10 px).
    let a = draw_overlay(&mut fb, "ok", 0, 0, 7);
    let mut fb2 = Framebuffer::new();
    let b = draw_overlay(&mut fb2, "\rok\u{e9}", 0, 0, 7);
    assert_eq!(
        (a.first_col, a.last_col),
        (b.first_col, b.last_col),
        "CR adds nothing; the 2 bytes of 0xE9 advance 10 px without drawing"
    );
    assert_eq!(b.pixels, a.pixels, "no ink added by the control/non-ASCII bytes");
    // the convention value itself (GlyphAtlas::advance_16 missing-glyph
    // fallback — the DRAW loop never consults it for control bytes: they
    // short-circuit before the advance).
    assert_eq!(atlas.advance_16(0xE9), 80, "missing-glyph advance = 80/16 px");
}
