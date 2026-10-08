//! Apple PackBits decompression.
//!
//! Ported from `hollywood-asset-dumper/src/packbits.rs`. Im08 resources store
//! pixel data as a single continuous PackBits stream (not row-by-row); repeat
//! operations can span row boundaries. Decompress up to `max_bytes`, then the
//! caller strips per-row padding.

pub fn decompress(data: &[u8], max_bytes: usize) -> Vec<u8> {
    let mut out = Vec::with_capacity(max_bytes);
    let mut i = 0;
    while i < data.len() && out.len() < max_bytes {
        let flag = data[i] as i8;
        i += 1;
        if flag >= 0 {
            // flag 0..127: literal run of (flag+1) bytes
            let len = (flag as usize) + 1;
            if i + len > data.len() {
                break;
            }
            out.extend_from_slice(&data[i..i + len]);
            i += len;
        } else if flag > -128 {
            // flag -127..-1: repeat next byte (257 - flag_as_u8) = 2..=128 times
            let len = 257 - (flag as u8) as usize;
            if i >= data.len() {
                break;
            }
            let val = data[i];
            out.resize(out.len() + len, val);
            i += 1;
        } else {
            // flag == -128 (0x80): no-op, stop
            break;
        }
    }
    out.truncate(max_bytes);
    out
}

#[cfg(test)]
mod tests {
    use super::decompress;

    #[test]
    fn literal_run() {
        assert_eq!(decompress(&[0x02, 10, 20, 30], 16), vec![10, 20, 30]);
    }

    #[test]
    fn repeat_run() {
        // flag 0xFE (-2) => repeat count 257 - 254 = 3
        assert_eq!(decompress(&[0xFE, 7], 16), vec![7, 7, 7]);
    }

    #[test]
    fn no_op_stops() {
        assert_eq!(decompress(&[0x80, 1, 2], 16), Vec::<u8>::new());
    }

    #[test]
    fn truncates_to_max() {
        assert_eq!(decompress(&[0x02, 1, 2, 3], 2), vec![1, 2]);
    }
}
