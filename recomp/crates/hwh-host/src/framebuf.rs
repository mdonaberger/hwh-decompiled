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
        self.blit_indices(pixels, stride, sw, sh, dest, scale_w, scale_h);
    }

    /// Masked blit (ticket 012): like [`blit`] but also clipped by the
    /// sprite's QuickDraw region mask — `FUN_10f0_3e52` treats the mask as a
    /// clip ("Region-based clipping" in seg 10f0; tight to the silhouette,
    /// so when the mask is absent index-255 transparency is the whole story).
    /// Anchor semantics: the sprite's (anchor_x, anchor_y) mark the
    /// feet/registration point; `dest` is that point, so the bitmap's
    /// top-left lands at `dest - (anchor_x, anchor_y)`.
    pub fn blit_masked(
        &mut self,
        sprite: &hwh_assets::Im08Image,
        anchor: (i32, i32),
        scale_w: u32,
        scale_h: u32,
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
        for dy in 0..dh {
            let sy = dy * sh / dh;
            for dx in 0..dw {
                let sx = dx * sw / dw;
                if let Some(mask) = &sprite.mask {
                    if !mask.contains(sx as u16, sy as u16) {
                        continue;
                    }
                }
                let idx = sprite.pixels[sy as usize * sprite.width as usize + sx as usize];
                if idx == 255 {
                    continue;
                }
                self.set(ax + dx, ay + dy, idx);
            }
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
                self.set(dest.0 + dx, dest.1 + dy, idx);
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
    fn blit_masked_honors_region_and_anchor() {
        use hwh_assets::region::QdRegion;
        // 4x4 sprite, all index 1, but mask keeps only column band x=1..3 on row 0
        let mask_words = [0u16, 1, 3, 0x7FFF, 0x7FFF];
        let mask_data: Vec<u8> = mask_words.iter().flat_map(|w| w.to_le_bytes()).collect();
        let mask = QdRegion::parse(&mask_data).unwrap();
        let s = Im08Image {
            width: 4,
            height: 1,
            anchor_x: 2,
            anchor_y: 1,
            pixels: vec![1; 4],
            row_bytes: 4,
            transparent_index: Some(255),
            mask: Some(mask),
        };
        let mut f = Frame::new(8, 4, 0);
        // anchor at (4,2): top-left = (4 - 2*4/4, 2 - 1*1/1) = (2,1)
        f.blit_masked(&s, (4, 2), 4, 1);
        // mask keeps sprite x=1..3 on row 0, so canvas x = 2+1=3 .. 2+2=4
        assert_eq!(f.pixels[1 * 8 + 3], 1); // x=1 in span
        assert_eq!(f.pixels[1 * 8 + 4], 1); // x=2 in span
        assert_eq!(f.pixels[1 * 8 + 2], 0); // x=0 masked out, untouched
        assert_eq!(f.pixels[1 * 8 + 5], 0); // x=3 masked out (span end exclusive), untouched
        assert_eq!(f.pixels[0], 0); // row above untouched
    }
}
