//! `SvEngine` — the SoftVoice clone skeleton behind the VoiceEngine seam.
//!
//! HONESTY CONTRACT (ticket L7): the pipeline stages text→phonemes
//! (svtran.dll rules, L8) and phonemes→parameter-frames (SVENG32
//! fn+0x08 expansion law, L8/L9) and the x87 formant DSP (SVctl32
//! .text 0x1c007000-0xd000, L9+) are NOT ported yet. Until they land,
//! `speak` does exactly two things, no more:
//!
//! 1. a `test_only_duration=<ms>` sentinel input renders EXACT
//!    duration-correct silence (11025 Hz mono — the engine's default
//!    rate law, L6 §F) — proving the plumbing and the duration
//!    contract, NOT the voice;
//! 2. any real text returns `Err` — there is NO fake audio law here,
//!    not a duration heuristic, not a beep, not sampled silence shaped
//!    like speech.
//!
//! The real stages drop in behind [`PhonemeSource`] and [`FrameSource`];
//! `SvEngine` never guesses their output.
//!
//! SEAM SHAPE: this crate is dependency-free (hwh-tts Cargo.toml law),
//! so the seam trait [`VoiceEngine`] + [`SynthAudio`] + [`VoiceSpec`]
//! mirror `hwh_app::voice` 1:1 (same signatures and field layout —
//! hwh-app/src/voice.rs:44-79). When hwh-app gains the hwh-tts
//! dependency, the bridge is one blanket impl:
//!
//! ```ignore
//! impl hwh_app::voice::VoiceEngine for hwh_tts::sv::SvEngine {
//!     fn speak(&self, t: &str, v: &hwh_app::voice::VoiceSpec) -> Result<hwh_app::voice::SynthAudio, String> {
//!         self.speak_seam(t, v).map(Into::into)
//!     }
//!     fn name(&self) -> String { hwh_tts::sv::VoiceEngine::name(self) }
//! }
//! ```

use super::param::{EngineParams, ParamError, ParamId};

/// The engine's default sample rate (L6 §F: flags 0x02000000→8000,
/// 0x08000000→22050, ELSE (incl. 0)→11025 default; 16-bit mono; the same
/// three rates exist in the Win16 pair — svtts.dll seg1 0x8621/0xc6cc/
/// 0xcd15 = 11025, 0xd4c0 = 22050, 0x5570 = 8000).
pub const DEFAULT_SAMPLE_RATE: u32 = 11025;

/// The synthesis input profile — the seam mirror of
/// `hwh_app::voice::VoiceSpec` (identical fields; see module doc).
///
/// `voice` mirrors the game's voiceType 1–10. The vt→personality mapping
/// is golden-side data and is NOT re-derived here ([VERIFY]; L5 voice.rs
/// header) — the ENGINE contract is "SVSETPERSONALITY takes an index
/// into the preset table" (0-based, 0..0x13). `rate`/`pitch` are
/// engine-internal units, passed through verbatim like the L5 seam doc.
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

/// Synthesized speech: the engine's own rate + samples (mono f32,
/// -1..1) — the seam mirror of `hwh_app::voice::SynthAudio`.
#[derive(Debug, Clone, PartialEq)]
pub struct SynthAudio {
    pub sample_rate: u32,
    pub samples: Vec<f32>,
}

impl SynthAudio {
    /// The duration contract: floor(frames × 30 / rate) — the executor
    /// tick law (hwh-tts::duration, snd.rs `frames_to_ticks`).
    #[must_use]
    pub fn duration_ticks(&self) -> u32 {
        if self.sample_rate == 0 {
            return 0;
        }
        ((self.samples.len() as u64 * 30) / self.sample_rate as u64) as u32
    }
}

/// The engine seam (mirror of `hwh_app::voice::VoiceEngine`).
pub trait VoiceEngine {
    /// Synthesize `text` under `voice`, rate-carrying.
    ///
    /// # Errors
    /// Real text, a malformed sentinel, or an out-of-domain voice value:
    /// an honest `Err` naming the missing stage — never placeholder
    /// audio.
    fn speak(&self, text: &str, voice: &VoiceSpec) -> Result<SynthAudio, String>;

    /// The engine's name, for host logs.
    fn name(&self) -> String;
}

/// One 32-byte phoneme record — the SIZE is binary-proven (SVENG32 alloc
/// fn+0x00 @.text+0x6790: `calloc(1, (ctx[0x106] >> 5) * 0x20)`; ctl-side
/// ring 100×32-B slots @inst+0xc84, L6 §3 "Phoneme records", grade A).
/// The record CONTENTS are L8's law and are not decoded here.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct PhonemeRecord(pub [u8; 32]);

/// One DSP parameter frame. The frame ARITY/layout is the interpolation
/// law (17 param blocks .data+0x517b0..0x51c10 into the 21-slot table
/// 0x1c252090 + 18 × 0x400-B interpolation buffers — L6 §E) and is
/// deliberately opaque until that shift pins it. [VERIFY layout]
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Frame(pub Vec<i16>);

/// The text→phoneme stage seam (L8 fills this: svtran.dll rule tables +
/// the SVENG32 rule-text pool → 32-B records).
pub trait PhonemeSource {
    /// # Errors
    /// Implementations return the engine's own failure surfaces (e.g.
    /// the grounded `Phoneme code error` text) — never a guessed stream.
    fn phonemize(&self, text: &str) -> Result<Vec<PhonemeRecord>, String>;
}

/// The phonemes→parameter-frames stage seam (L8/L9 fill this: the
/// fn+0x08 expansion + 0x400-word interpolation buffers).
pub trait FrameSource {
    /// # Errors
    /// Implementations return honest failures; no default frame law.
    fn frames(
        &self,
        phonemes: &[PhonemeRecord],
        preset: &super::presets::PersonalityPreset,
        params: &EngineParams,
    ) -> Result<Vec<Frame>, String>;
}

/// The SoftVoice clone skeleton.
///
/// Carries the parameter state (the full SVSet* surface, tested) and the
/// default sample rate. The stage traits are injectable so L8+ lands
/// WITHOUT touching this seam. Since L8 the REAL phonemizer
/// ([`SoftVoicePhonemizer`]) is installed by default — but `speak` STILL
/// refuses real text: the frames→PCM stages do not exist, so there is
/// nothing real to render.
#[derive(Default)]
pub struct SvEngine {
    params: EngineParams,
    phoneme_source: Option<Box<dyn PhonemeSource + Send + Sync>>,
    frame_source: Option<Box<dyn FrameSource + Send + Sync>>,
}

/// The sentinel prefix: `test_only_duration=<milliseconds>` renders
/// exactly that many milliseconds of digital silence. Test-only by
/// NAME — nothing in a shipped path can mistake it for speech.
pub const SENTINEL_PREFIX: &str = "test_only_duration=";

impl SvEngine {
    /// A fresh engine: personality 0 (Male), MIT-neutral parameters, with
    /// the REAL L8 phonemizer installed ([`super::phonemize::SoftVoicePhonemizer`]).
    #[must_use]
    pub fn new() -> Self {
        SvEngine {
            params: EngineParams::default(),
            phoneme_source: Some(Box::new(super::phonemize::SoftVoicePhonemizer::new())),
            frame_source: None,
        }
    }

    /// The live parameter state (read-only view).
    #[must_use]
    pub fn params(&self) -> &EngineParams {
        &self.params
    }

    /// The SVSet* surface. Personality goes through the
    /// personality-first reset law (sv_synth.cpp:107-112).
    ///
    /// # Errors
    /// Out-of-domain values reject with the engine's own string.
    pub fn set_param(&mut self, param: ParamId, value: i32) -> Result<(), ParamError> {
        self.params.set(param, value)
    }

    /// Install the text→phoneme stage (L8).
    pub fn set_phoneme_source(&mut self, source: Box<dyn PhonemeSource + Send + Sync>) {
        self.phoneme_source = Some(source);
    }

    /// Install the phonemes→frames stage (L8/L9).
    pub fn set_frame_source(&mut self, source: Box<dyn FrameSource + Send + Sync>) {
        self.frame_source = Some(source);
    }

    /// Whether the upstream stages are installed (test/diagnostic seam).
    #[must_use]
    pub fn stages_installed(&self) -> bool {
        self.phoneme_source.is_some() && self.frame_source.is_some()
    }

    /// The L8 stage, exposed directly: text → phoneme records via the real
    /// phonemizer. This is NOT speak() — the frame/DSP stages (L9+) are
    /// still missing, so there is no audio path here.
    ///
    /// # Errors
    /// The phonemizer's own failures (uncovered input, unported stages).
    pub fn phonemize_text(&self, text: &str) -> Result<Vec<PhonemeRecord>, String> {
        match self.phoneme_source.as_ref() {
            Some(src) => src.phonemize(text),
            None => Err("sv: no phoneme source installed".to_string()),
        }
    }

    /// Parse the `test_only_duration=<ms>` sentinel.
    /// `None` = not a sentinel; `Some(Err)` = malformed sentinel.
    fn parse_sentinel(text: &str) -> Option<Result<u64, String>> {
        let rest = text.trim().strip_prefix(SENTINEL_PREFIX)?;
        if rest.is_empty() {
            return Some(Err(format!(
                "sv: malformed sentinel '{SENTINEL_PREFIX}<ms>' (got empty ms)"
            )));
        }
        match rest.parse::<u64>() {
            Ok(ms) => Some(Ok(ms)),
            Err(_) => Some(Err(format!(
                "sv: malformed sentinel '{SENTINEL_PREFIX}<ms>' (got {rest:?})"
            ))),
        }
    }

    /// Exact duration-correct silence: `floor(ms × rate / 1000)` frames
    /// of 0.0 (the frame count is TRUNCATED to whole samples at the
    /// engine's rate — stated here so no rounding law is implied).
    fn sentinel_silence(ms: u64) -> SynthAudio {
        let frames = (ms.saturating_mul(u64::from(DEFAULT_SAMPLE_RATE)) / 1000)
            .min(usize::MAX as u64) as usize;
        SynthAudio { sample_rate: DEFAULT_SAMPLE_RATE, samples: vec![0.0; frames] }
    }
}

impl VoiceEngine for SvEngine {
    fn speak(&self, text: &str, _voice: &VoiceSpec) -> Result<SynthAudio, String> {
        match Self::parse_sentinel(text) {
            Some(Ok(ms)) => return Ok(Self::sentinel_silence(ms)),
            Some(Err(e)) => return Err(e),
            None => {}
        }
        // Since L8 the phoneme stage is real (SvEngine::phonemize_text),
        // but speak() is still an honest stop: the frames→PCM DSP (L9+)
        // does not exist, so there is nothing real to render. Name the
        // missing stage; NEVER invent audio.
        Err("sv: frame/DSP stages not ported (ticket L9): phonemes are real \
             (phonemize_text), no frames or audio yet — speak() refuses to \
             invent audio"
            .to_string())
    }

    fn name(&self) -> String {
        "sv-engine (presets+params+phonemes real; frames/dsp=L9+)".to_string()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn sentinel_renders_exact_silence_at_the_default_rate() {
        let eng = SvEngine::new();
        let a = eng.speak("test_only_duration=1000", &VoiceSpec::default()).unwrap();
        assert_eq!(a.sample_rate, 11025);
        assert_eq!(a.samples.len(), 11025); // floor(1000 × 11025 / 1000)
        assert!(a.samples.iter().all(|&s| s == 0.0));
        // The duration contract carries the length: 1 s = 30 ticks.
        assert_eq!(a.duration_ticks(), 30);
    }

    #[test]
    fn sentinel_truncates_to_whole_samples() {
        let eng = SvEngine::new();
        let a = eng.speak("test_only_duration=7", &VoiceSpec::default()).unwrap();
        assert_eq!(a.samples.len(), (7u64 * 11025 / 1000) as usize); // 77
        let b = eng.speak("  test_only_duration=0  ", &VoiceSpec::default()).unwrap();
        assert!(b.samples.is_empty());
        assert_eq!(b.duration_ticks(), 0);
    }

    #[test]
    fn malformed_sentinels_error() {
        let eng = SvEngine::new();
        for bad in ["test_only_duration=", "test_only_duration=-5",
                    "test_only_duration=abc", "test_only_duration=1.5"] {
            let err = eng.speak(bad, &VoiceSpec::default()).unwrap_err();
            assert!(err.contains("malformed sentinel"), "{bad} → {err}");
        }
    }

    #[test]
    fn real_text_errors_and_never_invents_audio() {
        let eng = SvEngine::new();
        let err = eng.speak("Hello, Hollywood!", &VoiceSpec::default()).unwrap_err();
        assert!(err.contains("frame/DSP stages not ported"), "{err}");
        // With stages "installed" the refusal STILL names the truth:
        // no DSP exists, so nothing real can render.
        struct Stub;
        impl PhonemeSource for Stub {
            fn phonemize(&self, _: &str) -> Result<Vec<PhonemeRecord>, String> {
                Ok(vec![])
            }
        }
        impl FrameSource for Stub {
            fn frames(
                &self,
                _: &[PhonemeRecord],
                _: &super::super::presets::PersonalityPreset,
                _: &EngineParams,
            ) -> Result<Vec<Frame>, String> {
                Ok(vec![])
            }
        }
        let mut wired = SvEngine::new();
        wired.set_phoneme_source(Box::new(Stub));
        wired.set_frame_source(Box::new(Stub));
        assert!(wired.stages_installed());
        let err = wired.speak("Hello", &VoiceSpec::default()).unwrap_err();
        assert!(err.contains("frame/DSP stages not ported"), "{err}");
    }

    #[test]
    fn engine_surface_applies_the_param_laws() {
        let mut eng = SvEngine::new();
        eng.set_param(ParamId::Personality, 4).unwrap(); // Giant Male
        assert_eq!(eng.params().preset().name, "Giant Male");
        assert_eq!(eng.params().rate, 140); // preset w2
        assert_eq!(eng.params().pitch, 75); // preset w0
        assert_eq!(eng.params().inflection, 100); // preset w16
        assert!(eng.set_param(ParamId::Rate, 501).is_err());
        assert_eq!(eng.params().rate, 140);
    }

    #[test]
    fn engine_name_reports_the_honest_state() {
        assert!(SvEngine::new().name().contains("phonemes real"));
    }

    #[test]
    fn phonemize_text_is_real_but_speak_still_refuses() {
        let eng = SvEngine::new();
        let recs = eng.phonemize_text("cafe").expect("phoneme stage is real now");
        assert_eq!(recs.len(), 4); // K AE F EY4
        // speak() STILL errors on real text — no frames, no DSP (L9).
        let err = eng.speak("cafe", &VoiceSpec::default()).unwrap_err();
        assert!(err.contains("refuses to invent audio"), "{err}");
    }
}
