//! Compositor law tests (ticket 006): explicit z-order resolves overlaps to
//! the higher-z cel's pixels, ties keep staging order, the backdrop sits
//! under the actors at the [VERIFY] stage origin, invisible layers are
//! skipped, and offstage layers clip.
//!
//! law: op-18 record z field (HHI_FORMAT.md:144 worked example); FUN_10f0
//! blit family for the pixel transfer (sprite_renderer.cpp:14-15, 79-97).

use hwh_assets::Im08Image;
use hwh_host::{
    compose, stage_to_window, ActorLayer, Framebuffer, TheaterChrome, CANVAS_FILL,
    CHROME_CEL_IDS, CHROME_DESTS, DRESSING_ORIGIN, PROJECTOR_BUTTON_DEST, STAGE_ORIGIN,
};

/// A synthetic five-strip chrome set with one strip fill index each
/// (7/8/9/10/11) and the frame-line index 108 at each strip's measured
/// line run: top row 22, left col 69, right col 0, subtitle row 0 (the
/// law offsets — dest = anchor − (0,2), readout 000 §2/§5).
fn chrome_set() -> TheaterChrome {
    let mut top = cel(640, 23, 7);
    for x in 0..640 {
        top.pixels[22 * 640 + x] = 108;
    }
    // The projector button: a 30×33 synthetic pause oval at the owner's
    // dest (PROJECTOR_BUTTON_DEST = (113,420), owner ruling 2026-11-05;
    // scout-mouth-chrome §B.3 measured the golden fit (113,400) — superseded).
    let projector_button = cel(30, 33, 91);
    let projector_play = cel(30, 33, 92);
    let mut left = cel(70, 250, 8);
    for y in 0..250 {
        left.pixels[y * 70 + 69] = 108;
    }
    let mut right = cel(70, 250, 10);
    for y in 0..250 {
        right.pixels[y * 70] = 108;
    }
    let mut subtitle = cel(640, 72, 9);
    for x in 0..640 {
        subtitle.pixels[x] = 108;
    }
    let bottom = cel(640, 117, 11);
    TheaterChrome {
        cels: [top, left, right, subtitle, bottom],
        projector_button,
        projector_play,
    }
}

fn cel(width: u32, height: u32, fill: u8) -> Im08Image {
    Im08Image {
        width,
        height,
        anchor_x: 0,
        anchor_y: 0,
        pixels: vec![fill; (width * height) as usize],
        row_bytes: (width as usize + 3) & !3,
        transparent_index: Some(255),
        mask: None,
    }
}

fn dots(w: u32, h: u32, at: &[(u32, u32, u8)]) -> Im08Image {
    let mut img = Im08Image {
        width: w,
        height: h,
        anchor_x: 0,
        anchor_y: 0,
        pixels: vec![255; (w * h) as usize],
        row_bytes: (w as usize + 3) & !3,
        transparent_index: Some(255),
        mask: None,
    };
    for &(x, y, v) in at {
        img.pixels[(y * w + x) as usize] = v;
    }
    img
}

#[test]
fn backdrop_lands_at_the_stage_origin_opaquely() {
    let mut fb = Framebuffer::sized(640, 455);
    let bg = cel(500, 250, 33);
    assert!(!compose(&mut fb, CANVAS_FILL, Some(&bg), &[], None, None, None)); // no actors: the actor band is empty
    // Backdrop corner and center carry its index verbatim (opaque blit).
    assert_eq!(fb.index(STAGE_ORIGIN.0, STAGE_ORIGIN.1), Some(33));
    assert_eq!(fb.index(STAGE_ORIGIN.0 + 499, STAGE_ORIGIN.1 + 249), Some(33));
    // Outside the backdrop rect the plane carries the near-black canvas
    // fill (realized slot 241) — the theater background (readout 000 §4.1).
    assert_eq!(fb.index(STAGE_ORIGIN.0 - 1, STAGE_ORIGIN.1), Some(CANVAS_FILL));
    assert_eq!(fb.index(STAGE_ORIGIN.0, STAGE_ORIGIN.1 + 250), Some(CANVAS_FILL));
}

#[test]
fn z_order_overlap_resolves_to_the_higher_z_cel() {
    let mut fb = Framebuffer::sized(640, 455);
    let bg = cel(500, 250, 1);
    // Two actors stacked at the same stage point; dots mark the overlap.
    let low = dots(4, 4, &[(0, 0, 10)]);
    let high = dots(4, 4, &[(0, 0, 20), (1, 1, 21)]);
    let actors = vec![
        ActorLayer::new(1, low, 100, 100, 3),
        ActorLayer::new(2, high, 100, 100, 9),
    ];
    assert!(compose(&mut fb, CANVAS_FILL, Some(&bg), &actors, None, None, None));
    let (wx, wy) = (STAGE_ORIGIN.0 + 100, STAGE_ORIGIN.1 + 100);
    assert_eq!(fb.index(wx, wy), Some(20), "higher z wins the overlap");
    assert_eq!(fb.index(wx + 1, wy + 1), Some(21));
    // The low cel's non-overlapped pixels are gone (covered by high's
    // transparent pixels → backdrop shows through where high skips).
    assert_eq!(fb.index(wx + 2, wy + 2), Some(1), "transparent skip shows backdrop");
}

#[test]
fn z_ties_keep_staging_order() {
    let mut fb = Framebuffer::sized(640, 455);
    let bg = cel(500, 250, 1);
    let first = dots(2, 2, &[(0, 0, 10)]);
    let second = dots(2, 2, &[(0, 0, 20)]);
    let actors = vec![
        ActorLayer::new(1, first, 50, 50, 7),
        ActorLayer::new(2, second, 50, 50, 7),
    ];
    compose(&mut fb, CANVAS_FILL, Some(&bg), &actors, None, None, None);
    let (wx, wy) = (STAGE_ORIGIN.0 + 50, STAGE_ORIGIN.1 + 50);
    assert_eq!(fb.index(wx, wy), Some(20), "later staging wins the tie (stable order)");
}

#[test]
fn invisible_layers_and_offstage_layers_are_skipped() {
    let mut fb = Framebuffer::sized(640, 455);
    let bg = cel(500, 250, 1);
    let mut hidden = ActorLayer::new(1, cel(4, 4, 10), 100, 100, 5);
    hidden.visible = false;
    let mut offstage = ActorLayer::new(2, cel(4, 4, 11), -5000, -5000, 6);
    offstage.visible = true; // legal — blit clips every pixel away
    assert!(!compose(&mut fb, CANVAS_FILL, Some(&bg), &[hidden, offstage], None, None, None));
    let (wx, wy) = (STAGE_ORIGIN.0 + 100, STAGE_ORIGIN.1 + 100);
    assert_eq!(fb.index(wx, wy), Some(1), "invisible layer must not paint");
}

#[test]
fn stage_coords_reach_the_window_through_the_origin_law() {
    // The op-18 demo anchor: actor at stage (57,42) paints at window
    // (127,63); the backdrop rect stays put.
    let mut fb = Framebuffer::sized(640, 455);
    let bg = cel(500, 250, 1);
    let actor = dots(2, 2, &[(0, 0, 44)]);
    let actors = vec![ActorLayer::new(6, actor, 57, 42, 7)];
    compose(&mut fb, CANVAS_FILL, Some(&bg), &actors, None, None, None);
    assert_eq!(fb.index(STAGE_ORIGIN.0 + 57, STAGE_ORIGIN.1 + 42), Some(44));
    // The anchor stays inside the backdrop rect — bg exclusion logic in the
    // self-check composes with this.
    let (wx, wy) = stage_to_window(57, 42);
    assert!((STAGE_ORIGIN.0..STAGE_ORIGIN.0 + 500).contains(&wx));
    assert!((STAGE_ORIGIN.1..STAGE_ORIGIN.1 + 250).contains(&wy));
}

#[test]
fn chrome_strips_land_at_their_law_dests_and_lines() {
    // Synthetic strips with per-strip fill indexes + the frame-line index
    // 108 at each strip's measured line run (chrome_set doc): the composed
    // plane must show dest = anchor − (0,2) (readout 000 §5) with the lines
    // at plane row 20 / row 271 / col 69 / col 570 (readout 000 §1).
    let mut fb = Framebuffer::sized(640, 455);
    let chrome = chrome_set();
    compose(&mut fb, CANVAS_FILL, None, &[], None, Some(&chrome), None);
    // Fill indexes prove each strip's dest rect (creation-order draw: top →
    // left → right → subtitle → bottom; they tile around the stage).
    assert_eq!(fb.index(0, 0), Some(7), "top strip at (0,-2): its row 2 lands on row 0");
    assert_eq!(fb.index(0, 454), Some(11), "bottom strip at (0,342): rows 342..454 (4 clip)");
    assert_eq!(fb.index(0, 300), Some(9), "subtitle strip at (0,271)");
    assert_eq!(fb.index(0, 100), Some(8), "left strip at (0,21)");
    assert_eq!(fb.index(639, 100), Some(10), "right strip at (570,21)");
    // The frame lines land at the measured runs (readout 000 §1: row 20 and
    // row 271 cols 69..=570; col 69 and col 570 rows 21..=270).
    for x in [69, 300, 570] {
        assert_eq!(fb.index(x, 20), Some(108), "top line row 20 col {}", x);
        assert_eq!(fb.index(x, 271), Some(108), "subtitle line row 271 col {}", x);
    }
    for y in [21, 150, 270] {
        assert_eq!(fb.index(69, y), Some(108), "left line col 69 row {}", y);
        assert_eq!(fb.index(570, y), Some(108), "right line col 570 row {}", y);
    }
    // The strips never cover the stage interior: with no backdrop the
    // stage rect shows the canvas fill through the chrome.
    assert_eq!(fb.index(300, 150), Some(CANVAS_FILL));
    assert_eq!(CHROME_CEL_IDS.len(), CHROME_DESTS.len(), "every strip has a dest");
    // THE PROJECTOR BUTTON (scout-mouth-chrome §B, dest per the OWNER
    // RULINGS 2026-11-05: +20, +5, +5, −3 → (113,427), superseding the golden
    // ±2 px fit): drawn after the strips, opaque, OVER strip #962's band.
    // NOTE: at 427 the oval's bottom 5 rows (455..459) hard-clip past the
    // 455-row stage — the owner-ruled geometry; the visible oval is
    // 30×28 at (113,427).
    assert_eq!(
        fb.index(PROJECTOR_BUTTON_DEST.0, PROJECTOR_BUTTON_DEST.1),
        Some(91),
        "the pause oval's top-left lands at the owner's dest (113,420)"
    );
    assert_eq!(
        fb.index(PROJECTOR_BUTTON_DEST.0 + 29, 454),
        Some(91),
        "the oval's last in-stage row still carries ink (the bottom 5 rows clip)"
    );
    assert_eq!(
        fb.index(PROJECTOR_BUTTON_DEST.0 + 29, PROJECTOR_BUTTON_DEST.1 + 32),
        None,
        "the clipped corner is off-stage (455-row floor)"
    );
    assert_eq!(
        fb.index(PROJECTOR_BUTTON_DEST.0 - 1, PROJECTOR_BUTTON_DEST.1),
        Some(11),
        "one px left of the oval: the strip fill shows (opaque blit extent)"
    );
}

#[test]
fn dressing_draws_in_front_of_actors_at_origin_plus_anchor() {
    // z-law (readout 000 §4.4): the dressing blits AFTER the actors — an
    // opaque dressing pixel wins the overlap. Dest = DRESSING_ORIGIN +
    // raw anchor (no pin subtraction).
    let mut fb = Framebuffer::sized(640, 455);
    let bg = cel(500, 250, 1);
    // An actor dot directly under where the dressing will paint.
    let (dx, dy) = (DRESSING_ORIGIN.0 + 20, DRESSING_ORIGIN.1 + 10);
    let actor = dots(2, 2, &[(0, 0, 44)]);
    let dressing = cel(30, 20, 77);
    let actors = vec![ActorLayer::new(6, actor, dx - STAGE_ORIGIN.0, dy - STAGE_ORIGIN.1, 7)];
    compose(&mut fb, CANVAS_FILL, Some(&bg), &actors, Some((&dressing, (20, 10))), None, None);
    assert_eq!(fb.index(dx, dy), Some(77), "dressing paints over the actor");
    // Skip-255 law: a transparent dressing pixel shows the actor beneath.
    let mut hole = cel(30, 20, 77);
    hole.pixels[0] = 255;
    compose(&mut fb, CANVAS_FILL, Some(&bg), &actors, Some((&hole, (20, 10))), None, None);
    assert_eq!(fb.index(dx, dy), Some(44), "dressing 255 is a hole: actor shows");
}

#[test]
fn chrome_load_pins_the_five_main_strips() {
    // The real corpus: TheaterChrome::load resolves ids 958..962 from
    // MAIN.RF at the law's exact geometry (readout 000 §2 size column).
    // Runs only when the asset store is reachable (HWH_ROOT or the
    // manifest-relative default), like the other corpus-anchored gates.
    let root = std::env::var_os("HWH_ROOT")
        .map(std::path::PathBuf::from)
        .unwrap_or_else(|| std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../.."));
    let Ok(assets) = hwh_assets::Assets::open(&root) else {
        panic!("asset store unreachable from {:?}", root);
    };
    let chrome = TheaterChrome::load(&assets).expect("chrome strips 958..962 decode");
    let sizes: [(u32, u32); 5] = [(640, 23), (70, 250), (70, 250), (640, 72), (640, 117)];
    for (cel, &(w, h)) in chrome.cels.iter().zip(sizes.iter()) {
        assert_eq!((cel.width, cel.height), (w, h));
    }
    // The projector button loads with the strips (the ctor's control
    // object art, scout-mouth-chrome §B.1): 30×33, anchor (0,0).
    assert_eq!(
        (chrome.projector_button.width, chrome.projector_button.height),
        (30, 33)
    );
    assert_eq!(
        (
            chrome.projector_button.anchor_x,
            chrome.projector_button.anchor_y
        ),
        (0, 0)
    );
}

#[test]
fn action_legs_underlay_draws_beneath_the_body_at_equal_z() {
    // Ticket 001 underlay law (readout 000 §4, compositor.rs header): the
    // caller pushes the X=0 legs layer BEFORE the action body at the SAME
    // z; the stable sort preserves push order, so the body wins the
    // overlap and the legs' non-overlapped pixels stay visible beneath.
    let mut fb = Framebuffer::sized(640, 455);
    let bg = cel(500, 250, 1);
    // Legs: full 3×3 block of index 30. Body: only its center dot of
    // index 40 (the rest transparent) — a torso-only X=5 cel over full
    // legs art.
    let legs = cel(3, 3, 30);
    let body = dots(3, 3, &[(1, 1, 40)]);
    let actors = vec![
        ActorLayer::new(3, legs, 60, 60, 7), // pushed FIRST (underlay)
        ActorLayer::new(3, body, 60, 60, 7), // the action body
    ];
    assert!(compose(&mut fb, CANVAS_FILL, Some(&bg), &actors, None, None, None));
    let (wx, wy) = (STAGE_ORIGIN.0 + 60, STAGE_ORIGIN.1 + 60);
    assert_eq!(fb.index(wx + 1, wy + 1), Some(40), "the body wins the overlap (later push)");
    assert_eq!(fb.index(wx, wy), Some(30), "the legs' non-overlapped pixel shows beneath");
    assert_eq!(fb.index(wx + 2, wy + 2), Some(30), "the underlay extends past the torso");
}
