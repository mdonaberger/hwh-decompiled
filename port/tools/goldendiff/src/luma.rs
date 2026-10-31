//! BT.601 luma in the frozen-baseline convention:
//! `Y = 0.299R + 0.587G + 0.114B`, rounded half-up to u8.
//!
//! The integer form `(299R + 587G + 114B + 500) / 1000` is exact-equivalent
//! to f32 `.round()` for u8 inputs (every term is integral; the +500 is the
//! round-half-up bias, matching f32 round-half-away-from-zero on
//! non-negative sums). Both sides of the comparison (golden BMP via sips,
//! port PNG via the strict dialect reader) go through this one function.

/// 8-bit luma grid, row-major.
#[derive(Debug, Clone)]
pub struct Luma {
    pub width: u32,
    pub height: u32,
    pub rows: Vec<u8>, // width*height
}

impl Luma {
    pub fn get(&self, x: u32, y: u32) -> u8 {
        self.rows[(y * self.width + x) as usize]
    }

    /// Build from an RGB triple iterator in row-major order.
    pub fn from_rgb(width: u32, height: u32, px: &mut dyn Iterator<Item = (u8, u8, u8)>) -> Luma {
        let mut rows = Vec::with_capacity((width * height) as usize);
        for _ in 0..(width * height) {
            let (r, g, b) = px.next().expect("rgb iterator short");
            rows.push(luma(r, g, b));
        }
        Luma {
            width,
            height,
            rows,
        }
    }
}

pub fn luma(r: u8, g: u8, b: u8) -> u8 {
    ((299 * r as u32 + 587 * g as u32 + 114 * b as u32 + 500) / 1000) as u8
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn integer_form_equals_f32_rounding() {
        for r in [0u8, 1, 7, 33, 128, 200, 255] {
            for g in [0u8, 2, 64, 129, 254, 255] {
                for b in [0u8, 3, 90, 199, 255] {
                    let f = (0.299 * r as f64 + 0.587 * g as f64 + 0.114 * b as f64).round() as u32;
                    assert_eq!(luma(r, g, b) as u32, f, "r={} g={} b={}", r, g, b);
                }
            }
        }
    }

    #[test]
    fn known_values() {
        assert_eq!(luma(0, 0, 0), 0);
        assert_eq!(luma(255, 255, 255), 255);
        // 0.299*255 = 76.245 -> 76
        assert_eq!(luma(255, 0, 0), 76);
        // 0.587*255 = 149.685 -> 150
        assert_eq!(luma(0, 255, 0), 150);
        // 0.114*255 = 29.07 -> 29
        assert_eq!(luma(0, 0, 255), 29);
    }

    #[test]
    fn grid_row_major_access() {
        let px = vec![(0u8, 0, 0), (255, 255, 255), (255, 0, 0), (0, 0, 255)];
        let g = Luma::from_rgb(2, 2, &mut px.into_iter());
        assert_eq!((g.width, g.height), (2, 2));
        assert_eq!(g.get(0, 0), 0);
        assert_eq!(g.get(1, 0), 255);
        assert_eq!(g.get(0, 1), 76);
        assert_eq!(g.get(1, 1), 29);
    }
}
