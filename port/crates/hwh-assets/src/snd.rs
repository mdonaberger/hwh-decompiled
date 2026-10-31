// law: hollywood-asset-dumper/src/snd.rs:1-87 — Mac `snd ` resource decoder
// → PCM, ported near-1:1 (the carrier descends from the original
// unpack_rf.py). Walks the sound command list, finds the bufferCmd
// (`cmd & 0x8000`) whose p2 points at the sound header, reads the header:
// fmt u16be @0 must be 1; num_mods u16be @2, skip 6·num_mods bytes;
// num_cmds u16be; 8-byte commands. Standard header: frames u32be @+4,
// 8-bit mono, data @+22; extended (encode 254/255): frames @+22, sample
// size u16be @+48, data @+64. 16-bit samples are big-endian → swapped to
// LE for WAV.
//
// decomp provenance flag: decomp/src/sound/ is an EMPTY annotation dir —
// the decode law is dumper-law only. The playback/tick band is HH16 seg
// 10e0: TimedSoundTick FUN_10e0_0cc1 (100 ms throttle) at
// decomp/src/engine/borland_runtime.cpp:387-389 — P2 scope, not ported here.
#![allow(dead_code)]

use crate::byter;
use crate::wav::WavData;

pub fn decode(data: &[u8]) -> Option<WavData> {
    if data.len() < 20 {
        return None;
    }
    let fmt = byter::u16be_at(data, 0)?;
    if fmt != 1 {
        return None; // only standard snd format
    }
    let num_mods = byter::u16be_at(data, 2)? as usize;
    let mut offset = 4 + num_mods * 6;
    if offset + 2 > data.len() {
        return None;
    }
    let num_cmds = byter::u16be_at(data, offset)? as usize;
    offset += 2;

    for _ in 0..num_cmds {
        if offset + 8 > data.len() {
            break;
        }
        let cmd = byter::u16be_at(data, offset)?;
        // p1 at offset+2, p2 at offset+4 (u32 BE)
        let p2 = byter::u32be_at(data, offset + 4)? as usize;
        offset += 8;

        if cmd & 0x8000 != 0 {
            // bufferCmd: p2 points to the sound header within the resource.
            let header_off = p2;
            if header_off + 26 > data.len() {
                continue;
            }
            return parse_sound_header(data, header_off);
        }
    }
    None
}

fn parse_sound_header(data: &[u8], header_off: usize) -> Option<WavData> {
    // Standard sound header: [0] ptr, [4] numChannels(u32), [8] sampleRate(Fixed, u32),
    // [12] loopStart(u32), [16] loopEnd(u32), [20] encode(u8), [21] baseFrequency(u8)
    let num_chan_raw = byter::u32be_at(data, header_off + 4)?;
    let rate = byter::u32be_at(data, header_off + 8)?;
    let sample_rate = rate >> 16;
    let enc = data[header_off + 20];

    let (frames, num_channels, sample_size, data_start) = if enc == 254 || enc == 255 {
        // Extended header (encode 254 = 16-bit, 255 = 32-bit float → treat as 16-bit PCM)
        let frames = byter::u32be_at(data, header_off + 22)?;
        let sample_size = byter::u16be_at(data, header_off + 48)?.max(8);
        (frames, num_chan_raw, sample_size, header_off + 64)
    } else {
        // Standard header: [4] = frame count (for encode 0), sample size = 8-bit
        let frames = byter::u32be_at(data, header_off + 4)?;
        (frames, 1, 8, header_off + 22)
    };

    let bytes_per_sample = (sample_size / 8) as usize;
    let size = (frames as usize)
        .saturating_mul(num_channels as usize)
        .saturating_mul(bytes_per_sample);
    if data_start + size > data.len() {
        return None;
    }
    let mut audio = data[data_start..data_start + size].to_vec();

    // 16-bit samples are big-endian (Mac); WAV needs little-endian.
    if sample_size == 16 {
        for chunk in audio.chunks_exact_mut(2) {
            chunk.swap(0, 1);
        }
    }

    Some(WavData {
        sample_rate,
        channels: num_channels.min(u16::MAX as u32) as u16,
        bits_per_sample: sample_size,
        samples: audio,
    })
}
