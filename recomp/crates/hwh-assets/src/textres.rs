//! Text resource decoders: TEXT, STR# (string list), STR (pascal string).
//!
//! Ported from `hollywood-asset-dumper/src/text.rs` (file-writing helpers
//! dropped — the engine consumes strings, not files).

use crate::byter;
use crate::mac_roman;

/// Decode a STR# resource: u16 count, then count Pascal strings (1-byte len + data).
/// Returns one string per entry.
pub fn decode_str_array(data: &[u8]) -> Option<Vec<String>> {
    if data.len() < 2 {
        return None;
    }
    let num = byter::u16be_at(data, 0)? as usize;
    let mut out = Vec::with_capacity(num);
    let mut off = 2;
    for _ in 0..num {
        if off >= data.len() {
            break;
        }
        let slen = data[off] as usize;
        let end = (off + 1 + slen).min(data.len());
        out.push(mac_roman::decode(&data[off + 1..end]));
        off += 1 + slen;
    }
    Some(out)
}

/// Decode a single STR resource (Pascal string: 1-byte length + data).
pub fn decode_pascal_string(data: &[u8]) -> Option<String> {
    if data.is_empty() {
        return None;
    }
    let slen = data[0] as usize;
    let end = (1 + slen).min(data.len());
    Some(mac_roman::decode(&data[1..end]))
}

/// Decode a TEXT resource (raw mac_roman text).
pub fn decode_text(data: &[u8]) -> String {
    mac_roman::decode(data)
}
