//! The real synth engine behind the speech seam — espeak-ng as a
//! subprocess (run 20261011-1045, ticket 002-task-engine-bridge).
//!
//! Place in the model: MAIN16 performs zero SV-engine calls (byte scan:
//! none; exports `WEP` + `_SCRIPTMAIN` only — decode readout L3). The
//! engine is HH16-side (`FUN_1130_020e` resolves the 17 SV exports; the
//! per-span speak path `FUN_1068_3cdd`, hh16_raw.c:14048-14178, copies
//! the span bytes, NUL-terminates, advances the list). espeak-ng does
//! text→phonemes→PCM in one invocation, so no SV export ordering is
//! needed here; the [`crate::speech::SpeechEngine`] cue/queue/done
//! protocol is untouched and stays authoritative.
//!
//! Hard-error law (contract §2): while the engine is SELECTED (probe
//! succeeded), any failure — nonzero exit, unreadable/absent WAV,
//! malformed WAV — fails the render loudly. A silent fallback to the
//! [`NullSynth`] silence path would fake the audio gate. Only a FAILED
//! PROBE selects [`NullSynth`], which is byte-exact to the pre-bridge
//! render.
//!
//! Determinism: fixed argv (§2), fixed voice table (§1), no environment
//! reads beyond the PATH lookup at probe time, `-b 1` pins the input
//! text encoding to UTF-8 (the flags carry no rate/pitch/amplitude —
//! espeak defaults only). Output is deterministic for a fixed
//! espeak-ng binary; it may change across brew upgrades, so cross-run
//! byte-identity is a same-machine claim.
//!
//! Mixdown fit: player.rs `write_wav` is canonical 22050 Hz mono s16 —
//! espeak-ng's native output rate — so PCM is passed through
//! i16-for-i16 with no resampling (contract §6; clipping/gain math out
//! of scope).

use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

/// One span synthesizer. PCM = 22050 Hz mono s16 LE, no WAV header.
/// `None` = engine unavailable → caller keeps current silence behavior.
pub trait SynthEngine {
    fn synth(&mut self, text: &str, voice_type: i32) -> Option<Vec<u8>>;

    /// One synth round-trip plus the span's SVSync event stream — the
    /// `svtts-sidecar` SYNC block (module docs: the SVSyncMessages law,
    /// HH16 1130:0850-0923). Events are `(wparam, at_ms, word)` triples
    /// relative to the span start; the host converts ms→ticks and attaches
    /// them to the speech engine. Default: the plain synth with NO events
    /// (espeak/Null have no sync stream — the gate path stays event-free).
    fn synth_with_sync(&mut self, text: &str, voice_type: i32) -> (Option<Vec<u8>>, Vec<(u16, u64, u16)>) {
        (self.synth(text, voice_type), Vec::new())
    }
}

/// Always `None` — byte-exact current behavior (the pre-bridge render).
pub struct NullSynth;

impl SynthEngine for NullSynth {
    fn synth(&mut self, _text: &str, _voice_type: i32) -> Option<Vec<u8>> {
        None
    }
}

/// espeak-ng subprocess engine. One invocation per span, sequential and
/// blocking (contract §4: no daemon, no async, no threads — the offline
/// render tolerates the per-span spawn cost).
pub struct EspeakSynth {
    program: PathBuf,
    /// Internal span id for temp-file uniqueness (`hwh-span-<id>.wav`,
    /// contract §4); monotonic in post order across the session.
    next_span_id: u64,
}

impl EspeakSynth {
    /// Probe: run `espeak-ng --version`; `Some(self)` iff exit status 0.
    /// PATH lookup of "espeak-ng"; a missing binary surfaces as a spawn
    /// error → `None` (engine absent → the caller keeps [`NullSynth`]).
    pub fn probe() -> Option<Self> {
        let status = Command::new("espeak-ng")
            .arg("--version")
            .stdin(Stdio::null())
            .stdout(Stdio::null())
            .stderr(Stdio::null())
            .status()
            .ok()?;
        status
            .success()
            .then(|| Self {
                program: PathBuf::from("espeak-ng"),
                next_span_id: 0,
            })
    }

    /// Test-only injection: a program path that will not spawn cleanly
    /// exercises the §2 hard-error semantics without a subprocess.
    #[cfg(test)]
    fn with_program(program: PathBuf) -> Self {
        Self {
            program,
            next_span_id: 0,
        }
    }

    /// `voice_type → espeak voice` — SEAM POLICY, not a binary law
    /// (contract §1): MAIN16 never selects an SV personality (the seg-1198
    /// records are the script-token family; consumption is destructor
    /// dispatch — decode readout L1/L2), so the channel map
    /// (`hwh_logic::speech::voice_channel`, `FUN_11a0_047d`) is carried as
    /// decoded data and mapped to a fixed voice table here.
    ///
    /// The channel maps from the 16-bit-truncated voiceType (the cwde
    /// law, same read as `SpeechEngine::start_speech`):
    /// channel 0 → `"en"`, 2 → `"en-gb"`, 3 → `"en-us"`;
    /// out-of-range/`None` → `"en"`.
    fn voice_for(voice_type: i32) -> &'static str {
        // 16-bit cwde law first (the +0x19 field is a word; the channel
        // maps from the truncated word, 11a0:0492-0495).
        match hwh_logic::speech::voice_channel(i32::from(voice_type as i16)) {
            Some(0) => "en",
            Some(2) => "en-gb",
            Some(3) => "en-us",
            _ => "en",
        }
    }

    /// One span: spawn, feed UTF-8 text on stdin, close stdin, wait, read
    /// and parse the WAV. Any failure is `Err` (the caller hard-errors);
    /// the temp file is removed on every path (contract §4: no scratch
    /// leaks).
    fn synth_span(&mut self, text: &str, voice_type: i32) -> Result<Vec<u8>, String> {
        let span_id = self.next_span_id;
        self.next_span_id += 1;
        let path = std::env::temp_dir().join(format!("hwh-span-{span_id}.wav"));
        // A stale file from a crashed prior run must not be misread as
        // this span's output.
        let _ = std::fs::remove_file(&path);
        let result = self
            .synth_span_to(text, voice_type, &path)
            .map_err(|e| format!("span {span_id} ({path:?}): {e}"));
        let _ = std::fs::remove_file(&path);
        result
    }

    fn synth_span_to(
        &mut self,
        text: &str,
        voice_type: i32,
        path: &Path,
    ) -> Result<Vec<u8>, String> {
        // Exact argv (contract §2): `espeak-ng --stdin -v <voice> -b 1 -w
        // <file>`. `-b 1` = UTF-8 input encoding (our stdin bytes are
        // UTF-8); no rate/pitch/amplitude flags — espeak defaults.
        // stdout/stderr are captured and discarded (Stdio::null — no
        // pipe-deadlock window); text goes over stdin so no argv quoting
        // is involved (spans are ≤ MAX_SPAN, buffering is trivial).
        let mut child = Command::new(&self.program)
            .arg("--stdin")
            .args(["-v", Self::voice_for(voice_type)])
            .args(["-b", "1"])
            .arg("-w")
            .arg(path)
            .stdin(Stdio::piped())
            .stdout(Stdio::null())
            .stderr(Stdio::null())
            .spawn()
            .map_err(|e| {
                format!(
                    "spawn {} failed: {e}",
                    self.program.display()
                )
            })?;
        {
            let mut stdin = child
                .stdin
                .take()
                .ok_or_else(|| "espeak-ng stdin not piped".to_string())?;
            stdin
                .write_all(text.as_bytes())
                .map_err(|e| format!("write espeak-ng stdin: {e}"))?;
            // stdin closed here (drop) — the input is complete.
        }
        let status = child
            .wait()
            .map_err(|e| format!("wait espeak-ng: {e}"))?;
        if !status.success() {
            return Err(format!("espeak-ng exited with {status}"));
        }
        let bytes = std::fs::read(path)
            .map_err(|e| format!("read espeak-ng WAV {}: {e}", path.display()))?;
        // Strict WAV law (contract §3): any deviation is a hard error.
        wav_pcm(&bytes)
    }
}

impl SynthEngine for EspeakSynth {
    fn synth(&mut self, text: &str, voice_type: i32) -> Option<Vec<u8>> {
        // FUN_1158_3080 law 1 (decode readout L4): empty → early-out, no
        // synth ("Attempt to speak an empty string!", 30493-30496).
        if text.is_empty() {
            return None;
        }
        match self.synth_span(text, voice_type) {
            Ok(pcm) => Some(pcm),
            Err(e) => panic!(
                "hwh-host espeak: synth failed while the engine is selected \
                 (voice_type {voice_type}): {e} — failing the render per the \
                 no-silent-fallback contract"
            ),
        }
    }
}

/// Parse a RIFF WAVE file down to raw PCM bytes — STRICT (contract §3):
/// walk `RIFF`/size/`WAVE` then chunks; require a `fmt ` chunk with
/// format=1 (PCM), channels=1, samplesPerSec=22050, bitsPerSample=16;
/// concatenate all `data` chunk bytes. Handles canonical 44-byte headers
/// AND extra chunks (LIST/fact) by chunk-walking, never fixed offsets.
/// Any deviation → `Err` (the caller hard-errors; never silently
/// substitute silence while the engine is selected).
pub fn wav_pcm(bytes: &[u8]) -> Result<Vec<u8>, String> {
    if bytes.len() < 12 || &bytes[0..4] != b"RIFF" || &bytes[8..12] != b"WAVE" {
        return Err("not a RIFF/WAVE file".to_string());
    }
    let riff_size = u32::from_le_bytes([bytes[4], bytes[5], bytes[6], bytes[7]]) as usize;
    let end = 8 + riff_size;
    if end > bytes.len() {
        // The header claims more bytes than the file holds: truncated.
        return Err(format!(
            "RIFF size {riff_size} overruns the file ({} bytes)",
            bytes.len()
        ));
    }
    let mut fmt_seen = false;
    let mut data: Vec<u8> = Vec::new();
    let mut pos = 12;
    while pos + 8 <= end {
        let id = &bytes[pos..pos + 4];
        let size =
            u32::from_le_bytes([bytes[pos + 4], bytes[pos + 5], bytes[pos + 6], bytes[pos + 7]])
                as usize;
        let body = pos + 8;
        let body_end = body.checked_add(size).ok_or("chunk size overflow")?;
        if body_end > end {
            return Err(format!(
                "chunk {:?} size {size} overruns the RIFF body",
                String::from_utf8_lossy(id)
            ));
        }
        match id {
            b"fmt " => {
                if fmt_seen {
                    return Err("multiple fmt chunks".to_string());
                }
                if size < 16 {
                    return Err(format!("fmt chunk too short ({size} bytes)"));
                }
                let format = u16::from_le_bytes([bytes[body], bytes[body + 1]]);
                let channels = u16::from_le_bytes([bytes[body + 2], bytes[body + 3]]);
                let rate = u32::from_le_bytes([
                    bytes[body + 4],
                    bytes[body + 5],
                    bytes[body + 6],
                    bytes[body + 7],
                ]);
                let bits = u16::from_le_bytes([bytes[body + 14], bytes[body + 15]]);
                if format != 1 {
                    return Err(format!("fmt format {format} != 1 (PCM)"));
                }
                if channels != 1 {
                    return Err(format!("fmt channels {channels} != 1 (mono)"));
                }
                if rate != 22050 {
                    return Err(format!("fmt samplesPerSec {rate} != 22050"));
                }
                if bits != 16 {
                    return Err(format!("fmt bitsPerSample {bits} != 16"));
                }
                fmt_seen = true;
            }
            b"data" => data.extend_from_slice(&bytes[body..body_end]),
            _ => {} // LIST/fact and friends: walked past, not interpreted
        }
        pos = body_end + (size & 1); // RIFF chunks are word-aligned
    }
    if !fmt_seen {
        return Err("no fmt chunk".to_string());
    }
    if data.is_empty() {
        return Err("no data chunk (or zero PCM bytes)".to_string());
    }
    Ok(data)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Build a canonical (or extended) WAV for the parser tests.
    fn make_wav(rate: u32, channels: u16, bits: u16, samples: &[i16], extra_chunk: bool) -> Vec<u8> {
        let mut b = Vec::new();
        let pcm: Vec<u8> = samples.iter().flat_map(|s| s.to_le_bytes()).collect();
        let mut body = Vec::new();
        body.extend_from_slice(b"WAVE");
        body.extend_from_slice(b"fmt ");
        body.extend_from_slice(&16u32.to_le_bytes());
        body.extend_from_slice(&1u16.to_le_bytes()); // format PCM
        body.extend_from_slice(&channels.to_le_bytes());
        body.extend_from_slice(&rate.to_le_bytes());
        body.extend_from_slice(&(rate * u32::from(channels) * u32::from(bits) / 8).to_le_bytes());
        body.extend_from_slice(&(channels * bits / 8).to_le_bytes());
        body.extend_from_slice(&bits.to_le_bytes());
        if extra_chunk {
            body.extend_from_slice(b"LIST");
            body.extend_from_slice(&4u32.to_le_bytes());
            body.extend_from_slice(b"INFO");
        }
        body.extend_from_slice(b"data");
        body.extend_from_slice(&(pcm.len() as u32).to_le_bytes());
        body.extend_from_slice(&pcm);
        b.extend_from_slice(b"RIFF");
        b.extend_from_slice(&(body.len() as u32).to_le_bytes());
        b.extend_from_slice(&body);
        b
    }

    #[test]
    fn wav_pcm_accepts_canonical_44_byte_header() {
        let w = make_wav(22050, 1, 16, &[0, 1, -1, 32767, -32768], false);
        assert_eq!(w.len(), 44 + 10);
        assert_eq!(wav_pcm(&w).unwrap(), {
            let mut p = Vec::new();
            for s in [0i16, 1, -1, 32767, -32768] {
                p.extend_from_slice(&s.to_le_bytes());
            }
            p
        });
    }

    #[test]
    fn wav_pcm_walks_extra_chunks() {
        // LIST chunk between fmt and data — chunk-walk, not fixed offsets.
        let w = make_wav(22050, 1, 16, &[7, -7], true);
        assert_eq!(wav_pcm(&w).unwrap(), vec![7, 0, 249, 255]);
    }

    #[test]
    fn wav_pcm_rejects_wrong_rate_channels_bits_and_format() {
        let good = |rate, ch, bits| make_wav(rate, ch, bits, &[1], false);
        for (rate, ch, bits, why) in [
            (16000u32, 1u16, 16u16, "samplesPerSec"),
            (22050, 2, 16, "channels"),
            (22050, 1, 8, "bitsPerSample"),
        ] {
            let err = wav_pcm(&good(rate, ch, bits)).unwrap_err();
            assert!(err.contains(why), "want {why} in {err}");
        }
        // format != 1: flip the PCM tag to IEEE float (3) in a good file.
        let mut w = good(22050, 1, 16);
        let fmt_off = 12; // "fmt " chunk id sits at 12; its format field at +8
        assert_eq!(&w[fmt_off..fmt_off + 4], b"fmt ");
        w[fmt_off + 8] = 3;
        assert!(wav_pcm(&w).unwrap_err().contains("format"));
    }

    #[test]
    fn wav_pcm_rejects_truncated_and_headerless_input() {
        assert!(wav_pcm(b"").is_err());
        assert!(wav_pcm(b"RIFF").is_err());
        assert!(wav_pcm(b"RIFX____WAVE").is_err());
        let w = make_wav(22050, 1, 16, &[1, 2, 3], false);
        // Overlong riff size claiming bytes past EOF → chunk overrun.
        let mut bad = w.clone();
        bad[4..8].copy_from_slice(&u32::MAX.to_le_bytes());
        assert!(wav_pcm(&bad).unwrap_err().contains("overrun"));
        // fmt chunk present but no data chunk: build RIFF/WAVE + fmt only
        // (RIFF size 28 = exactly the WAVE+fmt body).
        let mut nodata = Vec::new();
        nodata.extend_from_slice(b"RIFF\x1c\x00\x00\x00WAVEfmt ");
        nodata.extend_from_slice(&16u32.to_le_bytes());
        nodata.extend_from_slice(&[1, 0, 1, 0]);
        nodata.extend_from_slice(&22050u32.to_le_bytes());
        nodata.extend_from_slice(&44100u32.to_le_bytes());
        nodata.extend_from_slice(&2u16.to_le_bytes());
        nodata.extend_from_slice(&16u16.to_le_bytes());
        assert!(wav_pcm(&nodata).unwrap_err().contains("data"));
    }

    #[test]
    fn null_synth_is_always_none() {
        let mut n = NullSynth;
        assert_eq!(n.synth("hello", 1), None);
        assert_eq!(n.synth("", 99), None);
    }

    #[test]
    fn voice_table_maps_the_channel_law() {
        // FUN_11a0_047d: vT 1,2,3 → 3; 4,5 → 0; 6,7 → 2; 8,9 → 3; 10 → 2
        // (16-bit cwde truncation first). Seam policy: 0→en, 2→en-gb,
        // 3→en-us, None→en.
        assert_eq!(EspeakSynth::voice_for(1), "en-us");
        assert_eq!(EspeakSynth::voice_for(4), "en");
        assert_eq!(EspeakSynth::voice_for(6), "en-gb");
        assert_eq!(EspeakSynth::voice_for(10), "en-gb");
        // Out-of-range → None channel → "en" (seam policy fallback).
        assert_eq!(EspeakSynth::voice_for(0), "en");
        assert_eq!(EspeakSynth::voice_for(99), "en");
        // 16-bit truncation: 65536+4 ≡ 4 → channel 0 → "en".
        assert_eq!(EspeakSynth::voice_for(65540), "en");
    }

    #[test]
    #[should_panic(expected = "no-silent-fallback")]
    fn missing_program_hard_errors_instead_of_falling_back() {
        // §2 semantics: a selected engine that cannot spawn fails loudly.
        let mut e = EspeakSynth::with_program(PathBuf::from("/nonexistent/hwh-no-espeak-ng"));
        let _ = e.synth("hello", 1);
    }
}
