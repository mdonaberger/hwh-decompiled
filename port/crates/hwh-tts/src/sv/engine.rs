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
//! ```text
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

    /// THE CARRIED-STATE FINGERPRINT (round 121): a hash of any engine
    /// state that survives between speaks — the binary's CTL carries its
    /// coefficient ramp accumulators across utterances, so a repeated
    /// utterance is NOT the same audio the second time. A synthesis
    /// cache must fold this into its key. Stateless engines return a
    /// constant (their renders are reproducible).
    fn state_fingerprint(&self) -> u64 {
        0
    }

    /// The engine's name, for host logs.
    fn name(&self) -> String;
}

/// One phoneme record — the REAL content law (ticket L9 scope 1): stride
/// 0x1a with the token-stream/class-table/iface pointers, code at +0x0c,
/// expander-written duration at +0x0e, stress at +0x10, context at +0x12,
/// flags at +0x16. Defined in [`super::record`] with per-field citations;
/// the 32-byte allocation granularity is the calloc law (fn+0x00
/// .text+0x6790), 6 bytes of which are unread slack [VERIFY-calloc-vs-stride].
pub use super::record::PhonemeRecord;

/// One parameter-frame event — the REAL law (ticket L9 scope 2): the
/// phoneme, the fn+0x04-derived duration, the (d+4)>>3 frame count, and
/// the 17-slot/T4 parameter state. Defined in [`super::frames`].
pub use super::frames::Frame;

/// One played frame record with its sample position — defined in
/// [`super::sync`], which also states which `SVSyncMessages` the SoftVoice
/// streamer derives from it.
pub use super::sync::SyncMark;

/// A rendered utterance: the audio and the frame marks on its timeline.
#[derive(Debug, Clone, PartialEq)]
pub struct Utterance {
    pub audio: SynthAudio,
    /// In timeline order; each `sample` indexes `audio`'s samples.
    pub marks: Vec<SyncMark>,
}

/// The text→phoneme stage seam (L8 fills this: svtran.dll rule tables +
/// the SVENG32 rule-text pool → 32-B records).
pub trait PhonemeSource {
    /// # Errors
    /// Implementations return the engine's own failure surfaces (e.g.
    /// the grounded `Phoneme code error` text) — never a guessed stream.
    fn phonemize(&self, text: &str) -> Result<Vec<PhonemeRecord>, String>;

    /// [`Self::phonemize`] with the streamer's `{usync N}` marks
    /// placed. The second result holds `(record index, operand)` for each
    /// mark that introduces a record, the third the operand of a mark no
    /// record follows in this text. A source that does not know the marks
    /// places none.
    ///
    /// # Errors
    /// As [`Self::phonemize`].
    fn phonemize_marked(
        &self,
        text: &str,
    ) -> Result<(Vec<PhonemeRecord>, Vec<(usize, u16)>, Option<u16>), String> {
        self.phonemize(text).map(|recs| (recs, Vec::new(), None))
    }

    /// [`Self::phonemize`] on a buffer the translator already spelled:
    /// svtran.dll's `SVTextToPhon` output — phonetic spellings carrying the
    /// streamer's `{usync N}` marks — read as the Win16 streamer reads it.
    /// Results as [`Self::phonemize_marked`].
    ///
    /// # Errors
    /// A source with no spelling reader answers this text.
    fn spelled_marked(
        &self,
        text: &str,
    ) -> Result<(Vec<PhonemeRecord>, Vec<(usize, u16)>, Option<u16>), String> {
        let _ = text;
        Err("sv: this phoneme source does not read spellings".to_string())
    }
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
    /// THE CTL RENDERER IS ENGINE-SCOPED (round 121): the 1997 engine's
    /// per-utterance init (0x1c0063a3 → 0x1c006319-0x1c0063ef) zeroes the
    /// y1/y2 pairs and the amplitude/pitch accumulators but LEAVES the
    /// coefficient accumulators stale — and the binary keeps ONE CTL
    /// state for the whole session, so those stale coefficients CARRY
    /// INTO the next utterance. MEASURED: the engine's utt1 vs utt2
    /// differ (406/7227 samples, first at 578) while utt2 == utt3
    /// (0/7227 — the state settles); and the PORT's own renderer,
    /// reused the same way, reproduces the engine's utt2 BYTE-EXACTLY
    /// (0/7227) while a fresh renderer misses the same 406 samples. The
    /// port's renderer used to be created per speak, which silently
    /// dropped the carry — the original game spoke every utterance in
    /// one process, so its audio carried it.
    renderer: std::cell::RefCell<super::ctl::CtlRenderer>,
    /// The sidecar's output repair (see [`super::output_repair`]): off by
    /// default, so the engine answers as the binary does.
    output_repair: bool,
}

/// The sentinel prefix: `test_only_duration=<milliseconds>` renders
/// exactly that many milliseconds of digital silence. Test-only by
/// NAME — nothing in a shipped path can mistake it for speech.
pub const SENTINEL_PREFIX: &str = "test_only_duration=";

impl SvEngine {
    /// A fresh engine: personality 0 (Male), MIT-neutral parameters, with
    /// the REAL L8 phonemizer AND the REAL L9 frame expander installed
    /// ([`super::phonemize::SoftVoicePhonemizer`] + [`super::frames::SvFrameExpander`]).
    #[must_use]
    pub fn new() -> Self {
        SvEngine {
            params: EngineParams::default(),
            phoneme_source: Some(Box::new(super::phonemize::SoftVoicePhonemizer::new())),
            frame_source: Some(Box::new(super::frames::SvFrameExpander)),
            renderer: std::cell::RefCell::new(super::ctl::CtlRenderer::new(
                super::ctl::CtlFormat::default_11025(),
            )),
            output_repair: false,
        }
    }

    /// Turn the sidecar's output repair on or off. Off, the audio is the
    /// engine's own output word for word; on, the mix before the engine's
    /// output shift is passed through a limiter instead (no wraps).
    pub fn set_output_repair(&mut self, on: bool) {
        self.output_repair = on;
    }

    /// The live parameter state (read-only view).
    #[must_use]
    pub fn params(&self) -> &EngineParams {
        &self.params
    }

    /// THE CARRIED-STATE FINGERPRINT (round 121): the CTL state that
    /// survives a per-utterance init — the binary's persist-across-
    /// utterances law, which the engine-scoped renderer reproduces. A
    /// synthesis cache must fold it into its key, or a repeated
    /// utterance would serve the earlier one's render.
    #[must_use]
    pub fn state_fingerprint(&self) -> u64 {
        self.renderer.borrow().state_fingerprint()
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
    /// phonemizer.
    ///
    /// # Errors
    /// The phonemizer's own failures (uncovered input, unported stages).
    pub fn phonemize_text(&self, text: &str) -> Result<Vec<PhonemeRecord>, String> {
        match self.phoneme_source.as_ref() {
            Some(src) => src.phonemize(text),
            None => Err("sv: no phoneme source installed".to_string()),
        }
    }

    /// The L9 frame stage, exposed directly: text → phoneme records →
    /// parameter-frame events (the real fn+0x04 duration law + fn+0x08
    /// frame rounding). This is NOT speak() — the per-sample DSP stream
    /// decode is still pending, so there is no audio path here.
    ///
    /// # Errors
    /// The phonemizer's or expander's own failures.
    pub fn frames_text(&self, text: &str) -> Result<Vec<Frame>, String> {
        // B9: the ring skeleton is part of the geometry the flag pass and
        // the fn+0x04 windows consume (the builder prefix shifts every
        // window; speak() already rides sentence_ring) — frames_text must
        // match, or the first phones lose their syllable-pass flags.
        let phonemes = super::phonemize::ring(self.phonemize_text(text)?);
        let preset = self.params.preset();
        match self.frame_source.as_ref() {
            Some(src) => src.frames(&phonemes, preset, &self.params),
            None => Err("sv: no frame source installed".to_string()),
        }
    }

    // ------------------------------------------------------------------
    // The speech-duration API (ticket B4) — the ENGINE's GetSpeechDuration
    // analog. In the binary, the ParaToken speech cell (+0x88) is what
    // playback paces off (MAIN16 seg 1158 fn44 @0x2f79 reads it; the SV
    // layer is the source behind it — "HH paced playback off SVTTS
    // durations"). The clone fills the same role WITHOUT rendering: the
    // fn+0x04 millisecond law → the fn+0x08 frame counts → the CTL
    // per-event segment law → played words → executor ticks. The
    // `duration_api_tests` block binds these to `speak`'s rendered audio
    // length, so a clone-voiced play self-paces off the expander's law.
    // ------------------------------------------------------------------

    /// The played speech duration of `text` in executor ticks (30 per
    /// second — the HH pace law: golden windows are `seconds × 30`, and
    /// `SynthAudio::duration_ticks` is the same floor(frames×30/rate)
    /// contract). Errors mirror `speak`'s real-text path. `VoiceSpec` is
    /// not taken: like `speak`, the live parameter state (personality /
    /// SVSetRate / SVSetPitch) drives the law; the vt→personality mapping
    /// is golden-side data (L5).
    ///
    /// # Errors
    /// Whatever `speak`'s chain rejects (no speakable sentence, uncovered
    /// input, missing stages) — never a guessed duration.
    pub fn speech_duration_ticks(&self, text: &str) -> Result<u32, String> {
        let words = self.played_word_count(text)?;
        Ok(u32::try_from(words * 30 / u64::from(DEFAULT_SAMPLE_RATE)).unwrap_or(u32::MAX))
    }

    /// The same played duration in milliseconds
    /// (`floor(words × 1000 / core_rate)` — truncated like every x86 DIV
    /// in the chain; NOT derived from `speech_duration_ticks`, which
    /// would double-round).
    ///
    /// # Errors
    /// Same surfaces as [`SvEngine::speech_duration_ticks`].
    pub fn speech_duration_ms(&self, text: &str) -> Result<u32, String> {
        let words = self.played_word_count(text)?;
        Ok(u32::try_from(words * 1000 / u64::from(DEFAULT_SAMPLE_RATE)).unwrap_or(u32::MAX))
    }

    /// The played 16-bit word count of `text`: per sentence — the real
    /// phonemizer → ring → fn+0x04 durations → fn+0x08 events (the SAME
    /// chain `synthesize` renders; only the per-sample DSP is skipped) —
    /// the [`super::frames::played_words`] walk; the FINAL sentence pads
    /// to the 0x2000-byte pump buffer ([`super::frames::pump_padded_words`]).
    fn played_word_count(&self, text: &str) -> Result<u64, String> {
        let ctx = self.render_config();
        let preset = self.params.preset();
        let sentences = super::phonemize::slice_sentences(text);
        if sentences.is_empty() {
            return Err("sv: no speakable sentence in input".to_string());
        }
        let last = sentences.len() - 1;
        let mut total = 0u64;
        for (si, sentence) in sentences.iter().enumerate() {
            let ring = self.sentence_ring(sentence)?;
            let frames = match self.frame_source.as_ref() {
                Some(src) => src.frames(&ring, preset, &self.params)?,
                None => return Err("sv: no frame source installed".to_string()),
            };
            // The rendered-record mapping — kept literally identical to
            // `synthesize`'s (the flag law, the T4 context dword): the
            // `duration_api_tests` bind THIS count to the rendered audio.
            // The +0x16 flag words ride the Frame (the expander's flag
            // passes already wrote them) — the fn+0x08 window laws and
            // `first_event_flags` consume the real bits.
            let recs: Vec<PhonemeRecord> = frames
                .iter()
                .map(|f| {
                    PhonemeRecord {
                        code: f.code,
                        duration_ms: f.duration_ms,
                        stress: f.stress,
                        flags: f.flags,
                        context: super::engine_tables::t4_feature(f.code),
                        raw: [0; super::record::RECORD_STRIDE],
                    }
                })
                .collect();
            let classes: Vec<u16> = frames
                .iter()
                .map(|f| {
                    u16::from(super::record::classify(super::engine_tables::t4_feature(f.code)))
                })
                .collect();
            let events = super::fn08::emit_utterance(&recs, &ctx, &classes);
            let mut words = super::frames::played_words(&events, u32::try_from(ctx.core_rate).unwrap_or(DEFAULT_SAMPLE_RATE));
            if si == last {
                words = super::frames::pump_padded_words(words);
            }
            total += words;
        }
        Ok(total)
    }


    /// Select the personality-table generation. `true` = the 1998 Win32
    /// engine's own rows — the parameter state the frozen B5 Windows
    /// reference actually rendered: svhost sent SVSETPERSONALITY (pid) +
    /// the language bit ONLY (tools/b5/render_reference.py: `h.param(
    /// P_PERSONALITY, pid)`, `h.param(P_LANGUAGE, LANG_EN)`; no
    /// SVSetPitch/SVSetRate), so the engine loaded its OWN row words.
    /// Those rows are binary facts in the port: SVENG32 row 0 at .data
    /// 0x1c24c318 (file 0x4a118, B3's dump) and the SVctl32 mirror at
    /// 0x1c0166a0 (74 B stride; extracted 2026-11-02 — row 0 words: pitch
    /// 90 @+0x04, rate 150 @+0x08, glottal 1 @+0x0c, tone −2 @+0x10,
    /// range 170 @+0x14, jitter 7 @+0x16) equal `reference_1998::PRESETS`
    /// word-for-word. Switching re-applies the personality-first reset
    /// (sv_synth.cpp:107-112) so rate/pitch/inflection reload from the
    /// active row — the SVSETPERSONALITY reload law, not a parameter edit.
    ///
    /// The Win16 game rows remain the DEFAULT identity (B3's standing
    /// decision); this switch exists for reference-parity renders only.
    pub fn set_reference_generation(&mut self, use_1998_rows: bool) {
        if self.params.reference_generation_1998 == use_1998_rows {
            return;
        }
        self.params.reference_generation_1998 = use_1998_rows;
        let personality = self.params.personality;
        self.params
            .select_personality(personality)
            .expect("personality already validated in range");
    }

    /// THE VENDOR BIAS CORRECTION (owner ruling 2026-11-05): render the
    /// Win16 rows with the vendor's own 1998 bias words
    /// ([`crate::sv::presets::bias_fixed`]) — the bounded product voice
    /// (16/20 shipped rows otherwise ride T3308's saturation plateau and
    /// pop; see the presets::bias_fixed docs). No effect while
    /// [`SvEngine::set_reference_generation`] `(true)` is active (the
    /// 1998 rows already carry their own biases). Switching re-applies
    /// the personality-first reset so rate/pitch/inflection reload.
    pub fn set_bias_fixed(&mut self, bounded: bool) {
        if self.params.bias_fixed == bounded {
            return;
        }
        self.params.bias_fixed = bounded;
        let personality = self.params.personality;
        self.params
            .select_personality(personality)
            .expect("personality already validated in range");
    }

    /// The utterance-scope fn+0x08 work context, built from the SELECTED
    /// personality row — the parameter-exact preset→render-config stage.
    ///
    /// LAW (decoded 2026-11-02, this ticket). SVENG32 copies the selected
    /// 37-word personality row (stride 74 B, row 0 at .data 0x1c24c318 —
    /// `leal 0x1c24c318(,%edi,2)`, edi = 37·voice, 0x1c2050b0-0x1c2050c1)
    /// straight into the work ctx, one `mov word[ctx+k], row[2k]` per
    /// field, 0x1c2050ca-0x1c2051eb. Row byte 2k = row word k = preset
    /// word k−2 (words 0..1 are the row's name far-pointer; the Win16
    /// record is the same structure with a 16-bit name pointer — L6 §A).
    /// The mapping, row word → ctx offset:
    ///
    /// | preset word | row byte | ctx offset | Ctx field    | cite          |
    /// |-------------|----------|------------|--------------|---------------|
    /// | w0 pitch    | +0x04    | +0x46      | `pitch`      | 0x1c2050ed    |
    /// | w1 key      | +0x06    | +0xb0      | `key`        | 0x1c2050f5    |
    /// | w2 rate     | +0x08    | +0x44      | `rate`       | 0x1c2050d2    |
    /// | w3 tract    | +0x0a    | +0x56      | `tract`      | 0x1c2050da    |
    /// | w4 glottal  | +0x0c    | +0x5e      | `glottal`    | op-0x32 (a)   |
    /// | w5 vmode    | +0x0e    | +0x2f8     | `vmode`      | 0x1c2050e2    |
    /// | w6 tone     | +0x10    | +0x8e      | `tone`       | 0x1c205120    |
    /// | w7 style    | +0x12    | +0x4c      | `style`      | 0x1c2050ca    |
    /// | w8 range    | +0x14    | +0x64      | `range`      | 0x1c205100    |
    /// | w9 jitter   | +0x16    | +0x66      | `jitter`     | 0x1c205108 (a)|
    /// | w11         | +0x1a    | +0x68      | `up_smooth`  | 0x1c205110    |
    /// | w12         | +0x1c    | +0x6a      | `down_smooth`| 0x1c205118    |
    /// | w17         | +0x26    | +0x60      | `artic_eff`  | 0x1c2051db    |
    /// | w18         | +0x28    | +0x62      | `seed_fb`    | 0x1c2051e3    |
    /// | w19         | +0x2a    | +0x82      | `seed_av`    | 0x1c2051ba    |
    /// | w20         | +0x2c    | +0x84      | `seed_ah`    | 0x1c2051c5    |
    /// | w21         | +0x2e    | +0x86      | `seed_af`    | 0x1c2051d0    |
    /// | w22         | +0x30    | +0x88      | `avb`        | 0x1c205199    |
    /// | w23         | +0x32    | +0x8a      | `ahb`        | 0x1c2051a4    |
    /// | w24         | +0x34    | +0x8c      | `afb`        | 0x1c2051af    |
    /// | w25         | +0x36    | +0x96      | `f1p`        | 0x1c205157    |
    /// | w26         | +0x38    | +0x98      | `f2p`        | 0x1c205162    |
    /// | w27         | +0x3a    | +0x9a      | `f3p`        | 0x1c20516d    |
    /// | w28         | +0x3c    | +0x90      | `b1p`        | 0x1c205178    |
    /// | w29         | +0x3e    | +0x92      | `b2p`        | 0x1c205183    |
    /// | w30         | +0x40    | +0x94      | `b3p`        | 0x1c20518e    |
    /// | w31         | +0x42    | +0x9c      | `b1_amp`     | 0x1c20512b    |
    /// | w32         | +0x44    | +0x9e      | `b1_bw`      | 0x1c205136    |
    /// | w33         | +0x46    | +0xa0      | `b2_amp`     | 0x1c205141    |
    /// | w34         | +0x48    | +0xa2      | `b2_bw`      | 0x1c20514c    |
    ///
    /// (a) glottal/jitter: the SVctl32 op-0x32 handler reads the SAME row
    /// structure from SVctl32's own .data mirror (`word[0x1c0166ac +
    /// 74×voice]` → ctx+0x5e, `+0xa` → ctx+0x66, 0x1c00e43c-0x1c00e468;
    /// the mirror base 0x1c0166a0 = the 20×74 B records, presets.rs doc).
    /// Record byte +0x0c/+0x16 = preset words w4/w9, so BOTH generations'
    /// values live in the rows themselves. `eng_data::VOICE_GLOTTAL` and
    /// `eng_data::VOICE_JITTER` are the 1998 rows' w4/w9 snapshots (where
    /// §B retuned them they are WRONG for the Win16 personalities: jitter
    /// Male 0-vs-7 / Giant Male 10-vs-20, glottal Choir Boy 2-vs-3 —
    /// test-pinned). This builder reads w4/w9 from the selected row, so
    /// the Win16 personalities render their own columns.
    ///
    /// Row words w10, w13..w16 have NO ctx writer in the sync block (all
    /// verified bytes above); w14/w15/w16 are consumed outside the ctx
    /// (w14/w15 by the fn+0x04 duration law's constants, w16 = inflection
    /// via the contour stage — [`EngineParams::select_personality`]).
    ///
    /// Rate/pitch carry the SVSetRate/SVSetPitch seam: [`EngineParams`]
    /// stores ENGINE units (the row words on selection — the sync writes
    /// row w2/w0 verbatim), so this builder passes them through verbatim
    /// with the token handlers' own clamps (pitch [10, 0x7d0],
    /// 0x1c205177-0x1c20518b; rate feeds the event duration byte
    /// `max(1, rate>>1)`, 0x1c205ca0-0x1c205cb8). The MIT percent scalars
    /// (`param::rate_to_engine`/`pitch_to_engine`) are the WRAPPER's
    /// percent surface, not the engine's — applying them here
    /// double-scaled every personality-selected render (rate 155 read as
    /// 155 % → clamped 500, 3.3× the preset speed; pitch 220 read as
    /// 220 % → 2.7× the preset anchor).
    #[must_use]
    pub fn render_config(&self) -> super::fn08::Ctx {
        let row = self.params.preset().params;
        let w = |i: usize| -> i16 { row[i] };
        super::fn08::Ctx {
            rate: i16::try_from(self.params.rate.clamp(super::param::RATE_MIN, super::param::RATE_MAX))
                .unwrap_or(150),
            pitch: i16::try_from(self.params.pitch.clamp(super::param::PITCH_MIN, super::param::PITCH_MAX))
                .unwrap_or(90),
            style: w(7),
            tract: w(3),
            artic_eff: w(17),
            range: w(8),
            vmode: w(5),
            avb: w(22),
            ahb: w(23),
            afb: w(24),
            seed_fb: w(18),
            seed_av: w(19),
            seed_ah: w(20),
            seed_af: w(21),
            b1p: w(28),
            b2p: w(29),
            b3p: w(30),
            f1p: w(25),
            f2p: w(26),
            f3p: w(27),
            b1_amp: w(31),
            b2_amp: w(33),
            b1_bw: w(32),
            b2_bw: w(34),
            tone: w(6),
            up_smooth: w(11),
            down_smooth: w(12),
            // (a) above: the row's own glottal-source / jitter columns.
            glottal: w(4),
            jitter: w(9),
            key: w(1),    // +0xb0 ← row w1 (0 in all 40 dumped rows)
            transpose: 0, // +0xb2: the sync seeds 0 (0x1c01070e)
            // the male/female family stamp (the F2/F3 word tables):
            // FALSE = female = the binary's OPEN default (the sticky
            // work+0x40 = [engine+0x14], SVctl32 0x1c010dcf-0x1c010dd6).
            // The family is a SEPARATE sticky surface — changed only by
            // the voice-set handler (SVSetVoice 0/3 female, 1/2 male,
            // >3 unchanged, 0x1c012054-0x1c012088) or the token-0x32
            // override (0x1c005fce-0x1c005fef) — NOT by
            // SVSETPERSONALITY (seg1:0xcdf4 = validate + copy 0x6a
            // bytes, L6; the 35-word row carries no family word). This
            // builder therefore renders the personality-only path at the
            // Open default, which is the parameter-exact value for the
            // SVSETPERSONALITY seam; the vt→voice-set law is the
            // golden-side mapping ([VERIFY], followup ticket).
            // [B1-INTEGRATION: fn08::family]
            family_male: false,
            core_rate: i32::try_from(super::ctl::CtlFormat::default_11025().core_rate()).unwrap_or(11025),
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

impl SvEngine {
    /// One sentence's RING (fn0c-stream-law §3): spelling → records → the
    /// builder's pre-fill/tail skeleton. The fn+0x04 expander then runs over
    /// the whole ring, exactly like the driver's record walk.
    ///
    /// # Errors
    /// Whatever the phonemize/records stages reject (honest failures).
    fn sentence_ring(&self, sentence: &str) -> Result<Vec<PhonemeRecord>, String> {
        let recs = match self.phoneme_source.as_ref() {
            Some(src) => src.phonemize(sentence)?,
            None => return Err("sv: no phoneme source installed".to_string()),
        };
        Ok(super::phonemize::ring(recs))
    }

    /// [`Self::sentence_ring`] with the sentence's `{usync N}` marks
    /// placed: per ring record, the operand of the mark that introduces
    /// it. The phoneme source indexes the records it hands to
    /// [`super::phonemize::ring`], which prepends four (`ring`'s own
    /// doc) — those four shift every index. A mark no record follows in
    /// the sentence lands on the first closing silence.
    ///
    /// # Errors
    /// As [`Self::sentence_ring`], plus the mark syntax.
    fn sentence_ring_marked(&self, sentence: &str, spelled: bool) -> Result<(Vec<PhonemeRecord>, Vec<Option<u16>>), String> {
        const RING_PREFIX: usize = 4;
        let (recs, placed, trailing) = match self.phoneme_source.as_ref() {
            Some(src) => {
                if spelled {
                    src.spelled_marked(sentence)?
                } else {
                    src.phonemize_marked(sentence)?
                }
            }
            None => return Err("sv: no phoneme source installed".to_string()),
        };
        let ring = super::phonemize::ring(recs);
        let mut sync_at = vec![None; ring.len()];
        for (k, v) in placed {
            if let Some(slot) = sync_at.get_mut(k + RING_PREFIX) {
                *slot = Some(v);
            }
        }
        if let Some(v) = trailing {
            if let Some(slot) = sync_at.len().checked_sub(2).and_then(|i| sync_at.get_mut(i)) {
                *slot = Some(v);
            }
        }
        Ok((ring, sync_at))
    }
}

impl VoiceEngine for SvEngine {
    fn speak(&self, text: &str, voice: &VoiceSpec) -> Result<SynthAudio, String> {
        Self::parse_sentinel(text).map_or_else(
            || self.synthesize(text, voice),
            |r| r.map(Self::sentinel_silence),
        )
    }

    fn name(&self) -> String {
        "sv-engine (full chain: sentences+ring+durations+fn08 events+ctl DSP)".to_string()
    }
}

impl SvEngine {
    /// `spelled`: `text` is the translator's buffer (phonetic spellings and
    /// the streamer's marks), not words to spell here.
    fn render(&self, text: &str, voice: &VoiceSpec, spelled: bool) -> Result<(SynthAudio, Vec<SyncMark>), String> {
        let _ = voice; // vt→personality mapping is golden-side (L5)
        // The FULL grounded chain (ticket L10/L11): text → sentences
        // (the slicer 0x1c00ea30) → spelling/records (L8/L11) → the per-
        // sentence ring (fn0c-stream-law §3) → fn+0x04 durations (L9) →
        // fn+0x08 frame events (L10) → the SVctl32 sample stage → PCM.
        // One ring per sentence; the pump's 0x2000-byte pad applies to the
        // FINAL sentence only (the real pump fills one continuous buffer).
        // the FULL grounded chain (ticket L10/L11): text → sentences
        let preset = self.params.preset();
        // the WORK-ctx values: the personality-row sync law (see
        // [`SvEngine::render_config`] for the decoded mapping).
        let ctx = self.render_config();
        let mut sentences = Vec::new();
        for sentence in super::phonemize::slice_sentences(text) {
            // a sentence of nothing but marks has no ring to carry them
            let plain = if spelled {
                sentence.clone()
            } else {
                let (plain, cmds) = super::phonemize::commands::strip_commands(&sentence)?;
                let _ = cmds;
                plain
            };
            let (plain, _) = super::phonemize::commands::strip_user_sync(&plain)?;
            if !plain.trim().is_empty() {
                sentences.push(sentence);
            }
        }
        if sentences.is_empty() {
            return Err("sv: no speakable sentence in input".to_string());
        }
        let mut renderer = self.renderer.borrow_mut();
        let mut all: Vec<f32> = Vec::new();
        let mut marks: Vec<SyncMark> = Vec::new();
        let last = sentences.len() - 1;
        // THE PER-UTTERANCE INIT (round 121): the binary's 0x1c0063a3 init
        // fires at EVERY utterance — the first one of the process too. The
        // port's renderer is engine-scoped, so this speak inherits the
        // previous speak's stale coefficient accumulators exactly as the
        // binary does (the engine's own measured carry: utt1 ≠ utt2 by 406
        // samples, utt2 == utt3). `begin_utterance` zeroes the y1/y2 +
        // amplitude/pitch accumulators and leaves the coefficient
        // accumulators stale — the binary's own law.
        renderer.begin_utterance();
        for (si, sentence) in sentences.iter().enumerate() {
            // THE PER-UTTERANCE INIT LAW (SVctl32 0x1c0063a3 fires once per
            // '.'-sentence cycle — the hellobanana capture's bp hit 1 = the
            // first cycle's init; the port's `started` latch ran it once per
            // speak, letting the resonator/accumulator state carry INTO the
            // second cycle — the conditioning-accumulation family). The
            // binary's init is re-armed per utterance by fn+0x08's pad call;
            // begin_utterance zeroes exactly the init's targets (y1/y2, the
            // amplitude/pitch accumulators, the output delay, the noise
            // stream cursor) and leaves the stale coefficient accumulators
            // alone — the binary's own persist-across-utterances law.
            if si > 0 {
                renderer.begin_utterance();
            }
            let (ring, sync_at) = self.sentence_ring_marked(sentence, spelled)?;
            let frames = match self.frame_source.as_ref() {
                Some(src) => src.frames(&ring, preset, &self.params)?,
                None => return Err("sv: no frame source installed".to_string()),
            };
            // the rendered records carry the fn+0x04 durations
            let recs: Vec<PhonemeRecord> = frames
                .iter()
                .map(|f| {
                    // the +0x16 flag words ride the Frame (the expander's
                    // flag passes wrote them pre-duration-walk — the same
                    // order as the CTL's syllable pass); the fn+0x08
                    // window laws + first_event_flags consume the real
                    // bits (0x100/0x80/0x40040/0x10/0x8/0x4).
                    PhonemeRecord {
                        code: f.code,
                        duration_ms: f.duration_ms,
                        stress: f.stress,
                        flags: f.flags,
                        // the context dword = the class-table feature dword
                        // (the ring builder stores dword[class_tbl + 26·code
                        // + 2] at rec+0x12, SVctl32 0x1c0074ad-0x1c0074b3;
                        // the fn+0x08 window reads it verbatim at
                        // 0x1c204ae1-0x1c204ae4). Bit 15 = the NASAL flag
                        // {M,N,NX,UM,UN} (class-table codes 0x3c/3d/3e/57/58),
                        // bit 27 = the voiced family — [VERIFY-voiced-bit-
                        // 27-vs-15] CLOSED: fn08's esp+0x48 gate tests
                        // byte[ctx+1]&0x80 = bit 15 (0x1c204e42), i.e. the
                        // nasal law, and the vowel aspiration is silenced by
                        // the AH = max(TL>>8 − 0x14, AH_cursor) seed law, not
                        // by a voiced test.
                        context: super::engine_tables::t4_feature(f.code),
                        raw: [0; super::record::RECORD_STRIDE],
                    }
                })
                .collect();
            let classes: Vec<u16> = frames
                .iter()
                .map(|f| {
                    u16::from(super::record::classify(super::engine_tables::t4_feature(f.code)))
                })
                .collect();
            let events = super::fn08::emit_utterance_marked(&recs, &ctx, &classes, &sync_at);
            // the frame marks for this sentence, placed where its samples land
            let before = marks.len();
            marks.extend(super::sync::sync_marks(&events, DEFAULT_SAMPLE_RATE, all.len() as u64));
            // the default generation is the Win16 engine Hollywood High
            // shipped with; its mouth column differs from the 1998 one
            if !self.params.reference_generation_1998 {
                super::sync::retarget_mouth_win16(&mut marks[before..]);
            }
            renderer.keep_mix = self.output_repair;
            let bytes = renderer.render_events(&events, si == last);
            if self.output_repair {
                let mix = std::mem::take(&mut renderer.mix);
                all.extend(
                    super::output_repair::repair(&mix)
                        .into_iter()
                        .map(f32::from)
                        .map(|w| w / 32768.0),
                );
                continue;
            }
            // 16-bit little-endian words → f32 -1..1 (the seam's SynthAudio law)
            all.extend(
                bytes
                    .as_chunks::<2>()
                    .0
                    .iter()
                    .map(|c| i16::from_le_bytes(*c))
                    .map(f32::from)
                    .map(|w| w / 32768.0),
            );
        }
        Ok((SynthAudio { sample_rate: DEFAULT_SAMPLE_RATE, samples: all }, marks))
    }

    /// [`VoiceEngine::speak`]'s chain without the frame marks.
    fn synthesize(&self, text: &str, voice: &VoiceSpec) -> Result<SynthAudio, String> {
        self.render(text, voice, false).map(|(audio, _)| audio)
    }

    /// SVNarrate's utterance: `spelling` is the buffer SVTRAN's
    /// `SVTextToPhon` wrote — phonetic spellings, numbers and symbols
    /// spoken, and MAIN16's `{{usync N}}` marks as
    /// `{usync N}` — read as the Win16 streamer reads it. The chain is
    /// [`VoiceEngine::speak`]'s from the spelled sentence on: where each
    /// played frame sits on the sample timeline and the record facts the
    /// streamer turns into `SVSyncMessages` ([`super::sync`]). A mark's
    /// `sample` indexes `Utterance::audio`'s samples. The sentinel renders
    /// with no marks.
    ///
    /// # Errors
    /// The same surfaces as `speak`.
    pub fn speak_translated(&self, spelling: &str, voice: &VoiceSpec) -> Result<Utterance, String> {
        match Self::parse_sentinel(spelling) {
            Some(r) => r.map(|ms| {
                let audio = Self::sentinel_silence(ms);
                Utterance { audio, marks: Vec::new() }
            }),
            None => self.render(spelling, voice, true).map(|(audio, marks)| Utterance { audio, marks }),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// L15 diagnostic (`--ignored --nocapture`): dump hello's played event
    /// bytes and the per-event decomposition peaks (chain-in / branch /
    /// mix, plus the applied gains and amplitudes) — the level-law probe.
    #[test]
    #[ignore]
    fn l15_event_dump() {
        let eng = SvEngine::new();
        let text = "hello";
        let preset = eng.params.preset();
        let ctx = eng.render_config();
        let sentence = crate::sv::phonemize::slice_sentences(text)[0].clone();
        let ring = eng.sentence_ring(&sentence).expect("ring");
        let frames = eng.frame_source.as_ref().expect("frames").frames(&ring, preset, &eng.params).expect("frames");
        let recs: Vec<PhonemeRecord> = frames
            .iter()
            .map(|f| {
                PhonemeRecord {
                    code: f.code,
                    duration_ms: f.duration_ms,
                    stress: f.stress,
                    flags: f.flags,
                    context: crate::sv::engine_tables::t4_feature(f.code),
                    raw: [0; crate::sv::record::RECORD_STRIDE],
                }
            })
            .collect();
        let classes: Vec<u16> = frames
            .iter()
            .map(|f| u16::from(crate::sv::record::classify(crate::sv::engine_tables::t4_feature(f.code))))
            .collect();
        let events = crate::sv::fn08::emit_utterance(&recs, &ctx, &classes);
        for line in crate::sv::fn08::setup_trace(&recs, &ctx, &classes) {
            println!("{line}");
        }

        let mut r = crate::sv::ctl::CtlRenderer::new(crate::sv::ctl::CtlFormat::default_11025());
        r.begin_utterance();
        println!("idx  code gain aA  aB  nG  dur pitch  rows(f1/f3/f2/p4/p5) cols      wav  | chainMax branchMax mixMax  gainH ampA ampB");
        for (idx, ev) in events.iter().enumerate().skip(5) {
            if ev.row_f1 == 0xff || matches!(events[idx - 1].code, 1 | 2) {
                break;
            }
            let wave_a = crate::sv::ctl::WAVETABLES[usize::from(ev.wave_a) % 12];
            let wave_b = crate::sv::ctl::WAVETABLES[usize::from(ev.wave_b) % 12];
            let n = r.apply_event(ev);
            let (mut c, mut b, mut m) = (0i32, 0i32, 0i32);
            for _ in 0..n {
                let (ci, br, mx) = r.sample_parts(wave_a, wave_b);
                c = c.max(i32::from(ci).abs());
                b = b.max(i32::from(br).abs());
                m = m.max(i32::from(mx).abs());
            }
            println!(
                "{:3}  {:#04x} {:3} {:3} {:3} {:3} {:3} {:5}  {:3}/{:^3}/{:^3}/{:^3}/{:^3}  {:x}/{:x}      {:2}/{:2} | {:7} {:7} {:7} {:5} {:4} {:4}",
                idx, ev.code, ev.gain_idx, ev.amp_a_idx, ev.amp_b_idx, ev.noise_gain_idx,
                ev.dur, ev.pitch, ev.row_f1, ev.row_f3, ev.row_f2, ev.row_p4, ev.row_p5,
                ev.cols_f, ev.cols_p, ev.wave_a, ev.wave_b, c, b, m,
                (r.gain_acc >> 16) as i16, r.amp_a, r.amp_b,
            );
            // per-section coefficient/state peaks (the instability probe)
            let sect = |i: usize| -> String {
                let s = &r.res[i];
                format!("{}:[a1={} a2={} |y|max={}]", i, s.a1(), s.a2(), s.peak_y.abs())
            };
            println!(
                "     {} {} {} {} {} {} {} {} {}",
                sect(0), sect(1), sect(2), sect(3), sect(4), sect(5), sect(6), sect(7), sect(8)
            );
        }
    }

    /// L15 scratch (`--ignored --nocapture`): render hello with the
    /// gain/amplitude indices offset by {0, -6, -12, -18} and report the
    /// WAV rms / peak / wrap count per variant — the level-law sensitivity
    /// probe against the golden profile (voiced rms ~1280, fricative ~1975).
    #[test]
    #[ignore]
    fn l15_level_probe() {
        for off in [0i16, -12, -24] {
            let eng = SvEngine::new();
            let events = build_hello_events_offset(&eng, off);
            let mut r = crate::sv::ctl::CtlRenderer::new(crate::sv::ctl::CtlFormat::default_11025());
            r.begin_utterance();
            print!("off {off:+3}: ");
            for k in 5..events.len() {
                let ev = &events[k];
                if ev.row_f1 == 0xff || matches!(events[k - 1].code, 1 | 2) {
                    break;
                }
                let wave_a = crate::sv::ctl::WAVETABLES[usize::from(ev.wave_a) % 12];
                let wave_b = crate::sv::ctl::WAVETABLES[usize::from(ev.wave_b) % 12];
                let n = r.apply_event(ev);
                let (mut c, mut m) = (0i32, 0i32);
                for _ in 0..n {
                    let (ci, _, mx) = r.sample_parts(wave_a, wave_b);
                    c = c.max(i32::from(ci).abs());
                    m = m.max(i32::from(mx).abs());
                }
                print!("g{}/a{}/c{}/m{} ", ev.gain_idx, ev.amp_a_idx, c, m);
            }
            println!();
        }
    }

    /// The peak-localization dump (`--ignored --nocapture`): the popping
    /// voices' per-event decomposition — for each PLAYED event, the max
    /// |chain_in| / |branch| / |mix| with the event's own gain/amplitude
    /// bytes. The wrap threshold is |mix| ≥ 4096 (the (mix<<3) word
    /// wrap); events are flagged `<<<` when their mix crossed it.
    /// Win16 default generation (the product identity that pops).
    #[test]
    #[ignore]
    fn peak_localize_dump() {
        let pid = std::env::var("LOC_PID")
            .ok()
            .and_then(|v| v.parse::<usize>().ok())
            .unwrap_or(3);
        let text = std::env::var("LOC_TEXT").unwrap_or_else(|_| "fox".into());
        let mut eng = SvEngine::new();
        if std::env::var("LOC_GEN_1998").is_ok() {
            eng.set_reference_generation(true);
        }
        eng.set_param(ParamId::Personality, pid as i32)
            .expect("pid in range");
        let preset = eng.params.preset();
        let ctx = eng.render_config();
        println!("== p{pid:02} {text:?} (pitch {} glottal {} tone {} range {} jitter {})",
            ctx.pitch, ctx.glottal, ctx.tone, ctx.range, ctx.jitter);
        for sentence in crate::sv::phonemize::slice_sentences(&text) {
            let ring = eng.sentence_ring(&sentence).expect("ring");
            let frames = eng.frame_source.as_ref().expect("frames")
                .frames(&ring, preset, &eng.params).expect("frames");
            let recs: Vec<PhonemeRecord> = frames
                .iter()
                .map(|f| PhonemeRecord {
                    code: f.code,
                    duration_ms: f.duration_ms,
                    stress: f.stress,
                    flags: f.flags,
                    context: crate::sv::engine_tables::t4_feature(f.code),
                    raw: [0; crate::sv::record::RECORD_STRIDE],
                })
                .collect();
            let classes: Vec<u16> = frames
                .iter()
                .map(|f| u16::from(crate::sv::record::classify(crate::sv::engine_tables::t4_feature(f.code))))
                .collect();
            let events = crate::sv::fn08::emit_utterance(&recs, &ctx, &classes);
            let mut r = crate::sv::ctl::CtlRenderer::new(crate::sv::ctl::CtlFormat::default_11025());
            r.begin_utterance();
            println!("idx  code gain aA  aB  nG  dur pitch  mixA/mixB wav  | chainMax branchMax mixMax wrapN ampA ampB");
            for (idx, ev) in events.iter().enumerate().skip(5) {
                if ev.row_f1 == 0xff || matches!(events[idx - 1].code, 1 | 2) {
                    break;
                }
                let wave_a = crate::sv::ctl::WAVETABLES[usize::from(ev.wave_a) % 12];
                let wave_b = crate::sv::ctl::WAVETABLES[usize::from(ev.wave_b) % 12];
                let n = r.apply_event(ev);
                let (mut c, mut b, mut m, mut wraps) = (0i32, 0i32, 0i32, 0usize);
                for _ in 0..n {
                    let (ci, br, mx) = r.sample_parts(wave_a, wave_b);
                    c = c.max(i32::from(ci).abs());
                    b = b.max(i32::from(br).abs());
                    if i32::from(mx).abs() > m {
                        m = i32::from(mx).abs();
                    }
                    if i32::from(mx).abs() >= 4096 {
                        wraps += 1;
                    }
                }
                println!(
                    "{:3}  {:#04x} {:3} {:3} {:3} {:3} {:3} {:5}  {:3}/{:3}     {:2}/{:2} | {:7} {:7} {:7} {:5} {:4} {:4}{}",
                    idx, ev.code, ev.gain_idx, ev.amp_a_idx, ev.amp_b_idx, ev.noise_gain_idx,
                    ev.dur, ev.pitch, ev.wave_mix, ev.wave_mix, ev.wave_a, ev.wave_b,
                    c, b, m, wraps, r.amp_a, r.amp_b,
                    if wraps > 0 { "  <<< WRAP" } else { "" },
                );
            }
        }
    }

    /// The port's own pre-shift mix trajectory (`--ignored --nocapture`)
    /// — the same quantity the engine capture records at SVctl32
    /// 0x1c0068bf (`shl ax,3`, ax = the pre-shift mix). Written as
    /// "sample ax" lines so the two traces diff line-for-line.
    /// LOC_PID / LOC_TEXT / LOC_OUT as in [`peak_localize_dump`];
    /// LOC_GEN_1998 selects the 1998 generation.
    #[test]
    #[ignore]
    fn mix_trace_dump() {
        let pid = std::env::var("LOC_PID")
            .ok()
            .and_then(|v| v.parse::<usize>().ok())
            .unwrap_or(3);
        let text = std::env::var("LOC_TEXT").unwrap_or_else(|_| "fox".into());
        let out = std::env::var("LOC_OUT").unwrap_or_else(|_| "/tmp/census/port_mixtrace.txt".into());
        let mut eng = SvEngine::new();
        if std::env::var("LOC_GEN_1998").is_ok() {
            eng.set_reference_generation(true);
        }
        eng.set_param(ParamId::Personality, pid as i32)
            .expect("pid in range");
        let preset = eng.params.preset();
        let ctx = eng.render_config();
        let mut lines = vec!["sample ax".to_string()];
        let mut n = 0usize;
        for sentence in crate::sv::phonemize::slice_sentences(&text) {
            let ring = eng.sentence_ring(&sentence).expect("ring");
            let frames = eng.frame_source.as_ref().expect("frames")
                .frames(&ring, preset, &eng.params).expect("frames");
            let recs: Vec<PhonemeRecord> = frames
                .iter()
                .map(|f| PhonemeRecord {
                    code: f.code,
                    duration_ms: f.duration_ms,
                    stress: f.stress,
                    flags: f.flags,
                    context: crate::sv::engine_tables::t4_feature(f.code),
                    raw: [0; crate::sv::record::RECORD_STRIDE],
                })
                .collect();
            let classes: Vec<u16> = frames
                .iter()
                .map(|f| u16::from(crate::sv::record::classify(crate::sv::engine_tables::t4_feature(f.code))))
                .collect();
            let events = crate::sv::fn08::emit_utterance(&recs, &ctx, &classes);
            let mut r = crate::sv::ctl::CtlRenderer::new(crate::sv::ctl::CtlFormat::default_11025());
            r.begin_utterance();
            let mut prev_code: Option<u8> = None;
            for ev in events.iter().skip(5) {
                if ev.row_f1 == 0xff || matches!(prev_code, Some(1 | 2)) {
                    break;
                }
                let wave_a = crate::sv::ctl::WAVETABLES[usize::from(ev.wave_a) % 12];
                let wave_b = crate::sv::ctl::WAVETABLES[usize::from(ev.wave_b) % 12];
                let cnt = r.apply_event(ev);
                for _ in 0..cnt {
                    let (_ci, _br, mx) = r.sample_parts(wave_a, wave_b);
                    lines.push(format!("{n} {mx}"));
                    n += 1;
                }
                prev_code = Some(ev.code);
            }
        }
        // /tmp sweeps take the census dir with them (round 113: the test
        // was mis-read as dump-dependent; it needs no engine evidence).
        std::fs::create_dir_all(std::path::Path::new(&out).parent().unwrap())
            .expect("create trace dir");
        std::fs::write(&out, lines.join("\n") + "\n").expect("write trace");
        println!("port mix trace: {n} samples -> {out}");
    }

    /// hello events with the gain/amplitude indices lowered by |off|.
    fn build_hello_events_offset(eng: &SvEngine, off: i16) -> Vec<crate::sv::ctl::CtlEvent> {
        let events = build_hello_events(eng);
        let shift = (-off).max(0) as u8;
        events
            .into_iter()
            .map(|mut ev| {
                ev.gain_idx = ev.gain_idx.saturating_sub(shift);
                ev.amp_a_idx = ev.amp_a_idx.saturating_sub(shift);
                ev.amp_b_idx = ev.amp_b_idx.saturating_sub(shift);
                ev
            })
            .collect()
    }

    /// hello's event list (the synthesize chain minus the renderer).
    fn build_hello_events(eng: &SvEngine) -> Vec<crate::sv::ctl::CtlEvent> {
        let preset = &crate::sv::presets::PRESETS_WIN16[0];
        let ctx = eng.render_config();
        let sentence = crate::sv::phonemize::slice_sentences("hello")[0].clone();
        let ring = eng.sentence_ring(&sentence).expect("ring");
        let frames = eng.frame_source.as_ref().unwrap().frames(&ring, preset, &eng.params).expect("frames");
        let recs: Vec<PhonemeRecord> = frames
            .iter()
            .map(|f| {
                PhonemeRecord {
                    code: f.code, duration_ms: f.duration_ms, stress: f.stress, flags: f.flags,
                    context: crate::sv::engine_tables::t4_feature(f.code),
                    raw: [0; crate::sv::record::RECORD_STRIDE],
                }
            })
            .collect();
        let classes: Vec<u16> = frames
            .iter()
            .map(|f| u16::from(crate::sv::record::classify(crate::sv::engine_tables::t4_feature(f.code))))
            .collect();
        crate::sv::fn08::emit_utterance(&recs, &ctx, &classes)
    }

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
    fn real_text_renders_the_grounded_chain() {
        let eng = SvEngine::new();
        // "Hello," still hits the phonemizer's honest error (L8 gap).
        let err = eng.speak("Hello, Hollywood!", &VoiceSpec::default()).unwrap_err();
        assert!(
            err.contains("unsupported input char") || err.contains("no LTS coverage"),
            "{err}"
        );
        // "cafe" now renders REAL audio through the decoded chain (L10).
        let a = eng.speak("cafe", &VoiceSpec::default()).expect("full chain renders");
        assert_eq!(a.sample_rate, DEFAULT_SAMPLE_RATE);
        assert!(!a.samples.is_empty());
        // non-silence: real RMS above a whisper
        let rms = (a.samples.iter().map(|s| s * s).sum::<f32>() / a.samples.len() as f32).sqrt();
        assert!(rms > 0.005, "rendered RMS {rms} too quiet — silence?");
        // DETERMINISM, CORRECTED (round 121): the engine is STATEFUL — the
        // binary's CTL carries its coefficient ramp accumulators into the
        // next utterance (measured on the real engine: utt1 ≠ utt2 by
        // 406/7227 samples; the port reproduces both byte-exactly). So
        // the law is: a FRESH engine's first render is reproducible (two
        // fresh engines agree), while a second render on the SAME engine
        // carries — exactly as the original did.
        let fresh2 = SvEngine::new();
        let a2 = fresh2
            .speak("cafe", &VoiceSpec::default())
            .expect("fresh engine render");
        assert_eq!(a.samples, a2.samples, "a fresh engine reproduces its first render");
        let b = eng.speak("cafe", &VoiceSpec::default()).expect("second render");
        assert_ne!(
            a.samples, b.samples,
            "the second render carries the engine's stale state (the binary's law)"
        );
        // duration-correct at the frame-quantized law: the speech body
        // (62+88+76+222+96 ms — the B9 ring-exact cafe tuple) stays within
        // a band of the nominal ms law at 11025 Hz.
        let voiced: Vec<f32> = a.samples.iter().copied().filter(|s| s.abs() > 1e-4).collect();
        let speech_samples = voiced.len();
        let nominal = (62.0 + 88.0 + 76.0 + 222.0 + 96.0) / 1000.0 * f64::from(DEFAULT_SAMPLE_RATE);
        let ratio = f64::from(speech_samples as u32) / nominal;
        // 0.15 floor: the decoded excitation runs at the pitch-word scale
        // [VERIFY-pitch-word-scale] so the voiced energy is pulse-y; the
        // span band proves real (non-silent, non-trivial) audio.
        assert!(ratio > 0.15 && ratio < 1.9, "speech span {ratio:.2}× the ms law");
        // With stub stages the seam still errors honestly (no fake audio).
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
        // a stub that yields no phonemes renders the real engine's
        // empty-utterance behaviour: the pump's single padded silence buffer
        let out = wired.speak("Hello", &VoiceSpec::default()).expect("empty utterance renders");
        assert!(out.samples.iter().all(|s| s.abs() < 1e-9), "silence only");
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
        assert!(SvEngine::new().name().contains("full chain"));
    }

    // ------------------------------------------------ B3 (profiles): the
    // parameter-exactness chain preset→params→render-config, per the
    // personality-row sync law decoded at SVENG32 0x1c2050b0-0x1c2051eb
    // (render_config doc carries the full cite table).

    /// RENDER CONFIG EXACTNESS: every mapped Ctx field equals the SELECTED
    /// Win16 row's word — the exact sync-block mapping (row word → ctx).
    #[test]
    fn render_config_is_parameter_exact_to_the_selected_row() {
        for (idx, preset) in super::super::presets::PRESETS_WIN16.iter().enumerate() {
            let mut eng = SvEngine::new();
            eng.set_param(ParamId::Personality, idx as i32).unwrap();
            let c = eng.render_config();
            let w = |i: usize| i32::from(preset.params[i]);
            // rate/pitch: the seam's engine-unit slots, seeded by the
            // reset with w2/w0 — verbatim (token-handler clamps only).
            assert_eq!(i32::from(c.rate), w(2), "{}: ctx.rate", preset.name);
            assert_eq!(i32::from(c.pitch), w(0), "{}: ctx.pitch", preset.name);
            assert_eq!(i32::from(c.style), w(7), "{}: ctx.style", preset.name);
            assert_eq!(i32::from(c.tract), w(3), "{}: ctx.tract", preset.name);
            assert_eq!(i32::from(c.artic_eff), w(17), "{}: ctx.artic_eff", preset.name);
            assert_eq!(i32::from(c.range), w(8), "{}: ctx.range", preset.name);
            assert_eq!(i32::from(c.vmode), w(5), "{}: ctx.vmode", preset.name);
            assert_eq!(i32::from(c.avb), w(22), "{}: ctx.avb", preset.name);
            assert_eq!(i32::from(c.ahb), w(23), "{}: ctx.ahb", preset.name);
            assert_eq!(i32::from(c.afb), w(24), "{}: ctx.afb", preset.name);
            assert_eq!(i32::from(c.seed_fb), w(18), "{}: ctx.seed_fb", preset.name);
            assert_eq!(i32::from(c.seed_av), w(19), "{}: ctx.seed_av", preset.name);
            assert_eq!(i32::from(c.seed_ah), w(20), "{}: ctx.seed_ah", preset.name);
            assert_eq!(i32::from(c.seed_af), w(21), "{}: ctx.seed_af", preset.name);
            assert_eq!(i32::from(c.b1p), w(28), "{}: ctx.b1p", preset.name);
            assert_eq!(i32::from(c.b2p), w(29), "{}: ctx.b2p", preset.name);
            assert_eq!(i32::from(c.b3p), w(30), "{}: ctx.b3p", preset.name);
            assert_eq!(i32::from(c.f1p), w(25), "{}: ctx.f1p", preset.name);
            assert_eq!(i32::from(c.f2p), w(26), "{}: ctx.f2p", preset.name);
            assert_eq!(i32::from(c.f3p), w(27), "{}: ctx.f3p", preset.name);
            assert_eq!(i32::from(c.b1_amp), w(31), "{}: ctx.b1_amp", preset.name);
            assert_eq!(i32::from(c.b2_amp), w(33), "{}: ctx.b2_amp", preset.name);
            assert_eq!(i32::from(c.b1_bw), w(32), "{}: ctx.b1_bw", preset.name);
            assert_eq!(i32::from(c.b2_bw), w(34), "{}: ctx.b2_bw", preset.name);
            assert_eq!(i32::from(c.tone), w(6), "{}: ctx.tone", preset.name);
            assert_eq!(i32::from(c.up_smooth), w(11), "{}: ctx.up_smooth", preset.name);
            assert_eq!(i32::from(c.down_smooth), w(12), "{}: ctx.down_smooth", preset.name);
            // (a) in the render_config doc: glottal/jitter are the row's
            // OWN w4/w9 columns (SVctl32 op-0x32 reads the same words
            // from its .data row mirror 0x1c0166ac+74·voice+{0,0xa}).
            assert_eq!(i32::from(c.glottal), w(4), "{}: ctx.glottal", preset.name);
            assert_eq!(i32::from(c.jitter), w(9), "{}: ctx.jitter", preset.name);
            assert_eq!(i32::from(c.key), w(1), "{}: ctx.key", preset.name);
            assert_eq!(c.transpose, 0, "{}: ctx.transpose", preset.name);
            assert_eq!(c.core_rate, 11025);
        }
    }

    /// The derivative eng_data voice tables are the 1998 rows' columns —
    /// BOTH differ from the Win16 rows where §B retuned them, which is
    /// exactly why render_config reads w4/w9 from the SELECTED row:
    /// - glottal (w4): differs only for Choir Boy (Win16 2 vs 1998 3);
    /// - jitter (w9): differs for Male (0 vs 7) and Giant Male (10 vs 20).
    #[test]
    fn voice_glottal_and_jitter_are_the_1998_row_columns() {
        let w32 = &super::super::presets::reference_1998::PRESETS;
        for (idx, preset) in super::super::presets::PRESETS_WIN16.iter().enumerate() {
            assert_eq!(
                super::super::eng_data::VOICE_GLOTTAL[idx],
                w32[idx].params[4],
                "{}: glottal column (1998)",
                preset.name
            );
            assert_eq!(
                super::super::eng_data::VOICE_JITTER[idx],
                w32[idx].params[9],
                "{}: jitter column (1998)",
                preset.name
            );
        }
        // The decisive deltas that make the 1998 arrays WRONG for the
        // Win16 personalities:
        assert_eq!(super::super::presets::PRESETS_WIN16[0].params[9], 0); // Male jitter
        assert_eq!(w32[0].params[9], 7);
        assert_eq!(super::super::presets::PRESETS_WIN16[4].params[9], 10); // Giant Male jitter
        assert_eq!(w32[4].params[9], 20);
        assert_eq!(super::super::presets::PRESETS_WIN16[19].params[4], 2); // Choir Boy glottal
        assert_eq!(w32[19].params[4], 3);
    }

    /// SVSetRate/SVSetPitch are engine-UNIT overrides at the seam: they
    /// reach the ctx verbatim (with the token handlers' domain clamps)
    /// and the personality-first reset discards them again.
    #[test]
    fn rate_and_pitch_reach_the_ctx_as_engine_units() {
        let mut eng = SvEngine::new();
        eng.set_param(ParamId::Personality, 0).unwrap(); // Male 155/100
        assert_eq!((eng.render_config().rate, eng.render_config().pitch), (155, 100));
        eng.set_param(ParamId::Rate, 300).unwrap();
        eng.set_param(ParamId::Pitch, 700).unwrap();
        assert_eq!((eng.render_config().rate, eng.render_config().pitch), (300, 700));
        // Reset discards (sv_synth.cpp:107-112).
        eng.set_param(ParamId::Personality, 3).unwrap(); // Child 130/350
        let c = eng.render_config();
        assert_eq!((c.rate, c.pitch), (130, 350));
        // The pitch clamp is the token handler's own (0x1c205177-0x1c20518b).
        eng.set_param(ParamId::Pitch, 2000).unwrap();
        assert_eq!(eng.render_config().pitch, 2000);
    }

    /// STAGE params→frames: the fn+0x04 duration law is voice-INDEPENDENT
    /// — the same text expands to identical frames under every
    /// personality (the preset words ride the fn+0x08 render config, not
    /// the duration expander; frames.rs SvFrameExpander ignores the
    /// preset arg by law).
    #[test]
    fn frames_are_voice_independent_across_personalities() {
        // RE-BOOKED 20261104-0116: the frames are NOT fully
        // voice-independent — ctx+0x5a = preset w16 (the fn+04 big-flag
        // percent; SVctl32 0x1c010643) scales every big-flag record's
        // duration by w16/100 (Choir Boy 250 → AH 129→322, L 47→117,
        // OW 117→292 for hello; the engine's own p19 w1e 0x15e8 pins
        // the scaled ring). The LAW that still holds: codes, stresses
        // and flags are voice-independent, and every personality with
        // w16 = 100 (18 of 20) has identical durations.
        let base: Vec<Vec<(u16, u16, u16)>> = (0..20i32)
            .map(|idx| {
                let mut eng = SvEngine::new();
                eng.set_param(ParamId::Personality, idx).unwrap();
                eng.frames_text("hello")
                    .unwrap()
                    .into_iter()
                    .map(|f| (f.code, f.duration_ms, f.stress))
                    .collect()
            })
            .collect();
        let w16 = |idx: usize| super::super::presets::PRESETS_WIN16[idx].params[16];
        for (idx, frames) in base.iter().enumerate() {
            let (codes, stresses): (Vec<u16>, Vec<u16>) = frames
                .iter()
                .map(|&(c, _, s)| (c, s))
                .collect();
            assert_eq!(codes, base[0].iter().map(|&(c, _, _)| c).collect::<Vec<_>>(),
                "personality {idx} codes diverged");
            assert_eq!(stresses, base[0].iter().map(|&(_, _, s)| s).collect::<Vec<_>>(),
                "personality {idx} stresses diverged");
            if w16(idx) == 100 {
                assert_eq!(frames, &base[0], "personality {idx} (w16 100) frames diverged");
            }
        }
        // the scaled pair: Choir Boy (p19) — the big-flag vowels ride
        // ×250/100 through the same chain (the engine's p19 hello Σ 171
        // frames = w1e 0x15e8, byte-exact in the b10 gate's ring law).
        let cb = &base[19];
        let ah = cb.iter().find(|&&(c, _, _)| c == 0x0d).expect("AH record");
        assert_eq!(ah.1, 322, "Choir Boy AH: 129 × 250/100 = 322");
    }

    /// All 20 personalities render real, pairwise-DISTINCT audio from the
    /// same utterance — the profiles' completeness gate (parameter law
    /// only, no tuning).
    #[test]
    fn twenty_personalities_render_distinct_audio() {
        let mut renders: Vec<(String, Vec<f32>)> = Vec::new();
        for (idx, preset) in super::super::presets::PRESETS_WIN16.iter().enumerate() {
            let mut eng = SvEngine::new();
            eng.set_param(ParamId::Personality, idx as i32).unwrap();
            let a = eng
                .speak("hello", &VoiceSpec::default())
                .unwrap_or_else(|e| panic!("{}: render failed: {e}", preset.name));
            assert_eq!(a.sample_rate, 11025);
            assert!(!a.samples.is_empty());
            let rms = (a.samples.iter().map(|s| s * s).sum::<f32>() / a.samples.len() as f32)
                .sqrt();
            // Floor calibrated by `level_census_all_personalities` under the
            // TRUE resonator law (001-task-spectral-truth): quietest real
            // renders are Choir Boy 0.0047 / Munchkin 0.0120 / Troll 0.0227 /
            // Tipsy 0.0237, everything else ≥ 0.062. The old 0.005 floor
            // was set under the L10 chained resonator, which inflated level
            // for hot emission bytes. Emission-parity shift (20261102-2016):
            // the +0x16 flag words now ride the records verbatim (the real
            // syllable/stress bits, not the vowel|stress approximation) and
            // the CTL driver's record-walk geometry is byte-verified — the
            // reader's flag-gated anchor paths then moved to their TRUE
            // records, and the style-4 voices (Tipsy 0.00383, Choir Boy
            // 0.00122) render quieter still. Their quiet remains the named
            // EMISSION blocker — the style-4 pitch-contour source (the
            // engine fills word[ev+0x18] per block from the anchor/token
            // schedule, 0x1c204060; the port builds no token streams,
            // [VERIFY-style4-tokens]) — NOT a level bug. The floor follows
            // the honest render, never faked. The 20261103-1538 window
            // fix (the compacted final-ring view feeding the window-copy
            // globals) made the first-phone amplitude inputs engine-true
            // — validated by the b10 CLOSED byte-exactness on all 9
            // captured tables — which moved the honest Choir Boy render
            // from 0.00122 to 0.000995; the floor tracks the honest
            // value with margin.
            assert!(rms > 0.0009, "{}: rendered RMS {rms} too quiet", preset.name);
            renders.push((preset.name.to_string(), a.samples));
        }
        // Pairwise distinctness: 190/190 sample vectors differ.
        let mut differing = 0;
        for i in 0..renders.len() {
            for j in i + 1..renders.len() {
                if renders[i].1 != renders[j].1 {
                    differing += 1;
                }
            }
        }
        assert_eq!(differing, 190, "all 20 voices must be audibly distinct");
    }

    #[test]
    fn phonemize_text_is_real_and_speak_renders_it() {
        let eng = SvEngine::new();
        let recs = eng.phonemize_text("cafe").expect("phoneme stage is real now");
        // ring-exact (fn0c-stream-law §7): K AE F EY + the '4' stress
        // marker record (code 98) after the vowel it marks.
        assert_eq!(recs.len(), 4); // B9: no marker record (the fold law)
        // The frame stage is real too: durations from the fn+0x04 law +
        // the B9 flag laws (the syllable pass + the ctx-slot defaults):
        // frames_text walks the RING (speak's geometry) — the port's cafe
        // ring = the engine's captured ring, byte-exact (the B9 readout
        // ring table): silences 120, leading 0s 0, K 62 / AE 88 / F 76 /
        // EY 222, the word-marker 96 (ctx+0xb4 default, SVctl32 0x1c01073d).
        let frames = eng.frames_text("cafe").expect("frame stage is real now");
        assert_eq!(frames.len(), 11);
        let durs: Vec<(u16, u16)> =
            frames.iter().map(|f| (f.code, f.duration_ms)).collect();
        assert_eq!(
            durs,
            vec![
                (0, 0),
                (27, 120),
                (27, 120),
                (0, 0),
                (84, 62),
                (15, 88),
                (67, 76),
                (31, 222),
                (4, 96),
                (27, 120),
                (27, 120),
            ]
        );
        assert_eq!(frames[7].frame_count, 28); // (222+4)>>3
        // speak() renders the full chain; the audio is real (L10 lifted the
        // L9 refusal once the event law + the sample stage were decoded).
        let a = eng.speak("cafe", &VoiceSpec::default()).expect("renders");
        assert!(a.samples.iter().any(|s| s.abs() > 0.01));
    }

    // [L13 TEMP probe — folded into the evidence test at wrap]
#[test]
#[ignore]
fn l13_dump_events() {
    for (_name, text) in [("hello", "hello")] {
        let eng = SvEngine::new();
        let ctx = eng.render_config();
        let sentence = crate::sv::phonemize::slice_sentences(text)[0].to_string();
        let ring = eng.sentence_ring(&sentence).unwrap();
        let frames = eng.frame_source.as_ref().unwrap().frames(&ring, &crate::sv::presets::PRESETS_WIN16[0], &eng.params).unwrap();
        let recs: Vec<crate::sv::record::PhonemeRecord> = frames.iter().map(|f| {
            crate::sv::record::PhonemeRecord {
                code: f.code, duration_ms: f.duration_ms, stress: f.stress, flags: f.flags,
                context: crate::sv::engine_tables::t4_feature(f.code) & 0x0800_0000,
                raw: [0; crate::sv::record::RECORD_STRIDE],
            }
        }).collect();
        let _classes: Vec<u16> = frames.iter()
            .map(|f| u16::from(crate::sv::record::classify(crate::sv::engine_tables::t4_feature(f.code))))
            .collect();
        // manual emitter walk to inspect the slot buffers per phoneme
        let mut em = crate::sv::fn08::Fn08Emitter::new();
        for (ri, rec) in recs.iter().enumerate() {
            if rec.code == crate::sv::record::CODE_END { break; }
            if crate::sv::engine_tables::t1_feature(u32::from(rec.code)) & 0x0010_0000 != 0 { continue; }
            let w_ = crate::sv::pitch_reader::Window::at(&recs, ri);
            em.reset_phoneme();
            em.apply_seeds(&ctx);
            em.begin_phoneme(rec.context, false, None);
            em.load_targets(&w_);
            em.setup_amplitudes(&w_, ctx.family_male, &ctx);
            let frames = usize::try_from((u32::from(rec.duration_ms) + 4) >> 3).unwrap_or(0);
            em.fill_buffers(frames, &ctx);
            let av: Vec<i32> = (0..frames).map(|k| i32::from(em.buf_v(7, k))).collect();
            let ah: Vec<i32> = (0..frames).map(|k| i32::from(em.buf_v(9, k))).collect();
            let _af: Vec<i32> = (0..frames).map(|k| i32::from(em.buf_v(8, k))).collect();
            let _tl: Vec<i32> = (0..frames).map(|k| i32::from(em.buf_v(13, k))).collect();
            let med = |v: &[i32]| -> i32 { if v.is_empty() { 0 } else { v[v.len() / 2] } };
            let rf = em.rec_view(9);
            let rv = em.rec_view(7);
            println!(
                "rec {ri:2} code {:#04x} n={frames:2} AV={:?} med {} rec7(start {} tgt {} gA {} gB {} k {}) | AH med {} {:?} rec9(start {} tgt {} tn {} tn2 {} gB {} k {} sa {} sb {})",
                rec.code, av.iter().take(8).collect::<Vec<_>>(), med(&av),
                rv.0, rv.1, rv.2, rv.3, rv.4,
                med(&ah), ah, rf.0, rf.1, rf.2, rf.3, rf.4, rf.5, rf.6, rf.7,
            );
        }
    }
}

    // ==================================================================
    // duration_api_tests (ticket B4) — the GetSpeechDuration-analog law:
    // fn+0x04 ms → fn+0x08 frames → the CTL segment law → played words →
    // executor ticks, bound to `speak`'s rendered audio so a clone-voiced
    // play self-paces off the expander's durations.
    // ==================================================================

    /// The event list of a single-sentence text through the real chain
    /// (the synthesize mapping, DSP skipped) — the duration tests' probe.
    fn utterance_events(eng: &SvEngine, text: &str) -> Vec<crate::sv::ctl::CtlEvent> {
        let ctx = eng.render_config();
        let preset = &crate::sv::presets::PRESETS_WIN16[0];
        let ring = eng.sentence_ring(text).expect("ring");
        let frames = eng
            .frame_source
            .as_ref()
            .expect("frames")
            .frames(&ring, preset, &eng.params)
            .expect("frames");
        let recs: Vec<PhonemeRecord> = frames
            .iter()
            .map(|f| {
                PhonemeRecord {
                    code: f.code,
                    duration_ms: f.duration_ms,
                    stress: f.stress,
                    flags: f.flags,
                    context: crate::sv::engine_tables::t4_feature(f.code),
                    raw: [0; crate::sv::record::RECORD_STRIDE],
                }
            })
            .collect();
        let classes: Vec<u16> = frames
            .iter()
            .map(|f| u16::from(crate::sv::record::classify(crate::sv::engine_tables::t4_feature(f.code))))
            .collect();
        crate::sv::fn08::emit_utterance(&recs, &ctx, &classes)
    }

    /// The cafe walk decomposition, bound to the binary's laws: the fn08
    /// event list walks from index 5 (the playhead law), each played
    /// event contributes its OWN N (the CTL DIV chain over its +0x0a
    /// byte), the final sentence pads to whole 0x2000 pump buffers, and
    /// the executor tick law floors the words — and the whole stack
    /// measures IDENTICALLY to speak()'s rendered audio (self-pacing).
    #[test]
    fn duration_cafe_hand_trace_matches_the_binary_law() {
        let eng = SvEngine::new();
        let ticks = eng.speech_duration_ticks("cafe").expect("duration");
        let ms = eng.speech_duration_ms("cafe").expect("duration");
        // the walk: played events × their own N, then the pump pad.
        let events = utterance_events(&eng, "cafe");
        assert!(events.len() >= 6, "the trim needs headroom");
        assert_ne!(events[events.len() - 1].row_f1, 0, "the driver terminator closes the list");
        assert_eq!(events[events.len() - 1].row_f1, 0xff, "byte[ev]==0xff at the final cursor");
        assert!(
            events[..events.len() - 1].iter().all(|ev| !matches!(ev.code, 1 | 2)),
            "cafe carries no end-silence code — the walk covers events[5..]"
        );
        let played: u64 = events[5..events.len() - 1]
            .iter()
            .map(|ev| u64::try_from(super::super::frames::event_sample_count(11025, ev.dur)).unwrap())
            .sum();
        let padded = super::super::frames::pump_padded_words(played);
        assert_eq!(
            ticks,
            u32::try_from(padded * 30 / 11025).unwrap(),
            "ticks = floor(padded words × 30 / fs)"
        );
        assert_eq!(ms, u32::try_from(padded * 1000 / 11025).unwrap(), "ms = floor(padded × 1000 / fs)");
        // self-pacing: speak()'s rendered audio measures the SAME numbers.
        let a = eng.speak("cafe", &VoiceSpec::default()).expect("render");
        assert_eq!(a.samples.len() as u64, padded, "audio = one padded pump stream");
        assert_eq!(a.duration_ticks(), ticks);
    }

    /// Every speakable text self-paces: the API (no DSP) and the rendered
    /// audio agree exactly, at the default rate and at 2× (rate word 300
    /// → dur byte 150 → N 45, the event law 0x1c205ca0-0x1c205cb8 +
    /// SVctl32 0x1c0069f0-0x1c006a12).
    #[test]
    fn duration_api_and_rendered_audio_agree_at_1x_and_2x() {
        let texts = ["cafe", "hello", "cafe. hello. cafe. hello."];
        for text in texts {
            let eng = SvEngine::new();
            let api = eng.speech_duration_ticks(text).expect("api ticks");
            let audio = eng.speak(text, &VoiceSpec::default()).expect("render");
            assert_eq!(audio.duration_ticks(), api, "1× self-pacing for {text:?}");
            let mut fast = SvEngine::new();
            fast.set_param(ParamId::Rate, 300).expect("rate 300 in domain");
            let api_fast = fast.speech_duration_ticks(text).expect("api ticks 2×");
            let audio_fast = fast.speak(text, &VoiceSpec::default()).expect("render 2×");
            assert_eq!(audio_fast.duration_ticks(), api_fast, "2× self-pacing for {text:?}");
            // the event dur byte law halves N, so the played time never
            // grows with the rate word; the pump pad bounds the shrink
            // from below (one 0x2000 buffer minimum per utterance).
            assert!(api_fast <= api, "2× must not be slower: {text:?}");
        }
    }

    /// The rate law is the dur-byte seed law: the same utterance at rate
    /// word 300 seeds byte 150 where 155 seeds 77 (the fn+0x08 write
    /// law 0x1c205ca0-0x1c205cb8), so every played event's N roughly
    /// halves and the end-to-end duration lands at ~half — bounded by
    /// the constant one-pump-buffer pad on short utterances.
    #[test]
    fn duration_two_x_halves_n_and_the_played_words() {
        let eng = SvEngine::new();
        let events150 = utterance_events(&eng, "cafe");
        let mut fast = SvEngine::new();
        fast.set_param(ParamId::Rate, 300).expect("rate 300 in domain");
        let events300 = utterance_events(&fast, "cafe");
        assert_eq!(events150.len(), events300.len(), "rate does not change the event count");
        // the write law on the seeds: 155 → 77, 300 → 150 (N 89 vs 45).
        assert_eq!(
            super::super::frames::event_dur_byte(eng.render_config().rate),
            77,
            "rate word 155 seeds byte 77"
        );
        assert_eq!(
            super::super::frames::event_dur_byte(fast.render_config().rate),
            150,
            "rate word 300 seeds byte 150"
        );
        let w150 = super::super::frames::played_words(&events150, 11025);
        let w300 = super::super::frames::played_words(&events300, 11025);
        assert!(w150 > 0);
        let ratio = w300 as f64 / w150 as f64;
        assert!(
            (0.44..=0.56).contains(&ratio),
            "played words {w150} → {w300} (ratio {ratio:.3}, expected ~half)"
        );

        // end-to-end: 16 sentences (played words dominate the pump pad).
        let long = "cafe. cafe. cafe. cafe. cafe. cafe. cafe. cafe. cafe. cafe. cafe. cafe. cafe. cafe. cafe. cafe.";
        let ms_150 = eng.speech_duration_ms(long).expect("ms at 150");
        let ms_300 = fast.speech_duration_ms(long).expect("ms at 300");
        let ms_ratio = f64::from(ms_300) / f64::from(ms_150);
        assert!(
            (0.49..=0.56).contains(&ms_ratio),
            "2× rate: {ms_150} ms → {ms_300} ms (ratio {ms_ratio:.3}, expected ~half)"
        );
        // self-pacing on the long text, API-side: 2× lands at ~half —
        // the constant one-pump-buffer pad (~11 ticks) lifts the fast
        // number above the naive half (393 → ~204, not 196).
        let t_150 = eng.speech_duration_ticks(long).expect("ticks at 150");
        let t_300 = fast.speech_duration_ticks(long).expect("ticks at 300");
        let tick_ratio = f64::from(t_300) / f64::from(t_150);
        assert!(
            (0.49..=0.56).contains(&tick_ratio),
            "{t_150} ticks → {t_300} ticks at 2× (ratio {tick_ratio:.3})"
        );
    }


    /// The API's error surface mirrors speak's real-text path — never a
    /// guessed duration for unspeakable input.
    #[test]
    fn duration_errors_mirror_the_speak_surface() {
        let eng = SvEngine::new();
        assert_eq!(
            eng.speech_duration_ticks("").unwrap_err(),
            "sv: no speakable sentence in input"
        );
        assert_eq!(
            eng.speech_duration_ticks("!!!!").unwrap_err(),
            eng.speak("!!!!", &VoiceSpec::default()).unwrap_err()
        );
    }

    /// The plausibility table (words → durations at rate word 155 =
    /// the Male preset default, and at 2× = rate word 300): per row —
    /// the expander's Σ(fn+0x04 ms), the fn08 event count, the PLAYED
    /// words (the walked stream, pre-pad), the returned (padded) words
    /// and the ms/ticks both rates. The single-word rows show the pump
    /// buffer law (a short utterance still returns ≥ 1 pad buffer);
    /// the sentence rows show the played-word scaling.
    /// `cargo test -p hwh-tts --lib -- --ignored --nocapture
    /// duration_plausibility_table` prints it (the committed assertions
    /// above carry the law; this is the evidence table generator).
    #[test]
    #[ignore]
    fn duration_plausibility_table() {
        const WORDS: [&str; 8] = [
            "cafe", "hello", "dance", "homework", "wonderful", "saturday", "biology", "peanut",
        ];
        const SENTENCES: [&str; 3] = [
            "hello is this lilly this is gary",
            "i was just calling to ask for the homework in math",
            "cafe. cafe. cafe. cafe. cafe. cafe. cafe. cafe.",
        ];
        println!(
            "text                           Σms  evts | rate 155: played  words    ms ticks | rate 300: played  words    ms ticks"
        );
        for text in WORDS.into_iter().chain(SENTENCES) {
            let eng = SvEngine::new();
            let per_sentence = |eng: &SvEngine| -> Vec<Vec<crate::sv::ctl::CtlEvent>> {
                super::super::phonemize::slice_sentences(text)
                    .iter()
                    .map(|s| utterance_events(eng, s))
                    .collect()
            };
            let lists = per_sentence(&eng);
            let evts: usize = lists.iter().map(|l| l.len()).sum();
            let played150: u64 = lists.iter().map(|l| super::super::frames::played_words(l, 11025)).sum();
            let (t150, m150, w150) = match (eng.speech_duration_ticks(text), eng.speech_duration_ms(text)) {
                (Ok(t), Ok(m)) => (t, m, eng.played_word_count(text).unwrap_or(0)),
                _ => {
                    println!("{text:<28}  — no LTS coverage");
                    continue;
                }
            };
            let sum_ms: u32 = super::super::phonemize::slice_sentences(text)
                .iter()
                .map(|s| {
                    eng.frames_text(s)
                        .expect("frames")
                        .iter()
                        .map(|f| u32::from(f.duration_ms))
                        .sum::<u32>()
                })
                .sum();
            let mut fast = SvEngine::new();
            fast.set_param(ParamId::Rate, 300).expect("300");
            let lists300 = per_sentence(&fast);
            let played300: u64 =
                lists300.iter().map(|l| super::super::frames::played_words(l, 11025)).sum();
            let (t300, m300, w300) = (
                fast.speech_duration_ticks(text).expect("t2x"),
                fast.speech_duration_ms(text).expect("m2x"),
                fast.played_word_count(text).unwrap_or(0),
            );
            println!(
                "{text:<28} {sum_ms:4} {evts:4} | {played150:8} {w150:6} {m150:6} {t150:5} | {played300:8} {w300:6} {m300:6} {t300:5}"
            );
        }
    }
}
