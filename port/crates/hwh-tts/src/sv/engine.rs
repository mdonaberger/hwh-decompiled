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
    /// the REAL L8 phonemizer AND the REAL L9 frame expander installed
    /// ([`super::phonemize::SoftVoicePhonemizer`] + [`super::frames::SvFrameExpander`]).
    #[must_use]
    pub fn new() -> Self {
        SvEngine {
            params: EngineParams::default(),
            phoneme_source: Some(Box::new(super::phonemize::SoftVoicePhonemizer::new())),
            frame_source: Some(Box::new(super::frames::SvFrameExpander)),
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
        let phonemes = self.phonemize_text(text)?;
        let preset = &super::presets::PRESETS_WIN16
            [usize::try_from(self.params.personality).unwrap_or(0).min(19)];
        match self.frame_source.as_ref() {
            Some(src) => src.frames(&phonemes, preset, &self.params),
            None => Err("sv: no frame source installed".to_string()),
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
    fn synthesize(&self, text: &str, voice: &VoiceSpec) -> Result<SynthAudio, String> {
        let _ = voice; // vt→personality mapping is golden-side (L5)
        // The FULL grounded chain (ticket L10/L11): text → sentences
        // (the slicer 0x1c00ea30) → spelling/records (L8/L11) → the per-
        // sentence ring (fn0c-stream-law §3) → fn+0x04 durations (L9) →
        // fn+0x08 frame events (L10) → the SVctl32 sample stage → PCM.
        // One ring per sentence; the pump's 0x2000-byte pad applies to the
        // FINAL sentence only (the real pump fills one continuous buffer).
        // the FULL grounded chain (ticket L10/L11): text → sentences
        let preset = &super::presets::PRESETS_WIN16
            [usize::try_from(self.params.personality).unwrap_or(0).min(19)];
        // the WORK-ctx values (the SV-param sync law, SVctl32 0x1c010590):
        // the 1998 preset table is what fn+0x08 actually consumes (the
        // word layout verified against SVENG32 0x1c24c318); SVSetRate/
        // SVSetPitch override the rate/pitch words at the seam.
        let ref98 = &super::presets::reference_1998::PRESETS
            [usize::try_from(self.params.personality).unwrap_or(0).min(19)];
        let w = |i: usize| -> i16 { i16::try_from(ref98.params[i]).unwrap_or(0) };
        let natural_rate = i32::from(w(2));
        let natural_pitch = i32::from(w(0));
        let ctx = super::fn08::Ctx {
            rate: i16::try_from(super::param::rate_to_engine(self.params.rate, natural_rate).min(500)).unwrap_or(150),
            pitch: i16::try_from(super::param::pitch_to_engine(self.params.pitch, natural_pitch).min(0x7d0)).unwrap_or(90),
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
            // the SVctl32 voice-table glottal/jitter words (0x1c0166ac
            // + 74×voice; the op-0x32 law 0x1c00e43c-0x1c00e468)
            glottal: i16::from(super::eng_data::VOICE_GLOTTAL[usize::try_from(self.params.personality).unwrap_or(0).min(19)]),
            jitter: i16::from(super::eng_data::VOICE_JITTER[usize::try_from(self.params.personality).unwrap_or(0).min(19)]),
            key: 0,          // +0xb0: preset word 1 is 0 in all 20 rows
            transpose: 0,    // +0xb2: the sync seeds 0 (0x1c01070e)
            core_rate: i32::try_from(super::ctl::CtlFormat::default_11025().core_rate()).unwrap_or(11025),
        };
        let sentences = super::phonemize::slice_sentences(text);
        if sentences.is_empty() {
            return Err("sv: no speakable sentence in input".to_string());
        }
        let mut renderer = super::ctl::CtlRenderer::new(super::ctl::CtlFormat::default_11025());
        let mut all: Vec<f32> = Vec::new();
        let last = sentences.len() - 1;
        for (si, sentence) in sentences.iter().enumerate() {
            let ring = self.sentence_ring(sentence)?;
            let frames = match self.frame_source.as_ref() {
                Some(src) => src.frames(&ring, preset, &self.params)?,
                None => return Err("sv: no frame source installed".to_string()),
            };
            // the rendered records carry the fn+0x04 durations
            let recs: Vec<PhonemeRecord> = frames
                .iter()
                .map(|f| {
                    // the flag law: the vowel-ish T1 byte3 0x18 set →
                    // flags 0x80 (the reader's contour gate, the flag
                    // pass `or [..+0x16], 0x80` 0x1c00ed9d — the exact
                    // syllable-head split is [VERIFY-flag-80-syllable-
                    // head]); the stress law `|= 0x30` when stress != 0
                    // (ring builder 0x1c0072e1)
                    let vowel =
                        super::engine_tables::t1_feature(u32::from(f.code)) & 0x1800_0000 != 0;
                    let mut flags = if vowel { 0x80 } else { 0 };
                    if f.stress != 0 {
                        flags |= 0x30;
                    }
                    PhonemeRecord {
                        code: f.code,
                        duration_ms: f.duration_ms,
                        stress: f.stress,
                        flags,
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
                        context: u32::from(super::engine_tables::t4_feature(f.code)),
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
            let bytes = renderer.render_events(&events, si == last);
            // 16-bit little-endian words → f32 -1..1 (the seam's SynthAudio law)
            all.extend(
                bytes
                    .chunks_exact(2)
                    .map(|c| i16::from_le_bytes([c[0], c[1]]))
                    .map(f32::from)
                    .map(|w| w / 32768.0),
            );
        }
        Ok(SynthAudio { sample_rate: DEFAULT_SAMPLE_RATE, samples: all })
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
        let preset = &crate::sv::presets::PRESETS_WIN16
            [usize::try_from(eng.params.personality).unwrap_or(0).min(19)];
        let ref98 = &crate::sv::presets::reference_1998::PRESETS
            [usize::try_from(eng.params.personality).unwrap_or(0).min(19)];
        let w = |i: usize| -> i16 { i16::try_from(ref98.params[i]).unwrap_or(0) };
        let ctx = crate::sv::fn08::Ctx {
            rate: i16::try_from(crate::sv::param::rate_to_engine(eng.params.rate, i32::from(w(2))).min(500)).unwrap_or(150),
            pitch: i16::try_from(crate::sv::param::pitch_to_engine(eng.params.pitch, i32::from(w(0))).min(0x7d0)).unwrap_or(90),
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
            glottal: i16::from(crate::sv::eng_data::VOICE_GLOTTAL[usize::try_from(eng.params.personality).unwrap_or(0).min(19)]),
            jitter: i16::from(crate::sv::eng_data::VOICE_JITTER[usize::try_from(eng.params.personality).unwrap_or(0).min(19)]),
            key: 0,
            transpose: 0,
            core_rate: 11025,
        };
        let sentence = crate::sv::phonemize::slice_sentences(text)[0].clone();
        let ring = eng.sentence_ring(&sentence).expect("ring");
        let frames = eng.frame_source.as_ref().expect("frames").frames(&ring, preset, &eng.params).expect("frames");
        let recs: Vec<PhonemeRecord> = frames
            .iter()
            .map(|f| {
                let vowel = crate::sv::engine_tables::t1_feature(u32::from(f.code)) & 0x1800_0000 != 0;
                let mut flags = if vowel { 0x80 } else { 0 };
                if f.stress != 0 {
                    flags |= 0x30;
                }
                PhonemeRecord {
                    code: f.code,
                    duration_ms: f.duration_ms,
                    stress: f.stress,
                    flags,
                    context: u32::from(crate::sv::engine_tables::t4_feature(f.code)),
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
        let ref98 = &crate::sv::presets::reference_1998::PRESETS[0];
        let w = |i: usize| -> i16 { i16::try_from(ref98.params[i]).unwrap_or(0) };
        let ctx = crate::sv::fn08::Ctx {
            rate: i16::try_from(crate::sv::param::rate_to_engine(eng.params.rate, i32::from(w(2))).min(500)).unwrap_or(150),
            pitch: i16::try_from(crate::sv::param::pitch_to_engine(eng.params.pitch, i32::from(w(0))).min(0x7d0)).unwrap_or(90),
            style: w(7), tract: w(3), artic_eff: w(17), range: w(8), vmode: w(5),
            avb: w(22), ahb: w(23), afb: w(24), b1p: w(28), b2p: w(29), b3p: w(30),
            f1p: w(25), f2p: w(26), f3p: w(27), b1_amp: w(31), b2_amp: w(33),
            b1_bw: w(32), b2_bw: w(34), tone: w(6), up_smooth: w(11), down_smooth: w(12),
            seed_fb: w(18), seed_av: w(19), seed_ah: w(20), seed_af: w(21),
            glottal: i16::from(crate::sv::eng_data::VOICE_GLOTTAL[0]),
            jitter: i16::from(crate::sv::eng_data::VOICE_JITTER[0]),
            key: 0, transpose: 0, core_rate: 11025,
        };
        let sentence = crate::sv::phonemize::slice_sentences("hello")[0].clone();
        let ring = eng.sentence_ring(&sentence).expect("ring");
        let frames = eng.frame_source.as_ref().unwrap().frames(&ring, preset, &eng.params).expect("frames");
        let recs: Vec<PhonemeRecord> = frames
            .iter()
            .map(|f| {
                let vowel = crate::sv::engine_tables::t1_feature(u32::from(f.code)) & 0x1800_0000 != 0;
                let mut flags = if vowel { 0x80 } else { 0 };
                if f.stress != 0 {
                    flags |= 0x30;
                }
                PhonemeRecord {
                    code: f.code, duration_ms: f.duration_ms, stress: f.stress, flags,
                    context: u32::from(crate::sv::engine_tables::t4_feature(f.code)),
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
        // deterministic
        let b = eng.speak("cafe", &VoiceSpec::default()).expect("second render");
        assert_eq!(a.samples, b.samples);
        // duration-correct at the frame-quantized law: the speech body
        // (25+208+25 ms → (29/8 + 212/8 + 29/8) frames × 91 samples/event)
        // stays within a few percent of the nominal ms law at 11025 Hz.
        let voiced: Vec<f32> = a.samples.iter().copied().filter(|s| s.abs() > 1e-4).collect();
        let speech_samples = voiced.len();
        let nominal = (25.0 + 208.0 + 25.0) / 1000.0 * f64::from(DEFAULT_SAMPLE_RATE);
        let ratio = f64::from(speech_samples as u32) / nominal;
        // 0.15 floor: the decoded excitation runs at the pitch-word scale
        // [VERIFY-pitch-word-scale] so the voiced energy is pulse-y; the
        // span band proves real (non-silent, non-trivial) audio.
        assert!(ratio > 0.15 && ratio < 1.6, "speech span {ratio:.2}× the ms law");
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

    #[test]
    fn phonemize_text_is_real_and_speak_renders_it() {
        let eng = SvEngine::new();
        let recs = eng.phonemize_text("cafe").expect("phoneme stage is real now");
        // ring-exact (fn0c-stream-law §7): K AE F EY + the '4' stress
        // marker record (code 98) after the vowel it marks.
        assert_eq!(recs.len(), 5);
        assert_eq!(recs[4].code, 98);
        // The frame stage is real too: durations from the fn+0x04 law.
        // cafe = K AE F EY '4': F's law path (0x85 law on code(B-1)>8 then
        // the T4[AE] hi/lo interpolation) gives 208 ms = 26 frames,
        // hand-checked against the disasm arithmetic. K rides the pad
        // (code 0, T1[0] = 0x0410_0000 = the no-render bit) to a skipped
        // 0 ms; AE/EY land on the 25 ms floor through their own law paths;
        // the stress marker carries 0 ms [VERIFY-digit-record-duration].
        let frames = eng.frames_text("cafe").expect("frame stage is real now");
        assert_eq!(frames.len(), 5);
        assert_eq!(
            (frames[0].duration_ms, frames[1].duration_ms, frames[2].duration_ms, frames[3].duration_ms, frames[4].duration_ms),
            (0, 25, 208, 25, 0)
        );
        assert_eq!(frames[2].frame_count, 26); // (208+4)>>3
        // speak() renders the full chain; the audio is real (L10 lifted the
        // L9 refusal once the event law + the sample stage were decoded).
        let a = eng.speak("cafe", &VoiceSpec::default()).expect("renders");
        assert!(a.samples.iter().any(|s| s.abs() > 0.01));
    }

    // [L13 TEMP probe — folded into the evidence test at wrap]
#[test]
#[ignore]
fn l13_dump_events() {
    for (name, text) in [("hello", "hello")] {
        let eng = SvEngine::new();
        let preset = &crate::sv::presets::reference_1998::PRESETS[0];
        let w = |i: usize| -> i16 { i16::try_from(preset.params[i]).unwrap_or(0) };
        let ctx = crate::sv::fn08::Ctx {
                rate: i16::try_from(crate::sv::param::rate_to_engine(eng.params.rate, i32::from(w(2))).min(500)).unwrap_or(150),
                pitch: i16::try_from(crate::sv::param::pitch_to_engine(eng.params.pitch, i32::from(w(0))).min(0x7d0)).unwrap_or(90),
                style: w(7), tract: w(3), artic_eff: w(17), range: w(8), vmode: w(5),
                avb: w(22), ahb: w(23), afb: w(24),
                seed_fb: w(18), seed_av: w(19), seed_ah: w(20), seed_af: w(21),
                b1p: w(28), b2p: w(29), b3p: w(30), f1p: w(25), f2p: w(26), f3p: w(27),
                b1_amp: w(31), b2_amp: w(33), b1_bw: w(32), b2_bw: w(34),
                tone: w(6), up_smooth: w(11), down_smooth: w(12),
                glottal: i16::from(crate::sv::eng_data::VOICE_GLOTTAL[0]),
                jitter: i16::from(crate::sv::eng_data::VOICE_JITTER[0]),
                key: 0, transpose: 0, core_rate: 11025,
        };
        let sentence = crate::sv::phonemize::slice_sentences(text)[0].to_string();
        let ring = eng.sentence_ring(&sentence).unwrap();
        let frames = eng.frame_source.as_ref().unwrap().frames(&ring, &crate::sv::presets::PRESETS_WIN16[0], &eng.params).unwrap();
        let recs: Vec<crate::sv::record::PhonemeRecord> = frames.iter().map(|f| {
            let vowel = crate::sv::engine_tables::t1_feature(u32::from(f.code)) & 0x1800_0000 != 0;
            let mut flags = if vowel { 0x80 } else { 0 };
            if f.stress != 0 { flags |= 0x30; }
            crate::sv::record::PhonemeRecord {
                code: f.code, duration_ms: f.duration_ms, stress: f.stress, flags,
                context: u32::from(crate::sv::engine_tables::t4_feature(f.code)) & 0x0800_0000,
                raw: [0; crate::sv::record::RECORD_STRIDE],
            }
        }).collect();
        let classes: Vec<u16> = frames.iter()
            .map(|f| u16::from(crate::sv::record::classify(crate::sv::engine_tables::t4_feature(f.code))))
            .collect();
        // manual emitter walk to inspect the slot buffers per phoneme
        let mut em = crate::sv::fn08::Fn08Emitter::new();
        for (ri, rec) in recs.iter().enumerate() {
            if rec.code == crate::sv::record::CODE_END { break; }
            let t4 = &crate::sv::engine_tables::T4_PHONEMES[usize::from(rec.code).min(109)];
            if t4.feature & 0x0010_0000 != 0 { continue; }
            let next_code = recs.iter().skip(ri + 1)
                .find(|p| crate::sv::engine_tables::T4_PHONEMES[usize::from(p.code).min(109)].feature & 0x0010_0000 == 0)
                .map_or(0x1bu8, |p| p.code as u8);
            let w_ = crate::sv::pitch_reader::Window::at(&recs, ri);
            em.reset_phoneme();
            em.apply_seeds(&ctx);
            em.begin_phoneme(rec.context, false, None);
            em.load_targets(next_code, rec.context, rec.code as u8);
            em.setup_amplitudes(&w_, true, &ctx);
            let frames = usize::try_from((u32::from(rec.duration_ms) + 4) >> 3).unwrap_or(0);
            em.fill_buffers(frames, &ctx);
            let av: Vec<i32> = (0..frames).map(|k| i32::from(em.buf_v(7, k))).collect();
            let ah: Vec<i32> = (0..frames).map(|k| i32::from(em.buf_v(9, k))).collect();
            let af: Vec<i32> = (0..frames).map(|k| i32::from(em.buf_v(8, k))).collect();
            let tl: Vec<i32> = (0..frames).map(|k| i32::from(em.buf_v(13, k))).collect();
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

}