//! The L10 DSP render evidence (`--ignored --nocapture`): renders words and
//! the demo paragraph through the full chain and writes WAV files to /tmp
//! for the CEO's ear-ball check. NO test side effects in the normal gate.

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

#[test]
#[ignore]
fn render_l10_evidence() {
    std::fs::create_dir_all("/tmp/sv_l10").expect("mkdir");
    let eng = SvEngine::new();
    for (name, text) in [
        ("cafe", "cafe"),
        ("cabana", "cabana"),
        ("fox", "fox"),
        ("dog", "dog"),
        ("wire", "wire"),
        ("demo_para", "quick fox dog cabana wire banana"),
    ] {
        match eng.speak(text, &VoiceSpec::default()) {
            Ok(a) => {
                let (peak, rms, voiced) = stats(&a.samples);
                let path = format!("/tmp/sv_l10/{name}.wav");
                write_wav(&path, a.sample_rate, &a.samples);
                println!(
                    "{name}: {rate} Hz, {n} samples ({ms:.0} ms), peak {peak:.4}, \
                     rms {rms:.4}, voiced {voiced} -> {path}",
                    rate = a.sample_rate,
                    n = a.samples.len(),
                    ms = a.samples.len() as f64 * 1000.0 / f64::from(a.sample_rate),
                );
            }
            Err(e) => println!("{name}: REFUSED — {e}"),
        }
    }
}
