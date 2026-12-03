//! The engine protocol SPEC — the subprocess contract engines implement.
//!
//! ## The contract (v2; this crate is normative)
//!
//! A TTS engine is a process speaking this line protocol over stdio. The
//! session is STATEFUL — one engine lives for the whole session, because
//! the SoftVoice renderer carries state across utterances — with one
//! request/response pair per utterance.
//!
//! **Request** (UTF-8 lines on the engine's stdin; the `text=` line ends it):
//! ```text
//! voice=<v>\n        — engine voice identity (personality name or id)
//! vt=<n>\n           — the original voiceType from `Char:` lines (1–10)
//! sv_<name>=<n>\n    — optional: any of the nine SVSet* values HH16 applies
//!                      before a line (personality, rate, pitch, f0_range,
//!                      f0_perturb, av_bias, vowel_factor, voicing_mode,
//!                      f0_style); an absent line leaves the value unchanged
//! narrate=<flags>\n   — optional: SVNarrate's flags
//!                      (docs/speech-protocol.md §5.1); absent = 8,
//!                      Hollywood High's value
//! text=<...>\n       — single-line speech text (paras never contain \n;
//!                      \n inside text is a protocol error)
//! ```
//!
//! **Response** (on the engine's stdout):
//! ```text
//! duration_ticks=<n>\n   — the tick-law duration (duration.rs)
//! sync=<k>\n             — k notification lines follow
//! n <sample> <message> <value>\n                      × k
//! wav_len=<m>\n          — byte length of the WAV payload that follows
//! <m raw bytes>          — canonical PCM WAV (mono, 16-bit LE)
//! ```
//! or, when the engine cannot speak the text, the single line
//! `error=<code>\n` carrying a SoftVoice error code ([`crate::voice::ERROR_TEXTS`]).
//!
//! A sync line is one `SVSyncMessages` post the SoftVoice streamer would
//! make for this utterance under the request's narrate flags
//! ([`crate::sv::sync::notifications`]): the sample it becomes due at, the
//! wParam, and the word the receiver reads at `lParam + 8`. The
//! end-of-utterance message (1001) is not a record fact — the host posts
//! it when playback finishes. A response without a `sync=` block still
//! decodes, with no lines.
//!
//! DELTA vs the L5 ticket sketch ("response = WAV bytes + duration_ticks"):
//! a trailing unframed line after raw bytes cannot be located by a reader
//! that streams; the SAME facts are prefix-framed instead. All content of
//! the ticket sketch is preserved. (`voice=`, `vt=` request lines are
//! exactly as specified there.)
//!
//! Relationship to the other seams (CEO integration note):
//! - hwh-app `SubprocessVoiceEngine` is the ONE-SHOT form: a shell command
//!   template (`{text}`/`{voice}`/`{rate}`/`{pitch}`) → WAV on stdout, one
//!   process per speak. This module is the SESSION form: one long-lived
//!   engine, many requests. Both report the same `SynthAudio` contract.
//! - L2's cache sidecar `manifest.tsv` is `text<TAB>voice<TAB>file` — the
//!   human-readable projection of [`cache_key`] below.

use crate::duration::frames_to_ticks;

/// The nine `SVSet*` values HH16 applies before every line
/// (`docs/speech-protocol.md` §2). Each is an optional request line;
/// `None` leaves the engine's value unchanged.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct SvParams {
    pub personality: Option<i32>,
    pub rate: Option<i32>,
    pub pitch: Option<i32>,
    pub f0_range: Option<i32>,
    pub f0_perturb: Option<i32>,
    pub av_bias: Option<i32>,
    pub vowel_factor: Option<i32>,
    pub voicing_mode: Option<i32>,
    pub f0_style: Option<i32>,
}

impl SvParams {
    /// The present `(line name, value)` pairs, in HH16's setter order —
    /// personality first, the engine's personality-first reset law.
    #[must_use]
    pub fn lines(self) -> Vec<(&'static str, i32)> {
        let all = [
            ("personality", self.personality),
            ("rate", self.rate),
            ("pitch", self.pitch),
            ("f0_range", self.f0_range),
            ("f0_perturb", self.f0_perturb),
            ("av_bias", self.av_bias),
            ("vowel_factor", self.vowel_factor),
            ("voicing_mode", self.voicing_mode),
            ("f0_style", self.f0_style),
        ];
        all.into_iter().filter_map(|(n, v)| v.map(|v| (n, v))).collect()
    }

    /// Store one `sv_<name>` line's value; `false` for an unknown name.
    pub fn set(&mut self, name: &str, value: i32) -> bool {
        let slot = match name {
            "personality" => &mut self.personality,
            "rate" => &mut self.rate,
            "pitch" => &mut self.pitch,
            "f0_range" => &mut self.f0_range,
            "f0_perturb" => &mut self.f0_perturb,
            "av_bias" => &mut self.av_bias,
            "vowel_factor" => &mut self.vowel_factor,
            "voicing_mode" => &mut self.voicing_mode,
            "f0_style" => &mut self.f0_style,
            _ => return false,
        };
        *slot = Some(value);
        true
    }
}

/// The `SVNarrate` flags Hollywood High passes (`seg099_05D4` pushes 8):
/// the notification class whose message is wParam 1008, the mouth class.
pub const NARRATE_FLAGS_HH16: u32 = 8;

/// One synthesis request.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Request {
    /// Engine voice identity (personality name, engine-specific id).
    pub voice: String,
    /// The original voiceType (1–10) from the play file's `Char:` line.
    pub vt: u8,
    /// Single-line speech text.
    pub text: String,
    /// The optional `sv_<name>=` parameter lines.
    pub sv: SvParams,
    /// `SVNarrate`'s flags — which notification classes the engine asks
    /// for. Hollywood High always passes [`NARRATE_FLAGS_HH16`].
    pub narrate: u32,
    /// The optional `lut=` line: the caption schedule of the play this
    /// request belongs to (a per-play pacing table) — empty for the engine's
    /// own pace, absent for the session's own `HWH_CAPTION_LUT`.
    pub lut: Option<String>,
}

/// Encode a request: `voice=`, `vt=`, the present parameter lines, the
/// optional `lut=`, `narrate=`, then the `text=` line that ends it.
///
/// # Errors
/// A newline in the text or the voice name.
pub fn encode_request(r: &Request) -> Result<Vec<u8>, String> {
    if r.text.contains('\n') {
        return Err("protocol: text must be single-line (found \\n)".into());
    }
    if r.voice.contains('\n') {
        return Err("protocol: voice must be single-line (found \\n)".into());
    }
    let mut out = format!("voice={}\nvt={}\n", r.voice, r.vt).into_bytes();
    for (name, value) in r.sv.lines() {
        out.extend_from_slice(format!("sv_{name}={value}\n").as_bytes());
    }
    if let Some(l) = r.lut.as_deref() {
        if l.contains('\n') {
            return Err("protocol: lut must be single-line (found \\n)".into());
        }
        out.extend_from_slice(format!("lut={l}\n").as_bytes());
    }
    out.extend_from_slice(format!("narrate={}\n", r.narrate).as_bytes());
    out.extend_from_slice(format!("text={}\n", r.text).as_bytes());
    Ok(out)
}

/// Decode one request: its lines through the `text=` line (a trailing
/// newline is optional). The three-line v1 form decodes with no parameters
/// and [`NARRATE_FLAGS_HH16`].
///
/// # Errors
/// Non-UTF-8 bytes, a missing or malformed line, an unknown `sv_` name.
pub fn decode_request(bytes: &[u8]) -> Result<Request, String> {
    let text = std::str::from_utf8(bytes).map_err(|e| format!("protocol: request is not UTF-8: {e}"))?;
    let mut lines = text.split('\n');
    fn field<'a>(line: Option<&'a str>, name: &str) -> Result<&'a str, String> {
        let line = line.ok_or_else(|| format!("protocol: request is missing its {name}= line"))?;
        line.strip_prefix(name).ok_or_else(|| format!("protocol: expected {name}=, got {line:?}"))
    }
    let voice = field(lines.next(), "voice=")?.to_owned();
    let vt: u8 = field(lines.next(), "vt=")?
        .parse()
        .map_err(|_| "protocol: bad vt=".to_string())?;
    let mut sv = SvParams::default();
    let mut narrate = NARRATE_FLAGS_HH16;
    let mut lut = None;
    let text = loop {
        let line = lines.next().ok_or("protocol: request has no text= line")?;
        if let Some(t) = line.strip_prefix("text=") {
            break t.to_owned();
        }
        if let Some(f) = line.strip_prefix("narrate=") {
            narrate = f.parse().map_err(|_| "protocol: bad narrate=".to_string())?;
            continue;
        }
        if let Some(l) = line.strip_prefix("lut=") {
            lut = Some(l.to_owned());
            continue;
        }
        let param = line
            .strip_prefix("sv_")
            .ok_or_else(|| format!("protocol: unexpected request line {line:?}"))?;
        let (name, value) = param
            .split_once('=')
            .ok_or_else(|| format!("protocol: parameter line {line:?} has no value"))?;
        let v: i32 = value.parse().map_err(|_| format!("protocol: bad value for sv_{name}"))?;
        if !sv.set(name, v) {
            return Err(format!("protocol: unknown parameter sv_{name}"));
        }
    };
    Ok(Request { voice, vt, text, sv, narrate, lut })
}

/// One sync line: an `SVSyncMessages` post with the sample it becomes due at.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Notification {
    /// The sample playback must have reached (16-bit mono).
    pub sample: u64,
    /// The wParam: 1003..=1008.
    pub message: u16,
    /// The word the receiver reads at `lParam + 8`.
    pub value: u16,
}

/// A parsed response: the reported duration, the sync lines, the WAV payload.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Response {
    pub duration_ticks: u32,
    /// Raw canonical PCM WAV bytes (`wav_len` long).
    pub wav: Vec<u8>,
    /// The notification lines (empty for a response without a `sync=` block).
    pub sync: Vec<Notification>,
}

/// Canonical PCM WAV: a 44-byte header plus `samples` as 16-bit LE mono.
#[must_use]
pub fn canonical_wav(samples: &[i16], rate: u32) -> Vec<u8> {
    let data_len = (samples.len() * 2) as u32;
    let mut v = Vec::with_capacity(44 + data_len as usize);
    v.extend_from_slice(b"RIFF");
    v.extend_from_slice(&(36 + data_len).to_le_bytes());
    v.extend_from_slice(b"WAVEfmt ");
    v.extend_from_slice(&16u32.to_le_bytes()); // fmt chunk size
    v.extend_from_slice(&1u16.to_le_bytes()); // PCM
    v.extend_from_slice(&1u16.to_le_bytes()); // mono
    v.extend_from_slice(&rate.to_le_bytes());
    v.extend_from_slice(&(rate * 2).to_le_bytes()); // byte rate
    v.extend_from_slice(&2u16.to_le_bytes()); // block align
    v.extend_from_slice(&16u16.to_le_bytes()); // bits
    v.extend_from_slice(b"data");
    v.extend_from_slice(&data_len.to_le_bytes());
    v.extend(samples.iter().flat_map(|s| s.to_le_bytes()));
    v
}

/// The response framing: header lines, then the WAV payload.
#[must_use]
pub fn encode_response(resp: &Response) -> Vec<u8> {
    use std::fmt::Write as _;
    let mut head = format!("duration_ticks={}\nsync={}\n", resp.duration_ticks, resp.sync.len());
    for n in &resp.sync {
        writeln!(head, "n {} {} {}", n.sample, n.message, n.value)
            .expect("writing to a String cannot fail");
    }
    let mut v = head.into_bytes();
    v.extend_from_slice(format!("wav_len={}\n", resp.wav.len()).as_bytes());
    v.extend_from_slice(&resp.wav);
    v
}

/// The engine's failure frame: `error=<code>` with a SoftVoice error code.
#[must_use]
pub fn encode_error(code: u16) -> Vec<u8> {
    format!("error={code}\n").into_bytes()
}

/// The error code of a failure frame that has arrived in full.
#[must_use]
pub fn decode_error(buf: &[u8]) -> Option<u16> {
    let rest = buf.strip_prefix(b"error=")?;
    let end = rest.iter().position(|&b| b == b'\n')?;
    std::str::from_utf8(&rest[..end]).ok()?.parse().ok()
}

fn header_line<'a>(buf: &'a [u8], pos: &mut usize) -> Result<&'a [u8], String> {
    let end = buf[*pos..]
        .iter()
        .position(|&b| b == b'\n')
        .ok_or("protocol: truncated header")?;
    let line = &buf[*pos..*pos + end];
    *pos += end + 1;
    Ok(line)
}

fn header_number(line: &[u8], field: &str) -> Result<u64, String> {
    let val = line
        .strip_prefix(field.as_bytes())
        .ok_or_else(|| format!("protocol: expected {field}, got {:?}", String::from_utf8_lossy(line)))?;
    std::str::from_utf8(val)
        .map_err(|e| format!("protocol: bad {field} value: {e}"))?
        .parse()
        .map_err(|e| format!("protocol: bad {field} value: {e}"))
}

/// Decode a response from a byte stream prefix. Returns the response and
/// how many bytes it consumed — the session reader keeps the remainder.
/// The `sync=` block is optional.
///
/// # Errors
/// A truncated or malformed header, or a payload shorter than `wav_len`.
pub fn decode_response(buf: &[u8]) -> Result<(Response, usize), String> {
    let mut pos = 0usize;
    let duration_ticks = u32::try_from(header_number(header_line(buf, &mut pos)?, "duration_ticks=")?)
        .map_err(|_| "protocol: duration_ticks > u32")?;
    let mut sync = Vec::new();
    let mut line = header_line(buf, &mut pos)?;
    if let Some(count) = line.strip_prefix(b"sync=") {
        let count: usize = std::str::from_utf8(count)
            .map_err(|e| format!("protocol: bad sync= value: {e}"))?
            .parse()
            .map_err(|e| format!("protocol: bad sync= value: {e}"))?;
        for _ in 0..count {
            let l = header_line(buf, &mut pos)?;
            let body = l
                .strip_prefix(b"n ")
                .ok_or_else(|| format!("protocol: expected a sync line, got {:?}", String::from_utf8_lossy(l)))?;
            let text = std::str::from_utf8(body).map_err(|e| format!("protocol: bad sync line: {e}"))?;
            let mut fields = text.split(' ');
            let mut next = || -> Result<u64, String> {
                fields
                    .next()
                    .ok_or_else(|| "protocol: short sync line".to_string())?
                    .parse()
                    .map_err(|e| format!("protocol: bad sync field: {e}"))
            };
            let sample = next()?;
            let message = u16::try_from(next()?).map_err(|_| "protocol: sync message > u16")?;
            let value = u16::try_from(next()?).map_err(|_| "protocol: sync value > u16")?;
            if fields.next().is_some() {
                return Err("protocol: long sync line".into());
            }
            sync.push(Notification { sample, message, value });
        }
        line = header_line(buf, &mut pos)?;
    }
    let wav_len = usize::try_from(header_number(line, "wav_len=")?).map_err(|_| "protocol: wav_len > usize")?;
    if buf.len() < pos + wav_len {
        return Err(format!(
            "protocol: truncated wav payload (want {wav_len}, have {})",
            buf.len() - pos
        ));
    }
    let wav = buf[pos..pos + wav_len].to_vec();
    pos += wav_len;
    Ok((Response { duration_ticks, wav, sync }, pos))
}

/// Validate the WAV payload's header is canonical PCM (the response
/// contract's payload half): RIFF/WAVE, format 1, 16-bit LE, mono.
pub fn validate_wav(bytes: &[u8]) -> Result<u32, String> {
    if bytes.len() < 44 {
        return Err(format!("protocol: wav too short ({} B)", bytes.len()));
    }
    if &bytes[0..4] != b"RIFF" || &bytes[8..12] != b"WAVE" {
        return Err("protocol: not RIFF/WAVE".into());
    }
    let fmt = u16::from_le_bytes([bytes[20], bytes[21]]);
    if fmt != 1 {
        return Err(format!("protocol: non-PCM format {fmt}"));
    }
    let chans = u16::from_le_bytes([bytes[22], bytes[23]]);
    if chans != 1 {
        return Err(format!("protocol: want mono, got {chans} channels"));
    }
    let bits = u16::from_le_bytes([bytes[34], bytes[35]]);
    if bits != 16 {
        return Err(format!("protocol: want 16-bit LE, got {bits}"));
    }
    Ok(u32::from_le_bytes([bytes[24], bytes[25], bytes[26], bytes[27]]))
}

/// The consistency law of a well-formed response: the WAV's sample count
/// must yield the reported duration under the tick law.
pub fn response_is_consistent(resp: &Response) -> Result<(), String> {
    let rate = validate_wav(&resp.wav)?;
    let data = u32::from_le_bytes([
        resp.wav[40],
        resp.wav[41],
        resp.wav[42],
        resp.wav[43],
    ]);
    let frames = data / 2; // 16-bit mono
    let law = frames_to_ticks(frames, rate);
    if law != resp.duration_ticks {
        return Err(format!(
            "protocol: duration_ticks={} but WAV says {law} ({frames} frames @ {rate})",
            resp.duration_ticks
        ));
    }
    Ok(())
}

/// The synthesis-cache key law (matches L1's documented layout
/// `<target>/tts-cache/<key>.wav`): SHA-256 over `text|voice`, lowercase
/// hex. Text + voice identity ONLY — rate/pitch travel inside the voice
/// string when an engine distinguishes them.
pub fn cache_key(text: &str, voice: &str) -> String {
    let mut h = Sha256::new();
    h.update(text.as_bytes());
    h.update(b"|");
    h.update(voice.as_bytes());
    h.finish_hex()
}

/// SHA-256 over arbitrary bytes, lowercase hex — the same FIPS 180-4
/// hasher the cache key uses. The reference-gate uses it to pin the
/// frozen Windows reference WAVs by digest (svref/svwin).
pub fn sha256_hex(bytes: &[u8]) -> String {
    let mut h = Sha256::new();
    h.update(bytes);
    h.finish_hex()
}

// ---------------------------------------------------------------------------
// SHA-256 (FIPS 180-4) — std-only, so the cache-key law has zero deps and
// identical keys across lanes. ~40 lines; test vectors below are the
// standard NIST ones plus a length-boundary case.
// ---------------------------------------------------------------------------
struct Sha256 {
    state: [u32; 8],
    buf: [u8; 64],
    buf_len: usize,
    total: u64,
}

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

impl Sha256 {
    fn new() -> Self {
        Sha256 {
            state: [
                0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab,
                0x5be0cd19,
            ],
            buf: [0; 64],
            buf_len: 0,
            total: 0,
        }
    }

    fn compress(&mut self, block: &[u8]) {
        debug_assert_eq!(block.len(), 64);
        let mut w = [0u32; 64];
        for i in 0..16 {
            w[i] = u32::from_be_bytes([
                block[i * 4],
                block[i * 4 + 1],
                block[i * 4 + 2],
                block[i * 4 + 3],
            ]);
        }
        for i in 16..64 {
            let s0 = w[i - 15].rotate_right(7) ^ w[i - 15].rotate_right(18) ^ (w[i - 15] >> 3);
            let s1 = w[i - 2].rotate_right(17) ^ w[i - 2].rotate_right(19) ^ (w[i - 2] >> 10);
            w[i] = w[i - 16]
                .wrapping_add(s0)
                .wrapping_add(w[i - 7])
                .wrapping_add(s1);
        }
        let [mut a, mut b, mut c, mut d, mut e, mut f, mut g, mut h] = self.state;
        for i in 0..64 {
            let s1 = e.rotate_right(6) ^ e.rotate_right(11) ^ e.rotate_right(25);
            let ch = (e & f) ^ (!e & g);
            let t1 = h
                .wrapping_add(s1)
                .wrapping_add(ch)
                .wrapping_add(K[i])
                .wrapping_add(w[i]);
            let s0 = a.rotate_right(2) ^ a.rotate_right(13) ^ a.rotate_right(22);
            let maj = (a & b) ^ (a & c) ^ (b & c);
            let t2 = s0.wrapping_add(maj);
            h = g;
            g = f;
            f = e;
            e = d.wrapping_add(t1);
            d = c;
            c = b;
            b = a;
            a = t1.wrapping_add(t2);
        }
        for (s, v) in [a, b, c, d, e, f, g, h].into_iter().enumerate() {
            self.state[s] = self.state[s].wrapping_add(v);
        }
    }

    fn update(&mut self, mut data: &[u8]) {
        self.total = self.total.wrapping_add(data.len() as u64);
        if self.buf_len > 0 {
            let take = (64 - self.buf_len).min(data.len());
            self.buf[self.buf_len..self.buf_len + take].copy_from_slice(&data[..take]);
            self.buf_len += take;
            data = &data[take..];
            if self.buf_len == 64 {
                let block = self.buf;
                self.compress(&block);
                self.buf_len = 0;
            }
        }
        while data.len() >= 64 {
            let (block, rest) = data.split_at(64);
            self.compress(block);
            data = rest;
        }
        if !data.is_empty() {
            self.buf[..data.len()].copy_from_slice(data);
            self.buf_len = data.len();
        }
    }

    fn finish_hex(mut self) -> String {
        let bit_len = self.total.wrapping_mul(8);
        self.update(&[0x80]);
        while self.buf_len != 56 {
            self.update(&[0]);
        }
        // update() would count the length bytes; write them raw instead.
        self.buf[56..64].copy_from_slice(&bit_len.to_be_bytes());
        let block = self.buf;
        self.compress(&block);
        let mut out = String::with_capacity(64);
        for w in self.state {
            out.push_str(&format!("{w:08x}"));
        }
        out
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn req(voice: &str, vt: u8, text: &str) -> Request {
        Request { voice: voice.into(), vt, text: text.into(), sv: SvParams::default(), narrate: NARRATE_FLAGS_HH16, lut: None }
    }

    #[test]
    fn lut_line_round_trips_and_requests_without_it_still_decode() {
        let mut r = req("", 0, "Hello.");
        r.lut = Some("recomp/pacing/bioclass.caption_schedule.tsv".into());
        let back = decode_request(&encode_request(&r).unwrap()).unwrap();
        assert_eq!(back, r);
        r.lut = Some(String::new());
        let bytes = encode_request(&r).unwrap();
        assert!(bytes.starts_with(b"voice=\nvt=0\nlut=\n"));
        assert_eq!(decode_request(&bytes).unwrap().lut.as_deref(), Some(""));
        assert_eq!(decode_request(b"voice=\nvt=0\nnarrate=8\ntext=Hi\n").unwrap().lut, None);
        r.lut = Some("a\nb".into());
        assert!(encode_request(&r).is_err());
    }
    #[test]
    fn request_roundtrip_shape() {
        let bytes = encode_request(&req("Gary", 2, "Hello world")).unwrap();
        assert_eq!(bytes, b"voice=Gary\nvt=2\nnarrate=8\ntext=Hello world\n");
    }

    #[test]
    fn newline_in_text_is_a_protocol_error() {
        assert!(encode_request(&req("Gary", 2, "two\nlines")).is_err());
    }

    #[test]
    fn response_roundtrip_and_trailing_bytes() {
        let wav = silence(22_050, 735); // 1 tick of audio
        let mut stream = encode_response(&resp(1, wav.clone(), Vec::new()));
        stream.extend_from_slice(b"voice=next\n"); // session pipelining
        let (resp, used) = decode_response(&stream).unwrap();
        assert_eq!(resp.duration_ticks, 1);
        assert_eq!(resp.wav, wav);
        assert_eq!(used, stream.len() - b"voice=next\n".len());
        assert_eq!(&stream[used..], b"voice=next\n");
        response_is_consistent(&resp).unwrap();
    }

    #[test]
    fn truncated_payloads_error() {
        let wav = silence(22_050, 735);
        let full = encode_response(&resp(1, wav, Vec::new()));
        assert!(decode_response(&full[..full.len() - 1]).is_err());
        assert!(decode_response(&full[..10]).is_err());
    }

    #[test]
    fn wav_validator_checks_the_contract() {
        assert_eq!(validate_wav(&silence(44_100, 100)).unwrap(), 44_100);
        assert!(validate_wav(b"RIFFshort").is_err());
        let mut stereo = silence(22_050, 100);
        stereo[22] = 2;
        assert!(validate_wav(&stereo).is_err());
    }

    #[test]
    fn sha256_nist_vectors() {
        let h = Sha256::new();
        assert_eq!(h.finish_hex(), "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855");
        let mut h = Sha256::new();
        h.update(b"abc");
        assert_eq!(h.finish_hex(), "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad");
        // Two-block message (448-bit boundary + padding block).
        let mut h = Sha256::new();
        h.update(b"abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq");
        assert_eq!(h.finish_hex(), "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1");
        // Chunked updates must equal a single update.
        let mut a = Sha256::new();
        a.update(b"Hello, ");
        a.update(b"world!");
        let mut b = Sha256::new();
        b.update(b"Hello, world!");
        assert_eq!(a.finish_hex(), b.finish_hex());
    }

    #[test]
    fn cache_key_law_is_stable_and_text_voice_scoped() {
        assert_eq!(
            cache_key("Hello world", "Gary"),
            cache_key("Hello world", "Gary")
        );
        assert_ne!(cache_key("Hello world", "Gary"), cache_key("Hello world", "Lilly"));
        assert_ne!(cache_key("Hello", "Gary"), cache_key("Hello world", "Gary"));
        // Documented form: hex(sha256("Hello world|Gary")).
        let mut h = Sha256::new();
        h.update(b"Hello world|Gary");
        assert_eq!(cache_key("Hello world", "Gary"), h.finish_hex());
    }

    fn resp(ticks: u32, wav: Vec<u8>, sync: Vec<Notification>) -> Response {
        Response { duration_ticks: ticks, wav, sync }
    }

    fn silence(rate: u32, frames: usize) -> Vec<u8> {
        canonical_wav(&vec![0i16; frames], rate)
    }

    #[test]
    fn request_with_parameters_round_trips_in_hh16_setter_order() {
        let mut r = req("Gary", 2, "Hello world");
        r.sv.rate = Some(150);
        r.sv.personality = Some(3);
        r.sv.f0_style = Some(2);
        r.narrate = 0x1F;
        let bytes = encode_request(&r).unwrap();
        assert_eq!(
            bytes,
            b"voice=Gary\nvt=2\nsv_personality=3\nsv_rate=150\nsv_f0_style=2\nnarrate=31\ntext=Hello world\n".to_vec()
        );
        assert_eq!(decode_request(&bytes).unwrap(), r);
        // the final newline is the writer's choice
        assert_eq!(decode_request(&bytes[..bytes.len() - 1]).unwrap(), r);
    }

    #[test]
    fn the_three_line_request_still_decodes_with_hh16s_flags() {
        let r = decode_request(b"voice=Male\nvt=1\ntext=Hi, I'm Gary.\n").unwrap();
        assert_eq!(r, req("Male", 1, "Hi, I'm Gary."));
        assert_eq!(r.narrate, 8);
    }

    #[test]
    fn malformed_requests_are_rejected() {
        assert!(decode_request(b"voice=Male\ntext=x\n").is_err(), "vt= is required");
        assert!(decode_request(b"voice=Male\nvt=300\ntext=x\n").is_err(), "vt must fit a u8");
        assert!(decode_request(b"voice=Male\nvt=1\nsv_bogus=1\ntext=x\n").is_err());
        assert!(decode_request(b"voice=Male\nvt=1\nsv_rate=fast\ntext=x\n").is_err());
        assert!(decode_request(b"voice=Male\nvt=1\nnarrate=many\ntext=x\n").is_err());
        assert!(decode_request(b"voice=Male\nvt=1\n").is_err(), "no text= line");
        assert!(decode_request(b"voice=Male\nvt=1\nbogus=1\ntext=x\n").is_err());
    }

    #[test]
    fn sync_lines_round_trip_and_a_v1_response_still_decodes() {
        let wav = silence(22_050, 735); // 1 tick of audio
        let sync = vec![
            Notification { sample: 0, message: 1008, value: 1 },
            Notification { sample: 364, message: 1008, value: 7 },
        ];
        let mut stream = encode_response(&resp(1, wav.clone(), sync.clone()));
        stream.extend_from_slice(b"voice=next\n"); // session pipelining
        let (out, used) = decode_response(&stream).unwrap();
        assert_eq!(out, resp(1, wav, sync));
        assert_eq!(&stream[used..], b"voice=next\n");
        response_is_consistent(&out).unwrap();
        // a v1 frame carries no sync= block
        let wav = silence(22_050, 735);
        let v1: Vec<u8> = [b"duration_ticks=1\nwav_len=".as_slice(), wav.len().to_string().as_bytes(), b"\n", wav.as_slice()].concat();
        let (out, used) = decode_response(&v1).unwrap();
        assert_eq!(used, v1.len());
        assert!(out.sync.is_empty());
        assert_eq!(out.wav.len(), 44 + 735 * 2);
    }

    #[test]
    fn a_sync_block_is_checked_field_by_field() {
        let frame = |lines: &[u8]| -> Vec<u8> {
            [b"duration_ticks=0\n".as_slice(), lines, b"wav_len=44\n".as_slice(), silence(22_050, 0).as_slice()].concat()
        };
        assert!(decode_response(&frame(b"sync=1\nn 0 1008\n")).is_err(), "two fields is short");
        assert!(decode_response(&frame(b"sync=1\nn 0 70000 1\n")).is_err(), "message > u16");
        assert!(decode_response(&frame(b"sync=1\nn 0 1008 70000\n")).is_err(), "value > u16");
        assert!(decode_response(&frame(b"sync=1\nn 0 1008 1 9\n")).is_err(), "four fields is long");
        assert!(decode_response(&frame(b"sync=2\nn 0 1008 1\n")).is_err(), "fewer lines than declared");
        assert!(decode_response(&frame(b"sync=1\ns 0 1008 1\n")).is_err(), "not an n line");
        assert!(decode_response(&frame(b"sync=x\n")).is_err());
        let (out, used) = decode_response(&frame(b"sync=0\n")).unwrap();
        assert!(out.sync.is_empty());
        assert_eq!(used, frame(b"sync=0\n").len());
    }

    #[test]
    fn error_frames_carry_the_engine_code() {
        // 0x1B62 = "Parameter out of range" = decimal 7010, the code the
        // sibling SDK's wrapper documents.
        assert_eq!(encode_error(0x1B62), b"error=7010\n".to_vec());
        assert_eq!(decode_error(b"error=7010\n"), Some(0x1B62));
        assert_eq!(decode_error(b"error=70"), None, "the frame has not arrived yet");
        assert_eq!(decode_error(b"duration_ticks=1\n"), None);
    }

    #[test]
    fn canonical_wav_carries_the_samples_little_endian() {
        let w = canonical_wav(&[0, 1, -1, i16::MIN, i16::MAX], 11_025);
        assert_eq!(validate_wav(&w).unwrap(), 11_025);
        assert_eq!(w.len(), 44 + 10);
        assert_eq!(u32::from_le_bytes([w[40], w[41], w[42], w[43]]), 10);
        assert_eq!(&w[44..], &[0, 0, 1, 0, 0xFF, 0xFF, 0, 0x80, 0xFF, 0x7F]);
    }
}
