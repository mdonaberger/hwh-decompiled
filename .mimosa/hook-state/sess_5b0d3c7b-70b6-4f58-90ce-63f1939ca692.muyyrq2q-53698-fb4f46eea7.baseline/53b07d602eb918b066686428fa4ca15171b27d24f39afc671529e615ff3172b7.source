//! Im08 sprite decoder.
//!
//! Im08 is Theatrix's custom 8-bit indexed image format. Header (44 bytes):
//!   [0x00] i16 BE anchor_y
//!   [0x02] i16 BE anchor_x
//!   [0x04] i16 BE height
//!   [0x06] i16 BE width
//!   [0x08] u32 BE 0x00000101 (version/depth marker)
//!   [0x0C] u32 LE c1_offset (pixel data offset, usually 44)
//!   ...
//!   [0x20] u32 LE c1_size (compressed pixel data length)
//!   [0x24] u32 LE c2_offset (mask/region data offset)
//!   [0x28] u32 LE c2_size  (mask/region data length)
//!
//! Pixel data is a single PackBits stream, rows padded to 4-byte boundaries
//! (rowBytes = (width + 3) & !3). After decompression we strip the per-row
//! padding, keeping only `width` bytes per row.
//!
//! Color mapping: pixel index 0 (the sprite outline) maps to realized palette
//! slot 255 (black). Index 255 is the transparent background. All other indices
//! map directly. This is the engine behavior from the decompiled table[0]=0xFF.

use crate::byter;
use crate::palette::Rgb;
use crate::packbits;

pub struct Im08Image {
    pub width: u32,
    pub height: u32,
    pub pixels: Vec<u8>, // width*height palette indices
    pub transparent_index: Option<u8>,
}

pub fn decode(data: &[u8], palette: &[Rgb; 256]) -> Option<Im08Image> {
    if data.len() < 44 {
        return None;
    }
    // Sanity-check the version/depth marker at [0x08]. Every valid Im08 has 0x00000101.
    let version = byter::u32be_at(data, 8)?;
    if version != 0x00000101 {
        return None;
    }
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

    let row_bytes = ((width as usize + 3) & !3) as usize;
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
            // Apply the index remap: 0 → 255 (outline → black), keep everything else.
            for &v in row {
                pixels.push(if v == 0 { 255 } else { v });
            }
        }
        // Pad the row if the decompressed data was short.
        for _ in avail..width as usize {
            pixels.push(255);
        }
    }

    // index 255 is the transparent background.
    let _ = palette; // palette is applied at PNG-write time; here we just store indices.
    Some(Im08Image {
        width,
        height,
        pixels,
        transparent_index: Some(255),
    })
}
