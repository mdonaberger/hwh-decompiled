//! Sprite-mask region parser — reverse-engineered from the game's Im08 mask
//! sections (NOT classic QuickDraw on-disk format; see "Format" below).
//!
//! Format (established empirically from `ACTORS1.RF` Im08 masks, ticket 004;
//! ported back from the wave's working tree, .stash/recomp/crates/hwh-assets/
//! src/region.rs):
//!
//! The Im08 header's mask section (`c2_offset`/`c2_size` at bytes 36–43) holds
//! QuickDraw region **data without the 10-byte rgnSize+rgnBBox header**. Two
//! corroborating facts:
//!
//! 1. Im08 header bytes 16–19 (LE u32) store `mask_size + 10` — the `rgnSize`
//!    the full region would report, i.e. data + 10-byte virtual header.
//! 2. The data itself is a stream of **little-endian u16** scanline spans:
//!
//! ```text
//! row_y: u16le
//! (x_start: u16le, x_end: u16le)*        // horizontal spans in this row
//! 0x7FFF                                  // end-of-row sentinel
//! ... more rows ...
//! 0x7FFF                                  // end-of-region sentinel (row_y slot)
//! ```
//!
//! Verified against `ACTORS1.RF` Im08 1101 mask head
//! (`00 00 | 20 00 29 00 | ff 7f | 01 00 | 1f 00 20 00 29 00 2a 00 | ff 7f | …`):
//! row 0 → span 32..41; row 1 → spans 31..32, 41..42; … — a plausible
//! per-scanline alpha/outline contour for the top of a sprite.
//!
//! The dumper (`hollywood-asset-dumper`) never needed this section: pixel
//! index 255 alone gives pixel-perfect transparency. The engine's draw path
//! (`FUN_10f0_3e52`) applies the region as a clip; the renderer (hwh-host)
//! treats it as optional secondary clipping (masks can be contours — the
//! ACTORS1 1101 sample has twin spans per row — so skip-255 ≈ mask holds only
//! where the mask covers the non-255 fill; scout-gusdiff §2).

/// A parsed mask region: per-row horizontal spans (`x_start..x_end`, end exclusive).
#[derive(Clone, Debug, Default)]
pub struct QdRegion {
    pub spans: Vec<(u16, u16, u16)>, // (y, x_start, x_end)
}

impl QdRegion {
    /// Parse a mask section. Strict: rows must ascend, spans within a row must
    /// ascend and not start before the previous span ends, every row must be
    /// 0x7FFF-terminated, and the stream must end with the region sentinel.
    /// Returns None if the data doesn't validate (mask is then treated as absent).
    pub fn parse(data: &[u8]) -> Option<QdRegion> {
        if data.len() < 4 || !data.len().is_multiple_of(2) {
            return None;
        }
        let words: Vec<u16> = data
            .as_chunks::<2>()
            .0
            .iter()
            .map(|c| u16::from_le_bytes(*c))
            .collect();
        let mut spans = Vec::new();
        let mut i = 0;
        let mut prev_y: Option<u16> = None;
        loop {
            if i >= words.len() {
                return None; // ran out without region sentinel
            }
            let y = words[i];
            i += 1;
            if y == 0x7FFF {
                break; // end-of-region sentinel
            }
            if let Some(py) = prev_y {
                if y <= py {
                    return None; // rows must strictly ascend
                }
            }
            prev_y = Some(y);
            let mut prev_end: Option<u16> = None;
            loop {
                if i >= words.len() {
                    return None; // unterminated row
                }
                let x1 = words[i];
                i += 1;
                if x1 == 0x7FFF {
                    break; // end-of-row sentinel
                }
                let x2 = *words.get(i)?;
                i += 1;
                if x2 <= x1 {
                    return None; // spans must be ascending, end exclusive
                }
                if let Some(pe) = prev_end {
                    if x1 < pe {
                        return None; // overlapping/retrograde span
                    }
                }
                prev_end = Some(x2);
                spans.push((y, x1, x2));
            }
        }
        Some(QdRegion { spans })
    }

    /// Is pixel (x, y) inside the region? Rows without spans are fully outside.
    pub fn contains(&self, x: u16, y: u16) -> bool {
        self.spans
            .binary_search_by(|(sy, _, _)| sy.cmp(&y))
            .ok()
            .map(|i| {
                let (_, x1, x2) = self.spans[i];
                x >= x1 && x < x2
            })
            .unwrap_or(false)
    }

    /// Rows covered (first..last, inclusive bounds if any).
    pub fn row_range(&self) -> Option<(u16, u16)> {
        let first = self.spans.first()?.0;
        let last = self.spans.last()?.0;
        Some((first, last))
    }
}

#[cfg(test)]
mod tests {
    use super::QdRegion;

    fn le(words: &[u16]) -> Vec<u8> {
        words.iter().flat_map(|w| w.to_le_bytes()).collect()
    }

    #[test]
    fn parses_scanline_spans() {
        // Evidence stream from ACTORS1.RF Im08 1101: row0=32..41, row1=31..32+41..42
        let data = le(&[0, 32, 41, 0x7FFF, 1, 31, 32, 41, 42, 0x7FFF, 0x7FFF]);
        let r = QdRegion::parse(&data).expect("parses");
        assert_eq!(r.spans, vec![(0, 32, 41), (1, 31, 32), (1, 41, 42)]);
        assert!(r.contains(35, 0));
        assert!(!r.contains(31, 0));
        assert!(r.contains(41, 1));
        assert!(!r.contains(42, 1));
        assert_eq!(r.row_range(), Some((0, 1)));
    }

    #[test]
    fn rejects_ascending_row_violation() {
        let data = le(&[5, 0, 10, 0x7FFF, 3, 0, 10, 0x7FFF, 0x7FFF]);
        assert!(QdRegion::parse(&data).is_none());
    }

    #[test]
    fn rejects_unterminated_row() {
        let data = le(&[0, 0, 10]);
        assert!(QdRegion::parse(&data).is_none());
    }

    #[test]
    fn rejects_missing_region_sentinel() {
        let data = le(&[0, 0, 10, 0x7FFF]);
        assert!(QdRegion::parse(&data).is_none());
    }

    #[test]
    fn rejects_overlap_within_row() {
        let data = le(&[0, 0, 10, 5, 20, 0x7FFF, 0x7FFF]);
        assert!(QdRegion::parse(&data).is_none());
    }
}
