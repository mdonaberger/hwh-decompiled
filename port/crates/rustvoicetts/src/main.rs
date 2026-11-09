//! RustVoiceTTS — the official playground GUI for the reimplemented SVTTS
//! engine (`hwh_tts::sv::SvEngine`). One utterance at a time (the solo
//! playground law — the exclusive-queue law does not apply here), Stop
//! button, the 20 Win16 personalities, Hollywood High's own cast mapping,
//! rate/pitch sliders through the engine's MIT param model, a
//! waveform + spectrum strip of the last render, Save WAV, and a
//! `--nogui <text>` headless smoke gate.
//!
//! Cast law (decomp-verified, demo.hhi voiceType → SVSETPERSONALITY row
//! via `hwh_tts::voice::vox_personality` — the MAIN.RF VOX table's
//! sv_PERS_* constants, rounds 40-41; the round-109 AUDIO-PARITY census
//! extended the binary-truth map to the corpus cast: Gary vt21 → Female,
//! Stella vt22 → Large Male, Sternwell vt24 → The Fly):
//! Narrator vt 2 → Large Male, Gary vt 7 → Crisp Male, Lilly vt 11 →
//! Colossus, Matt vt 5 → Mellow Female, Dr X vt 18 → Tipsy.

use eframe::egui;
use hwh_tts::sv::{
    param::{pitch_to_engine, rate_to_engine, ParamId, PITCH_MAX, PITCH_MIN, RATE_MAX, RATE_MIN},
    presets::PRESETS_WIN16,
    SynthAudio, SvEngine, VoiceEngine, VoiceSpec, DEFAULT_SAMPLE_RATE,
};
use cpal::traits::{DeviceTrait, HostTrait, StreamTrait};
use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::{Arc, Mutex};

/// The Hollywood High demo cast with the game's own voiceTypes
/// (demo.hhi `Char:` word 2, verbatim). A voiceType is 1-BASED and
/// indexes MAIN.RF's VOX table (rounds 40-41) — the personality ROW is
/// `hwh_tts::voice::vox_personality(vt)`, never the vt itself.
const CAST: [(&str, i32); 5] = [
    ("Narrator", 2),  // VOX 1 "female 2"    → row 1 Female
    ("Gary", 7),      // VOX 6 "mellow male" → row 6 Mellow Male
    ("Lilly", 11),    // VOX 10 "quivering"  → row 13 Old Woman
    ("Matt", 5),      // VOX 4 "male"        → row 0 Male
    ("Dr X", 18),     // VOX 17 "melodic 1"  → row 19 Choir Boy
];

const DEFAULT_TEXT: &str = "Hello, is this Lilly? This is Gary.";
const SPECTRUM_BINS: usize = 64;

// ----------------------------------------------------------------------
// Playback — the cpal lane (pattern from hwh-app/src/playback.rs: one
// rendered buffer, one stream, generic device sample format).
// ----------------------------------------------------------------------

/// Shared playback state the UI polls every frame.
#[derive(Clone, PartialEq)]
enum PlayState {
    Idle,
    Playing { pos: usize, total: usize, device: String },
    Stopped,
    Done { secs: f64, device: String },
    Failed(String),
}

struct Player {
    cursor: Arc<Mutex<usize>>,
    stop: Arc<AtomicBool>,
    state: Arc<Mutex<PlayState>>,
    worker: Option<std::thread::JoinHandle<()>>,
}

impl Player {
    fn idle() -> Self {
        Player {
            cursor: Arc::new(Mutex::new(0)),
            stop: Arc::new(AtomicBool::new(false)),
            state: Arc::new(Mutex::new(PlayState::Idle)),
            worker: None,
        }
    }

    fn playing(&self) -> bool {
        matches!(&*self.state.lock().unwrap(), PlayState::Playing { .. })
    }

    fn snapshot(&self) -> PlayState {
        self.state.lock().unwrap().clone()
    }

    /// Start streaming `samples` (mono f32 -1..1 at `rate`). One worker at
    /// a time; the UI disables Speak while one is playing.
    fn play(&mut self, samples: Vec<f32>, rate: u32) {
        let cursor = Arc::new(Mutex::new(0usize));
        let stop = Arc::new(AtomicBool::new(false));
        let state = Arc::new(Mutex::new(PlayState::Idle));
        self.cursor = Arc::clone(&cursor);
        self.stop = Arc::clone(&stop);
        self.state = Arc::clone(&state);
        self.worker = Some(std::thread::spawn(move || {
            stream_worker(samples, rate, cursor, stop, state);
        }));
    }

    fn stop_playback(&self) {
        self.stop.store(true, Ordering::Relaxed);
    }
}

/// The worker body: default device → the hwh-app resample law (f32 → i16 →
/// `resample_lin` → f32) → a device-format-generic stream → block until
/// done or stopped. Device failures land in `state` as honest text —
/// never a panic, never a silent fallback.
fn stream_worker(
    samples: Vec<f32>,
    rate: u32,
    cursor: Arc<Mutex<usize>>,
    stop: Arc<AtomicBool>,
    state: Arc<Mutex<PlayState>>,
) {
    let set_failed = |state: &Arc<Mutex<PlayState>>, msg: String| {
        *state.lock().unwrap() = PlayState::Failed(msg);
    };

    let host = cpal::default_host();
    let device = match host.default_output_device() {
        Some(d) => d,
        None => return set_failed(&state, "cpal: no default output device on this host".into()),
    };
    let name = device.to_string();
    let supported = match device.default_output_config() {
        Ok(c) => c,
        Err(e) => return set_failed(&state, format!("cpal: {name}: no default output config: {e}")),
    };
    let device_rate = supported.sample_rate();
    let channels = supported.channels();
    let format = supported.sample_format();
    let config: cpal::StreamConfig = supported.into();

    // The hwh-app conversion law: i16 intermediate, linear resample to the
    // device rate, then f32 (-1..1) for cpal's FromSample machinery.
    let mono_i16: Vec<i16> = samples.iter().map(|&s| (s.clamp(-1.0, 1.0) * 32767.0) as i16).collect();
    let at_rate = resample_lin(&mono_i16, rate, device_rate);
    let mono: Arc<Vec<f32>> = Arc::new(at_rate.iter().map(|&s| f32::from(s) / 32768.0).collect());
    let total = mono.len();

    macro_rules! build {
        ($t:ty) => {
            build_stream::<$t>(
                &device,
                config,
                channels,
                Arc::clone(&mono),
                Arc::clone(&cursor),
                Arc::clone(&stop),
            )
        };
    }
    let stream = match format {
        cpal::SampleFormat::I8 => build!(i8),
        cpal::SampleFormat::I16 => build!(i16),
        cpal::SampleFormat::I32 => build!(i32),
        cpal::SampleFormat::I64 => build!(i64),
        cpal::SampleFormat::U8 => build!(u8),
        cpal::SampleFormat::U16 => build!(u16),
        cpal::SampleFormat::U32 => build!(u32),
        cpal::SampleFormat::U64 => build!(u64),
        cpal::SampleFormat::F32 => build!(f32),
        cpal::SampleFormat::F64 => build!(f64),
        other => {
            return set_failed(&state, format!("cpal: device sample format {other:?} unsupported"))
        }
    };
    let stream = match stream {
        Ok(s) => s,
        Err(e) => return set_failed(&state, e),
    };
    if let Err(e) = stream.play() {
        return set_failed(&state, format!("cpal: stream.play failed: {e}"));
    }

    *state.lock().unwrap() = PlayState::Playing { pos: 0, total, device: name.clone() };
    loop {
        std::thread::sleep(std::time::Duration::from_millis(50));
        let pos = *cursor.lock().unwrap();
        if stop.load(Ordering::Relaxed) {
            *state.lock().unwrap() = PlayState::Stopped;
            return; // dropping `stream` closes the device
        }
        if pos >= total {
            break;
        }
        let mut st = state.lock().unwrap();
        if let PlayState::Playing { pos: p, .. } = &mut *st {
            *p = pos;
        }
    }
    // Hardware tail: let the device drain its own buffer before dropping.
    std::thread::sleep(std::time::Duration::from_millis(250));
    drop(stream);
    let secs = f64::from(device_rate) * total as f64
        / (f64::from(channels) * f64::from(device_rate));
    *state.lock().unwrap() = PlayState::Done { secs, device: name };
}

fn build_stream<T: cpal::SizedSample + cpal::FromSample<f32>>(
    device: &cpal::Device,
    config: cpal::StreamConfig,
    channels: u16,
    mono: Arc<Vec<f32>>,
    cursor: Arc<Mutex<usize>>,
    stop: Arc<AtomicBool>,
) -> Result<cpal::Stream, String> {
    device
        .build_output_stream(
            config,
            move |out: &mut [T], _: &cpal::OutputCallbackInfo| {
                let mut c = cursor.lock().unwrap();
                for frame in out.chunks_mut(channels as usize) {
                    if stop.load(Ordering::Relaxed) || *c >= mono.len() {
                        for slot in frame.iter_mut() {
                            *slot = T::EQUILIBRIUM;
                        }
                        if stop.load(Ordering::Relaxed) {
                            *c = mono.len();
                        }
                    } else {
                        let v: T = cpal::Sample::from_sample(mono[*c]);
                        for slot in frame.iter_mut() {
                            *slot = v;
                        }
                        *c += 1;
                    }
                }
            },
            |err| eprintln!("cpal stream error: {err}"),
            None,
        )
        .map_err(|e| format!("cpal: build_output_stream failed: {e}"))
}

/// Linear fixed-point resampler — the hwh-app mix law, copied verbatim
/// (the port's ONLY resample law). `dst_len = floor(src_len × dst/src)`,
/// i128 phase math, no float anywhere.
fn resample_lin(src: &[i16], src_rate: u32, dst_rate: u32) -> Vec<i16> {
    if src_rate == dst_rate || src.is_empty() {
        return src.to_vec();
    }
    let (sr, dr) = (u128::from(src_rate), u128::from(dst_rate));
    let dst_len = (src.len() as u128 * dr / sr) as usize;
    let mut out = Vec::with_capacity(dst_len);
    for i in 0..dst_len {
        let num = i as u128 * sr;
        let pos = (num / dr) as usize;
        let frac = (num % dr) as i64;
        let a = i32::from(src[pos.min(src.len() - 1)]);
        let b = i32::from(src[(pos + 1).min(src.len() - 1)]);
        let v = a + (((b - a) as i64 * frac) / dr as i64) as i32;
        out.push(v.clamp(i16::MIN as i32, i16::MAX as i32) as i16);
    }
    out
}

// ----------------------------------------------------------------------
// The DSP view — waveform envelope + a dependency-free DFT spectrum.
// ----------------------------------------------------------------------

/// Per-pixel min/max envelope of `samples` over `width` columns.
fn envelope(samples: &[f32], width: usize) -> Vec<(f32, f32)> {
    let width = width.max(1);
    let mut out = vec![(0.0f32, 0.0f32); width];
    if samples.is_empty() {
        return out;
    }
    let per = samples.len().max(width) / width;
    for (col, slot) in out.iter_mut().enumerate() {
        let start = col * per;
        let chunk = &samples[start..(start + per).min(samples.len())];
        let (mut lo, mut hi) = (0.0f32, 0.0f32);
        for &s in chunk {
            lo = lo.min(s);
            hi = hi.max(s);
        }
        *slot = (lo, hi);
    }
    out
}

/// Hann-windowed DFT magnitude per linear bin, 0..Nyquist, ln-compressed
/// and normalized to 0..1. Computed once per render (never per frame).
fn spectrum(samples: &[f32], bins: usize) -> Vec<f32> {
    const N: usize = 1024;
    let n = samples.len().min(N);
    let mut out = vec![0.0f32; bins];
    if n < 32 {
        return out;
    }
    let mut peak = 1e-9f32;
    for (j, slot) in out.iter_mut().enumerate() {
        // Bin j+1 of n/2 → linear frequency scale, DC skipped.
        let k = ((j + 1) * (n / 2)) / bins;
        let w = std::f32::consts::TAU * k as f32 / n as f32;
        let (mut re, mut im) = (0.0f32, 0.0f32);
        for (i, &s) in samples[..n].iter().enumerate() {
            let win = 0.5 * (1.0 - (std::f32::consts::TAU * i as f32 / n as f32).cos());
            let v = s * win;
            let ph = w * i as f32;
            re += v * ph.cos();
            im -= v * ph.sin();
        }
        let mag = (re * re + im * im).sqrt().ln_1p();
        *slot = mag;
        peak = peak.max(mag);
    }
    out.iter_mut().for_each(|m| *m /= peak);
    out
}

// ----------------------------------------------------------------------
// The app.
// ----------------------------------------------------------------------

struct RustVoiceApp {
    engine: SvEngine,
    text: String,
    personality: i32,
    vt: i32,
    rate_pct: i32,
    pitch_pct: i32,
    volume_pct: f32,
    info_rate: (i32, i32),
    info_pitch: (i32, i32),
    last: Option<SynthAudio>,
    spectrum: Vec<f32>,
    saved_to: Option<String>,
    error: Option<String>,
    player: Player,
}

impl RustVoiceApp {
    fn new() -> Self {
        let mut engine = SvEngine::new();
        // THE PRODUCT VOICE IS BOUNDED (owner ruling 2026-11-05 — the
        // shipped Win16 rows pop; presets::bias_fixed bounds all 20)
        engine.set_bias_fixed(true);
        let mut app = RustVoiceApp {
            engine,
            text: DEFAULT_TEXT.to_string(),
            personality: 0,
            vt: 0,
            rate_pct: 50,
            pitch_pct: 50,
            volume_pct: 70.0,
            info_rate: (50, 0),
            info_pitch: (50, 0),
            last: None,
            spectrum: Vec::new(),
            saved_to: None,
            error: None,
            player: Player::idle(),
        };
        app.apply_sliders();
        app
    }

    /// The selected preset row's own natural rate/pitch (L6 §A field keys:
    /// w2 = rate, w0 = pitch) — the MIT scalers' `natural` arguments.
    fn natural(&self) -> (i32, i32) {
        let p = self.engine.params().preset().params;
        (i32::from(p[2]), i32::from(p[0]))
    }

    /// SVSETPERSONALITY: the personality-first reset law loads the row's
    /// rate/pitch/inflection, so the sliders re-center at 50 % (neutral =
    /// the voice's own character).
    fn select_row(&mut self, row: i32) {
        if let Err(e) = self.engine.set_param(ParamId::Personality, row) {
            self.error = Some(format!("{e:?}"));
            return;
        }
        self.personality = row;
        self.vt = row;
        self.rate_pct = 50;
        self.pitch_pct = 50;
        self.apply_sliders();
        self.error = None;
    }

    /// The param model: percent slider → `rate_to_engine`/`pitch_to_engine`
    /// (relative to the SELECTED personality, clamped to the MIT domains)
    /// → SVSetRate/SVSetPitch. The scalers clamp, so `set_param` cannot
    /// reject — but the engine's own error surface is recorded if it ever
    /// does.
    fn apply_sliders(&mut self) {
        let (nat_r, nat_p) = self.natural();
        let r = rate_to_engine(self.rate_pct, nat_r);
        let p = pitch_to_engine(self.pitch_pct, nat_p);
        if let Err(e) = self.engine.set_param(ParamId::Rate, r) {
            self.error = Some(format!("{e:?}"));
        }
        if let Err(e) = self.engine.set_param(ParamId::Pitch, p) {
            self.error = Some(format!("{e:?}"));
        }
        self.info_rate = (self.rate_pct, r);
        self.info_pitch = (self.pitch_pct, p);
    }


    /// The APP output stage (not engine law): peak-normalize the render
    /// to `volume_pct% x 0.95` so no personality/utterance can blast or
    /// clip. Up-gain capped at 8x (never amplify near-silence).
    fn output_stage(&self, samples: &[f32]) -> Vec<f32> {
        let peak = samples.iter().fold(0.0f32, |a, &v| a.max(v.abs()));
        let target = (self.volume_pct / 100.0) * 0.95;
        let scale = if peak > 1e-6 {
            (target / peak).min(8.0)
        } else {
            1.0
        };
        samples.iter().map(|&v| v * scale).collect()
    }

    fn speak(&mut self) {
        if self.player.playing() {
            return; // one utterance at a time
        }
        match self.engine.speak(&self.text, &VoiceSpec::default()) {
            Ok(audio) => {
                let out = self.output_stage(&audio.samples);
                self.spectrum = spectrum(&out, SPECTRUM_BINS);
                self.saved_to = None;
                self.error = None;
                self.player.play(out, audio.sample_rate);
                self.last = Some(audio);
            }
            Err(e) => self.error = Some(e),
        }
    }

    fn save_wav(&mut self) {
        let Some(audio) = &self.last else { return };
        let out = self.output_stage(&audio.samples);
        let name = format!(
            "rustvoicetts-{}.wav",
            PRESETS_WIN16[self.personality as usize].name.to_lowercase().replace(' ', "-")
        );
        let path = std::path::Path::new(&name);
        match write_pcm_wav(path, &out, audio.sample_rate) {
            Ok(()) => self.saved_to = Some(name),
            Err(e) => self.error = Some(format!("save {name}: {e}")),
        }
    }

    fn status_line(&self) -> String {
        let (nat_r, nat_p) = self.natural();
        format!(
            "SoftVoice clone — event-parity vs the 1997 engine · personality {} (vt {}) · rate {} % → SVSetRate {} (natural {nat_r}, domain {RATE_MIN}..{RATE_MAX}) · pitch {} % → SVSetPitch {} (natural {nat_p}, domain {PITCH_MIN}..{PITCH_MAX}) · {} Hz mono, {} samples ({:.2} s)",
            PRESETS_WIN16[self.personality as usize].name,
            self.vt,
            self.info_rate.0,
            self.info_rate.1,
            self.info_pitch.0,
            self.info_pitch.1,
            DEFAULT_SAMPLE_RATE,
            self.last.as_ref().map_or(0, |a| a.samples.len()),
            self.last.as_ref().map_or(0.0, |a| a.samples.len() as f64 / f64::from(a.sample_rate)),
        )
    }

    fn play_line(&self) -> String {
        match self.player.snapshot() {
            PlayState::Idle => "audio: idle".into(),
            PlayState::Playing { pos, total, device } => {
                format!("audio: playing on {device} — {pos}/{total} samples")
            }
            PlayState::Stopped => "audio: stopped".into(),
            PlayState::Done { secs, device } => format!("audio: finished on {device} ({secs:.2} s)"),
            PlayState::Failed(e) => format!("audio FAILED: {e}"),
        }
    }
}

impl eframe::App for RustVoiceApp {
    fn ui(&mut self, ui: &mut egui::Ui, _frame: &mut eframe::Frame) {
        egui::CentralPanel::default().show(ui, |ui| {
            ui.heading("🎙 RustVoiceTTS");
            ui.separator();

            // 1. The text box + transport.
            egui::TextEdit::multiline(&mut self.text)
                .hint_text("Type something for Hollywood High…")
                .desired_rows(3)
                .desired_width(ui.available_width())
                .show(ui);
            ui.horizontal(|ui| {
                let speaking = self.player.playing();
                if ui.add_enabled(!speaking, egui::Button::new("▶ Speak")).clicked() {
                    self.speak();
                }
                if ui.add_enabled(speaking, egui::Button::new("■ Stop")).clicked() {
                    self.player.stop_playback();
                }
                if ui
                    .add_enabled(self.last.is_some(), egui::Button::new("💾 Save WAV"))
                    .clicked()
                {
                    self.save_wav();
                }
                if let Some(path) = &self.saved_to {
                    ui.weak(format!("saved → {path}"));
                }
            });
            ui.separator();

            // 2. The 20 Win16 personalities.
            ui.horizontal(|ui| {
                ui.label("Personality:");
                egui::ComboBox::from_id_salt("personality")
                    .selected_text(PRESETS_WIN16[self.personality as usize].name)
                    .width(160.0)
                    .show_ui(ui, |ui| {
                        for (i, p) in PRESETS_WIN16.iter().enumerate() {
                            if ui
                                .selectable_value(&mut self.personality, i as i32, p.name)
                                .clicked()
                            {
                                self.select_row(i as i32);
                            }
                        }
                    });
            });

            // 3. The Hollywood High cast row — the game's own vt mapping.
            ui.horizontal(|ui| {
                ui.label("HH cast:");
                for (name, vt) in CAST {
                    let row_idx = hwh_tts::voice::vox_personality(vt as u8)
                        .unwrap_or(0) as usize;
                    let row = PRESETS_WIN16[row_idx].name;
                    let btn = ui
                        .selectable_label(self.vt == vt, name)
                        .on_hover_text(format!("{name} = vt {vt} → {row}"));
                    if btn.clicked() {
                        self.select_row(row_idx as i32);
                        self.vt = vt;
                    }
                }
            });
            ui.separator();

            // 4. Rate/pitch — the engine's own param model.
            ui.label(format!("Rate: {} %", self.rate_pct));
            if ui
                .add(egui::Slider::new(&mut self.rate_pct, 0..=100).text("%"))
                .changed()
            {
                self.apply_sliders();
            }
            ui.weak(format!(
                "rate slider {} % → SVSetRate {} (natural {}, domain {RATE_MIN}..{RATE_MAX}, nat = preset w2)",
                self.info_rate.0, self.info_rate.1, self.natural().0
            ));
            ui.label(format!("Pitch: {} %", self.pitch_pct));
            if ui
                .add(egui::Slider::new(&mut self.pitch_pct, 0..=100).text("%"))
                .changed()
            {
                self.apply_sliders();
            }
            ui.weak(format!(
                "pitch slider {} % → SVSetPitch {} (natural {}, domain {PITCH_MIN}..{PITCH_MAX}, nat = preset w0)",
                self.info_pitch.0, self.info_pitch.1, self.natural().1
            ));
            // Volume — the APP output stage (the engine render is law-exact
            // and untouched; this only scales what you hear/save).
            ui.label(format!("Volume: {} %", self.volume_pct as i32));
            ui.add(egui::Slider::new(&mut self.volume_pct, 0.0..=100.0).text("%"));
            ui.weak(format!(
                "app output stage: peak-normalized to {:.2} — never clips",
                self.volume_pct / 100.0 * 0.95
            ));
            ui.separator();

            // 5. Waveform + spectrum strip of the last render.
            let width = (ui.available_width() - 8.0).max(100.0);
            let (wave_rect, _) =
                ui.allocate_exact_size(egui::vec2(width, 90.0), egui::Sense::hover());
            paint_wave(ui, wave_rect, self.last.as_ref());
            let (spec_rect, _) =
                ui.allocate_exact_size(egui::vec2(width, 64.0), egui::Sense::hover());
            paint_spectrum(ui, spec_rect, &self.spectrum, self.last.is_some());

            ui.separator();
            if let Some(e) = &self.error {
                ui.colored_label(egui::Color32::LIGHT_RED, format!("⚠ {e}"));
            }
            ui.with_layout(egui::Layout::bottom_up(egui::Align::LEFT), |ui| {
                ui.weak(self.play_line());
                ui.weak(self.status_line());
            });
        });
    }
}

/// The waveform painter: midline + per-pixel min/max envelope (the audio
/// editor look), or a dim placeholder before the first render.
fn paint_wave(ui: &egui::Ui, rect: egui::Rect, audio: Option<&SynthAudio>) {
    let painter = ui.painter_at(rect);
    painter.rect_filled(rect, 4.0, egui::Color32::from_rgb(16, 20, 28));
    let mid = (rect.top() + rect.bottom()) * 0.5;
    painter.line_segment(
        [egui::pos2(rect.left(), mid), egui::pos2(rect.right(), mid)],
        egui::Stroke::new(1.0, egui::Color32::from_rgb(40, 52, 64)),
    );
    let Some(audio) = audio else {
        painter.text(
            rect.center(),
            egui::Align2::CENTER_CENTER,
            "no render yet — press Speak",
            egui::FontId::proportional(14.0),
            egui::Color32::from_rgb(90, 100, 115),
        );
        return;
    };
    let stroke = egui::Stroke::new(1.0, egui::Color32::from_rgb(80, 220, 180));
    let width = rect.width().max(1.0) as usize;
    let half = rect.height() * 0.5 * 0.9;
    let env = envelope(&audio.samples, width);
    let segments: Vec<egui::Shape> = env
        .iter()
        .enumerate()
        .map(|(col, (lo, hi))| {
            let x = rect.left() + col as f32;
            egui::Shape::LineSegment {
                points: [egui::pos2(x, mid - hi * half), egui::pos2(x, mid - lo * half)],
                stroke,
            }
        })
        .collect();
    painter.extend(segments);
}

/// The spectrum strip: `bins` vertical bars, linear 0..Nyquist, height
/// normalized to the strip.
fn paint_spectrum(ui: &egui::Ui, rect: egui::Rect, bins: &[f32], has_render: bool) {
    let painter = ui.painter_at(rect);
    painter.rect_filled(rect, 4.0, egui::Color32::from_rgb(16, 20, 28));
    if !has_render || bins.is_empty() {
        painter.text(
            rect.center(),
            egui::Align2::CENTER_CENTER,
            "spectrum",
            egui::FontId::proportional(12.0),
            egui::Color32::from_rgb(90, 100, 115),
        );
        return;
    }
    let bw = rect.width() / bins.len() as f32;
    for (i, &m) in bins.iter().enumerate() {
        let h = m.clamp(0.0, 1.0) * (rect.height() - 4.0);
        let x = rect.left() + i as f32 * bw;
        painter.rect_filled(
            egui::Rect::from_min_size(
                egui::pos2(x + 0.5, rect.bottom() - h),
                egui::vec2(bw - 1.0, h),
            ),
            1.0,
            egui::Color32::from_rgb(110, 160, 250),
        );
    }
    painter.text(
        egui::pos2(rect.left() + 6.0, rect.top() + 4.0),
        egui::Align2::LEFT_TOP,
        "0 Hz",
        egui::FontId::proportional(11.0),
        egui::Color32::from_rgb(120, 130, 145),
    );
    painter.text(
        egui::pos2(rect.right() - 6.0, rect.top() + 4.0),
        egui::Align2::RIGHT_TOP,
        format!("{} Hz", DEFAULT_SAMPLE_RATE / 2),
        egui::FontId::proportional(11.0),
        egui::Color32::from_rgb(120, 130, 145),
    );
}

// ----------------------------------------------------------------------
// Save WAV + the headless smoke gate.
// ----------------------------------------------------------------------

/// Minimal RIFF PCM16 mono writer — the hwh-play-audio helper, copied
/// verbatim (the port's PCM16 law).
fn write_pcm_wav(path: &std::path::Path, samples: &[f32], rate: u32) -> Result<(), String> {
    let mut data = Vec::with_capacity(samples.len() * 2);
    for s in samples {
        let v = (s.clamp(-1.0, 1.0) * 32767.0) as i16;
        data.extend_from_slice(&v.to_le_bytes());
    }
    let mut f = Vec::with_capacity(44 + data.len());
    f.extend_from_slice(b"RIFF");
    f.extend_from_slice(&((36 + data.len()) as u32).to_le_bytes());
    f.extend_from_slice(b"WAVEfmt ");
    f.extend_from_slice(&16u32.to_le_bytes());
    f.extend_from_slice(&1u16.to_le_bytes()); // PCM
    f.extend_from_slice(&1u16.to_le_bytes()); // mono
    f.extend_from_slice(&rate.to_le_bytes());
    f.extend_from_slice(&(rate * 2).to_le_bytes()); // byte rate
    f.extend_from_slice(&2u16.to_le_bytes()); // block align
    f.extend_from_slice(&16u16.to_le_bytes()); // bits
    f.extend_from_slice(b"data");
    f.extend_from_slice(&(data.len() as u32).to_le_bytes());
    f.extend_from_slice(&data);
    std::fs::write(path, f).map_err(|e| e.to_string())
}

/// `--nogui <text> [--out FILE]`: render + write WAV + exit rc 0 (the
/// headless gate). rc 2 = usage; rc 1 = the engine's honest failure text.
fn nogui(args: &[String]) -> i32 {
    let mut text: Option<String> = None;
    let mut out = "rustvoicetts-smoke.wav".to_string();
    let mut i = 0;
    while i < args.len() {
        match args[i].as_str() {
            "--out" if i + 1 < args.len() => {
                out = args[i + 1].clone();
                i += 2;
            }
            _ => {
                text = Some(args[i].clone());
                i += 1;
            }
        }
    }
    let Some(text) = text else {
        eprintln!("usage: rustvoicetts --nogui <text> [--out FILE]");
        return 2;
    };
    let app = RustVoiceApp::new();
    match app.engine.speak(&text, &VoiceSpec::default()) {
        Ok(audio) => {
            match write_pcm_wav(std::path::Path::new(&out), &audio.samples, audio.sample_rate) {
                Ok(()) => {
                    println!(
                        "rustvoicetts --nogui: OK — {} Hz mono, {} samples ({:.2} s) → {}",
                        audio.sample_rate,
                        audio.samples.len(),
                        audio.samples.len() as f64 / f64::from(audio.sample_rate),
                        out
                    );
                    0
                }
                Err(e) => {
                    eprintln!("rustvoicetts --nogui: write {out} failed: {e}");
                    1
                }
            }
        }
        Err(e) => {
            eprintln!("rustvoicetts --nogui: engine: {e}");
            1
        }
    }
}

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    if args.first().map(String::as_str) == Some("--nogui") {
        std::process::exit(nogui(&args[1..]));
    }
    let native = eframe::NativeOptions {
        viewport: egui::ViewportBuilder::default()
            .with_title("RustVoiceTTS")
            .with_inner_size([740.0, 620.0]),
        ..Default::default()
    };
    if let Err(e) = eframe::run_native(
        "RustVoiceTTS",
        native,
        Box::new(|_cc| Ok(Box::new(RustVoiceApp::new()))),
    ) {
        eprintln!("rustvoicetts: GUI failed: {e}");
        std::process::exit(1);
    }
}
