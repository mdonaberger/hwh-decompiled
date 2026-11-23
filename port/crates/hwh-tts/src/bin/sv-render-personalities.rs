//! B3 render harness: all 20 Win16 personalities through the FULL SV
//! chain (the same utterance set), with the per-stage parameter table.
//!
//! LAW: every personality renders through `SvEngine` exactly as the game
//! would drive it — `SVSETPERSONALITY(i)` (the personality-first reset,
//! param.rs select_personality) then `speak`. The render config is the
//! personality-row sync law (`SvEngine::render_config`, SVENG32
//! 0x1c2050b0-0x1c2051eb). Clean-room: NO proprietary DLLs at runtime,
//! NO MacInTalk anywhere — the numbers printed below are read from the
//! port's own tables (presets.rs, golden-diffed against svtts.dll file
//! 0x16380) and the decoded laws.
//!
//! Usage:
//!   sv-render-personalities --out <dir>          render 20 WAVs + table
//!   sv-render-personalities --probe              sentence-coverage probe
//!
//! Evidence layout (out dir):
//!   NN-<Name>.wav          11025 Hz mono 16-bit PCM, the utterance set
//!   table.tsv              the per-personality verification table

use std::fmt::Write as _;
use std::path::PathBuf;

use hwh_tts::sv::engine::{SvEngine, VoiceEngine, VoiceSpec};
use hwh_tts::sv::param::{EngineParams, ParamId};
use hwh_tts::sv::presets::PRESETS_WIN16;

/// THE utterance set — identical text for all 20 personalities (three
/// sentences: greetings + the game's own framing + plosive/fricative/
/// nasal/stress coverage).
const UTTERANCES: &str = "hello, hollywood. the quick brown fox jumps over the lazy dog. row your boat over the roaring waters.";

fn fnv1a(samples: &[f32]) -> u64 {
    let mut h: u64 = 0xcbf2_9ce4_8422_2325;
    for s in samples {
        let bits = (s * 32768.0).round().clamp(-32768.0, 32767.0) as i64 as u64;
        for byte in bits.to_le_bytes() {
            h ^= u64::from(byte);
            h = h.wrapping_mul(0x0000_0100_0000_01b3);
        }
    }
    h
}

fn rms(samples: &[f32]) -> f32 {
    if samples.is_empty() {
        return 0.0;
    }
    (samples.iter().map(|s| s * s).sum::<f32>() / samples.len() as f32).sqrt()
}

/// Zero crossings per second — a rough brightness/pitch-density proxy.
fn zcr_per_sec(samples: &[f32], rate: u32) -> f64 {
    let mut z = 0u64;
    for w in samples.windows(2) {
        if (w[0] < 0.0) != (w[1] < 0.0) {
            z += 1;
        }
    }
    if samples.len() < 2 {
        return 0.0;
    }
    z as f64 * rate as f64 / (samples.len() - 1) as f64
}

/// Autocorrelation f0 proxy: dominant period in 40..500 Hz over the
/// strongest-energy 8192-sample window. HONEST LABEL: a proxy, not the
/// engine's own pitch word — it validates that the anchors moved.
fn f0_proxy(samples: &[f32], rate: u32) -> f64 {
    let win = 8192.min(samples.len());
    if win < 300 {
        return 0.0;
    }
    // strongest-energy window start
    let mut best_start = 0;
    let mut best_e = -1.0f64;
    let step = (samples.len() - win / 2).max(1);
    let mut start = 0;
    while start + win <= samples.len() || start == 0 {
        let end = (start + win).min(samples.len());
        let e: f64 = samples[start..end].iter().map(|s| *s as f64 * *s as f64).sum();
        if e > best_e {
            best_e = e;
            best_start = start;
        }
        if start + win >= samples.len() {
            break;
        }
        start += step;
    }
    let seg = &samples[best_start..(best_start + win).min(samples.len())];
    let min_lag = (rate / 500).max(2) as usize; // 500 Hz cap
    let max_lag = ((rate / 40) as usize).min(seg.len() / 2).max(min_lag + 1); // 40 Hz floor
    let energy: f64 = seg.iter().map(|s| *s as f64 * *s as f64).sum();
    if energy <= 0.0 {
        return 0.0;
    }
    let mut best_lag = 0usize;
    let mut best_r = 0.0f64;
    for lag in min_lag..=max_lag {
        let mut dot = 0.0f64;
        for (i, s) in seg.iter().enumerate().take(seg.len() - lag) {
            dot += *s as f64 * seg[i + lag] as f64;
        }
        let r = dot / energy;
        if r > best_r {
            best_r = r;
            best_lag = lag;
        }
    }
    if best_lag == 0 {
        return 0.0;
    }
    f64::from(rate) / f64::from(best_lag as u32)
}

fn write_wav(path: &PathBuf, rate: u32, samples: &[f32]) -> std::io::Result<()> {
    use std::io::Write;
    let mut f = std::fs::File::create(path)?;
    let data_len = (samples.len() * 2) as u32;
    f.write_all(b"RIFF")?;
    f.write_all(&(36 + data_len).to_le_bytes())?;
    f.write_all(b"WAVEfmt ")?;
    f.write_all(&16u32.to_le_bytes())?;
    f.write_all(&1u16.to_le_bytes())?; // PCM
    f.write_all(&1u16.to_le_bytes())?; // mono
    f.write_all(&rate.to_le_bytes())?;
    f.write_all(&(rate * 2).to_le_bytes())?;
    f.write_all(&2u16.to_le_bytes())?;
    f.write_all(&16u16.to_le_bytes())?;
    f.write_all(b"data")?;
    f.write_all(&data_len.to_le_bytes())?;
    for s in samples {
        let v = (s * 32768.0).round().clamp(-32768.0, 32767.0) as i16;
        f.write_all(&v.to_le_bytes())?;
    }
    Ok(())
}

fn probe() {
    println!("== coverage probe: utterance set through the phonemizer ==");
    let eng = SvEngine::new();
    println!("-- speak() on the full text:");
    match eng.speak(UTTERANCES, &VoiceSpec::default()) {
        Ok(a) => println!("OK   full speak: {} samples", a.samples.len()),
        Err(e) => println!("FAIL full speak: {e}"),
    }
    for sentence in hwh_tts::sv::phonemize::slice_sentences(UTTERANCES) {
        println!("-- slice {sentence:?}");
        match eng.phonemize_text(&sentence) {
            Ok(recs) => {
                let codes: Vec<u16> = recs.iter().map(|r| r.code).collect();
                println!("OK   {:?}: {} records {:?}", sentence, recs.len(), codes);
            }
            Err(e) => println!("FAIL {:?}: {e}", sentence),
        }
    }
}

struct Row {
    name: String,
    // stage 1: preset → params
    p_rate: i32,
    p_pitch: i32,
    p_inflection: i32,
    // stage 3: frames → render config (the sync-law words)
    c_pitch: i32,
    c_rate: i32,
    c_style: i32,
    c_glottal: i32,
    c_jitter: i32,
    c_range: i32,
    // stage 2: params → frames
    frame_count: usize,
    ms_total: u32,
    // stage 4: render
    samples: Vec<f32>,
}

fn render_all(out_dir: Option<&str>) -> Result<(), String> {
    let out: PathBuf = out_dir
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("../.omc/org/20261102-1300/evidence/B3-sv-personalities"));
    std::fs::create_dir_all(&out).map_err(|e| format!("mkdir {out:?}: {e}"))?;

    let mut rows: Vec<Row> = Vec::new();
    for (idx, preset) in PRESETS_WIN16.iter().enumerate() {
        let mut eng = SvEngine::new();
        eng.set_param(ParamId::Personality, idx as i32)
            .map_err(|e| format!("{}: {e:?}", preset.name))?;
        // STAGE 1 preset→params: the personality-first reset words.
        let p: &EngineParams = eng.params();
        let (p_rate, p_pitch, p_inflection) = (p.rate, p.pitch, p.inflection);
        // STAGE 2 params→frames (voice-independent fn+0x04 law) — per
        // sentence, exactly speak()'s chain (slicer → ring → frames).
        let mut frame_count = 0usize;
        let mut ms_total = 0u32;
        for sentence in hwh_tts::sv::phonemize::slice_sentences(UTTERANCES) {
            let frames = eng.frames_text(&sentence)?;
            frame_count += frames.iter().map(|f| usize::from(f.frame_count)).sum::<usize>();
            ms_total += frames.iter().map(|f| u32::from(f.duration_ms)).sum::<u32>();
        }
        // STAGE 3 frames→render config: the sync-law words.
        let c = eng.render_config();
        let (c_pitch, c_rate) = (i32::from(c.pitch), i32::from(c.rate));
        let (c_style, c_glottal, c_jitter, c_range) =
            (i32::from(c.style), i32::from(c.glottal), i32::from(c.jitter), i32::from(c.range));
        // STAGE 4 render config→PCM.
        let audio = eng.speak(UTTERANCES, &VoiceSpec::default())?;
        assert_eq!(audio.sample_rate, 11025);
        rows.push(Row {
            name: preset.name.to_string(),
            p_rate,
            p_pitch,
            p_inflection,
            c_pitch,
            c_rate,
            c_style,
            c_glottal,
            c_jitter,
            c_range,
            frame_count,
            ms_total,
            samples: audio.samples,
        });
    }

    // the table + WAVs
    let mut tsv = String::new();
    tsv.push_str("idx\tname\tw2_rate\tparams.rate\tw0_pitch\tparams.pitch\tw16_inflection\tctx.pitch\tctx.rate\tctx.style\tctx.glottal\tctx.jitter\tctx.range\tframes\tms\tticks\tsamples\trms\tzcr/s\tf0_proxy\tfnv1a\twav\n");
    for (idx, r) in rows.iter().enumerate() {
        let ticks = (r.samples.len() as u64 * 30) / 11025;
        let wav = format!("{idx:02}-{}.wav", r.name.replace(' ', ""));
        write_wav(&out.join(&wav), 11025, &r.samples)
            .map_err(|e| format!("write {wav}: {e}"))?;
        let mut line = String::new();
        let _ = write!(
            line,
            "{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{}\t{:.4}\t{:.1}\t{:.1}\t{:016x}\t{}",
            idx, r.name, r.p_rate, r.p_rate, r.p_pitch, r.p_pitch, r.p_inflection,
            r.c_pitch, r.c_rate, r.c_style, r.c_glottal, r.c_jitter, r.c_range,
            r.frame_count, r.ms_total, ticks, r.samples.len(),
            rms(&r.samples), zcr_per_sec(&r.samples, 11025), f0_proxy(&r.samples, 11025),
            fnv1a(&r.samples), wav
        );
        tsv.push_str(&line);
        tsv.push('\n');
    }
    std::fs::write(out.join("table.tsv"), tsv).map_err(|e| format!("write table: {e}"))?;

    // console table
    println!(
        "{:>2} {:<14} {:>4} {:>4} {:>5} {:>5} {:>6} {:>7} {:>6} {:>6} {:>7} {:>9} {:>8} {:>6} {:>10}",
        "i", "name", "w0", "ctxp", "w2", "ctxr", "w16", "glottal", "jitter", "style", "ms",
        "samples", "rms", "zcr/s", "f0~"
    );
    for (idx, r) in rows.iter().enumerate() {
        println!(
            "{idx:>2} {:<14} {:>4} {:>4} {:>5} {:>5} {:>6} {:>7} {:>6} {:>6} {:>7} {:>9} {:>8.4} {:>6.0} {:>10.1}",
            r.name, r.p_pitch, r.c_pitch, r.p_rate, r.c_rate, r.p_inflection,
            r.c_glottal, r.c_jitter, r.c_style, r.ms_total, r.samples.len(),
            rms(&r.samples), zcr_per_sec(&r.samples, 11025), f0_proxy(&r.samples, 11025)
        );
    }
    // pairwise distinctness
    let mut same = Vec::new();
    for i in 0..rows.len() {
        for j in i + 1..rows.len() {
            if rows[i].samples == rows[j].samples {
                same.push(format!("{} == {}", rows[i].name, rows[j].name));
            }
        }
    }
    println!(
        "pairwise: {} of 190 pairs identical{}",
        same.len(),
        if same.is_empty() { String::new() } else { format!(": {same:?}") }
    );
    println!("wavs + table.tsv in {}", out.display());
    Ok(())
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    if args.iter().any(|a| a == "--probe") {
        probe();
        return;
    }
    let out = args
        .windows(2)
        .find(|w| w[0] == "--out")
        .map(|w| w[1].clone());
    if let Err(e) = render_all(out.as_deref()) {
        eprintln!("error: {e}");
        std::process::exit(1);
    }
}
