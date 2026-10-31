//! Compositor law tests (ticket 006): explicit z-order resolves overlaps to
//! the higher-z cel's pixels, ties keep staging order, the backdrop sits
//! under the actors at the [VERIFY] stage origin, invisible layers are
//! skipped, and offstage layers clip.
//!
//! law: op-18 record z field (HHI_FORMAT.md:144 worked example); FUN_10f0
//! blit family for the pixel transfer (sprite_renderer.cpp:14-15, 79-97).

use hwh_assets::Im08Image;
use hwh_host::{compose, stage_to_window, ActorLayer, Framebuffer, STAGE_ORIGIN};

fn cel(width: u32, height: u32, fill: u8) -> Im08Image {
    Im08Image {
        width,
        height,
        pixels: vec![fill; (width * height) as usize],
        transparent_index: Some(255),
    }
}

fn dots(w: u32, h: u32, at: &[(u32, u32, u8)]) -> Im08Image {
    let mut img = Im08Image {
        width: w,
        height: h,
        pixels: vec![255; (w * h) as usize],
        transparent_index: Some(255),
    };
    for &(x, y, v) in at {
        img.pixels[(y * w + x) as usize] = v;
    }
    img
}

#[test]
fn backdrop_lands_at_the_stage_origin_opaquely() {
    let mut fb = Framebuffer::sized(640, 455);
    fb.clear(0);
    let bg = cel(500, 250, 33);
    assert!(!compose(&mut fb, &bg, &[])); // no actors: the actor band is empty
    // Backdrop corner and center carry its index verbatim (opaque blit).
    assert_eq!(fb.index(STAGE_ORIGIN.0, STAGE_ORIGIN.1), Some(33));
    assert_eq!(fb.index(STAGE_ORIGIN.0 + 499, STAGE_ORIGIN.1 + 249), Some(33));
    // Outside the backdrop rect the plane is untouched.
    assert_eq!(fb.index(STAGE_ORIGIN.0 - 1, STAGE_ORIGIN.1), Some(0));
    assert_eq!(fb.index(STAGE_ORIGIN.0, STAGE_ORIGIN.1 + 250), Some(0));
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
    assert!(compose(&mut fb, &bg, &actors));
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
    compose(&mut fb, &bg, &actors);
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
    assert!(!compose(&mut fb, &bg, &[hidden, offstage]));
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
    compose(&mut fb, &bg, &actors);
    assert_eq!(fb.index(STAGE_ORIGIN.0 + 57, STAGE_ORIGIN.1 + 42), Some(44));
    // The anchor stays inside the backdrop rect — bg exclusion logic in the
    // self-check composes with this.
    let (wx, wy) = stage_to_window(57, 42);
    assert!((STAGE_ORIGIN.0..STAGE_ORIGIN.0 + 500).contains(&wx));
    assert!((STAGE_ORIGIN.1..STAGE_ORIGIN.1 + 250).contains(&wy));
}
