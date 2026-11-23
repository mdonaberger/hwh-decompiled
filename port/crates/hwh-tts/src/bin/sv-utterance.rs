//! The utterance harness: one TEXT through the FULL port chain with the
//! capture-parity outputs — the same three artifacts the winedbg engine
//! captures produce (the ring records, the fn+0x08 event table, the PCM),
//! so a capture/diff table is one run per side.
//!
//! LAW: exactly `SvEngine::speak`'s chain (slicer → ring → fn+0x04 →
//! fn+0x08 → CTL PCM), the reference-generation config the engine renders
//! under (SVSETPERSONALITY + the language bit only — engine.rs §render).
//!
//! Outputs (under --out-dir, prefixed by --name):
//!   <name>_ring.tsv     idx, code, name, duration_ms, frames, stress, flags
//!   port_events_<name>.bin  the fn+0x08 table, 0x20 B rows — the b10 raw()
//!                       layout, byte-comparable with the engine dumps
//!   <name>.wav          11025 Hz mono 16-bit PCM
//! and a census line on stdout: events / peak / wraps (|Δ| > 32768 —
//! the L14 wrap-jump law, ctl.rs) / rms / duration.

use std::io::Write as _;
use std::path::PathBuf;

use hwh_tts::sv::ctl::{CtlEvent, CtlFormat, CtlRenderer};
use hwh_tts::sv::engine::SvEngine;
use hwh_tts::sv::{fn08, record, PhonemeRecord};

fn arg(name: &str) -> Option<String> {
    let args: Vec<String> = std::env::args().collect();
    args.iter()
        .position(|a| a == name)
        .and_then(|i| args.get(i + 1))
        .cloned()
}

fn raw(e: &CtlEvent) -> [u8; 0x20] {
    let mut b = [0u8; 0x20];
    b[0x00] = e.row_f1;
    b[0x01] = e.row_f3;
    b[0x02] = e.row_f2;
    b[0x03] = e.row_p4;
    b[0x04] = e.row_p5;
    b[0x06] = e.cols_f;
    b[0x07] = e.cols_tilt;
    b[0x08] = e.cols_p;
    b[0x09] = e.row_noise;
    b[0x0a] = e.dur;
    b[0x0b] = e.code;
    b[0x0d] = e.wave_a;
    b[0x0e] = e.wave_b;
    b[0x0f] = e.wave_mix;
    b[0x10] = e.gain_idx;
    b[0x11] = e.amp_a_idx;
    b[0x12] = e.amp_b_idx;
    b[0x13] = e.noise_gain_idx;
    b[0x14] = e.col_noise;
    b[0x17] = e.flags;
    b[0x18..0x1a].copy_from_slice(&e.pitch.to_le_bytes());
    b[0x1a] = e.sel_1a;
    b[0x1b] = e.seq;
    b[0x1c..0x1e].copy_from_slice(&e.w1c.to_le_bytes());
    b[0x1e..0x20].copy_from_slice(&e.w1e.to_le_bytes());
    b
}

fn main() -> Result<(), String> {

    let trace = arg("--trace");
    let text = arg("--text");
    let pid: usize = match arg("--personality") {
        Some(v) => v.parse().map_err(|e: std::num::ParseIntError| e.to_string())?,
        None => 0,
    };
    let out_dir = PathBuf::from(arg("--out-dir").unwrap_or_else(|| "/tmp/sv-utterance".into()));
    let name = arg("--name").unwrap_or_else(|| "utterance".into());
    std::fs::create_dir_all(&out_dir).map_err(|e| e.to_string())?;

    if let Some(word) = trace {
        let upper: Vec<u8> = word.bytes().map(|b| b.to_ascii_uppercase()).collect();
        let mut text = b" ".to_vec();
        text.extend_from_slice(&upper);
        text.push(b' ');
        let lts = hwh_tts::sv::phonemize::lts::Lts::default();
        let mut cur = 1usize;
        while cur < text.len() - 1 {
            let d = lts.lookup_dict(&text, cur);
            let s = lts.lookup(&text, cur);
            println!(
                "cursor {}: dict {:?} | small {:?} | next byte {:?}",
                cur - 1,
                d,
                s,
                text.get(cur).map(|b| *b as char)
            );
            let m = d.or(s);
            match m {
                Some(m) => cur += m.consumed,
                None => break,
            }
        }
        return Ok(());
    }
    let text = text.ok_or(
        "usage: sv-utterance --text \"...\" [--personality N] [--out-dir D] [--name slug] [--trace WORD]",
    )?;

    let mut eng = SvEngine::new();
    eng.set_reference_generation(true);
    eng.set_param(hwh_tts::sv::param::ParamId::Personality, pid as i32)
        .map_err(|e| format!("personality: {e:?}"))?;
    let ctx = eng.render_config();

    let mut all_pcm: Vec<u8> = Vec::new();
    let mut total_events = 0usize;
    let mut ring_w = String::new();
    let mut events_bin: Vec<u8> = Vec::new();

    let sentences = hwh_tts::sv::phonemize::slice_sentences(&text);
    let last = sentences.len().saturating_sub(1);
    for (si, sentence) in sentences.iter().enumerate() {
        let frames = eng.frames_text(sentence)?;
        let (tokens, rewrites) = hwh_tts::sv::phonemize::SoftVoicePhonemizer::new()
            .phonemize(sentence)
            .unwrap_or_else(|e| panic!("tokens: {e}"));
        ring_w.push_str(format!("-- sentence {si}: {sentence:?}\n").as_str());
        ring_w.push_str("tokens: ");
        for t in &tokens {
            ring_w.push_str(&format!("{} ", t.spelling()));
        }
        ring_w.push('\n');
        for w in &rewrites {
            ring_w.push_str(&format!("rewrite: {w:?}\n"));
        }
        ring_w.push_str("idx\tcode\tname\tdur_ms\tframes\tstress\tflags\n");
        for (i, r) in frames.iter().enumerate() {
            ring_w.push_str(&format!(
                "{}\t{}\t{}\t{}\t{}\t{}\t{:#x}\n",
                i,
                r.code,
                hwh_tts::sv::engine_tables::T4_PHONEMES
                    .get(usize::from(r.code))
                    .map_or("?", |t| t.name),
                r.duration_ms,
                r.frame_count,
                r.stress,
                r.flags,
            ));
        }
        let recs: Vec<PhonemeRecord> = frames
            .iter()
            .map(|f| PhonemeRecord {
                code: f.code,
                duration_ms: f.duration_ms,
                stress: f.stress,
                flags: f.flags,
                context: hwh_tts::sv::engine_tables::t4_feature(f.code),
                raw: [0; record::RECORD_STRIDE],
            })
            .collect();
        let classes: Vec<u16> = frames
            .iter()
            .map(|f| u16::from(record::classify(hwh_tts::sv::engine_tables::t4_feature(f.code))))
            .collect();
        let mut evs = fn08::emit_utterance(&recs, &ctx, &classes);
        if evs.last().is_some_and(|e| e.row_f1 == 0xff) {
            evs.pop();
        }
        for e in &evs {
            events_bin.extend_from_slice(&raw(e));
        }
        total_events += evs.len();
        let mut renderer = CtlRenderer::new(CtlFormat::default_11025());
        all_pcm.extend(renderer.render_events(&evs, si == last));
    }

    std::fs::write(out_dir.join(format!("{name}_ring.tsv")), ring_w).map_err(|e| e.to_string())?;
    std::fs::write(out_dir.join(format!("port_events_{name}.bin")), &events_bin)
        .map_err(|e| e.to_string())?;

    let wav_path = out_dir.join(format!("{name}.wav"));
    let data_len = all_pcm.len() as u32;
    let wr = |f: &mut std::fs::File, b: &[u8]| f.write_all(b).map_err(|e| e.to_string());
    let mut f = std::fs::File::create(&wav_path).map_err(|e| e.to_string())?;
    wr(&mut f, b"RIFF")?;
    wr(&mut f, &(36 + data_len).to_le_bytes())?;
    wr(&mut f, b"WAVEfmt ")?;
    wr(&mut f, &16u32.to_le_bytes())?;
    wr(&mut f, &1u16.to_le_bytes())?;
    wr(&mut f, &1u16.to_le_bytes())?;
    wr(&mut f, &11025u32.to_le_bytes())?;
    wr(&mut f, &22050u32.to_le_bytes())?;
    wr(&mut f, &2u16.to_le_bytes())?;
    wr(&mut f, &16u16.to_le_bytes())?;
    wr(&mut f, b"data")?;
    wr(&mut f, &data_len.to_le_bytes())?;
    wr(&mut f, &all_pcm)?;

    let port: Vec<i16> = all_pcm
        .as_chunks::<2>()
        .0
        .iter()
        .map(|c| i16::from_le_bytes(*c))
        .collect();
    let wraps = port[1..]
        .iter()
        .zip(&port[..port.len() - 1])
        .filter(|(&a, &b)| i32::from(a).abs_diff(i32::from(b)) > 32768)
        .count();
    let peak = port.iter().map(|&v| i32::from(v).abs()).max().unwrap_or(0);
    let rms = if port.is_empty() {
        0.0
    } else {
        (port.iter().map(|&v| f64::from(v) * f64::from(v)).sum::<f64>() / port.len() as f64).sqrt()
    };
    println!(
        "{name}: personality {pid} sentences {} events {total_events} samples {} ({:.2} s) peak {peak} wraps {wraps} rms {rms:.0} -> {}",
        sentences.len(),
        port.len(),
        f64::from(port.len() as u32) / 11025.0,
        wav_path.display(),
    );
    Ok(())
}
