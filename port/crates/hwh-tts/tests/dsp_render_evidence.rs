//! The L11 render evidence (`--ignored --nocapture`): renders words and two
//! paragraphs of DIFFERENT lengths through the full chain, writes WAV files
//! plus a per-phoneme timing table to /tmp/sv_l11 for the pitch-track
//! analysis (the readout's per-voiced-phoneme F0 table). NO test side
//! effects in the normal gate.
//!
//! Timing law for the table: fn+0x08 writes one 0x20-byte event per 8 ms
//! frame starting at event index 0; the synth plays from event index 5
//! (the lead-trim, `ctl::CtlRenderer::render_events` doc) and each event
//! renders N = fs*1.25/rate samples (rate 150 → 91 at 11025,
//! .text+0x69f0-0x6a12 with the constants 150/60 at 0x1c01512c/e).

use hwh_tts::sv::{SvEngine, VoiceEngine, VoiceSpec};

fn write_wav(path: &str, rate: u32, samples: &[f32]) {
    // 16-bit mono PCM WAV, dependency-free (the crate has no deps by law).
    let mut pcm = Vec::with_capacity(samples.len() * 2);
    for s in samples {
        let v = (s.clamp(-1.0, 1.0) * 32767.0) as i16;
        pcm.extend_from_slice(&v.to_le_bytes());
    }
    let byte_len = pcm.len() as u32;
    let mut out = Vec::with_capacity(44 + pcm.len());
    out.extend_from_slice(b"RIFF");
    out.extend_from_slice(&(36 + byte_len).to_le_bytes());
    out.extend_from_slice(b"WAVE");
    out.extend_from_slice(b"fmt ");
    out.extend_from_slice(&16u32.to_le_bytes());
    out.extend_from_slice(&1u16.to_le_bytes()); // PCM
    out.extend_from_slice(&1u16.to_le_bytes()); // mono
    out.extend_from_slice(&rate.to_le_bytes());
    out.extend_from_slice(&(rate * 2).to_le_bytes()); // byte rate
    out.extend_from_slice(&2u16.to_le_bytes()); // block align
    out.extend_from_slice(&16u16.to_le_bytes()); // bits
    out.extend_from_slice(b"data");
    out.extend_from_slice(&byte_len.to_le_bytes());
    out.extend_from_slice(&pcm);
    std::fs::write(path, out).expect("write wav");
}

fn stats(samples: &[f32]) -> (f32, f32, usize) {
    let peak = samples.iter().fold(0.0f32, |m, s| m.max(s.abs()));
    let rms = if samples.is_empty() {
        0.0
    } else {
        (samples.iter().map(|s| s * s).sum::<f32>() / samples.len() as f32).sqrt()
    };
    let voiced = samples.iter().filter(|s| s.abs() > 1e-4).count();
    (peak, rms, voiced)
}

/// Per-phoneme played-sample timing (the pitch-track anchor table):
/// played events start at index 5; each event renders N = 91 samples
/// (fs 11025, rate 150); samples are the PADDED render length law of the
/// pump (0x2000-byte buffers), so the table stores speech-space offsets.
fn timing_table(eng: &SvEngine, text: &str) -> Option<(usize, Vec<String>)> {
    let frames = eng.frames_text(text).ok()?;
    let rate = 150i32; // the default utterance rate (preset w2 at the seam)
    let n_per_event = (11025.0 * 1.25 / f64::from(rate)) as usize; // 91
    let mut lines = Vec::new();
    let mut ev = 5usize; // the lead-trimmed playhead
    for f in &frames {
        let t4 = &hwh_tts::sv::engine_tables::T4_PHONEMES[f.code as usize % 110];
        let start = ev.saturating_sub(5) * n_per_event;
        let end = (ev + usize::from(f.frame_count)).saturating_sub(5) * n_per_event;
        lines.push(format!(
            "{}\t{:#04x}\t{}\t{}\t{}\t{}\t{}\t{}\t{:?}",
            t4.name, f.code, f.stress, f.duration_ms, f.frame_count,
            t4.feature, start, end.saturating_sub(start), f.params
        ));
        ev += usize::from(f.frame_count);
    }
    Some((n_per_event, lines))
}

#[test]
#[ignore]
fn render_l11_evidence() {
    std::fs::create_dir_all("/tmp/sv_l11").expect("mkdir");
    let eng = SvEngine::new();
    let words = [
        ("cafe", "cafe"),
        ("cabana", "cabana"),
        ("hello", "hello"),
        ("fox", "fox"),
        ("banana", "banana"),
    ];
    // two paragraphs of different lengths (the ticket's length evidence)
    let paras = [
        ("para_short", "The quick brown fox."),
        (
            "para_long",
            "Gabriel took the vacant table at the cabaret and ordered a black coffee \
             before the band began the second set of the night.",
        ),
    ];
    let mut timing = String::new();
    for (name, text) in words.iter().chain(paras.iter()) {
        match eng.speak(text, &VoiceSpec::default()) {
            Ok(a) => {
                let (peak, rms, voiced) = stats(&a.samples);
                let path = format!("/tmp/sv_l11/{name}.wav");
                write_wav(&path, a.sample_rate, &a.samples);
                println!(
                    "{name}: {rate} Hz, {n} samples ({ms:.0} ms), peak {peak:.4}, \
                     rms {rms:.4}, voiced {voiced} -> {path}",
                    rate = a.sample_rate,
                    n = a.samples.len(),
                    ms = a.samples.len() as f64 * 1000.0 / f64::from(a.sample_rate),
                );
                if let Some((n_per_event, lines)) = timing_table(&eng, text) {
                    timing.push_str(&format!(
                        "== {name} {:?} (N/event = {n_per_event})\nname\tcode\tstress\tdur_ms\tframes\tT1\tstart\tnsamples\tt4params\n",
                        text
                    ));
                    timing.push_str(&lines.join("\n"));
                    timing.push('\n');
                }
            }
            Err(e) => println!("{name}: REFUSED — {e}"),
        }
    }
    let _ = std::fs::write("/tmp/sv_l11/timing.tsv", timing);
    println!("timing table -> /tmp/sv_l11/timing.tsv");
}

/// The L12 pitch-reader evidence (`--ignored --nocapture`): the same words
/// through the L12 reader chain, writing WAVs + a timing table to
/// /tmp/sv_l12 for the per-voiced-phoneme F0 table (the readout's worked
/// example). The per-event pitch WORDS come from the public render only;
/// the law-level predicted values are hand-derived in
/// `.omc/org/20261102-0534/notes/pitch-reader-law.md` §8.
#[test]
#[ignore]
fn render_l12_pitch_evidence() {
    std::fs::create_dir_all("/tmp/sv_l12").expect("mkdir");
    let eng = SvEngine::new();
    let words = [
        ("hello", "hello"),
        ("cafe", "cafe"),
        ("banana", "banana"),
        ("cabana", "cabana"),
        ("fox", "fox"),
    ];
    let paras = [
        ("para_short", "The quick brown fox."),
        (
            "para_long",
            "Gabriel took the vacant table at the cabaret and ordered a black coffee \
             before the band began the second set of the night.",
        ),
    ];
    let mut timing = String::new();
    for (name, text) in words.iter().chain(paras.iter()) {
        match eng.speak(text, &VoiceSpec::default()) {
            Ok(a) => {
                let (peak, rms, voiced) = stats(&a.samples);
                let path = format!("/tmp/sv_l12/{name}.wav");
                write_wav(&path, a.sample_rate, &a.samples);
                println!(
                    "{name}: {rate} Hz, {n} samples ({ms:.0} ms), peak {peak:.4}, \
                     rms {rms:.4}, voiced {voiced} -> {path}",
                    rate = a.sample_rate,
                    n = a.samples.len(),
                    ms = a.samples.len() as f64 * 1000.0 / f64::from(a.sample_rate),
                );
                if let Some((n_per_event, lines)) = timing_table(&eng, text) {
                    timing.push_str(&format!(
                        "== {name} {:?} (N/event = {n_per_event})\nname\tcode\tstress\tdur_ms\tframes\tT1\tstart\tnsamples\tt4params\n",
                        text
                    ));
                    timing.push_str(&lines.join("\n"));
                    timing.push('\n');
                }
            }
            Err(e) => println!("{name}: REFUSED — {e}"),
        }
    }
    let _ = std::fs::write("/tmp/sv_l12/timing.tsv", timing);
    println!("timing table -> /tmp/sv_l12/timing.tsv");
}

/// The L14 level evidence (`--ignored --nocapture`): the wraparound
/// counter over the regenerated renders (the MIT definition: output jumps
/// from near +full scale to near -full in a single step) + per-file peak.
#[test]
#[ignore]
fn render_l14_level_evidence() {
    std::fs::create_dir_all("/tmp/sv_l14").expect("mkdir");
    let eng = SvEngine::new();
    for (name, text) in [
        ("hello", "hello"),
        ("cafe", "cafe"),
        ("banana", "banana"),
        ("cabana", "cabana"),
        ("fox", "fox"),
    ] {
        let a = eng.speak(text, &VoiceSpec::default()).expect("render");
        let words: Vec<i16> = a.samples.iter().map(|s| (s * 32768.0) as i16).collect();
        let mut wraps = 0usize;
        for i in 1..words.len() {
            let d = words[i] as i32 - words[i - 1] as i32;
            if d.abs() > 32768 {
                wraps += 1;
            }
        }
        let peak = a.samples.iter().fold(0.0f32, |m, s| m.max(s.abs()));
        println!("{name}: {n} samples peak {peak:.4} wrap-jumps {wraps}", n = words.len());
        // write the WAV for the ac-r analysis
        let mut pcm = Vec::with_capacity(words.len() * 2);
        for w in &words {
            pcm.extend_from_slice(&w.to_le_bytes());
        }
        let bl = pcm.len() as u32;
        let mut out = Vec::new();
        out.extend_from_slice(b"RIFF");
        out.extend_from_slice(&(36 + bl).to_le_bytes());
        out.extend_from_slice(b"WAVEfmt ");
        out.extend_from_slice(&16u32.to_le_bytes());
        out.extend_from_slice(&1u16.to_le_bytes());
        out.extend_from_slice(&1u16.to_le_bytes());
        out.extend_from_slice(&11025u32.to_le_bytes());
        out.extend_from_slice(&22050u32.to_le_bytes());
        out.extend_from_slice(&2u16.to_le_bytes());
        out.extend_from_slice(&16u16.to_le_bytes());
        out.extend_from_slice(b"data");
        out.extend_from_slice(&bl.to_le_bytes());
        out.extend_from_slice(&pcm);
        std::fs::write(format!("/tmp/sv_l14/{name}.wav"), out).expect("write");
    }
}
