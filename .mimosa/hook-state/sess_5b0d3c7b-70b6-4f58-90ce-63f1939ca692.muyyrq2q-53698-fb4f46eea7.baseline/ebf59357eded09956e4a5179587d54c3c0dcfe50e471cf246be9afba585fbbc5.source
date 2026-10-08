//! Apple PackBits decompression.
//!
//! Im08 resources store pixel data as a single continuous PackBits stream
//! (not row-by-row). Repeat operations can span row boundaries. We decompress
//! up to `max_pixels` bytes, then the caller strips per-row padding.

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
            // flag -127..-1: repeat next byte (257 - flag_u8) = (128-flag) + 1... actually:
            // For flag as i8 in -127..=-1: repeat count = 257 - flag_as_u8 = 2..=128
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
