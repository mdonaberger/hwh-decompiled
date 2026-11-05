// law: readout 003 §1.3 (rendering model) — the engine truth is an 8-bit
// palette-INDEX plane; `Framebuffer` owns the 640×455 stage plane (geometry:
// golden-chain derived — bioclass resampler `--resampleHeightWidth 455 640`,
// golden/baselines/bioclass.meta.json:7, and the demo window crop
// 316,84,957,539 = 641×455 — readout 003 §2.7 NOT-grounded #6, so [VERIFY]-
// grade geometry, kept as named constants, never silently inlined).
//
// `Palette` is MUTABLE engine state: the WmTimer body is the deferred
// rect-batch drain + palette-half reload — FUN_1098_015b (HH16.EXE),
// decomp/src/engine/window_manager.cpp:163-171 — so palette animation must
// stay representable; the index plane never bakes colors in.
//
// Colors come from the realized clut 999 palette (hwh-assets::palette::realize;
// FUN_10f8_05e4/048c/0371 swap law, NOT annotated in decomp — readout 003
// §2.3 NOT-grounded #2; oracle-locked by the corpus PLTEs). Index semantics:
// 255 = transparent (or translated outline black after a skip blit — no
// collision: a skipped 255 source pixel is never written); the source-0 →
// slot-255 translate is the engine's sprite transfer law (1098:0x444-0x449),
// applied in the blit (hwh-host::blit), not here and not at decode.
#![allow(dead_code)]

use hwh_assets::palette;
use hwh_assets::Rgb;

/// Stage-plane width in pixels.
///
/// law: [VERIFY] — 640 from the golden resampler chain
/// (golden/baselines/bioclass.meta.json:7 `--resampleHeightWidth 455 640`;
/// demo crop width 957-316=641 inclusive-exclusive). The window-creation asm
/// (FUN_1098/1030 params, readout 003 §2.7 #6) has not pinned it yet.
pub const STAGE_W: u16 = 640;

/// Stage-plane height in pixels (law: see [`STAGE_W`]).
pub const STAGE_H: u16 = 455;

/// The 8-bit index plane. Not a color bitmap — indices through [`Palette`] only.
#[derive(Debug, Clone)]
pub struct Framebuffer {
    width: u16,
    height: u16,
    plane: Vec<u8>,
}

impl Framebuffer {
    /// A zeroed (index 0) plane.
    pub fn new() -> Framebuffer {
        Framebuffer::sized(STAGE_W, STAGE_H)
    }

    /// A zeroed plane of an explicit size (tests, off-stage sub-planes).
    pub fn sized(width: u16, height: u16) -> Framebuffer {
        Framebuffer {
            width,
            height,
            plane: vec![0u8; width as usize * height as usize],
        }
    }

    pub fn width(&self) -> u16 {
        self.width
    }

    pub fn height(&self) -> u16 {
        self.height
    }

    pub fn plane(&self) -> &[u8] {
        &self.plane
    }

    pub fn plane_mut(&mut self) -> &mut [u8] {
        &mut self.plane
    }

    /// Fill the whole plane with one index.
    pub fn clear(&mut self, index: u8) {
        self.plane.fill(index);
    }

    /// Index at (x, y); `None` outside the plane.
    pub fn index(&self, x: i32, y: i32) -> Option<u8> {
        if x < 0 || y < 0 || x >= self.width as i32 || y >= self.height as i32 {
            return None;
        }
        Some(self.plane[y as usize * self.width as usize + x as usize])
    }

    /// Copy a rectangular region out of the plane, row-major, row width `w`.
    /// Region query for tests/assertions; clipped to the plane.
    pub fn region(&self, x: i32, y: i32, w: u32, h: u32) -> Vec<u8> {
        let mut out = vec![0u8; (w * h) as usize];
        for row in 0..h as i32 {
            for col in 0..w as i32 {
                if let Some(v) = self.index(x + col, y + row) {
                    out[(row * w as i32 + col) as usize] = v;
                }
            }
        }
        out
    }
}

impl Default for Framebuffer {
    fn default() -> Self {
        Framebuffer::new()
    }
}

/// The realized palette: 256 RGB entries, mutable engine state (see module
/// header — WmTimer palette-half reload, FUN_1098_015b).
#[derive(Debug, Clone)]
pub struct Palette {
    entries: [Rgb; 256],
}

impl Palette {
    /// Realize from a raw clut 999 (the FUN_10f8_05e4/048c/0371 swap law,
    /// carrier hollywood-asset-dumper/src/palette.rs:34-99 ported in
    /// hwh-assets::palette::realize).
    pub fn from_clut(clut: &[Rgb; 256]) -> Palette {
        Palette {
            entries: palette::realize(clut),
        }
    }

    /// Take the store's already-realized palette (hwh-assets realizes at
    /// Assets::open; same law, no second realization).
    pub fn from_realized(realized: &[Rgb; 256]) -> Palette {
        Palette {
            entries: *realized,
        }
    }

    pub fn entries(&self) -> &[Rgb; 256] {
        &self.entries
    }

    /// Palette animation seam (the WmTimer "palette-half reload" half):
    /// overwrite one entry. The index plane needs no repaint for this —
    /// colors are resolved at present time.
    pub fn set_entry(&mut self, index: u8, rgb: Rgb) {
        self.entries[index as usize] = rgb;
    }
}
