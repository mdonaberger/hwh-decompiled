//! Blit law tests (ticket 006): skip-255 transparency, hard clipping at the
//! plane edges, exact index preservation, and the FUN_10f0_3ef8
//! any-part-visible result.
//!
//! law: decomp/src/engine/sprite_renderer.cpp:14-15, 79-97 (FUN_10f0_3e52 /
//! FUN_10f0_3ef8); transparency = index 255 (Im08 law, hwh-assets/src/im08.rs).

use hwh_host::blit::blit_indices;
use hwh_host::Framebuffer;

fn src(pixels: &[&[u8]]) -> (Vec<u8>, u32, u32) {
    let h = pixels.len() as u32;
    let w = pixels[0].len() as u32;
    (pixels.concat(), w, h)
}

#[test]
fn skip_255_is_transparent_and_others_land_verbatim() {
    let (s, w, h) = src(&[&[1, 255, 3], &[255, 5, 6]]);
    let mut fb = Framebuffer::sized(4, 4);
    fb.clear(9); // sentinel: skipped pixels must leave the 9 in place
    assert!(blit_indices(&mut fb, &s, w, h, 0, 0, Some(255)));
    let plane = fb.plane();
    assert_eq!(
        plane,
        &[
            1, 9, 3, 9, // 255 skipped at (1,0)
            9, 5, 6, 9, // 255 skipped at (0,1)
            9, 9, 9, 9, 9, 9, 9, 9,
        ]
    );
}

#[test]
fn no_skip_overwrites_everything_including_255() {
    let (s, w, h) = src(&[&[255, 7]]);
    let mut fb = Framebuffer::sized(2, 1);
    fb.clear(0);
    assert!(blit_indices(&mut fb, &s, w, h, 0, 0, None));
    assert_eq!(fb.plane(), &[255, 7]); // backdrop cels are opaque
}

#[test]
fn clipping_at_all_four_edges() {
    let (s, w, h) = src(&[&[1, 2, 3], &[4, 5, 6], &[7, 8, 9]]);
    // Fully off-plane: nothing lands, no panic, result false.
    let mut fb = Framebuffer::sized(3, 3);
    fb.clear(0);
    assert!(!blit_indices(&mut fb, &s, w, h, -3, -3, None));
    assert!(!blit_indices(&mut fb, &s, w, h, 3, 3, None));
    assert!(fb.plane().iter().all(|&v| v == 0));

    // Hanging off the top-left corner: only src(2,2)=9 lands at dst(0,0).
    let mut fb = Framebuffer::sized(3, 3);
    fb.clear(0);
    assert!(blit_indices(&mut fb, &s, w, h, -2, -2, None));
    assert_eq!(fb.plane()[0], 9);
    assert!(fb.plane()[1..].iter().all(|&v| v == 0));

    // Hanging off the bottom-right corner: only src(0,0)=1 lands at dst(2,2).
    let mut fb = Framebuffer::sized(3, 3);
    fb.clear(0);
    assert!(blit_indices(&mut fb, &s, w, h, 2, 2, None));
    assert_eq!(fb.plane()[8], 1);
    assert!(fb.plane()[..8].iter().all(|&v| v == 0));

    // Off the left edge row-wise: src cols 1,2 land in the 2-wide plane.
    let mut fb = Framebuffer::sized(2, 3);
    fb.clear(0);
    assert!(blit_indices(&mut fb, &s, w, h, -1, 0, None));
    assert_eq!(fb.plane(), &[2, 3, 5, 6, 8, 9]);
}

#[test]
fn exact_index_preservation_across_the_whole_index_space() {
    // 16x16 plane holding all 256 indices — every non-skip index must land
    // byte-exactly (no palette in the blit path), EXCEPT the engine
    // translate: source 0 lands in the plane's black slot 255
    // (1098:0x444-0x449; realized[255] = (0,0,0), realized[0] = white).
    let s: Vec<u8> = (0..=255u8).collect();
    let mut fb = Framebuffer::sized(16, 16);
    assert!(blit_indices(&mut fb, &s, 16, 16, 0, 0, None));
    let want: Vec<u8> = (0..=255u8).map(|v| if v == 0 { 255 } else { v }).collect();
    assert_eq!(fb.plane(), &want);
    // With skip-255 the transparent source 255 alone is skipped (its plane
    // position keeps the cleared sentinel); the translated outline source 0
    // still lands — written as the black slot 255 at position 0.
    let mut fb2 = Framebuffer::sized(16, 16);
    fb2.clear(77);
    assert!(blit_indices(&mut fb2, &s, 16, 16, 0, 0, Some(255)));
    for (i, v) in fb2.plane().iter().enumerate() {
        if i == 255 {
            assert_eq!(*v, 77); // source 255 skipped — sentinel survives
        } else if i == 0 {
            assert_eq!(*v, 255); // source 0 translated to the black slot
        } else {
            assert_eq!(*v, i as u8);
        }
    }
}

#[test]
fn translate_maps_source_zero_to_the_plane_black_slot() {
    // The engine transfer law (1098:0x444-0x449): source 0 is drawn black
    // ink, landing in realized slot 255 = (0,0,0) — for skip blits (actor
    // outlines/pupils/mouths) and opaque blits (backdrop outlines) alike.
    let (s, w, h) = src(&[&[0, 2], &[3, 255]]);
    let mut fb = Framebuffer::sized(2, 2);
    fb.clear(9);
    assert!(blit_indices(&mut fb, &s, w, h, 0, 0, Some(255)));
    assert_eq!(fb.plane(), &[255, 2, 3, 9]); // 0→255 black; 255 skipped
    // Opaque: source 0 still translates; a source 255 lands verbatim (real
    // backdrop art at slot 255, as pre-fold).
    let mut fb2 = Framebuffer::sized(2, 2);
    assert!(blit_indices(&mut fb2, &s, w, h, 0, 0, None));
    assert_eq!(fb2.plane(), &[255, 2, 3, 255]);
}

#[test]
fn any_part_visible_mirrors_fun_10f0_3ef8() {
    // "returns 0x100 when any part is visible" — the bool analogue.
    let (s, w, h) = src(&[&[255]]);
    let mut fb = Framebuffer::sized(1, 1);
    // A cel whose every pixel is skipped lands nothing.
    assert!(!blit_indices(&mut fb, &s, w, h, 0, 0, Some(255)));
    assert!(blit_indices(&mut fb, &s, w, h, 0, 0, None));
}
