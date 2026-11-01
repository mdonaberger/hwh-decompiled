// law: hollywood-asset-dumper/src/wav.rs:1-51 — RIFF PCM WAV writer, ported
// near-1:1. Emits canonical 44-byte-header PCM WAV (16-bit LE samples are
// produced by `snd.rs`'s BE→LE swap). No decomp annotation for the encode
// side (decomp/src/sound/ is empty — flagged in snd.rs).
#![allow(dead_code)]

use std::fs::File;
use std::io::{BufWriter, Write};
use std::path::Path;

/// Decoded audio ready to write as WAV.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct WavData {
    pub sample_rate: u32,
    pub channels: u16,
    pub bits_per_sample: u16,
    pub samples: Vec<u8>, // already in the target byte order (LE for WAV)
}

/// Write a PCM WAV file. Returns true on success.
pub fn write(path: &Path, wav: &WavData) -> bool {
    let file = match File::create(path) {
        Ok(f) => f,
        Err(e) => {
            eprintln!("    cannot create {}: {}", path.display(), e);
            return false;
        }
    };
    let mut w = BufWriter::new(file);

    let bytes_per_sample = (wav.bits_per_sample / 8) as u32;
    let byte_rate = wav.sample_rate * wav.channels as u32 * bytes_per_sample;
    let block_align = wav.channels as u32 * bytes_per_sample;
    let data_len = wav.samples.len() as u32;

    let _ = w.write_all(b"RIFF");
    let _ = w.write_all(&(36 + data_len).to_le_bytes()); // chunk size
    let _ = w.write_all(b"WAVE");

    // fmt chunk
    let _ = w.write_all(b"fmt ");
    let _ = w.write_all(&16u32.to_le_bytes()); // subchunk size
    let _ = w.write_all(&1u16.to_le_bytes()); // PCM
    let _ = w.write_all(&wav.channels.to_le_bytes());
    let _ = w.write_all(&wav.sample_rate.to_le_bytes());
    let _ = w.write_all(&byte_rate.to_le_bytes());
    let _ = w.write_all(&(block_align as u16).to_le_bytes());
    let _ = w.write_all(&wav.bits_per_sample.to_le_bytes());

    // data chunk
    let _ = w.write_all(b"data");
    let _ = w.write_all(&data_len.to_le_bytes());
    let _ = w.write_all(&wav.samples);

    true
}
