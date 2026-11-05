//! Theater-UI law tests (ticket 001): the five MAIN.RF chrome strips, the
//! per-scene SCENES row×10+1 dressing drawn IN FRONT of the actors, and the
//! near-black canvas fill — readout 000-slow-theater-ui-law (2026-10-31).
//! Law carriers: `hwh-host::compositor` (placement consts + compose),
//! `hwh-logic::cel_resolution::scene_dressing` (row×10+1, MAIN16
//! `1178:1009..1023`), `hwh-logic::state::EngineState::restage`.

mod common;

use common::{cmd, repo_root};
use hwh_host::{HeadlessHost, Palette, CANVAS_FILL, DRESSING_ORIGIN, STAGE_H, STAGE_W};

/// The frame-line palette slot (realized slot 108 = (139,143,49), readout
/// 000 §1) looked up from the realized palette.
fn frame_line_slot(assets: &hwh_assets::Assets) -> u8 {
    assets
        .realized()
        .iter()
        .position(|c| (c.r, c.g, c.b) == (139, 143, 49))
        .expect("frame-line color (139,143,49) in the realized palette") as u8
}

#[test]
fn chrome_strips_load_at_their_law_geometry() {
    let assets = hwh_assets::Assets::open(&repo_root()).expect("assets");
    let cels = hwh_logic::CelResolver::new(&assets);
    let chrome = cels.chrome.as_ref().expect("MAIN chrome 958..962 load");
    // Size column of the readout 000 §2 lock table, creation order.
    let sizes: [(u32, u32); 5] = [(640, 23), (70, 250), (70, 250), (640, 72), (640, 117)];
    for (cel, &(w, h)) in chrome.cels.iter().zip(sizes.iter()) {
        assert_eq!((cel.width, cel.height), (w, h));
    }
}

#[test]
fn dressing_resolves_per_demo_scene_at_the_row10_plus1_law() {
    let assets = hwh_assets::Assets::open(&repo_root()).expect("assets");
    let mut cels = hwh_logic::CelResolver::new(&assets);
    // Readout 000 §2 dressing table: demo rows 38/35/36/44 → +1 cels with
    // their raw Im08 anchors (dest = DRESSING_ORIGIN + anchor).
    type DressingRow = (u32, (i32, i32), (u32, u32));
    let table: [DressingRow; 4] = [
        (381, (11, 173), (439, 85)), // scene 14 living room couch front
        (351, (90, 25), (421, 232)), // scene 11 vanity overlay
        (361, (11, 11), (500, 246)), // scene 12 arcade overlay
        (441, (11, 7), (500, 250)),  // scene 20 school locker junk
    ];
    for (id, anchor, size) in table {
        let d = cels
            .scene_dressing(id)
            .unwrap_or_else(|| panic!("dressing cel {} missing", id));
        assert_eq!(d.offset, anchor, "cel {} raw anchor", id);
        assert_eq!((d.image.width, d.image.height), size);
        // The law dest lands at the measured window rect.
        assert_eq!(
            (DRESSING_ORIGIN.0 + d.offset.0, DRESSING_ORIGIN.1 + d.offset.1),
            (59 + anchor.0, 14 + anchor.1)
        );
    }
}

#[test]
fn restage_carries_dressing_row10_plus1_and_scene68_carries_none() {
    let assets = hwh_assets::Assets::open(&repo_root()).expect("assets");
    let cels = hwh_logic::CelResolver::new(&assets);
    let mut state = hwh_logic::EngineState::new();
    state.restage(
        &hwh_host::shot_of(&cmd(18, &[14, 1, 6, 57, 42, 1, 3, 7])).unwrap(),
    );
    assert_eq!(state.backdrop_cel, Some(380));
    assert_eq!(
        state.dressing_cel,
        Some(381),
        "row×10+1 (MAIN16 1178:1009..1023)"
    );
    state.restage(&hwh_host::shot_of(&cmd(18, &[68, 0])).unwrap());
    assert_eq!(state.backdrop_cel, None, "scene 68 = the no-backdrop scene");
    assert_eq!(state.dressing_cel, None, "no backdrop → no dressing");
    let _ = cels.misses.len(); // resolver alive across the restages
}

#[test]
fn scene68_composes_the_near_black_fill_over_the_whole_stage() {
    let assets = hwh_assets::Assets::open(&repo_root()).expect("assets");
    let mut host = HeadlessHost::new(Palette::from_realized(assets.realized()));
    let mut cels = hwh_logic::CelResolver::new(&assets);
    let mut events = hwh_logic::EventLog::new();
    let mut state = hwh_logic::EngineState::new();
    hwh_logic::apply(
        &cmd(18, &[68, 0]),
        0,
        &mut state,
        &mut events,
        &mut cels,
        &mut host,
    )
    .expect("scene-68 restage applies");
    let plane = host.frame().plane();
    // The whole 500×250 stage interior IS the fill (f00112 stage-area
    // MAE 0.46, readout 000 §2).
    for y in 21..271usize {
        for x in 70..570usize {
            assert_eq!(
                plane[y * STAGE_W as usize + x],
                CANVAS_FILL,
                "stage ({},{}) must be the near-black fill",
                x,
                y
            );
        }
    }
    // The chrome frame lines still bound the stage (readout 000 §1).
    let line = frame_line_slot(&assets);
    let plane_is_line = |x: usize, y: usize| plane[y * STAGE_W as usize + x] == line;
    assert!((69..=570).filter(|&x| plane_is_line(x, 20)).count() >= 502 * 95 / 100);
    assert!((69..=570).filter(|&x| plane_is_line(x, 271)).count() >= 502 * 95 / 100);
    assert!((21..=270).filter(|&y| plane_is_line(69, y)).count() >= 250 * 95 / 100);
    assert!((21..=270).filter(|&y| plane_is_line(570, y)).count() >= 250 * 95 / 100);
}

#[test]
fn scene14_dressing_paints_in_front_of_the_actors() {
    let assets = hwh_assets::Assets::open(&repo_root()).expect("assets");
    let mut host = HeadlessHost::new(Palette::from_realized(assets.realized()));
    let mut cels = hwh_logic::CelResolver::new(&assets);
    let mut events = hwh_logic::EventLog::new();
    let mut state = hwh_logic::EngineState::new();
    hwh_logic::apply(
        &cmd(18, &[14, 1, 6, 57, 42, 1, 3, 7]),
        0,
        &mut state,
        &mut events,
        &mut cels,
        &mut host,
    )
    .expect("first shot applies");
    let d = cels.scene_dressing(381).expect("dressing 381 resolves");
    // Every opaque dressing pixel is the topmost STAGE layer at its law
    // dest (over the backdrop AND the actor — the couch-front occlusion,
    // readout 000 §4.4: legs zone MAE 46.64 → 8.15 with the dressing) —
    // except where the chrome strips overdraw it: chrome composes AFTER
    // the dressing (draw order 5 > 4, readout 000 §4), and the dressing's
    // bottom row (dest row 271) sits exactly on #961's frame-line run.
    let on_chrome_line = |x: i32, y: i32| {
        (y == 20 && (69..=570).contains(&x))
            || (y == 271 && (69..=570).contains(&x))
            || (x == 69 && (21..=270).contains(&y))
            || (x == 570 && (21..=270).contains(&y))
    };
    let plane = host.frame().plane();
    let mut opaque = 0usize;
    for py in 0..d.image.height as i32 {
        for px in 0..d.image.width as i32 {
            let v = d.image.pixels[(py as u32 * d.image.width + px as u32) as usize];
            if v == 255 {
                continue; // skip-255 hole (true transparent filler)
            }
            let x = DRESSING_ORIGIN.0 + d.offset.0 + px;
            let y = DRESSING_ORIGIN.1 + d.offset.1 + py;
            if on_chrome_line(x, y) {
                continue; // chrome overdraws (creation-order law, §4.5)
            }
            // The decode stays raw; the blit translate (hwh-host::blit,
            // 1098:0x444-0x449) lands source-0 outline pixels in the plane's
            // black slot 255 — compare through that translate.
            let plane_v = if v == 0 { 255 } else { v };
            assert_eq!(
                plane[y as usize * STAGE_W as usize + x as usize],
                plane_v,
                "dressing pixel ({},{}) must win at window ({},{})",
                px,
                py,
                x,
                y
            );
            opaque += 1;
        }
    }
    assert!(
        opaque > 25_000,
        "dressing 381 is mostly opaque art, got {}",
        opaque
    );
    assert!(DRESSING_ORIGIN.1 + d.offset.1 + d.image.height as i32 <= STAGE_H as i32);
}

#[test]
fn dressing_decode_is_extractor_identical_with_255_holes() {
    let assets = hwh_assets::Assets::open(&repo_root()).expect("assets");
    let mut cels = hwh_logic::CelResolver::new(&assets);
    let bytes = std::fs::read(repo_root().join("extracted/SCENES2/images/381_381.png"))
        .expect("extracted 381 PNG");
    let raw = hwh_assets::png::read_indexed(&bytes).expect("extracted 381 decodes");
    let d = cels.scene_dressing(381).expect("dressing 381 resolves");
    assert_eq!((raw.width, raw.height), (d.image.width, d.image.height));
    // The decode law (hwh-assets::im08) keeps indices RAW: 0 is drawn black
    // (translate to slot 255 at blit — hwh-host::blit, 1098:0x444-0x449), 255
    // is the transparent filler. The extracted PNG is the DUMPER's post-remap
    // export (hollywood-asset-dumper/src/im08.rs:69-71 folds the RF's raw-0
    // outline to 255 — readout 000 §2 counted 88 such pixels in #381), so the
    // byte-identity compare runs through that same export fold. Comparing
    // folded exports ⇔ comparing raw decodes (the fold is deterministic).
    let mut idx0 = 0usize;
    let mut true_transparent = 0usize;
    for &v in d.image.pixels.iter() {
        if v == 0 {
            idx0 += 1;
        } else if v == 255 {
            true_transparent += 1;
        }
    }
    assert_eq!(idx0, 88, "381's raw-0 outline pixels (readout 000 §2)");
    assert_eq!(
        idx0 + true_transparent, 9311,
        "folded: 381's transparent+outline hole count (corpus fact)"
    );
    let mut holes = 0usize;
    for (i, &v) in d.image.pixels.iter().enumerate() {
        // Our raw pixel, through the dumper's export fold, must equal the
        // corpus PNG's pixel at the same index.
        let folded = if v == 0 { 255 } else { v };
        assert_eq!(folded, raw.pixels[i], "index at {} must be extractor-identical", i);
        if raw.pixels[i] == 255 {
            holes += 1;
        }
    }
    assert_eq!(holes, 9311, "381's transparent+outline hole count (corpus fact)");
}
