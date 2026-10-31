// law: hollywood-asset-dumper/src/text.rs:1-56 — text resource decoders
// (TEXT passthrough via Mac Roman, STR# string list, STR Pascal string),
// ported near-1:1. No decomp FUN id for the decode side (UNMAIN16 layer);
// the .hhi TEXT write-back/recorder laws are P1 scope (FUN_1148_* band).
#![allow(dead_code)]

use crate::byter;
use crate::mac_roman;
use std::fs::File;
use std::io::{BufWriter, Write};
use std::path::Path;

/// Write a UTF-8 string to a .txt file.
pub fn write_text(path: &Path, content: &str) -> bool {
    let file = match File::create(path) {
        Ok(f) => f,
        Err(e) => {
            eprintln!("    cannot create {}: {}", path.display(), e);
            return false;
        }
    };
    let mut w = BufWriter::new(file);
    if w.write_all(content.as_bytes()).is_err() {
        return false;
    }
    true
}

/// Decode a STR# resource: u16 count, then count Pascal strings (1-byte len + data).
/// Returns newline-joined text.
pub fn decode_str_array(data: &[u8]) -> Option<String> {
    if data.len() < 2 {
        return None;
    }
    let num = byter::u16be_at(data, 0)? as usize;
    let mut out = String::new();
    let mut off = 2;
    for _ in 0..num {
        if off >= data.len() {
            break;
        }
        let slen = data[off] as usize;
        let end = (off + 1 + slen).min(data.len());
        let s = mac_roman::decode(&data[off + 1..end]);
        out.push_str(&s);
        out.push('\n');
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
