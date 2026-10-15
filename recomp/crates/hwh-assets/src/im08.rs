//! Im08 sprite decoder.
//!
//! Ported from `hollywood-asset-dumper/src/im08.rs` (proven: 10,972 images
//! pixel-perfect against the original palette), extended with the anchor
//! metadata and mask-section parsing the engine needs (the dumper's PNG
//! pipeline drops them; the renderer needs both).
//!
//! Im08 is Theatrix's custom 8-bit indexed image format. Header (44 bytes,
//! mixed endianness):
//!   [0x00] i16 BE anchor_y
//!   [0x02] i16 BE anchor_x
//!   [0x04] i16 BE height
//!   [0x06] i16 BE width     — dimensions stored directly, NOT a Mac Rect
//!   [0x08] u32 BE 0x00000101 (version/depth marker)
//!   [0x0C] u32 LE c1_offset (pixel data offset, usually 44)
//!   [0x10] u32 LE mask rgnSize equivalent (= c2_size + 10)
//!   [0x14] u32 LE (observed: 0x00000000; ACTORS1 samples)
//!   [0x18] u16 LE height (repeat), [0x1A] u16 LE width-related (observed varies)
//!   [0x20] u32 LE c1_size (compressed pixel data length)
//!   [0x24] u32 LE c2_offset (mask/region data offset)
//!   [0x28] u32 LE c2_size  (mask/region data length)
//!
//! Pixel data is a single PackBits stream, rows padded to 4-byte boundaries
//! (`row_bytes = (width + 3) & !3`). We decompress to the padded layout and
//! strip per-row padding, keeping `width` bytes per row.
//!
//! Color mapping (engine behavior, decompiled `table[0]=0xFF`): pixel index 0
//! (the sprite outline) maps to realized palette slot 255 (black). Index 255
//! is the transparent background. All other indices map directly.

use crate::byter;
use crate::packbits;
use crate::region::QdRegion;

pub struct Im08Image {
    pub width: u32,
    pub height: u32,
    pub anchor_x: i16,
    pub anchor_y: i16,
    /// Palette indices, `width*height`, per-row padding stripped.
    pub pixels: Vec<u8>,
    /// Bytes per row in the original padded layout — `(width + 3) & !3`.
    pub row_bytes: usize,
    pub transparent_index: Option<u8>,
    /// Parsed mask region (None if absent or unparseable).
    pub mask: Option<QdRegion>,
}

pub fn decode(data: &[u8]) -> Option<Im08Image> {
    if data.len() < 44 {
        return None;
    }
    // Sanity-check the version/depth marker at [0x08]. Every valid Im08 has 0x00000101.
    let version = byter::u32be_at(data, 8)?;
    if version != 0x00000101 {
        return None;
    }
    let anchor_y = byter::i16be_at(data, 0)?;
    let anchor_x = byter::i16be_at(data, 2)?;
    let height = byter::i16be_at(data, 4)? as i32;
    let width = byter::i16be_at(data, 6)? as i32;
    if width <= 0 || height <= 0 || width > 4096 || height > 4096 {
        return None;
    }
    let width = width as u32;
    let height = height as u32;

    let c1_offset = byter::u32le_at(data, 12)? as usize;
    let c1_size = byter::u32le_at(data, 32)? as usize;
    if c1_offset + c1_size > data.len() {
        return None;
    }

    let row_bytes = (width as usize + 3) & !3;
    let pix_data = &data[c1_offset..c1_offset + c1_size];
    let raw = packbits::decompress(pix_data, height as usize * row_bytes);

    // Strip per-row padding: keep only `width` bytes per row.
    let mut pixels = Vec::with_capacity((width * height) as usize);
    for y in 0..height as usize {
        let row_start = y * row_bytes;
        // How many bytes are actually available in the decompressed buffer for this row?
        let avail = raw.len().saturating_sub(row_start).min(width as usize);
        if avail > 0 {
            let row = &raw[row_start..row_start + avail];
            // Indices stay RAW: 0 is a drawn color (the engine's translate
            // law 1098:0x444-0x449 maps sprite index 0 → realized slot 255
            // = black — the 1px body outline), 255 is the transparent
            // filler. The old 0→255 fold erased every outline pixel.
            for &v in row {
                pixels.push(v);
            }
        }
        // Pad the row if the decompressed data was short.
        for _ in avail..width as usize {
            pixels.push(255);
        }
    }

    // Mask section: QuickDraw region data without its 10-byte header (see region.rs).
    let c2_offset = byter::u32le_at(data, 36)? as usize;
    let c2_size = byter::u32le_at(data, 40)? as usize;
    let mask = if c2_size > 0 && c2_offset + c2_size <= data.len() {
        QdRegion::parse(&data[c2_offset..c2_offset + c2_size])
    } else {
        None
    };

    // index 255 is the transparent background.
    Some(Im08Image {
        width,
        height,
        anchor_x,
        anchor_y,
        pixels,
        row_bytes,
        transparent_index: Some(255),
        mask,
    })
}
