//! Minimal PNG writer (zero dependencies) — ported from
//! `hollywood-asset-dumper/src/png.rs`, extended with an RGB writer for
//! composite output.
//!
//! Uses uncompressed DEFLATE (stored blocks): simple, always valid.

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
    let _ = w.write_all(&PNG_SIGNATURE);

    let mut ihdr = Vec::with_capacity(13);
    ihdr.extend_from_slice(&width.to_be_bytes());
    ihdr.extend_from_slice(&height.to_be_bytes());
    ihdr.push(8); // bit depth
    ihdr.push(3); // color type: indexed
    ihdr.push(0);
    ihdr.push(0);
    ihdr.push(0);
    write_chunk(&mut w, b"IHDR", &ihdr);

    let mut plte = Vec::with_capacity(768);
    for c in palette.iter() {
        plte.push(c.r);
        plte.push(c.g);
        plte.push(c.b);
    }
    write_chunk(&mut w, b"PLTE", &plte);

    if let Some(idx) = transparent_index {
        let mut trns = vec![255u8; idx as usize];
        trns.push(0);
        write_chunk(&mut w, b"tRNS", &trns);
    }

    let stride = width as usize;
    let mut raw = Vec::with_capacity((stride + 1) * height as usize);
    for y in 0..height as usize {
        raw.push(0);
        let start = y * stride;
        raw.extend_from_slice(&pixels[start..start + stride]);
    }
    let compressed = deflate_stored(&raw);
    write_chunk(&mut w, b"IDAT", &compressed);
    write_chunk(&mut w, b"IEND", &[]);
    true
}

/// Write a 24-bit RGB PNG (`pixels` is width*height*3 bytes).
pub fn write_rgb(path: &Path, pixels: &[u8], width: u32, height: u32) -> bool {
    let file = match File::create(path) {
        Ok(f) => f,
        Err(e) => {
            eprintln!("    cannot create {}: {}", path.display(), e);
            return false;
        }
    };
    let mut w = BufWriter::new(file);
    if w.write_all(&PNG_SIGNATURE).is_err() {
        return false;
    }

    let mut ihdr = Vec::with_capacity(13);
    ihdr.extend_from_slice(&width.to_be_bytes());
    ihdr.extend_from_slice(&height.to_be_bytes());
    ihdr.push(8);
    ihdr.push(2); // color type: truecolor RGB
    ihdr.push(0);
    ihdr.push(0);
    ihdr.push(0);
    write_chunk(&mut w, b"IHDR", &ihdr);

    let stride = width as usize * 3;
    let mut raw = Vec::with_capacity((stride + 1) * height as usize);
    for y in 0..height as usize {
        raw.push(0);
        let start = y * stride;
        raw.extend_from_slice(&pixels[start..start + stride]);
    }
    let compressed = deflate_stored(&raw);
    write_chunk(&mut w, b"IDAT", &compressed);
    write_chunk(&mut w, b"IEND", &[]);
    w.flush().is_ok()
}

/// Read back an 8-bit indexed PNG written by `write_indexed` (stored-
/// deflate IDAT, filter byte 0 per row). Returns width, height, pixels.
/// Used by golden-diff tooling to compare frame dumps exactly.
pub fn read_indexed(path: &Path) -> Option<(u32, u32, Vec<u8>)> {
    let d = std::fs::read(path).ok()?;
    if d.len() < 8 || d[..8] != PNG_SIGNATURE {
        return None;
    }
    let mut pos = 8;
    let mut width = 0u32;
    let mut height = 0u32;
    let mut idat = Vec::new();
    while pos + 8 <= d.len() {
        let len = u32::from_be_bytes([d[pos], d[pos + 1], d[pos + 2], d[pos + 3]]) as usize;
        let ctype = [d[pos + 4], d[pos + 5], d[pos + 6], d[pos + 7]];
        let data = &d[pos + 8..pos + 8 + len];
        match &ctype {
            b"IHDR" => {
                width = u32::from_be_bytes([data[0], data[1], data[2], data[3]]);
                height = u32::from_be_bytes([data[4], data[5], data[6], data[7]]);
                if data[8] != 8 || data[9] != 3 {
                    return None; // not 8-bit indexed
                }
            }
            b"IDAT" => idat.extend_from_slice(data),
            b"IEND" => break,
            _ => {}
        }
        pos += 8 + len + 4;
    }
    // inflate stored blocks (skip 2-byte zlib header, stop at adler)
    let mut raw = Vec::new();
    let mut i = 2;
    while i + 5 <= idat.len() {
        let bfinal = idat[i] & 1;
        let blen = (idat[i + 1] as usize) | ((idat[i + 2] as usize) << 8);
        raw.extend_from_slice(&idat[i + 5..i + 5 + blen]);
        i += 5 + blen;
        if bfinal != 0 {
            break;
        }
    }
    // strip filter bytes (writer always emits filter 0)
    let stride = width as usize;
    let mut pixels = Vec::with_capacity(stride * height as usize);
    for y in 0..height as usize {
        let row = &raw[y * (stride + 1)..y * (stride + 1) + stride + 1];
        if row[0] != 0 {
            return None; // filtered row unsupported
        }
        pixels.extend_from_slice(&row[1..]);
    }
    Some((width, height, pixels))
}

fn write_chunk<W: Write>(w: &mut W, chunk_type: &[u8; 4], data: &[u8]) {    let _ = w.write_all(&(data.len() as u32).to_be_bytes());
    let _ = w.write_all(chunk_type);
    let _ = w.write_all(data);
    let crc = crc32(chunk_type, data);
    let _ = w.write_all(&crc.to_be_bytes());
}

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
                t[n as usize] = c;
            }
        }
        t
    });
    let mut crc = 0xFFFF_FFFFu32;
    for &b in chunk_type.iter().chain(data.iter()) {
        crc = table[((crc ^ b as u32) & 0xFF) as usize] ^ (crc >> 8);
    }
    crc ^ 0xFFFF_FFFF
}

fn deflate_stored(data: &[u8]) -> Vec<u8> {
    let mut out = Vec::new();
    out.push(0x78);
    out.push(0x01);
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
    if data.is_empty() {
        out.push(0x01);
        out.extend_from_slice(&[0, 0, 0xFF, 0xFF]);
    }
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

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn rgb_png_roundtrip_shape() {
        let path = std::env::temp_dir().join("hwh_pngenc_test.png");
        let (w, h) = (16u32, 8u32);
        let mut px = Vec::with_capacity((w * h * 3) as usize);
        for y in 0..h {
            for x in 0..w {
                px.push(x as u8 * 8);
                px.push(y as u8 * 8);
                px.push(128);
            }
        }
        assert!(write_rgb(&path, &px, w, h), "write_rgb returned false");
        let len = std::fs::metadata(&path).unwrap().len();
        println!("wrote {} bytes", len);
        assert!(len > 100, "file suspiciously small: {}", len);
    }

    #[test]
    fn indexed_png_roundtrips_indices() {
        // Ticket 010 acceptance: PNG dump round-trips palette indices exactly.
        let path = std::env::temp_dir().join("hwh_pngenc_indexed_test.png");
        let (w, h) = (7u32, 5u32);
        let px: Vec<u8> = (0..(w * h) as u32).map(|i| (i * 7 % 251) as u8).collect();
        let pal = [crate::palette::Rgb { r: 0, g: 0, b: 0 }; 256];
        assert!(write_indexed(&path, &px, w, h, &pal, None));
        let (rw, rh, rpx) = read_indexed(&path).expect("read back");
        assert_eq!((rw, rh), (w, h));
        assert_eq!(rpx, px, "indices must round-trip byte-exact");
    }
}
