// law: the FUN_10f0 blit family (HH16.EXE) — BlitDest @ 10f0:3e52
// (FUN_10f0_3e52, body hh16_raw.c:33543; dest rect from viewobj xy + cache
// offsets, w/h from cache) and BlitAnimated @ 10f0:3ef8 (FUN_10f0_3ef8, body
// hh16_raw.c:33576; dest = xy + cache offsets, CLIPPED against the dirty-rect
// param, "returns 0x100 when any part is visible") —
// decomp/src/engine/sprite_renderer.cpp:14-15, 79-97.
//
// Transparency law: index 255 is the transparent index (Im08 law — the
// decompiled table[0]=0xFF; hwh-assets/src/im08.rs header). The engine's
// sprite translate (1098:0x444-0x449) maps SOURCE index 0 → realized slot
// 255 on transfer — slot 255 is pure black (palette.rs realize law:
// realized[255] = (0,0,0), realized[0] = white) — so the translate lives
// HERE, at the transfer, exactly where the engine does it. Index 0 is
// drawn black ink (outlines, pupils, mouths — scout-gusdiff §1); the old
// port folded it into 255 at DECODE time instead, which erased every
// index-0 pixel of every skip-blitted cel.
//
// This module is the index-plane analogue of that family: skip the source
// 255 (the mask), translate source 0 → plane 255 on write, hard clipping
// against the plane bounds, NO allocation in the blit loop (the engine
// blits in place into the offscreen buffer), and the any-part-visible
// result of FUN_10f0_3ef8. No collision: a skipped 255 source pixel is
// never written, so plane 255 after a blit means only "translated outline
// black" (or an opaque backdrop's own 255 art, which lands verbatim under
// skip=None just as it did pre-fold).
#![allow(dead_code)]

use crate::framebuffer::Framebuffer;
use hwh_assets::Im08Image;

/// Blit an index rect into the plane with clipping and a transparent index.
///
/// `src` is `src_w * src_h` indices, row-major. Pixels equal to `skip` are
/// not written (`Some(255)` for actor/prop cels per the Im08 law, `None` for
/// opaque backdrop cels). Source index 0 is TRANSLATED to plane 255 on write
/// (the engine's sprite transfer, 1098:0x444-0x449 — realized slot 255 is
/// black, realized slot 0 is white), for skip and opaque blits alike.
/// Returns `true` when at least one pixel landed — the FUN_10f0_3ef8
/// "returns 0x100 when any part is visible" analogue.
///
/// No allocation: the loop writes straight into the destination plane.
pub fn blit_indices(
    dst: &mut Framebuffer,
    src: &[u8],
    src_w: u32,
    src_h: u32,
    x0: i32,
    y0: i32,
    skip: Option<u8>,
) -> bool {
    debug_assert_eq!(src.len(), (src_w as usize) * (src_h as usize));
    let mut any = false;
    let dst_w = dst.width() as usize;
    let dst_h = dst.height() as i32;
    let plane = dst.plane_mut();
    for row in 0..src_h as i32 {
        let dy = y0 + row;
        if dy < 0 || dy >= dst_h {
            continue;
        }
        let row_start = row as u32 * src_w;
        for col in 0..src_w as i32 {
            let v = src[(row_start + col as u32) as usize];
            if Some(v) == skip {
                continue;
            }
            let dx = x0 + col;
            if dx < 0 || dx >= dst_w as i32 {
                continue;
            }
            // The engine translate: source 0 lands in the plane's black slot
            // (1098:0x444-0x449; skip tests the SOURCE index, the translate
            // happens at transfer).
            plane[dy as usize * dst_w + dx as usize] = if v == 0 { 255 } else { v };
            any = true;
        }
    }
    any
}

/// Blit a decoded Im08 cel (skip-255, see module header) at (x0, y0).
pub fn blit_cel(dst: &mut Framebuffer, cel: &Im08Image, x0: i32, y0: i32) -> bool {
    blit_indices(
        dst,
        &cel.pixels,
        cel.width,
        cel.height,
        x0,
        y0,
        cel.transparent_index,
    )
}

/// THE UI-CHROME BLIT: skip `skip` and write source indices VERBATIM — NO
/// 0→255 ink translate. The editor's dialog art (MAIN.RF Im08 11/948/943/
/// 10/13) carries its stripe field as source index 0, and the UI palette
/// realizes slot 0 as the dialog's WHITE surface (realized[0] = white,
/// palette.rs) — the engine's ink translate would blacken the whole field
/// (the fat black bars the owner flagged on editor-05). Source 255 (the
/// white-box placeholders) is skipped, so the caller still fills those
/// rects (the metal tile + the measured white boxes).
pub fn blit_ui_indices(
    dst: &mut Framebuffer,
    src: &[u8],
    src_w: u32,
    src_h: u32,
    x0: i32,
    y0: i32,
    skip: Option<u8>,
) -> bool {
    debug_assert_eq!(src.len(), (src_w as usize) * (src_h as usize));
    let mut any = false;
    let dst_w = dst.width() as usize;
    let dst_h = dst.height() as i32;
    let plane = dst.plane_mut();
    for row in 0..src_h as i32 {
        let dy = y0 + row;
        if dy < 0 || dy >= dst_h {
            continue;
        }
        let row_start = row as u32 * src_w;
        for col in 0..src_w as i32 {
            let v = src[(row_start + col as u32) as usize];
            if Some(v) == skip {
                continue;
            }
            let dx = x0 + col;
            if dx < 0 || dx >= dst_w as i32 {
                continue;
            }
            plane[dy as usize * dst_w + dx as usize] = v;
            any = true;
        }
    }
    any
}
