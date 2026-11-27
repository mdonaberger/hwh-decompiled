//! The SoftVoice parameter model — the SVSet* control surface.
//!
//! Two law sources, both cited per item:
//!
//! 1. **MIT wrapper** (`svtts/src/common/sv_engine_params.hpp`,
//!    `sv_voices.hpp`, `sv_synth.cpp`, `tools/svhost.py` — 1998 SVctl32
//!    surface, probed against the real engine): param ids 1–15, the
//!    SVSet* domains (return code 7010 = "out of range"), the
//!    personality-relative percent→engine scalers, and the
//!    personality-first reset rule (sv_synth.cpp:107–112: "rate=300 then
//!    personality=1 renders 2.97 s, but personality=1 then rate=300
//!    renders 1.49 s" — the preset LOADS reset rate/pitch/volume/
//!    inflection, so anything sent before is thrown away).
//! 2. **Win16 binary** (repo-root svtts.dll, L6-sv-tables.md §A):
//!    SVSETPERSONALITY validates 0..0x13 (seg1:0xcdf4) — 0-BASED index;
//!    the preset words themselves (pitch = w0, rate = w2, glottal = w7,
//!    f0-range = w16).
//!
//! NOTE: L5's `crate::voice::personality_index` documents a 1-based
//! personality index; the Win16 disasm (L6 §A) is binary truth and is
//! 0-based (0..0x13 inclusive). This module is 0-based and says so at
//! every boundary.
//!
//! NO AUDIO LAWS live here: this module models state and domains only.
//! How a parameter reaches the samples is the DSP shifts' work (L9+).

use super::presets::{reference_1998, PersonalityPreset, PRESETS_WIN16};

/// The host's parameter numbers, as the MIT wrapper decodes them from a
/// CMD_PARAM frame (sv_engine_params.hpp `Param`, svhost.py P_* row).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ParamId {
    Rate = 1,
    Pitch = 2,
    Volume = 3,
    Personality = 4,
    Inflection = 5,
    Language = 6,
    Glottal = 7,
    F0Style = 8,
    VoicingMode = 9,
    Breath = 10,
    Roughness = 11,
    Vowel = 12,
    Gender = 13,
    AvBias = 14,
    Makeup = 15,
}

impl ParamId {
    /// Decode the wire id (svhost.py: `P_RATE..P_MAKEUP = 1..15`).
    pub fn from_u16(id: u16) -> Option<ParamId> {
        Some(match id {
            1 => ParamId::Rate,
            2 => ParamId::Pitch,
            3 => ParamId::Volume,
            4 => ParamId::Personality,
            5 => ParamId::Inflection,
            6 => ParamId::Language,
            7 => ParamId::Glottal,
            8 => ParamId::F0Style,
            9 => ParamId::VoicingMode,
            10 => ParamId::Breath,
            11 => ParamId::Roughness,
            12 => ParamId::Vowel,
            13 => ParamId::Gender,
            14 => ParamId::AvBias,
            15 => ParamId::Makeup,
            _ => return None,
        })
    }
}

// ---------------------------------------------------------------- domains
// Every bound below is MIT sv_engine_params.hpp, verbatim constant for
// constant. The wrapper's comment: "Every bound here was established by
// probing the engine, not by reading a manual — the return code 7010 means
// 'out of range'". The ENGINE rejects out-of-domain values (that is what
// 7010 records), so `EngineParams::set` rejects; the percent→engine
// scalers clamp, exactly as the header's own code does.

/// SVSetRate accepts 20..500 and the engine's own natural speed is 150.
pub const RATE_MIN: i32 = 20;
pub const RATE_NATURAL: i32 = 150;
pub const RATE_MAX: i32 = 500;

/// SVSetPitch domain (engine units, after `pitch_to_engine`).
pub const PITCH_MIN: i32 = 10;
pub const PITCH_MAX: i32 = 2000;

/// SVSetF0Range accepts 0..500 ("Capping it lower puts more than half the
/// engine's expressive range out of reach").
pub const F0RANGE_MIN: i32 = 0;
pub const F0RANGE_MAX: i32 = 500;

/// SVSetAHBias is clean to +20 and wraps at +25.
pub const BREATH_MIN: i32 = -60;
pub const BREATH_MAX: i32 = 20;

pub const ROUGHNESS_MAX: i32 = 500;

/// SVSetVowelFactor, where 100 is natural.
pub const VOWEL_MIN: i32 = 20;
pub const VOWEL_NATURAL: i32 = 100;
pub const VOWEL_MAX: i32 = 300;

/// Glottal sources 2..8 overflow the engine's fixed-point mixer at the
/// default voicing amplitude; the AV trim travels with the source
/// (`av_bias_to_send`, sv_engine_params.hpp).
pub const GLOTTAL_AV_TRIM: i32 = -20;

/// Whisper renders 19 dB down; choosing voicing=2 implies the lift
/// (`makeup_to_send`).
pub const WHISPER_MAKEUP: i32 = 400;
pub const VOICING_WHISPERED: i32 = 2;

/// Languages (svhost.py: `LANG_EN, LANG_ES = 0x1, 0x2`; L6 §F: "open with
/// 0x3 to load both").
pub const LANG_EN: i32 = 0x1;
pub const LANG_ES: i32 = 0x2;

/// Personality index domain — Win16 SVSETPERSONALITY validates 0..0x13
/// (seg1:0xcdf4 disasm, L6 §A). 0-BASED.
pub const PERSONALITY_MIN: i32 = 0;
pub const PERSONALITY_MAX: i32 = 0x13;

/// The engine's own rejection text for an out-of-domain SVSet* — the
/// grounded `SVGetErrorText` string (crate::voice::ERROR_TEXTS[10],
/// index pinned by test).
pub const ERR_PARAM_OUT_OF_RANGE: &str = "Parameter out of range";

// --------------------------------------------------------------- scalers
// Percent→engine scalers, sv_engine_params.hpp verbatim. All are relative
// to the SELECTED personality ("50% is that voice's own speed, so Fast
// Fred stays fast and Choir Boy stays slow").

/// 50 % is the personality's own rate; piecewise 20..natural..500.
#[must_use]
pub fn rate_to_engine(percent: i32, natural: i32) -> i32 {
    let scaled = if percent <= 50 {
        RATE_MIN + percent * (natural - RATE_MIN) / 50
    } else {
        natural + (percent - 50) * (RATE_MAX - natural) / 50
    };
    scaled.clamp(RATE_MIN, RATE_MAX)
}

/// 50 % must be EXACTLY the preset value ("or the neutral position would
/// detune every voice") — `natural * (0.5 + pct/100)` in f64, then the
/// 10..2000 clamp.
#[must_use]
pub fn pitch_to_engine(percent: i32, natural: i32) -> i32 {
    let scaled = (natural as f64 * (0.5 + f64::from(percent) / 100.0)) as i32;
    scaled.clamp(PITCH_MIN, PITCH_MAX)
}

/// F0 range: percent of the 0..500 engine span.
#[must_use]
pub fn inflection_to_engine(percent: i32) -> i32 {
    percent * F0RANGE_MAX / 100
}

/// AH bias maps 0..100 % onto BREATH_MIN..BREATH_MAX.
#[must_use]
pub fn breath_to_engine(percent: i32) -> i32 {
    BREATH_MIN + (BREATH_MAX - BREATH_MIN) * percent / 100
}

#[must_use]
pub fn roughness_to_engine(percent: i32) -> i32 {
    ROUGHNESS_MAX * percent / 100
}

/// 50 % is the engine's natural 100; the ends are 20 and 300.
#[must_use]
pub fn vowel_to_engine(percent: i32) -> i32 {
    if percent <= 50 {
        VOWEL_MIN + (VOWEL_NATURAL - VOWEL_MIN) * percent / 50
    } else {
        VOWEL_NATURAL + (VOWEL_MAX - VOWEL_NATURAL) * (percent - 50) / 50
    }
}

/// The MIT `kVoiceDefault` sentinel — the "send nothing" value
/// (sv_settings.hpp:38: `inline constexpr int kVoiceDefault = -1;`).
pub const VOICE_DEFAULT: i32 = -1;

/// The AV bias to send, or [`None`] to send nothing at all ("SVSetAVBias(0)
/// looks like a harmless neutral and is not": 14/20 presets wrap past full
/// scale when forced to 0 — sv_engine_params.hpp `av_bias_to_send`).
#[must_use]
pub fn av_bias_to_send(av_bias: i32, glottal_source: i32) -> Option<i32> {
    if av_bias != VOICE_DEFAULT {
        Some(av_bias)
    } else if glottal_source != VOICE_DEFAULT && glottal_source != 0 {
        Some(GLOTTAL_AV_TRIM)
    } else {
        None
    }
}

// ----------------------------------------------------------- param state

/// The engine's parameter state (the 15 SVSet* slots), with the
/// personality-first reset law applied on personality selection.
///
/// Unattested domains (volume, glottal, f0-style, voicing, gender, av
/// bias, makeup) are carried but NOT clamped — inventing bounds would be
/// an audio/protocol law this shift has no evidence for. [VERIFY] in the
/// next control-surface pass.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct EngineParams {
    /// SVSetRate, engine units (20..500).
    pub rate: i32,
    /// SVSetPitch, engine units (10..2000).
    pub pitch: i32,
    /// SVSetVolume. MIT: "SVSetVolume(100) was measured to be a no-op on
    /// every voice tried" (sv_synth.cpp) — 100 is the neutral default.
    pub volume: i32,
    /// SVSETPERSONALITY index, 0-BASED (0..0x13).
    pub personality: i32,
    /// SVSetF0Range (0..500). Preset w16 is the personality's own value.
    pub inflection: i32,
    /// Language bit mask (LANG_EN | LANG_ES).
    pub language: i32,
    /// Glottal source (0 = standard; presets carry 0/2/4 — §A w7).
    pub glottal: i32,
    /// F0 style (0 normal, 2 monotone, 4 expressive — MIT kIntonationChoices).
    pub f0_style: i32,
    /// Voicing mode (0 normal, 1 soft, 2 whispered — MIT kVoicingChoices).
    pub voicing_mode: i32,
    /// AH bias (BREATH_MIN..BREATH_MAX).
    pub breath: i32,
    /// Roughness (0..ROUGHNESS_MAX).
    pub roughness: i32,
    /// Vowel factor (VOWEL_MIN..VOWEL_MAX, natural 100).
    pub vowel: i32,
    /// Gender (1 male, 2 female, 3 neutral — MIT kGenderChoices).
    pub gender: i32,
    /// AV bias; [`kVoiceDefault`] sends nothing (the neutral that matters).
    pub av_bias: i32,
    /// Volume makeup; [`kVoiceDefault`] sends nothing.
    pub makeup: i32,
    /// The active personality-table generation. `false` (the default) =
    /// the Win16 game rows (`PRESETS_WIN16`, svtts.dll file 0x16380); `true`
    /// = the 1998 Win32 engine's own rows (`reference_1998::PRESETS`,
    /// byte-exact vs SVENG32 .data row 0 at 0x1c24c318 / file 0x4a118 and
    /// the SVctl32 mirror rows at 0x1c0166a0 — extracted 2026-11-02: row 0
    /// pitch 90, rate 150, range 170, jitter 7, glottal 1). The B5 Windows
    /// reference render ran THAT engine at SVSETPERSONALITY-only defaults,
    /// so reference-parity renders select this generation. Selection
    /// always goes through [`EngineParams::preset`]; the personality-first
    /// reset law re-loads rate/pitch/inflection from the active row.
    pub reference_generation_1998: bool,
    /// THE VENDOR BIAS CORRECTION (owner ruling 2026-11-05): render the
    /// Win16 rows with the 1998 bias words —
    /// [`crate::sv::presets::bias_fixed`] — the bounded product voice.
    /// Off = the authentic shipped rows (the parity gates' generation).
    pub bias_fixed: bool,
}

impl Default for EngineParams {
    fn default() -> Self {
        // The default personality is 0 (Male), so the default rate/pitch
        // are that row's OWN words — engine units, exactly what
        // `select_personality(0)` loads (the sync law writes row w2/w0
        // verbatim into the work ctx; engine.rs consumes them verbatim
        // with the token-handler clamps). The earlier 50/50 "percent
        // neutral" default belonged to the MIT wrapper surface and
        // double-scaled once personality selection put engine-unit words
        // in the same slots (engine.rs render_config doc); the L13
        // clipping it fixed is equally fixed by the natural row words.
        EngineParams {
            rate: i32::from(PRESETS_WIN16[0].params[2]),
            pitch: i32::from(PRESETS_WIN16[0].params[0]),
            volume: 100,
            personality: 0,
            inflection: 100,
            language: LANG_EN,
            glottal: 0,
            f0_style: 0,
            voicing_mode: 0,
            breath: 0,
            roughness: 0,
            vowel: VOWEL_NATURAL,
            gender: 0,
            av_bias: VOICE_DEFAULT,
            makeup: VOICE_DEFAULT,
            reference_generation_1998: false,
            bias_fixed: false,
        }
    }
}

/// The [`EngineParams::set`] rejection: the engine's own 7010 surface.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ParamError {
    pub param: ParamId,
    pub value: i32,
    /// The grounded engine string ("Parameter out of range").
    pub message: &'static str,
}

impl EngineParams {
    /// The selected personality preset from the ACTIVE generation
    /// ([`EngineParams::reference_generation_1998`]): the Win16 game rows
    /// by default, the 1998 Win32 engine's own rows when the
    /// reference-parity generation is selected.
    #[must_use]
    pub fn preset(&self) -> &'static PersonalityPreset {
        let idx = usize::try_from(self.personality).unwrap_or(0).min(19);
        if self.reference_generation_1998 {
            &reference_1998::PRESETS[idx]
        } else if self.bias_fixed {
            &crate::sv::presets::bias_fixed::PRESETS[idx]
        } else {
            &PRESETS_WIN16[idx]
        }
    }

    /// Personality-first reset rule (sv_synth.cpp:107–112): the preset
    /// LOADS rate/pitch/inflection from its own words — w2 = rate,
    /// w0 = pitch, w16 = f0-range (L6 §A field keys) — so anything set
    /// before it is silently discarded. Order matters; this module makes
    /// the discard REAL by re-applying the preset on selection.
    pub fn select_personality(&mut self, index: i32) -> Result<(), ParamError> {
        set_raw(self, ParamId::Personality, index)?;
        let preset = self.preset();
        self.rate = i32::from(preset.params[2]);
        self.pitch = i32::from(preset.params[0]);
        self.inflection = i32::from(preset.params[16]);
        Ok(())
    }

    /// The SVSet* surface: validates against the MIT-attested domain and
    /// stores, or rejects with the engine's own "out of range" surface.
    ///
    /// Personality goes through [`select_personality`] (the reset law);
    /// `Err` here means the value never reached the engine.
    pub fn set(&mut self, param: ParamId, value: i32) -> Result<(), ParamError> {
        if param == ParamId::Personality {
            return self.select_personality(value);
        }
        set_raw(self, param, value)
    }
}

/// Domain check + store for the non-personality slots (shared by `set`
/// and the personality reset path).
fn set_raw(params: &mut EngineParams, param: ParamId, value: i32) -> Result<(), ParamError> {
    let in_domain = |v: i32, lo: i32, hi: i32| (lo..=hi).contains(&v);
    let ok = match param {
        ParamId::Rate => in_domain(value, RATE_MIN, RATE_MAX),
        ParamId::Pitch => in_domain(value, PITCH_MIN, PITCH_MAX),
        ParamId::Inflection => in_domain(value, F0RANGE_MIN, F0RANGE_MAX),
        ParamId::Vowel => in_domain(value, VOWEL_MIN, VOWEL_MAX),
        ParamId::Breath => in_domain(value, BREATH_MIN, BREATH_MAX),
        ParamId::Roughness => in_domain(value, 0, ROUGHNESS_MAX),
        ParamId::Personality => in_domain(value, PERSONALITY_MIN, PERSONALITY_MAX),
        ParamId::Language => matches!(value, LANG_EN | LANG_ES | 0x3),
        // Unattested domains are carried, not clamped — [VERIFY] (module doc).
        ParamId::Volume
        | ParamId::Glottal
        | ParamId::F0Style
        | ParamId::VoicingMode
        | ParamId::Gender
        | ParamId::AvBias
        | ParamId::Makeup => true,
    };
    if !ok {
        return Err(ParamError { param, value, message: ERR_PARAM_OUT_OF_RANGE });
    }
    match param {
        ParamId::Rate => params.rate = value,
        ParamId::Pitch => params.pitch = value,
        ParamId::Volume => params.volume = value,
        ParamId::Personality => params.personality = value,
        ParamId::Inflection => params.inflection = value,
        ParamId::Language => params.language = value,
        ParamId::Glottal => params.glottal = value,
        ParamId::F0Style => params.f0_style = value,
        ParamId::VoicingMode => params.voicing_mode = value,
        ParamId::Breath => params.breath = value,
        ParamId::Roughness => params.roughness = value,
        ParamId::Vowel => params.vowel = value,
        ParamId::Gender => params.gender = value,
        ParamId::AvBias => params.av_bias = value,
        ParamId::Makeup => params.makeup = value,
    }
    Ok(())
}

/// The personality-preset field accessors with BINARY-proven names
/// (L6 §A field keys). Proven: pitch w0, rate w2, glottal w7, f0-range
/// w16. Named-but-[VERIFY]: tempo w8, jitter w9, f-biases w22..w24,
/// tract w31..w34. Values are exact in every case.
impl PersonalityPreset {
    /// w0 — the personality's own pitch (engine units).
    #[must_use]
    pub fn pitch(&self) -> i16 {
        self.params[0]
    }
    /// w2 — the personality's own rate (engine units).
    #[must_use]
    pub fn rate(&self) -> i16 {
        self.params[2]
    }
    /// w7 — the glottal source select (MIT-attested values 0/2/4).
    #[must_use]
    pub fn glottal(&self) -> i16 {
        self.params[7]
    }
    /// w8 — tempo [VERIFY].
    #[must_use]
    pub fn tempo(&self) -> i16 {
        self.params[8]
    }
    /// w9 — jitter [VERIFY].
    #[must_use]
    pub fn jitter(&self) -> i16 {
        self.params[9]
    }
    /// w16 — f0-range / inflection (the personality's own SVSetF0Range).
    #[must_use]
    pub fn f0_range(&self) -> i16 {
        self.params[16]
    }
    /// w31..w34 — vocal-tract / formant-frequency band [VERIFY].
    #[must_use]
    pub fn tract(&self) -> [i16; 4] {
        [self.params[31], self.params[32], self.params[33], self.params[34]]
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn engine_error_string_is_the_grounded_error_text() {
        // `crate::voice::ERROR_TEXTS` is the SVGetErrorText table
        // (svtts.dll DGROUP 0x31EE; code 0x1B62 = base + row 10 — the
        // value the DLL's setters return for an out-of-range argument).
        assert_eq!(crate::voice::ERROR_TEXTS[10], ERR_PARAM_OUT_OF_RANGE);
        assert_eq!(
            crate::voice::error_text(u32::from(crate::voice::ERR_CODE_PARAM_OUT_OF_RANGE)).0,
            ERR_PARAM_OUT_OF_RANGE
        );
    }

    #[test]
    fn rate_domain_is_20_500_rejecting_outside() {
        for (value, want_ok) in
            [(19, false), (20, true), (150, true), (500, true), (501, false)]
        {
            let mut p = EngineParams::default();
            let got = p.set(ParamId::Rate, value);
            assert_eq!(got.is_ok(), want_ok, "rate {value}");
            if let Err(e) = got {
                assert_eq!(e.message, "Parameter out of range");
                assert_eq!(e.param, ParamId::Rate);
                assert_eq!(e.value, value);
            }
        }
    }

    #[test]
    fn pitch_domain_is_10_2000() {
        for (value, want_ok) in
            [(9, false), (10, true), (90, true), (2000, true), (2001, false)]
        {
            let mut p = EngineParams::default();
            assert_eq!(p.set(ParamId::Pitch, value).is_ok(), want_ok, "pitch {value}");
        }
    }

    #[test]
    fn vowel_domain_is_20_100_300() {
        for (value, want_ok) in
            [(19, false), (20, true), (100, true), (300, true), (301, false)]
        {
            let mut p = EngineParams::default();
            assert_eq!(p.set(ParamId::Vowel, value).is_ok(), want_ok, "vowel {value}");
        }
    }

    #[test]
    fn f0range_domain_is_0_500() {
        for (value, want_ok) in
            [(-1, false), (0, true), (100, true), (500, true), (501, false)]
        {
            let mut p = EngineParams::default();
            assert_eq!(
                p.set(ParamId::Inflection, value).is_ok(),
                want_ok,
                "f0range {value}"
            );
        }
    }

    #[test]
    fn breath_and_roughness_domains_match_the_header() {
        let mut p = EngineParams::default();
        assert!(p.set(ParamId::Breath, -60).is_ok());
        assert!(p.set(ParamId::Breath, 20).is_ok());
        assert!(p.set(ParamId::Breath, -61).is_err());
        assert!(p.set(ParamId::Breath, 21).is_err());
        assert!(p.set(ParamId::Roughness, 500).is_ok());
        assert!(p.set(ParamId::Roughness, 501).is_err());
    }

    #[test]
    fn personality_domain_is_0_based_0_to_0x13() {
        let mut p = EngineParams::default();
        assert!(p.set(ParamId::Personality, -1).is_err());
        assert!(p.set(ParamId::Personality, 0).is_ok());
        assert!(p.set(ParamId::Personality, 0x13).is_ok());
        assert!(p.set(ParamId::Personality, 20).is_err());
    }

    #[test]
    fn language_accepts_only_the_attested_bits() {
        let mut p = EngineParams::default();
        assert!(p.set(ParamId::Language, LANG_EN).is_ok());
        assert!(p.set(ParamId::Language, LANG_ES).is_ok());
        assert!(p.set(ParamId::Language, LANG_EN | LANG_ES).is_ok());
        assert!(p.set(ParamId::Language, 0).is_err());
        assert!(p.set(ParamId::Language, 0x4).is_err());
    }

    #[test]
    fn rate_scaler_is_piecewise_personality_relative() {
        // 50 % is the voice's own speed (MIT doc + sv_synth measured).
        assert_eq!(rate_to_engine(50, 150), 150);
        assert_eq!(rate_to_engine(50, 300), 300);
        assert_eq!(rate_to_engine(50, 90), 90);
        // The ends anchor at 20 / 500.
        assert_eq!(rate_to_engine(0, 150), 20);
        assert_eq!(rate_to_engine(100, 150), 500);
        // Piecewise midpoints: 25 % halfway 20..natural, 75 % halfway natural..500.
        assert_eq!(rate_to_engine(25, 150), 85);
        assert_eq!(rate_to_engine(75, 150), 325);
    }

    #[test]
    fn pitch_scaler_is_exact_at_50_and_clamped() {
        // "At 50% this must be exactly the preset value."
        assert_eq!(pitch_to_engine(50, 90), 90);
        assert_eq!(pitch_to_engine(50, 350), 350);
        assert_eq!(pitch_to_engine(50, 45), 45);
        // natural * (0.5 + pct/100).
        assert_eq!(pitch_to_engine(100, 90), 135);
        assert_eq!(pitch_to_engine(0, 90), 45);
        // Clamps at 10..2000.
        assert_eq!(pitch_to_engine(0, 20), 10);
        assert_eq!(pitch_to_engine(100, 350), 525);
        assert_eq!(pitch_to_engine(200, 90), 225);
    }

    #[test]
    fn vowel_and_f0range_scalers_match_the_header() {
        assert_eq!(vowel_to_engine(50), 100);
        assert_eq!(vowel_to_engine(0), 20);
        assert_eq!(vowel_to_engine(100), 300);
        assert_eq!(vowel_to_engine(25), 60);
        assert_eq!(vowel_to_engine(75), 200);
        assert_eq!(inflection_to_engine(50), 250);
        assert_eq!(inflection_to_engine(100), 500);
        assert_eq!(inflection_to_engine(0), 0);
        assert_eq!(breath_to_engine(0), -60);
        assert_eq!(breath_to_engine(100), 20);
        assert_eq!(roughness_to_engine(50), 250);
    }

    #[test]
    fn av_bias_default_sends_nothing_and_trims_with_glottal() {
        // Neutral AV bias sends nothing (SVSetAVBias(0) is NOT neutral).
        assert_eq!(av_bias_to_send(-1, 0), None);
        // A user-chosen bias is sent verbatim.
        assert_eq!(av_bias_to_send(-6, 0), Some(-6));
        // Sources 2..8 travel with the -20 trim.
        assert_eq!(av_bias_to_send(-1, 2), Some(-20));
        assert_eq!(av_bias_to_send(-1, 8), Some(-20));
        // Source 0 (standard) needs no trim.
        assert_eq!(av_bias_to_send(-1, 0), None);
    }

    #[test]
    fn personality_first_reset_reloads_own_values() {
        // sv_synth.cpp:107-112: the preset resets rate/pitch/inflection,
        // so user values set BEFORE the personality are discarded.
        let mut p = EngineParams::default();
        p.set(ParamId::Rate, 300).unwrap();
        p.set(ParamId::Pitch, 700).unwrap();
        p.set(ParamId::Inflection, 250).unwrap();
        p.set(ParamId::Personality, 0).unwrap(); // Male: 100 / 155 / 100
        assert_eq!(p.rate, 155);
        assert_eq!(p.pitch, 100);
        assert_eq!(p.inflection, 100);
        // And setting AFTER survives.
        p.set(ParamId::Rate, 300).unwrap();
        assert_eq!(p.rate, 300);
    }

    #[test]
    fn personality_select_reaches_every_row() {
        let mut p = EngineParams::default();
        for idx in 0..=0x13 {
            p.select_personality(idx).unwrap();
            assert_eq!(p.personality, idx);
            assert_eq!(p.rate, i32::from(PRESETS_WIN16[idx as usize].rate()));
            assert_eq!(p.pitch, i32::from(PRESETS_WIN16[idx as usize].pitch()));
            assert_eq!(p.preset().name, PRESETS_WIN16[idx as usize].name);
        }
    }

    #[test]
    fn param_ids_round_trip_the_wire_numbers() {
        for id in 1u16..=15 {
            let decoded = ParamId::from_u16(id).expect("id 1..15 decode");
            assert_eq!(decoded as u16, id);
        }
        assert!(ParamId::from_u16(0).is_none());
        assert!(ParamId::from_u16(16).is_none());
    }
}
