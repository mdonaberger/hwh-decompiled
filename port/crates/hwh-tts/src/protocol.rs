//! The engine protocol SPEC — the subprocess contract engines implement.
//!
//! ## The contract (v1, this crate is normative)
//!
//! A TTS engine is a process speaking this line protocol over stdio, one
//! request/response pair per synthesis:
//!
//! **Request** (UTF-8 lines on the engine's stdin):
//! ```text
//! voice=<v>\n        — engine voice identity (personality name or id)
//! vt=<n>\n           — the original voiceType from `Char:` lines (1–10)
//! text=<...>\n       — single-line speech text (paras never contain \n;
//!                      \n inside text is a protocol error)
//! ```
//!
//! **Response** (on the engine's stdout):
//! ```text
//! duration_ticks=<n>\n   — the tick-law duration (duration.rs)
//! wav_len=<m>\n          — byte length of the WAV payload that follows
//! <m raw bytes>          — canonical PCM WAV (mono, 16-bit LE)
//! ```
//!
//! DELTA vs the L5 ticket sketch ("response = WAV bytes + duration_ticks"):
//! a trailing unframed line after raw bytes cannot be located by a reader
//! that streams; the SAME two facts are prefix-framed instead. All content
//! of the ticket sketch is preserved. (`voice=`,`vt=` request lines are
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

/// One synthesis request (the three protocol fields).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Request {
    /// Engine voice identity (personality name, engine-specific id).
    pub voice: String,
    /// The original voiceType (1–10) from the play file's `Char:` line.
    pub vt: u8,
    /// Single-line speech text.
    pub text: String,
}

/// Encode a request: the three lines, in protocol order.
pub fn encode_request(r: &Request) -> Result<Vec<u8>, String> {
    if r.text.contains('\n') {
        return Err("protocol: text must be single-line (found \\n)".into());
    }
    Ok(format!(
        "voice={}\nvt={}\ntext={}\n",
        r.voice, r.vt, r.text
    )
    .into_bytes())
}

/// A parsed response: the reported duration + the WAV payload.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Response {
    pub duration_ticks: u32,
    /// Raw canonical PCM WAV bytes (`wav_len` long).
    pub wav: Vec<u8>,
}

/// Decode a response from a byte stream prefix. Returns the response and
/// how many bytes it consumed — the session reader keeps the remainder.
pub fn decode_response(buf: &[u8]) -> Result<(Response, usize), String> {
    let mut pos = 0usize;
    let mut duration_ticks = None;
    let mut wav_len = None;
    for field in ["duration_ticks=", "wav_len="] {
        let line_end = buf[pos..]
            .iter()
            .position(|&b| b == b'\n')
            .ok_or_else(|| format!("protocol: truncated header before {field:?}"))?;
        let line = &buf[pos..pos + line_end];
        let val = line
            .strip_prefix(field.as_bytes())
            .ok_or_else(|| format!("protocol: expected {field:?}, got {:?}", String::from_utf8_lossy(line)))?;
        let n: usize = std::str::from_utf8(val)
            .map_err(|e| format!("protocol: bad {field:?} value: {e}"))?
            .parse()
            .map_err(|e| format!("protocol: bad {field:?} value: {e}"))?;
        pos += line_end + 1;
        if field == "duration_ticks=" {
            duration_ticks = Some(u32::try_from(n).map_err(|_| "protocol: duration_ticks > u32")?);
        } else {
            wav_len = Some(n);
        }
    }
    let duration_ticks = duration_ticks.ok_or("protocol: missing duration_ticks")?;
    let wav_len = wav_len.ok_or("protocol: missing wav_len")?;
    if buf.len() < pos + wav_len {
        return Err(format!(
            "protocol: truncated wav payload (want {wav_len}, have {})",
            buf.len() - pos
        ));
    }
    let wav = buf[pos..pos + wav_len].to_vec();
    pos += wav_len;
    Ok((Response { duration_ticks, wav }, pos))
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
        Request { voice: voice.into(), vt, text: text.into() }
    }

    #[test]
    fn request_roundtrip_shape() {
        let bytes = encode_request(&req("Gary", 2, "Hello world")).unwrap();
        assert_eq!(bytes, b"voice=Gary\nvt=2\ntext=Hello world\n");
    }

    #[test]
    fn newline_in_text_is_a_protocol_error() {
        assert!(encode_request(&req("Gary", 2, "two\nlines")).is_err());
    }

    #[test]
    fn response_roundtrip_and_trailing_bytes() {
        let wav = canonical_wav(22_050, 735); // 1 tick of audio
        let mut stream = encode_response(1, &wav);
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
        let wav = canonical_wav(22_050, 735);
        let full = encode_response(1, &wav);
        assert!(decode_response(&full[..full.len() - 1]).is_err());
        assert!(decode_response(&full[..10]).is_err());
    }

    #[test]
    fn wav_validator_checks_the_contract() {
        assert_eq!(validate_wav(&canonical_wav(44_100, 100)).unwrap(), 44_100);
        assert!(validate_wav(b"RIFFshort").is_err());
        let mut stereo = canonical_wav(22_050, 100);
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

    // --- test helpers (the same canonical WAV the demo engine emits) ---

    /// 44-byte canonical PCM WAV header + `frames` silent 16-bit samples.
    pub(crate) fn canonical_wav(rate: u32, frames: usize) -> Vec<u8> {
        let data_len = (frames * 2) as u32;
        let mut v = Vec::with_capacity(44 + data_len as usize);
        v.extend_from_slice(b"RIFF");
        v.extend_from_slice(&(36 + data_len).to_le_bytes());
        v.extend_from_slice(b"WAVEfmt ");
        v.extend_from_slice(&16u32.to_le_bytes()); // fmt chunk size
        v.extend_from_slice(&1u16.to_le_bytes()); // PCM
        v.extend_from_slice(&1u16.to_le_bytes()); // mono
        v.extend_from_slice(&rate.to_le_bytes());
        let byte_rate = rate * 2;
        v.extend_from_slice(&byte_rate.to_le_bytes());
        v.extend_from_slice(&2u16.to_le_bytes()); // block align
        v.extend_from_slice(&16u16.to_le_bytes()); // bits
        v.extend_from_slice(b"data");
        v.extend_from_slice(&data_len.to_le_bytes());
        v.resize(44 + data_len as usize, 0);
        v
    }

    /// The response framing for a WAV payload (what an engine writes).
    pub(crate) fn encode_response(duration_ticks: u32, wav: &[u8]) -> Vec<u8> {
        let mut v = format!("duration_ticks={duration_ticks}\nwav_len={}\n", wav.len()).into_bytes();
        v.extend_from_slice(wav);
        v
    }
}
