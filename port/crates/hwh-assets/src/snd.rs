// law: hollywood-asset-dumper/src/snd.rs:1-87 — Mac `snd ` resource decoder
// → PCM, ported near-1:1 (the carrier descends from the original
// unpack_rf.py). TWO resource layouts dispatch on the type word / header
// layout (readout 000 §3, ticket 001):
//
//   * STORED-SND branch (the corpus layout — every SCENES*.RF soundtrack and
//     SOUND*.RF one-shot sample carries it): format word @0 (0x0001), one
//     data format (0x0005), and the INLINE EXTENDED SAMPLED-SOUND HEADER at
//     the fixed offset 0x14 — the engine's own ParseSoundFormat law HH16
//     `10e0:12f2` (readout 000 §2/§3, byte-verified this run against
//     SCENES2.RF 1538/1544):
//       u32be@0x18  channels (1)
//       u32be@0x1c  sample rate, Fixed (0x56220000 = 22050.0); the ENGINE
//                   rate = (raw >> 16) truncated to thousands
//                   ((22050)/1000*1000 = 22000 — the truncation is PART of
//                   the engine law and sets the ambience durations 297/303)
//       u32be@0x20  loopStart, u32be@0x24 loopEnd
//       byte @0x28  encode: 0xff extended (0xfe = same extended family)
//       byte @0x29  baseFrequency
//       u32be@0x2a  numFrames
//       u16be@0x44  sample size (bits: 16 here)
//       data    @0x54  (16-bit BE mono → swapped to LE for WAV)
//   * COMMAND-LIST branch (the dumper's original path): walks the sound
//     command list, finds the bufferCmd (`cmd & 0x8000`) whose p2 points at
//     the sound header, reads the header: fmt u16be @0 must be 1; num_mods
//     u16be @2, skip 6·num_mods bytes; num_cmds u16be; 8-byte commands.
//     Standard header: frames u32be @+4, 8-bit mono, data @+22; extended
//     (encode 254/255): frames @+22, sample size u16be @+48, data @+64.
//     16-bit samples are big-endian → swapped to LE for WAV.
//
// Duration laws (ticket 001 — the executor's per-op sound durations):
//   * stored snd at the ENGINE rate: ticks = floor(frames × 30 / rate_trunc)
//     — reproduces the measured ambience table 1538 = 297, 1544 = 303
//     (recon2.py's ParseSoundFormat override note; the true-rate floor would
//     give 296).
//   * one-shot WAV law: ticks = floor(frames × 30 / (raw >> 16)) at the
//     resource's TRUE rate — reproduces the measured one-shot table
//     (804=33, 848=54, 821=33, 1141=101, 916=8, 822=21, 857=107, 1122=45,
//     1123=39, 856=102, 1111=229 — durs.py's extracted-WAV convention,
//     recon2.py SND table). The thousand-truncated law applied to the
//     0x56ee-class one-shots would give 34/55/103/108/232 — the measured
//     table pins the true-rate reading; the class split (soundtrack vs
//     one-shot) is the readout-000 §1.4 class table, carried in
//     hwh-logic::timeline (SOUNDTRACK_IDS) — the truncation is golden-
//     discriminated ONLY on the ambiences (they gate the play-open speech).
//
// decomp provenance flag: decomp/src/sound/ is an EMPTY annotation dir —
// the decode law is dumper-law + the ParseSoundFormat asm site. The
// playback/tick band is HH16 seg 10e0: TimedSoundTick FUN_10e0_0cc1
// (100 ms throttle) at decomp/src/engine/borland_runtime.cpp:387-389.
#![allow(dead_code)]

use crate::byter;
use crate::wav::WavData;

/// Fixed offsets of the inline extended sampled-sound header (module header).
pub const STORED_RATE_OFF: usize = 0x1c;
pub const STORED_FRAMES_OFF: usize = 0x2a;
pub const STORED_ENC_OFF: usize = 0x28;
pub const STORED_BITS_OFF: usize = 0x44;
pub const STORED_DATA_OFF: usize = 0x54;

/// The engine's ParseSoundFormat rate law (`10e0:12f2`): the Fixed rate's
/// upper 16 bits, truncated to whole thousands (22050 → 22000).
pub fn engine_rate_hz(rate_raw: u32) -> u32 {
    (rate_raw >> 16) / 1000 * 1000
}

/// The true (untruncated) rate of a stored resource — the one-shot law.
pub fn true_rate_hz(rate_raw: u32) -> u32 {
    rate_raw >> 16
}

/// floor(duration × 30) for `frames` at `rate` Hz — the tick law
/// ("tick = 30 × seconds", durations.json note).
pub fn frames_to_ticks(frames: u32, rate: u32) -> u32 {
    if rate == 0 {
        return 0;
    }
    (frames as u64 * 30 / rate as u64) as u32
}

/// The STORED-SND header fields read per the engine law (module header).
/// Returns `(frames, rate_raw, channels, bits, data_start, data_len)`.
pub fn stored_header(data: &[u8]) -> Option<(u32, u32, u32, u16, usize, usize)> {
    if data.len() < STORED_DATA_OFF {
        return None;
    }
    let rate_raw = byter::u32be_at(data, STORED_RATE_OFF)?;
    let frames = byter::u32be_at(data, STORED_FRAMES_OFF)?;
    let enc = data[STORED_ENC_OFF];
    let channels = byter::u32be_at(data, 0x18)?;
    let bits = byter::u16be_at(data, STORED_BITS_OFF)?;
    // The extended-sampled-header signature: encode 0xfe/0xff, a nonzero
    // rate word, and nonzero frames. Anything else falls through to the
    // command-list walk.
    if enc != 0xfe && enc != 0xff {
        return None;
    }
    if rate_raw == 0 || frames == 0 {
        return None;
    }
    let total = data.len();
    let data_len = total.saturating_sub(STORED_DATA_OFF);
    Some((frames, rate_raw, channels, bits, STORED_DATA_OFF, data_len))
}

/// Decode the STORED-SND branch at the TRUE resource rate — the
/// extraction-parity law (the dumper wrote the corpus WAVs at the header's
/// own rate; `Assets::snd` byte-parity tests pin it).
pub fn decode_stored(data: &[u8]) -> Option<WavData> {
    let (frames, rate_raw, channels, bits, start, avail) = stored_header(data)?;
    let rate = true_rate_hz(rate_raw);
    let bytes_per_sample = (bits / 8) as usize;
    let size = (frames as usize)
        .saturating_mul(channels as usize)
        .saturating_mul(bytes_per_sample);
    let size = size.min(avail);
    let mut audio = data[start..start + size].to_vec();
    if bits == 16 {
        for chunk in audio.as_chunks_mut::<2>().0 {
            chunk.swap(0, 1);
        }
    }
    Some(WavData {
        sample_rate: rate,
        channels: channels.min(u16::MAX as u32) as u16,
        bits_per_sample: bits,
        samples: audio,
    })
}

/// Decode the STORED-SND branch at the ENGINE (truncated) rate — the
/// playback-law view whose PCM length ÷ sample_rate IS the engine duration
/// (used by the audio host; the executor reads [`soundclock::SoundClock`]
/// directly).
pub fn decode_stored_engine_rate(data: &[u8]) -> Option<WavData> {
    let (frames, rate_raw, channels, bits, start, avail) = stored_header(data)?;
    let rate = engine_rate_hz(rate_raw);
    let bytes_per_sample = (bits / 8) as usize;
    let size = (frames as usize)
        .saturating_mul(channels as usize)
        .saturating_mul(bytes_per_sample);
    let size = size.min(avail);
    let mut audio = data[start..start + size].to_vec();
    if bits == 16 {
        for chunk in audio.as_chunks_mut::<2>().0 {
            chunk.swap(0, 1);
        }
    }
    Some(WavData {
        sample_rate: rate,
        channels: channels.min(u16::MAX as u32) as u16,
        bits_per_sample: bits,
        samples: audio,
    })
}

pub fn decode(data: &[u8]) -> Option<WavData> {
    // Dispatch (module header): the stored-snd signature first — every
    // corpus sample resource carries it; the command-list walk stays for
    // genuinely command-shaped resources.
    if stored_header(data).is_some() {
        return decode_stored(data);
    }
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
        for chunk in audio.as_chunks_mut::<2>().0 {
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

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn engine_rate_truncates_to_thousands() {
        assert_eq!(engine_rate_hz(0x5622_0000), 22000, "0x5622 → 22050 → 22000");
        assert_eq!(engine_rate_hz(0x56ee_8b9f), 22000, "0x56ee → 22254 → 22000");
        assert_eq!(true_rate_hz(0x56ee_8b9f), 22254);
        assert_eq!(true_rate_hz(0x5622_0000), 22050);
    }

    #[test]
    fn frames_to_ticks_floors() {
        assert_eq!(frames_to_ticks(218112, 22000), 297, "1538 at the engine law");
        assert_eq!(frames_to_ticks(222720, 22000), 303, "1544 at the engine law");
        assert_eq!(frames_to_ticks(74225, 22254), 100); // sanity floor
    }
}
