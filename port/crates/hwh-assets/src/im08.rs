// law: hollywood-asset-dumper/src/im08.rs:1-88 — Theatrix Im08 8-bit indexed
// image decoder, ported near-1:1, extended with the anchor metadata and
// mask-section parsing the renderer needs (the dumper's PNG pipeline drops
// them; see region.rs). Header (44 bytes, mixed endianness):
//   [0x00] i16 BE anchor_y   [0x02] i16 BE anchor_x
//   [0x04] i16 BE height     [0x06] i16 BE width
//   [0x08] u32 BE 0x00000101 (version/depth marker)
//   [0x0C] u32 LE c1_offset (pixel data offset, usually 44)
//   [0x20] u32 LE c1_size    [0x24] u32 LE c2_offset (mask/region)
//   [0x28] u32 LE c2_size
// Pixels are one continuous PackBits stream; rowBytes = (width+3) & !3,
// per-row padding stripped after decompress.
//
// COLOR LAW: indices stay RAW. 0 is a DRAWN color — the engine's sprite
// translate (1098:0x444-0x449) maps sprite index 0 → realized slot 255 and
// palette.rs realizes slot 255 = (0,0,0) black — so the translate belongs to
// the blit (hwh-host/src/blit.rs), not the decode. 255 is the transparent
// filler (realized slot 255 is also where the translate lands; no collision:
// a skip-255 blit never writes a 255 source pixel). The dumper's PNG export
// folds 0→255 (hollywood-asset-dumper/src/im08.rs:69-71) — that fold is the
// extracted/** corpus convention, NOT engine behavior; the old port regressed
// it into the decode and erased every outline pixel of the index-0 art
// (designs 15/16/20: Susan's pupils/mouths, Gary's armed eyes, Stella's whole
// outline + her pure-black mouth bands — scout-gusdiff §1).
//
// decomp provenance: SpriteLoad FUN_10f0_2a0f / SpriteReady FUN_10f0_2a32
// (HH16.EXE) — decomp/src/engine/sprite_renderer.cpp:54-63; blit laws
// FUN_10f0_3ef8/3e52 (:14-15, 99-103).
#![allow(dead_code)]

use crate::byter;
use crate::packbits;
use crate::region::QdRegion;

#[derive(Clone)]
pub struct Im08Image {
    pub width: u32,
    pub height: u32,
    pub anchor_x: i16,
    pub anchor_y: i16,
    /// Palette indices, `width*height`, per-row padding stripped. RAW: 0 is
    /// drawn black (translate at blit), 255 is the transparent filler.
    pub pixels: Vec<u8>,
    /// Bytes per row in the original padded layout — `(width + 3) & !3`.
    pub row_bytes: usize,
    pub transparent_index: Option<u8>,
    /// Parsed mask region (None if the section is absent or unparseable).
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
            // Indices stay RAW: 0 is a drawn color (the engine's sprite
            // translate 1098:0x444-0x449 maps it to realized slot 255 =
            // (0,0,0) black at blit time — hwh-host/src/blit.rs), 255 is the
            // transparent filler. The old 0→255 fold here erased every
            // outline pixel of the index-0 art.
            for &v in row {
                pixels.push(v);
            }
        }
        // Pad the row if the decompressed data was short.
        pixels.extend(std::iter::repeat_n(255, width as usize - avail));
    }

    // Mask section: QuickDraw region data without its 10-byte rgnSize+rgnBBox
    // header (format + evidence in region.rs). Im08 header bytes 16–19 (LE
    // u32) store mask_size + 10 — the rgnSize the full region would report.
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
