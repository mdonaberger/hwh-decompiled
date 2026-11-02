//! Minimal baseline-JPEG *sidecar* reader — the tool itself never decodes
//! JPEG. Golden frames are pre-converted once to 24/32-bit uncompressed BMP
//! via the platform `sips` tool (the same converter the frozen bioclass
//! chain used: golden/baselines/bioclass.meta.json:7 "sips bmp crop ..."),
//! and only the derived luma is cached (see cache.rs). This module parses
//! the resulting BI_RGB BMP — the zero-dependency decode path.
//!
//! Scope (deliberately narrow, per ticket 010 non-goals): BM header,
//! BITMAPINFOHEADER (40 B) or the V4/V5 variants (same 40-B prefix),
//! compression 0 (BI_RGB) only, 24 or 32 bpp, bottom-up (h>0) or
//! top-down (h<0) row order. Anything else is rejected with the observed
//! header values, never approximated.

use crate::luma::Luma;

pub fn read_bmp_luma(data: &[u8]) -> Result<Luma, String> {
    if data.len() < 54 || &data[0..2] != b"BM" {
        return Err(format!(
            "not a BM bitmap ({} bytes, magic {:?})",
            data.len(),
            data.get(0..2).map(|s| String::from_utf8_lossy(s).to_string())
        ));
    }
    let data_off = u32::from_le_bytes([data[10], data[11], data[12], data[13]]) as usize;
    let hdr_size = u32::from_le_bytes([data[14], data[15], data[16], data[17]]) as usize;
    if hdr_size < 40 {
        return Err(format!("unsupported BMP header size {}", hdr_size));
    }
    let width = i32::from_le_bytes([data[18], data[19], data[20], data[21]]);
    let height_raw = i32::from_le_bytes([data[22], data[23], data[24], data[25]]);
    let bpp = u16::from_le_bytes([data[28], data[29]]);
    let compression = u32::from_le_bytes([data[30], data[31], data[32], data[33]]);
    if width <= 0 || height_raw == 0 {
        return Err(format!("bad BMP dims {}x{}", width, height_raw));
    }
    if compression != 0 {
        return Err(format!("unsupported BMP compression {}", compression));
    }
    if bpp != 24 && bpp != 32 {
        return Err(format!("unsupported BMP bpp {}", bpp));
    }
    let (w, h) = (width as u32, height_raw.unsigned_abs());
    let bytes_pp = (bpp / 8) as usize;
    let row_size = (bpp as usize * w as usize).div_ceil(32) * 4;
    let need = data_off + row_size * h as usize;
    if data.len() < need {
        return Err(format!(
            "BMP truncated: {} bytes, need {} ({}x{} bpp={})",
            data.len(),
            need,
            w,
            h,
            bpp
        ));
    }
    let bottom_up = height_raw > 0;
    let mut rows = Vec::with_capacity((w * h) as usize);
    for r in 0..h as usize {
        // BMP rows are stored bottom-up by default; walk them top-down.
        let src_row = if bottom_up { h as usize - 1 - r } else { r };
        let row = &data[data_off + src_row * row_size..];
        for x in 0..w as usize {
            let o = x * bytes_pp; // BGR(A) byte order
            rows.push(crate::luma::luma(row[o + 2], row[o + 1], row[o]));
        }
    }
    Ok(Luma {
        width: w,
        height: h,
        rows,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Build a tiny 2x2 24-bit bottom-up BMP by hand: pixels
    /// (0,0)=white (1,0)=red / (0,1)=green (1,1)=blue  in top-down terms.
    fn tiny_bmp() -> Vec<u8> {
        let mut b = Vec::new();
        b.extend_from_slice(b"BM");
        b.extend_from_slice(&0u32.to_le_bytes()); // size, don't care
        b.extend_from_slice(&0u16.to_le_bytes());
        b.extend_from_slice(&0u16.to_le_bytes());
        b.extend_from_slice(&54u32.to_le_bytes()); // data offset
        b.extend_from_slice(&40u32.to_le_bytes()); // BITMAPINFOHEADER
        b.extend_from_slice(&2i32.to_le_bytes()); // width
        b.extend_from_slice(&2i32.to_le_bytes()); // height (bottom-up)
        b.extend_from_slice(&1u16.to_le_bytes()); // planes
        b.extend_from_slice(&24u16.to_le_bytes()); // bpp
        b.extend_from_slice(&0u32.to_le_bytes()); // BI_RGB
        b.extend_from_slice(&8u32.to_le_bytes()); // image size (2 rows * 8 B)
        b.extend_from_slice(&[0u8; 16]); // resolutions + colors
        // bottom-up: row 1 first — green, blue, then 2 pad bytes
        b.extend_from_slice(&[0, 255, 0, 255, 0, 0, 0, 0]);
        // row 0 — white, red (BGR: B=0,G=0,R=255), pad
        b.extend_from_slice(&[255, 255, 255, 0, 0, 255, 0, 0]);
        b
    }

    #[test]
    fn parses_tiny_bottom_up_bmp() {
        let g = read_bmp_luma(&tiny_bmp()).expect("parse");
        assert_eq!((g.width, g.height), (2, 2));
        assert_eq!(g.get(0, 0), 255); // white
        assert_eq!(g.get(1, 0), 76); // red
        assert_eq!(g.get(0, 1), 150); // green
        assert_eq!(g.get(1, 1), 29); // blue
    }

    #[test]
    fn rejects_compressed_and_odd_bpp() {
        let mut b = tiny_bmp();
        b[30] = 1; // BI_RLE8
        assert!(read_bmp_luma(&b).unwrap_err().contains("compression 1"));
        let mut b = tiny_bmp();
        b[28] = 16; // 16 bpp
        assert!(read_bmp_luma(&b).unwrap_err().contains("bpp 16"));
    }

    #[test]
    fn rejects_truncated_payload() {
        let b = tiny_bmp();
        assert!(read_bmp_luma(&b[..60]).unwrap_err().contains("truncated"));
    }
}
