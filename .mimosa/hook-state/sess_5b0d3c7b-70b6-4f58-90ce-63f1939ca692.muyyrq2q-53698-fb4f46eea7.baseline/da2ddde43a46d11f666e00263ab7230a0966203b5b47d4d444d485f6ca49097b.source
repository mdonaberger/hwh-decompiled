//! Minimal PNG writer (zero dependencies).
//!
//! Encodes 8-bit indexed images with an optional transparency (tRNS) entry.
//! Uses uncompressed DEFLATE (stored blocks) which is simple, always valid,
//! and produces modestly larger files — fine for archival extraction.

use crate::palette::Rgb;
use std::fs::File;
use std::io::{BufWriter, Write};
use std::path::Path;

const PNG_SIGNATURE: [u8; 8] = [137, 80, 78, 71, 13, 10, 26, 10];

/// Write an 8-bit indexed PNG. `pixels` is width*height palette indices.
/// If `transparent_index` is Some, a tRNS chunk marks that index fully transparent.
pub fn write_indexed(
    path: &Path,
    pixels: &[u8],
    width: u32,
    height: u32,
    palette: &[Rgb; 256],
    transparent_index: Option<u8>,
) -> bool {
    let file = match File::create(path) {
        Ok(f) => f,
        Err(e) => {
            eprintln!("    cannot create {}: {}", path.display(), e);
            return false;
        }
    };
    let mut w = BufWriter::new(file);

    // Signature
    let _ = w.write_all(&PNG_SIGNATURE);

    // IHDR
    let mut ihdr = Vec::with_capacity(13);
    ihdr.extend_from_slice(&width.to_be_bytes()); // width
    ihdr.extend_from_slice(&height.to_be_bytes()); // height
    ihdr.push(8); // bit depth
    ihdr.push(3); // color type: indexed
    ihdr.push(0); // compression: deflate
    ihdr.push(0); // filter: standard
    ihdr.push(0); // interlace: none
    write_chunk(&mut w, b"IHDR", &ihdr);

    // PLTE — exactly 256 entries (768 bytes) so indices are always valid.
    let mut plte = Vec::with_capacity(768);
    for c in palette.iter() {
        plte.push(c.r);
        plte.push(c.g);
        plte.push(c.b);
    }
    write_chunk(&mut w, b"PLTE", &plte);

    // tRNS — make the background/transparent index fully transparent.
    if let Some(idx) = transparent_index {
        let mut trns = vec![255u8; idx as usize];
        trns.push(0); // index `idx` = fully transparent
        write_chunk(&mut w, b"tRNS", &trns);
    }

    // IDAT — raw scanlines (each prefixed with filter byte 0) then deflate-stored.
    let stride = width as usize;
    let mut raw = Vec::with_capacity((stride + 1) * height as usize);
    for y in 0..height as usize {
        raw.push(0); // filter type 0 (None)
        let start = y * stride;
        raw.extend_from_slice(&pixels[start..start + stride]);
    }
    let compressed = deflate_stored(&raw);
    write_chunk(&mut w, b"IDAT", &compressed);

    // IEND
    write_chunk(&mut w, b"IEND", &[]);

    true
}

/// Write a PNG chunk: length(4 BE) + type(4) + data + crc32(4 BE).
fn write_chunk<W: Write>(w: &mut W, chunk_type: &[u8; 4], data: &[u8]) {
    let _ = w.write_all(&(data.len() as u32).to_be_bytes());
    let _ = w.write_all(chunk_type);
    let _ = w.write_all(data);
    let crc = crc32(chunk_type, data);
    let _ = w.write_all(&crc.to_be_bytes());
}

/// CRC32 (PNG uses the standard ISO 3309 polynomial). The lookup table is
/// computed once and reused across all writes.
fn crc32(chunk_type: &[u8; 4], data: &[u8]) -> u32 {
    use std::sync::OnceLock;
    static TABLE: OnceLock<[u32; 256]> = OnceLock::new();
    let table = TABLE.get_or_init(|| {
        let mut t = [0u32; 256];
        for n in 0..256u32 {
            let mut c = n;
            for _ in 0..8 {
                if c & 1 != 0 {
                    c = 0xEDB88320 ^ (c >> 1);
                } else {
                    c >>= 1;
                }
            }
            t[n as usize] = c;
        }
        t
    });

    let mut crc = 0xFFFF_FFFFu32;
    for &b in chunk_type.iter().chain(data.iter()) {
        crc = table[((crc ^ b as u32) & 0xFF) as usize] ^ (crc >> 8);
    }
    crc ^ 0xFFFF_FFFF
}

/// Produce a zlib stream wrapping uncompressed DEFLATE stored blocks.
/// zlib = 2-byte header + stored blocks + Adler-32 trailer.
fn deflate_stored(data: &[u8]) -> Vec<u8> {
    let mut out = Vec::new();
    // zlib header: CMF=0x78 (deflate, 32K window), FLG=0x01 (no preset dict, fastest).
    out.push(0x78);
    out.push(0x01);

    // Stored blocks: each is [BFINAL(1 bit) + BTYPE(2 bits=00)] padded to byte = 0x00/0x01,
    // then LEN(2 LE), NLEN(2 LE = ~LEN), then raw bytes. Max 65535 data bytes per block.
    let mut offset = 0;
    while offset < data.len() {
        let remaining = data.len() - offset;
        let block_len = remaining.min(65535);
        let is_final = offset + block_len >= data.len();
        out.push(if is_final { 0x01 } else { 0x00 });
        out.push((block_len & 0xFF) as u8);
        out.push((block_len >> 8) as u8);
        let nlen = !(block_len as u16);
        out.push((nlen & 0xFF) as u8);
        out.push((nlen >> 8) as u8);
        out.extend_from_slice(&data[offset..offset + block_len]);
        offset += block_len;
    }
    // If data was empty, emit a single empty final stored block.
    if data.is_empty() {
        out.push(0x01);
        out.extend_from_slice(&[0, 0, 0xFF, 0xFF]);
    }

    // Adler-32 trailer (big-endian).
    let adler = adler32(data);
    out.extend_from_slice(&adler.to_be_bytes());
    out
}

fn adler32(data: &[u8]) -> u32 {
    const MOD: u32 = 65521;
    let mut a = 1u32;
    let mut b = 0u32;
    for &byte in data {
        a = (a + byte as u32) % MOD;
        b = (b + a) % MOD;
    }
    (b << 16) | a
}
