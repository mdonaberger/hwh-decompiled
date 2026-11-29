//! `sv` — the SoftVoice (Klatt-class formant) synthesis submodule.
//!
//! The LAW being compiled (ticket L7, org 20261101-2001):
//! - `.omc/org/20261101-1852/readouts/L6-slow-softvoice-law.md` — the
//!   engine map: text→phoneme in SVENG32/svtran → 32-B phoneme records →
//!   17 param blocks + 18×0x400 interpolation buffers → x87 formant DSP
//!   in SVctl32/svtts → PCM; sample-rate law 8000/11025/22050, default
//!   11025 16-bit mono.
//! - `.omc/org/20261101-1852/evidence/L6-sv-tables.md` — the tables:
//!   §A the Win16 presets (THE target), §B the 1998 Win32 reference,
//!   §C the parameter vocabulary, §E the engine interface block.
//!
//! Submodules:
//! - [`presets`] — the 20 Win16 personalities, byte-exact, plus the 1998
//!   Win32 table under [`presets::reference_1998`] for A/B validation.
//! - [`param`] — the SVSet* surface: MIT param ids 1–15, domains,
//!   personality-relative scalers, the personality-first reset law.
//! - [`engine`] — `SvEngine` behind the VoiceEngine seam:
//!   protocol-honest `test_only_duration=<ms>` silence; real text runs the
//!   REAL phoneme→frame prefix and refuses exactly at the undecoded
//!   per-sample DSP stream — NO fake audio laws.
//! - [`phonemize`] — L8: the text→phoneme stage (LTS database + 45
//!   allophone rules + embedded commands), real and database-backed.
//! - [`record`] — L9: the phoneme-record CONTENT law (stride 0x1a, the
//!   window, the class classifier, the 8 ms frame rounding).
//! - [`frames`] — L9: the fn+0x04 duration expander (token VM + the
//!   stress/feature composition chain + the T4 hi/lo law) and the
//!   frame-stream emission behind `FrameSource`.
//! - [`dsp`] — L9: the SVctl32 sample-stage integer DSP, transcribed
//!   (resonator sections with 16.16 coefficient ramps, the 26-bit phase
//!   excitation) with the stream-format decode still pending.
//! - [`engine_tables`] — L9: byte-exact extracted tables (T1 features, T4
//!   phoneme records, the 17 param slots, the stress table).
//!
//! Clean-room basis (PROVENANCE.md): NO SoftVoice code is copied — every
//! constant here is a re-derived FACT from binary analysis (offsets
//! cited) or from the MIT wrapper's probing constants (svtts/src).

pub mod caption_clock;
pub mod ctl;
pub mod ctl_tables;
pub mod contour;
pub mod dsp;
pub mod eng_data;
pub mod engine;
pub mod fn08;
pub mod engine_tables;
pub mod frames;
pub mod output_repair;
pub mod param;
pub mod phonemize;
pub mod pitch_reader;
pub mod presets;
pub mod record;
pub mod streams;
pub mod sync;
pub mod svtran;

pub use engine::{
    Frame, FrameSource, PhonemeRecord, PhonemeSource, SynthAudio, SvEngine, VoiceEngine,
    VoiceSpec, DEFAULT_SAMPLE_RATE, SENTINEL_PREFIX,
};
pub use phonemize::{records, SoftVoicePhonemizer};
pub use param::{
    av_bias_to_send, breath_to_engine, inflection_to_engine, pitch_to_engine, rate_to_engine,
    roughness_to_engine, vowel_to_engine, EngineParams, ParamError, ParamId, BREATH_MAX,
    BREATH_MIN, ERR_PARAM_OUT_OF_RANGE, F0RANGE_MAX, F0RANGE_MIN, GLOTTAL_AV_TRIM, LANG_EN,
    LANG_ES, PITCH_MAX, PITCH_MIN, PERSONALITY_MAX, PERSONALITY_MIN, RATE_MAX, RATE_MIN,
    RATE_NATURAL, ROUGHNESS_MAX, VOWEL_MAX, VOWEL_MIN, VOWEL_NATURAL, WHISPER_MAKEUP,
    VOICING_WHISPERED,
};
pub use presets::{PersonalityPreset, PRESETS_WIN16};
