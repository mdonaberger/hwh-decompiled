//! Indexed framebuffer + masked sprite composition (tickets 010/012 core).
//!
//! The stage canvas is 8-bit indexed; all compositing happens in palette-
//! index domain (sample source index, skip 255 = transparent, write index),
//! exactly like the engine's draw path (`FUN_10f0_3e52`). Scaling is
//! nearest-neighbor — the Win16 engine's StretchBlt/QuickDraw scaling at
//! these sizes is pixel-replicative.

use hwh_assets::palette::Palette256;

/// An indexed framebuffer: `width*height` palette indices.
#[derive(Clone)]
pub struct Frame {
    pub width: u32,
    pub height: u32,
    pub pixels: Vec<u8>,
}

impl Frame {
    pub fn new(width: u32, height: u32, fill: u8) -> Frame {
        Frame { width, height, pixels: vec![fill; (width * height) as usize] }
    }

    pub fn set(&mut self, x: i32, y: i32, idx: u8) {
        if x < 0 || y < 0 || x >= self.width as i32 || y >= self.height as i32 {
            return;
        }
        let i = y as usize * self.width as usize + x as usize;
        self.pixels[i] = idx;
    }

    /// Blit an Im08 sprite (already index-remapped, row-padding stripped)
    /// at integer scale, honoring its 255 transparency index.
    /// `dest` = top-left placement in canvas coordinates.
    pub fn blit(
        &mut self,
        sprite: &hwh_assets::Im08Image,
        dest: (i32, i32),
        scale_w: u32,
        scale_h: u32,
    ) {
        let sw = sprite.width as i32;
        let sh = sprite.height as i32;
        let pixels = &sprite.pixels;
        let stride = sprite.width as usize;
        self.blit_indices(pixels, stride, sw, sh, dest, scale_w, scale_h, true);
    }

    /// Masked blit (ticket 012): like [`blit`] but also clipped by the
    /// sprite's QuickDraw region mask — `FUN_10f0_3e52` treats the mask as a
    /// clip ("Region-based clipping" in seg 10f0; tight to the silhouette,
    /// so when the mask is absent index-255 transparency is the whole story).
    /// Anchor semantics: the sprite's (anchor_x, anchor_y) mark the
    /// feet/registration point; `dest` is that point, so the bitmap's
    /// top-left lands at `dest - (anchor_x, anchor_y)`.
    ///
    /// `clip` = scene rect `(L, T, R, B)`, R/B exclusive — the engine's
    /// scene-rect law (HH16.EXE 1020:1f10, port object `[0x62d2]` via
    /// `FUN_1098_0e39`): a dest rect with EMPTY intersection is rejected
    /// outright (nothing drawn, `FUN_10f0_3ef8` @10f0:3fa3-3fe0 return-0);
    /// a partial overlap is edge-clamped per edge, x and y independent
    /// (`FUN_1118_0de0` @1118:0de0 max/min intersect). Applied to the dest
    /// rect BEFORE the pixel loops.
    pub fn blit_masked(
        &mut self,
        sprite: &hwh_assets::Im08Image,
        anchor: (i32, i32),
        scale_w: u32,
        scale_h: u32,
        clip: (i32, i32, i32, i32),
    ) {
        let sw = sprite.width as i32;
        let sh = sprite.height as i32;
        if sw == 0 || sh == 0 || scale_w == 0 || scale_h == 0 {
            return;
        }
        let dw = scale_w as i32;
        let dh = scale_h as i32;
        // top-left of the scaled bitmap
        let ax = anchor.0 - sprite.anchor_x as i32 * dw / sw;
        let ay = anchor.1 - sprite.anchor_y as i32 * dh / sh;
        // Scene-rect clip, exact decoded math (run 20261011-1306, readout
        // 001-task-clip-decode §1/§3).
        let (cl, ct, cr, cb) = clip;
        // Empty intersection → reject the whole blit, draw nothing.
        if ax + dw <= cl || ay + dh <= ct || ax >= cr || ay >= cb {
            return;
        }
        // Partial overlap → clamp the loop bounds per edge; x and y
        // independent.
        let dx0 = ax.max(cl) - ax;
        let dy0 = ay.max(ct) - ay;
        let dx1 = (ax + dw).min(cr) - ax;
        let dy1 = (ay + dh).min(cb) - ay;
        let mut wrote = 0u32;
        for dy in dy0..dy1 {
            let sy = dy * sh / dh;
            for dx in dx0..dx1 {
                let sx = dx * sw / dw;
                // NOTE: the mask is NOT applied — the QD-region parse of the
                // c2 section is not yet trusted (actors' masks mis-parse and
                // clip everything; see region.rs). Index-255 transparency
                // alone was byte-exact for the asset dumper and is what the
                // original's blit effectively uses for these sprites.
                let idx = sprite.pixels[sy as usize * sprite.width as usize + sx as usize];
                if idx == 255 {
                    continue;
                }
                // Translate law 1098:0x444: sprite index 0 → realized
                // slot 255 = black (the 1px outline). The framebuffer's
                // slot 255 IS the realized black.
                let out = if idx == 0 { 255 } else { idx };
                self.set(ax + dx, ay + dy, out);
                wrote += 1;
            }
        }
        if std::env::var("HWH_BLIT_TRACE").is_ok() && wrote > 0 {
            eprintln!(
                "blit_trace: sprite {}x{} anchor ({},{}) dest ({},{}) -> tl ({},{}) wrote {} clip ({},{},{},{})",
                sw, sh, sprite.anchor_x, sprite.anchor_y, anchor.0, anchor.1, ax, ay, wrote, cl, ct, cr, cb
            );
        }
    }

    /// Blit raw index rows (skip 255) — accepts any source framebuffer.
    pub fn blit_frame(
        &mut self,
        src: &Frame,
        dest: (i32, i32),
        scale_w: u32,
        scale_h: u32,
    ) {
        self.blit_indices(
            &src.pixels,
            src.width as usize,
            src.width as i32,
            src.height as i32,
            dest,
            scale_w,
            scale_h,
            true, // wave-27: the translate is UNIFORM — the 8a99e8ab
                  // sprite-only split broke the demo arcade (SCNE 36 / Im08
                  // 360: golden shows the TRANSLATED index-0 ceiling ~99
                  // gray vs raw palette[0] ~159; 28 rows +33 = the whole
                  // 4.79→9.63 drift, bisected). The S4 classroom probe
                  // that validated the split carries no discriminative
                  // idx-0 bg pixels — the bioclass gate staying
                  // byte-identical under this revert is the proof.
        );
    }

    fn blit_indices(
        &mut self,
        pixels: &[u8],
        stride: usize,
        sw: i32,
        sh: i32,
        dest: (i32, i32),
        scale_w: u32,
        scale_h: u32,
        translate0: bool,
    ) {
        let dw = scale_w as i32;
        let dh = scale_h as i32;
        if sw == 0 || sh == 0 || dw == 0 || dh == 0 {
            return;
        }
        for dy in 0..dh {
            let sy = dy * sh / dh;
            for dx in 0..dw {
                let sx = dx * sw / dw;
                let idx = pixels[sy as usize * stride + sx as usize];
                if idx == 255 {
                    continue; // transparent background index
                }
                // Translate law 1098:0x444 — sprite-side only: index 0
                // draws realized black; the BACKGROUND blit is raw.
                let out = if translate0 && idx == 0 { 255 } else { idx };
                self.set(dest.0 + dx, dest.1 + dy, out);
            }
        }
    }

    /// Fill every pixel with `idx` (layer clear / band fill).
    pub fn fill(&mut self, idx: u8) {
        for p in self.pixels.iter_mut() {
            *p = idx;
        }
    }

    /// Render to RGB bytes using `palette` (for PNG output / diffing).
    pub fn to_rgb(&self, palette: &Palette256) -> Vec<u8> {
        let mut out = Vec::with_capacity(self.pixels.len() * 3);
        for &i in &self.pixels {
            let c = palette[i as usize];
            out.push(c.r);
            out.push(c.g);
            out.push(c.b);
        }
        out
    }
}

/// Double-buffer pair mirroring the original's `gDressed` (staging) and
/// `gFinal` (visible) offscreen bitmaps (`FUN_1030_0ed2`, seg 1030;
/// presentation string "Copy_gFinal_To_Window" in `FUN_1030_1e95`).
/// All drawing happens on `dressed`; `promote()` is the explicit copy the
/// original performs before the window blit.
pub struct DoubleBuffer {
    pub dressed: Frame,
    pub final_frame: Frame,
}

impl DoubleBuffer {
    pub fn new(width: u32, height: u32, fill: u8) -> DoubleBuffer {
        DoubleBuffer {
            dressed: Frame::new(width, height, fill),
            final_frame: Frame::new(width, height, fill),
        }
    }

    /// Copy gDressed -> gFinal (the original's BitBlt between the two
    /// offscreen surfaces; WM_ERASEBKGND returns TRUE so the window is
    /// never painted directly — `FUN_1030_1ee7`).
    pub fn promote(&mut self) {
        self.final_frame.pixels.copy_from_slice(&self.dressed.pixels);
    }

    /// Reset both buffers to `fill` (scene change).
    pub fn clear(&mut self, fill: u8) {
        self.dressed.fill(fill);
        self.final_frame.fill(fill);
    }
}

#[cfg(test)]
mod tests {
    use super::Frame;
    use hwh_assets::Im08Image;

    fn sprite(w: u32, h: u32, paint: impl Fn(u32, u32) -> u8) -> Im08Image {
        let pixels = (0..w * h).map(|i| paint(i % w, i / w)).collect();
        Im08Image {
            width: w,
            height: h,
            anchor_x: 0,
            anchor_y: 0,
            pixels,
            row_bytes: w as usize,
            transparent_index: Some(255),
            mask: None,
        }
    }

    #[test]
    fn blit_writes_opaque_skips_transparent() {
        // 2x2 sprite: left column opaque (1), right column transparent (255)
        let s = sprite(2, 2, |x, _| if x == 0 { 1 } else { 255 });
        let mut f = Frame::new(4, 4, 0);
        f.blit(&s, (1, 1), 2, 2);
        // scaled 2x2 -> 2x2 (scale 1): only left column written
        assert_eq!(f.pixels[1 * 4 + 1], 1);
        assert_eq!(f.pixels[1 * 4 + 2], 0); // transparent skipped, bg fill stays
    }

    #[test]
    fn blit_nearest_scaling() {
        // 2x1 sprite [1,2] scaled 4x2 -> rows of [1,1,2,2]
        let s = sprite(2, 1, |x, _| if x == 0 { 1 } else { 2 });
        let mut f = Frame::new(4, 2, 0);
        f.blit(&s, (0, 0), 4, 2);
        assert_eq!(&f.pixels[0..4], &[1, 1, 2, 2]);
        assert_eq!(&f.pixels[4..8], &[1, 1, 2, 2]);
    }

    #[test]
    fn blit_clips_at_bounds() {
        let s = sprite(3, 3, |_, _| 7);
        let mut f = Frame::new(4, 4, 0);
        f.blit(&s, (2, 2), 3, 3); // overhangs right/bottom
        assert_eq!(f.pixels[2 * 4 + 2], 7);
        assert_eq!(f.pixels[0], 0);
        // no panic, clipped silently
    }

    #[test]
    fn promote_matches_single_composite_when_static() {
        // Ticket 010 acceptance: dressing gDressed then promoting must equal
        // compositing once directly — the double buffer must not alter bytes.
        use super::DoubleBuffer;
        let s = sprite(2, 2, |x, y| (x + 2 * y + 1) as u8);
        let mut db = DoubleBuffer::new(4, 4, 0);
        db.dressed.blit(&s, (1, 1), 2, 2);
        db.promote();
        let mut direct = Frame::new(4, 4, 0);
        direct.blit(&s, (1, 1), 2, 2);
        assert_eq!(db.final_frame.pixels, direct.pixels);
    }

    #[test]
    fn promote_is_a_copy_not_a_move() {
        use super::DoubleBuffer;
        let mut db = DoubleBuffer::new(2, 2, 0);
        db.dressed.set(0, 0, 5);
        db.promote();
        assert_eq!(db.final_frame.pixels[0], 5);
        assert_eq!(db.dressed.pixels[0], 5); // dressed retains its content
    }

    #[test]
    fn blit_masked_honors_anchor() {
        // The QD-region clip is DISABLED (see blit_masked note — the c2
        // section parse is untrusted); anchor arithmetic is the load-bearing
        // behavior under test here.
        let s = Im08Image {
            width: 4,
            height: 1,
            anchor_x: 2,
            anchor_y: 1,
            pixels: vec![1, 1, 1, 255],
            row_bytes: 4,
            transparent_index: Some(255),
            mask: None,
        };
        let mut f = Frame::new(8, 4, 0);
        // anchor at (4,2): top-left = (4 - 2*4/4, 2 - 1*1/1) = (2,1);
        // clip (0,0,8,4) contains the dest rect (2..6, 1..2) — pure
        // regression guard that a containing clip changes nothing.
        f.blit_masked(&s, (4, 2), 4, 1, (0, 0, 8, 4));
        assert_eq!(f.pixels[1 * 8 + 2], 1); // x=0 opaque
        assert_eq!(f.pixels[1 * 8 + 3], 1); // x=1 opaque
        assert_eq!(f.pixels[1 * 8 + 4], 1); // x=2 opaque
        assert_eq!(f.pixels[1 * 8 + 5], 0); // x=3 transparent (255)
        assert_eq!(f.pixels[0], 0); // row above untouched
    }

    // ---- scene-rect clip law (run 20261011-1306, readout 001 §3) ----
    // FUN_10f0_3ef8: reject on empty intersection; FUN_1118_0de0: per-edge
    // clamp otherwise, x/y independent. 255 = untouched (Frame fill).

    fn opaque_sprite(w: u32, h: u32, idx: u8) -> Im08Image {
        sprite(w, h, |_, _| idx)
    }

    #[test]
    fn clip_rejects_fully_outside_on_each_side() {
        // 2x2 opaque sprite, top-left dest (2,2) on an 8x8 frame (fill 0).
        // A clip sharing only a boundary edge with the dest rect is EMPTY
        // intersection (exclusive R/B) → blit rejected, nothing drawn.
        let s = opaque_sprite(2, 2, 1);
        let cases = [
            ("left", (0, 0, 2, 8)),   // dst.L(2) >= clip.R(2)
            ("right", (4, 0, 8, 8)),  // dst.R(4) <= clip.L(4)
            ("top", (0, 0, 8, 2)),    // dst.T(2) >= clip.B(2)
            ("bottom", (0, 4, 8, 8)), // dst.B(4) <= clip.T(4)
        ];
        for (side, clip) in cases {
            let mut f = Frame::new(8, 8, 0);
            f.blit_masked(&s, (2, 2), 2, 2, clip);
            assert!(f.pixels.iter().all(|&p| p == 0), "side {side}: blit must be fully rejected");
        }
    }

    #[test]
    fn clip_clamps_partial_overlap_per_edge() {
        // 4x4 opaque sprite overhanging one edge at a time; only the
        // in-clip source region may land. x and y independent.
        let s = opaque_sprite(4, 4, 7);
        let clip = (0, 0, 8, 8);

        // left overhang: top-left (-2,0) → sprite cols 0,1 are off-clip;
        // canvas cols 0..2 = sprite cols 2,3.
        let mut f = Frame::new(8, 8, 0);
        f.blit_masked(&s, (-2, 0), 4, 4, clip);
        for y in 0..4 {
            assert_eq!(f.pixels[y * 8], 7);
            assert_eq!(f.pixels[y * 8 + 1], 7);
        }
        assert!(f.pixels[4 * 8..].iter().all(|&p| p == 0), "rows below untouched");

        // right overhang: top-left (6,0) → only sprite cols 0,1 land.
        let mut f = Frame::new(8, 8, 0);
        f.blit_masked(&s, (6, 0), 4, 4, clip);
        for y in 0..4 {
            assert_eq!(f.pixels[y * 8 + 6], 7);
            assert_eq!(f.pixels[y * 8 + 7], 7);
        }
        assert!(f.pixels[..6].iter().all(|&p| p == 0), "cols left of clip untouched");

        // top overhang: top-left (0,-2) → only sprite rows 2,3 land.
        let mut f = Frame::new(8, 8, 0);
        f.blit_masked(&s, (0, -2), 4, 4, clip);
        for x in 0..4 {
            assert_eq!(f.pixels[x], 7);
            assert_eq!(f.pixels[8 + x], 7);
        }
        assert!(f.pixels[2 * 8..].iter().all(|&p| p == 0), "rows below untouched");

        // bottom overhang: top-left (0,6) → only sprite rows 0,1 land.
        let mut f = Frame::new(8, 8, 0);
        f.blit_masked(&s, (0, 6), 4, 4, clip);
        for x in 0..4 {
            assert_eq!(f.pixels[6 * 8 + x], 7);
            assert_eq!(f.pixels[7 * 8 + x], 7);
        }
        assert!(f.pixels[..6 * 8].iter().all(|&p| p == 0), "rows above untouched");
    }

    #[test]
    fn clip_exact_fit_and_interior_unchanged() {
        let s = opaque_sprite(4, 4, 7);
        let mut expected = vec![0u8; 64];
        for y in 0..4 {
            for x in 0..4 {
                expected[y * 8 + x] = 7;
            }
        }
        // Exact fit: clip == dest rect → full write, identical to unclipped.
        let mut f = Frame::new(8, 8, 0);
        f.blit_masked(&s, (0, 0), 4, 4, (0, 0, 4, 4));
        assert_eq!(f.pixels, expected);
        // Clip larger than the sprite → full write, unchanged.
        let mut f = Frame::new(8, 8, 0);
        f.blit_masked(&s, (0, 0), 4, 4, (-100, -100, 200, 200));
        assert_eq!(f.pixels, expected);
        // Interior clip (1,1,3,3) → only the 2x2 center written.
        let mut f = Frame::new(8, 8, 0);
        f.blit_masked(&s, (0, 0), 4, 4, (1, 1, 3, 3));
        let mut expected = vec![0u8; 64];
        for y in 1..3 {
            for x in 1..3 {
                expected[y * 8 + x] = 7;
            }
        }
        assert_eq!(f.pixels, expected);
    }

    #[test]
    fn scene_clip_stops_actor_pixels_at_stage_row_273() {
        // Render-level check with the real engine constant: a sprite placed
        // straddling the scene-band bottom (stage row 273) draws rows < 273
        // and leaves rows >= 273 untouched (255) in the actor layer.
        use crate::player::SCENE_CLIP;
        let s = opaque_sprite(8, 8, 7);
        // Straddler: top-left (100,269) → would occupy rows 269..276.
        let mut f = Frame::new(640, 455, 255);
        f.blit_masked(&s, (100, 269), 8, 8, SCENE_CLIP);
        for y in 269..273 {
            for x in 100..108 {
                assert_eq!(f.pixels[y * 640 + x], 7, "row {y} < 273 must render");
            }
        }
        for y in 273..277 {
            for x in 100..108 {
                assert_eq!(f.pixels[y * 640 + x], 255, "row {y} >= 273 must stay 255");
            }
        }
        // Fully below the band: empty intersection → nothing drawn anywhere.
        let mut f = Frame::new(640, 455, 255);
        f.blit_masked(&s, (100, 273), 8, 8, SCENE_CLIP);
        assert!(f.pixels.iter().all(|&p| p == 255));
    }

    #[test]
    fn bg_blit_is_one_to_one_tall_into_the_port() {
        // Port-geometry law (run 20261011-1519, readout 001 §3): the scene
        // bg draws 1:1 tall — dest height 250 (NOT the 252-row port stretch
        // that smeared content into the chrome rows). A 500×250 source with
        // per-row markers blitted at SCENE_AT with dest 502×250 maps dest
        // row 21+k → marker k; nothing lands at rows 271+.
        use crate::player::{SCENE_AT, STAGE_H, STAGE_W};
        let mut src = Frame::new(500, 250, 255);
        for y in 0..250usize {
            for px in &mut src.pixels[y * 500..(y + 1) * 500] {
                // marker k+1 for row k: index 0 is the translate sentinel
                // (wave-27 uniform law) — never a valid data marker.
                *px = (y + 1) as u8;
            }
        }
        let mut f = Frame::new(STAGE_W, STAGE_H, 255);
        f.blit_frame(&src, SCENE_AT, 502, 250);
        for k in [0usize, 124, 248, 249] {
            for dx in [0usize, 250, 501] {
                assert_eq!(
                    f.pixels[(21 + k) * 640 + 69 + dx],
                    (k + 1) as u8,
                    "dest row {} must show bg row {k}",
                    21 + k
                );
            }
        }
        // x-fill 500→502: the widest column still comes from src col 499.
        assert_eq!(f.pixels[21 * 640 + 69 + 501], 1);
        // Content ends at row 270 (exclusive) — chrome rows stay clear here;
        // the band itself is painted by player::paint_chrome_band.
        for y in [271usize, 272, 273, 300] {
            for x in [69usize, 300, 570] {
                assert_eq!(f.pixels[y * 640 + x], 255, "row {y} must stay 255");
            }
        }
    }
}

#[cfg(test)]
mod w38_tests {
    use super::*;
    #[test]
    fn blit_16186_at_105_123_marks_pixels() {
        let dir = std::path::Path::new("../../../iso_extract");
        let lib = hwh_assets::rsrc::ResourceLibrary::load_dir(dir).unwrap();
        let data = lib.resource(b"Im08", 16186).expect("16186 exists");
        let p = hwh_assets::im08::decode(data).expect("decodes");
        let mut fb = Frame::new(640, 455, 0);
        fb.fill(0);
        fb.blit_masked(&p, (105 + p.anchor_x as i32, 123 + p.anchor_y as i32), p.width.max(1), p.height.max(1), (0, 0, 640, 455));
        let changed = fb.pixels.iter().filter(|&&v| v != 0).count();
        println!("piece {}x{} anchor ({},{}) nonbg px after blit: {}", p.width, p.height, p.anchor_x, p.anchor_y, changed);
        assert!(changed > 0, "blit wrote nothing!");
    }
}
