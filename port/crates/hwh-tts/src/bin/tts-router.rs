//! # tts-router — the pluggable TTS engine router (R-09).
//!
//! One process, many voices: a `tts-router` speaks the `hwh_tts::protocol`
//! v2 session contract to the host (HH16's `SVTTS` surface) on its own
//! stdio, and routes every utterance to the engine configured for that
//! character slot:
//!
//! - **Authentic SoftVoice** (the default): the built-in clean-room 1996
//!   engine — zero network, instant, the original voices.
//! - **Local neural TTS**: Pocket-TTS, or any OpenAI-compatible local HTTP
//!   speech server (Kokoro, Piper, Chatterbox, `piper-http`, …).
//! - **Cloud AI TTS**: ElevenLabs, OpenAI TTS, OpenRouter audio models,
//!   Google Gemini.
//!
//! Every route is keyed by the request's `vt` (the SoftVoice personality as
//! a 1-based slot 1..=20) with an optional `mood=<n>` line (the script's
//! mood opcode) and the nine `sv_*` parameters. A routed line is resampled
//! to 22,050 Hz mono 16-bit (the host reads a response's rate from its WAV
//! header, so the richer voices keep their top end) so the host's wave
//! device and mouth sync are untouched; the mouth-class `1008` / `usync`
//! `1007` marks are re-derived from the routed audio's own amplitude
//! envelope so the character's mouth still animates in sync.
//!
//! Synthesis is cached content-addressedly — `sha256(provider, voice, text,
//! mood, rate, pitch)` — so replaying a play never re-bills or re-synthesizes
//! an unchanged line. API keys are read from the OS-native secure store
//! (macOS Keychain via `security find-generic-password`, Linux Secret
//! Service via `secret-tool`) and never written to disk by this process. Any
//! failure — offline, rate-limited, 4xx/5xx, bad audio — falls back to the
//! authentic SoftVoice engine for that line and logs it.
//!
//! ## Configuration
//!
//! `HWH_TTS_CONFIG` names a JSON file (default `tts-router.json` beside the
//! binary; `--gen-config` prints a template). Its shape:
//!
//! ```json
//! {
//!   "default": "softvoice",
//!   "voices": {
//!     "1": { "provider": "openai", "voice": "alloy", "mood_prompts": {"2": "sad"} },
//!     "3": { "provider": "elevenlabs", "voice": "<voice_id>" },
//!     "5": { "provider": "local", "endpoint": "http://127.0.0.1:8000/v1/audio/speech", "voice": "af_heart" }
//!     "8": { "provider": "softvoice", "sv": { "pitch": 112, "rate": 150 } }
//!   }
//! }
//! ```
//!
//! A route's `"sv"` object sets SoftVoice parameters on every line that
//! reaches the authentic engine for that slot (a fallback, or `softvoice`
//! itself) — a custom personality; its names are the nine `sv_*` parameters.
//! A request may carry a `lut=<path>` line, the play's own caption schedule
//! (per-play pacing): it replaces `HWH_CAPTION_LUT` for that request, and an
//! empty one asks for the engine's own pace.
//!
//! `HWH_TTS_DRY_RUN=1` disables every network call (always falls back).

use std::collections::HashMap;
use std::io::{BufRead, Read, Write};
use std::time::Instant;

use hwh_tts::protocol::{
    canonical_wav, decode_request, encode_error, encode_response, Notification, Request, Response,
};
use hwh_tts::sv::engine::{SvEngine, VoiceSpec, DEFAULT_SAMPLE_RATE};
use hwh_tts::sv::param::ParamId;
use hwh_tts::sv::sync::notifications;
use hwh_tts::sv::caption_clock::{self, Caption};

const ERR_PHONEME_CODE: u16 = 0x1B59;
const ERR_ALLOC: u16 = 0x1B5A;
const NO_SPEAKABLE: &str = "sv: no speakable sentence in input";

// ── sha256 (std-only, dependency-free; FIPS 180-4) ──────────────────────────

pub fn sha256_hex(msg: &[u8]) -> String {
    const K: [u32; 64] = [
        0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
        0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
        0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
        0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
        0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
        0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
        0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
        0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
    ];
    let mut h: [u32; 8] = [
        0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
    ];
    let bit_len = (msg.len() as u64) * 8;
    let mut data = msg.to_vec();
    data.push(0x80);
    while data.len() % 64 != 56 {
        data.push(0);
    }
    data.extend_from_slice(&bit_len.to_be_bytes());
    for chunk in data.chunks(64) {
        let mut w = [0u32; 64];
        for (i, word) in chunk.chunks(4).enumerate() {
            w[i] = u32::from_be_bytes([word[0], word[1], word[2], word[3]]);
        }
        for i in 16..64 {
            let s0 = w[i - 15].rotate_right(7) ^ w[i - 15].rotate_right(18) ^ (w[i - 15] >> 3);
            let s1 = w[i - 2].rotate_right(17) ^ w[i - 2].rotate_right(19) ^ (w[i - 2] >> 10);
            w[i] = w[i - 16].wrapping_add(s0).wrapping_add(w[i - 7]).wrapping_add(s1);
        }
        let (mut a, mut b, mut c, mut d, mut e, mut f, mut g, mut hh) =
            (h[0], h[1], h[2], h[3], h[4], h[5], h[6], h[7]);
        for i in 0..64 {
            let s1 = e.rotate_right(6) ^ e.rotate_right(11) ^ e.rotate_right(25);
            let ch = (e & f) ^ ((!e) & g);
            let t1 = hh.wrapping_add(s1).wrapping_add(ch).wrapping_add(K[i]).wrapping_add(w[i]);
            let s0 = a.rotate_right(2) ^ a.rotate_right(13) ^ a.rotate_right(22);
            let maj = (a & b) ^ (a & c) ^ (b & c);
            let t2 = s0.wrapping_add(maj);
            hh = g;
            g = f;
            f = e;
            e = d.wrapping_add(t1);
            d = c;
            c = b;
            b = a;
            a = t1.wrapping_add(t2);
        }
        h[0] = h[0].wrapping_add(a);
        h[1] = h[1].wrapping_add(b);
        h[2] = h[2].wrapping_add(c);
        h[3] = h[3].wrapping_add(d);
        h[4] = h[4].wrapping_add(e);
        h[5] = h[5].wrapping_add(f);
        h[6] = h[6].wrapping_add(g);
        h[7] = h[7].wrapping_add(hh);
    }
    h.iter().map(|x| format!("{x:08x}")).collect()
}

// ── configuration ───────────────────────────────────────────────────────────

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Route {
    pub provider: String,
    pub voice: String,
    pub endpoint: Option<String>,
    pub mood_prompts: HashMap<String, String>,
    pub rate: Option<String>,
    pub pitch: Option<String>,
    /// SoftVoice parameters the route sets on a line the authentic engine
    /// speaks for this slot: the nine `sv_*` names → values.
    pub sv: HashMap<String, i32>,
}
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Config {
    pub default: String,
    pub voices: HashMap<String, Route>,
}

impl Default for Config {
    fn default() -> Self {
        Config { default: "softvoice".into(), voices: HashMap::new() }
    }
}

/// A tiny, forgiving JSON value tree — enough for the router's flat config.
#[derive(Debug, Clone)]
pub enum Json {
    Str(String),
    Obj(Vec<(String, Json)>),
    /// A bare scalar's text (a number, true, false, null).
    Raw(String),
    Other,
}

pub fn parse_json(text: &str) -> Result<Json, String> {
    struct P<'a> {
        s: &'a [u8],
        i: usize,
    }
    impl P<'_> {
        fn ws(&mut self) {
            while self.i < self.s.len() && self.s[self.i].is_ascii_whitespace() {
                self.i += 1;
            }
        }
        fn eat(&mut self, c: u8) -> bool {
            self.ws();
            if self.i < self.s.len() && self.s[self.i] == c {
                self.i += 1;
                true
            } else {
                false
            }
        }
        fn value(&mut self) -> Result<Json, String> {
            self.ws();
            let c = *self.s.get(self.i).ok_or("unexpected end of JSON")?;
            match c {
                b'{' => {
                    self.i += 1;
                    let mut obj = Vec::new();
                    if self.eat(b'}') {
                        return Ok(Json::Obj(obj));
                    }
                    loop {
                        let k = match self.value()? {
                            Json::Str(s) => s,
                            _ => return Err("object key must be a string".into()),
                        };
                        if !self.eat(b':') {
                            return Err("expected ':'".into());
                        }
                        obj.push((k, self.value()?));
                        if self.eat(b',') {
                            continue;
                        }
                        if self.eat(b'}') {
                            break;
                        }
                        return Err("expected ',' or '}'".into());
                    }
                    Ok(Json::Obj(obj))
                }
                b'"' => {
                    self.i += 1;
                    let mut out = String::new();
                    loop {
                        let ch = *self.s.get(self.i).ok_or("unterminated string")?;
                        self.i += 1;
                        if ch == b'"' {
                            break;
                        }
                        if ch == b'\\' {
                            let e = *self.s.get(self.i).ok_or("unterminated escape")?;
                            self.i += 1;
                            match e {
                                b'n' => out.push('\n'),
                                b't' => out.push('\t'),
                                b'r' => out.push('\r'),
                                b'u' => {
                                    let hex = self.s.get(self.i..self.i + 4).ok_or("bad \\u escape")?;
                                    self.i += 4;
                                    let cp = u32::from_str_radix(
                                        std::str::from_utf8(hex).map_err(|_| "bad \\u")?,
                                        16,
                                    )
                                    .map_err(|_| "bad \\u escape")?;
                                    out.push(char::from_u32(cp).unwrap_or('?'));
                                }
                                other => out.push(other as char),
                            }
                            continue;
                        }
                        out.push(ch as char);
                    }
                    Ok(Json::Str(out))
                }
                _ => {
                    // numbers / literals / arrays / null: one opaque unit; a bare
                    // scalar (a number, true, false, null) keeps its text
                    let start = self.i;
                    let mut depth = 0usize;
                    while self.i < self.s.len() {
                        let ch = self.s[self.i];
                        if depth == 0 && (ch == b',' || ch == b'}' || ch == b']') {
                            break;
                        }
                        if ch == b'[' || ch == b'{' {
                            depth += 1;
                        } else if ch == b']' || ch == b'}' {
                            depth = depth.saturating_sub(1);
                        }
                        self.i += 1;
                    }
                    if self.i == start {
                        return Err("empty value".into());
                    }
                    let raw = std::str::from_utf8(&self.s[start..self.i]).unwrap_or("").trim();
                    if raw.is_empty() || raw.contains('[') || raw.contains('{') { Ok(Json::Other) } else { Ok(Json::Raw(raw.to_owned())) }
                }
            }
        }
    }
    let mut p = P { s: text.as_bytes(), i: 0 };
    p.value()
}

pub fn parse_config(text: &str) -> Result<Config, String> {
    let root = parse_json(text).map_err(|e| format!("tts-router config: {e}"))?;
    let mut cfg = Config { default: "softvoice".into(), voices: HashMap::new() };
    let obj = match root {
        Json::Obj(o) => o,
        _ => return Err("tts-router config: root must be an object".into()),
    };
    for (k, v) in &obj {
        match k.as_str() {
            "default" => {
                if let Json::Str(s) = v {
                    cfg.default = s.clone();
                }
            }
            "voices" => {
                if let Json::Obj(voices) = v {
                    for (vk, rv) in voices {
                        let fields = match rv {
                            Json::Obj(f) => f,
                            _ => continue,
                        };
                        let mut route = Route {
                            provider: String::new(),
                            voice: String::new(),
                            endpoint: None,
                            mood_prompts: HashMap::new(),
                            rate: None,
                            pitch: None,
                            sv: HashMap::new(),
                        };
                        for (fk, fv) in fields {
                            match (fk.as_str(), fv) {
                                ("provider", Json::Str(s)) => route.provider = s.clone(),
                                ("voice", Json::Str(s)) => route.voice = s.clone(),
                                ("endpoint", Json::Str(s)) => route.endpoint = Some(s.clone()),
                                ("rate", Json::Str(s)) => route.rate = Some(s.clone()),
                                ("pitch", Json::Str(s)) => route.pitch = Some(s.clone()),
                                ("mood_prompts", Json::Obj(mps)) => {
                                    for (mk, mv) in mps {
                                        if let Json::Str(ms) = mv {
                                            route.mood_prompts.insert(mk.clone(), ms.clone());
                                        }
                                    }
                                }
                                ("sv", Json::Obj(ps)) => {
                                    for (pk, pv) in ps {
                                        let v = match pv {
                                            Json::Str(s) => s.trim().parse::<i32>().ok(),
                                            Json::Raw(s) => s.trim().parse::<i32>().ok(),
                                            _ => None,
                                        };
                                        if let Some(v) = v {
                                            route.sv.insert(pk.clone(), v);
                                        }
                                    }
                                }
                                _ => {}
                            }
                        }
                        if !route.provider.is_empty() {
                            cfg.voices.insert(vk.clone(), route);
                        }
                    }
                }
            }
            _ => {}
        }
    }
    Ok(cfg)
}

// ── secure API-key lookup (OS-native stores) ───────────────────────────────

fn run_capture(cmd: &str, args: &[&str]) -> Option<String> {
    let out = std::process::Command::new(cmd).args(args).output().ok()?;
    if !out.status.success() {
        return None;
    }
    let s = String::from_utf8(out.stdout).ok()?;
    let t = s.trim();
    (!t.is_empty()).then(|| t.to_owned())
}

/// Read a provider's API key from the OS-native secure store, falling back to
/// an environment variable `<PROVIDER>_API_KEY`. Never logs the key.
pub fn secret(provider: &str) -> Option<String> {
    #[cfg(target_os = "macos")]
    {
        let svc = format!("hwh-tts-{provider}");
        if let Some(v) = run_capture("security", &["find-generic-password", "-a", provider, "-s", &svc, "-w"]) {
            return Some(v);
        }
    }
    #[cfg(all(unix, not(target_os = "macos")))]
    {
        let svc = format!("hwh-tts-{provider}");
        if let Some(v) = run_capture("secret-tool", &["lookup", "service", &svc, "username", provider]) {
            return Some(v);
        }
    }
    let var = format!("{}_API_KEY", provider.to_uppercase().replace('-', "_"));
    std::env::var(&var).ok().filter(|s| !s.is_empty())
}

/// Store a provider's API key in the OS-native secure store.
pub fn secret_store(provider: &str, key: &str) -> Result<(), String> {
    #[cfg(target_os = "macos")]
    {
        let svc = format!("hwh-tts-{provider}");
        let _ = run_capture("security", &["delete-generic-password", "-a", provider, "-s", &svc]);
        let out = std::process::Command::new("security")
            .args(["add-generic-password", "-a", provider, "-s", &svc, "-w", key, "-U"])
            .output()
            .map_err(|e| e.to_string())?;
        if out.status.success() {
            Ok(())
        } else {
            Err(String::from_utf8_lossy(&out.stderr).trim().to_owned())
        }
    }
    #[cfg(not(target_os = "macos"))]
    {
        let _ = (provider, key);
        Err("secret_store: only the macOS Keychain is implemented in this build".into())
    }
}

// ── audio helpers ───────────────────────────────────────────────────────────

#[derive(Debug, Clone)]
pub struct Pcm {
    pub sample_rate: u32,
    pub channels: u16,
    pub samples: Vec<i16>,
}

/// Decode a RIFF/WAVE blob (PCM 8/16-bit) or a bare 16-bit LE PCM blob at `fallback_rate`.
pub fn decode_wav_or_pcm(bytes: &[u8], fallback_rate: u32) -> Result<Pcm, String> {
    if bytes.len() >= 44 && &bytes[0..4] == b"RIFF" && &bytes[8..12] == b"WAVE" {
        let mut pos = 12;
        let mut ch = 1u16;
        let mut sr = fallback_rate;
        let mut bits = 16u16;
        let mut data: Option<&[u8]> = None;
        while pos + 8 <= bytes.len() {
            let id = &bytes[pos..pos + 4];
            let sz = u32::from_le_bytes([bytes[pos + 4], bytes[pos + 5], bytes[pos + 6], bytes[pos + 7]]) as usize;
            if id == b"fmt " && pos + 24 <= bytes.len() {
                ch = u16::from_le_bytes([bytes[pos + 10], bytes[pos + 11]]);
                sr = u32::from_le_bytes([bytes[pos + 12], bytes[pos + 13], bytes[pos + 14], bytes[pos + 15]]);
                bits = u16::from_le_bytes([bytes[pos + 22], bytes[pos + 23]]);
            } else if id == b"data" {
                let end = (pos + 8 + sz).min(bytes.len());
                data = Some(&bytes[pos + 8..end]);
                break;
            }
            pos += 8 + sz + (sz & 1);
        }
        let d = data.ok_or("WAV has no data chunk")?;
        let bps = (bits / 8) as usize;
        if bps == 0 || bps > 2 {
            return Err(format!("unsupported WAV bit depth {bits}"));
        }
        let n = d.len() / bps;
        let mut samples = Vec::with_capacity(n);
        for i in 0..n {
            if bps == 2 {
                samples.push(i16::from_le_bytes([d[i * 2], d[i * 2 + 1]]));
            } else {
                samples.push(((d[i] as i16) - 128) * 256);
            }
        }
        return Ok(Pcm { sample_rate: sr, channels: ch.max(1), samples });
    }
    let n = bytes.len() / 2;
    let mut samples = Vec::with_capacity(n);
    for i in 0..n {
        samples.push(i16::from_le_bytes([bytes[i * 2], bytes[i * 2 + 1]]));
    }
    Ok(Pcm { sample_rate: fallback_rate, channels: 1, samples })
}

/// Linear-interpolated resample of mono i16 PCM, with a 3-tap pre-filter when decimating.
pub fn resample_mono(samples: &[i16], src_rate: u32, dst_rate: u32) -> Vec<i16> {
    if src_rate == dst_rate || samples.is_empty() {
        return samples.to_vec();
    }
    let src: Vec<f32> = samples.iter().map(|&s| f32::from(s) / 32768.0).collect();
    let lp: Vec<f32> = if src_rate > dst_rate {
        src.iter()
            .enumerate()
            .map(|(i, s)| {
                let a = src[i.saturating_sub(1)];
                let b = src[(i + 1).min(src.len() - 1)];
                (a + 2.0 * s + b) * 0.25
            })
            .collect()
    } else {
        src
    };
    let ratio = f64::from(src_rate) / f64::from(dst_rate);
    let out_n = (lp.len() as f64 / ratio).floor() as usize;
    let mut out = Vec::with_capacity(out_n);
    for i in 0..out_n {
        let pos = i as f64 * ratio;
        let i0 = pos.floor() as usize;
        let i1 = (i0 + 1).min(lp.len() - 1);
        let frac = (pos - i0 as f64) as f32;
        let v = lp[i0] + (lp[i1] - lp[i0]) * frac;
        out.push((v.clamp(-1.0, 1.0) * 32767.0) as i16);
    }
    out
}

/// Routed (neural/cloud) audio is delivered at this rate — the host reads a
/// response's rate from its WAV header (svtts_mac.c: le32(wav + 24)), so the
/// richer voices keep their top end instead of being cut to 11,025 Hz.
pub const ROUTED_SAMPLE_RATE: u32 = 22050;

/// Convert arbitrary PCM to mono 16-bit at `dst_rate` (routed audio: [`ROUTED_SAMPLE_RATE`]).
pub fn to_canonical(pcm: &Pcm, dst_rate: u32) -> Vec<i16> {
    let mono: Vec<i16> = if pcm.channels >= 2 {
        let frames = pcm.samples.len() / pcm.channels as usize;
        (0..frames)
            .map(|i| {
                let mut acc = 0i32;
                for c in 0..pcm.channels as usize {
                    acc += i32::from(pcm.samples[i * pcm.channels as usize + c]);
                }
                (acc / i32::from(pcm.channels)) as i16
            })
            .collect()
    } else {
        pcm.samples.clone()
    };
    resample_mono(&mono, pcm.sample_rate, dst_rate)
}

/// Amplitude-envelope mouth marks for routed audio: a mouth-class `1008`
/// mark per ~90 ms voiced window (value = amplitude bucket 1..=5), so the
/// host's mouth class keeps animating against neural/cloud audio.
pub fn envelope_marks(samples: &[i16], rate: u32) -> Vec<(u64, u16, u16)> {
    let win = (rate as usize / 11).max(1);
    let mut marks = Vec::new();
    let mut any_voice = false;
    for (wi, chunk) in samples.chunks(win).enumerate() {
        let peak = chunk.iter().map(|&s| s.unsigned_abs()).max().unwrap_or(0);
        if peak > 600 {
            any_voice = true;
            marks.push(((wi * win) as u64, 1008, (peak / 6000).clamp(1, 5) as u16));
        }
    }
    if !any_voice {
        marks.push((0, 1007, 1));
    }
    marks
}

// ── content-addressed cache ─────────────────────────────────────────────────

pub struct Cache {
    pub dir: std::path::PathBuf,
    hits: u64,
    misses: u64,
}

impl Cache {
    pub fn open(dir: impl Into<std::path::PathBuf>) -> Self {
        let dir = dir.into();
        let _ = std::fs::create_dir_all(&dir);
        Cache { dir, hits: 0, misses: 0 }
    }

    /// The key of a synthesis: sha256(provider, voice, text, mood, rate, pitch).
    pub fn key(provider: &str, voice: &str, text: &str, mood: u32, rate: &str, pitch: &str) -> String {
        let msg = format!("{provider}\0{voice}\0{text}\0{mood}\0{rate}\0{pitch}");
        sha256_hex(msg.as_bytes())
    }

    pub fn get(&mut self, key: &str) -> Option<Vec<u8>> {
        match std::fs::read(self.dir.join(format!("{key}.wav"))) {
            Ok(b) => {
                self.hits += 1;
                Some(b)
            }
            Err(_) => {
                self.misses += 1;
                None
            }
        }
    }

    pub fn put(&self, key: &str, bytes: &[u8]) {
        let tmp = self.dir.join(format!("{key}.tmp"));
        if std::fs::write(&tmp, bytes).is_ok() {
            let _ = std::fs::rename(&tmp, self.dir.join(format!("{key}.wav")));
        }
    }

    pub fn stats(&self) -> (u64, u64) {
        (self.hits, self.misses)
    }
}

// ── providers & HTTP (curl for every scheme) ────────────────────────────────

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Provider {
    SoftVoice,
    Local,
    OpenAi,
    ElevenLabs,
    OpenRouter,
    Gemini,
}

impl Provider {
    pub fn from_str(s: &str) -> Provider {
        match s.to_ascii_lowercase().as_str() {
            "local" | "pocket-tts" | "pockettts" | "kokoro" | "piper" | "openai-compatible" => Provider::Local,
            "openai" => Provider::OpenAi,
            "elevenlabs" | "11labs" => Provider::ElevenLabs,
            "openrouter" => Provider::OpenRouter,
            "gemini" | "google" => Provider::Gemini,
            _ => Provider::SoftVoice,
        }
    }
    pub fn name(self) -> &'static str {
        match self {
            Provider::SoftVoice => "softvoice",
            Provider::Local => "local",
            Provider::OpenAi => "openai",
            Provider::ElevenLabs => "elevenlabs",
            Provider::OpenRouter => "openrouter",
            Provider::Gemini => "gemini",
        }
    }
}

/// A routing request after config resolution.
#[derive(Debug, Clone)]
pub struct Routed<'a> {
    pub provider: Provider,
    pub voice: &'a str,
    pub mood: u32,
    pub endpoint: Option<&'a str>,
    pub mood_prompt: Option<&'a str>,
    pub speed: Option<&'a str>,
}

fn json_escape(s: &str) -> String {
    let mut o = String::with_capacity(s.len() + 2);
    for c in s.chars() {
        match c {
            '"' => o.push_str("\\\""),
            '\\' => o.push_str("\\\\"),
            '\n' => o.push_str("\\n"),
            '\r' => o.push_str("\\r"),
            '\t' => o.push_str("\\t"),
            c if (c as u32) < 0x20 => o.push_str(&format!("\\u{:04x}", c as u32)),
            c => o.push(c),
        }
    }
    o
}

struct JsonStr<'a>(&'a str);
impl std::fmt::Display for JsonStr<'_> {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "\"{}\"", json_escape(self.0))
    }
}

fn base64_decode(s: &str) -> Result<Vec<u8>, String> {
    const T: &[u8; 64] = b"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    let mut out = Vec::with_capacity(s.len() * 3 / 4);
    let mut acc = 0u32;
    let mut bits = 0u32;
    for c in s.bytes() {
        if c == b'=' || c == b'\n' || c == b'\r' {
            continue;
        }
        let v = T.iter().position(|&t| t == c).ok_or("base64: bad character")? as u32;
        acc = (acc << 6) | v;
        bits += 6;
        if bits >= 8 {
            bits -= 8;
            out.push(((acc >> bits) & 0xFF) as u8);
        }
    }
    Ok(out)
}

fn wav_wrap(pcm: &[u8], rate: u32) -> Vec<u8> {
    let n = pcm.len() as u32;
    let mut v = Vec::with_capacity(44 + pcm.len());
    v.extend_from_slice(b"RIFF");
    v.extend_from_slice(&(36 + n).to_le_bytes());
    v.extend_from_slice(b"WAVEfmt ");
    v.extend_from_slice(&16u32.to_le_bytes());
    v.extend_from_slice(&1u16.to_le_bytes());
    v.extend_from_slice(&1u16.to_le_bytes());
    v.extend_from_slice(&rate.to_le_bytes());
    v.extend_from_slice(&(rate * 2).to_le_bytes());
    v.extend_from_slice(&2u16.to_le_bytes());
    v.extend_from_slice(&16u16.to_le_bytes());
    v.extend_from_slice(b"data");
    v.extend_from_slice(&n.to_le_bytes());
    v.extend_from_slice(pcm);
    v
}

/// POST `body` to `url` with `headers` via the system `curl` (present on
/// macOS and every mainstream Linux). Returns `(status, response bytes)`;
/// the status travels on stderr so binary bodies stay intact.
fn curl_post(url: &str, headers: &[(&str, &str)], body: &[u8], max_secs: u32) -> Result<(u16, Vec<u8>), String> {
    let mut cmd = std::process::Command::new("curl");
    cmd.args([
        "-sS",
        "--max-time",
        &max_secs.to_string(),
        "-X",
        "POST",
        "--data-binary",
        "@-",
        "-w",
        "%{stderr}%{http_code}",
    ]);
    for (k, v) in headers {
        cmd.args(["-H", &format!("{k}: {v}")]);
    }
    cmd.arg(url)
        .stdin(std::process::Stdio::piped())
        .stdout(std::process::Stdio::piped())
        .stderr(std::process::Stdio::piped());
    let mut child = cmd.spawn().map_err(|e| format!("curl spawn: {e}"))?;
    if let Some(mut si) = child.stdin.take() {
        let _ = si.write_all(body);
    }
    let mut out = Vec::new();
    if let Some(mut so) = child.stdout.take() {
        let _ = so.read_to_end(&mut out);
    }
    let mut err = String::new();
    if let Some(mut se) = child.stderr.take() {
        let _ = se.read_to_string(&mut err);
    }
    let _ = child.wait();
    let status: u16 = err.trim().parse().map_err(|_| "curl: no status (is curl installed?)".to_string())?;
    Ok((status, out))
}

fn snippet(bytes: &[u8]) -> String {
    String::from_utf8_lossy(&bytes[..bytes.len().min(160)]).chars().take(160).collect()
}

fn model_for(provider: Provider, voice: &str) -> String {
    match provider {
        Provider::OpenAi => "gpt-4o-mini-tts".to_owned(),
        Provider::OpenRouter => "openai/gpt-4o-mini-tts".to_owned(),
        // local servers take "model[:voice]" in the voice string
        _ => voice.split(':').next().unwrap_or("tts-1").to_owned(),
    }
}

/// Synthesize `text` through the configured provider. Returns raw audio
/// bytes (WAV, or PCM at a provider-known rate wrapped as WAV); every
/// failure is a descriptive `Err` the session turns into a SoftVoice fallback.
pub fn synth(route: &Routed<'_>, text: &str, dry_run: bool) -> Result<Vec<u8>, String> {
    if route.provider == Provider::SoftVoice {
        return Err("softvoice".into());
    }
    if dry_run {
        return Err("dry-run: network disabled".into());
    }
    match route.provider {
        Provider::Local | Provider::OpenAi | Provider::OpenRouter => {
            let endpoint = route.endpoint.map(str::to_owned).unwrap_or_else(|| match route.provider {
                Provider::OpenAi => "https://api.openai.com/v1/audio/speech".to_owned(),
                Provider::OpenRouter => "https://openrouter.ai/api/v1/audio/speech".to_owned(),
                _ => String::new(),
            });
            if endpoint.is_empty() {
                return Err(format!("{}: no endpoint configured", route.provider.name()));
            }
            let mut body = format!(
                "{{\"model\":{},\"input\":{},\"voice\":{}",
                JsonStr(&model_for(route.provider, route.voice)),
                JsonStr(text),
                JsonStr(route.voice)
            );
            if let Some(mp) = route.mood_prompt {
                body.push_str(&format!(",\"instructions\":{}", JsonStr(&format!("Speak {mp}."))));
            }
            if let Some(sp) = route.speed {
                body.push_str(&format!(",\"speed\":{sp}"));
            }
            body.push('}');
            let auth = secret(route.provider.name()).map(|k| format!("Bearer {k}"));
            let mut headers: Vec<(&str, &str)> = vec![("Content-Type", "application/json")];
            if let Some(a) = auth.as_deref() {
                headers.push(("Authorization", a));
            }
            let (st, bytes) = curl_post(&endpoint, &headers, body.as_bytes(), 40)?;
            if st != 200 {
                return Err(format!("{}: HTTP {st} {}", route.provider.name(), snippet(&bytes)));
            }
            if bytes.len() < 64 {
                return Err(format!("{}: empty audio body", route.provider.name()));
            }
            Ok(bytes)
        }
        Provider::ElevenLabs => {
            if route.voice.is_empty() {
                return Err("elevenlabs: no voice id".into());
            }
            let key = secret("elevenlabs")
                .ok_or("elevenlabs: no API key (Keychain service hwh-tts-elevenlabs or ELEVENLABS_API_KEY)")?;
            let endpoint = route.endpoint.map(str::to_owned).unwrap_or_else(|| {
                format!("https://api.elevenlabs.io/v1/text-to-speech/{}/?output_format=pcm_22050", route.voice)
            });
            let body = format!(
                "{{\"text\":{},\"model_id\":\"eleven_multilingual_v2\"{}}}",
                JsonStr(text),
                route
                    .mood_prompt
                    .map(|m| format!(",\"context\":{}", JsonStr(&format!("Read in a {m} tone."))))
                    .unwrap_or_default()
            );
            let headers = [("Content-Type", "application/json"), ("xi-api-key", key.as_str())];
            let (st, bytes) = curl_post(&endpoint, &headers, body.as_bytes(), 40)?;
            if st != 200 {
                return Err(format!("elevenlabs: HTTP {st} {}", snippet(&bytes)));
            }
            // pcm_22050: bare 16-bit LE mono at 22,050 Hz
            Ok(wav_wrap(&bytes, 22050))
        }
        Provider::Gemini => {
            let key = secret("gemini")
                .ok_or("gemini: no API key (Keychain service hwh-tts-gemini or GEMINI_API_KEY)")?;
            let model = if route.voice.is_empty() { "gemini-2.5-flash-preview-tts" } else { route.voice };
            let endpoint = route.endpoint.map(str::to_owned).unwrap_or_else(|| {
                format!("https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent?key={key}")
            });
            let prefix = route.mood_prompt.map(|m| format!("Read in a {m} tone: ")).unwrap_or_default();
            let body = format!(
                "{{\"contents\":[{{\"parts\":[{{\"text\":{}}}]}}],\"generationConfig\":{{\"responseModalities\":[\"AUDIO\"],\"speechConfig\":{{\"voiceConfig\":{{\"prebuiltVoiceConfig\":{{\"voiceName\":\"Kore\"}}}}}}}}}}}}",
                JsonStr(&format!("{prefix}{text}"))
            );
            let headers = [("Content-Type", "application/json")];
            let (st, bytes) = curl_post(&endpoint, &headers, body.as_bytes(), 60)?;
            if st != 200 {
                return Err(format!("gemini: HTTP {st} {}", snippet(&bytes)));
            }
            let text = String::from_utf8_lossy(&bytes);
            let needle = "\"data\":\"";
            let start = text.find(needle).ok_or("gemini: no inlineData in response")? + needle.len();
            let end = text[start..].find('"').map(|e| start + e).ok_or("gemini: unterminated inlineData")?;
            let pcm = base64_decode(&text[start..end])?;
            if pcm.len() < 64 {
                return Err("gemini: empty audio".into());
            }
            // Gemini TTS answers 24 kHz 16-bit LE mono PCM
            Ok(wav_wrap(&pcm, 24000))
        }
        Provider::SoftVoice => Err("softvoice".into()),
    }
}

// ── the router session ──────────────────────────────────────────────────────

/// Decode a request plus the router's optional `mood=<n>` line.
fn decode_with_mood(bytes: &[u8]) -> Result<(Request, u32), String> {
    let text = std::str::from_utf8(bytes).map_err(|e| format!("request is not UTF-8: {e}"))?;
    let mut mood = 0u32;
    for line in text.lines() {
        if let Some(m) = line.strip_prefix("mood=") {
            mood = m.trim().parse().unwrap_or(0);
        }
    }
    let stripped: String = text.lines().filter(|l| !l.starts_with("mood=")).collect::<Vec<_>>().join("\n");
    let r = decode_request(stripped.as_bytes())?;
    Ok((r, mood))
}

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
        _ => ParamId::Rate,
    }
}

/// The Mac master's caption clock for the play a request belongs to: the
/// request's `lut=` line (a per-play pacing table; empty for the engine's own
/// pace), else `HWH_CAPTION_LUT` (the path of the master's
/// `caption_schedule.tsv`); none without either — the engine's own pace. A
/// table is built once per path.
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
    let captions = caption_clock::load(&path).map_err(|e| eprintln!("tts-router: caption table {path}: {e} — the engine's own pace")).ok()?;
    let captions = std::sync::Arc::new(caption_clock::build(engine, captions));
    eprintln!("tts-router: the Mac's caption clock: {} sentences from {path}", captions.len());
    map.insert(path, captions.clone());
    Some(captions)
}

/// An utterance's length in ms from its samples: what the host will play.
fn utterance_ms(u: &hwh_tts::sv::engine::Utterance) -> u32 {
    ((u.audio.samples.len() as u64 * 1000) / u.audio.sample_rate as u64) as u32
}

/// The authentic engine behind a fallback line — sv-session's own `speak`,
/// step for step (parameters, caption-clock pacing, output), so a line the
/// router hands back is byte-identical to what sv-session would have said.
fn softvoice_speak(engine: &mut SvEngine, r: &Request, sv: &HashMap<String, i32>) -> Result<Response, u16> {
    for (name, value) in r.sv.lines() {
        if let Err(e) = engine.set_param(param_id(name), value) {
            eprintln!("tts-router: SVSet{name}({value}) rejected: {} (value kept)", e.message);
        }
    }
    for (name, value) in sv {
        // the route's personality over the request's parameters
        if let Err(e) = engine.set_param(param_id(name), *value) {
            eprintln!("tts-router: route SVSet{name}({value}) rejected: {} (value kept)", e.message);
        }
    }
    let voice = VoiceSpec { voice: r.vt, ..VoiceSpec::default() };
    // the play's place in the caption table: both run in play order, so
    // each utterance looks for its caption from the last match on
    static CAPTION_AT: std::sync::atomic::AtomicUsize = std::sync::atomic::AtomicUsize::new(0);
    static CAPTION_KEY: std::sync::Mutex<Option<String>> = std::sync::Mutex::new(None);
    {   // another play's table starts the table's order over
        let key = r.lut.clone().unwrap_or_else(|| std::env::var("HWH_CAPTION_LUT").unwrap_or_default());
        let mut cur = CAPTION_KEY.lock().unwrap_or_else(|e| e.into_inner());
        if cur.as_deref() != Some(key.as_str()) {
            *cur = Some(key);
            CAPTION_AT.store(0, std::sync::atomic::Ordering::Relaxed);
        }
    }
    let target = caption_lut(engine, r).and_then(|captions| {
        caption_clock::best(&captions, &caption_clock::request_codes(&r.text), CAPTION_AT.load(std::sync::atomic::Ordering::Relaxed)
        ).map(|m| {
            CAPTION_AT.store(m.last + 1, std::sync::atomic::Ordering::Relaxed);
            (m.first, m.last, m.similarity, m.dur_ms(&captions))
        })
    });
    let utterance = match engine.speak_translated(&r.text, &voice) {
        Ok(u) => u,
        Err(e) if e == NO_SPEAKABLE => {
            eprintln!("tts-router: nothing speakable in {:?} — an empty utterance", r.text);
            return Ok(Response { duration_ticks: 0, wav: canonical_wav(&[], DEFAULT_SAMPLE_RATE), sync: Vec::new() });
        }
        Err(e) => {
            eprintln!("tts-router: {:?}: {e}", r.text);
            return Err(if e.contains("Phoneme") { ERR_PHONEME_CODE } else { ERR_ALLOC });
        }
    };
    // HWH_CAPTION_LUT names the master's caption table: with it, an utterance
    // that finds its caption is re-synthesized at the rate that makes it last
    // the caption's window (the Mac's clock); without it, the engine's own pace.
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
                "tts-router: caption clock: sentence{} {} (match {:.2}, {} ms): the engine's {} ms at rate {} -> {} ms at rate {}",
                if k == last { "" } else { "s" },
                if k == last { (k + 1).to_string() } else { format!("{}-{}", k + 1, last + 1) },
                sim, target_ms, natural, rate0, utterance_ms(&utterance), rate
            );
            utterance
        }
    };
    // The renderer's words came from i16 / 32768 — exactly representable,
    // so the round trip is lossless; anything else saturates.
    let samples: Vec<i16> = utterance.audio.samples.iter().map(|s| (s * 32768.0) as i16).collect();
    let sync = notifications(&utterance.marks, r.narrate)
        .into_iter()
        .map(|n| Notification { sample: n.sample, message: n.message, value: n.value })
        .collect();
    Ok(Response {
        duration_ticks: utterance.audio.duration_ticks(),
        wav: canonical_wav(&samples, utterance.audio.sample_rate),
        sync,
    })
}

fn response_from_routed(samples: &[i16], rate: u32) -> Response {
    let frames = samples.len() as u32;
    let duration_ticks = if frames > 0 { (frames * 30 / rate).max(1) } else { 0 };
    let sync = envelope_marks(samples, rate)
        .into_iter()
        .map(|(sample, message, value)| Notification { sample, message, value })
        .collect();
    Response { duration_ticks, wav: canonical_wav(samples, rate), sync }
}

/// A route with its fields owned, so no borrow of the router outlives a cache access.
#[derive(Debug, Clone)]
pub struct OwnedRoute {
    provider: Provider,
    voice: String,
    endpoint: Option<String>,
    mood_prompt: Option<String>,
    speed: Option<String>,
    sv: HashMap<String, i32>,
}

pub struct Router {
    pub cfg: Config,
    pub cache: Cache,
    pub engine: SvEngine,
    pub dry_run: bool,
    pub routed: u64,
    pub fallbacks: u64,
}

impl Router {
    pub fn new(cfg: Config, cache_dir: std::path::PathBuf, dry_run: bool) -> Self {
        let mut engine = SvEngine::new();
        // The SESSION form repairs the engine's output wrap by default, as
        // sv-session does (sv::output_repair); HWH_TTS_ENGINE_TRUE keeps it engine-true.
        engine.set_output_repair(std::env::var_os("HWH_TTS_ENGINE_TRUE").is_none());
        Router { cfg, cache: Cache::open(cache_dir), engine, dry_run, routed: 0, fallbacks: 0 }
    }

    /// Resolve the route for a request: by `vt`, else by voice name, else the default.
    pub fn route_for(&self, r: &Request, mood: u32) -> OwnedRoute {
        let hit = self.cfg.voices.get(&r.vt.to_string()).or_else(|| self.cfg.voices.get(&r.voice));
        let (provider, voice, endpoint, mood_prompt, speed, sv) = match hit {
            Some(route) => (
                Provider::from_str(&route.provider),
                route.voice.clone(),
                route.endpoint.clone(),
                route.mood_prompts.get(&mood.to_string()).cloned(),
                route.rate.clone(),
                route.sv.clone(),
            ),
            None => (Provider::from_str(&self.cfg.default), r.voice.clone(), None, None, None, HashMap::new()),
        };
        OwnedRoute { provider, voice, endpoint, mood_prompt, speed, sv }
    }

    pub fn answer(&mut self, request: &[u8]) -> Vec<u8> {
        let (r, mood) = match decode_with_mood(request) {
            Ok(v) => v,
            Err(e) => {
                eprintln!("tts-router: {e}");
                return encode_error(ERR_PHONEME_CODE);
            }
        };
        let route = self.route_for(&r, mood);
        if route.provider != Provider::SoftVoice {
            let rate = r.sv.rate.map(|v| v.to_string()).unwrap_or_default();
            let pitch = r.sv.pitch.map(|v| v.to_string()).unwrap_or_default();
            let key = Cache::key(route.provider.name(), &route.voice, &r.text, mood, &rate, &pitch);
            let cached = self.cache.get(&key);
            let audio: Option<Vec<i16>> = match cached {
                Some(b) => decode_wav_or_pcm(&b, ROUTED_SAMPLE_RATE).ok().map(|p| to_canonical(&p, ROUTED_SAMPLE_RATE)),
                None => {
                    let borrowed = Routed {
                        provider: route.provider,
                        voice: route.voice.as_str(),
                        mood,
                        endpoint: route.endpoint.as_deref(),
                        mood_prompt: route.mood_prompt.as_deref(),
                        speed: route.speed.as_deref(),
                    };
                    match synth(&borrowed, &r.text, self.dry_run) {
                        Ok(bytes) => match decode_wav_or_pcm(&bytes, DEFAULT_SAMPLE_RATE) {
                            Ok(pcm) => {
                                let canonical = to_canonical(&pcm, ROUTED_SAMPLE_RATE);
                                self.cache.put(&key, &canonical_wav(&canonical, ROUTED_SAMPLE_RATE));
                                Some(canonical)
                            }
                            Err(e) => {
                                eprintln!("tts-router: {}: {e} — falling back to SoftVoice", route.provider.name());
                                None
                            }
                        },
                        Err(e) => {
                            eprintln!("tts-router: {e} — falling back to SoftVoice");
                            None
                        }
                    }
                }
            };
            if let Some(samples) = audio {
                self.routed += 1;
                return encode_response(&response_from_routed(&samples, ROUTED_SAMPLE_RATE));
            }
            self.fallbacks += 1;
        }
        match softvoice_speak(&mut self.engine, &r, &route.sv) {
            Ok(resp) => encode_response(&resp),
            Err(code) => encode_error(code),
        }
    }
}

fn cache_dir() -> std::path::PathBuf {
    if let Ok(d) = std::env::var("HWH_TTS_CACHE") {
        return std::path::PathBuf::from(d);
    }
    if let Ok(home) = std::env::var("HOME") {
        return std::path::PathBuf::from(home).join("Library/Application Support/Hollywood High/tts-cache");
    }
    std::env::temp_dir().join("hwh-tts-cache")
}

fn load_config() -> Config {
    let path = std::env::var("HWH_TTS_CONFIG").unwrap_or_else(|_| "tts-router.json".to_owned());
    match std::fs::read_to_string(&path) {
        Ok(t) => match parse_config(&t) {
            Ok(c) => c,
            Err(e) => {
                eprintln!("tts-router: {path}: {e} — every voice uses SoftVoice");
                Config::default()
            }
        },
        Err(_) => Config::default(),
    }
}

fn serve() -> Result<(), String> {
    let dry_run = std::env::var_os("HWH_TTS_DRY_RUN").is_some();
    let mut router = Router::new(load_config(), cache_dir(), dry_run);
    eprintln!(
        "tts-router: {} route(s) configured, default {}, cache {}, network {}",
        router.cfg.voices.len(),
        router.cfg.default,
        router.cache.dir.display(),
        if dry_run { "disabled (dry run)" } else { "enabled" }
    );
    let stdin = std::io::stdin();
    let mut out = std::io::stdout();
    let mut pending: Vec<u8> = Vec::new();
    let mut line = Vec::new();
    let mut count = 0usize;
    loop {
        line.clear();
        let n = stdin.lock().read_until(b'\n', &mut line).map_err(|e| format!("stdin: {e}"))?;
        if n == 0 {
            break;
        }
        let is_text = line.strip_prefix(b"text=").is_some();
        pending.extend_from_slice(&line);
        if is_text {
            out.write_all(&router.answer(&pending)).map_err(|e| format!("stdout: {e}"))?;
            out.flush().map_err(|e| format!("stdout: {e}"))?;
            pending.clear();
            count += 1;
        }
    }
    let (hits, misses) = router.cache.stats();
    eprintln!(
        "tts-router: served {count} request(s): {} routed, {} fell back; cache {hits} hit(s) / {misses} miss(es)",
        router.routed, router.fallbacks
    );
    Ok(())
}

const CONFIG_TEMPLATE: &str = "{\n  \"default\": \"softvoice\",\n  \"voices\": {\n    \"1\": {\"provider\": \"softvoice\"},\n    \"3\": {\"provider\": \"local\", \"endpoint\": \"http://127.0.0.1:8000/v1/audio/speech\", \"voice\": \"af_heart\"},\n    \"5\": {\"provider\": \"openai\", \"voice\": \"alloy\", \"mood_prompts\": {\"2\": \"sad\", \"3\": \"angry\", \"4\": \"surprised\"}},\n    \"7\": {\"provider\": \"elevenlabs\", \"voice\": \"<voice-id>\"},\n    \"9\": {\"provider\": \"gemini\", \"voice\": \"gemini-2.5-flash-preview-tts\"}\n  }\n}\n";

/// Exercises the router offline: config parsing, key derivation, resampling,
/// envelope marks, and graceful SoftVoice fallback for every provider (the
/// network is never touched). Returns a process exit code.
pub fn self_test() -> i32 {
    let mut fails = 0;
    fn check(cond: bool, what: &str) -> i32 {
        if cond {
            eprintln!("[tts-router-test] PASS {what}");
            0
        } else {
            eprintln!("[tts-router-test] FAIL {what}");
            1
        }
    }
    fails += check(
        sha256_hex(b"abc") == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad",
        "sha256 FIPS vector",
    );
    let cfg_text = r#"{"default":"softvoice","voices":{"1":{"provider":"openai","voice":"alloy","mood_prompts":{"2":"sad"}},"5":{"provider":"local","endpoint":"http://127.0.0.1:9/v1/audio/speech","voice":"af_heart"},"x":{"provider":"elevenlabs","voice":"vid"}}}"#;
    let cfg = match parse_config(cfg_text) {
        Ok(c) => c,
        Err(e) => {
            eprintln!("[tts-router-test] FAIL config parse: {e}");
            return 1;
        }
    };
    fails += check(cfg.voices.len() == 3 && cfg.default == "softvoice", "config parse: 3 routes + default");
    fails += check(cfg.voices["1"].mood_prompts["2"] == "sad", "mood prompt map");
    let sv_cfg = match parse_config(r#"{"voices":{"8":{"provider":"softvoice","sv":{"pitch":"112","rate":150,"voicing_mode": 2}}}}"#) {
        Ok(c) => c,
        Err(e) => {
            eprintln!("[tts-router-test] FAIL sv config parse: {e}");
            return 1;
        }
    };
    fails += check(sv_cfg.voices["8"].sv.len() == 3 && sv_cfg.voices["8"].sv["pitch"] == 112 && sv_cfg.voices["8"].sv["rate"] == 150,
                   "route sv: a SoftVoice parameter set, string or number values");
    fails += check(
        Provider::from_str("Pocket-TTS") == Provider::Local && Provider::from_str("11labs") == Provider::ElevenLabs,
        "provider aliases",
    );
    fails += check(
        Cache::key("openai", "alloy", "Hi", 2, "", "") != Cache::key("openai", "alloy", "Hi", 3, "", ""),
        "cache key separates mood",
    );
    let sine: Vec<i16> = (0..4800).map(|i| (((i as f32) * 0.05).sin() * 8000.0) as i16).collect();
    let r = resample_mono(&sine, 48000, 22254);
    fails += check(r.len() > 2200 && r.len() < 2250, "resample 48000->22254 length");
    fails += check(to_canonical(&Pcm { sample_rate: 48000, channels: 2, samples: vec![100; 9600] }, ROUTED_SAMPLE_RATE).len() == 2205, "stereo->mono canonical at 22,050 Hz");
    let voiced: Vec<i16> = (0..22254).map(|i| if (i / 2000) % 2 == 0 { 20000 } else { 0 }).collect();
    let marks = envelope_marks(&voiced, 22254);
    fails += check(!marks.is_empty() && marks.iter().all(|&(_, m, _)| m == 1008), "mouth 1008 marks on voiced windows");
    fails += check(envelope_marks(&vec![0; 22254], 22254)[0].1 == 1007, "silence -> usync 1007");

    let tmp = std::env::temp_dir().join(format!("hwh-tts-router-test-{}", std::process::id()));
    let mut router = Router::new(cfg, tmp.clone(), true);
    let req = b"voice=p1\nvt=1\nnarrate=8\nmood=2\ntext= {usync 1} /HEH5LOW /WERLD\n";
    let a1 = router.answer(req);
    fails += check(
        a1.starts_with(b"duration_ticks=") && router.fallbacks == 1,
        "dry-run openai route falls back to SoftVoice",
    );
    let req5 = b"voice=p5\nvt=5\nnarrate=8\ntext= {usync 1} /HEH5LOW /WERLD\n";
    let a2 = router.answer(req5);
    fails += check(a2.starts_with(b"duration_") && router.fallbacks == 2, "unreachable local route falls back");
    let req_none = b"voice=p8\nvt=8\nnarrate=8\ntext= {usync 1} /HEH5LOW /WERLD\n";
    let a3 = router.answer(req_none);
    fails += check(!a3.is_empty() && router.fallbacks == 2, "unrouted vt uses default SoftVoice");
    let req_lut = b"voice=p8\nvt=8\nlut=\nnarrate=8\ntext= {usync 1} /HEH5LOW /WERLD\n";
    let a4 = router.answer(req_lut);
    fails += check(a4.starts_with(b"duration_") && router.fallbacks == 2, "a request's lut= line (per-play pacing) is accepted");
    let _ = std::fs::remove_dir_all(&tmp);
    if fails == 0 {
        eprintln!("[tts-router-test] ALL PASS");
        0
    } else {
        eprintln!("[tts-router-test] {fails} failure(s)");
        1
    }
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    if args.len() >= 2 {
        match args[1].as_str() {
            "--self-test" => std::process::exit(self_test()),
            "--set-key" => {
                if args.len() < 4 {
                    eprintln!("usage: tts-router --set-key <provider> <key>");
                    std::process::exit(2);
                }
                match secret_store(&args[2], &args[3]) {
                    Ok(()) => eprintln!("tts-router: key for {} stored in the OS keychain", args[2]),
                    Err(e) => {
                        eprintln!("tts-router: could not store key: {e}");
                        std::process::exit(1);
                    }
                }
                return;
            }
            "--gen-config" => {
                print!("{CONFIG_TEMPLATE}");
                return;
            }
            _ => {}
        }
    }
    let started = Instant::now();
    if let Err(e) = serve() {
        eprintln!("tts-router: {e}");
        std::process::exit(1);
    }
    eprintln!("tts-router: session lasted {:.1}s", started.elapsed().as_secs_f64());
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn sha256_known_vectors() {
        assert_eq!(sha256_hex(b""), "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855");
        assert_eq!(sha256_hex(b"abc"), "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad");
    }

    #[test]
    fn config_roundtrip() {
        let c = parse_config(r#"{"default":"local","voices":{"2":{"provider":"openrouter","voice":"x"}}}"#).unwrap();
        assert_eq!(c.default, "local");
        assert_eq!(c.voices["2"].provider, "openrouter");
        assert_eq!(parse_config(CONFIG_TEMPLATE).unwrap().voices.len(), 5);
    }

    #[test]
    fn resample_preserves_dc() {
        let flat = vec![10000i16; 44100];
        let out = resample_mono(&flat, 44100, 22254);
        assert!(out.iter().all(|&v| v > 9900 && v < 10100));
    }

    #[test]
    fn base64() {
        assert_eq!(base64_decode("aGVsbG8=").unwrap(), b"hello");
        assert_eq!(base64_decode("//8=").unwrap(), vec![0xFF, 0xFF]);
    }
}
