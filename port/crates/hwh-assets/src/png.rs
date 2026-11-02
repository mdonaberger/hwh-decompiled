// law: hollywood-asset-dumper/src/png.rs:1-162 — the indexed-PNG *oracle
// codec* writer, ported near-1:1 (8-bit indexed, IHDR, PLTE = exactly
// 256×3 B, tRNS at the transparent index, filter-0 scanlines, DEFLATE
// stored blocks + zlib/Adler wrapper). Byte-identity against `extracted/**`
// is a first-class P0 gate, so the writer is law, not style.
//
// `read_indexed` is port-authored (no carrier): a STRICT decoder for
// exactly this dialect — 8-bit indexed, full 256-entry PLTE, filter-0
// scanlines, stored-block DEFLATE — used to load oracle PNGs for region
// tests. It rejects every other filter/compression rather than approximating.
#![allow(dead_code)]

use crate::byter;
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

/// A decoded 8-bit indexed PNG in the oracle dialect.
#[derive(Debug)]
pub struct IndexedPng {
    pub width: u32,
    pub height: u32,
    pub pixels: Vec<u8>,     // width*height palette indices
    pub palette: [Rgb; 256], // the full 256-entry realized PLTE
    pub transparent_index: Option<u8>,
}

/// Strict decoder for the oracle PNG dialect (see module header).
/// Rejects any chunk/filter/compression outside it.
pub fn read_indexed(data: &[u8]) -> Result<IndexedPng, String> {
    if data.len() < 8 || data[..8] != PNG_SIGNATURE {
        return Err("not a PNG (bad signature)".into());
    }

    let mut pos = 8usize;
    let mut seen_ihdr = false;
    let mut seen_plte = false;
    let mut seen_trns: Option<u8> = None;
    let mut idat: Vec<u8> = Vec::new();
    let mut seen_iend = false;
    let (mut width, mut height) = (0u32, 0u32);

    while pos < data.len() {
        if pos + 8 > data.len() {
            return Err("truncated chunk header".into());
        }
        let len = byter::u32be_at(data, pos).unwrap() as usize;
        let ctype = [data[pos + 4], data[pos + 5], data[pos + 6], data[pos + 7]];
        let dstart = pos + 8;
        let dend = dstart + len;
        if dend + 4 > data.len() {
            return Err("truncated chunk data".into());
        }
        let cdata = &data[dstart..dend];
        let crc = byter::u32be_at(data, dend).unwrap();
        if crc32(&ctype, cdata) != crc {
            return Err(format!("chunk CRC mismatch for {:?}", std::str::from_utf8(&ctype)));
        }

        match &ctype {
            b"IHDR" => {
                if seen_ihdr {
                    return Err("duplicate IHDR".into());
                }
                seen_ihdr = true;
                if len != 13 {
                    return Err("IHDR must be 13 bytes".into());
                }
                width = u32::from_be_bytes([cdata[0], cdata[1], cdata[2], cdata[3]]);
                height = u32::from_be_bytes([cdata[4], cdata[5], cdata[6], cdata[7]]);
                if width == 0 || height == 0 {
                    return Err("zero image dimension".into());
                }
                if cdata[8] != 8 {
                    return Err(format!("unsupported bit depth {}", cdata[8]));
                }
                if cdata[9] != 3 {
                    return Err(format!("unsupported color type {} (only indexed)", cdata[9]));
                }
                if cdata[10] != 0 {
                    return Err(format!("unsupported compression {}", cdata[10]));
                }
                if cdata[11] != 0 {
                    return Err(format!("unsupported filter method {}", cdata[11]));
                }
                if cdata[12] != 0 {
                    return Err("interlaced PNG not supported".into());
                }
            }
            b"PLTE" => {
                if !seen_ihdr {
                    return Err("PLTE before IHDR".into());
                }
                if len != 768 {
                    return Err(format!("PLTE must be exactly 768 bytes (got {})", len));
                }
                seen_plte = true;
            }
            b"tRNS" => {
                if !seen_plte {
                    return Err("tRNS before PLTE".into());
                }
                if seen_trns.is_some() {
                    return Err("duplicate tRNS".into());
                }
                // Dialect: a prefix of 255 alpha, then exactly one 0 at the
                // transparent index. Everything else is rejected.
                let zeros: Vec<usize> = cdata.iter().enumerate().filter(|(_, &b)| b == 0).map(|(i, _)| i).collect();
                if zeros.len() != 1 {
                    return Err("unsupported tRNS dialect (need exactly one transparent entry)".into());
                }
                for (i, &b) in cdata.iter().enumerate() {
                    if i != zeros[0] && b != 255 {
                        return Err("unsupported tRNS dialect (non-255 opaque entry)".into());
                    }
                }
                seen_trns = Some(zeros[0] as u8);
            }
            b"IDAT" => {
                if !seen_plte {
                    return Err("IDAT before PLTE".into());
                }
                idat.extend_from_slice(cdata);
            }
            b"IEND" => {
                if len != 0 {
                    return Err("IEND must be empty".into());
                }
                seen_iend = true;
                break;
            }
            _ => {} // ancillary chunks are not expected in this dialect; skip
        }

        pos = dend + 4;
    }

    if !seen_ihdr {
        return Err("missing IHDR".into());
    }
    if !seen_plte {
        return Err("missing PLTE".into());
    }
    if !seen_iend {
        return Err("missing IEND".into());
    }
    if idat.is_empty() {
        return Err("missing IDAT".into());
    }

    // Decode the palette from the PLTE chunk we already CRC-verified.
    // Walk chunks again for PLTE data (kept simple + strict over the same
    // validated byte range).
    let mut palette = [Rgb::default(); 256];
    let mut pos2 = 8usize;
    while pos2 < data.len() {
        let len = byter::u32be_at(data, pos2).unwrap() as usize;
        let ctype = [data[pos2 + 4], data[pos2 + 5], data[pos2 + 6], data[pos2 + 7]];
        let dstart = pos2 + 8;
        if &ctype == b"PLTE" {
            let cdata = &data[dstart..dstart + len];
            for i in 0..256 {
                palette[i] = Rgb {
                    r: cdata[i * 3],
                    g: cdata[i * 3 + 1],
                    b: cdata[i * 3 + 2],
                };
            }
            break;
        }
        pos2 = dstart + len + 4;
    }

    let raw = inflate_stored(&idat)?;

    // Un-filter: every scanline is prefixed with filter byte 0 in this dialect.
    let stride = width as usize;
    let expected = (stride + 1) * height as usize;
    if raw.len() != expected {
        return Err(format!(
            "raw scanline size {} != expected {}",
            raw.len(),
            expected
        ));
    }
    let mut pixels = Vec::with_capacity(stride * height as usize);
    for y in 0..height as usize {
        let row_start = y * (stride + 1);
        if raw[row_start] != 0 {
            return Err(format!(
                "unsupported scanline filter {} at row {}",
                raw[row_start], y
            ));
        }
        pixels.extend_from_slice(&raw[row_start + 1..row_start + 1 + stride]);
    }

    Ok(IndexedPng {
        width,
        height,
        pixels,
        palette,
        transparent_index: seen_trns,
    })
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

/// Strict inverse of `deflate_stored`: parse the zlib header, DEFLATE
/// stored blocks only (any BTYPE != 00 is rejected), verify Adler-32.
fn inflate_stored(z: &[u8]) -> Result<Vec<u8>, String> {
    if z.len() < 6 {
        return Err("zlib stream too short".into());
    }
    let cmf = z[0] as u16;
    let flg = z[1] as u16;
    if cmf & 0x0F != 8 {
        return Err(format!("unsupported zlib compression method {}", cmf & 0x0F));
    }
    if !(cmf << 8 | flg).is_multiple_of(31) {
        return Err("corrupt zlib header (FCHECK)".into());
    }
    if flg & 0x20 != 0 {
        return Err("zlib preset dictionary not supported".into());
    }

    let mut pos = 2usize;
    let mut out: Vec<u8> = Vec::new();
    loop {
        if pos + 5 > z.len() {
            return Err("truncated stored block header".into());
        }
        let bfinal = z[pos] & 1;
        let btype = (z[pos] >> 1) & 0b11;
        if btype != 0 {
            return Err(format!(
                "unsupported DEFLATE block type {} (dialect is stored-only)",
                btype
            ));
        }
        let len = u16::from_le_bytes([z[pos + 1], z[pos + 2]]) as usize;
        let nlen = u16::from_le_bytes([z[pos + 3], z[pos + 4]]);
        if nlen != !(len as u16) {
            return Err("stored block LEN/NLEN mismatch".into());
        }
        pos += 5;
        if pos + len > z.len() {
            return Err("truncated stored block data".into());
        }
        out.extend_from_slice(&z[pos..pos + len]);
        pos += len;
        if bfinal == 1 {
            break;
        }
    }

    if pos + 4 != z.len() {
        return Err("trailing bytes after final DEFLATE block".into());
    }
    let expect = u32::from_be_bytes([z[pos], z[pos + 1], z[pos + 2], z[pos + 3]]);
    if adler32(&out) != expect {
        return Err("Adler-32 mismatch".into());
    }
    Ok(out)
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
