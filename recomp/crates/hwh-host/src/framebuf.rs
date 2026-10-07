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
}
