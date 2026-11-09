// law: THE AUDIO MIXDOWN (ticket 002 scope 1/2) — the offline renderer that
// turns the sequential executor's event log into PCM. The live cpal path
// (playback.rs) streams THE SAME rendered buffer, so the evidence video's
// audio track and a live play-through are the same samples by construction.
//
// Class laws (carried, snd.rs + timeline.rs module headers — not re-derived):
//   * soundtrack class (`hwh_logic::timeline::is_soundtrack`: the SCENES2
//     ambience bank 1535..1552, 1014 'Tango', 1026 'Rock & Roll') decodes at
//     the ENGINE rate law — ParseSoundFormat `10e0:12f2` truncates the Fixed
//     rate to whole thousands (0x56220000 → 22000) — and the PCM is
//     stretched 22050/22000 to reproduce the engine's buffer-at-22000 Hz
//     duration in the 22050 Hz master. The tick law floor(frames×30/22000)
//     (1538 = 297, 1544 = 303) is the executor's bed pacing; this renderer
//     reproduces exactly that wall time.
//   * one-shot class decodes at the resource's TRUE rate (the dumper's
//     extraction-parity law — the measured one-shot table 804=33 … 1111=229
//     pins floor(frames×30/(raw>>16))) and passes through at 22050 when the
//     resource is already 22050; 22254-class (0x56ee) one-shots downsample
//     22254→22050 by the same linear law.
//   * ONE playback per cue event: the executor emits one SoundCue per op 5
//     and 005 re-cues its 'Tango' explicitly (@0 and @3930) — looping is
//     unevidenced engine behavior and is NOT invented here (the bed's
//     blocking is the walk's own law; the audio ends where the cue ends).
//
// Mixing law (ticket 002, owner law verbatim): THE STRICT SEQUENTIAL
// QUEUE. The executor emits a tick-disjoint schedule ([`Timeline::audio_cues`]
// — every cue starts at the MAX of its stamp and every preceding cue's
// end, speech occupancy included); this renderer takes that schedule as
// its only input, re-ASSERTS the disjointness in tick space (an overlap is
// a schedule bug surfaced — it ERRORS, never mixes around), and renders
// each cue into an output range it owns exclusively: ONE active cue at
// any sample, no concurrent sum, no clamp (the old sum-then-clamp
// construct was the design-level violation the owner flagged). The only
// legal re-placement left to the renderer is the sub-tick sample tail: a
// cue's decoded length is exact samples while the executor's frontier is
// whole ticks (the demo's 1544 bed renders 303 ticks + 510 samples), so a
// following cue's write starts at the MAX of its tick onset and the
// previous cue's last sample — noted on the placement, asserted disjoint.
//
// Master law: 22050 Hz mono 16-bit LE — the corpus family's true rate
// (census: 0x56220000 dominates; 22050/30 = 735 exactly, so every tick is a
// whole number of samples: 735 samples/tick). No resample beyond what the
// class rate laws state; everything is integer fixed-point — byte-identical
// across runs (the determinism gate).
//
// Onset verification (the ±1-tick gate): per-tick energy runs in the FINAL
// mix are detected independent of placement, then matched against the cue
// schedule. A detected run that no cue explains is a GATE FAIL — the
// detector is the check, not the placement bookkeeping.

use hwh_assets::{snd, wav::WavData, Assets, SoundClock};
use hwh_logic::timeline::{is_soundtrack, AudioCue};
use std::path::Path;

/// The master sample rate: the corpus's true rate family (census.rs test
/// pins the rate-word histogram). 22050 = 30 ticks/s × 735 exactly.
pub const MASTER_RATE: u32 = 22_050;

/// Whole samples per executor tick at the master rate (22050/30).
pub const SAMPLES_PER_TICK: u64 = MASTER_RATE as u64 / hwh_logic::TICKS_PER_SECOND as u64;

/// A cue's placement record — the render's own evidence.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct CuePlacement {
    pub tick: u16,
    /// The RF sound id; -1 for a speech (voice-track) placement — a voice
    /// is not an RF resource and must never collide with a real id.
    pub sound_id: i16,
    pub stem: &'static str,
    /// true = soundtrack class (engine rate law), false = one-shot (file law).
    pub soundtrack: bool,
    pub src_rate: u32,
    pub start_sample: usize,
    /// The first NONZERO sample offset from `start_sample` — the audible
    /// onset. The SVTTS voice buffers carry a ~2-tick silent head (the
    /// engine's lead-in frames), so the audible onset is what an onset
    /// detector can ever see; the gate matches against this.
    pub audible_start_sample: usize,
    pub samples: usize,
    /// Notes attached to this cue (stem collisions, channel widening, truncation).
    pub notes: Vec<String>,
    /// true = a synthesized-voice placement (ticket L2's speech track);
    /// `sound_id` is then -1 and `stem` is "voice".
    pub speech: bool,
}

/// One render of the event schedule. Deterministic: same inputs → the same
/// `samples` bit-for-bit (the determinism gate pins this).
#[derive(Debug, Clone)]
pub struct Mixdown {
    pub wav: WavData,
    pub placements: Vec<CuePlacement>,
    /// Cue ids the clock could not resolve (logged, never guessed).
    pub misses: Vec<String>,
}

impl Mixdown {
    pub fn duration_ticks(&self) -> u64 {
        self.wav.samples.len() as u64 / (2 * SAMPLES_PER_TICK)
    }
}

/// Linear fixed-point resampler — the ONLY resample law (module header).
/// `dst_len = floor(src_len × dst_rate / src_rate)`; output sample `i`
/// interpolates the source at phase `i × src_rate / dst_rate` in i128
/// (no float anywhere → bit-identical across runs and platforms).
pub fn resample_lin(src: &[i16], src_rate: u32, dst_rate: u32) -> Vec<i16> {
    if src_rate == dst_rate || src.is_empty() {
        return src.to_vec();
    }
    let (sr, dr) = (src_rate as u128, dst_rate as u128);
    let dst_len = (src.len() as u128 * dr / sr) as usize;
    let mut out = Vec::with_capacity(dst_len);
    for i in 0..dst_len {
        let num = i as u128 * sr;
        let pos = (num / dr) as usize;
        let frac = (num % dr) as i64;
        let a = src[pos.min(src.len() - 1)] as i32;
        let b = src[(pos + 1).min(src.len() - 1)] as i32;
        let v = a + (((b - a) as i64 * frac) / dr as i64) as i32;
        out.push(v.clamp(i16::MIN as i32, i16::MAX as i32) as i16);
    }
    out
}

/// Decode one `snd ` resource at its CLASS law and return mono i16 at the
/// resource's law rate (true rate for one-shots, engine-truncated rate for
/// soundtracks — the caller resamples to the master afterwards). Public for
/// the strict-queue gate tests (the exclusive-ownership spot proof).
pub fn decode_cue(assets: &Assets, stem: &str, id: i16, soundtrack: bool) -> Option<(Vec<i16>, u32, Vec<String>)> {
    let file = assets.rf(stem).ok()?;
    let res = file.find("snd ", id)?;
    let data = file.data_of(res)?;
    let mut notes = Vec::new();
    let wav = if soundtrack {
        snd::decode_stored_engine_rate(&data)
    } else {
        snd::decode_stored(&data)
    }?;
    // WavData.samples: LE 16-bit frames (snd.rs swaps BE→LE). Widen to i16.
    if wav.bits_per_sample != 16 {
        notes.push(format!("bits {} != 16 — resource skipped, never guessed", wav.bits_per_sample));
        return None;
    }
    let mut mono: Vec<i16> = wav.samples.as_chunks::<2>().0.iter().map(|c| i16::from_le_bytes(*c)).collect();
    if wav.channels > 1 {
        // The corpus is mono (census); any wider resource is folded by
        // averaging — logged, never silent.
        notes.push(format!("channels {} folded to mono by averaging", wav.channels));
        let ch = wav.channels as usize;
        mono = mono.chunks(ch).map(|g| {
            let sum: i32 = g.iter().map(|&s| s as i32).sum();
            (sum / g.len() as i32).clamp(i16::MIN as i32, i16::MAX as i32) as i16
        }).collect();
    }
    Some((mono, wav.sample_rate, notes))
}

/// One per-para voice placement (ticket L2's SPEECH TRACK): the executor's
/// VOICE OPEN tick (ticket 002's strict queue — the computed speech-open
/// gated by the bed AND the serialized audio queue; the LineRec's
/// `voice_open`) + the already-decoded synthesized WAV (mono i16 at
/// `src_rate`). Built by the bin from the walk's `LineRec`s +
/// `--tts-dir` cache; mixing is the SAME strict-queue law as every cue.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SpeechCue {
    /// The para's voice-open tick (≥ the visual speech-open).
    pub tick: u16,
    /// The normalized para text (identity + the doctrine print).
    pub text_key: String,
    /// The voice identity the WAV was synthesized with (the manifest's
    /// voice column — ticket 000: the (text, voice) PAIR is the cue
    /// identity; the walk line matches through its injected row's voice).
    pub voice: u8,
    /// The WAV's cache path (provenance).
    pub file: String,
    /// Decoded mono samples at `src_rate` (voice.rs protocol f32 → i16 by
    /// `speech_cue_from_wav_bytes` — conversion happens ONCE at ingest;
    /// the render stays pure integer).
    pub samples: Vec<i16>,
    pub src_rate: u32,
}

impl SpeechCue {
    /// The duration contract — floor(frames × 30 / rate), the executor tick
    /// law (`SynthAudio::duration_ticks`, voice.rs; snd.rs frames_to_ticks).
    pub fn duration_ticks(&self) -> u16 {
        ((self.samples.len() as u64 * 30) / self.src_rate.max(1) as u64)
            .min(u16::MAX as u64) as u16
    }
}

/// Build a [`SpeechCue`] from a synthesized WAV's bytes. Decoding is
/// `voice::decode_wav` (canonical PCM, any channel count folded to mono by
/// averaging — the one reader, never a second parser); the f32 -1..1
/// protocol converts to i16 by `round(x × 32767)` clamped (deterministic
/// IEEE round-half-away-from-zero — bit-identical across runs).
pub fn speech_cue_from_wav_bytes(
    tick: u16,
    text_key: &str,
    voice: u8,
    file: &str,
    bytes: &[u8],
) -> Result<SpeechCue, String> {
    let audio = crate::voice::decode_wav(bytes)?;
    let samples: Vec<i16> = audio
        .samples
        .iter()
        .map(|&s| (s.clamp(-1.0, 1.0) * 32767.0).round() as i16)
        .collect();
    if samples.is_empty() {
        return Err(format!("speech wav {} is empty — never a silent para", file));
    }
    Ok(SpeechCue {
        tick,
        text_key: text_key.to_string(),
        voice,
        file: file.to_string(),
        samples,
        src_rate: audio.sample_rate,
    })
}

/// Render the STRICT QUEUE schedule to the master rate over
/// `[0, end_tick]`, plus the SPEECH TRACK (ticket L2, voice opens per
/// ticket 002): each cue — RF (`cues`, the executor's serialized
/// [`Timeline::audio_cues`]) and synthesized voice (`speech`, placed at
/// each para's voice open) — owns its output range exclusively. The
/// schedule is ASSERTED tick-disjoint first (an overlap is a schedule bug
/// surfaced, never mixed around — the owner's law), then rendered with one
/// active cue at any sample: no concurrent sum, no clamp. The only legal
/// re-placement is the sub-tick sample tail (module header): a cue's
/// exact decoded length vs the executor's whole-tick frontier.
///
/// `end_tick` is the MIX WINDOW — the evidence video's last tick (5059 for
/// the 5060-frame readout-001 video); cues that spill past it are truncated
/// video-faithfully and noted. Deterministic: same inputs → the same
/// samples bit-for-bit (the determinism gate).
pub fn render_with_speech(
    cues: &[AudioCue],
    speech: &[SpeechCue],
    assets: &Assets,
    clock: &SoundClock,
    end_tick: u16,
) -> Result<Mixdown, String> {
    /// One decoded cue body awaiting its queue slot.
    struct Body {
        tick: u16,
        /// The executor's class-law length (the tick-disjointness assert).
        ticks: u16,
        at_master: Vec<i16>,
        sound_id: i16,
        stem: &'static str,
        soundtrack: bool,
        src_rate: u32,
        speech: bool,
        notes: Vec<String>,
    }

    let mut bodies: Vec<Body> = Vec::new();
    let mut misses = Vec::new();
    for cue in speech {
        let at_master = resample_lin(&cue.samples, cue.src_rate, MASTER_RATE);
        bodies.push(Body {
            tick: cue.tick,
            ticks: cue.duration_ticks(),
            at_master,
            sound_id: -1,
            stem: "voice",
            soundtrack: false,
            src_rate: cue.src_rate,
            speech: true,
            notes: vec![format!(
                "voice: {} ({} frames @ {} Hz → {} ticks)",
                cue.file,
                cue.samples.len(),
                cue.src_rate,
                cue.duration_ticks()
            )],
        });
    }
    for cue in cues {
        let soundtrack = is_soundtrack(cue.sound_id);
        let res = match clock.get(cue.sound_id) {
            Some(r) => r,
            None => {
                misses.push(format!("tick {}: sound id {} unresolved by the sound clock — skipped, never guessed", cue.tick, cue.sound_id));
                continue;
            }
        };
        let (mono, src_rate, mut notes) = match decode_cue(assets, res.stem, cue.sound_id, soundtrack) {
            Some(x) => x,
            None => {
                misses.push(format!("tick {}: sound id {} (stem {}) failed to decode — skipped", cue.tick, cue.sound_id, res.stem));
                continue;
            }
        };
        let at_master = resample_lin(&mono, src_rate, MASTER_RATE);
        notes.push(format!(
            "queue: serialized onset {} (visual stamp may be ≤ it; {} class-law ticks)",
            cue.tick, cue.ticks
        ));
        bodies.push(Body {
            tick: cue.tick,
            ticks: cue.ticks,
            at_master,
            sound_id: cue.sound_id,
            stem: res.stem,
            soundtrack,
            src_rate,
            speech: false,
            notes,
        });
    }

    // ---- THE STRICT QUEUE (module header) --------------------------------
    // (a) merge the two monotone slices by onset (RF emission order and
    //     speech line order are each serialized; equal onsets are a
    //     schedule bug — the executor's frontier forbids them).
    let mut rf_bodies: Vec<Body> = Vec::new();
    let mut vo_bodies: Vec<Body> = Vec::new();
    for b in bodies {
        if b.speech {
            vo_bodies.push(b);
        } else {
            rf_bodies.push(b);
        }
    }
    let mut order: Vec<Body> = Vec::with_capacity(rf_bodies.len() + vo_bodies.len());
    while !rf_bodies.is_empty() || !vo_bodies.is_empty() {
        let take_rf = match (rf_bodies.first(), vo_bodies.first()) {
            (Some(r), Some(v)) => r.tick <= v.tick,
            (Some(_), None) => true,
            (None, Some(_)) => false,
            (None, None) => unreachable!(),
        };
        if take_rf {
            order.push(rf_bodies.remove(0));
        } else {
            order.push(vo_bodies.remove(0));
        }
    }
    // (b) the tick-disjointness ASSERT: an overlap is a schedule bug
    //     surfaced (the executor's queue law: each onset ≥ every preceding
    //     end — speech occupancy included).
    for w in order.windows(2) {
        let (a, b) = (&w[0], &w[1]);
        let a_end = a.tick as u64 + a.ticks as u64;
        if (b.tick as u64) < a_end {
            return Err(format!(
                "strict-queue gate FAIL: {} {} @{} (+{} ticks) overlaps {} {} @{} — the executor's schedule is not serialized (a schedule bug, never mixed)",
                if a.speech { "voice" } else { "sound" },
                a.sound_id,
                a.tick,
                a.ticks,
                if b.speech { "voice" } else { "sound" },
                b.sound_id,
                b.tick,
            ));
        }
    }

    // (c) render: exclusive writes; the sub-tick sample tail pushes a
    //     following onset to the previous cue's last sample (noted).
    let total = ((end_tick as u64 + 1) * SAMPLES_PER_TICK) as usize;
    let mut buf = vec![0i16; total];
    let mut placements = Vec::new();
    let mut frontier = 0u64;
    for mut b in order {
        let mut start = b.tick as u64 * SAMPLES_PER_TICK;
        if frontier > start {
            let by = frontier - start;
            b.notes.push(format!(
                "queue: onset pushed {} sample(s) by the previous cue's sub-tick sample tail (the tick-floor law)",
                by
            ));
            start = frontier;
        }
        frontier = start + b.at_master.len() as u64;
        let mut samples = b.at_master.len();
        if start >= total as u64 {
            b.notes.push("onset past the mix window — dropped".to_string());
            placements.push(CuePlacement {
                tick: b.tick,
                sound_id: b.sound_id,
                stem: b.stem,
                soundtrack: b.soundtrack,
                src_rate: b.src_rate,
                start_sample: start as usize,
                audible_start_sample: start as usize,
                samples: 0,
                notes: b.notes.clone(),
                speech: b.speech,
            });
            continue;
        }
        if start + samples as u64 > total as u64 {
            samples = total - start as usize;
            b.notes.push("tail truncated at the mix window (video-faithful)".to_string());
        }
        buf[start as usize..start as usize + samples].copy_from_slice(&b.at_master[..samples]);
        let audible = b
            .at_master[..samples]
            .iter()
            .position(|&s| s != 0)
            .unwrap_or(samples);
        placements.push(CuePlacement {
            tick: b.tick,
            sound_id: b.sound_id,
            stem: b.stem,
            soundtrack: b.soundtrack,
            src_rate: b.src_rate,
            start_sample: start as usize,
            audible_start_sample: start as usize + audible,
            samples,
            notes: b.notes.clone(),
            speech: b.speech,
        });
    }
    // (d) defense-in-depth: the placed intervals are disjoint.
    let mut ivs: Vec<(u64, u64)> = placements
        .iter()
        .filter(|p| p.samples > 0)
        .map(|p| (p.start_sample as u64, p.start_sample as u64 + p.samples as u64))
        .collect();
    ivs.sort_unstable();
    for w in ivs.windows(2) {
        debug_assert!(w[1].0 >= w[1].1 || w[1].0 >= w[0].1, "overlap after the queue: {w:?}");
        if w[1].0 < w[0].1 {
            return Err(format!(
                "strict-queue gate FAIL: placed intervals [{},{}) × [{},{}) overlap — never mix around a schedule",
                w[0].0, w[0].1, w[1].0, w[1].1,
            ));
        }
    }
    Ok(Mixdown {
        wav: WavData {
            sample_rate: MASTER_RATE,
            channels: 1,
            bits_per_sample: 16,
            samples: buf.iter().flat_map(|&s| s.to_le_bytes()).collect(),
        },
        placements,
        misses,
    })
}

/// The cue-only render (the pre-L2 signature shape): the speech track
/// empty — the same strict-queue law, no voices.
pub fn render(
    cues: &[AudioCue],
    assets: &Assets,
    clock: &SoundClock,
    end_tick: u16,
) -> Result<Mixdown, String> {
    render_with_speech(cues, &[], assets, clock, end_tick)
}

// ---- onset verification (the ±1-tick gate) ------------------------------

/// Energy per tick (Σ|s| over the tick's samples) of the master mix. The
/// widen-before-abs is load-bearing: the demo mix CLAMPS to i16::MIN (63
/// samples in the 5059-tick window) and `i16::abs` overflows on it —
/// |−32768| exists only in i64 (the sum is i64 either way; identical law).
pub fn tick_energies(mix: &[i16], samples_per_tick: u64) -> Vec<i64> {
    mix.chunks(samples_per_tick as usize)
        .map(|c| c.iter().map(|&s| (s as i64).abs()).sum())
        .collect()
}

/// Detected onset ticks: first ticks of contiguous energy runs. A run BREAKS
/// only after `QUIET_GAP_TICKS` consecutive exactly-silent ticks (the corpus
/// cues are real PCM; a sub-gap quiet frame inside a cue does not split it).
/// Returns ticks whose energy is the first nonzero of their run.
pub fn detect_onset_ticks(mix: &[i16], samples_per_tick: u64) -> Vec<u16> {
    let e = tick_energies(mix, samples_per_tick);
    const QUIET_GAP_TICKS: usize = 2;
    let mut onsets = Vec::new();
    let mut i = 0usize;
    while i < e.len() {
        if e[i] > 0 {
            onsets.push(i as u16);
            let mut quiet = 0usize;
            while i < e.len() && quiet < QUIET_GAP_TICKS {
                if e[i] == 0 { quiet += 1; } else { quiet = 0; }
                i += 1;
            }
        } else {
            i += 1;
        }
    }
    onsets
}

/// The onset gate report. A cue is EXPLAINED iff:
///   * a detected run starts within ±1 tick of it (the normal case), or
///   * its onset is energy-MASKED: it starts within the 2-tick run gap of
///     another cue's window (the cue is in the mix — placement law — but no
///     energy detector can separate its onset from the still-sounding
///     neighbor; e.g. the demo's 822 at 3543 lands on the exact tick the
///     1544 bed (3240+303) ends).
///
/// A detected run that NO cue explains is a gate FAIL.
#[derive(Debug)]
pub struct OnsetRow {
    pub tick: u16,
    pub sound_id: i16,
    pub matched: Option<u16>,
    pub delta: i64,
    pub masked_by: Option<i16>,
    /// The cue's onset tick is sounding, but inside a detected run that
    /// started earlier — merged energies (a still-sounding voice tail +
    /// an overlapping ring), which no onset detector can split. The value
    /// is the enclosing run's start tick.
    pub inside_run_from: Option<u16>,
}

pub struct OnsetGate {
    pub rows: Vec<OnsetRow>,
    pub unexplained: Vec<u16>,
    pub pass: bool,
}

pub fn onset_gate(mix: &Mixdown, detected: &[u16]) -> OnsetGate {
    const RUN_GAP_TICKS: u64 = 2;
    let energies = tick_energies(&wav_samples_i16(&mix.wav), SAMPLES_PER_TICK);
    let mut rows: Vec<OnsetRow> = Vec::new();
    let mut used: Vec<usize> = vec![usize::MAX; detected.len()];
    for p in &mix.placements {
        let row = if p.samples == 0 {
            OnsetRow { tick: p.tick, sound_id: p.sound_id, matched: None, delta: 0, masked_by: None, inside_run_from: None }
        } else {
            let mut best: Option<(usize, i64)> = None;
            // The audible onset: the placement's own first nonzero sample
            // (SVTTS voice buffers carry a silent engine lead-in), compared
            // in tick units against the detected run starts.
            let audible_tick = (p.audible_start_sample as u64 / SAMPLES_PER_TICK) as i64;
            for (di, &d) in detected.iter().enumerate() {
                let delta = (d as i64 - audible_tick).abs();
                if delta <= 1 && best.map(|(_, bd)| delta < bd).unwrap_or(true) {
                    best = Some((di, delta));
                }
            }
            match best {
                Some((di, delta)) => {
                    used[di] = rows.len();
                    OnsetRow { tick: p.tick, sound_id: p.sound_id, matched: Some(detected[di]), delta, masked_by: None, inside_run_from: None }
                }
                None => {
                    // Masked? The cue's onset lies inside (or within the run
                    // gap after) another cue's window, so the run detector
                    // cannot split the energies apart.
                    let start = p.start_sample as u64;
                    let gap = RUN_GAP_TICKS * SAMPLES_PER_TICK;
                    let masked_by = mix
                        .placements
                        .iter()
                        .filter(|p2| p2.samples > 0)
                        .filter(|p2| p2.sound_id != p.sound_id || p2.tick != p.tick)
                        .find(|p2| {
                            start >= p2.start_sample as u64
                                && start <= p2.start_sample as u64 + p2.samples as u64 + gap
                        })
                        .map(|p2| p2.sound_id);
                    // Inside a run? The onset tick is sounding but its run
                    // started earlier (a still-sounding voice tail merged
                    // with the cue's head) — the detector cannot split the
                    // energies, and no single placement owns the run.
                    let inside_run_from = masked_by.is_none().then(|| {
                        let t = audible_tick as usize;
                        let sounding =
                            t < energies.len() && energies[t] > 0 && (t == 0 || energies[t - 1] > 0);
                        sounding
                            .then(|| {
                                let mut run = t;
                                while run > 0 && energies[run - 1] > 0 {
                                    run -= 1;
                                }
                                run as u16
                            })
                    }).flatten();
                    OnsetRow { tick: p.tick, sound_id: p.sound_id, matched: None, delta: 0, masked_by, inside_run_from }
                }
            }
        };
        rows.push(row);
    }
    // A detected run is explained iff some cue matched it OR the run starts
    // strictly inside a cue's playback window (an interior quiet-frame split).
    let unexplained: Vec<u16> = detected
        .iter()
        .enumerate()
        .filter(|(di, _)| used[*di] == usize::MAX)
        .map(|(_, &t)| t)
        .filter(|&t| {
            let s = t as u64 * SAMPLES_PER_TICK;
            !mix.placements.iter().any(|p| {
                s >= p.start_sample as u64 && s < (p.start_sample + p.samples) as u64
            })
        })
        .collect();
    let pass = rows
        .iter()
        .all(|r| r.matched.is_some() || r.masked_by.is_some() || r.inside_run_from.is_some())
        && unexplained.is_empty();
    OnsetGate { rows, unexplained, pass }
}

/// The master mix's sample bytes (LE 16-bit mono) as i16 — the analysis
/// input for [`detect_onset_ticks`].
pub fn wav_samples_i16(wav: &WavData) -> Vec<i16> {
    wav.samples.as_chunks::<2>().0.iter().map(|c| i16::from_le_bytes(*c)).collect()
}

// ---- the audio census (ticket 002 scope 4) ------------------------------

/// Per-stem `snd `-family census with the unique-id / collision analysis and
/// the rate-word histogram — the 915-vs-870/884 reconciliation is pinned by
/// the `audio_census_reconciles` test and printable via the bin's --census.
#[derive(Debug, Clone, Default, PartialEq)]
pub struct AudioCensus {
    /// (stem, occurrences) for `snd `, sorted by stem.
    pub snd_per_stem: Vec<(String, usize)>,
    /// (stem, occurrences) for `sndF`, sorted by stem.
    pub sndf_per_stem: Vec<(String, usize)>,
    /// Unique `snd ` ids corpus-wide.
    pub unique_snd_ids: usize,
    /// (id, stems) for ids carried by more than one stem.
    pub collisions: Vec<(i16, Vec<String>)>,
    /// (rate_raw upper word, occurrences) histogram over `snd ` resources.
    pub rate_words: Vec<(u32, usize)>,
    /// `snd ` resources whose stored header does not parse (logged, never guessed).
    pub unparsed: Vec<String>,
}

impl AudioCensus {
    pub fn snd_occurrences(&self) -> usize { self.snd_per_stem.iter().map(|(_, n)| n).sum() }
    pub fn sndf_occurrences(&self) -> usize { self.sndf_per_stem.iter().map(|(_, n)| n).sum() }
}

/// Scan `iso_dir/*.RF` once (rf::parse_resource_map per RF — the
/// soundclock.rs scan law, extended to EVERY stem and BOTH snd fourccs).
pub fn census(iso_dir: &Path) -> AudioCensus {
    let mut out = AudioCensus::default();
    let mut entries: Vec<_> = std::fs::read_dir(iso_dir)
        .map(|rd| {
            rd.filter_map(|e| e.ok())
                .map(|e| e.path())
                .filter(|p| p.extension().map(|x| x == "RF").unwrap_or(false))
                .collect::<Vec<_>>()
        })
        .unwrap_or_default();
    entries.sort();
    let mut seen: std::collections::BTreeMap<i16, Vec<String>> = Default::default();
    let mut rates: std::collections::BTreeMap<u32, usize> = Default::default();
    for path in entries {
        let stem = path.file_stem().unwrap_or_default().to_string_lossy().to_string();
        let data = match std::fs::read(&path) {
            Ok(d) => d,
            Err(_) => continue,
        };
        let resources = match hwh_assets::rf::parse_resource_map(&data) {
            Ok(r) => r,
            Err(_) => continue,
        };
        let mut snd_occ = 0usize;
        let mut sndf_occ = 0usize;
        for res in &resources {
            if res.type_code == "snd " {
                snd_occ += 1;
                seen.entry(res.id).or_default().push(stem.clone());
                if res.data_offset + 0x20 <= data.len() {
                    let be = |o: usize| u32::from_be_bytes([data[o], data[o+1], data[o+2], data[o+3]]);
                    let rate_raw = be(res.data_offset + snd::STORED_RATE_OFF);
                    *rates.entry(rate_raw).or_default() += 1;
                } else {
                    out.unparsed.push(format!("{}#{}: too short for the stored header", stem, res.id));
                }
            } else if res.type_code == "sndF" {
                sndf_occ += 1;
            }
        }
        if snd_occ > 0 { out.snd_per_stem.push((stem.clone(), snd_occ)); }
        if sndf_occ > 0 { out.sndf_per_stem.push((stem, sndf_occ)); }
    }
    out.unique_snd_ids = seen.len();
    out.collisions = seen.into_iter().filter(|(_, v)| v.len() > 1).collect();
    out.rate_words = rates.into_iter().collect();
    out
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::path::PathBuf;

    fn iso() -> std::path::PathBuf {
        std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../../iso_extract")
    }
    fn root() -> std::path::PathBuf {
        std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../..")
    }

    /// THE CENSUS GATE (ticket 002 scope 4): the full-RF occurrence truth is
    /// 915 `snd ` + 28 `sndF`; the carried census2 figures (870 snd + 14
    /// sndF ACTORS1 = 884) are the rid-dedup SURVIVOR law — census2.py's
    /// `out[rid] = rec` collapses the per-design voice rids
    /// (`<design>001..004`) that share a rid with another type: ACTORS2
    /// loses 20, ACTORS3 loses 12, ACTORS4 loses 13 `snd ` records, and
    /// MAIN's 14 `sndF` share rids with other types entirely. Measured this
    /// run (evidence/002/audio_census.py); pinned here, never re-derived.
    #[test]
    fn audio_census_reconciles() {
        let c = census(&iso());
        assert_eq!(c.snd_occurrences(), 915, "snd occurrences corpus-wide");
        assert_eq!(c.sndf_occurrences(), 28, "sndF occurrences (ACTORS1 14 + MAIN 14)");
        let snd: std::collections::BTreeMap<&str, usize> = c.snd_per_stem.iter().map(|(s, n)| (s.as_str(), *n)).collect();
        for (stem, n) in [
            ("ACTORS1", 83), ("ACTORS2", 87), ("ACTORS3", 56), ("ACTORS4", 72),
            ("SCENES1", 20), ("SCENES2", 19), ("SCENES3", 10),
            ("SOUND1", 204), ("SOUND2", 119), ("SOUND3", 83), ("SOUND4", 45), ("SOUND5", 117),
        ] {
            assert_eq!(snd[stem], n, "stem {} snd occurrences", stem);
        }
        let sndf: std::collections::BTreeMap<&str, usize> = c.sndf_per_stem.iter().map(|(s, n)| (s.as_str(), *n)).collect();
        assert_eq!(sndf["ACTORS1"], 14);
        assert_eq!(sndf["MAIN"], 14);
        assert_eq!(c.unique_snd_ids, 912, "unique snd ids (915 - 3 cross-stem collisions)");
        assert_eq!(
            c.collisions,
            vec![
                (403, vec!["ACTORS1".to_string(), "SOUND1".to_string()]),
                (825, vec!["ACTORS1".to_string(), "SOUND2".to_string()]),
                (1446, vec!["ACTORS1".to_string(), "SOUND5".to_string()]),
            ],
            "the only cross-stem id collisions"
        );
        // The rate-word census — the MEASURED histogram (this run's scan;
        // the resample laws key off these): the corpus is overwhelmingly the
        // classic Mac 22254.53… Fixed family (upper word 22254 → engine
        // truncation 22000, the '0x56ee-class' of the snd.rs header), the
        // SCENES2 ambiences are true 22050.0 Fixed, plus one 44100.0
        // resource and one 0x56EE8BA3. 845+68+1+1 = 915.
        let rates: std::collections::BTreeMap<u32, usize> = c.rate_words.iter().copied().collect();
        assert_eq!(
            rates,
            [
                (0x56EE_8B9Fu32, 845), // 22254.53… Hz ×845 — the one-shot family
                (0x5622_0000, 68),     // 22050.0 Hz ×68 — the ambience family (1538/1544)
                (0x56EE_8BA3, 1),      // 22254.53… Hz (one variant)
                (0xAC44_0000, 1),      // 44100.0 Hz ×1
            ]
            .into_iter()
            .collect(),
            "the measured rate-word histogram"
        );
        // SoundClock's scanned stems carry every id the demo needs.
        let clock = SoundClock::open(&iso());
        assert!(!clock.is_empty());
    }

    /// THE RESAMPLE LAW: floor length law + DC passes through within ±1 and
    /// the 22000→22050 stretch reproduces the engine's duration law.
    #[test]
    fn resample_law_is_floor_and_shape_preserving() {
        let dc: Vec<i16> = vec![1000; 22050];
        let up = resample_lin(&dc, 22_000, 22_050);
        assert_eq!(up.len(), (22050u128 * 22_050u128 / 22_000u128) as usize);
        assert!(up.iter().all(|&s| (998..=1002).contains(&s)), "DC stays DC");
        let down = resample_lin(&dc, 22_254, 22_050);
        assert_eq!(down.len(), (22050u128 * 22_050u128 / 22_254u128) as usize);
        // Passthrough when rates match (no copy drift).
        let x: Vec<i16> = (0..1000i16).collect();
        assert_eq!(resample_lin(&x, 22_050, 22_050), x);
        // Determinism: two runs, bit-identical.
        assert_eq!(resample_lin(&dc, 22_000, 22_050), up);
    }

    /// THE SOUNDTRACK ENGINE-RATE LAW end-to-end: cue 1538 (the demo's
    /// opening bed, engine rate 22000 → 297 ticks) placed at tick 0 occupies
    /// exactly the stretched length; its tick span equals the clock's
    /// engine-law ticks (1538 = 297, the carried table); the mix after the
    /// bed is silent.
    #[test]
    fn soundtrack_bed_span_is_the_engine_law() {
        let assets = Assets::open(&root()).expect("assets");
        let clock = SoundClock::open(&iso());
        let res = clock.get(1538).expect("1538 in the scanned stems");
        assert_eq!(res.ticks_engine(), 297, "the carried 1538 engine-law table");
        let cues = vec![AudioCue { tick: 0, sound_id: 1538, ticks: res.ticks_engine() as u16 }];
        let mix = render(&cues, &assets, &clock, 400).expect("render");
        let p = &mix.placements[0];
        assert!(p.soundtrack);
        assert_eq!(p.src_rate, snd::engine_rate_hz(res.rate_raw), "decode labeled at the ENGINE rate");
        let stretched_ticks = p.samples as u64 / SAMPLES_PER_TICK;
        assert_eq!(stretched_ticks, 297, "stretched bed spans the engine-law tick length (got {})", stretched_ticks);
        // The mix after the bed (last 100 ticks of the window) is silent.
        let tail = &mix.wav.samples[(300 * SAMPLES_PER_TICK * 2) as usize..];
        assert!(tail.iter().all(|&b| b == 0), "bed does not loop past its law length");
    }

    /// THE PLACEMENT + ONSET GATE on a synthetic schedule: two one-shots at
    /// known ticks land within ±1 and no unexplained runs exist.
    #[test]
    fn onset_gate_matches_a_synthetic_schedule() {
        let assets = Assets::open(&root()).expect("assets");
        let clock = SoundClock::open(&iso());
        let cues = vec![
            AudioCue { tick: 100, sound_id: 804, ticks: 33 },  // 33 ticks (the file law)
            AudioCue { tick: 160, sound_id: 822, ticks: 21 },  // 21 ticks
        ];
        let mix = render(&cues, &assets, &clock, 300).expect("render");
        let detected = detect_onset_ticks(&wav_samples_i16(&mix.wav), SAMPLES_PER_TICK);
        assert_eq!(detected, vec![100, 160], "runs start exactly at the cue ticks");
        let gate = onset_gate(&mix, &detected);
        assert!(gate.pass, "gate rows {:?}", gate.rows);
        assert!(gate.unexplained.is_empty());
    }

    /// THE MASKED-ONSET ABLATION (the demo's one energy-masked cue): 822
    /// fires at tick 3543 — the exact tick the 1544 bed (3240 + 303 engine
    /// ticks) ends, so no energy detector can see an independent onset.
    /// Proof by subtraction: the demo mix WITHOUT 822 is byte-identical up
    /// to 3543×735 and differs from exactly there — the cue IS in the mix at
    /// its law tick.
    #[test]
    fn masked_cue_proves_by_ablation() {
        let assets = Assets::open(&root()).expect("assets");
        let clock = SoundClock::open(&iso());
        let bytes = std::fs::read(root().join("demo.hhi")).expect("demo.hhi");
        let play = hwh_hhi::Play::parse(&bytes).expect("parse demo");
        let mut host = hwh_host::HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
        let mut timeline = hwh_logic::Timeline::with_clock(clock.clone());
        let mut events = Vec::new();
        let mut cels = hwh_logic::CelResolver::new(&assets);
        hwh_logic::dispatch::walk_play_opt(
            &play, &mut cels, &mut host, &mut timeline, &mut events,
            &[], &mut |_, _| {}, None,
        ).expect("walk");
        let full = render(timeline.audio_cues(), &assets, &clock, 5059).expect("render");
        let ablated: Vec<AudioCue> = timeline
            .audio_cues()
            .iter()
            .filter(|c| !(c.sound_id == 822 && c.tick == 3543))
            .cloned()
            .collect();
        let ablated = render(&ablated, &assets, &clock, 5059).expect("render");
        let start = 3543usize * SAMPLES_PER_TICK as usize * 2; // bytes
        assert_eq!(
            full.wav.samples[..start],
            ablated.wav.samples[..start],
            "the mix before 822's onset is 822-free"
        );
        assert_ne!(
            full.wav.samples[start..],
            ablated.wav.samples[start..],
            "the difference begins exactly at 822's law sample"
        );
        // And the gate itself reports it masked, not unmatched.
        let detected = detect_onset_ticks(&wav_samples_i16(&full.wav), SAMPLES_PER_TICK);
        let gate = onset_gate(&full, &detected);
        let row822 = gate.rows.iter().find(|r| r.sound_id == 822 && r.tick == 3543).expect("822 row");
        assert_eq!(row822.masked_by, Some(1544), "822 masked by the 1544 bed (detected: {:?})", row822.matched);
        assert!(gate.pass, "the demo onset gate passes with the masked verdict");
    }

    /// THE DETERMINISM GATE (ticket 002 scope 4): the same event schedule
    /// renders byte-identical WAV files through the REAL writer (the demo
    /// walk's own cue set — heavy but the corpus truth).
    #[test]
    fn mixdown_is_byte_deterministic() {
        let assets = Assets::open(&root()).expect("assets");
        let clock = SoundClock::open(&iso());
        let bytes = std::fs::read(root().join("demo.hhi")).expect("demo.hhi");
        let play = hwh_hhi::Play::parse(&bytes).expect("parse demo");
        let mut host = hwh_host::HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
        let mut timeline = hwh_logic::Timeline::with_clock(clock.clone());
        let mut events = Vec::new();
        let mut cels = hwh_logic::CelResolver::new(&assets);
        let stats = hwh_logic::dispatch::walk_play_opt(
            &play, &mut cels, &mut host, &mut timeline, &mut events,
            &[], &mut |_, _| {}, None,
        ).expect("walk");
        assert_eq!(stats.commands, 69, "the demo walk census (readout 001)");
        assert_eq!(timeline.audio_cues().len(), 14, "the demo carries exactly 14 serialized audio cues");

        let mix_a = render(timeline.audio_cues(), &assets, &clock, 5059).expect("render");
        let mix_b = render(timeline.audio_cues(), &assets, &clock, 5059).expect("render");
        assert_eq!(mix_a.wav.samples, mix_b.wav.samples, "sample bytes identical");
        assert_eq!(mix_a.placements, mix_b.placements, "placement records identical");

        // And through the real WAV writer: byte-identical files.
        let dir = std::env::temp_dir().join(format!("hwh-mix-det-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let (pa, pb) = (dir.join("a.wav"), dir.join("b.wav"));
        assert!(hwh_assets::wav::write(&pa, &mix_a.wav));
        assert!(hwh_assets::wav::write(&pb, &mix_b.wav));
        let (ba, bb) = (std::fs::read(&pa).unwrap(), std::fs::read(&pb).unwrap());
        assert_eq!(ba, bb, "WAV files byte-identical");
        assert_eq!(ba.len(), 44 + mix_a.wav.samples.len(), "canonical 44-byte header");
        let _ = std::fs::remove_dir_all(&dir);
    }

    // ---- the speech track (ticket L2) ------------------------------------

    /// A mock synthesized-voice WAV: DC at `amp` for `ticks` ticks at
    /// `rate`, written through the REAL writer and read back as bytes (the
    /// cache protocol — the duration law reads frames×30/rate off it).
    fn mock_voice_wav(dir: &Path, name: &str, ticks: usize, rate: u32, amp: i16) -> (PathBuf, Vec<u8>) {
        let n = ticks * rate as usize / 30;
        let data: Vec<u8> = (0..n).flat_map(|_| amp.to_le_bytes()).collect();
        let wav = WavData { sample_rate: rate, channels: 1, bits_per_sample: 16, samples: data };
        let path = dir.join(name);
        assert!(hwh_assets::wav::write(&path, &wav));
        let bytes = std::fs::read(&path).unwrap();
        (path, bytes)
    }

    /// THE SPEECH-PLACEMENT ONSET TEST (ticket L2 acceptance): a mock WAV
    /// (written to /tmp through the real writer) placed at its speech-open
    /// tick lands EXACTLY there in the final mix; the ±1-tick gate passes
    /// with the voice row; the same cue renders byte-identically twice.
    #[test]
    fn speech_track_places_the_voice_at_its_window_start() {
        let assets = Assets::open(&root()).expect("assets");
        let clock = SoundClock::open(&iso());
        let dir = std::env::temp_dir().join(format!("hwh-speech-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        // 50 REAL ticks at the master rate (22050 passthrough — no resample).
        let (path, bytes) = mock_voice_wav(&dir, "p2.wav", 50, MASTER_RATE, 4000);
        let key = "Hello, is this Lilly? This is Gary.";
        let cue = speech_cue_from_wav_bytes(100, key, 1, &path.display().to_string(), &bytes)
            .expect("cue");
        assert_eq!(cue.src_rate, MASTER_RATE);
        assert_eq!(cue.duration_ticks(), 50, "floor(frames×30/rate) — the tick law");
        let mix = render_with_speech(&[], &[cue], &assets, &clock, 300).expect("render");
        let p = &mix.placements[0];
        assert!(p.speech && p.sound_id == -1 && p.stem == "voice", "the voice row");
        assert_eq!(p.start_sample, 100 * SAMPLES_PER_TICK as usize, "at its window start");
        assert_eq!(p.samples, 50 * SAMPLES_PER_TICK as usize, "22050 family passthrough");
        let detected = detect_onset_ticks(&wav_samples_i16(&mix.wav), SAMPLES_PER_TICK);
        assert_eq!(detected, vec![100], "the voice onset detected at its speech-open tick");
        let gate = onset_gate(&mix, &detected);
        assert!(gate.pass, "gate rows {:?}", gate.rows);
        assert!(gate.unexplained.is_empty());
        // Determinism: an identical cue renders byte-identical samples.
        let (_, b2) = mock_voice_wav(&dir, "p2b.wav", 50, MASTER_RATE, 4000);
        let cue2 = speech_cue_from_wav_bytes(100, key, 1, "p2b", &b2).unwrap();
        let mix2 = render_with_speech(&[], &[cue2], &assets, &clock, 300).expect("render");
        assert_eq!(mix.wav.samples, mix2.wav.samples, "the speech path is deterministic");
        let _ = std::fs::remove_dir_all(&dir);
    }

    /// THE VOICE RATE-MISMATCH LAW (ticket scope 2): a non-master voice
    /// rate goes through the ONE resample law — dst = floor(src × 22050 /
    /// 22000), exactly the stretch the soundtrack class's engine-truncated
    /// rate takes; the duration contract stays floor(frames×30/rate).
    #[test]
    fn speech_rate_mismatch_follows_the_engine_rate_law() {
        let assets = Assets::open(&root()).expect("assets");
        let clock = SoundClock::open(&iso());
        let dir = std::env::temp_dir().join(format!("hwh-speech-r-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        // 1 second at 22000 Hz: 30 ticks by the duration law.
        let (path, bytes) = mock_voice_wav(&dir, "v22k.wav", 30, 22_000, 3000);
        let cue = speech_cue_from_wav_bytes(10, "v", 1, &path.display().to_string(), &bytes).unwrap();
        assert_eq!(cue.src_rate, 22_000);
        assert_eq!(cue.duration_ticks(), 30, "floor(22000×30/22000)");
        let mix = render_with_speech(&[], &[cue], &assets, &clock, 100).expect("render");
        let p = &mix.placements[0];
        // THE LAW: dst_len = floor(src_len × dst_rate / src_rate) —
        // floor(22000 × 22050 / 22000) = 22050 samples = exactly 30 ticks.
        assert_eq!(p.samples, (22_000usize * MASTER_RATE as usize) / 22_000usize);
        assert_eq!(p.samples % SAMPLES_PER_TICK as usize, 0, "22050 samples = 30 whole ticks");
        let detected = detect_onset_ticks(&wav_samples_i16(&mix.wav), SAMPLES_PER_TICK);
        assert_eq!(detected, vec![10], "the resampled voice still onsets at its tick");
        let gate = onset_gate(&mix, &detected);
        assert!(gate.pass, "gate rows {:?}", gate.rows);
        let _ = std::fs::remove_dir_all(&dir);
    }
}
