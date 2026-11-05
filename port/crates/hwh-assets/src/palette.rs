// law: hollywood-asset-dumper/src/palette.rs:1-107 — the palette-realization
// law, ported near-1:1 (README.md:55,90 designates the carrier).
//
// The Mac `clut 999` defines 256 colors, but the Win16 engine does NOT
// render sprites through it directly. At startup it "realizes" the palette
// the same way every 256-color Windows app does: it forces the 20 reserved
// system colors into canonical slots 1–9 and 246–254 by finding the nearest
// game color (Manhattan distance, FUN_10f8_0371) and swapping entries.
// Outcome law: README.md:84-90 — e.g. clut[80] (#b70000 dark red) is nearest
// the system dark-red target, so it lands in slot 1 and slot 80 receives the
// off-white; eye-whites (index 80) render white. Outline index 0 maps to
// realized slot 255 (black) at sprite-decode time (im08.rs).
//
// decomp provenance flag: this algorithm is NOT annotated in decomp/src
// (seg 10f8 is glossed as "Memory Buffer Roster" elsewhere); the swap
// FUN_10f8_05e4, its target table FUN_10f8_048c and the distance
// FUN_10f8_0371 are cited by the carrier's own header comments (HH16.EXE).
// Readout 003 §2.3 NOT-grounded #2 — correctness is oracle-locked by the
// realized PLTE byte-equality across the whole extracted corpus.
#![allow(dead_code)]

#[derive(Clone, Copy, Default, Debug)]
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
/// Returns a new 256-entry palette. The blit then translates sprite source
/// index 0 to the black slot 255 (engine sprite transfer, 1098:0x444-0x449 —
/// hwh-host/src/blit.rs) so outlines render black; the decode stays raw.
pub fn realize(clut: &[Rgb; 256]) -> [Rgb; 256] {
    let mut pal = *clut;
    let targets = reserved_targets();
    let mut used: Vec<bool> = vec![false; 256];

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

/// Grayscale fallback used if the master palette can't be loaded.
pub fn grayscale_fallback() -> [Rgb; 256] {
    let mut pal = [Rgb::default(); 256];
    for (i, c) in pal.iter_mut().enumerate() {
        *c = Rgb::new(i as u8, i as u8, i as u8);
    }
    pal
}
