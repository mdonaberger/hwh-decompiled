//! Palette handling: the master clut and the Windows palette realization.
//!
//! Ported from `hollywood-asset-dumper/src/palette.rs` — do NOT simplify the
//! swap cascade (nearest-match order and swap direction are load-bearing).
//!
//! The Mac `clut 999` defines 256 colors, but the Win16 engine does NOT render
//! sprites through it directly. At startup it *realizes* the palette the same
//! way every 256-color Windows app does: it forces the 20 reserved system
//! colors into their canonical slots (indices 1–9 and 246–254) by finding the
//! nearest game color and swapping entries (`FUN_10f0_02b6`, RE'd from
//! `FUN_10f8_05e4`).
//!
//! This displacement cascade is what fixes actor colors:
//!   - clut[80] (#b70000 dark red) is nearest to the system "dark red" target,
//!     so it gets swapped into slot 1, and slot 80 receives whatever was at
//!     slot 1 (#f5f5f5 off-white). That's why eye-whites (index 80) render white.
//!   - Similarly the outline (index 0) maps to realized slot 255 (black) via
//!     the im08 decoder's index remap.

use crate::byter;

#[derive(Clone, Copy, Default, Debug, PartialEq, Eq)]
pub struct Rgb {
    pub r: u8,
    pub g: u8,
    pub b: u8,
}

impl Rgb {
    pub const fn new(r: u8, g: u8, b: u8) -> Self {
        Self { r, g, b }
    }
}

pub type Palette256 = [Rgb; 256];

/// The 18 target colors for the Windows reserved palette slots (1–9, 246–254).
/// Slots 0 and 255 are handled separately (0→black, 255→white/black).
/// These values were extracted from HH16.EXE's string segment (the tables
/// referenced by FUN_10f8_048c).
fn reserved_targets() -> [(usize, Rgb); 18] {
    [
        (1, Rgb::new(191, 0, 0)),
        (2, Rgb::new(0, 191, 0)),
        (3, Rgb::new(191, 191, 0)),
        (4, Rgb::new(0, 0, 191)),
        (5, Rgb::new(191, 0, 191)),
        (6, Rgb::new(0, 191, 191)),
        (7, Rgb::new(192, 192, 192)),
        (8, Rgb::new(192, 220, 192)),
        (9, Rgb::new(164, 200, 240)),
        (246, Rgb::new(255, 251, 240)),
        (247, Rgb::new(160, 160, 164)),
        (248, Rgb::new(128, 128, 128)),
        (249, Rgb::new(255, 0, 0)),
        (250, Rgb::new(0, 255, 0)),
        (251, Rgb::new(255, 255, 0)),
        (252, Rgb::new(0, 0, 255)),
        (253, Rgb::new(255, 0, 255)),
        (254, Rgb::new(0, 255, 255)),
    ]
}

/// Manhattan distance between two colors (matches FUN_10f8_0371).
fn manhattan(a: Rgb, b: Rgb) -> i32 {
    (a.r as i32 - b.r as i32).abs()
        + (a.g as i32 - b.g as i32).abs()
        + (a.b as i32 - b.b as i32).abs()
}

/// Realize the palette: swap the 18 reserved system colors into their canonical
/// slots via nearest-match, mirroring the engine's FUN_10f8_05e4 / FUN_10f8_048c.
///
/// Returns a new 256-entry palette. The caller then maps sprite pixel index 0
/// to slot 255 (see im08::decode) so outlines render black.
pub fn realize(clut: &Palette256) -> Palette256 {
    let mut pal = *clut;
    let targets = reserved_targets();
    let mut used = [false; 256];

    for &(slot, target) in &targets {
        // Find the nearest unused palette entry to the target color.
        // Skip index 0 and 255 (handled separately) and the slot itself.
        let mut best = None;
        let mut best_dist = i32::MAX;
        for idx in 1..255 {
            if used[idx] || idx == slot {
                continue;
            }
            let d = manhattan(pal[idx], target);
            if d < best_dist {
                best_dist = d;
                best = Some(idx);
            }
        }
        if let Some(found) = best {
            if found != slot {
                pal.swap(slot, found);
                used[slot] = true;
            }
        }
    }

    pal
}

/// Decode a `clut` resource body: u16-seed + u16 count(-1), then entries of
/// {u16 index, u16 R, u16 G, u16 B} all big-endian. Returns 256 entries
/// (missing tail entries default to black, matching the dumper).
pub fn decode_clut(data: &[u8]) -> Option<Palette256> {
    if data.len() < 8 {
        return None;
    }
    let count = (byter::u16be_at(data, 6)? as usize) + 1;
    let mut pal = [Rgb::default(); 256];
    for c in 0..count.min(256) {
        let off = 8 + c * 8;
        if off + 8 > data.len() {
            break;
        }
        // entry: value(u16), R(u16), G(u16), B(u16) — all big-endian
        let r = byter::u16be_at(data, off + 2)?;
        let g = byter::u16be_at(data, off + 4)?;
        let b = byter::u16be_at(data, off + 6)?;
        pal[c] = Rgb {
            r: (r >> 8) as u8,
            g: (g >> 8) as u8,
            b: (b >> 8) as u8,
        };
    }
    Some(pal)
}

/// Grayscale fallback used if the master palette can't be loaded.
pub fn grayscale_fallback() -> Palette256 {
    let mut pal = [Rgb::default(); 256];
    for (i, c) in pal.iter_mut().enumerate() {
        *c = Rgb::new(i as u8, i as u8, i as u8);
    }
    pal
}

#[cfg(test)]
mod tests {
    use super::{grayscale_fallback, realize, Rgb};

    #[test]
    fn realization_fixes_eye_whites() {
        // Build a clut resembling the master: slot 1 off-white, slot 80 dark red.
        let mut clut = grayscale_fallback();
        clut[1] = Rgb::new(0xF5, 0xF5, 0xF5); // off-white
        clut[80] = Rgb::new(0xB7, 0x00, 0x00); // dark red
        let pal = realize(&clut);
        // Dark red must land in slot 1; slot 80 receives the off-white.
        assert_eq!(pal[1], Rgb::new(0xB7, 0x00, 0x00));
        assert_eq!(pal[80], Rgb::new(0xF5, 0xF5, 0xF5));
    }
}
