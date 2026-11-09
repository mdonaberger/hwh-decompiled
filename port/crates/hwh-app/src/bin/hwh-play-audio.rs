//! hwh-play-audio — THE AUDIO SURFACE (ticket 002): replay a play through
//! the sequential executor (the SAME walk every other surface uses), render
//! its SoundCue schedule to the mixdown master, verify the cue onsets in the
//! rendered WAV, and optionally stream the SAME buffer to a cpal device.
//!
//! Usage:
//!   hwh-play-audio <play.hhi> [--root DIR] [--end TICK]
//!                  [--mixdown FILE] [--audio] [--audio-device N]
//!                  [--list-devices] [--census] [--tts-cmd TEMPLATE]
//!                  [--quiet]
//!
//!   --mixdown FILE  render the mixdown (22050 Hz mono 16-bit WAV) to FILE.
//!   --schedule FILE write the SERIALIZED cue schedule (ticket 002's strict
//!                   queue) as TSV — one row per cue in emission order:
//!                   tick, end_tick, id, stem, class, ticks, samples; the
//!                   zero-overlap evidence the owner reads.
//!   --end TICK      the mix window's last tick — the evidence video's last
//!                   frame (the readout-001 demo video: 5059 = 5060 frames).
//!                   Default: the walk's last tick (cues that spill past it
//!                   are truncated and noted).
//!   --audio         play the rendered buffer through cpal in real time
//!                   (the live path consumes the SAME samples as the
//!                   mixdown — video audio == live audio by construction).
//!   --audio-device N  pick output device #N (see --list-devices).
//!   --list-devices  print the output devices and exit.
//!   --census        print the full-RF audio census (the 915/884
//!                   reconciliation) and exit.
//!   --lut FILE      the runtime para-window oracle (durations.json) for
//!                   non-demo plays — the hwh-play --lut law.
//!   --tts-dir DIR   the synthesized-speech cache (ticket L2): DIR/
//!                   manifest.tsv maps paras to per-para WAVs — the
//!                   contract is `text<TAB>voice<TAB>file` per line (`#`
//!                   comments, blank lines skipped; voice = the `Char:`
//!                   voiceType byte the WAV was synthesized with — the
//!                   personality pass-through, ticket 000; file is
//!                   resolved relative to DIR unless absolute). Each WAV's
//!                   REAL duration floor(frames×30/rate) — the
//!                   SynthAudio::duration_ticks law — REPLACES that para's
//!                   LUT window length; per ticket 002's strict queue the
//!                   window anchors at the para's VOICE OPEN (the
//!                   speech-open gated by the bed AND the serialized queue —
//!                   never the bare arrival), so the speech blocks its full
//!                   injected length from where it actually sounds (the
//!                   room bed plays in its entirety before the narrator).
//!                   The LUT stays the default for every non-injected para.
//!                   The voice track mixes at each para's voice-open tick.
//!                   Per-para mode lines print which law paced each para.
//!   --errata FILE   the ERRATA sidecar (ticket A3, opt-in; requires
//!                   --tts-dir): one corrected para per line,
//!                   `surface<TAB>source<TAB>file` — the walk-surface text
//!                   that misses BOTH the LUT and the manifest (the golden
//!                   transcription dropped an op-17 surface word), the
//!                   transcription identity the measurement belongs to, and
//!                   the cache WAV whose MEASURED duration (floor(
//!                   frames×30/rate), read here — never carried in the
//!                   sidecar) becomes the para's window. The voice cue
//!                   mixes at the para's voice open like any injected one.
//!   --tts-cmd TPL   configure the subprocess TTS engine (WAV over stdout;
//!                   {text} {voice} {rate} {pitch} placeholders). Without
//!                   it, the absent-DLL doctrine line prints and the demo
//!                   keeps its caption LUT replay (graceful skip).
//!
//! Exit codes: 0 = everything requested succeeded (the onset gate passed);
//! 1 = runtime failure (walk error, gate FAIL, cpal failure — message on
//! stderr, never a panic); 2 = usage/asset errors.
//!
//! law: the walk is dispatch::walk_play_opt with the REAL sound clock
//! (Timeline::with_clock) — the executor's own pacing (readout 001); the
//! mixdown classes follow the carried laws (mix.rs module header):
//! soundtrack = engine rate (`10e0:12f2` truncation), one-shot = file law,
//! one playback per cue (005 re-cues its 'Tango' explicitly — looping is
//! unevidenced and is not invented).

use hwh_app::mix;
use hwh_app::playback;
use hwh_app::voice::{doctrine_line, VoiceEngine};
use hwh_app::voice::voice_engines::{
    personality_after, personality_row_name, resolve_engine, CachedEngine, SynthesisCache,
    default_cache_dir,
};
use hwh_assets::{Assets, SoundClock};
use hwh_hhi::Play;
use hwh_host::{HeadlessHost, Palette};
use hwh_logic::{CelResolver, Timeline, TimelineEvent};
use std::path::{Path, PathBuf};

fn resolve_root(rest: &[String]) -> Result<PathBuf, String> {
    let mut root: Option<PathBuf> = None;
    let mut it = rest.iter();
    while let Some(a) = it.next() {
        if a == "--root" {
            root = Some(PathBuf::from(it.next().ok_or("--root needs a value")?));
        }
    }
    if let Some(r) = root {
        return Ok(r);
    }
    if let Some(env) = std::env::var_os("HWH_ROOT") {
        return Ok(PathBuf::from(env));
    }
    let exe = std::env::current_exe().map_err(|e| format!("cannot locate exe: {}", e))?;
    // ancestors(): [exe, release, target, port, repo]
    exe.ancestors()
        .nth(4)
        .map(PathBuf::from)
        .ok_or_else(|| "cannot determine repo root — pass --root or set HWH_ROOT".into())
}

struct Opts {
    play_path: PathBuf,
    end: Option<u16>,
    mixdown: Option<PathBuf>,
    schedule: Option<PathBuf>,
    audio: bool,
    audio_device: Option<usize>,
    tts_cmd: Option<String>,
    lut_path: Option<PathBuf>,
    tts_dir: Option<PathBuf>,
    errata_path: Option<PathBuf>,
    voice_engine: Option<String>,
    voice_name: Option<String>,
    quiet: bool,
}

fn parse_opts(args: &[String]) -> Result<Opts, String> {
    let mut positional: Vec<String> = Vec::new();
    let mut end = None;
    let mut mixdown = None;
    let mut schedule = None;
    let mut audio = false;
    let mut audio_device = None;
    let mut tts_cmd = None;
    let mut lut_path: Option<PathBuf> = None;
    let mut tts_dir: Option<PathBuf> = None;
    let mut errata_path: Option<PathBuf> = None;
    let mut voice_engine: Option<String> = None;
    let mut voice_name: Option<String> = None;
    let mut quiet = false;
    let mut it = args.iter();
    while let Some(a) = it.next() {
        match a.as_str() {
            "--end" => {
                end = Some(it.next().ok_or("--end needs a value")?.parse::<u16>().map_err(|_| "--end TICK (u16)")?);
            }
            "--mixdown" => mixdown = Some(PathBuf::from(it.next().ok_or("--mixdown needs a value")?)),
            "--schedule" => schedule = Some(PathBuf::from(it.next().ok_or("--schedule needs a value")?)),
            "--audio" => audio = true,
            "--audio-device" => {
                audio_device = Some(it.next().ok_or("--audio-device needs a value")?.parse::<usize>().map_err(|_| "--audio-device N")?);
            }
            "--tts-cmd" => tts_cmd = Some(it.next().ok_or("--tts-cmd needs a value")?.to_string()),
            "--voice-engine" => {
                voice_engine = Some(it.next().ok_or("--voice-engine needs a value")?.to_string())
            }
            "--voice" => voice_name = Some(it.next().ok_or("--voice needs a value")?.to_string()),
            "--tts-exe" => {
                let _ = it.next();
            }
            "--lut" => lut_path = Some(PathBuf::from(it.next().ok_or("--lut needs a value")?)),
            "--tts-dir" => tts_dir = Some(PathBuf::from(it.next().ok_or("--tts-dir needs a value")?)),
            "--errata" => errata_path = Some(PathBuf::from(it.next().ok_or("--errata needs a value")?)),
            "--quiet" => quiet = true,
            "--root" | "--list-devices" | "--census" => {
                let _ = it.next();
            }
            other if other.starts_with("--") => {
                return Err(format!(
                    "unknown argument: {}\nusage: hwh-play-audio <play.hhi> [--root DIR] [--end TICK] [--mixdown FILE] [--schedule FILE] [--audio] [--audio-device N] [--list-devices] [--census] [--lut FILE] [--tts-dir DIR] [--errata FILE] [--tts-cmd TEMPLATE] [--quiet]",
                    other
                ));
            }
            other => positional.push(other.to_string()),
        }
    }
    let play_path = positional
        .first()
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("demo.hhi"));
    Ok(Opts { play_path, end, mixdown, schedule, audio, audio_device, tts_cmd, lut_path, tts_dir, errata_path, voice_engine, voice_name, quiet })
}

/// Adapter: `Box<dyn VoiceEngine>` is not itself `VoiceEngine` (no blanket
/// impl in voice.rs — L1's lane chose concrete generics); delegate.
struct BoxedEngine(Box<dyn VoiceEngine>);
impl VoiceEngine for BoxedEngine {
    fn speak(&self, text: &str, voice: &hwh_app::voice::VoiceSpec) -> Result<hwh_app::voice::SynthAudio, String> {
        self.0.speak(text, voice)
    }
    fn name(&self) -> String {
        self.0.name()
    }
}

/// Minimal RIFF PCM16 mono writer for the synthesis pre-pass (the
/// manifest contract carries WAVs; L2's reader decodes them back).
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

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();

    // --list-devices: a standalone affordance that needs no assets.
    if args.iter().any(|a| a == "--list-devices") {
        match playback::list_output_devices() {
            Ok(devices) => {
                for d in &devices {
                    println!(
                        "{}#{} {}{}  {}",
                        if d.is_default { "*" } else { " " },
                        d.index,
                        d.name,
                        if d.is_default { " (default)" } else { "" },
                        d.default_config.as_deref().unwrap_or("no default config"),
                    );
                }
                std::process::exit(0);
            }
            Err(e) => {
                eprintln!("error: {}", e);
                std::process::exit(1);
            }
        }
    }

    let root = match resolve_root(&args) {
        Ok(r) => r,
        Err(msg) => {
            eprintln!("error: {}", msg);
            std::process::exit(2);
        }
    };
    let opts = match parse_opts(&args) {
        Ok(o) => o,
        Err(msg) => {
            eprintln!("error: {}", msg);
            std::process::exit(2);
        }
    };
    match run(&root, &opts) {
        Ok(code) => std::process::exit(code),
        Err(msg) => {
            eprintln!("error: {}", msg);
            std::process::exit(1);
        }
    }
}

fn run(root: &Path, opts: &Opts) -> Result<i32, String> {
    // The standalone census (ticket 002 scope 4 — the 915/884 reconciliation
    // printable).
    if args_has_census() {
        let c = mix::census(&root.join("iso_extract"));
        println!("== snd-family census: every RF, occurrence truth ==");
        for (stem, n) in &c.snd_per_stem {
            println!("  {:<10} snd  {:>4}", stem, n);
        }
        for (stem, n) in &c.sndf_per_stem {
            println!("  {:<10} sndF {:>4}", stem, n);
        }
        println!(
            "  TOTAL: {} snd + {} sndF = {} occurrences; {} unique snd ids; {} collisions: {:?}",
            c.snd_occurrences(),
            c.sndf_occurrences(),
            c.snd_occurrences() + c.sndf_occurrences(),
            c.unique_snd_ids,
            c.collisions.len(),
            c.collisions,
        );
        println!("  rate-word histogram: {:?}", c.rate_words);
        if !c.unparsed.is_empty() {
            println!("  unparsed headers: {:?}", c.unparsed);
        }
        return Ok(0);
    }

    // The TTS doctrine line (printed exactly once). Ticket 000: the
    // absent-DLL doctrine is RETIRED for speech — the default engine is
    // the in-process clone (`sv`); a bare run names it; --voice-engine
    // none restores the engineless line; --tts-dir alone stays the
    // cache-fed replay (the manifest drives; no live synth).
    let default_sv = opts.tts_cmd.is_none()
        && !matches!(
            opts.voice_engine.as_deref(),
            Some("none") | Some("say") | Some("windows-tts-cli") | Some("subprocess")
        );
    let engine_line: Option<hwh_app::voice::voice_engines::SvVoiceEngine> =
        default_sv.then(hwh_app::voice::voice_engines::SvVoiceEngine::new);
    println!(
        "{}",
        doctrine_line(engine_line.as_ref().map(|e| e as &dyn VoiceEngine))
    );

    let play_file = if opts.play_path.is_absolute() {
        opts.play_path.clone()
    } else {
        root.join(&opts.play_path)
    };
    let assets = Assets::open(root).map_err(|e| format!("assets: {}", e))?;
    let bytes = std::fs::read(&play_file).map_err(|e| format!("read {}: {}", play_file.display(), e))?;
    let play = Play::parse(&bytes).map_err(|e| format!("parse {}: {}", play_file.display(), e))?;

    // The runtime para-window oracle (non-demo plays: 005 etc.) — the same
    // law as hwh-play's --lut: windows bind by para-text identity BEFORE the
    // baked demo table; unbound paras take the oracle floor and are logged.
    let mut para_lut = match &opts.lut_path {
        Some(path) => {
            let lut_file = if path.is_absolute() { PathBuf::from(path) } else { root.join(path) };
            let lut_text = std::fs::read_to_string(&lut_file)
                .map_err(|e| format!("--lut {}: {}", lut_file.display(), e))?;
            let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
                &lut_text,
                &lut_file.display().to_string(),
            )?;
            if !opts.quiet {
                println!("timeline: {}", lut.provenance);
            }
            Some(lut)
        }
        None => None,
    };

    // VOICE SYNTHESIS PRE-PASS (ticket 000): resolve the engine, synthesize
    // every LUT-bound para of the play IN STREAM ORDER through the cache —
    // each para in its OWN CHARACTER's voice (the decomp personality law:
    // voiceType → SVSETPERSONALITY verbatim, `para_voice_stream`) — and
    // write the manifest.tsv the speech-cache block below consumes.
    //
    // THE DEFAULT ENGINE (ticket 000): the clone IS the engine. The
    // pre-pass runs when an explicit --voice-engine is given, or when
    // NOTHING selected an engine and no cache dir is given (the cache-fed
    // contract: --tts-dir alone replays a manifest, never live synth).
    // `--voice-engine none` stays the engineless LUT replay. The spoken-
    // content inventory is the LUT (the golden capture's own measured
    // windows — a measured window exists because the original spoke it):
    // stream paras that bind no window are skipped with a note, never
    // invented audio.
    let mut tts_dir = opts.tts_dir.clone();
    let default_mode = if opts.voice_engine.is_none() && opts.tts_dir.is_none() && opts.tts_cmd.is_none()
    {
        Some("sv".to_string())
    } else {
        None
    };
    let mode = opts.voice_engine.clone().or(default_mode);
    if let Some(mode) = &mode {
        if mode == "none" {
            if !opts.quiet {
                println!("speech synth: --voice-engine none — engineless LUT replay (graceful skip)");
            }
        } else {
        let dir = tts_dir
            .clone()
            .unwrap_or_else(default_cache_dir);
        tts_dir = Some(dir.clone());
        // The binding oracle for the pre-pass enumeration: the runtime LUT
        // when given, else the demo's baked table (the only play whose
        // paras bind it — other plays synthesize nothing without --lut).
        let binding = para_lut
            .clone()
            .unwrap_or_else(hwh_logic::paras::RuntimeWindows::baked);
        let mut argv: Vec<String> = vec!["--voice-engine".into(), mode.clone()];
        if let Some(v) = &opts.voice_name {
            argv.push("--voice".into());
            argv.push(v.clone());
        }
        if let Some(c) = &opts.tts_cmd {
            argv.push("--tts-cmd".into());
            argv.push(c.clone());
        }
        let inner = resolve_engine(&argv)?
            .ok_or(format!("--voice-engine {}: no engine resolved", mode))?;
        let boxed = Box::new(CachedEngine {
            engine: BoxedEngine(inner),
            cache: SynthesisCache::open(dir.clone())
                .map_err(|e| format!("--voice-engine: cache: {}", e))?,
        });
        std::fs::create_dir_all(&dir).map_err(|e| format!("--voice-engine: {}: {}", dir.display(), e))?;
        // No header row: parse_manifest reads data rows only (the L2
        // contract as implemented).
        let mut manifest = String::new();
        // The stream-ordered (text, voiceType, direction?) line units —
        // the order the original engine's personality state experienced.
        let stream = hwh_logic::dispatch::para_voice_stream(&play);
        // THE ERRATA SURFACES (ticket A3 sidecar + ticket 000): a stream
        // line whose surface identity misses the LUT but matches an
        // errata row is GOLDEN-VOICED (the sidecar exists because the
        // golden spoke it) — it renders HERE, at the row's own file name
        // (the sidecar measures its duration off that WAV at load), with
        // its stream speaker's voice. Its duration never enters the
        // injection table — the errata overlay owns the binding.
        let errata_rows: Vec<hwh_logic::paras::ErrataSidecarRow> = match &opts.errata_path {
            Some(epath) => {
                let body = std::fs::read_to_string(epath)
                    .map_err(|e| format!("--errata {}: {}", epath.display(), e))?;
                hwh_logic::paras::parse_errata_tsv(&body)?
            }
            None => Vec::new(),
        };
        let mut n = 0usize;
        let mut voiced = 0usize;
        let mut seq_note = String::new();
        // The personality-row state machine (the ADAPTER's law —
        // voice_engines::personality_after; mirrored here ONLY to print
        // each para's row/name; the audio comes from the adapter itself).
        let mut row: i32 = 0;
        for (key, vt, is_direction) in &stream {
            n += 1;
            if key.is_empty() {
                continue;
            }
            // THE BINDING LAW (2026-11-05, the finish-playback lane): a
            // para is MEASURED-SPOKEN when it binds a window (`find`) or
            // an OPEN row (`find_open` — `"end": null`, start measured).
            // With a LIVE ENGINE both classes voice, and so do UNBOUND
            // paras — the product speaks every scripted line, and the
            // injection path paces them at the sequential arrival (their
            // windows are the real synthesized audio, never invented).
            // `--voice-engine none` (the engineless LUT replay) keeps the
            // skip: no engine, no audio, never a guess.
            let bound = binding.find(key);
            let open_start = binding.find_open(key);
            if bound.is_none() {
                // The errata-surface branch: golden-voiced at its sidecar
                // file name (see the block above).
                let erow = errata_rows.iter().find(|r| r.surface == *key);
                if let Some(erow) = erow {
                    let spec = hwh_app::voice::VoiceSpec {
                        voice: u8::try_from(*vt).unwrap_or(1),
                        rate: 0,
                        pitch: 0,
                    };
                    let audio = boxed
                        .speak(key, &spec)
                        .map_err(|e| format!("--voice-engine: para {}: {}", n, e))?;
                    let path = dir.join(&erow.file);
                    write_pcm_wav(&path, &audio.samples, audio.sample_rate)
                        .map_err(|e| format!("--voice-engine: {}: {}", path.display(), e))?;
                    row = personality_after(spec.voice, row);
                    manifest.push_str(&format!("{}\t{}\t{}\n", key, spec.voice, erow.file));
                    voiced += 1;
                    if !opts.quiet {
                        println!(
                            "speech synth: para {:03} → {} vt={} → row {} \"{}\" ({} ticks) [ERRATA surface — voiced at its sidecar file; the errata overlay owns its window]",
                            n, erow.file, vt, row, personality_row_name(row), audio.duration_ticks(),
                        );
                    }
                    continue;
                }
                if mode == "none" {
                    if !opts.quiet {
                        println!(
                            "speech synth: para {:03} SKIPPED (binds no LUT window and no engine is live — never golden-voiced): {}",
                            n,
                            key.chars().take(48).collect::<String>()
                        );
                    }
                    continue;
                }
            }
            // THE PERSONALITY LAW (the adapter replays MAIN16's engine
            // state): spec.voice = the Char voiceType verbatim; the row
            // AFTER the selection prints per para — the mapping-table
            // evidence.
            let spec = hwh_app::voice::VoiceSpec {
                voice: u8::try_from(*vt).unwrap_or(1),
                rate: 0,
                pitch: 0,
            };
            let audio = boxed.speak(key, &spec).map_err(|e| format!("--voice-engine: para {}: {}", n, e))?;
            let name = format!("para{:03}.wav", n);
            let path = dir.join(&name);
            write_pcm_wav(&path, &audio.samples, audio.sample_rate)
                .map_err(|e| format!("--voice-engine: {}: {}", path.display(), e))?;
            row = personality_after(spec.voice, row);
            let row_name = personality_row_name(row);
            if hwh_tts::voice::vox_personality(u8::try_from(*vt).unwrap_or(0)).is_none() {
                seq_note.push_str(&format!(
                    "speech note: para {:03} voiceType {} is OUTSIDE the shipped VOX table's 1..=26 domain (MAIN.RF `VOX ` ids 0..25 — scout-voicemap 2026-11-05): the engine retains its current row ({} \"{}\"; the failed selection never copies, svtts.dll 1:ce1a).\n",
                    n, vt, row, row_name,
                ));
            }
            let suffix = if *is_direction {
                " [direction — the golden narrator: voiced at its LUT window, never injected]".to_string()
            } else if let Some(start) = open_start {
                format!(
                    " [OPEN row — measured start {start} ticks; window = arrival + {} ticks]",
                    audio.duration_ticks()
                )
            } else if bound.is_none() {
                " [UNBOUND — never measured; synth-paced at the sequential arrival]".to_string()
            } else {
                String::new()
            };
            if !opts.quiet {
                println!(
                    "speech synth: para {:03} → {} vt={} → row {} \"{}\" ({} s @ {} Hz, {} ticks){}",
                    n,
                    name,
                    vt,
                    row,
                    row_name,
                    audio.samples.len() as f64 / audio.sample_rate.max(1) as f64,
                    audio.sample_rate,
                    audio.duration_ticks(),
                    suffix,
                );
            }
            manifest.push_str(&format!("{}\t{}\t{}\n", key, spec.voice, name));
            voiced += 1;
        }
        let mpath = dir.join("manifest.tsv");
        std::fs::write(&mpath, manifest).map_err(|e| format!("--voice-engine: {}: {}", mpath.display(), e))?;
        if !opts.quiet {
            println!(
                "speech synth: engine {} → {} ({} para(s) voiced of {} stream lines; manifest written)",
                boxed.name(),
                mpath.display(),
                voiced,
                n
            );
            print!("{}", seq_note);
        }
        }
    }

    // THE SPEECH CACHE (--tts-dir, ticket L2): the manifest maps paras to
    // synthesized WAVs; each REAL duration (floor(frames×30/rate) — the
    // SynthAudio::duration_ticks law) REPLACES its para's LUT window
    // length, REBASED onto the para's VOICE OPEN (ticket 002's strict
    // queue — never the bare arrival); the LUT stays the default for every
    // non-injected para. The voice track mixes at each para's voice-open
    // tick after the walk.
    if opts.errata_path.is_some() && tts_dir.is_none() {
        return Err(
            "--errata requires --tts-dir (the errata measures its durations off the cache WAVs)"
                .to_string(),
        );
    }
    let tts_cache: Option<(hwh_logic::paras::RuntimeWindows, Vec<mix::SpeechCue>)> =
        match &tts_dir {
            Some(dir) => {
                let manifest_path = dir.join("manifest.tsv");
                let body = std::fs::read_to_string(&manifest_path).map_err(|e| {
                    format!(
                        "--tts-dir {}: cannot read manifest.tsv (the contract: one `text<TAB>voice<TAB>file` row per para): {}",
                        dir.display(),
                        e
                    )
                })?;
                let rows = parse_manifest(&body)
                    .map_err(|e| format!("--tts-dir {}: {}", dir.display(), e))?;
                // THE DIRECTION PARAS (ticket 000 — the golden narrator):
                // the walk's chunk-head classification binds their LUT
                // window for PACING (the golden-pinned 315..885 law) and
                // they are NEVER injected (no marker, no rebase — the
                // walk's direction branch ignores injections by law).
                // Their WAVs still voice the film: the cue list carries
                // them and the mixdown places each at its LUT window
                // start (the golden capture DID speak them — the capture
                // sidecar logged vt=2 speech for the demo's opening).
                let directions = hwh_logic::dispatch::stage_direction_keys(&play);
                let mut durs = Vec::new();
                let mut cues = Vec::new();
                for r in rows {
                    let path = if Path::new(&r.file).is_absolute() {
                        PathBuf::from(&r.file)
                    } else {
                        dir.join(&r.file)
                    };
                    let disp = path.display().to_string();
                    let bytes = std::fs::read(&path)
                        .map_err(|e| format!("--tts-dir: cannot read wav {}: {}", disp, e))?;
                    let key = hwh_logic::paras::normalize_para_text(&r.text);
                    let cue = mix::speech_cue_from_wav_bytes(0, &key, r.voice, &disp, &bytes)
                        .map_err(|e| format!("--tts-dir: {}", e))?;
                    let ticks = cue.duration_ticks();
                    if ticks == 0 {
                        return Err(format!(
                            "--tts-dir: {} has a 0-tick duration ({} frames @ {} Hz) — zero-time lines are a BUG",
                            disp,
                            cue.samples.len(),
                            cue.src_rate
                        ));
                    }
                    if !opts.quiet {
                        println!(
                            "speech: para {:?} voice {} → {} ({} ticks{})",
                            key,
                            r.voice,
                            disp,
                            ticks,
                            if directions.contains(&key) { " [direction — mixes at its LUT window]" } else { "" }
                        );
                    }
                    // THE ANNOUNCER BLOCKS (owner ruling 2026-11-05):
                    // directions inject too — the narrator's real audio
                    // gates the executor (bind_direction's rebase law);
                    // their cues still mix at their line windows.
                    durs.push(hwh_logic::paras::InjectedDuration {
                        key,
                        voice: r.voice,
                        ticks,
                        file: disp,
                    });
                    cues.push(cue);
                }
                // THE ERRATA SIDECAR (ticket A3): paras whose WALK-SURFACE
                // identity misses both the LUT and the manifest bind their
                // REAL cache-measured duration. Opt-in (loaded only when
                // --errata is passed); applied BEFORE the injections so the
                // two sentinel bands stack. Ticks are measured here off
                // each row's WAV — never carried in the sidecar.
                if let Some(epath) = &opts.errata_path {
                    let body = std::fs::read_to_string(epath).map_err(|e| {
                        format!("--errata {}: {}", epath.display(), e)
                    })?;
                    let rows = hwh_logic::paras::parse_errata_tsv(&body)
                        .map_err(|e| format!("--errata {}: {}", epath.display(), e))?;
                    let mut errata = Vec::new();
                    for r in rows {
                        let wpath = if Path::new(&r.file).is_absolute() {
                            PathBuf::from(&r.file)
                        } else {
                            dir.join(&r.file)
                        };
                        let bytes = std::fs::read(&wpath).map_err(|e| {
                            format!("--errata: cannot read wav {}: {}", wpath.display(), e)
                        })?;
                        let rate =
                            u32::from_le_bytes([bytes[24], bytes[25], bytes[26], bytes[27]]) as u64;
                        let frames = ((bytes.len() as u64).saturating_sub(44)) / 2;
                        let ticks = (frames * 30 / rate.max(1)) as u16;
                        if ticks == 0 {
                            return Err(format!(
                                "--errata: {} has a 0-tick duration (zero-time lines are a BUG)",
                                wpath.display()
                            ));
                        }
                        errata.push(hwh_logic::paras::ErrataDuration {
                            key: r.surface,
                            source_key: r.source,
                            ticks,
                            file: wpath.display().to_string(),
                        });
                    }
                    let base = para_lut
                        .clone()
                        .unwrap_or_else(hwh_logic::paras::RuntimeWindows::baked);
                    para_lut = Some(
                        base.with_errata(&errata, &epath.display().to_string())
                            .map_err(|e| format!("--errata {}: {}", epath.display(), e))?,
                    );
                    if !opts.quiet {
                        println!(
                            "errata: {} row(s) from {} (durations measured off the cache)",
                            errata.len(),
                            epath.display()
                        );
                    }
                }
                let rw = hwh_logic::paras::RuntimeWindows::with_injections(
                    para_lut.as_ref(),
                    &durs,
                    &dir.display().to_string(),
                )
                .map_err(|e| format!("--tts-dir: {}", e))?;
                if !opts.quiet {
                    println!("speech: {}", rw.provenance);
                    println!(
                        "speech note: caption pages bind to the EXECUTED windows under real-speech injection (ticket A1: pages armed per para from the walk's rebased windows; without injection the demo LUT replay is byte-identical)"
                    );
                }
                para_lut = Some(rw.clone());
                Some((rw, cues))
            }
            None => None,
        };

    // The executor's walk — the REAL clock, the demo's own pacing.
    let clock = SoundClock::open(&root.join("iso_extract"));
    let mut timeline = Timeline::with_clock(clock.clone());
    if let Some((rw, _)) = &tts_cache {
        timeline.set_duration_injections(rw.injection_map());
        timeline.set_duration_errata(rw.errata_map());
    }
    let mut events: Vec<TimelineEvent> = Vec::new();
    let mut cels = CelResolver::new(&assets);
    let mut host = HeadlessHost::new(Palette::from_realized(assets.realized()));
    let stats = hwh_logic::dispatch::walk_play_opt(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &[], // the audio surface needs no frame snapshots
        &mut |_, _| {},
        para_lut,
    )
    .map_err(|e| format!("walk: {}", e))?;
    if !opts.quiet {
        for note in &stats.para_unbound {
            println!("timeline note: {}", note);
        }
    }

    let cues: Vec<(u16, i16)> = events
        .iter()
        .filter_map(|e| match e {
            TimelineEvent::SoundCue { tick, sound_id } => Some((*tick, *sound_id)),
            _ => None,
        })
        .collect();
    if !opts.quiet {
        println!(
            "walk: {} commands applied, {} events ({} sound cues), ticks {}..{} (monotonic: {}), scene {}",
            stats.commands,
            stats.events,
            cues.len(),
            stats.first_tick,
            stats.last_tick,
            stats.ticks_monotonic,
            stats.scene,
        );
    }

    // THE DOCTRINE MODE LINES (ticket scope 1): which law paced each para —
    // printed on every run, injection or not.
    if !opts.quiet {
        for line in &stats.lines {
            if !line.kind.starts_with("para") {
                continue;
            }
            let win = line
                .window
                .map(|w| format!("{}..{}", w.0, w.1))
                .unwrap_or_else(|| "-".to_string());
            let mode = match (line.marker, &tts_cache) {
                (Some(m), Some((rw, _))) => {
                    if let Some((ticks, file)) = rw
                        .injected
                        .iter()
                        .find(|(mm, _, _, _, _)| *mm == m)
                        .map(|(_, _, _, t, f)| (*t, f.clone()))
                    {
                        format!("REAL {} ticks from {}", ticks, file)
                    } else if let Some(r) = rw.errata.iter().find(|rr| rr.marker == m) {
                        format!(
                            "ERRATA {} ticks from {} (surface {:?} ← transcription {:?})",
                            r.ticks, r.file, r.key, r.source_key
                        )
                    } else {
                        "LUT".to_string()
                    }
                }
                _ => "LUT".to_string(),
            };
            println!(
                "para-mode: arrival {:>5} window {:>11} open {:>5} {:<14} {}",
                line.arrival,
                win,
                line.speech_open.map(|t| t.to_string()).unwrap_or_else(|| "-".into()),
                line.kind,
                mode,
            );
        }
    }
    if !mix_wanted(opts) {
        return Ok(0);
    }

    // THE SPEECH TRACK (ticket L2 + 000): each injected para's voice mixes
    // at its voice-open tick — the executor's own open law (bed gate /
    // leads / opening epsilon included) — and each DIRECTION para's voice
    // (the golden narrator: voiced in the capture, pacing LUT-pinned)
    // mixes at its LUT window start. Cue identity is the (text, voice)
    // PAIR (ticket 000's manifest extension).
    let mut speech: Vec<mix::SpeechCue> = Vec::new();
    if let Some((rw, cues)) = &tts_cache {
        for line in &stats.lines {
            // THE DIRECTION BRANCH (ticket 000 + the announcer ruling
            // 2026-11-05): under injection the LineRec window is the
            // REBASED (start, start+ticks) pair — the cue rides the same
            // window start the executor waited on; without a WAV the LUT
            // window start stands (the pacing-only law).
            if line.kind == "direction" {
                let Some(key) = &line.key else { continue };
                let Some(window) = line.window else { continue };
                let Some(cue) = cues.iter().find(|c| &c.text_key == key) else {
                    continue;
                };
                let mut c = cue.clone();
                c.tick = window.0;
                speech.push(c);
                continue;
            }
            let Some(m) = line.marker else { continue };
            // The cue's identity: an injected row's own (key, voice), or
            // an errata row's SOURCE identity (ticket A3 — the sidecar's
            // surface key is the walk's miss; the WAV was synthesized
            // from the transcription identity the manifest row carries).
            let cue_kv = match rw.injected.iter().find(|(mm, _, _, _, _)| *mm == m) {
                Some((_, key, voice, _, _)) => Some((key.clone(), *voice)),
                None => match rw.errata.iter().find(|rr| rr.marker == m) {
                    Some(r) => {
                        // The errata row's cache WAV: the manifest cue
                        // carrying that file (identity by file, the
                        // sidecar's own provenance).
                        cues.iter()
                            .find(|c| c.file == r.file)
                            .map(|c| (c.text_key.clone(), c.voice))
                    }
                    None => continue,
                },
            };
            let Some((cue_key, cue_voice)) = cue_kv else { continue };
            let Some(cue) = cues
                .iter()
                .find(|c| c.text_key == cue_key && c.voice == cue_voice)
            else {
                continue;
            };
            let mut c = cue.clone();
            // THE VOICE OPEN (ticket 002's strict queue): the serialized
            // queue position the executor computed for this para — the
            // speech-open gated by the bed AND every preceding cue's end.
            c.tick = line
                .voice_open
                .or(line.speech_open)
                .unwrap_or_else(|| line.window.map(|w| w.0).unwrap_or(line.arrival));
            speech.push(c);
        }
    }

    // THE STRICT QUEUE (ticket 002): the render consumes the EXECUTOR'S
    // SERIALIZED schedule (audio_cues — the EventLog's SoundCue stamps stay
    // the visual stamps and are NOT the audio schedule), and the mixer
    // errors on any overlap it could carry (a schedule bug surfaced).
    let audio_cues = timeline.audio_cues().to_vec();
    // THE MIX WINDOW: default = the WHOLE SERIALIZED SCHEDULE (ticket 002 —
    // nothing is skipped: the trailing riders serialize past the walk's
    // last VISUAL tick, and their audio must be in the mixdown), or the
    // explicit --end (the evidence video's last frame).
    let schedule_end = audio_cues
        .iter()
        .map(|c| c.tick as u32 + c.ticks as u32)
        .chain(speech.iter().map(|c| c.tick as u32 + c.duration_ticks() as u32))
        .max()
        .unwrap_or(0) as u16;
    let end_tick = opts.end.unwrap_or(stats.last_tick.max(schedule_end));
    let md = mix::render_with_speech(&audio_cues, &speech, &assets, &clock, end_tick)
        .map_err(|e| format!("strict-queue gate: {}", e))?;
    for m in &md.misses {
        println!("mix note: {}", m);
    }
    if !opts.quiet {
        println!("== cue schedule (class law per mix.rs; engine ticks = floor(frames×30/22000), file ticks = floor(frames×30/rate)) ==");
        println!("  {:>6} {:>6} {:<10} {:<8} {:>7} {:>7} {:>9}", "tick", "id", "stem", "class", "eng_t", "file_t", "samples");
        for p in &md.placements {
            let (eng, file) = if p.speech {
                (0, 0)
            } else {
                clock
                    .get(p.sound_id)
                    .map(|r| (r.ticks_engine(), r.ticks_file()))
                    .unwrap_or((0, 0))
            };
            println!(
                "  {:>6} {:>6} {:<10} {:<8} {:>7} {:>7} {:>9}",
                p.tick,
                p.sound_id,
                p.stem,
                if p.speech { "voice" } else if p.soundtrack { "bed" } else { "one-shot" },
                eng,
                file,
                p.samples,
            );
            for n in &p.notes {
                println!("           note: {}", n);
            }
        }
    }

    if let Some(path) = &opts.mixdown {
        if !hwh_assets::wav::write(path, &md.wav) {
            return Err(format!("cannot write mixdown {}", path.display()));
        }
        println!(
            "mixdown: {} ({} samples @ {} Hz mono, {} ticks window)",
            path.display(),
            md.wav.samples.len() / 2,
            mix::MASTER_RATE,
            md.duration_ticks(),
        );
    }

    // THE SCHEDULE DUMP (ticket 002 scope 5): the serialized cue list, one
    // TSV row per cue in emission (queue) order — the zero-overlap evidence.
    if let Some(path) = &opts.schedule {
        use std::fmt::Write as _;
        let mut out = String::from("#\ttick\tend_tick\tid\tstem\tclass\tticks\tsamples\n");
        for p in &md.placements {
            let end_tick_cue = (p.start_sample + p.samples).div_ceil(mix::SAMPLES_PER_TICK as usize);
            let _ = writeln!(
                out,
                "#\t{}\t{}\t{}\t{}\t{}\t{}\t{}",
                p.tick,
                end_tick_cue,
                p.sound_id,
                p.stem,
                if p.speech { "voice" } else if p.soundtrack { "bed" } else { "one-shot" },
                if p.speech {
                    p.samples.div_ceil(mix::SAMPLES_PER_TICK as usize)
                } else {
                    clock.get(p.sound_id).map(|r| r.ticks_engine().max(r.ticks_file()) as usize).unwrap_or(0)
                },
                p.samples,
            );
        }
        std::fs::write(path, out).map_err(|e| format!("schedule {}: {}", path.display(), e))?;
        println!("schedule: {} serialized cue(s) written to {}", md.placements.len(), path.display());
    }

    // THE ONSET GATE (±1 tick): detection in the RENDERED WAV, independent
    // of the placement bookkeeping.
    let detected = mix::detect_onset_ticks(&mix::wav_samples_i16(&md.wav), mix::SAMPLES_PER_TICK);
    let gate = mix::onset_gate(&md, &detected);
    println!("== onset gate (detected runs in the rendered mix vs the cue schedule, gate ±1 tick) ==");
    println!("  {:>6} {:>6} {:>10} {:>6} {:>24}", "tick", "id", "detected", "delta", "verdict");
    let id_disp = |id: i16| {
        if id < 0 { "voice".to_string() } else { id.to_string() }
    };
    for r in &gate.rows {
        let (d, v) = match (&r.matched, r.masked_by, r.inside_run_from) {
            (Some(o), _, _) if r.delta.abs() <= 1 => (o.to_string(), "ok".to_string()),
            (Some(o), _, _) => (o.to_string(), format!("DELTA>1 ({})", r.delta)),
            (None, Some(by), _) => ("-".to_string(), format!("masked by {}", id_disp(by))),
            (None, None, Some(run)) => ("-".to_string(), format!("inside run from {}", run)),
            (None, None, None) => ("-".to_string(), "UNMATCHED".to_string()),
        };
        println!(
            "  {:>6} {:>6} {:>10} {:>6} {:>24}",
            r.tick,
            id_disp(r.sound_id),
            d,
            r.delta,
            v,
        );
    }
    if !gate.unexplained.is_empty() {
        println!("  unexplained runs (energy no cue accounts for): {:?}", gate.unexplained);
    }
    let gate_rc = if gate.pass { 0 } else { 1 };

    if opts.audio {
        let report = playback::play_mixdown(&md.wav, opts.audio_device)?;
        println!(
            "audio: played {} s through \"{}\" ({} Hz, {} ch, {}), {} callback error(s)",
            format_args!("{:.3}", report.buffer_seconds),
            report.device,
            report.device_rate,
            report.device_channels,
            report.sample_format,
            report.callback_errors,
        );
    }
    Ok(gate_rc)
}

fn mix_wanted(opts: &Opts) -> bool {
    opts.mixdown.is_some() || opts.audio
}

fn args_has_census() -> bool {
    std::env::args().any(|a| a == "--census")
}

/// THE TTS CACHE MANIFEST CONTRACT (ticket L2 — the CEO integrates this
/// with L1's registry after the batch lands): `<tts-dir>/manifest.tsv`, one
/// para per line, `text<TAB>voice<TAB>file` — `#` comments and blank lines
/// skipped; `voice` = the `Char:` voiceType byte the WAV was synthesized
/// with; `file` resolves relative to the cache dir unless absolute. The
/// text column is the IDENTITY (matched through `normalize_para_text`, the
/// same law as the LUT) — file names carry no identity. Missing manifest =
/// a hard error naming the contract (identity is never guessed from file
/// names).
#[derive(Debug, Clone, PartialEq, Eq)]
struct ManifestRow {
    text: String,
    voice: u8,
    file: String,
}

fn parse_manifest(body: &str) -> Result<Vec<ManifestRow>, String> {
    let mut rows = Vec::new();
    for (n, raw) in body.lines().enumerate() {
        let line = raw.trim_end_matches(['\r']);
        if line.trim().is_empty() || line.trim_start().starts_with('#') {
            continue;
        }
        let f: Vec<&str> = line.split('\t').collect();
        if f.len() != 3 {
            return Err(format!(
                "manifest row {}: expected text<TAB>voice<TAB>file ({} field(s) got)",
                n + 1,
                f.len()
            ));
        }
        // THE VOICE COLUMN (ticket 000): the `Char:` voiceType byte,
        // passed through to SVSetPersonality verbatim (MAIN16 1130:063e).
        // The corpus carries 1..=26 (the MAIN16 voice alphabet domain);
        // the Win16 engine's own SVSetPersonality domain is 0..=0x13 and
        // it rejects the rest (svtts.dll 1:ce17) — the engine side owns
        // that law, the manifest just carries the byte honestly.
        let voice = f[1]
            .trim()
            .parse::<u8>()
            .map_err(|_| format!("manifest row {}: voice must be a u8 voiceType byte, got {:?}", n + 1, f[1]))?;
        if f[0].trim().is_empty() {
            return Err(format!("manifest row {}: empty text", n + 1));
        }
        if f[2].trim().is_empty() {
            return Err(format!("manifest row {}: empty file", n + 1));
        }
        rows.push(ManifestRow {
            text: f[0].to_string(),
            voice,
            file: f[2].trim().to_string(),
        });
    }
    if rows.is_empty() {
        return Err("manifest carries no rows (text<TAB>voice<TAB>file)".to_string());
    }
    Ok(rows)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// THE MANIFEST CONTRACT (ticket L2 scope 3, voice column widened by
    /// ticket 000): text<TAB>voice<TAB>file; `#` comments + blanks
    /// skipped; voice = the `Char:` voiceType byte (u8 — the corpus
    /// carries 1..=26; the ENGINE owns the 0..=19 SVSetPersonality
    /// domain); shape errors are hard.
    #[test]
    fn manifest_rows_parse_and_reject_off_contract() {
        let body = "# the cache contract\n\
                    Hello, is this Lilly? This is Gary.\t2\tg-p2.wav\n\
                    \n\
                    Oh, hi Gary. What's up?\t1\t/home/me/cache/g-p3.wav\n";
        let rows = parse_manifest(body).expect("rows");
        assert_eq!(
            rows,
            vec![
                ManifestRow { text: "Hello, is this Lilly? This is Gary.".into(), voice: 2, file: "g-p2.wav".into() },
                ManifestRow { text: "Oh, hi Gary. What's up?".into(), voice: 1, file: "/home/me/cache/g-p3.wav".into() },
            ]
        );
        // The corpus's >10 voiceTypes (Jenny 23, Baby 26) carry honestly.
        assert_eq!(parse_manifest("a\t23\tf.wav\n").unwrap().remove(0).voice, 23);
        // Off-contract rows are hard errors (identity is never guessed).
        assert!(parse_manifest("a\t1\n").is_err(), "2 fields");
        assert!(parse_manifest("a\t999\tf.wav\n").is_err(), "voice out of u8");
        assert!(parse_manifest("a\tx\tf.wav\n").is_err(), "voice not a number");
        assert!(parse_manifest("\t1\tf.wav\n").is_err(), "empty text");
        assert!(parse_manifest("a\t1\t\n").is_err(), "empty file");
        assert!(parse_manifest("# only a comment\n").is_err(), "no rows");
    }
}
