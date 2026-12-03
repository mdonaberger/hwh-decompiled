//! sv-session — the SoftVoice engine behind `hwh_tts::protocol`, session form.
//!
//! One `SvEngine` lives for the whole session — the renderer carries its
//! coefficient state across utterances (`sv::engine`, round 121), as the
//! Win16 process kept one SVTTS — with one request/response pair per
//! utterance. Each request applies the nine `SVSet*` values HH16 sent, in
//! HH16's order (personality first, the engine's own reset law), through the
//! engine's domain checks: an out-of-range value changes nothing, exactly as
//! the DLL's setters answer `0x1B62` and store nothing (svtts.dll 1:cc58).
//! The request's `text` is the translator's buffer — what the host's
//! SVTextToPhon wrote into the guest's `buf` for SVNarrate — and is spoken
//! with [`SvEngine::speak_translated`]: the phonetic spellings read as the
//! Win16 streamer reads them, the `{usync N}` marks placed. It is answered
//! with the PCM plus the `SVSyncMessages` the SoftVoice streamer would post
//! for the request's narrate flags (`sv::sync::notifications`).
//!
//! A text with nothing speakable is not an error: the DLL posts its
//! end-of-utterance message at once (svtts.dll 1:271d → 1:2aec), so the
//! session answers an empty utterance and the host posts 1001 immediately.
//!
//! Modes:
//! - (default)   serve requests on stdin until EOF
//! - `--wav OUT.wav [options] TEXT`   render once and write a playable WAV;
//!   a summary of the utterance goes to stderr
//! - `--frame [options] TEXT`         write one response frame to stdout
//!
//! Options: `--sv name=value` (any of the nine, repeatable), `--narrate N`.

use std::io::{BufRead, Write};

use hwh_tts::protocol::{
    canonical_wav, decode_request, encode_error, encode_response, Notification, NARRATE_FLAGS_HH16,
    Request, Response, SvParams,
};
use hwh_tts::sv::engine::{SvEngine, VoiceSpec, DEFAULT_SAMPLE_RATE};
use hwh_tts::sv::param::ParamId;
use hwh_tts::sv::sync::notifications;
use hwh_tts::sv::caption_clock::{self, Caption};
use hwh_tts::voice::error_text;

/// `0x1B59` — "Phoneme code error": the translator's own failure surface.
const ERR_PHONEME_CODE: u16 = 0x1B59;
/// `0x1B5A` — "Can't allocate necessary memory": the engine's other failures.
const ERR_ALLOC: u16 = 0x1B5A;
/// What the engine reports for text with nothing speakable.
const NO_SPEAKABLE: &str = "sv: no speakable sentence in input";

fn param_id(name: &str) -> ParamId {
    match name {
        "personality" => ParamId::Personality,
        "rate" => ParamId::Rate,
        "pitch" => ParamId::Pitch,
        "f0_range" => ParamId::Inflection,
        "f0_perturb" => ParamId::Roughness,
        "av_bias" => ParamId::AvBias,
        "vowel_factor" => ParamId::Vowel,
        "voicing_mode" => ParamId::VoicingMode,
        "f0_style" => ParamId::F0Style,
        _ => unreachable!("SvParams::lines yields only its nine names"),
    }
}

/// Apply the request's parameters the way HH16's `seg099_0621` does:
/// nine setters in order, each ignored (with the engine's text on stderr)
/// when the engine rejects it — HH16 never reads a setter's return value.
fn apply_params(engine: &mut SvEngine, sv: &SvParams) {
    for (name, value) in sv.lines() {
        if let Err(e) = engine.set_param(param_id(name), value) {
            eprintln!("sv-session: SVSet{name}({value}) rejected: {} (value kept)", e.message);
        }
    }
}

/// The engine half of the protocol: one request → one response, or the
/// SoftVoice error code `SVNarrate` would return.
/// The Mac master's caption clock for the play a request belongs to: the
/// request's `lut=` line (a per-play pacing table; empty for the engine's own
/// pace), else `HWH_CAPTION_LUT` (the path of the master's durations.json);
/// none without either. A table is built once per path.
fn caption_lut(engine: &SvEngine, r: &Request) -> Option<std::sync::Arc<Vec<Caption>>> {
    static LUTS: std::sync::Mutex<Option<std::collections::HashMap<String, std::sync::Arc<Vec<Caption>>>>> =
        std::sync::Mutex::new(None);
    let path = match r.lut.as_deref() {
        Some("") => return None,
        Some(p) => p.to_owned(),
        None => std::env::var("HWH_CAPTION_LUT").ok()?,
    };
    let mut luts = LUTS.lock().unwrap_or_else(|e| e.into_inner());
    let map = luts.get_or_insert_with(std::collections::HashMap::new);
    if let Some(c) = map.get(&path) {
        return Some(c.clone());
    }
    let captions = caption_clock::load(&path).map_err(|e| eprintln!("sv-session: caption table {path}: {e} — the engine's own pace")).ok()?;
    let captions = std::sync::Arc::new(caption_clock::build(engine, captions));
    eprintln!("sv-session: the Mac's caption clock: {} sentences from {path}", captions.len());
    map.insert(path, captions.clone());
    Some(captions)
}

/// `HWH_CAPTION_LUT` names the master's caption table: with it, every
/// utterance that finds its caption is re-synthesized at the rate that makes
/// it last the caption's window (the Mac's clock, `sv::caption_clock`);
/// without it, or for an utterance with no caption, the engine's own pace.
/// An utterance's length in ms from its samples: what the host will play.
fn utterance_ms(u: &hwh_tts::sv::engine::Utterance) -> u32 {
    ((u.audio.samples.len() as u64 * 1000) / u.audio.sample_rate as u64) as u32
}

fn speak(engine: &mut SvEngine, r: &Request) -> Result<Response, u16> {
    apply_params(engine, &r.sv);
    let voice = VoiceSpec { voice: r.vt, ..VoiceSpec::default() };
    // the play's place in the caption table: both run in play order, so
    // each utterance looks for its caption from the last match on
    static CAPTION_AT: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
    let target = caption_lut(engine, r).and_then(|captions| {
        caption_clock::best(&captions, &caption_clock::request_codes(&r.text), CAPTION_AT.load(std::sync::atomic::Ordering::Relaxed))
            .map(|m| {
                // strictly forward: the next utterance looks past this run
                CAPTION_AT.store(m.last + 1, std::sync::atomic::Ordering::Relaxed);
                (m.first, m.last, m.similarity, m.dur_ms(&captions))
            })
    });
    let utterance = match engine.speak_translated(&r.text, &voice) {
        Ok(u) => u,
        Err(e) if e == NO_SPEAKABLE => {
            eprintln!("sv-session: nothing speakable in {:?} — an empty utterance", r.text);
            return Ok(Response {
                duration_ticks: 0,
                wav: canonical_wav(&[], DEFAULT_SAMPLE_RATE),
                sync: Vec::new(),
            });
        }
        Err(e) => {
            eprintln!("sv-session: {:?}: {e}", r.text);
            return Err(if e.contains("Phoneme") { ERR_PHONEME_CODE } else { ERR_ALLOC });
        }
    };
    let utterance = match target {
        None => utterance,
        Some((k, last, sim, target_ms)) => {
            let natural = utterance_ms(&utterance);
            let rate0 = engine.params().rate;
            let mut utterance = utterance;
            let mut rate = rate0;
            let mut tries = 0;
            while tries < 4 {
                let have = utterance_ms(&utterance);
                if (f64::from(have) - f64::from(target_ms)).abs() <= caption_clock::TOLERANCE * f64::from(target_ms) {
                    break;
                }
                let Some(next) = caption_clock::paced_rate(rate, have, target_ms) else { break };
                if engine.set_param(ParamId::Rate, next).is_err() {
                    break;
                }
                match engine.speak_translated(&r.text, &voice) {
                    Ok(u) => utterance = u,
                    Err(_) => break,
                }
                rate = next;
                tries += 1;
            }
            eprintln!(
                "sv-session: caption clock: sentence{} {} (match {:.2}, {} ms): the engine's {} ms at rate {} -> {} ms at rate {}",
                if k == last { "" } else { "s" },
                if k == last { (k + 1).to_string() } else { format!("{}-{}", k + 1, last + 1) },
                sim, target_ms, natural, rate0, utterance_ms(&utterance), rate
            );
            utterance
        }
    };
    // The renderer's words came from i16 / 32768 — exactly representable,
    // so the round trip is lossless; anything else saturates.
    let samples: Vec<i16> = utterance
        .audio
        .samples
        .iter()
        .map(|s| (s * 32768.0) as i16)
        .collect();
    let sync: Vec<Notification> = notifications(&utterance.marks, r.narrate)
        .into_iter()
        .map(|n| Notification { sample: n.sample, message: n.message, value: n.value })
        .collect();
    Ok(Response {
        duration_ticks: utterance.audio.duration_ticks(),
        wav: canonical_wav(&samples, utterance.audio.sample_rate),
        sync,
    })
}

fn answer(engine: &mut SvEngine, request: &[u8]) -> Vec<u8> {
    match decode_request(request) {
        Ok(r) => speak(engine, &r).map_or_else(|code| encode_error(code), |resp| encode_response(&resp)),
        Err(e) => {
            eprintln!("sv-session: {e}");
            encode_error(ERR_PHONEME_CODE)
        }
    }
}

/// The SESSION form repairs the engine's output wrap by default (see
/// `sv::output_repair`): the port plays what this process hands out, and
/// the game's own voice rows pop on the engine's own output stage. The
/// one-shot form stays engine-true — it is what the captures and the
/// parity gates are made with. `HWH_TTS_ENGINE_TRUE` set (to anything)
/// keeps the session engine-true too.
fn session_output_repair() -> bool {
    std::env::var_os("HWH_TTS_ENGINE_TRUE").is_none()
}

fn serve() -> Result<(), String> {
    let mut engine = SvEngine::new();
    engine.set_output_repair(session_output_repair());
    eprintln!(
        "sv-session: output repair {}",
        if session_output_repair() { "on (HWH_TTS_ENGINE_TRUE set turns it off)" } else { "off: engine-true" }
    );
    let stdin = std::io::stdin();
    let mut out = std::io::stdout();
    let mut pending: Vec<u8> = Vec::new();
    let mut line = Vec::new();
    let mut count = 0usize;
    loop {
        line.clear();
        let n = stdin
            .lock()
            .read_until(b'\n', &mut line)
            .map_err(|e| format!("stdin: {e}"))?;
        if n == 0 {
            break;
        }
        let is_text = line.strip_prefix(b"text=").is_some();
        pending.extend_from_slice(&line);
        if is_text {
            out.write_all(&answer(&mut engine, &pending))
                .map_err(|e| format!("stdout: {e}"))?;
            out.flush().map_err(|e| format!("stdout: {e}"))?;
            pending.clear();
            count += 1;
        }
    }
    eprintln!("sv-session: served {count} request(s)");
    Ok(())
}

struct Options {
    narrate: u32,
    sv: SvParams,
    out: Option<String>,
    text: String,
}

fn parse_options(args: &[String], want_out: bool) -> Result<Options, String> {
    let mut o = Options {
        narrate: NARRATE_FLAGS_HH16,
        sv: SvParams::default(),
        out: None,
        text: String::new(),
    };
    let mut words: Vec<&str> = Vec::new();
    let mut it = args.iter();
    while let Some(a) = it.next() {
        match a.as_str() {
            "--narrate" => {
                o.narrate = it
                    .next()
                    .ok_or("--narrate needs a value")?
                    .parse()
                    .map_err(|_| "bad --narrate".to_string())?
            }
            "--sv" => {
                let kv = it.next().ok_or("--sv needs name=value")?;
                let (name, value) = kv.split_once('=').ok_or("--sv needs name=value")?;
                let value: i32 = value.parse().map_err(|_| format!("bad --sv value in {kv}"))?;
                if !o.sv.set(name, value) {
                    return Err(format!("unknown --sv name {name}"));
                }
            }
            other if other.starts_with("--") => return Err(format!("unknown option {other}")),
            other => words.push(other),
        }
    }
    if want_out {
        if words.is_empty() {
            return Err("--wav needs an output file and a text".into());
        }
        o.out = Some(words.remove(0).to_owned());
    }
    o.text = words.join(" ");
    if o.text.is_empty() {
        return Err("need a text to speak".into());
    }
    Ok(o)
}

/// A short human summary of one utterance (the `--wav` mode's stderr).
fn summarize(resp: &Response) {
    let samples = resp.wav.len().saturating_sub(44) / 2;
    let peak = resp.wav[44..]
        .chunks_exact(2)
        .map(|c| i16::from_le_bytes([c[0], c[1]]).unsigned_abs())
        .max()
        .unwrap_or(0);
    let mut by_message: Vec<(u16, usize)> = Vec::new();
    for n in &resp.sync {
        match by_message.iter_mut().find(|(m, _)| *m == n.message) {
            Some((_, k)) => *k += 1,
            None => by_message.push((n.message, 1)),
        }
    }
    eprintln!(
        "sv-session: {} samples ({:.3} s), {} ticks, peak {}",
        samples,
        samples as f64 / f64::from(DEFAULT_SAMPLE_RATE),
        resp.duration_ticks,
        peak
    );
    for (message, k) in by_message {
        eprintln!("sv-session:   message {message} × {k}");
    }
    for n in resp.sync.iter().take(40) {
        eprintln!(
            "sv-session:     @{:>7} ({:.3} s)  {}  value {}",
            n.sample,
            n.sample as f64 / f64::from(DEFAULT_SAMPLE_RATE),
            n.message,
            n.value
        );
    }
    if resp.sync.len() > 40 {
        eprintln!("sv-session:     … {} more", resp.sync.len() - 40);
    }
}

fn oneshot(args: &[String], want_out: bool) -> Result<(), String> {
    let o = parse_options(args, want_out)?;
    let mut engine = SvEngine::new();
    engine.set_output_repair(std::env::var_os("HWH_TTS_REPAIR").is_some());
    let r = Request { voice: String::new(), vt: 0, text: o.text, sv: o.sv, narrate: o.narrate, lut: None };
    let resp = speak(&mut engine, &r)
        .map_err(|code| format!("{} ({code:#06x})", error_text(u32::from(code)).0))?;
    if let Some(out) = o.out.as_deref() {
        std::fs::write(out, &resp.wav).map_err(|e| format!("{out}: {e}"))?;
        eprintln!("sv-session: wrote {out}");
        summarize(&resp);
    } else {
        std::io::stdout()
            .write_all(&encode_response(&resp))
            .map_err(|e| format!("stdout: {e}"))?;
    }
    Ok(())
}

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let result = match args.first().map(String::as_str) {
        None => serve(),
        Some("--wav") => oneshot(&args[1..], true),
        Some("--frame") => oneshot(&args[1..], false),
        Some(flag) => Err(format!(
            "unknown flag {flag}; use --wav OUT.wav [options] TEXT, --frame [options] TEXT, or no args (serve)"
        )),
    };
    if let Err(e) = result {
        eprintln!("sv-session: {e}");
        std::process::exit(1);
    }
}
