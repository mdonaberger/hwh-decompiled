//! hwh-play — P1 (c) headless player + oracle gate (ticket 007).
//!
//! Usage: `hwh-play <play.hhi> [--frames DIR] [--first-shot-check]
//!                [--root DIR] [--quiet]`
//!
//! With `--first-shot-check` the first op-18 shot of the play AND the
//! demo's tick-0 op-9 title are applied through the REAL dispatch path
//! (parse → timeline → dispatch → resolver → placement → compose → text
//! text) and asserted oracle-anchored:
//!   * backdrop region (STAGE_ORIGIN + 500×250) vs
//!     `extracted/SCENES2/images/380_380.png` — scene 14's frame-verified
//!     backdrop (readout 006: `scene_backdrop_cel = (scene+24)×10`) —
//!     excluding the actor rect, the measured title box (40,120)-(580,185),
//!     the scene-14 dressing rect, and the title-ink
//!     mask (the golden frame carries the op-9 title "Friends Forever?"
//!     rendered by the engine AND the port now renders it through the
//!     comic-atlas law, readout 002 §1 — the mask pixels lawfully
//!     overdraw both oracles),
//!   * the title ink itself: law geometry (cap top 137, baseline 160, ink
//!     cols 192..444 — the 36 px centered-band atlas, owner size ruling
//!     2026-11-05) and the whole mask realized slot 53 — TOPMOST, nothing
//!     may occlude it (owner ruling 2026-11-05),
//!   * the actor rect vs `extracted/ACTORS3/images/16402_16402.png`
//!     where the oracle index != 255 (skip-255 law; the dressing-over-actor
//!     and title-over-actor overlaps excluded per readout 000 §4.4,
//!     readout 002 §1 and the owner's topmost-title ruling 2026-11-05,
//!     and the composite's own {D}{X}04 face piece + rest
//!     si0 mouth band excluded per scout-mouth-chrome §A.2 — the oracle is
//!     the bare body),
//!   * the four chrome frame-line runs (crop row 20 / row 271 / col 69 /
//!     col 570, readout 000 §1) are realized slot 108 (139,143,49) at
//!     ≥ 95 % of their lengths,
//!   * both oracle PLTEs == the realized palette.
//!
//! The full walk then applies every command in chunk order through
//! `walk_play`, writing a frame PNG at each shot boundary (op 18/9) and
//! the walk's tick-0 frame.
//!
//! law: the playback applier is unlocated (HHI_FORMAT.md:249-266) — this
//! bin is the v0 applier's gate, not a golden-parity claim (P2). Integer
//! ticks only (PLAN.md:25-31); no wall clock; no audio (P2); no TTS (P3).

use hwh_assets::{png, Assets};
use hwh_hhi::{Command, Play};
use hwh_host::{HeadlessHost, Palette, STAGE_H, STAGE_W};
use hwh_logic::{CelResolver, EngineState, EventLog, Timeline};
use std::path::{Path, PathBuf};

const ORACLE_BACKDROP: &str = "SCENES2/images/380_380.png";
const ORACLE_ACTOR: &str = "ACTORS3/images/16402_16402.png";
/// The op-9 title ink box in window coords, MEASURED: since the owner's
/// size ruling (2026-11-05, round-5 review) the generated comic title ink
/// spans cols 108..519 (title 2) / 192..444 (title 1), rows 137..172 ('y'
/// descender; the 36 px centered-band atlas, gen_comicsans_title_atlas.py
/// law-pen print). The box must ALSO still cover the GOLDEN baked-in ink
/// of the oracle backdrop crop (carved cols 148..486 / 207..429, rows
/// 134..168 + JPEG tail) — union, padded: (40,120)-(580,185). The v0 gate
/// composites the tick-0 title through the REAL text layer (see
/// first_shot_gate), so this box bounds both inks' JPEG smear — and the
/// gate additionally asserts the ink itself.
const TITLE_BOX: (i32, i32, i32, i32) = (40, 120, 580, 185); // x0, y0, x1, y1
/// The scene-14 dressing cel (SCENES2#381, 439×85) blits at
/// DRESSING_ORIGIN + raw anchor (11,173) = (70,187) — rows 187..271 ×
/// cols 70..509, IN FRONT of the actors (readout 000 §2 dest table, §4.4
/// z-law). Composite pixels in this rect are dressing art over the
/// backdrop/actor oracles, so both region assertions exclude it — cited,
/// not silently skipped.
const DRESSING_RECT: (i32, i32, i32, i32) = (70, 187, 509, 271); // x0, y0, x1 excl, y1 excl
/// The chrome frame-line color: realized slot 108 = (139,143,49), luma 131
/// (readout 000 §1 — the theater frame box hugs the 500×250 stage rect from
/// outside: line runs row 20 cols 69..=570, row 271 cols 69..=570, col 69
/// rows 21..=270, col 570 rows 21..=270).
const FRAME_LINE_RGB: (u8, u8, u8) = (139, 143, 49);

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

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let root = match resolve_root(&args) {
        Ok(r) => r,
        Err(msg) => {
            eprintln!("error: {}", msg);
            std::process::exit(2);
        }
    };
    let mut positional: Vec<String> = Vec::new();
    let mut frames_dir: Option<PathBuf> = None;
    let mut video_dir: Option<PathBuf> = None;
    let mut video_end: Option<u16> = None;
    let mut walk_log: Option<PathBuf> = None;
    let mut title_band: Option<i32> = None;
    let mut lut_path: Option<PathBuf> = None;
    let mut tts_dir: Option<PathBuf> = None;
    let mut errata_path: Option<PathBuf> = None;
    let mut mouth_table: Option<PathBuf> = None;
    let mut first_shot_check = false;
    let mut quiet = false;
    let mut it = args.iter();
    while let Some(a) = it.next() {
        match a.as_str() {
            "--frames" => {
                frames_dir = Some(PathBuf::from(it.next().expect("--frames needs a value")))
            }
            "--video" => {
                video_dir = Some(PathBuf::from(it.next().expect("--video needs a value")))
            }
            "--video-end" => {
                video_end = Some(
                    it.next()
                        .expect("--video-end needs a value")
                        .parse::<u16>()
                        .expect("--video-end TICK (u16)"),
                )
            }
            "--walk-log" => {
                walk_log = Some(PathBuf::from(it.next().expect("--walk-log needs a value")))
            }
            "--title-band" => {
                title_band = Some(
                    it.next()
                        .expect("--title-band needs a value")
                        .parse::<i32>()
                        .expect("--title-band ROW (i32)"),
                )
            }
            "--tts-dir" => {
                tts_dir = Some(PathBuf::from(it.next().expect("--tts-dir needs a value")))
            }
            "--errata" => {
                errata_path = Some(PathBuf::from(it.next().expect("--errata needs a value")))
            }
            "--mouth-table" => {
                mouth_table = Some(PathBuf::from(it.next().expect("--mouth-table needs a value")))
            }
            "--lut" => {
                lut_path = Some(PathBuf::from(it.next().expect("--lut needs a value")))
            }
            "--first-shot-check" => first_shot_check = true,
            "--quiet" => quiet = true,
            "--root" => {
                let _ = it.next();
            }
            other if other.starts_with("--") => {
                eprintln!("error: unknown argument: {}\nusage: hwh-play <play.hhi> [--frames DIR] [--video DIR] [--video-end TICK] [--walk-log FILE] [--mouth-table FILE] [--title-band ROW] [--lut durations.json] [--tts-dir DIR] [--errata FILE] [--first-shot-check] [--root DIR] [--quiet]", other);
                std::process::exit(2);
            }
            other => positional.push(other.to_string()),
        }
    }
    let play_path = positional
        .first()
        .cloned()
        .unwrap_or_else(|| "demo.hhi".to_string());

    // The play path resolves against the repo root unless absolute.
    let play_file = if Path::new(&play_path).is_absolute() {
        PathBuf::from(&play_path)
    } else {
        root.join(&play_path)
    };

    // THE PER-PLAY LAW SELECTION (REMEASURE-WAVES — the recomp
    // play_hhi.rs:461-484 convention, keyed by the script FILE NAME):
    // the walk-v2 profile (jjfood/philned) + the TTS-anchored
    // flip-window scope (every non-census play). Frozen/inert defaults
    // keep every other entry point byte-frozen.
    hwh_logic::walk::select_play(
        &play_file
            .file_name()
            .map(|n| n.to_string_lossy().into_owned())
            .unwrap_or_default(),
    );

    match run(
        &root,
        &play_file,
        frames_dir.as_deref(),
        video_dir.as_deref(),
        video_end,
        walk_log.as_deref(),
        title_band,
        lut_path.as_deref(),
        tts_dir.as_deref(),
        errata_path.as_deref(),
        mouth_table.as_deref(),
        first_shot_check,
        quiet,
    ) {
        Ok(()) => {
            if first_shot_check {
                println!("P1 DISPATCH SELF-CHECK PASS");
            }
        }
        Err(msg) => {
            eprintln!("{}", msg);
            std::process::exit(1);
        }
    }
}

#[allow(clippy::too_many_arguments)]
fn run(
    root: &Path,
    play_file: &Path,
    frames_dir: Option<&Path>,
    video_dir: Option<&Path>,
    video_end: Option<u16>,
    walk_log: Option<&Path>,
    title_band: Option<i32>,
    lut_path: Option<&Path>,
    tts_dir: Option<&Path>,
    errata_path: Option<&Path>,
    mouth_table: Option<&Path>,
    first_shot_check: bool,
    quiet: bool,
) -> Result<(), String> {
    let assets = Assets::open(root).map_err(|e| format!("assets: {}", e))?;
    let bytes = std::fs::read(play_file)
        .map_err(|e| format!("read {}: {}", play_file.display(), e))?;
    let play = Play::parse(&bytes).map_err(|e| format!("parse {}: {}", play_file.display(), e))?;
    let palette = Palette::from_realized(assets.realized());

    // The per-play title band (readout 000 §4): measured per capture —
    // demo 134 (the default), 005 110. Set BEFORE the walk (the state
    // opens from this global).
    if let Some(row) = title_band {
        hwh_logic::cel_resolution::set_title_band_origin(row);
    }
    if first_shot_check {
        first_shot_gate(root, &assets, &play, &palette)?;
        if !quiet {
            println!("first-shot gate: scene 14 backdrop cel 380 at stage origin + Gary cel ACTORS3#16402 at the placement law — regions match the oracle planes");
        }
    }

    // ---- full headless walk -------------------------------------------
    let mut host = HeadlessHost::new(palette);
    // The sequential construction (the reconciliation path — reconciliation.rs):
    // the REAL RF sound clock backs the per-op sound durations, so the walk's
    // pacing is the executor's own (ambience/sound lines block their length;
    // the videos show the holds). `Timeline::new()` (the pre-001 wiring)
    // measured sounds 0 ticks — a clock-less bin contradicts the
    // reconciliation-validated executor.
    let mut timeline = Timeline::with_clock(hwh_assets::SoundClock::open(&root.join("iso_extract")));
    let mut events: EventLog = Vec::new();
    let mut cels = CelResolver::new(&assets);

    // The snapshot surface (ticket 001): the golden capture grid (15 ticks,
    // the ~2 fps sampler law) over (a) every para window incl. its end —
    // the speech/mouth frames — and (b) the school movement range
    // [3615, 4830] (golden walk onset, readout 000 §3.3; 4830 = P19.end).
    // The existing op-18/9 boundary + tick-0 snapshots stay (the callback's
    // first clause). Surface ticks are the mouth-law and walk-in evidence.
    // Runtime oracle (non-demo plays): a 15-tick grid over the LUT's full
    // span [0, max_end] (the same sampler law; window ends are 15-aligned
    // in the oracle). Demo (no --lut): the baked surface above stays
    // byte-identical (the zero-delta gate).
    let para_lut = match &lut_path {
        Some(path) => {
            let lut_file: PathBuf = if path.is_absolute() {
                PathBuf::from(path)
            } else {
                root.join(path)
            };
            let lut_text = std::fs::read_to_string(&lut_file)
                .map_err(|e| format!("--lut {}: {}", lut_file.display(), e))?;
            let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
                &lut_text,
                &lut_file.display().to_string(),
            )?;
            if !quiet {
                println!("timeline: {}", lut.provenance);
            }
            Some(lut)
        }
        None => None,
    };
    // Real-speech durations (the L2 contract, CEO-integrated): a manifest
    // in the tts dir re-bounds injected paras onto their synthesized
    // lengths; all others keep the LUT. Same law as hwh-play-audio.
    let mut para_lut = para_lut;
    // (base LUT speech span, injected durations) for the surface estimate
    let mut injected_deltas: Option<(i32, Vec<hwh_logic::paras::InjectedDuration>)> = None;
    if errata_path.is_some() && tts_dir.is_none() {
        return Err(
            "--errata requires --tts-dir (the errata measures its durations off the cache WAVs)"
                .to_string(),
        );
    }
    if let Some(dir) = tts_dir {
        // The manifest contract (ticket L2 as implemented): data rows only,
        // NO header row — hwh-play-audio's parse_manifest and its writer
        // both read/write bare rows, so this reader must not skip one
        // (the old `.skip(1)` silently dropped para 1).
        let manifest = std::fs::read_to_string(dir.join("manifest.tsv"))
            .map_err(|e| format!("--tts-dir {}: {}", dir.display(), e))?;
        let mut durs = Vec::new();
        for line in manifest.lines() {
            let mut it = line.split('\t');
            let (Some(text), Some(voice), Some(file)) = (it.next(), it.next(), it.next()) else {
                continue;
            };
            let bytes = std::fs::read(dir.join(file))
                .map_err(|e| format!("--tts-dir: {}: {}", file, e))?;
            // frames = (len-44)/2; ticks = frames*30/rate (rate = bytes 24..28 LE)
            let rate = u32::from_le_bytes([bytes[24], bytes[25], bytes[26], bytes[27]]) as u64;
            let frames = ((bytes.len() as u64).saturating_sub(44)) / 2;
            let ticks = (frames * 30 / rate.max(1)) as u16;
            if ticks > 0 {
                durs.push(hwh_logic::paras::InjectedDuration {
                    key: hwh_logic::paras::normalize_para_text(text),
                    voice: voice.parse().unwrap_or(1),
                    ticks,
                    file: file.to_string(),
                });
            }
        }
        // THE ERRATA SIDECAR (ticket A3): paras whose WALK-SURFACE identity
        // misses both the LUT and the manifest (the golden transcription
        // keyed a segment on one caption page and dropped an op-17 surface
        // word) bind their REAL cache-measured duration. Opt-in per walk —
        // loaded ONLY when --errata is passed; the golden file is never
        // edited. Ticks are measured here off each row's WAV with the same
        // law as the manifest loop below — never carried in the sidecar.
        // Applied BEFORE the injections so the two sentinel bands stack
        // (the injections' band refusal sees errata markers only below it).
        if let Some(epath) = errata_path {
            let body = std::fs::read_to_string(epath)
                .map_err(|e| format!("--errata {}: {}", epath.display(), e))?;
            let rows = hwh_logic::paras::parse_errata_tsv(&body)
                .map_err(|e| format!("--errata {}: {}", epath.display(), e))?;
            let mut errata = Vec::new();
            for r in rows {
                let bytes = std::fs::read(dir.join(&r.file))
                    .map_err(|e| format!("--errata: {}: {}", r.file, e))?;
                let rate = u32::from_le_bytes([bytes[24], bytes[25], bytes[26], bytes[27]]) as u64;
                let frames = ((bytes.len() as u64).saturating_sub(44)) / 2;
                let ticks = (frames * 30 / rate.max(1)) as u16;
                if ticks == 0 {
                    return Err(format!(
                        "--errata: {} has a 0-tick duration (zero-time lines are a BUG)",
                        r.file
                    ));
                }
                errata.push(hwh_logic::paras::ErrataDuration {
                    key: r.surface,
                    source_key: r.source,
                    ticks,
                    file: r.file,
                });
            }
            let base = para_lut.clone().unwrap_or_else(hwh_logic::paras::RuntimeWindows::baked);
            para_lut = Some(
                base.with_errata(&errata, &epath.display().to_string())
                    .map_err(|e| format!("--errata {}: {}", epath.display(), e))?,
            );
            if !quiet {
                println!("errata: {} row(s) from {} (durations measured off the cache)", errata.len(), epath.display());
            }
        }
        if !durs.is_empty() {
            let base = para_lut.clone().unwrap_or_else(hwh_logic::paras::RuntimeWindows::baked);
            let base_span: i32 = base.segs.iter().map(|(_, s, e, _)| (*e as i32) - (*s as i32)).sum();
            injected_deltas = Some((base_span, durs.clone()));
            para_lut = Some(
                hwh_logic::paras::RuntimeWindows::with_injections(
                    Some(&base),
                    &durs,
                    &dir.display().to_string(),
                )
                .map_err(|e| format!("--tts-dir: {}", e))?,
            );
            if !quiet {
                println!("speech: {} injected para window(s) from {}", durs.len(), dir.display());
            }
        }
    }
    // Real-speech durations (L2): injected paras carry sentinel marker
    // windows in the table — the timeline needs the marker→ticks map to
    // rebase them onto the sequential arrival (hwh-play-audio's law).
    // MODE-INDEPENDENT: this used to live in the snapshot branch only, so
    // every `--video` walk left the markers unresolved — each injected para
    // floored to the 17-tick minimum and the video walk collapsed (005:
    // ticks 0..937 vs the 2891-tick voiced mixdown — the CEO's ticket).
    if let Some(lut) = &para_lut {
        timeline.set_duration_injections(lut.injection_map());
        timeline.set_duration_errata(lut.errata_map());
    }
    // Under injection the table's injected rows carry SENTINEL MARKER
    // windows (60_000-band) — the real spans are arrival-based and only
    // exist inside the walk. Estimate the effective end (base span + the
    // injected-length deltas) for the surface bound; surplus ticks past the
    // walk's real end surface as the held final frame (the drain law), and
    // the mux cuts to the audio with `-shortest`.
    let estimated_end: Option<u16> = injected_deltas.as_ref().map(|(base_end, durs)| {
        let delta: i32 = durs.iter().map(|d| d.ticks as i32).sum::<i32>() - *base_end;
        // +300 ticks margin: arrival leads/gaps the estimate can't see.
        let end = *base_end + delta + 300;
        end.clamp(0, 60_000) as u16
    });
    let lut_grid_end = || {
        para_lut.as_ref().map(|lut| {
            // marker rows (>= the errata band 55_000; injections 60_000)
            // are excluded — the grid spans the oracle's REAL windows only
            lut.segs
                .iter()
                .map(|(_, _, e, _)| *e)
                .filter(|e| *e < hwh_logic::paras::ERRATA_BASE)
                .max()
                .unwrap_or(0)
        })
    };
    // THE FRAMES-SPAN-AUDIO END (ticket 000 item 2): an explicit --video-end
    // wins; otherwise the video's last frame is the AUDIO SCHEDULE's end —
    // exactly the window hwh-play-audio mixes (every serialized cue end +
    // every injected speech end). That end only exists after a walk, so
    // video mode runs a silent sizing pass first (the same deterministic
    // walk, no snapshots) and the render pass then spans it frame-for-frame.
    let video_span: Option<u16> = if video_dir.is_some() {
        match video_end {
            Some(e) => Some(e),
            None => {
                let mut t = Timeline::with_clock(hwh_assets::SoundClock::open(&root.join("iso_extract")));
                if let Some(lut) = &para_lut {
                    t.set_duration_injections(lut.injection_map());
                    t.set_duration_errata(lut.errata_map());
                }
                let mut size_host = HeadlessHost::new(Palette::from_realized(assets.realized()));
                let mut size_cels = CelResolver::new(&assets);
                let mut size_events: EventLog = Vec::new();
                let sized = hwh_logic::dispatch::walk_play_opt(
                    &play,
                    &mut size_cels,
                    &mut size_host,
                    &mut t,
                    &mut size_events,
                    &[],
                    &mut |_, _| {},
                    para_lut.clone(),
                )
                .map_err(|e| format!("video sizing walk: {}", e))?;
                let speech_end = sized.lines.iter().filter_map(|l| {
                    let m = l.marker?;
                    let lut = para_lut.as_ref()?;
                    // The marker's REAL ticks: an injection row, or an
                    // errata row (ticket A3 — the sidecar-bound paras
                    // block their real audio too).
                    let ticks = lut
                        .injected
                        .iter()
                        .find(|(mm, _, _, _, _)| *mm == m)
                        .map(|(_, _, _, t, _)| *t)
                        .or_else(|| {
                            lut.errata
                                .iter()
                                .find(|r| r.marker == m)
                                .map(|r| r.ticks)
                        })? as u32;
                    Some(
                        l.voice_open
                            .or(l.speech_open)
                            .unwrap_or_else(|| l.window.map(|w| w.0).unwrap_or(l.arrival))
                            as u32
                            + ticks,
                    )
                });
                let end = t
                    .audio_cues()
                    .iter()
                    .map(|c| c.tick as u32 + c.ticks as u32)
                    .chain(speech_end)
                    .max()
                    .unwrap_or(sized.last_tick as u32);
                Some(end.clamp(0, 60_000) as u16)
            }
        }
    } else {
        None
    };
    let mut surface: Vec<u16> = Vec::new();
    if video_dir.is_some() {
        // VIDEO MODE (--video): the surface is EVERY tick 0..=end —
        // 1 tick = 1 frame, the 30-tps real-time law (readout 000 §5); the
        // identical-frame runs ARE the visible per-entry pauses. The span
        // defaults to the audio schedule's own end so the frames reach the
        // audio's tail; an explicit --video-end wins.
        let end = video_end
            .or(video_span)
            .or_else(lut_grid_end)
            .ok_or(
                "--video needs --video-end (or --lut / --tts-dir to estimate the span)",
            )?;
        surface = (0..=end).collect();
    } else {
    match (&para_lut, estimated_end) {
        (Some(_), _) => {
            let max_end = estimated_end.or_else(lut_grid_end).unwrap_or(0);
            let mut t = 0u16;
            while t <= max_end {
                surface.push(t);
                t += 15;
            }
        }
        (None, _) => {
            for w in hwh_logic::PARA_WINDOWS {
                let mut t = w.start;
                while t <= w.end {
                    surface.push(t);
                    t += 15;
                }
            }
            let mut t = 3615u16;
            while t <= 4830 {
                surface.push(t);
                t += 15;
            }
        }
    }
    }
    surface.sort_unstable();
    surface.dedup();
    let surface_set: std::collections::HashSet<u16> = surface.iter().copied().collect();

    // shot-boundary + surface snapshots (copied out of the frame at the
    // boundary/surface tick); VIDEO MODE writes through instead — one PNG
    // per tick, contiguous f{TICK:05}.png (the ffmpeg frame index), so no
    // snap memory. The command arm's write is the post-apply state (the
    // engine applies at its stamp; the surface arm's pre-apply write at the
    // same tick is overwritten — the tick shows the applied state).
    let mut video_written = 0usize;
    let mut snaps: Vec<(u16, Vec<u8>)> = Vec::new();
    let stats = {
        let snaps_ref = &mut snaps;
        let surface_set_ref = &surface_set;
        let written_ref = &mut video_written;
        hwh_logic::dispatch::walk_play_opt(
            &play,
            &mut cels,
            &mut host,
            &mut timeline,
            &mut events,
            &surface,
            &mut |p, frame| match p {
                hwh_logic::WalkProgress::Command { index, tick, cmd } => {
                    if let Some(dir) = video_dir {
                        let path = dir.join(format!("f{:05}.png", tick));
                        if !png::write_indexed(
                            &path,
                            frame.plane(),
                            STAGE_W as u32,
                            STAGE_H as u32,
                            assets.realized(),
                            None,
                        ) {
                            eprintln!("error: cannot write {}", path.display());
                            std::process::exit(1);
                        }
                        *written_ref += 1;
                    } else if index == 0
                        || cmd.op == 18
                        || cmd.op == 9
                        || surface_set_ref.contains(&tick)
                    {
                        snaps_ref.push((tick, frame.plane().to_vec()));
                    }
                }
                hwh_logic::WalkProgress::Surface { tick, .. } => {
                    if let Some(dir) = video_dir {
                        let path = dir.join(format!("f{:05}.png", tick));
                        if !png::write_indexed(
                            &path,
                            frame.plane(),
                            STAGE_W as u32,
                            STAGE_H as u32,
                            assets.realized(),
                            None,
                        ) {
                            eprintln!("error: cannot write {}", path.display());
                            std::process::exit(1);
                        }
                        *written_ref += 1;
                    } else {
                        snaps_ref.push((tick, frame.plane().to_vec()));
                    }
                }
            },
            para_lut,
        )
        .map_err(|e| format!("walk: {}", e))?
    };

    if let Some(dir) = frames_dir {
        std::fs::create_dir_all(dir).map_err(|e| format!("frames dir: {}", e))?;
        for (i, (tick, plane)) in snaps.iter().enumerate() {
            let path = dir.join(format!("shot{:02}_tick{:05}.png", i, tick));
            let ok = png::write_indexed(
                &path,
                plane,
                STAGE_W as u32,
                STAGE_H as u32,
                assets.realized(),
                None,
            );
            if !ok {
                return Err(format!("cannot write {}", path.display()));
            }
        }
        println!(
            "frames: {} shot-boundary + surface PNG(s) written to {}",
            snaps.len(),
            dir.display()
        );
    }
    if let Some(path) = walk_log {
        // The executor's per-entry evidence: one row per LINE UNIT with its
        // arrival/completion/duration and the bound speech window — the
        // pacing gate reads this (the owner's pauses, in ticks).
        use std::fmt::Write as _;
        let mut out = String::from(
            "#\ttick_from\ttick_to\tduration\tspeech_open\twindow\tkind\n",
        );
        for (i, l) in stats.lines.iter().enumerate() {
            let _ = writeln!(
                out,
                "{}\t{}\t{}\t{}\t{}\t{}\t{}",
                i,
                l.arrival,
                l.completion,
                l.completion.wrapping_sub(l.arrival),
                l.speech_open.map(|t| t.to_string()).unwrap_or_else(|| "-".into()),
                l.window
                    .map(|(a, b)| format!("{}..{}", a, b))
                    .unwrap_or_else(|| "-".into()),
                l.kind,
            );
        }
        std::fs::write(path, out).map_err(|e| format!("walk-log {}: {}", path.display(), e))?;
        println!("walk-log: {} line unit(s) written to {}", stats.lines.len(), path.display());
    }
    if let Some(path) = mouth_table {
        // THE MOUTH-TIMELINE TABLE (ticket A1 acceptance): one row per
        // delivered viseme slice — the para, its FINAL window, the slice's
        // tick span and the viseme row si (0 = closed). Injected paras
        // only; the uniform fallback paras carry no phoneme stream.
        use std::fmt::Write as _;
        let mut out = String::from(
            "#\twindow\ttick_from\ttick_to\tsi\tphoneme_slice\n",
        );
        for t in &stats.mouth_tables {
            let win = format!("{}..{}", t.window.0, t.window.1);
            for (from, to, si) in &t.slices {
                let _ = writeln!(out, "{}\t{}\t{}\t{}\t{}\t-", t.para, win, from, to, si);
            }
        }
        std::fs::write(path, out)
            .map_err(|e| format!("mouth-table {}: {}", path.display(), e))?;
        println!(
            "mouth-table: {} armed per-phoneme timeline(s) written to {}",
            stats.mouth_tables.len(),
            path.display()
        );
    }

    if let Some(dir) = video_dir {
        std::fs::create_dir_all(dir).map_err(|e| format!("video dir: {}", e))?;
        println!(
            "video: {} per-tick PNG(s) written to {} (1 tick = 1 frame @ 30 fps)",
            video_written,
            dir.display()
        );
    }

    if !quiet {
        // The absent-SVTTS doctrine (PLAN.md Phase 3): carry measured data
        // openly, print its provenance — the windows are durations.json's
        // own frame reads (readout 004 §2), never a derived formula.
        println!(
            "timeline: para-window law — {} windows ×30 from golden durations.json (readout 004; SVTTS never shipped → LUT replay; op-5 channel semantics + paging law stay open per paras.rs/captions.rs)",
            hwh_logic::PARA_WINDOWS.len()
        );
        if stats.para_unbound.is_empty() {
            println!("timeline: every op-7 bound by para-text identity (0 unbound)");
        } else {
            for note in &stats.para_unbound {
                println!("timeline note: {}", note);
            }
        }
        println!(
            "walk: {} commands applied, {} events, ticks {}..{} (monotonic: {}), final scene {}, staged actors {}",
            stats.commands,
            stats.events,
            stats.first_tick,
            stats.last_tick,
            stats.ticks_monotonic,
            stats.scene,
            stats.actors_staged,
        );
        let mut kinds: Vec<(String, usize)> = Vec::new();
        for e in &events {
            let k = match e {
                hwh_logic::TimelineEvent::SoundCue { .. } => "sound",
                hwh_logic::TimelineEvent::Speak { .. } => "speak",
                hwh_logic::TimelineEvent::TitleCard { .. } => "title",
                hwh_logic::TimelineEvent::Beat { .. } => "beat",
                hwh_logic::TimelineEvent::WordReplace { .. } => "word-replace",
                hwh_logic::TimelineEvent::WalkStart { .. } => "walk-start",
                hwh_logic::TimelineEvent::ActionPlay { .. } => "action-play",
                hwh_logic::TimelineEvent::Restage { .. } => "restage",
                hwh_logic::TimelineEvent::ActionSnd { .. } => "action-snd",
                hwh_logic::TimelineEvent::Opaque { op, .. } => {
                    kinds.push((format!("opaque-op{}", op), 0));
                    continue;
                }
            };
            match kinds.iter_mut().find(|(n, _)| n == k) {
                Some((_, c)) => *c += 1,
                None => kinds.push((k.to_string(), 1)),
            }
        }
        let mut opaque: Vec<(String, usize)> = Vec::new();
        for e in &events {
            if let hwh_logic::TimelineEvent::Opaque { op, .. } = e {
                match opaque.iter_mut().find(|(n, _)| n == &format!("opaque-op{}", op)) {
                    Some((_, c)) => *c += 1,
                    None => opaque.push((format!("opaque-op{}", op), 1)),
                }
            }
        }
        kinds.extend(opaque);
        kinds.sort();
        kinds.dedup();
        println!("events: {}", kinds.iter().map(|(n, c)| format!("{}×{}", n, c)).collect::<Vec<_>>().join(" "));
        println!("resolver misses (unresolved-design/undecodable rows): {:?}", cels.misses);
        if stats.cast_misses.is_empty() {
            println!("cast: every Char slot resolved to its ACTR design (0 misses)");
        } else {
            for note in &stats.cast_misses {
                println!("cast note: {}", note);
            }
        }
    }
    Ok(())
}

fn first_shot_gate(
    root: &Path,
    assets: &Assets,
    play: &Play,
    palette: &Palette,
) -> Result<(), String> {
    use hwh_host::{stage_to_window, STAGE_ORIGIN, TITLE_SLOT};
    // 1. the first op-18 AND the demo's tick-0 op-9 title through the REAL
    //    dispatch path (the golden first shot carries the op-9 title over
    //    the stage — readout 002 §1; the op-9 stamps at tick 0 right after
    //    the shot header and sets the title surface). Applying only the
    //    op-18 would assert an untitled frame against a titled law.
    let cmds: Vec<&Command> = play.chunks().flat_map(|c| c.commands()).collect();
    let first18_idx = cmds
        .iter()
        .position(|c| c.op == 18)
        .ok_or("play contains no op-18 command")?;
    let cmd = cmds[first18_idx];
    let mut state = EngineState::new();
    // The play's cast (scout-cast §5): the staged actor's design resolves
    // from the Char rows through the ACTR identity law before any cel
    // query (the actor rect's oracle comparison keys the SAME cel id).
    let mut timeline = Timeline::new();
    let mut events: EventLog = Vec::new();
    let mut cels = CelResolver::new(assets);
    state.load_cast(play, &cels.cast);
    let mut host = HeadlessHost::new(palette.clone());
    // The executor's LINE UNITS: the shot header + the tick-0 title are the
    // chunk-head line's first ops (the demo's L0) — begin once, stamp at
    // the cursor (0 / 0, the golden law).
    timeline.begin_line(true);
    let stamp = timeline.stamp_for(cmd, false);
    hwh_logic::apply(cmd, stamp, &mut state, &mut events, &mut cels, &mut host)
        .map_err(|e| format!("apply first op-18: {}", e))?;
    if state.scene != 14 {
        return Err(format!("first op-18 scene {} != 14", state.scene));
    }
    if state.backdrop_cel != Some(380) {
        return Err(format!("backdrop cel {:?} != 380", state.backdrop_cel));
    }
    // The first op-9 after the shot header (the tick-0 title card).
    let title_cmd = cmds[first18_idx + 1..]
        .iter()
        .find(|c| c.op == 9)
        .ok_or("play contains no op-9 title after the first shot — the tick-0 law cannot compose")?;
    let title_stamp = timeline.stamp_for(title_cmd, false);
    hwh_logic::apply(title_cmd, title_stamp, &mut state, &mut events, &mut cels, &mut host)
        .map_err(|e| format!("apply first op-9: {}", e))?;
    if state.title_active.is_none() {
        return Err("op-9 applied but no title surface is active".into());
    }
    if hwh_logic::page_at(0).is_some() {
        return Err(
            "caption LUT claims a page at tick 0 — the golden first shot is caption-free (readout 002 §2)"
                .to_string(),
        );
    }

    // 2. oracle planes
    let oracle_bg = png::read_indexed(&std::fs::read(root.join("extracted").join(ORACLE_BACKDROP))
        .map_err(|e| format!("read oracle backdrop: {}", e))?)
    .map_err(|e| format!("decode oracle backdrop: {}", e))?;
    let oracle_actor = png::read_indexed(&std::fs::read(root.join("extracted").join(ORACLE_ACTOR))
        .map_err(|e| format!("read oracle actor: {}", e))?)
    .map_err(|e| format!("decode oracle actor: {}", e))?;

    // 3. PLTE == realized palette (byte order r,g,b)
    let pal = host.palette().entries();
    let pal_eq = |a: &hwh_assets::Rgb, b: &hwh_assets::Rgb| a.r == b.r && a.g == b.g && a.b == b.b;
    if !oracle_bg.palette.iter().zip(pal).all(|(a, b)| pal_eq(a, b)) {
        return Err("oracle backdrop PLTE != realized palette".into());
    }
    if !oracle_actor.palette.iter().zip(pal).all(|(a, b)| pal_eq(a, b)) {
        return Err("oracle actor PLTE != realized palette".into());
    }

    // 4. region assertions. The title-ink mask is computed FIRST (the
    //    op-9 already drew it into the plane — the TOPMOST stage, owner
    //    ruling 2026-11-05: over backdrop AND actors), so both oracle
    //    loops can skip its pixels: the composite's title ink lawfully
    //    overdraws the backdrop oracle AND the actor oracle.
    let (title_text, _until) = state.title_active.as_ref().unwrap();
    let mut title_scratch = hwh_host::Framebuffer::new();
    let title_ext = hwh_host::draw_title(&mut title_scratch, title_text, state.title_band_origin);
    let title_mask = title_scratch.plane().to_vec();
    let is_title_ink = |x: i32, y: i32| {
        x >= 0
            && y >= 0
            && x < STAGE_W as i32
            && y < STAGE_H as i32
            && title_mask[y as usize * STAGE_W as usize + x as usize] == hwh_host::TITLE_SLOT
    };
    let actor = state
        .actors
        .values()
        .next()
        .ok_or("first shot staged no actors")?;
    let resolved = cels
        .actor_cel(actor.design, actor.resolved_pose(), actor.armed())
        .ok_or("Gary staged cel unresolved — POSE variant row missing")?;
    let (ox, oy) = resolved.offset;
    let (wx, wy) = stage_to_window(actor.x as i32, actor.y as i32);
    let (wx, wy) = (wx + ox, wy + oy);
    let aw = resolved.image.width as i32;
    let ah = resolved.image.height as i32;
    // The EXPR eye overlay (law 9) draws INSIDE the actor rect from tick 0
    // — the scene-14 staging record carries mood 7, whose w1 row is cel
    // 16419, independently golden-fit on the scene-14 head box (9.80 vs
    // 13.44 NONE, readout-1653/000 §4). The oracle is the BARE 16402 body,
    // so the overlay's own rect is excluded below — cited, not silently
    // skipped (the same pattern as the dressing rect).
    let eye = cels.actor_eye_cel(actor.design, actor.resolved_pose(), actor.armed(), actor.mood);
    let eye_rect = eye.as_ref().map(|e| {
        let (ex, ey) = e.offset;
        (wx + (ex - ox), wy + (ey - oy), e.image.width as i32, e.image.height as i32)
    });
    let in_eye = |x: i32, y: i32| match eye_rect {
        Some((ex, ey, ew, eh)) => x >= ex && x < ex + ew && y >= ey && y < ey + eh,
        None => false,
    };
    // THE FACE PIECE (the composite's cover law, scout-mouth-chrome §A.2):
    // {D}{X}04 draws OVER the body inside the actor rect from tick 0 — the
    // oracle is the BARE 16402 body, so the face's own rect is excluded
    // exactly like the eye's (cited, not silently skipped).
    let face = cels.actor_face_cel(actor.design, actor.resolved_pose(), actor.armed());
    let face_rect = face.as_ref().map(|f| {
        let (fx, fy) = f.offset;
        (wx + (fx - ox), wy + (fy - oy), f.image.width as i32, f.image.height as i32)
    });
    let in_face = |x: i32, y: i32| match face_rect {
        Some((fx, fy, fw, fh)) => x >= fx && x < fx + fw && y >= fy && y < fy + fh,
        None => false,
    };
    // THE MOUTH BAND at its rest row si 0 (the reset law 1050:086b — the
    // closed-lips cel draws at rest too, scout-mouth-chrome §A.2): the
    // band's own rect inside the actor rect, excluded like the eye/face.
    let mouth0 = cels.actor_mouth_cel(actor.design, actor.resolved_pose(), actor.armed(), actor.mood, 0);
    let mouth_rect = mouth0.as_ref().map(|m| {
        let (mx, my) = m.offset;
        (wx + (mx - ox), wy + (my - oy), m.image.width as i32, m.image.height as i32)
    });
    let in_mouth0 = |x: i32, y: i32| match mouth_rect {
        Some((mx, my, mw, mh)) => x >= mx && x < mx + mw && y >= my && y < my + mh,
        None => false,
    };
    let plane = host.frame().plane();
    let sw = STAGE_W as usize;

    // 4a. backdrop region == oracle 380, excluding actor rect + title box
    if oracle_bg.width != 500 || oracle_bg.height != 250 {
        return Err(format!(
            "oracle backdrop is {}x{}, expected 500x250",
            oracle_bg.width, oracle_bg.height
        ));
    }
    let (tx0, ty0, tx1, ty1) = TITLE_BOX;
    let (dx0, dy0, dx1, dy1) = DRESSING_RECT;
    let in_dressing =
        |x: i32, y: i32| x >= dx0 && x < dx1 && y >= dy0 && y < dy1;
    for by in 0..oracle_bg.height as i32 {
        for bx in 0..oracle_bg.width as i32 {
            let x = STAGE_ORIGIN.0 + bx;
            let y = STAGE_ORIGIN.1 + by;
            let in_actor = x >= wx && x < wx + aw && y >= wy && y < wy + ah;
            let in_title = x >= tx0 && x < tx1 && y >= ty0 && y < ty1;
            if in_actor || in_title || in_dressing(x, y) || is_title_ink(x, y) {
                continue;
            }
            let ours = plane[y as usize * sw + x as usize];
            let want = oracle_bg.pixels[(by as u32 * oracle_bg.width + bx as u32) as usize];
            if ours != want {
                return Err(format!(
                    "backdrop mismatch at backdrop ({},{}): composite {} != oracle {}",
                    bx, by, ours, want
                ));
            }
        }
    }

    // 4b. actor rect == oracle 16402 where oracle index != 255
    //     (excluded: the dressing-over-actor overlap — readout 000 §4.4 —
    //     the TITLE-over-actor overlap — the owner's topmost-title ruling
    //     2026-11-05: the title ink draws over Gary, so those pixels are
    //     asserted by the title pass, not this one — and everything
    //     outside the stage interior, which the chrome strips overdraw by
    //     construction — readout 000 §4.5 "no chrome pixel ever covers
    //     the stage interior"; Gary's cel reaches window row 297, well
    //     inside the subtitle strip's rows).
    let stage_interior = |x: i32, y: i32| {
        x >= STAGE_ORIGIN.0
            && x < STAGE_ORIGIN.0 + 500
            && y >= STAGE_ORIGIN.1
            && y < STAGE_ORIGIN.1 + 250
    };
    for py in 0..ah {
        for px in 0..aw {
            let want = oracle_actor.pixels[(py as u32 * oracle_actor.width + px as u32) as usize];
            if want == 255 {
                continue; // skip-index law
            }
            let x = wx + px;
            let y = wy + py;
            if x < 0 || y < 0 || x >= STAGE_W as i32 || y >= STAGE_H as i32 {
                return Err(format!("actor pixel ({},{}) off-plane at ({},{})", px, py, x, y));
            }
            if !stage_interior(x, y) {
                continue; // chrome territory (readout 000 §4.5)
            }
            if in_dressing(x, y) {
                continue; // dressing-over-actor overlap (readout 000 §4.4)
            }
            if is_title_ink(x, y) {
                continue; // title-over-actor overlap (owner topmost-title
                          // ruling 2026-11-05 — asserted by the title pass)
            }
            if in_eye(x, y) {
                continue; // EXPR eye overlay 16419 (law 9 — golden-fit
                          // 9.80 vs 13.44 NONE, readout-1653/000 §4)
            }
            if in_face(x, y) {
                continue; // the {D}{X}04 face piece over the body (the
                          // composite cover law, scout-mouth-chrome §A.2)
            }
            if in_mouth0(x, y) {
                continue; // the rest si0 band cel (the reset law 1050:086b)
            }
            let ours = plane[y as usize * sw + x as usize];
            if ours != want {
                return Err(format!(
                    "actor mismatch at cel ({},{}): composite {} != oracle {}",
                    px, py, ours, want
                ));
            }
        }
    }

    // 4c. the tick-0 title ink (readout 002 §1 render law, generated comic
    //     face at the OWNER'S SIZE — 2026-11-05 round-5 ruling, the 36 px
    //     centered-band atlas): the plane must carry the title draw exactly
    //     where the law puts it. Geometry is asserted against the GENERATED
    //     table's law-pen extents for "Friends Forever?" (cols 192..444,
    //     cap top 137, baseline ink row 160 — no descender in the string;
    //     printed by gen_comicsans_title_atlas.py), NOT against golden
    //     pixels; the slot pass proves the composed plane really carries
    //     the ink.
    {
        let ext = title_ext;
        if ext.pixels == 0 {
            return Err("title draw laid no ink — comic title atlas or pen law broken".into());
        }
        // Law rows 137..160: cap top 137, baseline ink row 160 (the 24-row
        // block centered in the golden 134..163 band; owner size ruling
        // 2026-11-05. The 45 px atlas' 134..163 law belonged to the
        // superseded size; the generated face has no descender in this
        // string).
        if ext.first_row != 137 || ext.last_row != 160 {
            return Err(format!(
                "title ink rows {}..{} != comic law 137..160 (cap top 137, baseline ink row 160)",
                ext.first_row, ext.last_row
            ));
        }
        let (tbx0, tby0, tbx1, tby1) = TITLE_BOX;
        if ext.first_col < tbx0 || ext.last_col >= tbx1 || ext.first_row < tby0 || ext.last_row >= tby1 {
            return Err(format!(
                "title ink cols {}..{} rows {}..{} escapes the measured TITLE_BOX {:?}",
                ext.first_col, ext.last_col, ext.first_row, ext.last_row, TITLE_BOX
            ));
        }
        // Comic-face law (gen_comicsans_title_atlas.py law-pen print, exact:
        // the same fixed-point arithmetic in the generator and this draw).
        if ext.first_col != 192 || ext.last_col != 444 {
            return Err(format!(
                "title ink cols {}..{} != comic law 192..444",
                ext.first_col, ext.last_col
            ));
        }
        // Collision-safe ink pass: glyph boxes may overlap by a pixel (same
        // ink color), so compare the mask's WRITE SET, not the bit count.
        // OWNER RULING 2026-11-05 (topmost title): NOTHING may occlude the
        // title — every mask pixel must be visible realized slot 53 in the
        // composed plane. (This REVERSES the behind-actors allowance of
        // readout 003 §Evidence #7: Gary, the dressing and the chrome all
        // pass UNDER the title ink now.)
        let mut slot_misses = 0u32;
        for (i, &b) in title_mask.iter().enumerate() {
            if b != hwh_host::TITLE_SLOT {
                continue;
            }
            if plane[i] != TITLE_SLOT {
                slot_misses += 1;
            }
        }
        if slot_misses != 0 {
            return Err(format!(
                "{} title mask pixels are not visible realized slot {} (the topmost-title law admits no occluders)",
                slot_misses, TITLE_SLOT
            ));
        }
        println!(
            "title ink: \"{}\" mask {} px at cols {}..{} rows {}..{} == realized slot {} (36 px comic law cols 192..444), fully visible — title TOPMOST (owner ruling 2026-11-05)",
            title_text
                .chars()
                .filter(|&c| !c.is_control())
                .collect::<String>(),
            ext.pixels, ext.first_col, ext.last_col, ext.first_row, ext.last_row, TITLE_SLOT,
        );
    }

    // 5. chrome frame lines (readout 000 §1): the four frame-line runs are
    //    the frame-line palette slot at >= 95% of their lengths.
    cels
        .chrome
        .as_ref()
        .ok_or("MAIN chrome cels 958..962 did not load — the theater frame cannot compose")?;
    let line_slot = pal
        .iter()
        .position(|c| (c.r, c.g, c.b) == FRAME_LINE_RGB)
        .ok_or("chrome frame-line color (139,143,49) not in the realized palette")?
        as u32;
    let line_run = |name: &str, coords: &[(i32, i32)]| -> Result<(), String> {
        let hits = coords
            .iter()
            .filter(|&&(x, y)| plane[y as usize * sw + x as usize] as u32 == line_slot)
            .count();
        if (hits as f64) < 0.95 * coords.len() as f64 {
            return Err(format!(
                "chrome line {}: only {}/{} px are realized slot {} (139,143,49)",
                name,
                hits,
                coords.len(),
                line_slot
            ));
        }
        Ok(())
    };
    let row20: Vec<(i32, i32)> = (69..=570).map(|x| (x, 20)).collect();
    let row271: Vec<(i32, i32)> = (69..=570).map(|x| (x, 271)).collect();
    let col69: Vec<(i32, i32)> = (21..=270).map(|y| (69, y)).collect();
    let col570: Vec<(i32, i32)> = (21..=270).map(|y| (570, y)).collect();
    line_run("row 20 cols 69..570", &row20)?;
    line_run("row 271 cols 69..570", &row271)?;
    line_run("col 69 rows 21..270", &col69)?;
    line_run("col 570 rows 21..270", &col570)?;
    println!(
        "gate: first op-18 `<< 18 14 1 6 57 42 1 3 7 >>` — scene {} backdrop cel 380 at ({},{}); \
         cel ACTORS3#16402 (anchor offset {:?}) at window ({},{}) = stage ({},{}) + origin + pin law; \
         EXPR eye overlay {:?} (mood {} → law 9) at {:?}; \
         dressing 381 at (70,187) excluded rect (70,187)-(509,271); chrome 958..962 lines at \
         row 20 / row 271 / col 69 / col 570 >= 95% slot {}",
        state.scene,
        STAGE_ORIGIN.0,
        STAGE_ORIGIN.1,
        (ox, oy),
        wx,
        wy,
        actor.x,
        actor.y,
        eye.as_ref().map(|e| (e.image.width, e.image.height)),
        actor.mood,
        eye_rect,
        line_slot
    );
    Ok(())
}
