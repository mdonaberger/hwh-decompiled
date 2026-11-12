//! THE THEATER (round 48, the Tier-3 assembly): play the doc's movie
//! in the app — video frames + the mixdown through one cpal stream,
//! synced by the audio cursor (tick = cursor × 30 / device_rate; the
//! master is 22050 Hz mono — `hwh_app::mix::MASTER_RATE`).
//!
//! The pipeline is the evidence bins' own law, composed:
//!
//! ```text
//! 1. SYNTH   every para of para_voice_stream through the in-process
//!            SV clone (`SvVoiceEngine`) in its own character's voice
//!            (the personality pass-through law) → InjectedDuration
//!            rows (window = the REAL synthesized duration — the
//!            ticket-000 injection law: the product speaks every
//!            scripted line; unbound paras pace at sequential arrival)
//! 2. WALK A  walk_play_opt with the injected windows — no snapshots;
//!            keeps the timeline (serialized audio_cues) + stats.lines
//!            (voice_open per para) → the cue schedule + speech cues
//! 3. MIX     mix::render_with_speech(cues, speech) → Mixdown
//! 4. PLAY    playback::play_tracked → (stream, cursor) — sent to the
//!            GUI with Ready; the GUI owns the stream's lifetime
//! 5. WALK B  the SAME deterministic walk again with snapshot ticks
//!            0..=last_tick, streaming frames to the GUI
//! ```
//!
//! Walks are pure/deterministic (the hwh-logic determinism law), so
//! the two passes agree by construction. The frame channel is bounded
//! (90 planes ≈ 26 MB): if the GUI lags the walker blocks — a stall,
//! never unbounded memory. No audio device: playback continues on the
//! wall clock (status-noted) — the theater still renders.

use std::sync::atomic::Ordering;
use std::sync::mpsc::{self, Receiver, SyncSender};
use std::sync::Arc;
use std::time::Instant;

use hwh_app::mix::{self, SpeechCue, MASTER_RATE};
use hwh_app::playback::{self, Playing};
use hwh_app::voice::voice_engines::SvVoiceEngine;
use hwh_app::voice::{SynthAudio, VoiceEngine, VoiceSpec};
use hwh_assets::{Assets, SoundClock};
use hwh_hhi::Play;
use hwh_host::{HeadlessHost, Palette};
use hwh_logic::dispatch::walk_play_opt;
use hwh_logic::paras::{self, InjectedDuration, RuntimeWindows};
use hwh_logic::{CelResolver, Timeline, WalkProgress, TICKS_PER_SECOND};

/// One step of the theater's worker → GUI protocol.
pub enum TheaterMsg {
    /// Orchestrating progress (phase label, i, n).
    Progress { phase: &'static str, i: usize, n: usize },
    /// The mixdown is live; frames follow. `total_ticks` is the walk's
    /// last tick; `playing` carries the live stream (None = the silent
    /// wall-clock fallback — no device or audio off).
    Ready { total_ticks: u16, playing: Option<Playing> },
    /// One rendered stage frame at `tick` (the 640×455 index plane).
    Frame { tick: u16, plane: Vec<u8> },
    /// The frame stream is complete.
    Done,
    /// The worker failed (orchestration stops; the GUI shows it).
    Failed(String),
}

    /// The GUI-side theater state.
pub struct Theater {
    pub rx: Receiver<TheaterMsg>,
    /// Kept alive: dropping stops the audio.
    pub playing: Option<Playing>,
    pub total_ticks: u16,
    /// The doc's own stage compose at entry (GUI-5): painted while the
    /// frame stream is still empty, so the stage is never black during
    /// the synth + schedule walk.
    pub placeholder: Option<Vec<u8>>,
    /// Buffered frames in walk order (append-only; the GUI advances a
    /// head index — frames stay so scrub-back works).
    pub frames: Vec<(u16, Vec<u8>)>,
    /// The displayed frame index into `frames`.
    pub head: usize,
    /// The wall clock start (t₀ for the silent fallback).
    pub wall: Instant,
    /// THE SILENT FREEZE (round 209b): the elapsed span latched at
    /// pause; resume re-anchors `wall` to `now − pause_pos` so the
    /// wall clock STOPS with the head (no forward jump on resume).
    pub pause_pos: Option<std::time::Duration>,
    /// The audio lane's Ready landed (the cursor — live stream or the
    /// silent wall clock — is the display's master from here). Until
    /// then the display holds the frame frontier (GUI-5: no fake
    /// progress while the mix still renders).
    pub ready: bool,
    pub status: String,
    pub done: bool,
    pub failed: Option<String>,
}

impl Theater {
    /// The newest buffered frame's tick (the walk's live frontier).
    pub fn frontier_tick(&self) -> u16 {
        self.frames.last().map_or(0, |(tick, _)| *tick)
    }

    /// The currently displayed tick: the audio cursor when the stream
    /// is live, else the wall clock at the master rate.
    pub fn display_tick(&self) -> u16 {
        let per_tick = match &self.playing {
            Some(p) => (p.device_rate as u64 / TICKS_PER_SECOND as u64).max(1),
            None => MASTER_RATE as u64 / TICKS_PER_SECOND as u64,
        };
        let pos = match &self.playing {
            Some(p) => p.cursor.load(Ordering::Relaxed),
            None => {
                self.wall.elapsed().as_millis() as u64 * MASTER_RATE as u64 / 1000
            }
        };
        (pos / per_tick) as u16
    }

    /// Advance the head to the newest frame at/below `tick`. Returns
    /// true when the displayed frame changed.
    pub fn sync_head(&mut self, tick: u16) -> bool {
        let mut next = self.head;
        while next + 1 < self.frames.len() && self.frames[next + 1].0 <= tick {
            next += 1;
        }
        if next != self.head {
            self.head = next;
            true
        } else {
            false
        }
    }

    /// Drain pending worker messages (called each UI pass).
    pub fn pump(&mut self) {
        loop {
            match self.rx.try_recv() {
                Ok(TheaterMsg::Progress { phase, i, n }) => {
                    self.status = match phase {
                        "synth" => format!("synthesizing speech {}/{}…", i + 1, n),
                        "no-audio" => "no audio device — silent wall-clock playback".to_string(),
                        other => other.to_string(),
                    };
                }
                Ok(TheaterMsg::Ready { total_ticks, playing }) => {
                    self.total_ticks = total_ticks;
                    self.playing = playing;
                    self.wall = Instant::now();
                    self.ready = true;
                    if self.status.starts_with("synth") {
                        self.status.clear();
                    }
                }
                Ok(TheaterMsg::Frame { tick, plane }) => {
                    // Walk order is monotonic; the command arm may
                    // re-send a tick the surface arm already sent —
                    // replace in place when it does.
                    if let Some(last) = self.frames.last_mut() {
                        if last.0 == tick {
                            last.1 = plane;
                            continue;
                        }
                    }
                    self.frames.push((tick, plane));
                }
                Ok(TheaterMsg::Done) => {
                    self.done = true;
                    self.status = format!("{} frames buffered", self.frames.len());
                }
                Ok(TheaterMsg::Failed(e)) => {
                    self.failed = Some(e);
                    self.done = true;
                }
                Err(_) => return,
            }
        }
    }
}

/// The worker entry: build everything, then stream frames. Runs on a
/// plain thread; `tx` is the GUI channel.
pub fn run(play: Arc<Play>, assets: Assets, root: std::path::PathBuf, tx: SyncSender<TheaterMsg>, audio: bool) {
    if let Err(e) = run_inner(&play, &assets, &root, &tx, audio) {
        let _ = tx.send(TheaterMsg::Failed(e));
    }
}

fn run_inner(
    play: &Play,
    assets: &Assets,
    root: &std::path::Path,
    tx: &SyncSender<TheaterMsg>,
    audio: bool,
) -> Result<(), String> {
    let iso = root.join("iso_extract");
    let palette = Palette::from_realized(assets.realized());

    // 1. SYNTH — every scripted line in its own voice (the product
    // law: the engine voices all paras, injected at real durations).
    let engine = SvVoiceEngine::new();
    let stream = hwh_logic::dispatch::para_voice_stream(play);
    let mut durs: Vec<InjectedDuration> = Vec::with_capacity(stream.len());
    let mut audio_by_key: Vec<(String, u8, SynthAudio)> = Vec::with_capacity(stream.len());
    for (i, (text, vt, _is_direction)) in stream.iter().enumerate() {
        let _ = tx.send(TheaterMsg::Progress { phase: "synth", i, n: stream.len() });
        let spec = VoiceSpec { voice: u8::try_from(*vt).unwrap_or(1), rate: 0, pitch: 0 };
        let audio = engine
            .speak(text, &spec)
            .map_err(|e| format!("speech synth (para {}): {}", i + 1, e))?;
        let ticks = audio.duration_ticks();
        if ticks == 0 {
            return Err(format!(
                "para {} synthesized to 0 ticks (zero-time lines are a BUG)",
                i + 1
            ));
        }
        let key = paras::normalize_para_text(text);
        durs.push(InjectedDuration {
            key: key.clone(),
            voice: spec.voice,
            ticks: u16::try_from(ticks).unwrap_or(u16::MAX),
            file: "(theater live)".to_string(),
        });
        audio_by_key.push((key, spec.voice, audio));
    }
    let rw = RuntimeWindows::with_injections(None, &durs, "theater live")?;

    // 2. WALK A — the schedule walk (no snapshots).
    let mut cels = CelResolver::new(assets);
    let mut host = HeadlessHost::new(palette.clone());
    let mut timeline = Timeline::with_clock(SoundClock::open(&iso));
    timeline.set_duration_injections(rw.injection_map());
    let mut events = hwh_logic::EventLog::new();
    let stats = walk_play_opt(play, &mut cels, &mut host, &mut timeline, &mut events, &[], &mut |_, _| {}, Some(rw.clone()))
        .map_err(|e| format!("schedule walk: {}", e))?;
    let last_tick = stats.last_tick;

    // Speech cues: each voiced line at its voice_open (the strict-queue
    // law — the voice mixes from where it actually sounds). Pairing by
    // the line's own normalized key (LineRec.key, the walk's identity).
    let mut speech: Vec<SpeechCue> = Vec::new();
    for line in &stats.lines {
        let Some(tick) = line.voice_open else { continue };
        let Some(key) = &line.key else { continue };
        let Some((_, voice, audio)) = audio_by_key.iter().find(|(k, _, _)| k == key) else {
            continue;
        };
        speech.push(SpeechCue {
            tick,
            text_key: key.clone(),
            voice: *voice,
            file: "(theater live)".to_string(),
            // The f32 → i16 protocol conversion (voice.rs law, once at
            // ingest — the render stays pure integer).
            samples: audio
                .samples
                .iter()
                .map(|&x| (x * 32767.0).round().clamp(-32768.0, 32767.0) as i16)
                .collect(),
            src_rate: audio.sample_rate,
        });
    }

    // 3+4. THE AUDIO LANE (GUI-5): the mixdown + stream start ran INLINE
    // before the frame walk, so Ready (and every frame) waited on the
    // full synth → schedule-walk → mix chain (>20 s on demo.hhi) while
    // the GUI spun black. The mix renders on its own thread now and
    // reports Ready/Failed itself the moment it finishes — the audio
    // cursor never waits on the frame walk. The lane opens its own
    // asset/clock handles (Assets is not Clone) and speaks through the
    // same channel.
    let audio_cues = timeline.audio_cues().to_vec();
    if audio {
        let root = root.to_path_buf();
        let speech_mix = speech;
        let lane_tx = tx.clone();
        let lane = std::thread::Builder::new()
            .name("theater-audio".into())
            .spawn(move || {
                let mix = (|| -> Result<Option<playback::Playing>, String> {
                    let assets = Assets::open(&root).map_err(|e| format!("mixdown assets: {e}"))?;
                    let clock = SoundClock::open(&root.join("iso_extract"));
                    let md = mix::render_with_speech(&audio_cues, &speech_mix, &assets, &clock, last_tick)
                        .map_err(|e| format!("mixdown: {e}"))?;
                    Ok(match playback::play_tracked(&md.wav, None) {
                        Ok(p) => Some(p),
                        Err(_) => {
                            let _ = lane_tx.send(TheaterMsg::Progress { phase: "no-audio", i: 0, n: 0 });
                            None
                        }
                    })
                })();
                match mix {
                    Ok(playing) => {
                        let _ = lane_tx.send(TheaterMsg::Ready { total_ticks: last_tick, playing });
                    }
                    Err(e) => {
                        let _ = lane_tx.send(TheaterMsg::Failed(e));
                    }
                }
            });
        match lane {
            Ok(_) => {}
            Err(e) => return Err(format!("audio lane: {e}")),
        }
    } else {
        // The silent lane (audio=false): Ready now — the wall clock is
        // the display's master from here (the GUI's no-device law).
        let _ = tx.send(TheaterMsg::Ready { total_ticks: last_tick, playing: None });
    }

    // 5. WALK B — stream every tick's frame (bounded channel paces the
    // walker: if the GUI stops reading, send blocks — bounded memory).
    let mut cels = CelResolver::new(assets);
    let mut host = HeadlessHost::new(palette);
    let mut timeline = Timeline::with_clock(SoundClock::open(&iso));
    timeline.set_duration_injections(rw.injection_map());
    let mut events = hwh_logic::EventLog::new();
    let surface: Vec<u16> = (0..=last_tick).collect();
    let frame_walk = walk_play_opt(
        play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| {
            let tick = match p {
                WalkProgress::Command { tick, .. } => tick,
                WalkProgress::Surface { tick, .. } => tick,
            };
            // The command arm's frame is the post-apply state; the
            // surface arm re-writes the same tick — either is the
            // tick's truth (the --video law).
            let _ = tx.send(TheaterMsg::Frame { tick, plane: frame.plane().to_vec() });
        },
        Some(rw),
    )
    .map_err(|e| format!("frame walk: {e}"));
    if let Err(e) = frame_walk {
        let _ = tx.send(TheaterMsg::Failed(e));
        return Ok(());
    }
    // The frame stream is complete. The audio lane's Ready/Failed lands
    // whenever its mixdown finishes (the lane owns that report).
    let _ = tx.send(TheaterMsg::Done);
    Ok(())
}

/// Spawn the worker; returns the GUI-side handle + the join handle.
pub fn start(
    play: Arc<Play>,
    assets: Assets,
    root: std::path::PathBuf,
    audio: bool,
    placeholder: Option<Vec<u8>>,
) -> (Theater, std::thread::JoinHandle<()>) {
    let (tx, rx) = mpsc::sync_channel::<TheaterMsg>(90);
    let handle = std::thread::Builder::new()
        .name("theater".into())
        .spawn(move || run(play, assets, root, tx, audio))
        .expect("spawn theater thread");
    (
        Theater {
            rx,
            playing: None,
            total_ticks: 0,
            placeholder,
            frames: Vec::new(),
            head: 0,
            wall: Instant::now(),
            pause_pos: None,
            ready: false,
            status: "orchestrating…".to_string(),
            done: false,
            failed: None,
        },
        handle,
    )
}
