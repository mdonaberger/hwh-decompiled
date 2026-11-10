// law: THE TTS ENGINE SEAM (ticket 002 scope 3, PLAN.md Phase 3) — the
// trait + subprocess protocol so a real voice engine can drop in WITHOUT
// touching the executor. NO ENGINE SHIPS.
//
// Absent-DLL doctrine (PLAN.md:233-238): SVTTS.dll never shipped in the ISO
// — per-voice rates and the per-word phoneme stream are golden-only. The
// doctrine is "carry measured data openly, print its provenance, validate on
// reproduction %, never fit row-by-row"; this module prints the provenance
// line at startup (the bin) and the demo keeps its caption LUT replay.
//
// The original surface being mirrored (PLAN.md:66-72, hh16_raw.c
// ~42447-42810, seg 1130): 16 dynamically-resolved SV* exports —
// SVOpenSpeech, SVCloseSpeech, SVTextToPhon, SVNarrate, SVGetErrorText,
// SVSetRate, SVSetPitch, SVSetF0Perturb, SVSetVowelFactor,
// SVSetPersonality, SVSetVoicingMode (+5 UNRESOLVED names) — with async
// speech-completion delivered as a registered window message (SVSyncMessages,
// case 999 = engine start hook). Per-character voiceType 1-10 in `Char:`
// lines picks a voice profile; voice→channel mapping FUN_11a0_047d. The
// export RESOLUTION surface (the DLL's 5 unnamed exports) is ticket-019
// call-site analysis — NOT implemented here and never guessed.
//
// Protocol (PLAN.md §Architecture): engines are EXTERNAL SUBPROCESSES
// (piper / kokoro / espeak-ng / a future SAPI wrapper) speaking WAV over
// stdio — zero Rust deps, swappable without rebuilds. `--tts-cmd` gives a
// shell command TEMPLATE; `{text}` `{voice}` `{rate}` `{pitch}` placeholders
// are substituted (text is single-quote shell-escaped), the engine's stdout
// is parsed as canonical PCM WAV, and the sample count + rate REPORT the
// duration.
//
// Duration contract (the sequential-executor integration point): ticks =
// floor(frames × 30 / sample_rate) — the SAME tick law as every sound
// resource (snd.rs `frames_to_ticks`). When an engine is configured and
// wired, the executor can consume `SynthAudio::duration_ticks()` as the
// para window instead of the LUT replay; until then the LUT stays
// authoritative (the golden-frame law) and this module only reports.
//
// Ticket deviation, deliberate: the ticket sketched
// `fn speak(&self, text, voice) -> Vec<f32>`; a bare sample vector cannot
// carry the sample RATE, and the duration contract is meaningless without
// it — so `speak` returns `SynthAudio { sample_rate, samples }` (f32).
// Everything else follows the sketch.

// LANE L1 (org run 20261101-1852): the concrete engines (macOS say, Lej77
// windows-text-to-speech protocol), voice model, synthesis cache, and
// `resolve_engine()` live in this child module. Declared HERE (not lib.rs)
// because this lane owns only voice.rs + voice_engines.rs; the CEO may lift
// the declaration to lib.rs post-merge (path becomes
// hwh_app::voice_engines instead of hwh_app::voice::voice_engines).
#[path = "voice_engines.rs"]
pub mod voice_engines;

use std::process::{Command, Stdio};

/// The voice profile (the SV surface's per-line knobs, PLAN.md:66-72).
/// `voice` mirrors voiceType 1-10; `rate`/`pitch` mirror SVSetRate /
/// SVSetPitch (engine-internal units — passed through verbatim).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct VoiceSpec {
    pub voice: u8,
    pub rate: i32,
    pub pitch: i32,
}

impl Default for VoiceSpec {
    fn default() -> Self {
        VoiceSpec { voice: 1, rate: 0, pitch: 0 }
    }
}

/// Synthesized speech: the engine's own rate + samples (mono f32, -1..1).
/// The DURATION is reported, not stored: `duration_ticks()` applies the
/// executor's tick law to (frames, rate).
#[derive(Debug, Clone, PartialEq)]
pub struct SynthAudio {
    pub sample_rate: u32,
    pub samples: Vec<f32>,
}

impl SynthAudio {
    /// The duration contract: floor(frames × 30 / rate) — the executor tick
    /// law (snd.rs `frames_to_ticks`), so a wired engine's durations are
    /// consumed exactly like the soundclock's.
    pub fn duration_ticks(&self) -> u32 {
        if self.sample_rate == 0 {
            return 0;
        }
        ((self.samples.len() as u64 * 30) / self.sample_rate as u64) as u32
    }
}

/// The engine seam (ticket 002 scope 3). Implementations synthesize `text`
/// under `voice` and report rate-carrying audio. No engine ships; the demo
/// runs engineless (the LUT replay) and prints the doctrine line.
pub trait VoiceEngine {
    fn speak(&self, text: &str, voice: &VoiceSpec) -> Result<SynthAudio, String>;
    fn name(&self) -> String;

    /// THE CARRIED-STATE FINGERPRINT (round 121): a hash of any engine
    /// state that survives between speaks. The binary's CTL carries its
    /// coefficient ramp accumulators across utterances (the port's
    /// engine-scoped renderer reproduces it), so a REPEATED utterance is
    /// not the same audio the second time — a synthesis cache must fold
    /// this into its key or it would serve the earlier render.
    /// Stateless engines return the constant 0 (reproducible renders).
    fn state_fingerprint(&self) -> u64 {
        0
    }
}

/// The subprocess engine: shells out to a configurable command template
/// (PLAN.md Phase 3 — WAV over stdout, zero Rust deps). Building it NEVER
/// spawns anything; `speak` does.
#[derive(Debug, Clone)]
pub struct SubprocessVoiceEngine {
    pub cmd_template: String,
}

impl SubprocessVoiceEngine {
    pub fn new(cmd_template: impl Into<String>) -> Self {
        SubprocessVoiceEngine { cmd_template: cmd_template.into() }
    }
}

impl VoiceEngine for SubprocessVoiceEngine {
    fn name(&self) -> String {
        format!("subprocess({})", self.cmd_template)
    }

    fn speak(&self, text: &str, voice: &VoiceSpec) -> Result<SynthAudio, String> {
        let filled = self
            .cmd_template
            .replace("{text}", &shell_quote(text))
            .replace("{voice}", &voice.voice.to_string())
            .replace("{rate}", &voice.rate.to_string())
            .replace("{pitch}", &voice.pitch.to_string());
        let out = Command::new("sh")
            .arg("-c")
            .arg(&filled)
            .stdin(Stdio::null())
            .stderr(Stdio::inherit())
            .output()
            .map_err(|e| format!("tts subprocess failed: {}", e))?;
        if !out.status.success() {
            return Err(format!(
                "tts subprocess rc {} — {} bytes on stdout",
                out.status.code().unwrap_or(-1),
                out.stdout.len()
            ));
        }
        decode_wav(&out.stdout)
    }
}

/// POSIX single-quote shell escaping (the one safe form: close, escaped
/// quote, reopen).
fn shell_quote(s: &str) -> String {
    format!("'{}'", s.replace('\'', r"'\''"))
}

/// Minimal canonical-PCM WAV reader (the subprocess protocol's inbound
/// half): RIFF/WAVE, PCM format 1, 8-bit unsigned or 16-bit LE, any channel
/// count folded to mono by averaging — the same law as mix.rs's decode.
pub fn decode_wav(bytes: &[u8]) -> Result<SynthAudio, String> {
    if bytes.len() < 44 || &bytes[0..4] != b"RIFF" || &bytes[8..12] != b"WAVE" {
        return Err(format!("not a RIFF/WAVE stream ({} bytes)", bytes.len()));
    }
    let mut pos = 12usize;
    let mut fmt: Option<(u16, u16, u32, u16)> = None; // (format, channels, rate, bits)
    let mut data: Option<&[u8]> = None;
    while pos + 8 <= bytes.len() {
        let id = &bytes[pos..pos + 4];
        let len = u32::from_le_bytes([bytes[pos+4], bytes[pos+5], bytes[pos+6], bytes[pos+7]]) as usize;
        let body_end = (pos + 8 + len).min(bytes.len());
        let body = &bytes[pos + 8..body_end];
        match id {
            b"fmt " if body.len() >= 16 => {
                fmt = Some((
                    u16::from_le_bytes([body[0], body[1]]),
                    u16::from_le_bytes([body[2], body[3]]),
                    u32::from_le_bytes([body[4], body[5], body[6], body[7]]),
                    u16::from_le_bytes([body[14], body[15]]),
                ));
            }
            b"data" => data = Some(body),
            _ => {}
        }
        pos += 8 + len + (len & 1); // chunks are word-aligned
    }
    let (format, channels, rate, bits) = fmt.ok_or("no fmt chunk")?;
    if format != 1 {
        return Err(format!("WAV format {} != PCM 1", format));
    }
    let body = data.ok_or("no data chunk")?;
    let samples: Vec<f32> = match bits {
        16 => body
            .as_chunks::<2>()
            .0
            .iter()
            .map(|c| i16::from_le_bytes(*c) as f32 / 32768.0)
            .collect(),
        8 => body.iter().map(|&b| (b as f32 - 128.0) / 128.0).collect(),
        other => return Err(format!("{}-bit PCM unsupported", other)),
    };
    let mono = if channels > 1 {
        let ch = channels as usize;
        samples.chunks(ch).map(|g| g.iter().sum::<f32>() / g.len() as f32).collect()
    } else {
        samples
    };
    Ok(SynthAudio { sample_rate: rate, samples: mono })
}

/// The startup provenance line (absent-DLL doctrine — the bin prints this
/// exactly once): engineless runs name the missing DLL and the LUT law;
/// configured runs name the engine and its duration contract.
pub fn doctrine_line(engine: Option<&dyn VoiceEngine>) -> String {
    match engine {
        None => "tts: SVTTS.dll never shipped in the ISO (PLAN.md Phase 3, absent-DLL doctrine: \
                 measured data carried openly, provenance printed, never fit) — no engine \
                 configured, captions replay the golden duration LUT; seam ready (--tts-cmd)"
            .to_string(),
        // Ticket 000: the default engine is the in-process clone; the line
        // names whatever engine is resolved and its duration contract.
        Some(e) => format!(
            "tts: engine configured: {} — duration contract ticks = \
             floor(frames × 30 / rate) feeds the executor when wired",
            e.name()
        ),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The duration contract: 1.0 s of 22050 Hz mono = 30 ticks; 0-rate
    /// audio reports 0, never divides by zero.
    #[test]
    fn synth_duration_contract_is_the_tick_law() {
        let a = SynthAudio { sample_rate: 22_050, samples: vec![0.0; 22_050] };
        assert_eq!(a.duration_ticks(), 30);
        let b = SynthAudio { sample_rate: 22_050, samples: vec![0.0; 22_050 * 10 + 100] };
        assert_eq!(b.duration_ticks(), 300, "floor law (the +100 samples stay under)");
        assert_eq!(SynthAudio { sample_rate: 0, samples: vec![0.0; 5] }.duration_ticks(), 0);
    }

    /// The WAV reader round-trips through the REAL writer (hwh-assets::wav):
    /// 16-bit mono in, same length and rate out.
    #[test]
    fn wav_reader_round_trips_the_real_writer() {
        use hwh_assets::wav::WavData;
        let dir = std::env::temp_dir().join(format!("hwh-voice-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let path = dir.join("fixture.wav");
        let mut samples = Vec::new();
        for i in 0..2205i16 {
            samples.extend_from_slice(&i.to_le_bytes());
        }
        let wav = WavData { sample_rate: 22_050, channels: 1, bits_per_sample: 16, samples };
        assert!(hwh_assets::wav::write(&path, &wav));
        let bytes = std::fs::read(&path).unwrap();
        let audio = decode_wav(&bytes).expect("decode");
        assert_eq!(audio.sample_rate, 22_050);
        assert_eq!(audio.samples.len(), 2205);
        assert_eq!(audio.duration_ticks(), 3);
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// The subprocess protocol end-to-end: `cat <fixture>` stands in for a
    /// future engine — {text} substitution, WAV on stdout, real duration out.
    #[test]
    fn subprocess_engine_speaks_wav_over_stdout() {
        use hwh_assets::wav::WavData;
        let dir = std::env::temp_dir().join(format!("hwh-voice-sub-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let path = dir.join("engine.wav");
        let wav = WavData {
            sample_rate: 22_050,
            channels: 1,
            bits_per_sample: 16,
            samples: vec![0u8; 4410], // 2205 mono samples = 30 ticks
        };
        assert!(hwh_assets::wav::write(&path, &wav));
        let engine = SubprocessVoiceEngine::new(format!("cat {}", path.display()));
        let audio = engine.speak("Hello, {nasty} 'world'", &VoiceSpec::default()).expect("speak");
        assert_eq!(audio.samples.len(), 2205);
        assert_eq!(audio.duration_ticks(), 3, "2205 samples @ 22050 = 0.1 s = floor-law 3 ticks");
        assert_eq!(engine.name(), format!("subprocess(cat {})", path.display()));
        // Failing engines error cleanly (rc + message), never panic.
        let bad = SubprocessVoiceEngine::new("exit 3");
        assert!(bad.speak("x", &VoiceSpec::default()).is_err());
        let garbage = SubprocessVoiceEngine::new("printf nonaudio");
        assert!(garbage.speak("x", &VoiceSpec::default()).is_err());
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// The doctrine line carries the provenance law (absent DLL + LUT).
    #[test]
    fn doctrine_line_names_svtts_and_lut() {
        let none = doctrine_line(None);
        assert!(none.contains("SVTTS.dll never shipped"));
        assert!(none.contains("LUT"));
        assert!(none.contains("--tts-cmd"));
        let some = doctrine_line(Some(&SubprocessVoiceEngine::new("piper {text}")));
        assert!(some.contains("piper {text}"));
        assert!(some.contains("floor(frames"));
    }

    /// Shell quoting: a text containing quotes/substitution survives.
    #[test]
    fn shell_quote_survives_metacharacters() {
        let q = shell_quote("it's $(rm -rf /) `x` \"y\"");
        // Semantically: printf of the quoted string prints it verbatim —
        // the substitution/quoting stays INERT inside the single quotes.
        let out = Command::new("sh").arg("-c").arg(format!("printf %s {}", q))
            .output().unwrap();
        assert_eq!(String::from_utf8_lossy(&out.stdout), "it's $(rm -rf /) `x` \"y\"");
    }
}
