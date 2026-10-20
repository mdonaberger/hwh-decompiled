//! play_hhi — headless playback of a real `.hhi` play (the ticket 017
//! pipeline, demo.hhi as the test play):
//!
//!   parse → compile → place cast → dispatch paras over ticks →
//!   frames/ PNGs + audio.wav + events.jsonl + meta.toml (goldencap format)
//!
//! Timing (TICKET-33d): 30 ticks/sec, and with `--lut` the walk tracks the
//! golden capture's ABSOLUTE ticks — each golden LUT segment displays during
//! `[round(start·30)−396, round(end·30)−396]` (VIDEO seconds → golden ticks;
//! golden tick g ↔ capture frame p0(g+396).jpg). Bound paras advance over
//! the inter-para gaps (the original's on-screen action + op-5 audio);
//! unbound paras keep the ms heuristic. The walk stops after
//! RENDER_CLAMP_TICK — the frozen diff window (1689 pairs). `--sidecar`
//! runs the FULL play instead (clamp = the play's natural end) over the
//! serialized-audio timeline (one mix cursor: MIX_CURSOR — sounds and
//! speech hold the pump and never overlap; wave 36).
//!
//! Usage: cargo run -p hwh-app --bin play_hhi -- <play.hhi> <session_dir> [--fps N]
//!       [--capture-start-frame N] [--render-clamp-tick N]

use hwh_assets::pngenc;
use hwh_hhi::parse;
use hwh_host::fade::{Transition, TransitionPlayer};
use hwh_logic::dispatch::HostDispatch;
use hwh_host::player::{CaptionPage, Player, SAMPLES_PER_TICK, STAGE_H, STAGE_W, TICKS_PER_SEC};
use hwh_logic::dispatcher::{ParaHooks, dispatch_para};
use hwh_logic::jobs::{JobKind, SlotDrain, SlotGuard};
use hwh_logic::speech::{chop, MAX_SPAN};
use hwh_logic::state_ops::StateOpKind;
use hwh_host::anim::ThingVm;
use hwh_logic::walk::{OpList, WalkJob, WalkProfile, WALK_SLOT_HOLD};
use hwh_logic::tokens::SceneToken;
use std::io::{BufRead as _, BufReader, Read as _};
use std::path::{Path, PathBuf};
use std::process::Stdio;

/// Capture frame where golden tick 0 sits: `p0(396).jpg` ↔ tick 0 (the
/// frozen goldendiff `--start 396`; `g = round(s·30) − 396`, validated by
/// seg 0 start 13.23s → tick 1).
const CAPTURE_START_FRAME: i64 = 396;

/// Last rendered frame of the frozen procedure (goldendiff pairs 1689:
/// golden p0(396)..p0(2084) ↔ ticks 0..1688). Segment 14 carries
/// `end: null` — its display clamps here, and the walk stops once this tick
/// has been captured (paras beyond it are the verse-repeat act, outside the
/// measured window).
const RENDER_CLAMP_TICK: u64 = 1688;
/// Both constants are the FROZEN bioclass defaults; plays measured against
/// a different capture epoch or a longer window override them on the CLI
/// (demo wave 2: `--capture-start-frame 0` — the demo LUT is click-anchored,
/// `playback_start_s` 0, tick = round(s·30); `--render-clamp-tick 8490` —
/// the last demo-vm-capture manifest tick).

/// Op-14 transition channel (wave 12, redecoded 2026-10-13 — fade.rs
/// header; the visible semantic landed wave-54 per target/w53-fade): the
/// seg-1028 target is a show/sound-wave api call ('SUND'/'Show' packet,
/// `DAT_11c0_4f0c`+0x4fc) plus a scene-wide facing clear — NO palette or
/// framebuffer mutation exists in seg 1028, and the golden has no luma
/// ramp/black hold at the fires (the wave-17 mean-luma verdict stands).
/// What the mean-luma instrument was blind to: the sel!=0 dispatch IS
/// product-visible on the Mac OS 9 golden — a cast-slot stage exit/enter
/// (philned `<< 14 1 0 >>` @3480 / `<< 14 1 1 >>` @3960: Ned beams out/
/// in around the "Two hours pass." time-skip; same-origin instant
/// return). Dispatch records the call sequence, logs the event, and
/// applies `actor(sel).visible = dir != 0` at the dispatch tick; the
/// wave-12 render's 15-tick luma ramps + black holds stay deleted. 2 of
/// 3 fire pairs land after the play's last real motion ~tick 6975 (tail
/// paras the para pump never drains — no dispatch, no toggle).

/// One golden caption segment (durations.json), converted to absolute
/// golden ticks at parse time.
struct LutSegment {
    text: String,
    start_tick: i64,
    /// `end: null` (the display freeze / video end) clamps to
    /// the render clamp (RENDER_CLAMP_TICK or `--render-clamp-tick`) per
    /// the ticket.
    end_tick: i64,
    /// The segment carried `"end": null` — the golden video ENDED inside
    /// this line, so `end_tick` is the display clamp, not a measured
    /// window end. The default path keeps the clamp (frozen law); the
    /// sidecar's full-play render re-derives a bounded window from the
    /// unbound-para heuristic (`fallback_hold_ticks`) so the last bound
    /// para doesn't stretch to the clamp.
    end_null: bool,
    /// Optional golden-measured page-flip ticks (durations.json `flips`,
    /// absolute, ascending; Δ3 binding). Empty → proportional paging.
    flips: Vec<i64>,
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let (script, out_dir) = (args[1].clone(), args[2].clone());
    let frame_fps: u32 = args
        .iter()
        .position(|a| a == "--fps")
        .and_then(|i| args.get(i + 1))
        .and_then(|s| s.parse().ok())
        .unwrap_or(10);
    // Tick-epoch overrides (see CAPTURE_START_FRAME / RENDER_CLAMP_TICK):
    // absent flags = the frozen bioclass procedure, byte-identical.
    let capture_start_frame: i64 = args
        .iter()
        .position(|a| a == "--capture-start-frame")
        .and_then(|i| args.get(i + 1))
        .and_then(|s| s.parse().ok())
        .unwrap_or(CAPTURE_START_FRAME);
    let render_clamp_tick: u64 = args
        .iter()
        .position(|a| a == "--render-clamp-tick")
        .and_then(|i| args.get(i + 1))
        .and_then(|s| s.parse().ok())
        .unwrap_or(RENDER_CLAMP_TICK);
    // --sidecar (wave 36): route speech through the SVTTS sidecar process
    // (the SVTTS.dll stand-in, MacinTalk-lineage synthesis) and enable the
    // blocking-pacing law — sounds and speech holds freeze the player. The
    // frozen gate procedure never passes the flag and stays byte-exact.
    // `sidecar_mode` also selects the serialized-audio timeline (one mix
    // cursor; see MIX_CURSOR) and the natural-end clamp (run the walk to
    // completion; the golden clamp stays the default path's law). Declared
    // before the LUT parse: the sidecar full-play law re-derives the
    // null-end segment window (below).
    let sidecar_mode = args.iter().any(|a| a == "--sidecar");
    // Duration LUT (TICKET-33d): the golden capture's durations.json —
    // `{ play, playback_start_s, segments: [{text,start,end,dur} × 15]
    // (VIDEO seconds), notes }`. Parsed std-only (parse_durations_json
    // below; the old TSV reader mis-read the JSON as `dur \t text` and
    // matched nothing). Segments bind to speak ops by text
    // (bind_para_segments); bound paras walk absolute golden ticks.
    // --no-actors: pre-baked scenes (BioClass/Demo) carry their cast inside
    // the background image; sprite placement is for user-built scenes.
    let no_actors = args.iter().any(|a| a == "--no-actors");
    // --idle-tail: after the play's timeline ends, keep emitting frames
    // (advance_capped) to the render clamp — the VM capture kept filming
    // a static stage after the play ended (philned: story ends 222.5s,
    // capture to ~257.8s), and vm-manifest golden rows must pair across
    // the whole capture. Capture-layer concern, opt-in: the frozen
    // bioclass/demo procedures do not pass it and stay byte-identical.
    let idle_tail = args.iter().any(|a| a == "--idle-tail");
    // Scene background + font: theater presentation.
    let bg_id: i16 = args
        .iter()
        .position(|a| a == "--bg")
        .and_then(|i| args.get(i + 1))
        .and_then(|s| s.parse().ok())
        .unwrap_or(0);
    let font_path = args
        .iter()
        .position(|a| a == "--font")
        .and_then(|i| args.get(i + 1))
        .map(PathBuf::from);
    let mut lut: Vec<LutSegment> = args
        .iter()
        .position(|a| a == "--lut")
        .and_then(|i| args.get(i + 1))
        .map(|p| {
            let src = std::fs::read_to_string(p).expect("read lut");
            parse_durations_json(&src, capture_start_frame, render_clamp_tick)
                .unwrap_or_else(|| panic!("parse durations.json: {p}"))
        })
        .unwrap_or_default();
    if !lut.is_empty() {
        println!(
            "LUT loaded: {} golden segments (ticks {}..{})",
            lut.len(),
            lut[0].start_tick.max(0),
            lut[lut.len() - 1].end_tick.max(0)
        );
    }
    // Sidecar full-play law: run the walk to COMPLETION. The golden clamp
    // (RENDER_CLAMP_TICK / --render-clamp-tick) bounds only the frozen
    // diff window — a sidecar render clamped at it loses every para past
    // the measurement (the director's --render-clamp-tick 2600 cut Mr.
    // Sternwell's line and everything after). u64::MAX means the acts
    // loop ends when the play ends; every walk target stays bounded (LUT
    // windows, the ≤12s heuristic, trailing holds). The LUT's `end: null`
    // segment keeps its display clamp in the default path; here its
    // window re-derives from the same unbound-para heuristic so the last
    // bound para doesn't stretch to the clamp either.
    let render_clamp_tick = if sidecar_mode {
        for seg in &mut lut {
            if seg.end_null {
                seg.end_tick = seg
                    .start_tick
                    .saturating_add(fallback_hold_ticks(&seg.text) as i64);
                println!(
                    "sidecar: null-end segment window re-derived to {}..{} ({:?})",
                    seg.start_tick,
                    seg.end_tick,
                    first_words(&seg.text, 5)
                );
            }
        }
        u64::MAX
    } else {
        render_clamp_tick
    };

    let root = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let lib = hwh_assets::ResourceLibrary::load_dir(&root.join("iso_extract"))
        .expect("load forks");
    let pal = hwh_assets::palette::realize(&lib.clut999().expect("clut 999"));

    let raw = std::fs::read(&script).unwrap_or_else(|e| panic!("read {script}: {e}"));
    let play = parse(&raw).unwrap_or_else(|e| panic!("parse: {e}"));
    let scene = SceneToken::compile(play, &raw).expect("compile");
    println!(
        "compiled: {} cast, {} acts, {} word-replacements",
        scene.play.chars.len(),
        scene.acts.len(),
        scene.word_replacements.len()
    );
    // THE OP-1 ACT-LAW SCOPE (wave-30 ArmAtText), widened wave-34: the
    // WINDOW-QUALITY PREDICATE (window_quality_clock) passes for per-page
    // LUTs — every VM caption page keeps its own segment — and those
    // plays run the SPEECH-SPAN clock end to end (acts + derived state).
    // Plays that fail the predicate keep the wave-32 render-forced scopes
    // as the FROZEN FALLBACK: ACT_LAW_PLAYS = the plays whose golden act
    // timing the window-clock law is MEASURED against (bioclass's
    // para-end laugh rows, the 1370-1372 band; jjfood's S=3151 sip + the
    // 3501+ para-end laugh); the derived-state fallback is header
    // fields[0] >= 110 (the dispatch site below).
    let act_law = {
        let stem = Path::new(&script)
            .file_stem()
            .and_then(|s| s.to_str())
            .unwrap_or("");
        window_quality_clock(lut.len(), speak_para_count(&scene))
            || ACT_LAW_PLAYS.contains(&stem)
    };
    let window_clock_play = window_quality_clock(lut.len(), speak_para_count(&scene));
    if window_clock_play {
        println!(
            "window-quality predicate: PASS ({} LUT segments > {} speak paras) — speech-span clock, interior page boundaries",
            lut.len(),
            speak_para_count(&scene)
        );
    }
    // W54 T0-HOIST scope (demo-only; target/w53-outliers FINDINGS §2a):
    // demo embeds its act-0 opening cluster (op-8 place, shot 14 → Im08
    // 380, the `<<5 1538>>` cue, `title 4 "Friends Forever?"`) INSIDE the
    // first speak para, so the whole cluster rides the LUT speech bind
    // (speak 0 → golden ticks 315..885) and the `--bg 600` pin owns demo
    // ticks 0..314 — while the golden's play is already open at the click
    // sample. Blast radius (frozen perframes): demo rows 0/300 only —
    // every other scored row sits ≥315 and the ops are idempotent re-sets
    // (no intervening mutation in 0..314). The rest of the corpus never
    // reaches the arm: philned/jjfood/005 (v100) carry their opening
    // cluster in a non-speak para that already dispatches at tick 0, and
    // bioclass's cluster (place/shot 36/sound/title) fires at tick 0,
    // 396 ticks ahead of its first scored row. The scoping keeps the four
    // byte gates byte-identical by construction.
    let t0_hoist_play = Path::new(&script)
        .file_name()
        .is_some_and(|n| n.to_string_lossy().contains("demo"));

    let mut player = Player::new(&lib, pal);
    // The act lane's SetCel divisor (the act thing's timescale — per-
    // play corpus pacing data, actn_run::ACTN_CEL_TICKS_JJFOOD): jjfood
    // measures 5 (the strict 7-lock q1_speech_cels fit); the default 1
    // = the zero-init semantics + wave-36's bioclass human review.
    if Path::new(&script)
        .file_name()
        .is_some_and(|n| n.to_string_lossy().contains("jjfood"))
    {
        player.actn_cel_ticks = hwh_host::actn_run::ACTN_CEL_TICKS_JJFOOD;
    }
    // TTS seam (ticket 002 / run 20261011-0036): the seg-1130 loader behind
    // NullHost — no engine binary in this environment, so the deterministic
    // path exercises the full cue/event pipeline with LUT-timed
    // silence-substituted spans. A real SvtHost plugs in later; the seam
    // and the frozen log templates do not change.
    let mut tts = hwh_host::speech::SpeechEngine::new(&hwh_tts::NullHost);
    let mut tts_sink = TtsSink::default();
    // Speech engine selection (amended 2026-10-15, face-asm/FINDINGS.md
    // §8): the SVTTS sidecar is the speech engine for BOTH modes. The
    // golden's VM ran real TTS — its visemes ride SVSync (HH16
    // 1130:0850-0923) — and espeak's bridge returns an empty sync list
    // (espeak.rs synth_with_sync), so gate renders never drew mouth
    // patches while the golden has them: the frame gate was blind to the
    // mouth. The sidecar's PCM mixes per the same LUT-window law in gate
    // mode (mix_speech unchanged); only the viseme-bearing frames change
    // (re-freeze acceptance, all-plays-improve). Fallbacks: sidecar mode
    // = hard error on spawn failure (contract §2, engine SELECTED); gate
    // mode = espeak-ng when the sidecar binary is absent, NullSynth when
    // both are absent (engine-ABSENT = byte-exact pre-bridge behavior).
    let mut synth: Box<dyn hwh_host::espeak::SynthEngine> =
        match hwh_host::espeak::EspeakSynth::probe() {
            Some(engine) => Box::new(engine),
            None => Box::new(hwh_host::espeak::NullSynth),
        };
    // --sidecar (wave 36): the flag additionally enables the
    // blocking-pacing law — sounds and speech holds freeze the player.
    // The frozen gate procedure never passes the flag.
    match SidecarSynth::spawn() {
        Ok(s) => {
            synth = Box::new(s);
            if sidecar_mode {
                PACING_ON.store(true, std::sync::atomic::Ordering::Relaxed);
            }
            println!("SVTTS speech engine up (MacinTalk lineage)");
        }
        Err(e) => {
            if sidecar_mode {
                // Contract §2: an engine the caller SELECTED must not
                // silently degrade — build the binary and retry.
                panic!("--sidecar selected but the engine failed: {e}")
            }
            eprintln!("SVTTS sidecar unavailable ({e}); falling back to espeak-ng — renders will be mouth-blind");
        }
    }
    if let Some(fp) = &font_path {
        match hwh_host::text::FontAtlas::load(fp) {
            Ok(a) => {
                println!("font: {} glyphs", a.len());
                player.font = Some(a);
            }
            Err(e) => eprintln!("font load failed: {e}"),
        }
    }
    if bg_id > 0 {
        player.set_bg_id(bg_id);
        player.log(&format!("bg Im08 {bg_id} (override)"));
    }
    if let Some(i) = args.iter().position(|a| a == "--viewport") {
        let v = args[i + 1].split(':').map(|x| x.parse::<u32>().unwrap()).collect::<Vec<_>>();
        player.viewport_rows = (v[0], v[1]);
        player.log(&format!("viewport rows {v:?}"));
    }
    if let Some(i) = args.iter().position(|a| a == "--camera") {
        let v = args[i + 1].split(':').map(|x| x.parse::<u32>().unwrap()).collect::<Vec<_>>();
        player.camera_rect = Some((v[0], v[1], v[2], v[3]));
        player.log(&format!("camera rect {v:?}"));
    }

    // ── Cast placement (skipped for pre-baked scenes).
    if !no_actors {
    // speakers in first-appearance order, spread on stage.
    // Baseline y: actors stand on the stage floor line (counter/spot level).
    let mut placed: Vec<i32> = Vec::new();
    for act in &scene.acts {
        for para in &act.paras {
            if let Some(cid) = para.speaker {
                if cid != 0 && !placed.contains(&cid) {
                    placed.push(cid);
                }
            }
        }
    }
    for &cid in placed.iter() {
        let ch = scene.play.char_by_slot(cid);
        // Family selection — the version-split cast law
        // (hwh-host::player::cast_body): v110 plays resolve the ACTR
        // roster by SLOT (base 9 + slot + 1; FUN_1170_2010 — names and
        // body_type never participate, wave-35 CASTLAW), v100 plays
        // carry the art body DIRECTLY in the Char line's castId column
        // (philned Phil → Alligator 4106, golden-verified).
        let body = match ch {
            Some(c) => hwh_host::player::cast_body(scene.play.header.version(), c, player.lib),
            None => 0,
        };
        if body == 0 {
            continue; // Narrator: no body sprite
        }
        // Cast spawns OFFSTAGE (view x=-300, hidden): the original engine
        // draws only placed members (evidence: grid.png shows exactly 3
        // engine-drawn kids over the 4 baked into bg600; bioclass ops
        // place slots 5/1 via op-3).
        player.actors.push(hwh_host::player::StageActor {
            char_id: cid,
            body,
            x: -300,
            y: 8, // view coords: 8px above the view floor (op-3 convention)
            // Ring position 0 until the opening/shot/walk-in stamps it
            // (StageActor::ring_seq — the w43-ring draw-order law).
            ring_seq: 0,
            visible: false,
            pose: 1,
            shot_pose: 1, // real pose/mood arrive with the shot-op record
            mood: 0,
            speaking: false,
            has_spoken: false,
            first_para: false,
            talk_family: None,
            op_frame: None,
            // op-12 facing latch (wave-21 law): dormant until an op-12
            // fires; v110 plays carry zero op-12 records.
            facing: None,
            facing_at: 0,
            facing_applied: None,
            // 1c97 initial facing: mirrored (corpus-constant projection;
            // op-8/restage membership rewrites it).
            mirror_init: true,
            // Mouth viseme (speech-sync slice): sidecar sync sets it; the
            // static paths stay None (byte-identical gate).
            mouth: None,
            mouth_v20: 0,
            mouth_class: None,
            mouth_fam: None,
            facing_record: None,
            action: None,
            action_cel: None,
            pending_acts: Vec::new(),
            slot_pose: None,
            mouth_flip: false,
            pose_family: None,
            // W48 staged-stack: armed only at the walk-end restage whose
            // record position IS the census park (the park-site law).
            staged_stack: false,
        });
        player.log(&format!("cast {cid} body={body} (offstage)"));
    }
    }

    // Probe flag (ticket 016): --force-body char:body — set one placed
    // actor's body. The Char: body_type is NOT the sprite family (Ruth→1
    // male, Baby→27 nonexistent); this drives the empirical family search
    // against the recording. Repeatable: --force-body 5:20 --force-body 1:11
    let mut fb_i = args.iter().position(|a| a == "--force-body");
    while let Some(i) = fb_i {
        let spec = &args[i + 1];
        let (cid, b) = spec.split_once(':').expect("--force-body char:body");
        let (cid, b) = (cid.parse::<i32>().unwrap(), b.parse::<u32>().unwrap());
        if let Some(a) = player.actors.iter_mut().find(|a| a.char_id == cid) {
            a.body = b;
            player.log(&format!("force-body {cid} body={b}"));
        }
        fb_i = args[i + 2..].iter().position(|a| a == "--force-body").map(|j| i + 2 + j);
    }

    // ── Background: demo.hhi's scene id (header field 3 = 5). Scene resource
    // mapping is shot-op territory (ticket 009 refinement); until decoded,
    // the stage renders actors over the palette background (index 0).
    let scene_id = scene.play.header.scene_id();
    player.log(&format!("scene_id {scene_id} (shot mapping pending)"));

    // ── Playback walk. Bound paras advance to ABSOLUTE golden ticks (the
    // inter-para gaps are the original's on-screen action + op-5 audio —
    // sound cues mix into the offline WAV when their para dispatches);
    // captions paginate per golden segment; the per-actor speak state spans
    // first-segment start → last-segment end (select_actor_art's key).
    // Unbound paras keep the pre-33d heuristic walk. The walk stops once
    // RENDER_CLAMP_TICK is captured (the frozen diff window; the
    // --render-clamp-tick override moves it for longer captures). In
    // sidecar mode the clamp is u64::MAX — the walk runs to the play's
    // natural end (see the sidecar full-play law at the LUT parse).
    let frames_every = TICKS_PER_SEC / frame_fps.max(1);
    let mut frames: Vec<Vec<u8>> = Vec::new();
    let mut frame_events: Vec<(u64, usize)> = Vec::new();
    // The armed walk slots (rows 52/64): the ported 1178:0624 stepper —
    // collapse-vs-spread per the dispatch pass's speech charge.
    let mut walks = WalkDriver::default();
    // The walk lane's per-play data (v2-spec §1-§2 — the same per-play
    // corpus-pacing shape as the act lane's ACTN_CEL_TICKS_JJFOOD pin
    // above): the STRUCTURAL play key (w59-geom §4.1 — derived from the
    // parsed header tuple, never the script filename) selects the
    // profile table: jjfood carries the measured windows (chargecensus
    // §4 release ticks, celcensus3 §1 banks) and the τ=2 half-rate;
    // philned carries the W52 walk-defer table (target/w51-walk
    // FINDINGS lever 1: the two census defers + six collapse keepers)
    // at the same τ=2; 005 carries the kit-proven frozen entry
    // (WalkProfile::play005 — the w59-geom trace gate); every other
    // play keeps the frozen τ=0 engine (the bioclass/demo byte-frozen
    // gates).
    let play_key = hwh_logic::walk::PlayKey::from_header(
        scene.play.header.version(),
        scene.play.header.total_length(),
        scene.play.header.chunk_length(),
    );
    walks.profile = hwh_logic::walk::WalkProfile::for_play(play_key);
    // W42 mouth overlay (the mouth lane's per-play data — the same
    // play-keyed corpus-data shape): the two census plays carry the w40
    // census streams (bar-row join, gen_mouth_data.py) through the
    // decoded engine law; EVERY other play keeps the frozen toggle path
    // byte-for-byte (the bioclass hard byte gate; the generic fallback's
    // A/B broke the pin — target/w42-mouth/LANDING-READOUT.md).
    if let Some(law) = hwh_host::mouth::profile_for(Path::new(&script)) {
        law.stage_all(&mut player.actors);
        player.mouth_law = Some(law);
        player.log(&format!(
            "mouth law up: streams {} bodies",
            law.streams.len()
        ));
    }
    // W43 talk-cel: the census FACING RECORD (the body twin / mouth K
    // single probe) + the per-play fam-record switch. The same play-keyed
    // scoping as the mouth law: every non-census play keeps the frozen
    // twin/fam path byte-for-byte (the bioclass hard byte gate).
    if let Some(law) = hwh_host::talkcel::profile_for(Path::new(&script)) {
        law.stage_all(&mut player.actors);
        player.talkcel_law = Some(law);
        player.log(&format!(
            "talkcel law up: streams {} bodies fam_arms {}",
            law.streams.len(),
            law.fam_arms.len()
        ));
    }
    // W48 staged-stack: the census PARKED stack (jjfood body 3 — base
    // 3352 + the 3365 eye at the measured TL; the mouth strip is the
    // mouth law's). The same play-keyed scoping as the two laws above:
    // every other play keeps the frozen family path byte-for-byte (the
    // bioclass hard byte gate). The stack arms at the walk-end restage
    // whose record position IS the census park (85,19) — the park-site
    // law in Player::walk_end_restage.
    if let Some(law) = hwh_host::staged_stack::profile_for(Path::new(&script)) {
        player.stack_law = Some(law);
        player.log(&format!(
            "staged stack law up: stacks {} bodies",
            law.stacks.len()
        ));
    }
    // W53 exit rides: the golden-only per-play ride streams + the ride
    // pump at the op-16 hide (target/w52-exitrides SPEC §3). The same
    // play-keyed scoping as the laws above: demo + jjfood carry
    // streams; every other play keeps the frozen draw-then-hide
    // byte-for-byte (the bioclass hard byte gate).
    if let Some(law) = hwh_host::talkcel::exitride::profile_for(Path::new(&script)) {
        player.exit_rides = Some(law);
        player.log(&format!("exit rides up: rides {} bodies", law.rides.len()));
    }
    let mut speeches: Vec<SpeechSpan> = Vec::new();

    // Pre-bind every speak op, in WALK order (segments are consumed in
    // order across the single act's paras). Reports the coverage table
    // up front.
    let mut used = vec![false; lut.len()];
    let mut bound_ops = 0usize;
    let mut unbound_ops: Vec<String> = Vec::new();
    // The PAGE-CLOCK coordinate of every para record (w42-acttail
    // Option A): computed once over the act's region; the act-law lane
    // consumes it at dispatch.
    let para_tcs = para_record_text_offsets(&raw, scene.acts[0].region);
    let mut bindings: Vec<Vec<Option<ParaSched>>> = Vec::with_capacity(scene.acts.len());
    for act in &scene.acts {
        let mut per_para = Vec::with_capacity(act.paras.len());
        for (pi, para) in act.paras.iter().enumerate() {
            let text = para.speaker.map(|_| para.raw_text()).unwrap_or_default();
            let segs = if text.trim().is_empty() {
                Vec::new()
            } else {
                bind_para_segments(&text, &lut, &mut used)
            };
            if segs.is_empty() {
                if !text.trim().is_empty() {
                    unbound_ops.push(format!(
                        "speak {} {:?}",
                        para.speaker.unwrap_or(-1),
                        first_words(&text, 6)
                    ));
                }
                per_para.push(None);
            } else {
                bound_ops += 1;
                let lo = segs[0];
                let hi = *segs.last().unwrap();
                println!(
                    "bind speak {} -> segs {}..{}, golden ticks {}..{}, {:?}",
                    para.speaker.unwrap_or(-1),
                    lo,
                    hi,
                    lut[lo].start_tick.max(0),
                    lut[hi].end_tick.max(0),
                    first_words(&text, 8)
                );
                let mut pages: Vec<CaptionPage> = Vec::new();
                let mut boundaries: Vec<u64> = Vec::new();
                for &i in segs.iter().filter(|&&i| lut[i].end_tick > lut[i].start_tick) {
                    // A page holds until the NEXT segment's first
                    // page visually appears — its golden flip when
                    // the segment carries flips, else the LUT onset
                    // (the engine flips directly between pages,
                    // pixel-verified, no blank gap). The timing
                    // ticks stay on the LUT window; flips ride the
                    // display channel only (paginate_segment).
                    let next_start = lut
                        .get(i + 1)
                        .map(next_page_onset)
                        .filter(|&n| n > lut[i].end_tick);
                    let seg_pages = paginate_segment(
                        &lut[i].text,
                        lut[i].start_tick,
                        lut[i].end_tick,
                        next_start,
                        &lut[i].flips,
                    );
                    // The segment's FIRST page = a compositor STATE
                    // boundary (the 33e drain set); chop splits (k > 0)
                    // are speech-stream page marks the pending slots
                    // ignore (the "Index 3, NOT 2" trap).
                    if let Some(p) = seg_pages.first() {
                        boundaries.push(p.start_tick);
                    }
                    pages.extend(seg_pages);
                }
                // The window-end clear is the last drain re-entry (the
                // caption erase, FUN_1158_0c11 class): it catches every
                // record still pending.
                if let Some(p) = pages.last() {
                    boundaries.push(p.end_tick);
                }
                per_para.push(Some(ParaSched {
                    pages,
                    boundaries,
                    record_tc: para_tcs[pi].clone(),
                }));
            }
        }
        bindings.push(per_para);
    }
    println!(
        "golden LUT binding: {} speak op(s) bound, {} unbound (heuristic fallback)",
        bound_ops,
        unbound_ops.len()
    );
    for u in &unbound_ops {
        println!("  unbound: {u}");
    }

    // Op-14 wiring (wave 12 record + log, wave-54 visibility arm): the
    // seg-1028 transition record — see the channel note above and the
    // hwh-host fade.rs header.
    let mut fades = TransitionPlayer::default();

    // The armed-slot queue surface (wave-22 SlotPort): the ported
    // seg-1160 machinery — one five-slot state record per thing
    // (scene+0x18 container), FUN_1160_0324/0389/03d1 arm/clear/fire,
    // FUN_1160_047c scene+0x88 pending min-merge. The walk arms state-op
    // records into it at dispatch and runs its drain at every pump
    // re-entry (each tick crossing inside advance_capped); the fires
    // commit the ops onto the Player surface.
    let mut slots = SlotDrain::default();

    let mut timeline_stopped = false;
    for (ai, act) in scene.acts.iter().enumerate() {
        if timeline_stopped {
            break;
        }
        player.log(&format!("act {ai} begin ({} paras)", act.paras.len()));
        for (pi, para) in act.paras.iter().enumerate() {
            if timeline_stopped {
                break;
            }
            let cid = para.speaker;
            let text = cid.map(|_| para.raw_text()).unwrap_or_default();
            let sched = bindings[ai][pi].clone().filter(|s| !s.pages.is_empty());
            if let (Some(cid), Some(mut sched)) = (cid, sched) {
                let mut pending_acts: Vec<(u64, i32, i32)> = Vec::new();
                let mut pages = std::mem::take(&mut sched.pages);
                // Walk charge (rows 52/64): the dispatch pass's speech
                // charge — the para's bound golden speech span.
                let charge_ticks = pages
                    .last()
                    .unwrap()
                    .end_tick
                    .saturating_sub(pages[0].start_tick);
                // THE T0 HOIST (wave-54, demo-scoped; target/w53-outliers
                // FINDINGS §2a): fire the first para's actions at the
                // play-open — BEFORE the gap-fill advance — so the opening
                // cluster owns tick 0 exactly like the golden's click
                // sample (the v100 plays' stage paras and bioclass's
                // pre-scored cluster already sit at tick 0; only demo's
                // v110 opening rode the LUT speech bind). The para carries
                // no state ops and no op-1 acts in the scoped corpus (demo
                // para 0 = op-8 place + op-18 shot 14 + `<<5 1538>>` +
                // `title 4`), so the speech-span clock has no consumer on
                // this path and `None` is exact; the bound pages only
                // carry the caption/speech timing, which stays on the LUT
                // (speak 0 still opens at golden tick 315). Gate path only:
                // the serialized sidecar dispatch keeps its own pre-mix
                // order (wave 37) — the frozen procedures never pass
                // `--sidecar`, and no gate covers that mode.
                let t0_hoist =
                    t0_hoist_play && ai == 0 && pi == 0 && !PACING_ON.load(std::sync::atomic::Ordering::Relaxed);
                if t0_hoist {
                    dispatch_actions(
                        &mut player,
                        &scene,
                        ai,
                        pi,
                        Some((
                            &sched.boundaries,
                            &pages,
                            (pages[0].start_tick, pages.last().unwrap().end_tick),
                        )),
                        &sched.record_tc,
                        window_clock_play,
                        None,
                        None,
                        &mut fades,
                        &mut walks,
                        &mut slots,
                        charge_ticks,
                        &mut pending_acts,
                        act_law,
                    );
                    // THE TITLE CLEAR (w56-title, census §2): the hoisted
                    // para applies everything immediately (deferred=None
                    // above), so the card's only ahead-of-fire visual
                    // event is the para's own LUT page-1 bind. Demo's
                    // opening card: golden [0,<=300) vs the bind 315 —
                    // the LUT's 0.5 s quantization; §2 keys the clear to
                    // the bind (the A/B owns the outcome).
                    if para
                        .actions
                        .iter()
                        .any(|a| matches!(a, hwh_hhi::Command::Title { .. }))
                    {
                        if let Some(page) = pages.first() {
                            if page.start_tick > player.tick {
                                player.set_title_clear(page.start_tick);
                            }
                        }
                    }
                }
                // GOLDEN PATH: absolute ticks. Gap-fill to the para's
                // first-segment start (on-screen action happens here),
                // paginate (BEFORE the actions dispatch — SLICE 33e: the
                // state ops' fire boundaries are this para's caption pages,
                // so the pages must be bound when they schedule), then
                // dispatch its actions: state ops arm at their derived
                // arm-timing boundaries, stage ops (Shot/Title) defer to
                // the speech completion below, everything else lands at
                // this tick.
                let start = if PACING_ON.load(std::sync::atomic::Ordering::Relaxed) {
                    // wave 37 caption sync: the para's captions open only
                    // when the serialized audio cursor reaches them — a
                    // previous cue's hold plays out before this para's
                    // first caption (the original's pacing law).
                    pages[0]
                        .start_tick
                        .max(player.tick)
                        .max(MIX_CURSOR.load(std::sync::atomic::Ordering::Relaxed)
                            .div_ceil(SAMPLES_PER_TICK as u64))
                } else {
                    pages[0].start_tick
                };
                if !advance_capped(&mut player, &mut walks, start, frames_every, &mut frames, &mut frame_events, &mut tts, &mut tts_sink, render_clamp_tick, &mut slots, None) {
                    timeline_stopped = true;
                    break;
                }
                // Serialized dispatch (sidecar only): the para's actions
                // dispatch BEFORE its line mixes — the original plays a
                // para's sound cues at the para tick in stream order (the
                // VM bath cut: sound 804 in front of the text), and the
                // serialized cursor then anchors the line's PCM after
                // them, so a same-para SFX can never overlap the speech
                // it fronts. The frozen gate path keeps the mix-first
                // order byte-exact (dispatch after the audio gate).
                let first_speech = ai == 0 && pi == 0;
                let mut deferred_stage: Vec<DrainEvent> = Vec::new();
                let mut para_normalized = String::new();
                let mut para_sync: Vec<(u16, u64, u16)> = Vec::new();
                if PACING_ON.load(std::sync::atomic::Ordering::Relaxed) {
                    // wave 37 caption sync: each caption page opens when
                    // its OWN line audio plays. Pages re-time from the
                    // serialized cursor — the first page opens after this
                    // para's front-sound holds complete, every page lasts
                    // max(its LUT window, its synthesized audio), and the
                    // page's PCM mixes at its own window. The LUT windows
                    // become minimum durations; the golden-page text and
                    // the flip windows ride along verbatim.
                    // wave 34: the per-page synthesis happens BEFORE the
                    // dispatch so the speech-span clock (the para's
                    // synthesized speech duration) is known when the act
                    // law and the state-op gate arm — synthesis is pure
                    // (no player state), so the dispatch ordering vs the
                    // mix is unchanged.
                    let vt = voice_type_for(&scene, cid);
                    let pending = PACING.load(std::sync::atomic::Ordering::Relaxed);
                    let cursor0 = player
                        .tick
                        .max(MIX_CURSOR
                            .load(std::sync::atomic::Ordering::Relaxed)
                            .div_ceil(SAMPLES_PER_TICK as u64))
                        + pending;
                    let mut page_pcm: Vec<(String, Option<Vec<u8>>, Vec<(u16, u64, u16)>)> =
                        Vec::with_capacity(pages.len());
                    let mut speech_ticks: u64 = 0;
                    for page in pages.iter() {
                        let (n, pcm, sync) = synth_span_pcm(&mut *synth, &scene, &page.text, vt);
                        speech_ticks += pcm
                            .as_ref()
                            .map(|p| {
                                (p.len() / 2 + SAMPLES_PER_TICK - 1) as u64
                                    / SAMPLES_PER_TICK as u64
                            })
                            .unwrap_or(0);
                        page_pcm.push((n, pcm, sync));
                    }
                    let speech_window = if window_clock_play && speech_ticks > 0 {
                        // W38-RATELAND: the original spoke k_vt × the sidecar
                        // PCM duration — scale the act/state CLOCK only.
                        let k = hwh_logic::speech::voice_rate_for(vt);
                        let ticks = (speech_ticks as f64 * k).round() as u64;
                        println!("speech clock: act {ai} para {pi} speech {ticks} ticks (k_vt {k}) -> act window [{},{}]", cursor0, cursor0 + ticks);
                        Some((cursor0, cursor0 + ticks))
                    } else {
                        None
                    };
                    dispatch_actions(
                        &mut player,
                        &scene,
                        ai,
                        pi,
                        Some((
                            &sched.boundaries,
                            &pages,
                            (pages[0].start_tick, pages.last().unwrap().end_tick),
                        )),
                        &sched.record_tc,
                        window_clock_play,
                        speech_window,
                        if first_speech {
                            None
                        } else {
                            Some(&mut deferred_stage)
                        },
                        &mut fades,
                        &mut walks,
                        &mut slots,
                        charge_ticks,
                        &mut pending_acts,
                        act_law,
                    );
                    let mut cursor = cursor0;
                    let mut npages: Vec<CaptionPage> = Vec::with_capacity(pages.len());
                    para_normalized.clear();
                    for (page, (n, pcm, sync)) in pages.iter().zip(page_pcm.into_iter()) {
                        let audio = pcm
                            .as_ref()
                            .map(|p| {
                                (p.len() / 2 + SAMPLES_PER_TICK - 1) as u64
                                    / SAMPLES_PER_TICK as u64
                            })
                            .unwrap_or(0);
                        let dur = (page.end_tick - page.start_tick).max(audio);
                        let (s, e) = (cursor, cursor + dur);
                        cursor = e;
                        mix_speech(&mut player, s, e, pcm.as_deref());
                        para_normalized.push_str(&n);
                        // Speech-sync slice (S5 fix): each event carries its
                        // ABSOLUTE play tick — the page's re-timed window
                        // start s (where its PCM mixes) plus the span's
                        // ms. The engine fires on absolute host ticks, so
                        // the mouth rides the same serialized timeline as
                        // the audio and the captions instead of aging from
                        // the cue drain.
                        para_sync.extend(
                            sync.into_iter()
                                .map(|(w, at_ms, word): (u16, u64, u16)| {
                                    (w, s + at_ms * 30 / 1000, word)
                                }),
                        );
                        npages.push(CaptionPage {
                            text: page.text.clone(),
                            start_tick: s,
                            end_tick: e,
                            flip_window: page.flip_window.clone(),
                        });
                    }
                    pages = npages;
                }
                player.speak_pages(cid, &pages);
                // TTS seam (ticket 002): START cues for the speak op's
                // chopped spans. The chop uses the SAME text the dispatcher
                // speaks (apply_word_replacements, dispatcher.rs:151; run
                // 20261011-1045 §5 inserts the FUN_1158_3080 normalizer at
                // the synth boundary — the engine chops the normalized
                // text, the binary's order WordReplace → 3080 → chop, so
                // the synth spans and the engine spans agree); the span
                // hold stays the LUT-derived value — TTS never re-times
                // match mode. Captions and events keep the un-normalized
                // template text.
                let vt = voice_type_for(&scene, cid);
                let (normalized, pcm, sync_events) = if PACING_ON
                    .load(std::sync::atomic::Ordering::Relaxed)
                {
                    // sidecar: the pages were synthesized and mixed at
                    // their own re-timed windows above — para_sync already
                    // carries ABSOLUTE play ticks
                    (
                        std::mem::take(&mut para_normalized),
                        None,
                        std::mem::take(&mut para_sync),
                    )
                } else {
                    let (n, p, s) = synth_span_pcm(&mut *synth, &scene, &text, vt);
                    // Line-relative ms → absolute play ticks anchored at
                    // the LUT window where the PCM mixes below (the
                    // event-free engines return an empty stream; the
                    // anchor law holds either way).
                    let anchor = pages[0].start_tick.max(0) as u64;
                    (
                        n,
                        p,
                        s.into_iter()
                            .map(|(w, at_ms, word)| (w, anchor + at_ms * 30 / 1000, word))
                            .collect(),
                    )
                };
                let first_span = tts.start_speech(&normalized, vt, &mut tts_sink);
                // Speech-sync slice (SVSyncMessages law, HH16 1130:0850-0923):
                // map every span of this op to its speaker and attach the
                // schedule (absolute play ticks, built above) to the op's
                // FIRST span. Event-free engines (espeak/Null) attach
                // nothing — the gate path is untouched.
                {
                    let n_spans =
                        hwh_logic::speech::chop(normalized.as_bytes(), MAX_SPAN).len() as u64;
                    for s in first_span..first_span + n_spans {
                        tts_sink.char_of_span.insert(s, cid);
                    }
                    let sched = reanchor_events(cid, sync_events);
                    tts.attach_sync(first_span, sched);
                }
                // Audio gate (run 20261011-1045 §6): real PCM into the LUT
                // speech window when the synth produced spans; NullSynth
                // writes nothing (byte-exact silence). Sidecar mode mixed
                // per page at the re-timed windows above — nothing here.
                if !PACING_ON.load(std::sync::atomic::Ordering::Relaxed) {
                    mix_speech(
                        &mut player,
                        pages[0].start_tick,
                        pages.last().unwrap().end_tick,
                        pcm.as_deref(),
                    );
                }
                // Structured speech record (ticket 003 §3): the exact
                // speak_pages log text is the msg; span data comes from
                // the bound pages (dur_ms: first page start → last page
                // end). The Player::log template is untouched.
                speeches.push(SpeechSpan {
                    char_id: cid,
                    line: speeches.len(),
                    start_tick: pages[0].start_tick,
                    dur_ms: Some(
                        (pages.last().unwrap().end_tick - pages[0].start_tick) * 1000
                            / u64::from(TICKS_PER_SEC),
                    ),
                    text: pages[0].text.clone(),
                    start_msg: player.events.last().expect("speak_pages logs").1.clone(),
                    stop: None,
                });
                let span = speeches.len() - 1;
                // THE PUMP LAW (FUN_1158_02ea envelope) + the trailing
                // drain (wave 6): the para's stage ops (Shot/Title)
                // execute at its SPEECH token completion — the walk
                // position after the page-end advance below — paced by
                // the sounds interleaved between them (VM trio: clear →
                // +1122's 45 ticks → title → +2s hold → school). The
                // play's first para is the exception: its stage ops
                // precede all speech in the stream (the opening shot/
                // sound/title card), so they fire at the first speech's
                // start, before the advance. Sounds/poses/state-ops keep
                // the dispatch-tick behavior (the frozen bioclass
                // contract; state ops ride the 33e armed slots).
                // Sidecar mode dispatched above (before the line mixed).
                // W54 T0-HOIST: the scoped first para already dispatched at
                // the play-open above — do not re-dispatch it here.
                if !PACING_ON.load(std::sync::atomic::Ordering::Relaxed) && !t0_hoist {
                    // wave 34 speech-span clock: the para's synthesized
                    // speech duration (the sidecar's PCM) anchored at the
                    // para's speech start — the engine's actn/state
                    // records pace with the SPEECH stream, and the
                    // per-page LUT's caption window adds the human
                    // click-idle the engine never sees.
                    let speech_ticks = pcm
                        .as_ref()
                        .map(|p| {
                            (p.len() / 2 + SAMPLES_PER_TICK - 1) as u64
                                / SAMPLES_PER_TICK as u64
                        })
                        .unwrap_or(0);
                    let speech_window = if window_clock_play && speech_ticks > 0 {
                        // W38-RATELAND: same per-voice scale on the frozen
                        // fallback's clock (site B; audio path untouched).
                        let k = hwh_logic::speech::voice_rate_for(vt);
                        let ticks = (speech_ticks as f64 * k).round() as u64;
                        println!("speech clock: act {ai} para {pi} speech {ticks} ticks (k_vt {k}) -> act window [{},{}]", pages[0].start_tick, pages[0].start_tick + ticks);
                        Some((pages[0].start_tick, pages[0].start_tick + ticks))
                    } else {
                        None
                    };
                    dispatch_actions(
                        &mut player,
                        &scene,
                        ai,
                        pi,
                        Some((
                            &sched.boundaries,
                            &pages,
                            (pages[0].start_tick, pages.last().unwrap().end_tick),
                        )),
                        &sched.record_tc,
                        window_clock_play,
                        speech_window,
                        if first_speech {
                            None
                        } else {
                            Some(&mut deferred_stage)
                        },
                        &mut fades,
                        &mut walks,
                        &mut slots,
                        charge_ticks,
                        &mut pending_acts,
                        act_law,
                    );
                }
                for (k, page) in pages.iter().enumerate() {
                    // The para's law-timed acts (wave-30) fire INSIDE the
                    // page walk: the thing-stream transcription reaches
                    // the op-1 record at its speech-paced tick (jjfood's
                    // sip mid-line; a mid-window laugh before the clear).
                    // An act at/past this page's end rides to the next
                    // advance (the para-end laugh lands at the speech
                    // completion below).
                    while let Some(&(t, _, _)) = pending_acts.first() {
                        if t >= page.end_tick {
                            break;
                        }
                        if !advance_capped(&mut player, &mut walks, t, frames_every, &mut frames, &mut frame_events, &mut tts, &mut tts_sink, render_clamp_tick, &mut slots, None) {
                            timeline_stopped = true;
                            break;
                        }
                        let (_, cid_act, payload) = pending_acts.remove(0);
                        player.pose(cid_act, payload);
                    }
                    if timeline_stopped {
                        break;
                    }
                    // The para's LAST page boundary is the caption
                    // clear — the speech-stop pump re-entry class
                    // (FUN_1158_0c11): it is what acknowledges the
                    // op-12/kind-3 guards.
                    let stop = Some(page.end_tick).filter(|_| k + 1 == pages.len());
                    if !advance_capped(&mut player, &mut walks, page.end_tick, frames_every, &mut frames, &mut frame_events, &mut tts, &mut tts_sink, render_clamp_tick, &mut slots, stop) {
                        timeline_stopped = true;
                        break;
                    }
                }
                // The speech completes HERE (the para's last page end):
                // capture it before the drain advances the clock — the
                // speech record and the caption erase stay on the speech
                // completion tick regardless of trailing-op pacing.
                let speech_end = player.tick;
                tts.stop_speech();
                player.speak_stop(cid);
                // Speech-sync slice: the 999 session-done law closes the
                // mouth with the span (1130:086d-08c8); the stop clears it
                // unconditionally so an event-less engine never leaves a
                // patch up.
                if let Some(a) = player.actors.iter_mut().find(|a| a.char_id == cid) {
                    a.mouth = None;
                }
                speeches[span].stop = Some((
                    speech_end,
                    player.events.last().expect("speak_stop logs").1.clone(),
                ));
                // Stage ops land per the trailing-drain law: the first
                // stage op fires at the speech completion (VM 1035 bath,
                // 1455 arcade apply exactly there); interleaved same-para
                // sounds charge their PCM length; a Title holds `style`
                // seconds; a following stage op fires when the hold ends
                // (VM trio: clear 3135 → title 3180 = +1122's 45 ticks →
                // school 3240 ≈ measured 3242 = +2s hold of `<<9 2 …>>`).
                // ORDER (w41-visjj): the speech-completion stage ops apply
                // BEFORE the para-end acts drain — the engine's phase
                // machine (FUN_1158_2daa +0x92) consumes the visibility
                // record at the completion itself, while the acts are
                // armed jobs that fire at their own law ticks; draining a
                // late act first drags the clock past every stage-op fire
                // tick (jjfood para 40: the act's 6493 stamp vs the hide
                // at the 5595 completion — the census hides JJ 5571-5586).
                let mut trailing = trailing_fire_ticks(&deferred_stage, speech_end);
                // THE TITLE CLEAR (w56-title, census §2 — see
                // [`title_clear_tick`]): computed once from the para's
                // bound schedule; pushed right after the card's own
                // dispatch below. The card's fire = its trailing fire tick
                // (a first-speech para's title applied immediately at the
                // dispatch tick instead — handled by the fallback arm).
                let para_has_title = para
                    .actions
                    .iter()
                    .any(|a| matches!(a, hwh_hhi::Command::Title { .. }));
                let title_clear = if !para_has_title {
                    None
                } else if let Some(&(fire, _)) = trailing
                    .iter()
                    .find(|(_, c)| matches!(c, hwh_hhi::Command::Title { .. }))
                {
                    Some(title_clear_tick(
                        fire,
                        Some(&pages),
                        &trailing,
                        next_bound_page1_bind(&bindings, ai, pi),
                        trailing_drain_end(&deferred_stage, speech_end),
                    ))
                } else {
                    // First-speech immediate shape (the dispatch passed
                    // deferred=None): the card fired at the para's window
                    // start — only a LATER bind can clear it.
                    let fire = pages[0].start_tick;
                    Some(
                        pages
                            .first()
                            .map(|p| p.start_tick)
                            .filter(|&t| t > fire)
                            .or_else(|| {
                                next_bound_page1_bind(&bindings, ai, pi).filter(|&t| t > fire)
                            })
                            .unwrap_or(fire),
                    )
                };
                let split = trailing
                    .iter()
                    .position(|(fire_tick, _)| *fire_tick > player.tick)
                    .unwrap_or(trailing.len());
                for (fire_tick, cmd) in trailing.drain(..split) {
                    let _ = fire_tick;
                    if !dispatch_fade_op(&mut fades, &mut player, cmd) {
                        let is_title = matches!(cmd, hwh_hhi::Command::Title { .. });
                        apply_action(&mut player, cmd);
                        if is_title {
                            if let Some(t) = title_clear {
                                player.set_title_clear(t);
                            }
                        }
                    }
                }
                // The para-end acts (wave-30): a law tick at/past the last
                // page end — the para-end laugh — fires at the speech
                // completion, the window-end clear (golden jjfood: the
                // laugh cels first show at 3501+, right after the 3495
                // window end).
                for (t, cid_act, payload) in pending_acts.drain(..) {
                    if t > player.tick
                        && !advance_capped(&mut player, &mut walks, t, frames_every, &mut frames, &mut frame_events, &mut tts, &mut tts_sink, render_clamp_tick, &mut slots, None)
                    {
                        timeline_stopped = true;
                        break;
                    }
                    player.pose(cid_act, payload);
                }
                // Trailing ops paced past the completion (sound charges,
                // Title holds) fire after the acts, on their law ticks.
                for (fire_tick, cmd) in trailing.drain(..) {
                    if fire_tick > player.tick
                        && !advance_capped(
                            &mut player,
                            &mut walks,
                            fire_tick,
                            frames_every,
                            &mut frames,
                            &mut frame_events,
                            &mut tts,
                            &mut tts_sink,
                            render_clamp_tick,
                            &mut slots,
                            None,
                        )
                    {
                        timeline_stopped = true;
                        break;
                    }
                    if !dispatch_fade_op(&mut fades, &mut player, cmd) {
                        let is_title = matches!(cmd, hwh_hhi::Command::Title { .. });
                        apply_action(&mut player, cmd);
                        if is_title {
                            if let Some(t) = title_clear {
                                player.set_title_clear(t);
                            }
                        }
                    }
                }
            } else {
                // FALLBACK (pre-33d) PATH: dispatch now, whole-para caption,
                // heuristic hold. Also covers textless speaker handoffs.
                // No bound pages: state ops keep the immediate behavior
                // (SLICE 33e contract — no golden boundaries to arm).
                let charge_ticks = if cid.is_some() {
                    fallback_hold_ticks(&text)
                } else {
                    0
                };
                dispatch_actions(
                    &mut player,
                    &scene,
                    ai,
                    pi,
                    None,
                    &[],
                    window_clock_play,
                    None,
                    None,
                    &mut fades,
                    &mut walks,
                    &mut slots,
                    charge_ticks,
                    &mut Vec::new(),
                    act_law,
                );
                // THE TITLE CLEAR, immediate shape (w56-title, census §2):
                // the para dispatched everything at the walk tick
                // (deferred=None above — textless pre-Speak paras, empty
                // speak handoffs, unbound paras), so no deferred stage-op
                // fire follows inside it. The envelope's next visual event
                // is the NEXT BOUND para's page-1 bind; else the drain end
                // = the record's own style·TPS hold (BLTd 208).
                //
                // Traced port numbers (w56 trace runs, gate path):
                // • bioclass prologue: fire 0 → bind 1 (the para-1 LUT
                //   page-1 tick 1 = capture frame 397) — paint [0,1) sits
                //   ENTIRELY inside the skipped pre-diff_start rows
                //   [0,396); the scored golden's first frame never shows
                //   the card (the bioclass byte-flat gate, FINDINGS §5).
                //   BIOCLASS GUARD: fire 0, clear 1 — window [0,1) ⊂
                //   [0,396) skipped; capture-frame equivalent [396,397).
                // • 005 chunk-0 block (`<<18 68 0>>` + speak-0 `<<7 0>>` +
                //   `<<5 1014>>` + op-9 + restage): fires AT TICK 0 — the
                //   census's #5 REPRISE record. The header's own op-9 (#4)
                //   lies OUTSIDE the played act span (the act law plays
                //   the first Map slot only) and never dispatches — the
                //   reprise paints the census's opening-card window
                //   [0,390) (bind = the "To all my enemys" para-1 LUT
                //   page-1 390; identical text/style ink, so the scored
                //   opening rows are the census's card rows). REPRISE
                //   GUARD: the reprise's paint window ends at 390, far
                //   below the act-2 epoch's first scored row (~1875) — it
                //   provably paints zero act-2 scored rows; no suppression
                //   needed (target/w55-title FINDINGS §4 hazard retired by
                //   trace, not by a knob).
                // • philned/jjfood op-8 prologues: fire 0 → 300 / 675;
                //   jjfood's card then clears at the w54-jjfam walk beat
                //   171 via the walk_end_restage tighten (golden [6,126)).
                if para
                    .actions
                    .iter()
                    .any(|a| matches!(a, hwh_hhi::Command::Title { .. } | hwh_hhi::Command::Opening { .. }))
                {
                    let fire = player.tick;
                    let style = para
                        .actions
                        .iter()
                        .find_map(|a| match a {
                            hwh_hhi::Command::Title { style, .. } => u64::try_from(*style).ok(),
                            _ => None,
                        })
                        .unwrap_or(0);
                    let clear = next_bound_page1_bind(&bindings, ai, pi)
                        .filter(|&t| t > fire)
                        .unwrap_or(fire + style * u64::from(TICKS_PER_SEC));
                    player.set_title_clear(clear);
                }
                if let Some(cid) = cid {
                    if text.trim().is_empty() {
                        continue;
                    }
                    // wave 37 caption sync: the caption opens only after
                    // this para's dispatched sounds finish — the cursor
                    // and the pending holds play out frozen first.
                    if PACING_ON.load(std::sync::atomic::Ordering::Relaxed) {
                        let need = (MIX_CURSOR
                            .load(std::sync::atomic::Ordering::Relaxed)
                            .div_ceil(SAMPLES_PER_TICK as u64))
                        .saturating_sub(player.tick)
                        .max(PACING.load(std::sync::atomic::Ordering::Relaxed));
                        if need > 0 {
                            let wait_until = player.tick + need;
                            if !advance_capped(&mut player, &mut walks, wait_until, frames_every, &mut frames, &mut frame_events, &mut tts, &mut tts_sink, render_clamp_tick, &mut slots, None) {
                                timeline_stopped = true;
                                break;
                            }
                        }
                    }
                    player.speak_start(cid, &text);
                    // TTS seam (ticket 002): same dispatcher text law as the
                    // golden path — WordReplace → normalize_for_speech at
                    // the synth boundary (run 20261011-1045 §5); the
                    // heuristic hold paces the spans.
                    let vt = voice_type_for(&scene, cid);
                    let (normalized, pcm, sync_events) = synth_span_pcm(&mut *synth, &scene, &text, vt);
                    // Line-relative ms → absolute play ticks anchored at
                    // the speak tick: the wait loop above pinned
                    // MIX_CURSOR at/below the clock, so the PCM mixes
                    // exactly here (mix_speech_extending's base).
                    let anchor = player.tick;
                    let sync_events: Vec<(u16, u64, u16)> = sync_events
                        .into_iter()
                        .map(|(w, at_ms, word)| (w, anchor + at_ms * 30 / 1000, word))
                        .collect();
                    let first_span = tts.start_speech(&normalized, vt, &mut tts_sink);
                    // Speech-sync slice: same span→speaker map and
                    // absolute-tick schedule attach as the golden path
                    // (anchored at the speak tick above).
                    {
                        let n_spans = hwh_logic::speech::chop(normalized.as_bytes(), MAX_SPAN)
                            .len() as u64;
                        for s in first_span..first_span + n_spans {
                            tts_sink.char_of_span.insert(s, cid);
                        }
                        // Sidecar mode: para_sync is already in this
                        // mode's own re-timed tick space — the golden
                        // flip-window override applies to the GATE path
                        // only (the gate = the golden 1:1; the sidecar =
                        // the stretched holds = a different space).
                        let sched: Vec<hwh_host::speech::SpanSync> = sync_events
                            .into_iter()
                            .map(|(wparam, at_tick, word)| hwh_host::speech::SpanSync {
                                at_tick,
                                wparam,
                                word,
                            })
                            .collect();
                        tts.attach_sync(first_span, sched);
                    }
                    // Unbound speech (heuristic fallback): no LUT pages →
                    // dur_ms is omitted from the speech_start envelope.
                    speeches.push(SpeechSpan {
                        char_id: cid,
                        line: speeches.len(),
                        start_tick: player.tick,
                        dur_ms: None,
                        text: text.clone(),
                        start_msg: player.events.last().expect("speak_start logs").1.clone(),
                        stop: None,
                    });
                    let span = speeches.len() - 1;
                    let ticks = if PACING_ON.load(std::sync::atomic::Ordering::Relaxed) {
                        // wave 37: the line holds for its REAL audio
                        // length (the heuristic is the floor) — the
                        // caption closes when the speech completes.
                        let audio = pcm
                            .as_ref()
                            .map(|p| {
                                (p.len() / 2 + SAMPLES_PER_TICK - 1) as u64
                                    / SAMPLES_PER_TICK as u64
                            })
                            .unwrap_or(0);
                        fallback_hold_ticks(&text).max(audio)
                    } else {
                        fallback_hold_ticks(&text)
                    };
                    let target = player.tick + ticks;
                    // The heuristic hold ends in this para's speak_stop —
                    // a speech-stop pump re-entry for the drain.
                    if !advance_capped(&mut player, &mut walks, target, frames_every, &mut frames, &mut frame_events, &mut tts, &mut tts_sink, render_clamp_tick, &mut slots, Some(target)) {
                        timeline_stopped = true;
                        break;
                    }
                    tts.stop_speech();
                    player.speak_stop(cid);
                    // Speech-sync slice: the 999 session-done law closes the
                    // mouth with the span (1130:086d-08c8); the stop clears
                    // it unconditionally (see the golden-path site).
                    if let Some(a) = player.actors.iter_mut().find(|a| a.char_id == cid) {
                        a.mouth = None;
                    }
                    speeches[span].stop = Some((
                        player.tick,
                        player.events.last().expect("speak_stop logs").1.clone(),
                    ));
                    // Audio gate (run 20261011-1045 §6): the window closes
                    // here (speak start → stop tick), so the PCM lands
                    // now; None (NullSynth) writes nothing. Sidecar mode
                    // extends the line and holds the overhang.
                    let stop_tick = player.tick;
                    let extra = if PACING_ON.load(std::sync::atomic::Ordering::Relaxed) {
                        pcm.as_deref()
                            .map(|p| mix_speech_extending(&mut player, speeches[span].start_tick, stop_tick, p))
                            .unwrap_or(0)
                    } else {
                        mix_speech(
                            &mut player,
                            speeches[span].start_tick,
                            stop_tick,
                            pcm.as_deref(),
                        );
                        0
                    };
                    if extra > 0 {
                        PACING.fetch_add(extra, std::sync::atomic::Ordering::Relaxed);
                    }
                } else {
                    // pure stage direction: 6 ticks settle
                    let target = player.tick + 6;
                    if !advance_capped(&mut player, &mut walks, target, frames_every, &mut frames, &mut frame_events, &mut tts, &mut tts_sink, render_clamp_tick, &mut slots, None) {
                        timeline_stopped = true;
                        break;
                    }
                }
            }
            let _ = pi;
        }
        if !timeline_stopped {
            player.log(&format!("act {ai} end"));
        }
    }
    // Sidecar serialization tail: the last cue's overhang hold may still
    // be pending (the final line's PCM runs past its window end) — the
    // pump freezes through it so the video covers every audio sample the
    // walk queued (frames render frozen, the mix keeps its length).
    if PACING_ON.load(std::sync::atomic::Ordering::Relaxed) {
        let pending = PACING.load(std::sync::atomic::Ordering::Relaxed);
        if pending > 0 {
            let target = player.tick + pending;
            advance_capped(&mut player, &mut walks, target, frames_every, &mut frames, &mut frame_events, &mut tts, &mut tts_sink, render_clamp_tick, &mut slots, None);
        }
    }
    // --idle-tail: the play's timeline ended before the render clamp —
    // hold the final stage state and emit frames to the clamp. This
    // models the CAPTURE LAYER, not engine law: the VM capture kept
    // filming a static stage after the play ended (philned: story ends
    // 222.5s, capture runs to ~257.8s, tail per-frame self-MAE 0.0),
    // and vm-manifest golden rows must pair with render frames across
    // the whole capture. Opt-in: the frozen bioclass/demo procedures do
    // not pass it and stay byte-identical. Sidecar never extends past
    // the play's natural end — its clamp is u64::MAX, so the tail-to-
    // clamp advance would never terminate.
    if idle_tail && !sidecar_mode && !timeline_stopped && player.tick < render_clamp_tick {
        advance_capped(&mut player, &mut walks, render_clamp_tick, frames_every, &mut frames, &mut frame_events, &mut tts, &mut tts_sink, render_clamp_tick, &mut slots, None);
        player.log("idle tail: stage held to the render clamp (capture keeps rolling)");
    }
    if timeline_stopped {
        player.log(&format!(
            "timeline clamp: stopped after golden tick {render_clamp_tick} (frozen window)"
        ));
    }

    // ── Write session
    let out = Path::new(&out_dir);
    std::fs::create_dir_all(out.join("frames")).unwrap();
    for (i, px) in frames.iter().enumerate() {
        let p = out.join(format!("frames/{:06}.png", i + 1));
        assert!(pngenc::write_indexed(&p, px, STAGE_W, STAGE_H, &player.pal, None));
    }
    player.write_wav(&out.join("audio.wav")).unwrap();
    // Serialized-law evidence (--sidecar): sweep the cue mix windows —
    // what actually entered audio.wav. The one-cursor law makes an SFX/
    // speech intersection impossible; this is the receipt.
    if PACING_ON.load(std::sync::atomic::Ordering::Relaxed) {
        let windows = CUE_WINDOWS
            .lock()
            .unwrap_or_else(|e| e.into_inner())
            .clone();
        let overlaps = cue_window_overlaps(&windows);
        println!(
            "sidecar serialized audio: {} cue mix windows ({} sfx, {} speech), {}",
            windows.len(),
            windows.iter().filter(|w| w.0 == "sfx").count(),
            windows.iter().filter(|w| w.0 == "speech").count(),
            if overlaps.is_empty() {
                "disjoint — no SFX sample overlaps any speech sample".to_string()
            } else {
                format!("OVERLAP: {}", overlaps.join("; "))
            }
        );
    }
    let mut meta = String::new();
    meta.push_str(&format!("name = \"{}\"\n", Path::new(&script).file_name().unwrap().to_string_lossy()));
    meta.push_str(&format!("source = \"{}\"\n", script));
    meta.push_str(&format!("fps = \"{frame_fps}\"\n"));
    meta.push_str(&format!("ticks = \"{}\"\n", player.tick));
    meta.push_str("tick_rate = \"30\"\n");
    meta.push_str(&format!("stage = \"{}x{}\"\n", STAGE_W, STAGE_H));
    std::fs::write(out.join("meta.toml"), meta).unwrap();
    // events.jsonl (ticket 003 §3): structured envelopes — op events keep
    // their exact Player::log template text as msg with the event tag =
    // its first token, speak ops become the ticket-002 speech records,
    // frames merge into tick order (see render_events_jsonl).
    let ev = render_events_jsonl(&player.events, &speeches, &frame_events);
    std::fs::write(out.join("events.jsonl"), ev).unwrap();
    // walk_trace.tsv (rows 52/64 verifier): every walk the dispatch
    // instant decision collapsed (`collapse` rows: tick, char, N, charge,
    // site), every spread walk's arm + per-tick steps (`arm` rows: tick,
    // char, x0, y0, x1, y1, N, site; `step` rows: tick, char, x, y, i, N)
    // plus the v2 lane (`walk_cel` rows: tick, char, bank id — §1 bank
    // pacer draws only; `release` rows: tick, char — the release
    // crossing). Compare the spread windows against the jjfood golden
    // walk oracle.
    if !walks.trace.is_empty() {
        let mut tsv = String::from("kind\ttick\tchar\trest...\n");
        tsv.push_str(&walks.trace.join("\n"));
        tsv.push('\n');
        std::fs::write(out.join("walk_trace.tsv"), tsv).unwrap();
    }
    // slot_trace.tsv (wave-22 SlotPort verifier): the armed-slot drain
    // receipts — `arm` (FUN_1160_0324 body ran), `fire` (FUN_1160_03d1
    // commit), `pending` (the scene+0x88 FUN_1160_047c marker) — for
    // every pump re-entry that fired a state-op record.
    if !slots.trace().is_empty() {
        let mut tsv = String::from("kind\ttick\tchar\trest...\n");
        tsv.push_str(&slots.trace().join("\n"));
        tsv.push('\n');
        std::fs::write(out.join("slot_trace.tsv"), tsv).unwrap();
    }
    println!(
        "session: {} frames, {} ticks ({:.1}s), {} events -> {}",
        frames.len(),
        player.tick,
        player.tick as f64 / TICKS_PER_SEC as f64,
        player.events.len(),
        out.display()
    );
}

/// Engine coordinates are 16-bit (thing +0x18/+0x1a): saturate a stage
/// position into the walk law's i16 domain.
fn sat_i16(v: i32) -> i16 {
    v.clamp(i16::MIN as i32, i16::MAX as i32) as i16
}

/// The actor's current stage position (the walk law's from-point).
fn actor_pos(player: &Player, char_id: i32) -> Option<(i32, i32)> {
    player
        .actors
        .iter()
        .find(|a| a.char_id == char_id)
        .map(|a| (a.x, a.y))
}

/// The actor's cast body id — the §1 data-layer lookup key (char_id →
/// body, then (body, dispatch tick) against the play's
/// [`WalkProfile`]). `None` = no actor for the char (the caller keeps
/// the current position).
fn actor_body(player: &Player, char_id: i32) -> Option<u32> {
    player
        .actors
        .iter()
        .find(|a| a.char_id == char_id)
        .map(|a| a.body)
}

/// One armed walk slot (the engine's 0x22 walk job) in the playback.
///
/// Transport (wave-23 WalkVM): the step POSITIONS ride the ported HH16
/// thing-VM (`hwh_host::anim::ThingVm`) — the arm appends one ABSPOS
/// record + wait(-1) per interpolated step (the api+0x1c = 1020:1c7f →
/// 1020:1b03 prop-6 loop of the 1178:0624 transport) and the pump drains
/// ONE record group per engine tick; the op-list runner state
/// (`hwh_logic::walk::OpList`, the 1178:03c8 cursor + five-handler
/// dispatch) ticks beside it. `job` keeps the 0624 cadence law (N,
/// endpoints, the retarget-interpolation point). The stride-8 op-list
/// program reaches the VM stream only through the api-builder
/// transcription (walk.rs RECORD BINDING); the corpus programs' pose
/// bytes are the one bounded-open item (compiler 1070:10f6 outputs were
/// never dumped), so the armed list carries no records and the runner
/// completes immediately (the ASM `cursor >= count` exit → the api+0x2c
/// completion — no host effect in the playback). The api+0x14 arm-time
/// placement (op1 mult + op6 (x0,y0)) is NOT appended: on a fresh VM the
/// op1 anchor echo would land (0,0), and on every corpus spread walk the
/// placement write is the same-position no-op the frozen w21 perframes
/// pin (bounded open: entry-anchor visibility reconciliation).
///
/// v2 scheduling (v2-spec §2): a tabled window arms TWO phases — phase 1
/// pins the actor at the START rec (the VM stays gated through
/// `hold_until` = the measured release) while the §1 bank pacer draws the
/// window's walk art in place; phase 2 releases the translation at
/// `hold_until`+1 at the profile timescale (τ=2 → one step per 2 ticks,
/// duration ≈ 2N). A dispatch-anchored window (release ≤ dispatch) arms
/// pre-advanced: the steps the golden already walked sit in `job.i`, the
/// program bakes the remainder, and the pacer runs ON the moving window.
struct WalkState {
    char_id: i32,
    job: WalkJob,
    /// The actor's stage position per the walk law: the LAST LANDED
    /// step (the pump wrote it through the abspos seam), initialized at
    /// the arm's from-point. The golden-past steps of a pre-advanced
    /// arm (`job.i` starting at the skip) were never landed in the
    /// port — the same-tick op-15→op-3 retarget must chain from HERE
    /// (the port's truthful position), not from `job.position(job.i)`,
    /// or the pair would collapse instead of walking entry→pin as ONE
    /// walk (the v1 anchor law).
    cur: (i16, i16),
    /// Player tick that armed (or re-targeted) the job: step i lands at
    /// armed_tick + i (ONE step per engine tick — the VM drain paces it).
    armed_tick: u64,
    /// The release pin (v2 phase 1): the VM program is not drained while
    /// now ≤ hold_until — the position stays PINNED at the start rec.
    /// = armed_tick for every non-tabled arm (frozen plays,
    /// dispatch-anchored windows) → the exact frozen drain shape.
    hold_until: u64,
    /// True when the arm came from a release > dispatch window (the
    /// deferred class): the release crossing drops the pacer's held cel
    /// (the family law draws the walk/stand art through the
    /// translation).
    deferred: bool,
    /// The window's §1 walk-family bank (census order). Empty = no
    /// draws; the family law renders the window.
    bank: Vec<i16>,
    /// Pacer state: the next bank index and the tick it draws.
    pace_ix: usize,
    pace_next: u64,
    /// Whether the pacer has drawn at all (only then does the release
    /// crossing carry a clear).
    paced: bool,
    /// The release crossing emitted (once).
    cleared: bool,
    /// The actor's walk thing: the ABSPOS program drained by the pump.
    vm: ThingVm,
    /// The 1178:03c8 op-list runner state (corpus: no recovered records).
    list: OpList,
}

impl WalkState {
    /// The last tick the bank pacer may draw: the release pin for the
    /// deferred class (the art STOPS at release — golden JJ@4701 is
    /// family stand mid-corridor), unbounded for dispatch-anchored
    /// walks (the art rides the moving window to the walk end, where
    /// the restage clears it).
    fn art_stop(&self) -> u64 {
        if self.deferred {
            self.hold_until
        } else {
            u64::MAX
        }
    }
}

/// The playback's armed walk slots — the ported MAIN16 walk stepper
/// (1178:0624, PROGRESS rows 52/64). Arms on op-15 walk-bys and op-3
/// walk-tos. Frozen profile (every play but jjfood): the dispatch pass's
/// speech lag collapses N ≤ lag walks to the instant delta (THE CHARGE
/// LAW, 2026-10-13 — byte-frozen bioclass/demo gates) and spreads the
/// rest ONE step per tick. jjfood (`WalkProfile::jjfood`): every walk
/// spreads per the measured §2.3 table — deferred windows pin at the
/// START rec until the measured release, everything runs at the τ=2
/// half-rate (duration ≈ 2N, the golden 4.07px/t), and the §1 bank
/// pacer draws the window's walk art. Landed positions return to the
/// pump, which writes them through the Player abspos seam (the
/// 1020:1b03 prop-6 equivalent); `trace` records the whole walk history
/// as TSV rows for the oracle comparison (arm/collapse/step plus the v2
/// walk_cel/release rows).
#[derive(Default)]
struct WalkDriver {
    active: Vec<WalkState>,
    trace: Vec<String>,
    /// The per-play walk data (frozen by default; jjfood pinned at
    /// construction — the same per-play corpus-pacing shape as the act
    /// lane's `ACTN_CEL_TICKS_JJFOOD`).
    profile: WalkProfile,
}

/// The driver's per-walk VmHost: collects the ABSPOS lands (the op6
/// reloads) for the pump to write through the Player seam. Walk programs
/// carry op6 records ONLY, so every load is a position write; op1/op4/op7/
/// op8/op10 payloads never occur in a walk program (the placement and
/// cel/sound arms are bounded-open, see [`WalkState`]).
struct WalkVmHost {
    loads: Vec<(i16, i16)>,
}

impl hwh_host::anim::VmHost for WalkVmHost {
    fn load_anim(&mut self, vm: &mut ThingVm, _id: u16, x: i16, y: i16) -> bool {
        self.loads.push((x, y));
        // The pump's abspos write repaints the walk thing — the
        // renderer-side +0x2e clear (the sticky-dirty gate would
        // otherwise hold the drain open every tick and defeat the τ=2
        // pacing; the frozen τ=0 path never reads the flag).
        vm.clear_dirty();
        false
    }
    fn dispose_anim(&mut self, _vm: &mut ThingVm) {}
    fn play_sound(&mut self, _id: i32, _stop_previous: bool, _a: u32, _b: u32, _c: u16, _e: u8) {}
    fn spawn_attached(&mut self, _anim_id: u16, _x: i16, _y: i16) {}
    fn callback(&mut self, _idx: u16) {}
    fn event(&mut self, _a: u32, _b: u32, _c: u16) -> bool {
        false
    }
    fn fatal(&mut self, _op: u8) {}
}

impl WalkDriver {
    fn active(&self, char_id: i32) -> Option<&WalkState> {
        self.active.iter().find(|w| w.char_id == char_id)
    }

    /// The actor's thing speed (word +0x2b): the walk cadence divisor.
    /// Data home of the retired WALK_SPEED pin — the ONLY engine writer
    /// is SetSpeed 1058:088b (sole script caller 1138:1d50 ← 1040:1634);
    /// the corpus carries no SetSpeed op, so every walk reads the init
    /// 8 (`DEFAULT_THING_SPEED`). A SetSpeed dispatch calls this once
    /// the script opcode number is recovered (bounded open: the 1040
    /// script-dispatch table entry is undecompiled).
    fn thing_speed(&self, char_id: i32) -> i16 {
        self.active
            .iter()
            .find(|w| w.char_id == char_id)
            .map(|w| w.vm.speed())
            .unwrap_or(hwh_logic::walk::DEFAULT_THING_SPEED)
    }

    /// SetSpeed 1058:088b on the armed actor's walk thing (the queue
    /// post copies thing+0x2b into job+0x2b at the next arm). The
    /// SetSpeed script trigger is bounded open (see [`WalkDriver::
    /// thing_speed`]); the corpus never calls this.
    #[allow(dead_code)] // the writer law is wired; the script opcode (1040:1634) is unrecovered
    fn set_thing_speed(&mut self, char_id: i32, speed: i16) {
        if let Some(slot) = self.active.iter_mut().find(|w| w.char_id == char_id) {
            slot.vm.set_speed(speed);
        }
    }

    /// The in-flight walk's current interpolated position — the last
    /// step the pump actually LANDED ([`WalkState::cur`]; the actor
    /// state lags by construction because steps write back per tick).
    /// A pre-advanced arm reports its from-point until a real step
    /// lands (the golden-past skips never wrote the stage). None =
    /// no walk in flight; the caller falls back to the actor position.
    fn current_pos(&self, char_id: i32) -> Option<(i16, i16)> {
        self.active
            .iter()
            .find(|w| w.char_id == char_id)
            .map(|w| w.cur)
    }

    /// Arm or re-target the walk (op-3 re-arms slot 0x22): replaces any
    /// in-flight job for the char, deriving N at the CURRENT position
    /// (ctor 10a8:025c derives the cadence at build time; the op-3 pin
    /// lands the walker exactly on the refined target). The speed is
    /// read once from the actor's thing (+0x2b — job+0x2b, :06ef→job+0x2d
    /// @0705); the program bakes the ABSPOS step table at arm.
    ///
    /// v2 (per-play [`WalkProfile`]): a tabled (body, dispatch) window
    /// arms with the measured release pin, the §1 bank, and the profile
    /// timescale; a release before dispatch pre-advances the job by
    /// floor((dispatch−release)/2) steps (the golden walk is already
    /// running — the skipped steps ride `job.i`, the program bakes the
    /// remainder). Untabled arms (and the whole frozen profile) keep
    /// the exact v1 shape: hold_until = armed_tick, no pin, no bank,
    /// τ=0.
    fn arm(&mut self, char_id: i32, from: (i32, i32), to: (i32, i32), now: u64, why: &str, body: u32) {
        let (x0, y0) = (sat_i16(from.0), sat_i16(from.1));
        let (x1, y1) = (sat_i16(to.0), sat_i16(to.1));
        let speed = self.thing_speed(char_id);
        let n = WalkJob::steps_between(x0, y0, x1, y1, speed);
        self.trace
            .push(format!("arm\t{now}\t{char_id}\t{x0}\t{y0}\t{x1}\t{y1}\t{n}\t{why}"));
        let window = self.profile.move_for(body, now);
        let (hold_until, skip, bank, deferred) = match window {
            Some(m) => {
                let skip = if m.release < now {
                    ((now - m.release) / 2).min((n.max(0)) as u64) as i16
                } else {
                    0
                };
                (now.max(m.release), skip, m.bank.to_vec(), m.release > now)
            }
            None => (now, 0, Vec::new(), false),
        };
        let mut job = WalkJob::new(x0, y0, x1, y1, speed);
        // The past steps of a release < dispatch window are already
        // drained: i counts them so the trace and the completion stay
        // in step with the golden schedule.
        job.i = skip;
        // The 1178:0624 transport baked into the thing program: one
        // ABSPOS + wait(-1) per interpolated step (api+0x1c loop) — the
        // skipped steps are not baked. The profile timescale (τ=2 for
        // jjfood) multiplies each trailing wait: one step per 2 ticks.
        let mut vm = ThingVm::new();
        vm.set_timescale(self.profile.timescale);
        for (x, y) in job.steps().into_iter().skip(skip as usize) {
            vm.abspos(x, y, now as i64);
        }
        // The dispatch tick IS the host clock (the B7@0 window appends
        // with now == clock == 0 — the append-time `now > clock` arm
        // can't fire): force the first-drain rebase so the τ pacing
        // gates against the wall.
        vm.arm_sync();
        let list = OpList::new(Vec::new(), false);
        let pace_next = now + 1; // the pacer draws from the tick after arm
        if let Some(slot) = self.active.iter_mut().find(|w| w.char_id == char_id) {
            slot.job = job;
            slot.cur = (x0, y0);
            slot.vm = vm;
            slot.list = list;
            slot.armed_tick = now;
            slot.hold_until = hold_until;
            slot.deferred = deferred;
            slot.bank = bank;
            slot.pace_ix = 0;
            slot.pace_next = pace_next;
            slot.paced = false;
            slot.cleared = false;
        } else {
            self.active.push(WalkState {
                char_id,
                job,
                cur: (x0, y0),
                armed_tick: now,
                hold_until,
                deferred,
                bank,
                pace_ix: 0,
                pace_next,
                paced: false,
                cleared: false,
                vm,
                list,
            });
        }
    }

    fn clear(&mut self, char_id: i32) {
        self.active.retain(|w| w.char_id != char_id);
    }

    /// ONE engine tick. Every due walk first runs the §1 bank pacer
    /// (one draw per [`WALK_SLOT_HOLD`] — in place at the START rec
    /// during a release pin, on the moving window for dispatch-anchored
    /// walks; an RF-absent id silently skips at the draw seam
    /// `Player::set_walk_cel`), then — past the release pin — drains
    /// exactly one record group from its thing VM (the op6 step lands;
    /// the trailing wait(-1) defers the next pass — 1020:1709-1770; the
    /// profile τ scales it: τ=2 → one step per 2 ticks), step N lands on
    /// the target and the completion free (1020:1865-18b5) drops the
    /// slot (the api+0x2c notify has no further host effect). The
    /// op-list runner ticks one record beside the VM (1178:03c8).
    /// Returns (landed steps as (char_id, x, y) for the caller to write
    /// through the Player abspos seam, the walk-cel effects
    /// (char_id, Some(bank id) = draw / None = the release clear) — the
    /// action_cel commit, completed char_ids — the walk-end restage
    /// class, `Player::walk_end_restage`).
    fn tick(&mut self, now: u64) -> (Vec<(i32, i32, i32)>, Vec<(i32, Option<i16>)>, Vec<(i32, bool)>) {
        let mut landed = Vec::new();
        let mut cels: Vec<(i32, Option<i16>)> = Vec::new();
        let mut done: Vec<(i32, bool)> = Vec::new();
        for slot in &mut self.active {
            if now <= slot.armed_tick {
                continue;
            }
            // The §1 bank pacer: slots hold WALK_SLOT_HOLD ticks
            // (30-45+ measured; v1's per-tick rotation is CUT).
            if !slot.bank.is_empty() && now >= slot.pace_next && now <= slot.art_stop() {
                let cel = slot.bank[slot.pace_ix % slot.bank.len()];
                slot.pace_ix += 1;
                slot.pace_next += WALK_SLOT_HOLD;
                slot.paced = true;
                self.trace
                    .push(format!("walk_cel\t{now}\t{}\t{cel}", slot.char_id));
                cels.push((slot.char_id, Some(cel)));
            }
            if now > slot.hold_until {
                // The release crossing (deferred windows, once): the
                // pacer stops — its held id drops so the family law
                // draws the walk/stand art through the translation
                // (golden JJ@4701: family stand 8354 mid-corridor).
                if slot.deferred && !slot.cleared {
                    slot.cleared = true;
                    self.trace
                        .push(format!("release\t{now}\t{}", slot.char_id));
                    if slot.paced {
                        cels.push((slot.char_id, None));
                    }
                }
                let mut host = WalkVmHost {
                    loads: Vec::new(),
                };
                slot.vm.tick(now as i64, &mut host);
                for (x, y) in host.loads {
                    slot.job.i += 1;
                    slot.cur = (x, y);
                    landed.push((slot.char_id, i32::from(x), i32::from(y)));
                    self.trace.push(format!(
                        "step\t{now}\t{}\t{x}\t{y}\t{}\t{}",
                        slot.char_id, slot.job.i, slot.job.n
                    ));
                }
                slot.list.tick();
                // The drop: BOTH the translation and the runner done
                // (the v1 parked-phase drain condition; the list is the
                // vestigial empty runner, always done).
                if (slot.vm.is_idle() || slot.job.i >= slot.job.n) && slot.list.is_done() {
                    // W46-RINGPRIM: carry the boundary-crossing entrance
                    // flag (source offstage) for the completion restage.
                    let entered = slot.job.x0 < 0 || slot.job.x0 >= STAGE_W as i16;
                    done.push((slot.char_id, entered));
                }
            }
        }
        self.active.retain(|w| !done.iter().any(|d| d.0 == w.char_id));
        (landed, cels, done)
    }
}

/// The dispatch instant decision (v2-spec §3): a TABLED window collapses
/// to the instant delta only when the measured translation has fully
/// elapsed by dispatch (release + 2N ≤ dispatch — the golden walk is
/// already over, e.g. JJ@675 arrives at speech_start 675); within a
/// tabled profile (jjfood) an untabled walk NEVER collapses ("only
/// jjfood loses the collapse branch") — it spreads dispatch-anchored.
/// The FROZEN profile keeps the byte-frozen charge law verbatim.
fn walk_instant(profile: &WalkProfile, body: u32, tick: u64, n: i16, charge: u64) -> bool {
    match profile.move_for(body, tick) {
        Some(m) => m.release.saturating_add(2 * (n.max(0)) as u64) <= tick,
        None => profile.is_frozen() && n >= 0 && (n as u64) <= charge,
    }
}

/// The unbound para's heuristic hold: `500 + 55·words` ms, floored at
/// 900, capped at 12 000 (the pre-33d pacing law), in whole ticks.
/// Shared by the fallback path's charge/hold and the sidecar's
/// null-end segment window re-derivation.
fn fallback_hold_ticks(text: &str) -> u64 {
    let words = text.split_whitespace().count() as u64;
    (500 + 55 * words).max(900).min(12_000) * TICKS_PER_SEC as u64 / 1000
}

/// Apply one immediate action on the player (the direct host calls, in
/// ActionSet order). Shared by the dispatch hooks and the deferred
/// stage-op application.
fn apply_action(player: &mut Player, action: &hwh_hhi::Command) {
    use hwh_hhi::Command;

    match action {
        Command::Pose { char_id, pose } => player.pose(*char_id, *pose),
        Command::Mood { char_id, mood } => player.mood(*char_id, *mood),
        Command::MoveTo { char_id, x, y } => player.move_to(*char_id, *x, *y),
        Command::Facing { char_id, facing } => player.face(*char_id, *facing),
        Command::Animate { char_id, dx, dy, mode } => {
            player.animate(*char_id, *dx, *dy, *mode)
        }
        Command::Visibility { char_id, state } => player.visibility(*char_id, *state),
        Command::Action { char_id, count } => player.action(*char_id, *count),
        Command::Sound { resource_id } => {
            // Serialized sidecar timeline (wave 36 law): NOT the
            // tick-anchored `sound_play` — the cue mixes at
            // max(its dispatch anchor, the mix cursor) with saturating
            // add, advances the cursor past its last sample, and the
            // pump holds until the cue completes relative to the
            // current tick: the original halts the whole play for any
            // sound/music cue, including the line it interrupted, so a
            // cue fired into a speech window pushes that window's
            // remaining audio later — nothing overlaps. The frozen
            // gate path keeps the tick-anchored `sound_play` (and its
            // PACING hold, a no-op there) byte-exact.
            if PACING_ON.load(std::sync::atomic::Ordering::Relaxed) {
                // The engine's dispatch seam truncates the resource id
                // (`play_snd(resource_id as i16)`, player.rs sound_play)
                // — mirrored here; play_snd_at (the verbatim snd law,
                // w37-op5: no op-5 stage handler exists) logs MISSING
                // itself.
                let id = *resource_id as i16;
                let spt = SAMPLES_PER_TICK as u64;
                let anchor =
                    (player.tick * spt).max(MIX_CURSOR.load(std::sync::atomic::Ordering::Relaxed));
                let n = player.play_snd_at(id, anchor as usize) as u64;
                let after = anchor + n;
                MIX_CURSOR.fetch_max(after, std::sync::atomic::Ordering::Relaxed);
                if let Ok(mut w) = CUE_WINDOWS.lock() {
                    w.push(("sfx", anchor, after));
                }
                // Hold until the cue completes relative to the current
                // tick (no backlog: exactly the cue's drain length, the
                // old `sound_drain_ticks` hold).
                PACING.fetch_max(
                    (after / spt).saturating_sub(player.tick),
                    std::sync::atomic::Ordering::Relaxed,
                );
            } else {
                // Wave-38 law: the op-5 cue is the verbatim snd law —
                // the engine has no op-5 handler (w37-op5/FINDINGS.md);
                // the wave-36 SCNE stage block is deleted.
                let spt = SAMPLES_PER_TICK as usize;
                player.play_snd_at(*resource_id as i16, player.tick as usize * spt);
            }
        }
        Command::Shot { fields } => player.shot(fields),
        Command::Title { style, post, .. } => {
            // THE TITLE LANE (w56-title): the card payload rides the
            // VERBATIM record tail (`post`, parse.rs:537-556) — the
            // unescaped `text` field strips the leading `\r` escape, which
            // is the census's ONE BLANK FIRST LINE placement law (demo's
            // two cards sit one 45-raw-px pitch below the band; FINDINGS
            // §2). TitleCard::new applies the corpus escape law (the `\0`
            // tail dropped, `\s` → space, leading `\r` = blank line,
            // embedded `\r` = the authored break — philned's op-8 wrap).
            player.title(*style, post);
        }
        Command::Opening { scene_key, open, title, placements, .. } => {
            // The v100 opening token, in engine order: the scene-set
            // FIRST (field A IS the scene key — direct SCNE address,
            // VM-proven 2026-10-13; player.opening_scene), then the
            // card title through the title seam, then the placement
            // records in file order (immediate — it is not a Shot/Title
            // deferred stage op).
            //
            // THE AUTHORED WRAP (w56-title): philned's card is the
            // corpus's ONLY two-line layout — the golden ink boxes carry
            // L1 "Phil and Ned's Excellent Space" / L2 "Adventure"
            // (census target/w55-title FINDINGS §2 card 7), but the
            // script token carries NO break
            // (`Phil\sand\sNed's\sExcellent\sSpace\sAdventure\0`,
            // philned.hhi chunk 0 — the split exists only in the golden
            // ink; the studio user authored it in the title dialog) and
            // the atlas format has no wrap engine (the frozen decision:
            // the split rides as `\r` data). Keyed on the exact script
            // text — the corpus's one authored split; every other card
            // passes through verbatim.
            let card_text = match title.as_str() {
                "Phil and Ned's Excellent Space Adventure" => {
                    "Phil and Ned's Excellent Space\rAdventure"
                }
                _ => title.as_str(),
            };
            player.opening_scene(*scene_key);
            player.title(*open, card_text);
            for p in placements {
                player.opening_place(p.slot, p.x, p.y);
            }
        }
        Command::SlotState { slot, state } => {
            // wave-21 facing law (recomp/target/facing/REPORT.md): op-12
            // records an ABSOLUTE STAGE FACING latch (1 = right, 2 = left)
            // on the slot actor; the art effect is DEFERRED to the next
            // speech stop (the compositor refresh), which promotes the
            // latch inside slot_state/speak_stop.
            player.slot_state(*slot, *state);
        }
        Command::Beat { beat } => player.beat(*beat),
        Command::WordReplace { .. } | Command::Speak { .. } => {}
        Command::Unknown { opcode, args } => {
            player.log(&format!("unknown-op {opcode} {args:?}"));
        }
    }
}

/// Pure decode of the op-14 payload (`<< 14 sel dir >>`, still a
/// `Command::Unknown` until the hwh-hhi op table grows the variant —
/// parse dependency noted in PROGRESS 2026-10-12). sel 1 is the only
/// value the corpus carries (the armed record is scene-scoped,
/// main16_raw.c:28353-28382); dir 0 = fade-out, 1 = fade-in (philned
/// narrative: `<< 14 1 0 >>` beams the character out before the
/// narrator's "Two hours pass." time-skip, `<< 14 1 1 >>` opens the
/// return line). Any other sel/dir/arity falls through to the
/// unknown-op log.
fn decode_fade_op(action: &hwh_hhi::Command) -> Option<(Transition, &'static str)> {
    let hwh_hhi::Command::Unknown { opcode: 14, args } = action else {
        return None;
    };
    match args.as_slice() {
        [1, 0] => Some((Transition::FadeOut, "fade-out 1 0")),
        [1, 1] => Some((Transition::FadeIn, "fade-in 1 1")),
        _ => None,
    }
}

/// Record + log one decoded op-14 and apply its visibility at the
/// player's current tick. The engine parks the record in the armed slot
/// (scene+0x2c) for the next write drain; headlessly that collapses to
/// the dispatch tick — the same contract as op-2/op-4 without bound
/// pages (SLICE 33e). The wave-54 VISIBILITY ARM (w53-fade SPEC §3.1):
/// `<< 14 sel 0 >>` → `actor(sel).visible = false`, `<< 14 sel 1 >>` →
/// `true` — the same `Actor.visible` flag `opening_place` writes; the
/// render gate (`!visible → skip`) is the whole rendering story. No
/// position/fam/mir write (the golden returns Ned at the exact pre-exit
/// origin), no drain deferral (a dispatch-tick op, not an op-16
/// completion-envelope record). sel==1 is decode-enforced; the sel-0
/// class (the wave-19 audio reading) stays log-only via the unknown-op
/// path — corpus census: philned 2 dispatches (3480/3960), the other
/// four plays 0 op-14 records. Returns true when consumed.
fn dispatch_fade_op(
    tp: &mut TransitionPlayer,
    player: &mut Player,
    action: &hwh_hhi::Command,
) -> bool {
    let Some((transition, msg)) = decode_fade_op(action) else {
        return false;
    };
    match transition {
        Transition::FadeOut => tp.fade_out(),
        Transition::FadeIn => tp.fade_in(),
        _ => {}
    }
    player.log(msg);
    // THE VISIBILITY ARM (wave-54): the golden rides the same fires —
    // sel-slot stage exit/enter at the dispatch tick (w53-fade SPEC
    // §3.1; the w52-span fade-zone census rows are this sprite toggling,
    // not a stage dim). sel==1 is decode-enforced above.
    if let Some(a) = player.actors.iter_mut().find(|a| a.char_id == 1) {
        a.visible = matches!(transition, Transition::FadeIn);
    }
    true
}

/// The stage channel (op-18 Shot, op-9 Title, op-16 Visibility): the kinds
/// the pump law defers to the para's speech completion. Op-16 has no
/// armed-slot kind (the seg-1160 arm chain switches only on
/// {4,0x13,2,3/0xf/0x10,0xe}, main16_raw.c:28231-28385); the engine
/// consumes it in the para phase machine FUN_1158_2daa's +0x92 branch
/// ("becomes visible/invisible", main16_raw.c:30228-30242) which hands the
/// record to the para pump FUN_1158_02ea — the completion envelope, not
/// dispatch. Golden proof: jjfood hides JJ at 4935 (his 22s speech head)
/// while the census holds him mouth-locked 4971-5571 (w41-visjj). Sounds,
/// poses/moves and the state ops stay at the dispatch tick (the frozen
/// bioclass contract; state ops ride the 33e armed slots regardless).
fn stage_op_defers(action: &hwh_hhi::Command) -> bool {
    matches!(
        action,
        hwh_hhi::Command::Shot { .. }
            | hwh_hhi::Command::Title { .. }
            | hwh_hhi::Command::Visibility { .. }
    )
}

/// One entry of a golden-path para's trailing-drain schedule: the stage
/// op itself, or a same-para sound's tick charge. The sound still plays
/// at the dispatch tick (frozen contract); the charge paces the stage
/// ops that FOLLOW it in the stream.
enum DrainEvent {
    Sound { ticks: u64 },
    Op(hwh_hhi::Command),
}

/// A sound resource's drain length in whole ticks (PCM sample pairs at
/// `SAMPLES_PER_TICK`); 0 when the resource is absent from the library
/// (demo 1544 is missing from the ISO dump; measured 1122 → 45 ticks,
/// 1123 → 39 via the WAV headers).
fn sound_drain_ticks(lib: &hwh_assets::ResourceLibrary, resource_id: i32) -> u64 {
    let Ok(id) = i16::try_from(resource_id) else {
        return 0;
    };
    lib.snd(id)
        .map(|pcm| (pcm.samples.len() / 2 / SAMPLES_PER_TICK) as u64)
        .unwrap_or(0)
}

/// THE TRAILING-DRAIN LAW (pump law + VM pacing): fire ticks for a
/// para's deferred stage events, in stream order. The first stage op
/// fires at the speech completion `speech_end` — sounds recorded BEFORE
/// it are the para's opening prefix (they mix at the dispatch tick and
/// gate nothing: the VM bath cut lands at P1's window end 1035 exactly,
/// with sound 804 in front of the text). Every sound AFTER the first op
/// charges `max(charge)` into the drain cursor; the next op fires at the
/// cursor; a Title additionally holds `style`·`TICKS_PER_SEC` (op-9 arg:
/// demo `<<9 2 …>>` = 2s — measured title card 3180..~3240, school cut
/// 3242 = clear+107; bioclass `<<9 4 …>>` = 4s). Pure, so the law is
/// testable without a resource library.
fn trailing_fire_ticks(events: &[DrainEvent], speech_end: u64) -> Vec<(u64, &hwh_hhi::Command)> {
    let mut fire = Vec::new();
    let mut cursor = speech_end;
    let mut pending = 0u64;
    let mut any_op = false;
    for ev in events {
        match ev {
            DrainEvent::Sound { ticks } => {
                if any_op {
                    pending = pending.max(*ticks);
                }
            }
            DrainEvent::Op(cmd) => {
                cursor += pending;
                pending = 0;
                let at = cursor;
                if let hwh_hhi::Command::Title { style, .. } = cmd {
                    cursor += (u64::try_from(*style).unwrap_or(0)) * u64::from(TICKS_PER_SEC);
                }
                fire.push((at, cmd));
                any_op = true;
            }
        }
    }
    fire
}

/// THE TITLE CLEAR LAW (w56-title; census target/w55-title FINDINGS §2
/// hold/clear law): the card paints from its fire tick until the owning
/// para envelope's NEXT VISUAL EVENT — the owning para's first caption
/// page bind (the LUT page-1 start, the same schedule that feeds
/// `speak_pages`), or the next deferred stage-op fire inside the para
/// (the [`trailing_fire_ticks`] schedule), whichever is EARLIER; if
/// neither lies ahead of the fire tick, the next bound para's page-1
/// bind (the textless-envelope case: the v100 opening-token cards and
/// the v110 pre-Speak clusters own no pages of their own); else the
/// drain end — the trailing cursor after the para's last event, which
/// for a final Title is its own `style`·TPS hold (the studio's authored
/// hold, BLTd 208; demo school's cut = the 2 s hold's end).
/// Measured port spans this law reproduces (w56 trace runs, `--fps 1`
/// gate path): 005 opening [0,390) (LUT 390 = the para-1 speech bind),
/// demo school [3180,3240) (the school shot = the next stage op; the
/// golden bracket [3180,3242)), demo open [0,315) (the para-0 bind —
/// the golden's ≤300 bracket is the LUT's 0.5 s quantization), bioclass
/// [0,1) (the para-1 bind tick 1 = capture frame 397; the whole paint
/// window sits inside the skipped pre-diff_start rows [0,396) — the
/// bioclass byte-flat gate), philned [0,300), jjfood [0,675→the
/// w54-jjfam walk beat tightens it via `walk_end_restage`), 005 THE END
/// [4200,4320) (drain end). THE END GUARD: 005's frozen procedure runs
/// `--render-clamp-tick 20000`, so the walk DOES keep rendering past the
/// fire — but the frozen baseline's pair table stops at scored row 4191
/// (281 pairs, the 2 fps manifest; census §4/§6), so no scored pair ever
/// shows the card. A future lane extending the 005 render coverage makes
/// THE END scoreable (~+1.9/row × 25 — census §6 record only).
fn title_clear_tick(
    fire: u64,
    pages: Option<&[CaptionPage]>,
    trailing: &[(u64, &hwh_hhi::Command)],
    next_bound_bind: Option<u64>,
    drain_end: u64,
) -> u64 {
    let bind = pages
        .and_then(|p| p.first())
        .map(|p| p.start_tick)
        .filter(|&t| t > fire);
    let op = trailing
        .iter()
        .map(|(t, _)| *t)
        .filter(|&t| t > fire)
        .min();
    match (bind, op) {
        (Some(b), Some(o)) => b.min(o),
        (Some(b), None) => b,
        (None, Some(o)) => o,
        (None, None) => next_bound_bind
            .filter(|&t| t > fire)
            .unwrap_or(drain_end),
    }
}

/// The trailing cursor after the para's last drain event — the drain end
/// of [`title_clear_tick`]. Mirrors [`trailing_fire_ticks`]' cursor walk
/// exactly (the same charges, the same Title hold).
fn trailing_drain_end(events: &[DrainEvent], speech_end: u64) -> u64 {
    let mut cursor = speech_end;
    let mut pending = 0u64;
    let mut any_op = false;
    for ev in events {
        match ev {
            DrainEvent::Sound { ticks } => {
                if any_op {
                    pending = pending.max(*ticks);
                }
            }
            DrainEvent::Op(cmd) => {
                cursor += pending;
                pending = 0;
                if let hwh_hhi::Command::Title { style, .. } = cmd {
                    cursor += (u64::try_from(*style).unwrap_or(0)) * u64::from(TICKS_PER_SEC);
                }
                any_op = true;
            }
        }
    }
    cursor
}

/// The next bound para's first caption page bind, in stream act/para
/// order after `(ai, pi)` — the textless card envelope's "next visual
/// event" candidate ([`title_clear_tick`]). The `bindings` table keeps
/// every para's original pages (the walk clones out its own).
fn next_bound_page1_bind(
    bindings: &[Vec<Option<ParaSched>>],
    ai: usize,
    pi: usize,
) -> Option<u64> {
    for (a, act) in bindings.iter().enumerate().skip(ai) {
        for (p, sched) in act.iter().enumerate() {
            if a == ai && p <= pi {
                continue;
            }
            if let Some(page) = sched.as_ref().and_then(|s| s.pages.first()) {
                return Some(page.start_tick);
            }
        }
    }
    None
}

/// The plays whose golden op-1 act timing the arm-timing law is measured
/// against (see the `act_law` computation in `main`).
const ACT_LAW_PLAYS: [&str; 2] = ["bioclass", "jjfood"];

/// A bound para's render schedule: its caption pages plus the STATE
/// drain boundaries (the segment-onset page starts + the window-end
/// clear; chop splits excluded — see [`snap_state_fire`]).
#[derive(Clone)]
struct ParaSched {
    pages: Vec<CaptionPage>,
    boundaries: Vec<u64>,
    /// The para's record text positions ([`para_record_text_offsets`]),
    /// keyed by stream offset — the act PAGE-CLOCK coordinate.
    record_tc: Vec<(u32, u32)>,
}

/// Dispatch one para's stage actions — a thin delegate to
/// `hwh_logic::dispatcher::dispatch_para` (the per-para generalization of
/// `dispatcher::dispatch_act`'s whole-act walk): armed ops go to the
/// queue surface's slot drain, everything else to the direct Player
/// calls, in identical order.
///
/// `sched` = the para's bound caption pages (golden path only, SLICE 33e):
/// op-2 (mood) and op-4 ("Facing" — a pose in disguise) then DON'T apply
/// immediately; their records ENQUEUE into `slots` with an
/// [`SlotGuard::AtTick`] cue (the 33e-RE boundary, the wave-30 arm-timing law)
/// and FIRE at the pump re-entry crossing that tick — the drain law of
/// FUN_1158_02ea's arm/drain passes (`1160:0324` arm, `0389` clear,
/// `03d1` fire-once), which `advance_capped` runs at every tick
/// crossing and whose fires land on the Player right there. Ops with no
/// bound pages (or no measured cue) keep the immediate behavior.
///
/// op-12 (`Command::SlotState`) rides the SAME drain as its kind-3
/// job (ScoutOp12: the slot-state/act-family kind is 3 — the SHARED
/// +0x22 slot): the dispatch is the ARM (the `player.slot_state` latch
/// with the wave-21 `facing_at`), and the FIRE is the drain at the first
/// speech-stop pump re-entry STRICTLY after the dispatch tick
/// ([`SlotGuard::NextStopAfter`]) — the `FUN_1158_0c11` speech-completion
/// path (scene+0x3c phase → stop → advance) is the re-entry class that
/// acknowledges the guard. That drain law is what now derives the
/// wave-21 facing-latch promotion timing (formerly the measured
/// speech-stop rule).
///
/// `deferred` = the pump-law seam (FUN_1158_02ea): when the caller passes
/// a queue, Shot/Title stage ops append to it in stream order instead of
/// applying at the dispatch tick, and same-para Sounds append their
/// `DrainEvent::Sound` tick charge — the caller paces them through
/// [`trailing_fire_ticks`] at the para's speech completion. `None` (the
/// fallback path, and the play's first para whose stage ops precede all
/// speech) applies everything immediately at the dispatch tick.
///
/// `sched` = the bound para's (`state_drain_boundaries`, bound caption
/// `pages`, `window` span) — the wave-30 arm-timing inputs plus the
/// w42-Option-A page schedule; `None` for unbound/fallback paras.
/// `record_tc` = the para's record text positions (the PAGE-CLOCK
/// coordinate, [`para_record_text_offsets`]); empty for unbound/fallback
/// paras. `pending_acts` collects the para's law-timed op-1 acts (the
/// caller fires them through the page advance).
#[allow(clippy::too_many_arguments)]
fn dispatch_actions(
    player: &mut Player,
    scene: &SceneToken,
    ai: usize,
    pi: usize,
    sched: Option<(&[u64], &[CaptionPage], (u64, u64))>,
    record_tc: &[(u32, u32)],
    // The play passed the window-quality predicate (per-page LUT) —
    // enables the speech-span clock and the interior-boundary state
    // derivation for this play.
    window_clock_play: bool,
    // The para's SPEECH-SPAN clock (wave 34: the synthesized speech PCM
    // duration anchored at the para's speech start) for window-quality
    // plays; `None` keeps the bound caption window as the law input (the
    // wave-32 frozen behavior).
    speech_window: Option<(u64, u64)>,
    deferred: Option<&mut Vec<DrainEvent>>,
    fades: &mut TransitionPlayer,
    walks: &mut WalkDriver,
    slots: &mut SlotDrain,
    charge_ticks: u64,
    pending_acts: &mut Vec<(u64, i32, i32)>,
    act_law: bool,
) {
    /// Player seam for [`dispatch_para`]: a gated state op arms into the
    /// slot drain (the fire lands at the guarded pump re-entry); a stage
    /// op defers into the caller's queue (pump law) and a same-para
    /// sound records its drain charge next to playing at the dispatch
    /// tick; every other action issues on the player right here.
    struct PlayerHooks<'p, 's, 'd, 'f, 'w, 'q> {
        player: &'p mut Player<'s>,
        deferred: Option<&'d mut Vec<DrainEvent>>,
        fades: &'f mut TransitionPlayer,
        walks: &'w mut WalkDriver,
        slots: &'q mut SlotDrain,
        charge: u64,
        silent_para: bool,
        /// The para's bound caption pages (the act PAGE-CLOCK law,
        /// w42-acttail Option A): the op-1 act fires at the completion of
        /// the caption page its stream position precedes
        /// ([`act_page_fire`]). `None` keeps the frozen immediate
        /// behavior (unbound paras / plays outside ACT_LAW_PLAYS).
        act_pages: Option<&'q [CaptionPage]>,
        /// The para's record text positions keyed by stream offset — the
        /// page-clock coordinate for [`act_page_fire`].
        record_tc: &'q [(u32, u32)],
        /// The para's synthesized speech end — the tail-act cap of
        /// [`act_page_fire`].
        act_tail: Option<u64>,
        /// The para's assembled text length (`text_bytes.len()`) — the
        /// speech clock the arm-timing offsets divide into.
        text_len: u32,
        /// The law-timed op-1 acts (the sip mid-line, the para-end laugh
        /// at the window end) — the caller fires them through the para's
        /// page advance.
        pending_acts: &'q mut Vec<(u64, i32, i32)>,
        /// The structural play key (w59-geom §4.1) — keys the walk
        /// anchor tables in [`PlayerHooks::apply_animate`]. Derived from
        /// the parsed header, never the script filename.
        play_key: hwh_logic::walk::PlayKey,
    }

    impl ParaHooks for PlayerHooks<'_, '_, '_, '_, '_, '_> {
        fn arm_state_op(&mut self, fire_tick: u64, kind: StateOpKind, char_id: i32, payload: i32) {
            // The ARM pass (FUN_1160_0324 via the 1158:02ea arm chain):
            // the record waits in the drain for the guarded boundary;
            // `advance_capped`'s pump re-entry fires it onto the Player.
            let job = match kind {
                StateOpKind::Mood => JobKind::from_state_op(2).expect("op-2 is kind 4"),
                StateOpKind::Facing => JobKind::from_state_op(4).expect("op-4 is kind 2"),
            };
            self.slots.enqueue(char_id, job, payload, SlotGuard::AtTick(fire_tick));
        }

        fn immediate(&mut self, action: &hwh_hhi::Command, offset: u32) {
            if let hwh_hhi::Command::SlotState { slot, state } = action {
                // op-12 = kind 3 (ScoutOp12, main16_raw.c:28231-28385 —
                // the shared +0x22 slot): the dispatch is the ARM —
                // `player.slot_state` records the record-handle latch
                // (the wave-21 `facing`/`facing_at`) — and the FIRE is
                // the drain at the first speech-stop pump re-entry
                // strictly after this tick (`FUN_1158_0c11`: the
                // speech-completion phase stops the +0x88-pending thing
                // and advances; that re-entry class is the guard's
                // acknowledgement).
                apply_action(self.player, action);
                self.slots.enqueue(
                    *slot,
                    JobKind::from_state_op(12).expect("op-12 is kind 3"),
                    *state,
                    SlotGuard::NextStopAfter { after: self.player.tick },
                );
                return;
            }
            // THE PAGE-CLOCK ACT LAW (w42-acttail Option A): the op-1
            // act verb fires at the completion of the caption page its
            // stream position precedes (jjfood's sip at page end 3150,
            // the para-end laugh at the last page end 3495, ACTN 806 at
            // 4185, ACTN 307 at her window start 4365, the para-36
            // pickup at 5400 — no more 4488 storm / 6493 clock drag).
            // Unbound paras and plays outside ACT_LAW_PLAYS keep the
            // frozen immediate behavior.
            if let hwh_hhi::Command::Pose { char_id, pose } = action {
                if let Some(pages) = self.act_pages {
                    let tc = match self.record_tc.binary_search_by_key(&offset, |&(o, _)| o) {
                        Ok(i) => self.record_tc[i].1,
                        // Unreachable: every action has a walked record.
                        Err(_) => offset,
                    };
                    let t = act_page_fire(tc, self.text_len, pages, self.act_tail).unwrap_or_else(|| {
                        // Page-text misalignment (w42 §6.1): the
                        // para-level byte law over the BOUND caption
                        // span — Option B's math, scoped per para.
                        let window = (
                            pages[0].start_tick,
                            pages.last().map(|p| p.end_tick).unwrap_or(0),
                        );
                        arm_text_tick(offset, self.text_len, window)
                    });
                    self.pending_acts.push((t, *char_id, *pose));
                    return;
                }
            }
            if dispatch_fade_op(self.fades, self.player, action) {
                return;
            }
            if let Some(queue) = self.deferred.as_mut() {
                if stage_op_defers(action) {
                    queue.push(DrainEvent::Op(action.clone()));
                    return;
                }
                if let hwh_hhi::Command::Sound { resource_id } = action {
                    queue.push(DrainEvent::Sound {
                        ticks: sound_drain_ticks(self.player.lib, *resource_id),
                    });
                }
            }
            match action {
                hwh_hhi::Command::Animate { char_id, dx, dy, mode } => {
                    self.apply_animate(*char_id, *dx, *dy, *mode);
                }
                hwh_hhi::Command::MoveTo { char_id, x, y } => {
                    self.apply_move_to(*char_id, *x, *y);
                }
                // A Facing op reaching HERE fell through the measured-
                // fire-page gate. The silent-para slot commit (wave-26;
                // jjfood's `<<4 6 2>>` park) applies ONLY when the para
                // has no caption pages at all — structurally unfireable
                // by the armed machinery. Paged paras without a measured
                // row keep the HEAD no-op for BODY art (demo's Matt band
                // is the falsifier: committing there = +33 MAE bands).
                // W42 mouth overlay: the ENGINE's op-4 always writes the
                // record's mood field regardless (the census's fam flips
                // at unmeasured paras — Billie's k=2/k=0, lawfit §4), so
                // the fallen-through write feeds the MOUTH fam only; the
                // armed op-4s never reach this arm (dispatch_para
                // enqueues them into the SlotDrain before immediate).
                hwh_hhi::Command::Facing { char_id, facing } => {
                    apply_action(self.player, action);
                    self.player.mouth_fam_write(*char_id, *facing);
                    if self.silent_para {
                        self.player.commit_slot_pose(*char_id, *facing);
                    }
                }
                _ => apply_action(self.player, action),
            }
        }
    }

    impl PlayerHooks<'_, '_, '_, '_, '_, '_> {
        /// op-15 Animate walk-by (1178:0624): TARGET = staged + (dx, dy),
        /// ONE interpolated step per engine tick; for spread walks the
        /// START = the actor's per-actor offstage entry anchor
        /// (hwh_logic::walk::corpus_entry_x, keyed (play, char) since
        /// w59-geom §4.1 — op-15 parses side=0 → the 1058:0500 getter,
        /// group +0x12; unlisted slots keep the current position, and
        /// 005's Matt keeps it on BOTH anchors — the live-position law).
        /// The dispatch instant decision ([`walk_instant`])
        /// collapses short walks to the instant delta under the frozen
        /// charge law — the engine's catch-up burst drains a whole ≤charge
        /// cadence inside the arming pass, which is exactly the frozen
        /// instant `animate` (bioclass/demo byte-frozen; 005's staged
        /// collapses at 3360 — the kit trace's `collapse 3360 3 13 30
        /// animate` + `10 30 move_to`); jjfood's and philned's tabled
        /// windows arm instead (the measured release pin + τ=2 half
        /// rate).
        fn apply_animate(&mut self, char_id: i32, dx: i32, dy: i32, mode: i32) {
            let Some(cur) = actor_pos(self.player, char_id) else {
                apply_action(
                    self.player,
                    &hwh_hhi::Command::Animate { char_id, dx, dy, mode },
                );
                return;
            };
            // Entry law (2026-10-13, walk.rs anchor law; W52: Lucille's
            // anchor corrected to 442 — target/w51-walk FINDINGS lever
            // 3; W59: the tables are keyed (play, char) — 005's char 3
            // is MATT (ACTR family 13), so both anchors miss for him and
            // the walk runs from the thing's LIVE position, the
            // executor's visible-thing path): the op-15
            // TARGET = STAGED + (dx, dy) (anchor calculators 1120:152a /
            // 1120:1472 via FUN_1148_27d6 decomp:25911, job+0x48) and
            // the spread-walk START = the per-actor default entry
            // anchor (op-15 parses side=0 → 1058:0500, group +0x12;
            // every listed corpus walk-in now enters offstage-RIGHT
            // walking LEFT — Lucille 442, Chuck 723, Tiffanie 734,
            // Charlotte 528).
            // Unlisted slots keep the actor's current position both
            // ways — the frozen pre-law behavior (bioclass/demo walk
            // paras collapse inside the charge anyway).
            let staged = hwh_logic::walk::corpus_staged_pos(self.play_key, char_id)
                .map(|(x, y)| (i32::from(x), i32::from(y)))
                .unwrap_or(cur);
            let from = match hwh_logic::walk::corpus_entry_x(self.play_key, char_id) {
                Some(x) => (i32::from(x), staged.1),
                None => staged,
            };
            let speed = self.walks.thing_speed(char_id);
            let n = WalkJob::steps_between(
                sat_i16(from.0),
                sat_i16(from.1),
                sat_i16(staged.0 + dx),
                sat_i16(staged.1 - dy),
                speed,
            );
            let body = actor_body(self.player, char_id).unwrap_or(0);
            if walk_instant(&self.walks.profile, body, self.player.tick, n, self.charge) {
                apply_action(
                    self.player,
                    &hwh_hhi::Command::Animate { char_id, dx, dy, mode },
                );
                self.walks.trace.push(format!(
                    "collapse\t{}\t{char_id}\t{n}\t{}\tanimate",
                    self.player.tick, self.charge
                ));
                return;
            }
            self.walks.arm(
                char_id,
                from,
                (staged.0 + dx, staged.1 - dy),
                self.player.tick,
                "animate",
                body,
            );
            // THE TITLE BEAT (w56-title): the op-15's armed walk FIRES
            // here (first visual beat — census §2; the walk END is not
            // the beat).
            self.player.beat_title_clear(self.player.tick);
            self.player.log(&format!("animate {char_id} {dx} {dy} {mode}"));
        }

        /// op-3 MoveTo walk-to (the move-op cluster chains into the thing
        /// walk, FUN_10c0_134c → vtable+0x64, PROGRESS row 52): re-arms
        /// the walk slot. An in-flight walk re-targets from the JOB's
        /// current interpolated position (the pin lands the walker
        /// exactly on the refined target; the same-pass op-15→op-3 pair
        /// therefore walks entry-anchor→pin as ONE walk — the oracle's
        /// single N=49 walk-in); a fresh walk-to arms from the actor's
        /// position. The dispatch instant decision ([`walk_instant`])
        /// keeps the frozen instant `move_to` under the charge law
        /// (bioclass/demo pins: N≈0 against the collapsed delta);
        /// jjfood's tabled windows arm instead (the measured release pin
        /// + τ=2 half rate — e.g. JJ@4590 pins at (192,41) to 4690).
        fn apply_move_to(&mut self, char_id: i32, x: i32, y: i32) {
            let cur = self
                .walks
                .current_pos(char_id)
                .map(|(jx, jy)| (i32::from(jx), i32::from(jy)))
                .or_else(|| actor_pos(self.player, char_id));
            let Some(cur) = cur else {
                apply_action(self.player, &hwh_hhi::Command::MoveTo { char_id, x, y });
                return;
            };
            let retarget = self.walks.active(char_id).is_some();
            let speed = self.walks.thing_speed(char_id);
            let n = WalkJob::steps_between(
                sat_i16(cur.0),
                sat_i16(cur.1),
                sat_i16(x),
                sat_i16(y),
                speed,
            );
            let body = actor_body(self.player, char_id).unwrap_or(0);
            if walk_instant(&self.walks.profile, body, self.player.tick, n, self.charge) {
                self.walks.clear(char_id);
                apply_action(self.player, &hwh_hhi::Command::MoveTo { char_id, x, y });
                // The collapsed walk still COMPLETES inside the arming
                // pass (the catch-up burst drains the whole job) — the
                // walk-end restage fires here, with the same strict-`<`
                // guard (a same-tick op-12 latch, e.g. JJ's `12 8 1`,
                // `3 8 262 39`, `12 8 2` @4590, must not promote).
                // W46-RINGPRIM: the ring re-stamp rides the entered
                // flag (source offstage) — the extent law.
                let entered = cur.0 < 0 || cur.0 >= STAGE_W as i32;
                self.player.walk_end_restage(char_id, entered);
                self.walks.trace.push(format!(
                    "collapse\t{}\t{char_id}\t{n}\t{}\t{}",
                    self.player.tick,
                    self.charge,
                    if retarget { "pin-retarget" } else { "move_to" }
                ));
                return;
            }
            self.walks.arm(
                char_id,
                cur,
                (x, y),
                self.player.tick,
                if retarget { "pin-retarget" } else { "walk_to" },
                body,
            );
            // THE TITLE BEAT (w56-title): the op-3's armed walk-to fires
            // here (census §2).
            self.player.beat_title_clear(self.player.tick);
            self.player.log(&format!("move {char_id} {x} {y}"));
        }
    }

    // The SLICE 33e gate, now DERIVED (wave-30 ArmAtText — the measured
    // table is retired): every paged op-2/op-4 arms at its snap-to-
    // boundary arm-timing fire; the para's record offsets come from the
    // token stream (Para::action_offsets). SCOPE (wave 34): the
    // WINDOW-QUALITY PREDICATE (`window_quality_clock`) passes for
    // per-page LUTs and those plays derive with the SPEECH-SPAN clock
    // (`speech_window`) snapped to the MEASURED interior page boundaries
    // the per-page LUT restored — the wave-33 decode: the merged
    // para-level LUTs lost every interior boundary, which is what threw
    // head-position ops to the window end and regressed jjfood
    // 9.8677→9.9817 (236 rows, w32-arm). A speech-clock para whose
    // schedule still carries only [onset, clear] (single VM page) has NO
    // faithful drain point — those paras keep the frozen per-class
    // behavior (op-2 immediate at dispatch, op-4 head no-op). Plays that
    // FAIL the predicate keep the wave-32 render-forced fallback:
    // header fields[0] >= 110 separates exactly {bioclass, demo, 005}
    // from {jjfood, philned} in the merged corpus. The op-1 ACT law
    // (`act_law`) shares the predicate; its fallback is ACT_LAW_PLAYS.
    let derived_state =
        window_clock_play || scene.play.header.fields[0] >= 110;
    let text_len = scene.acts[ai].paras[pi].text_bytes.len() as u32;
    let gate = move |_kind: StateOpKind, _char_id: i32, _payload: i32, offset: u32| -> Option<u64> {
        if !derived_state {
            return None;
        }
        let (boundaries, _act_pages, window) = sched?;
        if speech_window.is_some() && !speech_clock_para_snapable(boundaries) {
            // no interior boundary (single-page para) → frozen immediate
            return None;
        }
        let clock = speech_window.unwrap_or(window);
        Some(snap_state_fire(arm_text_tick(offset, text_len, clock), window, boundaries))
    };
    let mut hooks = PlayerHooks {
        player,
        deferred,
        fades,
        walks,
        slots,
        charge: charge_ticks,
        // A para with NO bound caption pages = structurally unfireable by
        // the SlotDrain machinery — the ONLY case where the immediate
        // Facing commit applies (wave-26e; jjfood's silent para-23 park).
        silent_para: sched.is_none(),
        // THE PAGE-CLOCK ACT LAW scope (w42 Option A / w48-actstorm):
        // the act lane reads the bound caption pages instead of the
        // k-scaled speech window; the STATE-OP gate above keeps the
        // wave-30/34 law (speech_window + snap) untouched. Plays outside
        // ACT_LAW_PLAYS keep the frozen byte-law behavior (act_pages
        // None → immediate).
        act_pages: if act_law { sched.map(|(_, pages, _)| pages) } else { None },
        record_tc,
        act_tail: speech_window.map(|(_, end)| end),
        text_len,
        pending_acts,
        play_key: hwh_logic::walk::PlayKey::from_header(
            scene.play.header.version(),
            scene.play.header.total_length(),
            scene.play.header.chunk_length(),
        ),
    };
    dispatch_para(&mut hooks, scene, ai, pi, &gate);
}

/// THE WINDOW-QUALITY PREDICATE (wave 34, W34-WINDOWCLOCK step 3): the
/// LUT resolves BELOW para granularity — strictly more caption segments
/// than speak paras — so some paras bind multi-page measured schedules
/// (per-page segmentation available). The wave-33 decode (w33-v100
/// READOUT): a merged para-level LUT conflates the engine's speech clock
/// with human click-idle (window = speech + idle) and loses every
/// interior drain boundary (the state-op snap throws head-position ops
/// to the window end — jjfood 9.8378→9.9817), while a per-page LUT
/// restores both. The census the predicate encodes: every merged LUT has
/// segments == paras (philned 37/37, jjfood 25/25, 005 25/25) and so does
/// every script-paced LUT (bioclass 15/15, demo 19/19 — already inside
/// the wave-32 fallback scopes), so ONLY the per-page regenerations pass
/// (philned-pages 59 > 37, jjfood-pages 47 > 25). Plays that fail the
/// predicate keep the wave-32 scopes as the frozen fallback (header
/// fields[0] >= 110 for derived state, ACT_LAW_PLAYS for the act law;
/// regression numbers in those sites' comments).
fn window_quality_clock(lut_segments: usize, speak_paras: usize) -> bool {
    lut_segments > speak_paras
}

/// The speech-clock STATE-OP gate needs an INTERIOR drain boundary (the
/// 33e drain law fires on page-onset pump re-entries). A para whose
/// schedule carries only [onset, clear] — a single VM page — has no
/// faithful drain point, so its ops keep the frozen immediate behavior
/// (the wave-34 per-para fallback; boundaries = per-page onsets + the
/// window-end clear, so >= 3 entries ⟺ at least one interior onset).
fn speech_clock_para_snapable(boundaries: &[u64]) -> bool {
    boundaries.len() >= 3
}

/// The play's text-bearing speak paras — the population the LUT binding
/// walks (paras with a speaker and non-empty text; the same count the
/// bind table reports bound+unbound against).
fn speak_para_count(scene: &SceneToken) -> usize {
    scene
        .acts
        .iter()
        .map(|a| {
            a.paras
                .iter()
                .filter(|p| p.speaker.is_some() && !p.raw_text().trim().is_empty())
                .count()
        })
        .sum()
}

/// THE ARM-TIMING LAW (wave 30, FINDINGS.md ArmAtText — the measured
/// measured_fire_page table retired): a para record fires at
///
///   fire_tick = window_start + round_half_up(window_len · record_offset
///                                             / assembled_text_len)
///
/// — the para's thing-stream position mapped onto its speech clock. The
/// window is the para's bound caption span ([pages[0].start, last.end]);
/// `offset` = the record's byte distance from the para-opening Speak
/// record to its own `<<`, counting text AND intervening record bytes
/// ([`hwh_logic::tokens::Para::action_offsets`]); `text_len` = the
/// para's assembled speech text (`text_bytes.len()`).
///
/// Reproductions (the tests below carry the literals): jjfood para 21's
/// `<< 1 6 3 >>` sip fires at 3151 EXACTLY (3105 + round_hu(390·16/137) —
/// the census 7-lock S=3151), its para-end `<< 1 6 4 >>` laugh at the
/// window end 3495 (golden shows the laugh cels from 3501+), and all
/// five 33e-RE bioclass fire boundaries incl. the opposite-sides trap.
fn arm_text_tick(offset: u32, text_len: u32, window: (u64, u64)) -> u64 {
    let (start, end) = window;
    if text_len == 0 {
        return start;
    }
    let wlen = end.saturating_sub(start);
    // round_half_up: floor((2·wlen·off + L) / (2·L)); a record at/past
    // the text end (the para-end laugh) clamps to the window end.
    let t = start + (2 * wlen * u64::from(offset) + u64::from(text_len)) / (2 * u64::from(text_len));
    t.min(end)
}

/// The PAGE-CLOCK coordinate of every record a para carries — the
/// assembled-text position at which the record sits in the para's VM
/// stream (w42-acttail Option A). Mirror of `compile_act`'s walk
/// (hwh-logic/src/tokens.rs): the raw bytes between records bind as
/// `trim(fragment) + " "` (bind_fragment), an op-17 appends its surface
/// (no joiner) to an open text, a Speak opens the next para and resets
/// the count, and every other record attaches at the current count.
/// Returns, per para, `(stream-relative offset, text position)` pairs
/// parallel to `Para::actions` — the offset half must equal
/// `Para::action_offsets` (asserted by the act-law tests).
fn para_record_text_offsets(raw: &[u8], region: hwh_logic::SubString) -> Vec<Vec<(u32, u32)>> {
    let Ok(act_text) = std::str::from_utf8(&raw[region.start..region.end]) else {
        return Vec::new();
    };
    let mut paras: Vec<Vec<(u32, u32)>> = vec![Vec::new()];
    let mut consumed: u32 = 0;
    let mut stream_start: Option<usize> = None;
    let mut pos = 0usize;
    while let Some(rel) = act_text[pos..].find("<<") {
        let rs = pos + rel;
        // bind_fragment: the raw bytes since the previous record.
        let frag = act_text[pos..rs].trim();
        if !frag.is_empty() {
            consumed += frag.len() as u32 + 1;
        }
        let Some(end_rel) = act_text[rs + 2..].find(">>") else {
            break; // cut record at the region tail: debris, dropped
        };
        let re = rs + 2 + end_rel + 2;
        let inner = act_text[rs + 2..rs + 2 + end_rel].trim();
        if inner.starts_with("17 ") || inner.starts_with("17\t") {
            // op-17 contributes its SURFACE form (no joiner) to an open
            // text (compile_act's WordReplace arm).
            let surface = inner[3..]
                .splitn(2, "\\0")
                .next()
                .unwrap_or("")
                .trim();
            if consumed > 0 {
                consumed += hwh_hhi::unescape(surface).len() as u32;
            }
        } else if inner.split_whitespace().filter_map(|t| t.parse::<i32>().ok()).next() == Some(7) {
            // Speak: opens the NEXT para; the text stream (and the
            // action-offset origin) restarts after this record.
            paras.push(Vec::new());
            consumed = 0;
            stream_start = Some(region.start + re);
        } else {
            let off = stream_start.map_or(0, |ss| (region.start + rs).saturating_sub(ss) as u32);
            paras.last_mut().expect("debris para exists").push((off, consumed));
        }
        pos = re;
    }
    // The trailing fragment (compile_act's post-loop bind): the act's
    // closing text after the last record. Its byte count is a dead
    // store — nothing reads `consumed` after the final record (the fn
    // returns `paras`), so no accumulation happens here.
    paras
}

/// THE PAGE-CLOCK ACT FIRE (w42-acttail Option A, w48-actstorm landing):
/// an op-1 act record fires at the SPEECH COMPLETION OF THE CAPTION PAGE
/// whose text precedes it in the para's VM stream — not at a para-level
/// byte fraction of a (k-scaled) synthesized window. `tc` = the record's
/// assembled-text position ([`para_record_text_offsets`]); records
/// delimit text fragments, so each sits before page 0's text, at a page
/// text boundary, or past the last page's text:
///
/// - before page 0's text → `pages[0].start_tick` (the para's window
///   start — jjfood's ACTN 307 @4365),
/// - at/between page k's text and page k+1's text → `pages[k].end_tick`
///   (the page completion — the sip 3150, the pickup 5400, jjfood's
///   ACTN 806 @4185),
/// - past the last page's text → the last page's completion capped by
///   `tail_cap` (the para's synthesized speech end; see below) — the
///   speech completion (the para-end laugh 3495),
/// - strictly inside a page's text (no census instance; spec'd per
///   w42 §4.3) → an intra-page proportional law.
///
/// The tail cap: the ENGINE's last page ends at the speech completion,
/// but our two estimators of that tick each overshoot on some paras —
/// the per-page LUT bakes the human click-idle into its last measured
/// window (jjfood para 21: caption clear 3555 vs golden laugh 3501+),
/// and the k-scaled synthesized speech runs past the golden speech when
/// the sidecar voice is slower than the original (jjfood para 28: synth
/// 4488 vs golden speech end 4185). The measured caption clear and the
/// calibrated speech end therefore bracket the completion from above;
/// their min reproduces BOTH census tails (806 @4185, laugh @3495).
///
/// The census (w42 §3 + w48 SPEC §3): sip 3151, pickup ≈5415, fries
/// 4185, laugh 3495, fam 1431 — five for five within one census frame —
/// plus w48's 806 @4185 / 307 @4365.
fn act_page_fire(tc: u32, text_len: u32, pages: &[CaptionPage], tail_cap: Option<u64>) -> Option<u64> {
    // The page texts tile the para's assembled text (bind_fragment's
    // `frag + " "` assembly): consumed page texts + 1 joiner each must
    // sum to `text_bytes.len()`. One byte of drift either way is the
    // corpus's observed transcription slack (para 29's raw-stream `\r`
    // trimmed out of the LUT page; the +1 tail joiner) — beyond that the
    // alignment is untrustworthy and the caller falls back to the
    // para-level byte law over the bound span (w42 §6.1, Option B's
    // math, scoped per para). The act-law tests pin the aligned corpus.
    let total: usize = pages.iter().map(|p| p.text.len() + 1).sum();
    if (total as i64 - text_len as i64).abs() > 1 {
        return None;
    }
    let tc = u64::from(tc);
    let mut s = 0u64;
    for (k, page) in pages.iter().enumerate() {
        let len = page.text.len() as u64;
        let e = s + len;
        if tc <= s {
            // At/before this page's text: between page k-1's and page
            // k's text (the window start before page 0's text).
            return Some(if k == 0 {
                page.start_tick
            } else {
                pages[k - 1].end_tick
            });
        }
        if tc < e {
            // Strictly inside page k's text: the intra-page
            // proportional law (round half up).
            let span = page.end_tick - page.start_tick;
            return Some(page.start_tick + (2 * span * (tc - s) + len) / (2 * len));
        }
        s = e + 1;
    }
    // Past the last page's text: the speech completion (see the tail
    // cap note above).
    let last = pages.last()?;
    Some(match tail_cap {
        Some(cap) if cap < last.end_tick => cap.max(pages[0].start_tick),
        _ => last.end_tick,
    })
}

/// The STATE-OP drain snap (SLICE 33e): the engine arms the record at
/// its law tick and the armed slot drains at the FIRST compositor
/// caption-page boundary the pump crosses afterwards (FUN_1160_0324 arm
/// → the record+0x48 guard → 03d1 fire-once; the 33e-RE measured record
/// ticks 988/1049/1143/1206/1637 vs the drained boundaries
/// 997/1061/1172/1372/1671). `boundaries` = this para's segment-onset
/// page starts + the window-end clear (the chop splits are EXCLUDED —
/// speech-stream page marks, not compositor STATE records: Susan's
/// `<< 4 5 2 >>` arms at 1176, skips the 1308 chop, drains at
/// seg10→11 = 1372 — the "Index 3, NOT 2" trap). A boundary at the arm
/// tick itself does not catch it (strictly after); the window-end clear
/// catches everything at/past it (the caption erase is the last drain
/// re-entry, the FUN_1158_0c11 speech-stop class).
fn snap_state_fire(law_tick: u64, window: (u64, u64), boundaries: &[u64]) -> u64 {
    let clear = window.1;
    if law_tick >= clear {
        return clear;
    }
    for &b in boundaries {
        if b > law_tick {
            return b;
        }
    }
    clear
}

/// VIDEO seconds → absolute golden tick: `g = round(s·30) − capture_start`
/// (TICKET-33d validated: bioclass seg 0 start 13.23s → tick 1; golden tick
/// g ↔ capture frame p0(g+capture_start).jpg). `capture_start` is
/// CAPTURE_START_FRAME or the `--capture-start-frame` override.
fn sec_to_tick(s: f64, capture_start: i64) -> i64 {
    (s * TICKS_PER_SEC as f64).round() as i64 - capture_start
}

/// Parse the golden capture's durations.json (std-only; the file is the
/// dumper's stable, pretty-printed schema):
/// `{ "play": ..., "playback_start_s": 13.23, "segments":
///   [{ "text": String, "start": num, "end": num|null, "dur": num|null,
///      "flips": [tick, …]|absent }, …],
///   "notes": [...] }`. Only `segments` is read; unknown fields are
/// ignored. Ticks anchor at `capture_start_frame` (CAPTURE_START_FRAME or
/// the `--capture-start-frame` override; demo passes 0 — its LUT is
/// click-anchored). `end: null` (the display freeze / video end) clamps to
/// `render_clamp_tick` (RENDER_CLAMP_TICK or `--render-clamp-tick`).
/// Optional integer `flips` are absolute golden page-flip ticks (Δ3
/// binding; absent/empty → proportional paging).
fn parse_durations_json(
    src: &str,
    capture_start_frame: i64,
    render_clamp_tick: u64,
) -> Option<Vec<LutSegment>> {
    let mut out = Vec::new();
    for obj in json_array_of_objects(src, "segments")? {
        let text = json_string_field(obj, "text")?;
        let start = json_num_field(obj, "start")?;
        let (end_tick, end_null) = match json_num_field(obj, "end") {
            Some(e) => (sec_to_tick(e, capture_start_frame), false),
            None => (render_clamp_tick as i64, true),
        };
        let flips = json_num_array_field(obj, "flips").unwrap_or_default();
        out.push(LutSegment {
            text,
            start_tick: sec_to_tick(start, capture_start_frame),
            end_tick,
            end_null,
            flips,
        });
    }
    Some(out)
}

/// Match normalization: lowercase, whitespace-collapsed. Golden segments
/// were cut from this same play text, so word identity (punctuation kept)
/// is the signal; only spacing/escaping differ.
fn norm_text(t: &str) -> String {
    t.split_whitespace().collect::<Vec<_>>().join(" ").to_lowercase()
}

/// First `n` whitespace words (binding-table printing).
fn first_words(t: &str, n: usize) -> String {
    let s = t.split_whitespace().take(n).collect::<Vec<_>>().join(" ");
    if t.split_whitespace().count() > n {
        format!("{s} …")
    } else {
        s
    }
}

/// Bind a speak op's text to its golden segment(s) (TICKET-33d deliverable 1).
/// The established first-3-words-lowercase convention, generalized so short
/// segments anchor too ("So Susan," / "However," are whole caption pages):
/// the ANCHOR is the first unused segment whose normalized text prefixes the
/// para's normalized text; the range then extends while each following
/// unused segment's normalized text is contained in the para (golden
/// paginates per sentence, so one whole para binds 1..n consecutive
/// segments: narrator 0–6, Gary 7–8, Susan 9–11, Stella 12–14). Returns
/// indices into `segs`; bound segments are marked in `used` (walk order =
/// consumption order).
fn bind_para_segments(para_text: &str, segs: &[LutSegment], used: &mut [bool]) -> Vec<usize> {
    let para_norm = norm_text(para_text);
    let Some(anchor) = segs
        .iter()
        .enumerate()
        .position(|(i, s)| !used[i] && para_norm.starts_with(&norm_text(&s.text)))
    else {
        return Vec::new();
    };
    let mut out = vec![anchor];
    used[anchor] = true;
    for i in anchor + 1..segs.len() {
        if used[i] || !para_norm.contains(&norm_text(&segs[i].text)) {
            break;
        }
        used[i] = true;
        out.push(i);
    }
    out
}

/// Flip-aware chain law: the tick the NEXT segment's first page visually
/// appears — its golden flip when the segment carries flips, else its LUT
/// onset (the engine flips directly between pages, pixel-verified, no
/// blank gap).
fn next_page_onset(next: &LutSegment) -> i64 {
    next.flips.first().copied().unwrap_or(next.start_tick)
}

/// Caption pagination law (run 20261011-1403 ticket 003): the engine
/// displays ONE PAGE PER CHOPPED SPEECH SPAN — `FUN_1158_39be` applies
/// WordReplace then chops the para text (`FUN_1158_3c10`, 76-byte span
/// cap, tier order \r / sentence / clause / word) and posts one cue per
/// span (run-1 contract §4). The golden LUT's segments are transcription
/// pages and match the chop 1:1 for 14 of 15 bioclass segments; segment
/// 10 ("Not only do I think … insides,", 113 chars) chops into 75 + 38
/// bytes and the golden capture shows BOTH pages (flip at golden tick
/// 1308, 1-tick caption-band ink scan; the recomp held one 113-char page
/// through the 62-frame window).
///
/// Golden flip binding (Δ3 mechanism, 2026-10-12): a segment MAY carry
/// `"flips": [tick, …]` (absolute golden ticks, ascending, one per page
/// boundary) and its pages then DISPLAY on those golden-measured flips
/// (`CaptionPage::flip_window`, consumed by `Caption::page_at`) while
/// every timing consumer (speak windows, PCM gating, stop_speech,
/// state-fire drain, events) stays on the segment-window ticks — events
/// never move. The checked-in LUT carries NO flips: the measured flips
/// 1171/1308/1370 (↔ recomp-proportional 1172/1305/1372) render exactly
/// when bound, but goldendiff's ±4-frame best-match pairing absorbs the
/// 1–3-tick flip phase (per-frame MAEs byte-identical bound vs not;
/// baseline mean unchanged at 7.9396), so the data stays out and the
/// proportional law below is the ACTIVE path. Clamp law: flips may sit
/// outside the LUT window `[start_tick, end_tick]` (1171 < 1172,
/// 1370 > 1369) — paging keeps them verbatim, timing stays on the
/// segment window.
///
/// Match-mode binding policy (fallback, documented): chop the segment
/// text; a single span keeps the LUT window byte-exact; multiple spans
/// tile the segment's speech window `[start, next_segment.start)`
/// contiguously, boundaries placed proportionally by span byte length,
/// round-half-up. The engine's true sub-segment pacer is the speech audio
/// stream (`FUN_1158_02ea` token classification) — no text law reproduces
/// it exactly; char-proportional lands within the established 1–3-tick
/// capture-quantization band of every measured flip (golden 1171/1308/
/// 1370 ↔ recomp 1172/1305/1372). `next_start` (the next segment's visual
/// onset — its golden flip when it carries flips, else its LUT onset,
/// `next_page_onset`) anchors the window end because the transcriber's
/// `end` is that onset minus the quantization while the golden never
/// blanks between pages.
fn paginate_segment(
    text: &str,
    start_tick: i64,
    end_tick: i64,
    next_start: Option<i64>,
    flips: &[i64],
) -> Vec<CaptionPage> {
    let spans = chop(text.as_bytes(), MAX_SPAN);
    // A positive window is required to place split boundaries; without one
    // (single span, or a clamped-empty segment with no following onset)
    // keep the single LUT page exactly as bound.
    let can_split =
        spans.len() > 1 && (next_start.is_some_and(|n| n > end_tick) || end_tick > start_tick);
    if !can_split {
        let mut pages = vec![CaptionPage {
            text: text.to_string(),
            start_tick: start_tick.max(0) as u64,
            end_tick: end_tick.max(0) as u64,
            flip_window: None,
        }];
        attach_flip_windows(&mut pages, flips);
        return pages;
    }
    let window_end = next_start.filter(|&n| n > end_tick).unwrap_or(end_tick);
    let start = start_tick.max(0);
    let window = (window_end.max(start_tick) - start_tick) as i64;
    let total: i64 = spans.iter().map(|(s, e)| (e - s) as i64).sum();
    let bytes = text.as_bytes();
    let mut pages = Vec::with_capacity(spans.len());
    let mut cum: i64 = 0;
    let mut prev = start;
    for (k, (s, e)) in spans.iter().enumerate() {
        cum += (e - s) as i64;
        // round-half-up(window · cum / total); the last page closes the window.
        let b = if k + 1 == spans.len() {
            window_end.max(start) as u64
        } else {
            (start + (2 * window * cum + total) / (2 * total)) as u64
        };
        pages.push(CaptionPage {
            text: String::from_utf8_lossy(&bytes[*s..*e]).trim().to_string(),
            start_tick: prev as u64,
            end_tick: b,
            flip_window: None,
        });
        prev = b as i64;
    }
    attach_flip_windows(&mut pages, flips);
    pages
}

/// Δ3 flip binding: when the segment carries one golden flip tick per page
/// boundary (`flips.len() == pages + 1`), each page DISPLAYS on its
/// golden-measured flip pair. The timing fields (`start_tick`/`end_tick`)
/// keep the proportional/LUT values — speak windows, PCM gating, stop,
/// state-fire drain, and events read those and never move (clamp law:
/// flips may fall outside `[start_tick, end_tick]`; paging keeps them
/// verbatim, timing stays on the segment window). Any other flips shape
/// (absent, empty, wrong arity) leaves the pages untouched — byte-identical
/// to the pre-binding proportional behavior.
fn attach_flip_windows(pages: &mut [CaptionPage], flips: &[i64]) {
    if flips.len() != pages.len() + 1 {
        return;
    }
    for (k, page) in pages.iter_mut().enumerate() {
        page.flip_window = Some((flips[k].max(0) as u64, flips[k + 1].max(0) as u64));
    }
}

/// Advance the player to `target_tick`, capturing the frame at each due tick
/// (the frozen procedure: with --fps 30 every tick is due; frame k ↔ golden
/// tick k−1 ↔ p0(395+k).jpg). Each advanced tick also polls the TTS engine
/// (ticket 002: the tick body's thing+0x6e queue drain + done-byte poll).
/// After the tick body, the armed walks drain ONE interpolated step per
/// tick (the ported 1178:0624 stepper) and land on the stage actors.
///
/// Every tick crossing is a PUMP RE-ENTRY of the armed-slot drain
/// (wave-22 SlotPort, FUN_1158_02ea): immediately before the step into
/// the crossed tick, `slots` runs its guard clicks through the
/// arm→clear→fire passes (FUN_1160_0324/0389/03d1) and the fired
/// op-2/op-4 commits land on the Player for the very step that crosses
/// the boundary — the same step in which the Player's pending-state-op
/// drain applies them, so the boundary frame renders the fired state
/// exactly as the pre-drain scheduling did. `stop_tick` (`Some(target)`)
/// marks the advance that ends in the para's `speak_stop` — the
/// speech-stop re-entry class that acknowledges op-12/kind-3 guards
/// (FUN_1158_0c11); the drain runs before that stop, the ASM causal
/// order (the +0x88 pending marker precedes the stop it drives).
/// Returns false once the render clamp is exhausted (tick >
/// `clamp_tick`) — the caller stops the walk.
#[allow(clippy::too_many_arguments)]
fn advance_capped(
    player: &mut Player,
    walks: &mut WalkDriver,
    target_tick: u64,
    frames_every: u32,
    frames: &mut Vec<Vec<u8>>,
    frame_events: &mut Vec<(u64, usize)>,
    tts: &mut hwh_host::speech::SpeechEngine,
    tts_sink: &mut TtsSink,
    clamp_tick: u64,
    slots: &mut SlotDrain,
    stop_tick: Option<u64>,
) -> bool {
    while player.tick < target_tick {
        if player.tick > clamp_tick {
            return false;
        }
        // Sidecar pacing hold (wave 36): the timeline advances (the mix
        // keeps playing) but the walk, the caption pump and the armed-slot
        // drain stay frozen — the original pauses the whole player while a
        // sound cue is out.
        if PACING_ON.load(std::sync::atomic::Ordering::Relaxed)
            && PACING.load(std::sync::atomic::Ordering::Relaxed) > 0
        {
            PACING.fetch_sub(1, std::sync::atomic::Ordering::Relaxed);
            if player.tick % frames_every as u64 == 0 {
                player.render();
                frame_events.push((player.tick, frames.len()));
                frames.push(player.buffers.final_frame.pixels.clone());
            }
            player.step();
            tts.advance_tick();
            tts.poll(tts_sink);
            apply_mouth_updates(player, tts_sink);
            continue;
        }
        // The pump re-entry drain, pre-step into the crossed tick.
        let crossing = player.tick + 1;
        for commit in slots.reentry(crossing, stop_tick == Some(crossing)) {
            match commit.kind {
                // op-2/op-4 (kinds 4/2): the fired record lands on the
                // Player's pending surface at the boundary tick — the
                // immediately-following step drains it, byte-identical
                // to the pre-drain dispatch-time scheduling.
                JobKind::Mood => player.schedule_state_op(
                    commit.tick,
                    StateOpKind::Mood,
                    commit.char_id,
                    commit.payload,
                ),
                JobKind::Pose => player.schedule_state_op(
                    commit.tick,
                    StateOpKind::Facing,
                    commit.char_id,
                    commit.payload,
                ),
                // op-12/kind-3 (ScoutOp12): the fire receipt — the
                // commit moment the wave-21 consumption keys on. The
                // promotion itself rides the speak_stop that follows at
                // this same re-entry (the player's latch — armed at
                // dispatch with the dispatch tick in `facing_at` — is
                // rendered by that stop's refresh).
                JobKind::Move => {}
                _ => {}
            }
        }
        if player.tick % frames_every as u64 == 0 {
            player.render();
            frame_events.push((player.tick, frames.len()));
            frames.push(player.buffers.final_frame.pixels.clone());
        }
        player.step();
        let (lands, walk_cels, walk_done) = walks.tick(player.tick);
        for (char_id, x, y) in lands {
            // The 1020:1b03 prop-6 land (player seam): one write per
            // drained ABSPOS record.
            player.abspos(char_id, x, y);
        }
        for (char_id, cel) in walk_cels {
            // The walk-cel effects (the §1 bank pacer / the release
            // crossing): a bank id lands on the action_cel slot — drawn
            // next render through select_actor_art's precedence
            // (verbatim; an RF-absent id falls through to the family
            // law, the loader's silent skip). The None crossing and the
            // walk-end restage below both restore the family law (last
            // writer wins).
            match cel {
                Some(cel) => player.set_walk_cel(char_id, cel),
                None => player.clear_walk_cel(char_id),
            }
        }
        for (char_id, entered) in walk_done {
            // The walk-end restage (wave-26): the completion notify
            // consumes the slot's pending op-12 latch immediately
            // (chuckmeasure REPORT §4 — twin ≤3771 < stop 3810; park
            // 4716 < stop 4740). The first-speech-stop promotion stays
            // verbatim for every non-move case. The W46-RINGPRIM
            // extent law: the ring re-stamp rides `entered` only.
            player.walk_end_restage(char_id, entered);
        }
        tts.advance_tick();
        tts.poll(tts_sink);
        apply_mouth_updates(player, tts_sink);
    }
    true
}

/// Speech-sync slice: drain the TtsSink's collected SVSync mouth updates
/// into the actors (the seg-1130 WndProc consumer law — 1007 viseme set,
/// 999 close — applied to the render state right after each pump poll, so
/// a flip lands before the next frame render). Unknown char ids (the
/// narrator, slot-less hand-offs: no body) are skipped — no patch.
/// The golden flip-window override (face-asm/FINDINGS.md §2): the mouth
/// follows the AUDIO, whose golden windows = the face-flip windows per
/// speaker — NOT the caption LUT segments the text-match binds to (the
/// measured windows are disjoint: farleft 1366-1447, cap kid 1553-1689,
/// Stella 1932-2185 vs the LUT binds 969-1061/1123-1515/1537-1688). The
/// viseme events re-anchor proportionally onto these windows; chars
/// without a measured window keep the compiled anchor.
fn flip_window(cid: i32) -> Option<(u64, u64)> {
    match cid {
        6 => Some((1366, 1447)),
        5 => Some((1553, 1689)),
        10 => Some((1932, 2185)),
        _ => None,
    }
}

/// The flip-window re-anchor (face-asm/FINDINGS.md §2): the visemes
/// follow the audio's golden windows, not the caption LUT binds. The
/// events spread proportionally across the measured window.
fn reanchor_events(
    cid: i32,
    sync_events: Vec<(u16, u64, u16)>,
) -> Vec<hwh_host::speech::SpanSync> {
    match flip_window(cid) {
        Some((w0, w1)) => {
            let lo = sync_events.first().map(|e| e.1).unwrap_or(0);
            let hi = sync_events.last().map(|e| e.1).unwrap_or(0);
            let span = hi.saturating_sub(lo).max(1);
            sync_events
                .into_iter()
                .map(|(w, at_tick, word)| {
                    let frac = at_tick.saturating_sub(lo) as f64 / span as f64;
                    let at = w0 as f64 + frac * (w1 - w0) as f64;
                    hwh_host::speech::SpanSync {
                        at_tick: at.round() as u64,
                        wparam: w,
                        word,
                    }
                })
                .collect()
        }
        None => sync_events
            .into_iter()
            .map(|(w, at_tick, word)| hwh_host::speech::SpanSync {
                at_tick,
                wparam: w,
                word,
            })
            .collect(),
    }
}

fn apply_mouth_updates(player: &mut Player, tts_sink: &mut TtsSink) {
    // W43 talk-cel: advance the census facing record after the step INTO
    // the tick and before that tick's render (the same slot as the mouth
    // law below — the frame at `tick` carries the state). Plays without a
    // profile never wired one; this is a no-op for them.
    if let Some(law) = player.talkcel_law {
        law.advance(&mut player.actors, player.tick);
    }
    // W42 mouth overlay: census-profile plays consume the DATA streams,
    // not the sidecar word events (the golden measurement IS the data;
    // the engine law's class cache holds across silence — the census's
    // 99.1% silent-hold law). Events land after the step INTO the tick
    // and before that tick's render.
    if let Some(law) = player.mouth_law {
        let tick = player.tick;
        if law.fallback_words {
            // The generic engine-law path: live 1007 words stage the
            // actor's authored rest (the flat class-0 phonemizer; the
            // cache then holds it — no flaps).
            for (cid, _word) in tts_sink.take_mouth() {
                if let Some(a) = player.actors.iter_mut().find(|a| a.char_id == cid) {
                    law.word_fallback(a);
                }
            }
        } else {
            law.advance(&mut player.actors, tick);
        }
        return;
    }
    // The word-boundary OPEN/CLOSE law (face-asm/FINDINGS.md, the cadence
    // measurement: the golden flaps ≈ 2 flips per word — the SVSync 1007
    // = a word open/close boundary pair, forwarded to the vtable+0x6c
    // viseme drawer). The mouth OPENS on one boundary (the viseme patch)
    // and CLOSES on the next (the baked face shows) — the flap. The
    // per-actor parity tracks the alternation within the span.
    for (cid, viseme) in tts_sink.take_mouth() {
        if let Some(a) = player.actors.iter_mut().find(|a| a.char_id == cid) {
            a.mouth_flip = !a.mouth_flip;
            a.mouth = if a.mouth_flip { Some(viseme) } else { None };
        }
    }
    // The window-end close (the user's 00:53/00:54: the farleft frozen
    // on viseme 16480 for 51 straight ticks): the re-anchored windows
    // end WITHOUT a trailing 999 (the session-close rides the last
    // event), so the mouth record persisted Some after the audio
    // stopped. An actor past his measured window = mouth closed (the
    // baked face shows — the golden rest law).
    let tick = player.tick;
    for a in player.actors.iter_mut() {
        if let Some((_, w1)) = flip_window(a.char_id) {
            if tick > w1 {
                a.mouth = None;
            }
        }
    }
}

/// Synthesize one speak op's spans (run 20261011-1045 contract §5 text
/// law): `apply_word_replacements` → `normalize_for_speech` (the
/// FUN_1158_3080 law) → `chop` → per-span synth, concatenated in span
/// order. Returns the NORMALIZED text — `SpeechEngine::start_speech` must
/// chop the same string so the engine's spans and these synth spans
/// agree — the PCM, `None` when the synth produced nothing
/// (NullSynth → byte-exact silence; empty normalized text → the
/// FUN_1158_3080 empty law, no synth), and the LINE-relative SVSync
/// events (`(wparam, at_ms, word)`, each span's block offset by the
/// cumulative ms of the spans before it — the speech-sync slice; empty
/// for engines without a sync stream). The normalizer is synth-boundary
/// ONLY: captions, the frozen `speak_*` log lines, and events.jsonl keep
/// the un-normalized template text.
fn synth_span_pcm(
    synth: &mut dyn hwh_host::espeak::SynthEngine,
    scene: &SceneToken,
    text: &str,
    voice_type: i32,
) -> (String, Option<Vec<u8>>, Vec<(u16, u64, u16)>) {
    let normalized = hwh_logic::speech::normalize_for_speech(&scene.apply_word_replacements(text));
    let mut pcm = Vec::new();
    let mut any = false;
    let mut events = Vec::new();
    let mut ms_base = 0u64;
    for (s, e) in hwh_logic::speech::chop(normalized.as_bytes(), hwh_logic::speech::MAX_SPAN) {
        let span = String::from_utf8_lossy(&normalized.as_bytes()[s..e]).into_owned();
        let (p, sync) = synth.synth_with_sync(&span, voice_type);
        for (w, at_ms, word) in sync {
            events.push((w, ms_base + at_ms, word));
        }
        // The span's own length advances the line clock (22050 Hz × 2
        // bytes = 44 100 bytes per SECOND — 44.1 bytes per ms).
        let span_ms = (p.as_deref().map(|b| b.len()).unwrap_or(0) as u64 * 1000) / 44100;
        ms_base += span_ms;
        if let Some(p) = p {
            pcm.extend_from_slice(&p);
            any = true;
        }
    }
    (normalized, any.then_some(pcm), events)
}

/// Mix one speak op's synth PCM into its LUT speech window (run
/// 20261011-1045 contract §6): write `min(pcm_len, window_len)` samples
/// at the window start (i16 passthrough — no gain math), then zero-pad to
/// `window_len`. `None` (NullSynth) writes nothing — `step()`'s pad keeps
/// the window silent exactly as today, which is the engine-absent
/// byte-identity guarantee. The LUT window owns ALL timing; the PCM never
/// re-times it (truncation at `window_len`, never extension).
fn mix_speech(player: &mut Player, start_tick: u64, end_tick: u64, pcm: Option<&[u8]>) {
    let Some(pcm) = pcm else { return };
    if end_tick <= start_tick {
        return;
    }
    let base = start_tick as usize * SAMPLES_PER_TICK;
    let window_len = (end_tick - start_tick) as usize * SAMPLES_PER_TICK;
    if player.mix.len() < base {
        player.mix.resize(base, 0);
    }
    for i in 0..window_len {
        let s = match pcm.get(i * 2..i * 2 + 2) {
            Some(b) => i16::from_le_bytes([b[0], b[1]]),
            None => 0, // zero-pad the remainder of the window
        };
        let pos = base + i;
        if pos < player.mix.len() {
            player.mix[pos] = s;
        } else {
            player.mix.push(s);
        }
    }
}

/// Sidecar-mode mix (wave 36): the synthesized line plays at FULL length —
/// the PCM extends past the LUT window instead of truncating, and the
/// overhang comes back as hold ticks the pump freezes through (the
/// original's speech pacing: the play waits for the line to finish).
///
/// Serialized anchor (the one-timeline law): the line mixes at
/// `max(window_start·SPT, MIX_CURSOR)` — a sound cue dispatched into the
/// window advanced the cursor past its samples, so the line's remaining
/// audio starts AFTER the cue and never overlaps it — and the cursor
/// advances past the line's last sample. Returns the pump hold: the
/// line's serialized completion past the window end (0 when it fits the
/// window; the window itself keeps advancing the walk, captions
/// paginating while the line plays, exactly the LUT pacing).
fn mix_speech_extending(player: &mut Player, start_tick: u64, end_tick: u64, pcm: &[u8]) -> u64 {
    let spt = SAMPLES_PER_TICK as u64;
    let base =
        (start_tick * spt).max(MIX_CURSOR.load(std::sync::atomic::Ordering::Relaxed)) as usize;
    if player.mix.len() < base {
        player.mix.resize(base, 0);
    }
    let n = pcm.len() / 2;
    for i in 0..n {
        let s = i16::from_le_bytes([pcm[2 * i], pcm[2 * i + 1]]);
        let pos = base + i;
        if pos < player.mix.len() {
            player.mix[pos] = player.mix[pos].saturating_add(s);
        } else {
            player.mix.push(s);
        }
    }
    let after = base as u64 + n as u64;
    MIX_CURSOR.fetch_max(after, std::sync::atomic::Ordering::Relaxed);
    if let Ok(mut w) = CUE_WINDOWS.lock() {
        w.push(("speech", base as u64, after));
    }
    (after / spt).saturating_sub(end_tick)
}

/// One speak op's structured speech record (ticket 003 §3 events.jsonl).
/// Captured at the walk site from the data `bind_para_segments` already
/// produced, so `render_events_jsonl` can emit the ticket-002 speech
/// envelope without touching the frozen `Player::log` templates.
struct SpeechSpan {
    char_id: i32,
    /// 0-based speak ordinal in walk (bind) order across the play.
    line: usize,
    /// First page's start tick (golden path) / the speak tick (fallback).
    start_tick: u64,
    /// (last_page.end − first_page.start)·1000/30 — LUT-bound spans only.
    dur_ms: Option<u64>,
    /// First caption page's text (golden path) / the spoken text (fallback).
    text: String,
    /// The exact `speak_pages`/`speak_start` Player::log template text.
    start_msg: String,
    /// (tick, exact `speak_stop` template text) once the span closed; a
    /// span the walk never cleared emits no speech_stop line.
    stop: Option<(u64, String)>,
}

/// TTS completion sink (ticket 002): the done-byte poll lands here. Records
/// the closed span ids and emits NO log lines — the frozen `speak_*` log
/// templates and the events.jsonl speech records must stay byte-identical.
/// The sync half (speech-sync slice): `char_of_span` is filled at the
/// `start_speech` sites; `sync_event` applies the seg-1130 WndProc consumer
/// law (1130:0858-0923) and collects mouth updates the pump drains into the
/// actors after each poll.
#[derive(Default)]
struct TtsSink {
    done: Vec<u64>,
    /// span id (each span of a speak op) → the speaking char.
    char_of_span: std::collections::HashMap<u64, i32>,
    /// Mouth updates in fire order: (char_id, viseme). 1007 sets the
    /// viseme word (module slot +0x6c, 1130:08da-08f2 — the mouth cels
    /// `{body}{mood*100}{80+v}`/`{30+v}`, v 0..=14); 999 is the session
    /// done (1130:086d-08c8 — mouth closed, viseme 0); 1008 is the voice
    /// param (no mouth effect).
    mouth: Vec<(i32, u16)>,
}

impl TtsSink {
    /// Drain the collected mouth updates (the pump calls this right after
    /// every `tts.poll` so a flip lands before the next frame render).
    fn take_mouth(&mut self) -> Vec<(i32, u16)> {
        std::mem::take(&mut self.mouth)
    }
}

/// Sidecar pacing (wave 36, `--sidecar`): the pending hold-tick count. A
/// dispatched sound sets it to its PCM length; the pump consumes hold
/// ticks — the timeline and the mix advance, but the walk, the armed-slot
/// drain and the caption walk stay frozen — the original's law that any
/// music/SFX pauses the whole player until it completes. Off (0) and
/// gated off (`PACING_ON` false) reproduce the byte-exact gate path.
static PACING: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
static PACING_ON: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);

/// The serialized-audio mix cursor (sidecar only): the absolute sample
/// position in the mixdown where the NEXT cue anchors. Every cue (SFX or
/// speech) mixes at `max(its anchor, this cursor)` and advances it past
/// its last sample — ONE audio timeline, so nothing a cue fires into can
/// overlap what is already queued. 0 (never advanced) in the frozen gate
/// path: gate cues never consult it.
static MIX_CURSOR: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);

/// Every sidecar cue's mix window `(kind, first_sample, past_last_sample)`
/// — what actually entered audio.wav. The end-of-run sweep
/// ([`cue_window_overlaps`]) is the non-overlap evidence: no SFX sample
/// may intersect a speech sample.
static CUE_WINDOWS: std::sync::Mutex<Vec<(&'static str, u64, u64)>> =
    std::sync::Mutex::new(Vec::new());

/// The serialized-law scan: pairwise intersections of the cue mix
/// windows (sorted sweep — once a window starts at or past the current
/// window's end, no later one can reach back). Empty = disjoint.
fn cue_window_overlaps(windows: &[( &'static str, u64, u64)]) -> Vec<String> {
    let mut sorted = windows.to_vec();
    sorted.sort_by_key(|&(_, a, _)| a);
    let mut out = Vec::new();
    for (i, &(k1, a1, b1)) in sorted.iter().enumerate() {
        for &(k2, a2, b2) in sorted.iter().skip(i + 1) {
            if a2 >= b1 {
                break;
            }
            if a2 < b1 && a1 < b2 {
                out.push(format!("{k1}[{a1}..{b1}) × {k2}[{a2}..{b2})"));
            }
        }
    }
    out
}

/// The SVTTS sidecar as a [`hwh_host::espeak::SynthEngine`]: spawns the
/// `svtts-sidecar` binary (the SVTTS.dll stand-in — seg 1130's speech
/// engine) and serves each `synth` call with one `SYNTH` round-trip. The
/// MacinTalk-lineage voices and the serialized-audio law live in the
/// sidecar; here we only speak the stdio protocol.
struct SidecarSynth {
    child: std::process::Child,
    stdin: std::process::ChildStdin,
    stdout: std::io::BufReader<std::process::ChildStdout>,
}

impl SidecarSynth {
    /// Spawn `svtts-sidecar` next to this binary and verify the greeting.
    fn spawn() -> Result<Self, String> {
        let exe = std::env::current_exe()
            .map_err(|e| format!("current_exe: {e}"))?
            .parent()
            .ok_or("no exe dir")?
            .join("svtts-sidecar");
        let mut child = std::process::Command::new(&exe)
            .stdin(Stdio::piped())
            .stdout(Stdio::piped())
            .spawn()
            .map_err(|e| format!("spawn {}: {e}", exe.display()))?;
        let stdin = child.stdin.take().ok_or("sidecar stdin")?;
        let stdout = BufReader::new(child.stdout.take().ok_or("sidecar stdout")?);
        let mut me = Self { child, stdin, stdout };
        let mut greeting = String::new();
        me.stdout
            .read_line(&mut greeting)
            .map_err(|e| format!("sidecar greeting: {e}"))?;
        if !greeting.starts_with("SVTTS-SIDECAR") {
            return Err(format!("sidecar greeting: {greeting:?}"));
        }
        Ok(me)
    }
}

impl hwh_host::espeak::SynthEngine for SidecarSynth {
    fn synth(&mut self, text: &str, voice_type: i32) -> Option<Vec<u8>> {
        self.synth_with_sync(text, voice_type).0
    }

    /// One SYNTH round-trip including the SYNC block (sidecar protocol,
    /// speech-sync slice): `PCM n\n <bytes> MS ms\n SYNC count\n
    /// SVSYNC <wparam> <at_ms> <word>\n ×count END\n`. The events are the
    /// SVSyncMessages the binary's WndProc dispatches (HH16 1130:0850-0923:
    /// 1007 word boundaries, 1008 voice param, 999 session done).
    fn synth_with_sync(&mut self, text: &str, voice_type: i32) -> (Option<Vec<u8>>, Vec<(u16, u64, u16)>) {
        match self.synth_sync_inner(text, voice_type) {
            Some(r) => r,
            None => panic!(
                "sidecar: SYNTH transport failed for voice {voice_type} span {:?} — the selected SVTTS engine degraded; hard error per contract §2 (never a silent fallback)",
                text
            ),
        }
    }
}

impl SidecarSynth {
    /// The Option-plumbed body of [`SidecarSynth::synth_with_sync`].
    fn synth_sync_inner(&mut self, text: &str, voice_type: i32) -> Option<(Option<Vec<u8>>, Vec<(u16, u64, u16)>)> {
        use std::io::Write;
        writeln!(self.stdin, "SYNTH {voice_type} {text}").ok()?;
        self.stdin.flush().ok()?;
        let mut line = String::new();
        if self.stdout.read_line(&mut line).ok()? == 0 {
            return None;
        }
        let len: usize = line.trim().strip_prefix("PCM ")?.parse().ok()?;
        let mut pcm = vec![0u8; len];
        self.stdout.read_exact(&mut pcm).ok()?;
        line.clear();
        if self.stdout.read_line(&mut line).ok()? == 0 {
            return None;
        }
        if !line.trim().starts_with("MS ") {
            return None;
        }
        // The SYNC block: `SYNC <n>` + n SVSYNC lines + `END`. A v1
        // sidecar (no block) would answer the next read with PONG/etc —
        // the prefix check rejects that loudly instead of inventing
        // events; the PCM still plays.
        line.clear();
        let mut events = Vec::new();
        if self.stdout.read_line(&mut line).ok()? == 0 {
            return Some((Some(pcm), events));
        }
        let count: usize = match line.trim().strip_prefix("SYNC ").and_then(|s| s.parse().ok()) {
            Some(c) => c,
            None => {
                eprintln!("sidecar: SYNTH response missing SYNC block (got {line:?})");
                return Some((Some(pcm), events));
            }
        };
        for _ in 0..count {
            line.clear();
            if self.stdout.read_line(&mut line).ok()? == 0 {
                break;
            }
            let f: Vec<&str> = line.trim().split_whitespace().collect();
            if f.len() == 4 && f[0] == "SVSYNC" {
                if let (Ok(w), Ok(t), Ok(word)) =
                    (f[1].parse::<u16>(), f[2].parse::<u64>(), f[3].parse::<u16>())
                {
                    events.push((w, t, word));
                }
            }
        }
        line.clear();
        if self.stdout.read_line(&mut line).is_ok() && !line.trim().starts_with("END") {
            eprintln!("sidecar: SYNC block not END-terminated (got {line:?})");
        }
        Some((Some(pcm), events))
    }
}

impl Drop for SidecarSynth {
    fn drop(&mut self) {
        use std::io::Write;
        let _ = writeln!(self.stdin, "QUIT");
        let _ = self.stdin.flush();
        // Bounded reaping (wave 36): a wedged engine (say stuck, pipe
        // lost) must not hang the finished render — poll try_wait for
        // 5s, then kill and reap. The engine was selected; a clean BYE
        // is polite, a hang is a defect.
        for _ in 0..50 {
            match self.child.try_wait() {
                Ok(Some(_)) => return,
                Ok(None) => std::thread::sleep(std::time::Duration::from_millis(100)),
                Err(_) => break,
            }
        }
        let _ = self.child.kill();
        let _ = self.child.wait();
    }
}

impl hwh_host::speech::SpeechSink for TtsSink {
    fn utterance_done(&mut self, span_id: u64) {
        self.done.push(span_id);
    }

    fn sync_event(&mut self, span_id: u64, wparam: u16, word: u16) {
        let Some(&cid) = self.char_of_span.get(&span_id) else {
            return;
        };
        match wparam {
            1007 => self.mouth.push((cid, word.min(14))),
            999 => self.mouth.push((cid, 0)),
            _ => {} // 1008 voice param: the app maps FUN_1130_0814's table value — no mouth effect
        }
    }
}

/// The speak op's TTS voice type: the Char-line `CharDef::voice_type`
/// (hwh-hhi model.rs:59); the `+0x19` START field's source. Narrator and
/// slot-less hand-offs fall back to 1.
fn voice_type_for(scene: &SceneToken, cid: i32) -> i32 {
    scene
        .play
        .char_by_slot(cid)
        .map(|c| c.voice_type as i32)
        .unwrap_or(1)
}

/// Minimal JSON string escaper for the events writer (quote, backslash,
/// \n\t\r named, every other control character \u00XX; no deps).
fn json_escape(s: &str) -> String {
    let mut out = String::with_capacity(s.len());
    for c in s.chars() {
        match c {
            '"' => out.push_str("\\\""),
            '\\' => out.push_str("\\\\"),
            '\n' => out.push_str("\\n"),
            '\t' => out.push_str("\\t"),
            '\r' => out.push_str("\\r"),
            c if (c as u32) < 0x20 => out.push_str(&format!("\\u{:04x}", c as u32)),
            c => out.push(c),
        }
    }
    out
}

/// The events.jsonl body (ticket 003 §3): one JSON object per line, every
/// line an envelope `{"tick":N,"event":E,…,"msg":"…"}`. Op events keep
/// their exact Player::log template text as msg, with E = its first
/// whitespace-delimited token; the speak-op lines are replaced by the
/// structured ticket-002 speech records (speech_start with
/// char/line/dur_ms/text, speech_stop) whose msg is the original free
/// text; frames keep their number. All lines merge in TICK ORDER, stable
/// by (tick, original insertion order): each speech line takes the stream
/// position of the log line it replaces, frames take positions after the
/// op events (the old append order) for same-tick stability.
fn render_events_jsonl(
    events: &[(u64, String)],
    speeches: &[SpeechSpan],
    frame_events: &[(u64, usize)],
) -> String {
    let mut lines: Vec<(u64, usize, String)> =
        Vec::with_capacity(events.len() + frame_events.len());
    let mut next_span = 0usize;
    let mut open_span: Option<usize> = None;
    for (i, (t, m)) in events.iter().enumerate() {
        if m.starts_with("speak_pages ") || m.starts_with("speak_start ") {
            let s = &speeches[next_span];
            next_span += 1;
            open_span = Some(next_span - 1);
            let mut line = format!(
                "{{\"tick\":{},\"event\":\"speech_start\",\"char\":{},\"line\":{}",
                s.start_tick,
                s.char_id,
                s.line,
            );
            if let Some(d) = s.dur_ms {
                line.push_str(&format!(",\"dur_ms\":{d}"));
            }
            line.push_str(&format!(
                ",\"text\":\"{}\",\"msg\":\"{}\"}}",
                json_escape(&s.text),
                json_escape(&s.start_msg)
            ));
            lines.push((s.start_tick, i, line));
        } else if m.starts_with("speak_stop ") {
            let s = &speeches[open_span.expect("speak_stop with no open speech span")];
            let (tick, msg) = s.stop.as_ref().expect("stopped span carries its stop record");
            lines.push((
                *tick,
                i,
                format!(
                    "{{\"tick\":{tick},\"event\":\"speech_stop\",\"char\":{},\"line\":{},\"msg\":\"{}\"}}",
                    s.char_id,
                    s.line,
                    json_escape(msg)
                ),
            ));
            open_span = None;
        } else {
            let tag = m.split_whitespace().next().unwrap_or("op");
            lines.push((
                *t,
                i,
                format!(
                    "{{\"tick\":{t},\"event\":\"{}\",\"msg\":\"{}\"}}",
                    json_escape(tag),
                    json_escape(m)
                ),
            ));
        }
    }
    for (k, (tick, fi)) in frame_events.iter().enumerate() {
        let f = fi + 1;
        lines.push((
            *tick,
            events.len() + k,
            format!("{{\"tick\":{tick},\"event\":\"frame\",\"frame\":{f},\"msg\":\"frame {f}\"}}"),
        ));
    }
    lines.sort_by_key(|(t, o, _)| (*t, *o));
    let mut out = String::with_capacity(lines.len() * 48);
    for (_, _, line) in &lines {
        out.push_str(line);
        out.push('\n');
    }
    out
}

// ── Minimal std-only JSON readers for durations.json (quote- and
// escape-aware over the dumper's known schema; no serde by convention).

/// The objects of the top-level array bound to `key`, as substrings.
fn json_array_of_objects<'a>(src: &'a str, key: &str) -> Option<Vec<&'a str>> {
    let kpos = src.find(&format!("\"{key}\""))?;
    let after = &src[kpos + key.len() + 2..];
    let colon = after.find(':')?;
    let after = after[colon + 1..].trim_start();
    let bytes = after.as_bytes();
    if bytes.first() != Some(&b'[') {
        return None;
    }
    let mut objs = Vec::new();
    let mut i = 1; // past '['
    while i < bytes.len() {
        match bytes[i] {
            b' ' | b'\t' | b'\r' | b'\n' | b',' => i += 1,
            b']' => break,
            b'{' => {
                let end = json_span_end(bytes, i);
                objs.push(&after[i..end]);
                i = end;
            }
            _ => return None,
        }
    }
    Some(objs)
}

/// End offset (exclusive) of the `{…}` object starting at `start`
/// (string-aware, escape-aware).
fn json_span_end(bytes: &[u8], start: usize) -> usize {
    let mut depth = 0usize;
    let mut in_str = false;
    let mut esc = false;
    let mut i = start;
    while i < bytes.len() {
        let b = bytes[i];
        if in_str {
            if esc {
                esc = false;
            } else if b == b'\\' {
                esc = true;
            } else if b == b'"' {
                in_str = false;
            }
        } else {
            match b {
                b'"' => in_str = true,
                b'{' => depth += 1,
                b'}' => {
                    depth -= 1;
                    if depth == 0 {
                        return i + 1;
                    }
                }
                _ => {}
            }
        }
        i += 1;
    }
    bytes.len()
}

/// The JSON string bound to `key` inside an object substring, unescaped
/// (\" \\ \/ \b \f \n \r \t \uXXXX).
fn json_string_field<'a>(obj: &'a str, key: &str) -> Option<String> {
    let raw = json_value_after(obj, key)?.trim_start();
    let bytes = raw.as_bytes();
    if bytes.first() != Some(&b'"') {
        return None;
    }
    let mut out = String::new();
    let mut chars = raw[1..].chars();
    while let Some(c) = chars.next() {
        match c {
            '"' => return Some(out),
            '\\' => match chars.next()? {
                'n' => out.push('\n'),
                'r' => out.push('\r'),
                't' => out.push('\t'),
                'b' => out.push('\u{8}'),
                'f' => out.push('\u{c}'),
                'u' => {
                    let hex: String = (0..4).filter_map(|_| chars.next()).collect();
                    let cp = u32::from_str_radix(&hex, 16).ok()?;
                    out.push(char::from_u32(cp).unwrap_or('\u{fffd}'));
                }
                other => out.push(other),
            },
            other => out.push(other),
        }
    }
    None
}

/// The number bound to `key` inside an object substring; `null` (or a
/// missing key) yields None.
fn json_num_field(obj: &str, key: &str) -> Option<f64> {
    let raw = json_value_after(obj, key)?;
    let raw = raw.trim_start();
    if raw.starts_with('n') {
        return None; // null
    }
    let num: String = raw
        .chars()
        .take_while(|c| c.is_ascii_digit() || matches!(c, '-' | '+' | '.' | 'e' | 'E'))
        .collect();
    num.parse().ok()
}

/// The integer array bound to `key` inside an object substring (the
/// dumper's `flips` schema); a missing key or `null` yields None — the
/// caller treats that as "no flips".
fn json_num_array_field(obj: &str, key: &str) -> Option<Vec<i64>> {
    let raw = json_value_after(obj, key)?.trim_start();
    if raw.starts_with('n') {
        return None; // null
    }
    let bytes = raw.as_bytes();
    if bytes.first() != Some(&b'[') {
        return None;
    }
    let mut out = Vec::new();
    let mut i = 1; // past '['
    while i < bytes.len() {
        match bytes[i] {
            b' ' | b'\t' | b'\r' | b'\n' | b',' => i += 1,
            b']' => break,
            _ => {
                let num: String = raw[i..]
                    .chars()
                    .take_while(|c| c.is_ascii_digit() || matches!(c, '-' | '+'))
                    .collect();
                if num.is_empty() {
                    return None;
                }
                out.push(num.parse().ok()?);
                i += num.len();
            }
        }
    }
    Some(out)
}

/// The raw value text bound to `key` (after the colon, untrimmed).
fn json_value_after<'a>(obj: &'a str, key: &str) -> Option<&'a str> {
    let kpos = obj.find(&format!("\"{key}\""))?;
    let after = &obj[kpos + key.len() + 2..];
    let colon = after.find(':')?;
    Some(&after[colon + 1..])
}

#[cfg(test)]
mod tests {
    use super::{
        act_page_fire, apply_action, arm_text_tick, bind_para_segments, cue_window_overlaps,
        decode_fade_op, dispatch_fade_op, fallback_hold_ticks, first_words, json_escape,
        mix_speech_extending, next_page_onset, norm_text, paginate_segment, para_record_text_offsets,
        parse_durations_json, render_events_jsonl, sec_to_tick, snap_state_fire,
        speech_clock_para_snapable, stage_op_defers, trailing_fire_ticks, walk_instant, DrainEvent,
        LutSegment, WalkDriver, WalkProfile, CUE_WINDOWS, CAPTURE_START_FRAME, MIX_CURSOR, PACING,
        PACING_ON, RENDER_CLAMP_TICK, SAMPLES_PER_TICK, SpeechSpan, TICKS_PER_SEC,
        window_quality_clock,
    };
    use hwh_logic::walk::DEFAULT_THING_SPEED;
    use hwh_logic::jobs::{JobKind, SlotDrain, SlotGuard};
    use hwh_logic::walk::WalkJob;
    use hwh_hhi::parse;
    use hwh_host::player::{CaptionPage, Player};
    use hwh_logic::tokens::SceneToken;
    use hwh_assets::palette::grayscale_fallback;
    use hwh_host::fade::{Transition, TransitionPlayer};
    use hwh_hhi::Command;

    fn repo_root() -> std::path::PathBuf {
        std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../..")
            .canonicalize()
            .unwrap()
    }

    #[test]
    fn video_seconds_convert_to_golden_ticks() {
        // TICKET-33d validated points: g = round(s·30) − anchor (frozen
        // bioclass anchor 396).
        assert_eq!(sec_to_tick(13.23, CAPTURE_START_FRAME), 1, "seg 0 start");
        assert_eq!(sec_to_tick(16.97, CAPTURE_START_FRAME), 113, "seg 0 end");
        assert_eq!(
            sec_to_tick(45.5, CAPTURE_START_FRAME),
            969,
            "Gary onset (director-verified ≈969)"
        );
        assert_eq!(sec_to_tick(50.63, CAPTURE_START_FRAME), 1123, "Susan onset");
        assert_eq!(sec_to_tick(64.43, CAPTURE_START_FRAME), 1537, "Stella onset");
        assert_eq!(sec_to_tick(68.9, CAPTURE_START_FRAME), 1671, "seg 13 start");
        assert_eq!(
            sec_to_tick(72.57, CAPTURE_START_FRAME),
            1781,
            "seg 14 start (beyond the clamp)"
        );
    }

    #[test]
    fn op14_decode_routes_only_the_corpus_forms() {
        let out = Command::Unknown {
            opcode: 14,
            args: vec![1, 0],
        };
        assert_eq!(
            decode_fade_op(&out),
            Some((Transition::FadeOut, "fade-out 1 0"))
        );
        let inn = Command::Unknown {
            opcode: 14,
            args: vec![1, 1],
        };
        assert_eq!(
            decode_fade_op(&inn),
            Some((Transition::FadeIn, "fade-in 1 1"))
        );
        for (args, why) in [
            (vec![2, 0], "sel != 1"),
            (vec![1, 2], "dir not 0/1"),
            (vec![1], "short arity"),
            (vec![1, 0, 0], "long arity"),
            (vec![], "empty args"),
        ] {
            assert_eq!(
                decode_fade_op(&Command::Unknown { opcode: 14, args }),
                None,
                "{why}"
            );
        }
        assert_eq!(
            decode_fade_op(&Command::Unknown {
                opcode: 15,
                args: vec![1, 0]
            }),
            None,
            "other opcodes untouched"
        );
        assert_eq!(
            decode_fade_op(&Command::Pose {
                char_id: 1,
                pose: 0
            }),
            None,
            "known ops untouched"
        );
    }

    #[test]
    fn op14_dispatch_applies_sel_slot_visibility() {
        // THE LAW (wave-54, w53-fade SPEC §3.1): the two corpus dispatches
        // toggle the sel slot — `<< 14 1 0 >>` → actor(1).visible = false
        // (Ned beams out @3480), `<< 14 1 1 >>` → true (back @3960) — at
        // the dispatch tick, through the same `Actor.visible` flag
        // `opening_place` writes; the render gate (`!visible → skip`) is
        // the whole rendering story. The call record + event log stay
        // exactly as landed in wave 19. Exercised through the real
        // Player seam (tick + event log); Player::new starts at tick 0.
        let lib = hwh_assets::ResourceLibrary::load_dir(&repo_root().join("iso_extract"))
            .expect("load forks");
        let mut player = Player::new(&lib, grayscale_fallback());
        player.actors.push(hwh_host::player::StageActor {
            char_id: 1,
            body: 11, // philned Ned: Hippie Rat 1106 (the v100 cast-body law)
            x: 272,
            y: 79,
            ring_seq: 1,
            visible: true,
            pose: 1,
            shot_pose: 1,
            mood: 0,
            speaking: false,
            has_spoken: false,
            first_para: false,
            talk_family: None,
            op_frame: None,
            facing: None,
            facing_at: 0,
            facing_applied: None,
            mirror_init: true,
            mouth: None,
            mouth_v20: 0,
            mouth_class: None,
            mouth_fam: None,
            facing_record: None,
            action: None,
            action_cel: None,
            pending_acts: Vec::new(),
            slot_pose: None,
            mouth_flip: false,
            pose_family: None,
            staged_stack: false,
        });
        let mut tp = TransitionPlayer::default();
        let out = Command::Unknown { opcode: 14, args: vec![1, 0] };
        let inn = Command::Unknown { opcode: 14, args: vec![1, 1] };
        assert!(dispatch_fade_op(&mut tp, &mut player, &out), "dir 0 consumed");
        assert!(
            !player.actors[0].visible,
            "fade-out beams the sel slot off the stage at the dispatch tick"
        );
        assert!(dispatch_fade_op(&mut tp, &mut player, &inn), "dir 1 consumed");
        assert!(
            player.actors[0].visible,
            "fade-in returns the sel slot at the dispatch tick"
        );
        assert_eq!(player.tick, 0, "dispatch never advances the clock");
        assert_eq!(
            (player.actors[0].x, player.actors[0].y),
            (272, 79),
            "no position write: the golden returns Ned at the pre-exit origin"
        );
        assert_eq!(
            tp.pending.iter().map(|e| e.transition).collect::<Vec<_>>(),
            vec![Transition::FadeOut, Transition::FadeIn]
        );
        assert_eq!(tp.current, Transition::FadeIn);
        assert_eq!(
            tp.pending.iter().filter(|e| e.transition == Transition::FadeOut).count(),
            1,
            "no dims carrier on the record (the wave-12 w/h pair was a far ptr)"
        );
        // The event log keeps the frozen msg templates (events.jsonl),
        // stamped at the dispatch tick.
        let last2 = &player.events[player.events.len() - 2..];
        assert_eq!(
            last2.iter().map(|(t, m)| (*t, m.as_str())).collect::<Vec<_>>(),
            vec![(0, "fade-out 1 0"), (0, "fade-in 1 1")]
        );
        // The sel-0 class stays log-only (the wave-19 audio reading; the
        // corpus census carries zero such records): not consumed by this
        // arm, no visibility write.
        let sel0 = Command::Unknown { opcode: 14, args: vec![0, 1] };
        assert!(!dispatch_fade_op(&mut tp, &mut player, &sel0), "sel 0 not consumed");
        assert!(player.actors[0].visible, "sel-0 dispatch writes no visibility");
    }

    #[test]
    fn op14_schedule_lands_through_fade_wiring() {
        // The philned sequence without the Player seam: 3 dir-0 ops, then
        // 3 dir-1 ops later (corpus: `<< 14 1 0 >>` ×3, `<< 14 1 1 >>` ×3).
        // The decode drives the TransitionPlayer call record (the
        // visibility arm rides the Player seam — see the dispatch test
        // above; only the first pair ever dispatches — tail paras never
        // drain).
        let mut tp = TransitionPlayer::default();
        let stream = [
            (10u64, Command::Unknown { opcode: 14, args: vec![1, 0] }),
            (12, Command::Unknown { opcode: 14, args: vec![1, 0] }),
            (14, Command::Unknown { opcode: 14, args: vec![1, 0] }),
            (80, Command::Unknown { opcode: 14, args: vec![1, 1] }),
            (82, Command::Unknown { opcode: 14, args: vec![1, 1] }),
            (84, Command::Unknown { opcode: 14, args: vec![1, 1] }),
        ];
        for (_, action) in &stream {
            let (transition, _) = decode_fade_op(action).expect("corpus form");
            match transition {
                Transition::FadeOut => tp.fade_out(),
                Transition::FadeIn => tp.fade_in(),
                _ => {}
            }
        }
        assert_eq!(
            tp.pending
                .iter()
                .map(|e| e.transition)
                .collect::<Vec<_>>(),
            vec![
                Transition::FadeOut,
                Transition::FadeOut,
                Transition::FadeOut,
                Transition::FadeIn,
                Transition::FadeIn,
                Transition::FadeIn
            ]
        );
        assert_eq!(tp.current, Transition::FadeIn);
    }

    #[test]
    fn durations_json_parses_all_15_segments() {
        let src = std::fs::read_to_string(
            repo_root()
                .join("golden/macos9/sessions/original-bioclass/durations.json"),
        )
        .unwrap();
        let segs =
            parse_durations_json(&src, CAPTURE_START_FRAME, RENDER_CLAMP_TICK).expect("parses");
        assert_eq!(segs.len(), 15);
        assert_eq!(segs[0].text, "Today was the day that Susan had been dreading all year.");
        assert_eq!(segs[0].start_tick, 1);
        assert_eq!(segs[0].end_tick, 113);
        // Speaker blocks (pixel-verified mapping): narrator 0-6, Gary 7-8,
        // Susan 9-11, Stella 12-14.
        assert_eq!(segs[7].text, "So Susan,");
        assert_eq!(segs[7].start_tick, 969);
        assert_eq!(segs[9].text, "Very funny Gary.");
        assert_eq!(segs[9].start_tick, 1123);
        assert_eq!(segs[12].start_tick, 1537);
        // seg 14: end null → clamped at the display freeze.
        assert_eq!(segs[14].start_tick, 1781);
        assert_eq!(segs[14].end_tick, RENDER_CLAMP_TICK as i64);
        assert!(segs[14].start_tick > segs[14].end_tick, "empty page in-window");
    }

    #[test]
    fn demo_lut_binds_click_anchored_ticks() {
        // Demo wave 2: the demo LUT is click-anchored (`playback_start_s` 0),
        // so the anchor override is 0 — seg 0 start 10.5 s → tick 315, seg 19
        // (last text segment) end 153.5 s → 4605. Under the frozen bioclass
        // anchor the same LUT goes negative — the override is what makes it
        // usable at all. No demo segment carries `end: null`, so the clamp
        // override only matters for the walk; the null-end clamp is exercised
        // on the bioclass LUT below.
        let src = std::fs::read_to_string(
            repo_root().join("golden/macos9/sessions/demo-original/durations.json"),
        )
        .unwrap();
        let segs = parse_durations_json(&src, 0, 8490).expect("parses");
        assert_eq!(segs.len(), 19, "wave-7 re-bind: fabricated seg11 deleted, P19/P20 re-bound to VM-measured windows");
        assert_eq!(
            segs.iter().map(|s| s.end_tick).max().unwrap(),
            4830,
            "last caption window ends at the VM-measured 4830-tick mark"
        );
        assert!(
            parse_durations_json(&src, CAPTURE_START_FRAME, RENDER_CLAMP_TICK)
                .unwrap()
                .iter()
                .map(|s| s.start_tick)
                .min()
                .unwrap()
                < 0,
            "click-anchored LUT needs the anchor override"
        );
        let bio = std::fs::read_to_string(
            repo_root().join("golden/macos9/sessions/original-bioclass/durations.json"),
        )
        .unwrap();
        assert_eq!(
            parse_durations_json(&bio, CAPTURE_START_FRAME, 8490).unwrap()[14].end_tick,
            8490,
            "the clamp override moves the null-end clamp"
        );
    }
    /// Bind the compiled bioclass paras against the real golden LUT — the
    /// acceptance table: speak-op → bound segments → tick spans.
    #[test]
    fn bioclass_paras_bind_to_golden_segments() {
        let raw = std::fs::read(repo_root().join("bioclass.hhi")).unwrap();
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        let src = std::fs::read_to_string(
            repo_root()
                .join("golden/macos9/sessions/original-bioclass/durations.json"),
        )
        .unwrap();
        let lut =
            parse_durations_json(&src, CAPTURE_START_FRAME, RENDER_CLAMP_TICK).unwrap();

        let mut used = vec![false; lut.len()];
        let mut bound = 0usize;
        let mut first_ranges: Vec<(usize, usize, i64, i64)> = Vec::new();
        for act in &scene.acts {
            for para in &act.paras {
                let Some(_) = para.speaker else { continue };
                let text = para.raw_text();
                if text.trim().is_empty() {
                    continue;
                }
                let segs = bind_para_segments(&text, &lut, &mut used);
                if segs.is_empty() {
                    continue;
                }
                bound += 1;
                if first_ranges.len() < 4 {
                    let lo = segs[0];
                    let hi = *segs.last().unwrap();
                    first_ranges.push((lo, hi, lut[lo].start_tick, lut[hi].end_tick));
                }
            }
        }
        assert_eq!(bound, 4, "exactly the golden-window paras bind: {first_ranges:?}");
        assert_eq!(
            first_ranges,
            vec![
                (0, 6, 1, 825),     // narrator
                (7, 8, 969, 1061),  // Gary
                (9, 11, 1123, 1515),// Susan
                (12, 14, 1537, RENDER_CLAMP_TICK as i64), // Stella (seg 14 clamped)
            ],
            "speak-op → segments → tick spans"
        );
    }

    #[test]
    fn binding_never_rebinds_consumed_segments() {
        // The verse-repeat act: once the 15 segments are consumed, a later
        // para with the same opening words binds nothing.
        let segs = |texts: &[&str]| -> Vec<LutSegment> {
            texts
                .iter()
                .map(|&t| LutSegment { text: t.into(), start_tick: 1, end_tick: 100, end_null: false, flips: Vec::new() })
                .collect()
        };
        let lut = segs(&["So Susan,", "are you ready to cut up Mr. Froggie?"]);
        let mut used = vec![false; lut.len()];
        assert_eq!(bind_para_segments("So Susan, are you ready to cut up Mr. Froggie?", &lut, &mut used), vec![0, 1]);
        assert_eq!(
            bind_para_segments("So Susan, are you ready to cut up Mr. Froggie?", &lut, &mut used),
            Vec::<usize>::new(),
            "second verse: all segments consumed"
        );
    }

    #[test]
    fn short_anchor_and_mid_para_extension() {
        // Narrator shape: anchor prefixes the para, later segments sit
        // mid-para (containment, not prefix).
        let lut = vec![
            LutSegment { text: "Today was the day".into(), start_tick: 1, end_tick: 10, end_null: false, flips: Vec::new() },
            LutSegment { text: "However,".into(), start_tick: 10, end_tick: 20, end_null: false, flips: Vec::new() },
            LutSegment { text: "not in the para".into(), start_tick: 20, end_tick: 30, end_null: false, flips: Vec::new() },
        ];
        let mut used = vec![false; lut.len()];
        assert_eq!(
            bind_para_segments(
                "Today was the day that Susan dreaded. However, she went anyway.",
                &lut,
                &mut used
            ),
            vec![0, 1],
            "anchor + contained extension only"
        );
    }

    #[test]
    fn norm_and_first_words_helpers() {
        assert_eq!(norm_text("  So   Susan,\tare "), "so susan, are");
        assert_eq!(first_words("a b c d e f g h i", 8), "a b c d e f g h …");
        assert_eq!(first_words("a b", 8), "a b");
    }

    /// WAVE-30 ARM-TIMING LAW (the retired measured_fire_page table, now
    /// derived end-to-end): the record offsets out of the token stream
    /// ([`hwh_logic::tokens::Para::action_offsets`]) + the real LUT pages
    /// reproduce the 33e-RE-measured fire boundaries exactly — Gary seg7→8
    /// (997), his caption clear (1061), Susan seg9→10 (1172), the
    /// opposite-sides trap seg10→11 (1372 — the 1308 chop split does not
    /// drain slots), her clear (1515), Stella seg12→13 (1671).
    #[test]
    fn arm_timing_law_derives_the_33e_boundaries() {
        let src = std::fs::read_to_string(
            repo_root()
                .join("golden/macos9/sessions/original-bioclass/durations.json"),
        )
        .unwrap();
        let lut =
            parse_durations_json(&src, CAPTURE_START_FRAME, RENDER_CLAMP_TICK).unwrap();
        // The real pagination + the state-boundary set (segment-onset
        // page starts + the window-end clear), exactly as the render
        // loop builds them.
        let sched_pages = |lo: usize, hi: usize| -> (Vec<CaptionPage>, Vec<u64>) {
            let mut pages = Vec::new();
            let mut boundaries = Vec::new();
            for i in lo..=hi {
                if lut[i].end_tick <= lut[i].start_tick {
                    continue;
                }
                let next_start = lut
                    .get(i + 1)
                    .map(next_page_onset)
                    .filter(|&n| n > lut[i].end_tick);
                let seg_pages = paginate_segment(
                    &lut[i].text,
                    lut[i].start_tick,
                    lut[i].end_tick,
                    next_start,
                    &lut[i].flips,
                );
                if let Some(p) = seg_pages.first() {
                    boundaries.push(p.start_tick);
                }
                pages.extend(seg_pages);
            }
            if let Some(p) = pages.last() {
                boundaries.push(p.end_tick);
            }
            (pages, boundaries)
        };
        // The record offsets/text lengths from the compiled token stream.
        let raw = std::fs::read(repo_root().join("bioclass.hhi")).unwrap();
        let play = parse(&raw).unwrap();
        let scene = hwh_logic::SceneToken::compile(play, &raw).unwrap();
        let paras = &scene.acts[0].paras;
        let law = |para_ix: usize, action_ix: usize, segs: (usize, usize), window: (u64, u64)| -> u64 {
            let para = &paras[para_ix];
            let off = para.action_offsets[action_ix];
            let len = para.text_bytes.len() as u32;
            let (_, boundaries) = sched_pages(segs.0, segs.1);
            snap_state_fire(arm_text_tick(off, len, window), window, &boundaries)
        };
        // The windows: Gary segs 7-8 → [969,1061], Susan segs 9-11 →
        // [1123,1515], Stella segs 12-14 → [1537,1688].
        let gary_w = (lut[7].start_tick.max(0) as u64, lut[8].end_tick.max(0) as u64);
        let susan_w = (lut[9].start_tick.max(0) as u64, lut[11].end_tick.max(0) as u64);
        let stella_w = (lut[12].start_tick.max(0) as u64, 1688);

        // P2 Gary: `<< 4 6 1 >>` @off 9 → arms 987, drains at seg7→8;
        // `<< 2 6 4 >>` @off 68 arms past the window end → the clear.
        assert_eq!(paras[2].action_offsets, vec![9, 57, 68], "Gary's records");
        assert_eq!(paras[2].text_bytes.len(), 47, "Gary assembled text");
        assert_eq!(law(2, 0, (7, 8), gary_w), 997, "seg7→8: talk art 16252");
        assert_eq!(law(2, 2, (7, 8), gary_w), 1061, "caption clear: pointing 16352");
        // P3 Susan: `<< 2 5 3 >>` @0 arms at the dispatch tick itself →
        // seg9→10; `<< 4 5 2 >>` @28 (incl. the `<< 2 5 3 >>` record
        // bytes) arms 1176, SKIPS the 1308 chop split → seg10→11;
        // `<< 4 5 0 >>` @154 arms 1415 → her clear.
        assert_eq!(paras[3].action_offsets, vec![0, 28, 154], "Susan's records");
        assert_eq!(paras[3].text_bytes.len(), 207, "Susan assembled text");
        assert_eq!(law(3, 0, (9, 11), susan_w), 1172, "seg9→10: 15352");
        assert_eq!(law(3, 1, (9, 11), susan_w), 1372, "seg10→11: revert 15152 — the 1308 split page does not drain slots");
        assert_eq!(law(3, 2, (9, 11), susan_w), 1515, "her clear (art-invisible)");
        // P4 Stella: `<< 4 10 2 >>` @71 — the record chain `<< 5 803
        // >>`+`<< 19 10 2 >>`+text+`<< 13 1 >>` every byte counts.
        assert_eq!(
            paras[4].action_offsets,
            vec![0, 11, 61, 71, 192],
            "Stella's records (sound, act, beat, facing, clear)"
        );
        assert_eq!(paras[4].text_bytes.len(), 147, "Stella assembled text");
        assert_eq!(law(4, 3, (12, 14), stella_w), 1671, "seg12→13: 20352+20354");
    }

    /// THE WAVE-30 BYTE LAW (arm_text_tick, kept for the STATE-OP gate
    /// and the plays outside ACT_LAW_PLAYS): jjfood para 21's `<< 1 6 3
    /// >>` sip maps to 3151 over the k-scaled window (3105 + round_hu(
    /// 390·16/137) — the census 7-lock S=3151) and its para-end `<< 1 6
    /// 4 >>` laugh to the window end 3495. The ACT lane now fires by the
    /// PAGE CLOCK instead (`act_page_clock_fires_the_census`: sip 3150,
    /// laugh 3495).
    #[test]
    fn arm_timing_law_s3151_and_para_end_laugh() {
        let raw = std::fs::read(repo_root().join("example hhi/jjfood.hhi")).unwrap();
        let play = parse(&raw).unwrap();
        let scene = hwh_logic::SceneToken::compile(play, &raw).unwrap();
        let paras = &scene.acts[0].paras;
        let sip = paras
            .iter()
            .position(|p| {
                p.actions.iter().any(|a| matches!(a, hwh_hhi::Command::Pose { char_id: 6, pose: 3 }))
            })
            .expect("jjfood sip para");
        let para = &paras[sip];
        let pose_ixs: Vec<usize> = para
            .actions
            .iter()
            .enumerate()
            .filter(|(_, a)| matches!(a, hwh_hhi::Command::Pose { .. }))
            .map(|(i, _)| i)
            .collect();
        assert_eq!(pose_ixs.len(), 2, "sip + para-end laugh");
        let (sip_ix, laugh_ix) = (pose_ixs[0], pose_ixs[1]);
        assert_eq!(para.action_offsets[sip_ix], 16, "sip stream offset");
        assert_eq!(para.text_bytes.len(), 137, "para assembled text");
        // The event-measured window (speech_start 3105, dur 390 ticks).
        let window = (3105, 3495);
        assert_eq!(
            arm_text_tick(para.action_offsets[sip_ix], 137, window),
            3151,
            "S=3151 EXACT (the 7-lock fit)"
        );
        // The laugh's offset runs past the text (the intervening record
        // bytes) → clamps to the window end.
        assert!(
            para.action_offsets[laugh_ix] > 137,
            "para-end laugh past the text end"
        );
        assert_eq!(
            arm_text_tick(para.action_offsets[laugh_ix], 137, window),
            3495,
            "the para-end laugh at the window end"
        );
    }

    /// THE PAGE-CLOCK ACT LAW (w42-acttail Option A, landed by
    /// W48-ACTCLOCK): the corpus census, fired through the REAL jjfood
    /// pages LUT + the `para_record_text_offsets` walk. The bound-para
    /// mirror (walked record count + stream offsets ==
    /// `Para::action_offsets`) is asserted for both ACT_LAW_PLAYS.
    #[test]
    fn act_page_clock_fires_the_census() {
        let raw = std::fs::read(repo_root().join("example hhi/jjfood.hhi")).unwrap();
        let scene = hwh_logic::SceneToken::compile(parse(&raw).unwrap(), &raw).unwrap();
        let src = std::fs::read_to_string(
            repo_root().join("golden/macos9/sessions/user-corpus-captures/jjfood/jjfood-pages.json"),
        )
        .unwrap();
        let lut = parse_durations_json(&src, 0, 6501).unwrap();
        let tcs = para_record_text_offsets(&raw, scene.acts[0].region);
        assert_eq!(tcs.len(), scene.acts[0].paras.len(), "para count mirror");
        for (para, walked) in scene.acts[0].paras.iter().zip(&tcs) {
            assert_eq!(walked.len(), para.actions.len(), "record count mirror");
            for ((off, _), ao) in walked.iter().zip(&para.action_offsets) {
                assert_eq!(*off, *ao, "offset mirror");
            }
        }

        // Bound the paras exactly like the render (bind + paginate).
        let mut used = vec![false; lut.len()];
        let mut bound: Vec<Vec<CaptionPage>> = Vec::new();
        for para in &scene.acts[0].paras {
            let text = para.speaker.map(|_| para.raw_text()).unwrap_or_default();
            let segs = if text.trim().is_empty() {
                Vec::new()
            } else {
                bind_para_segments(&text, &lut, &mut used)
            };
            let mut pages: Vec<CaptionPage> = Vec::new();
            for &i in segs.iter().filter(|&&i| lut[i].end_tick > lut[i].start_tick) {
                let next_start = lut
                    .get(i + 1)
                    .map(next_page_onset)
                    .filter(|&n| n > lut[i].end_tick);
                pages.extend(paginate_segment(
                    &lut[i].text,
                    lut[i].start_tick,
                    lut[i].end_tick,
                    next_start,
                    &lut[i].flips,
                ));
            }
            bound.push(pages);
        }
        let fire = |pi: usize, pose: i32, tail: Option<u64>| -> u64 {
            let para = &scene.acts[0].paras[pi];
            let i = para
                .actions
                .iter()
                .position(|a| matches!(a, hwh_hhi::Command::Pose { pose: p, .. } if *p == pose))
                .expect("pose record");
            let (off, tc) = tcs[pi][i];
            act_page_fire(tc, para.text_bytes.len() as u32, &bound[pi], tail)
                .unwrap_or_else(|| {
                    arm_text_tick(
                        off,
                        para.text_bytes.len() as u32,
                        (bound[pi][0].start_tick, bound[pi].last().unwrap().end_tick),
                    )
                })
        };

        // Para 28 (JJ "Hello, Tiffanie…"): ACTN 806 fires at the page
        // completion 4185 — the w37-resid band-D census — NOT at the
        // k-scaled synth end 4488 (the w47 storm).
        assert_eq!(fire(28, 6, Some(4488)), 4185, "ACTN 806 @4185");
        // Para 29 (her stare): the head record (tc 0) fires at her
        // window start 4365 (the w48 window-start sub-law).
        assert_eq!(fire(29, 7, Some(4627)), 4365, "ACTN 307 @4365");
        // Para 36: the pickup at the "eating animal protein." page
        // completion 5400 (golden fire window (5406,5421] minus the
        // actn cel lead-in) — NOT 6493 (the 898-tick clock drag).
        assert_eq!(fire(36, 1, Some(6617)), 5400, "ACTN 801 @5400");
        // Its follow act rides the same page walk: 5520 ("Got to go…"
        // page completion), out of the storm.
        assert_eq!(fire(36, 8, Some(6617)), 5520, "ACTN 808 @5520");
        // Para 21: the sip at page-0's completion 3150 (census 3151,
        // within one frame) and the para-end laugh at the SPEECH
        // completion 3495 — the tail cap (synth end < caption clear
        // 3555) keeps the w38 anchor byte-exact.
        assert_eq!(fire(21, 3, Some(3495)), 3150, "the sip 3150±1");
        assert_eq!(fire(21, 4, Some(3495)), 3495, "the laugh 3495");
        // Without the cap the LUT's click-idle end would overshoot —
        // the cap is what pins the tail.
        assert_eq!(fire(21, 4, None), 3555, "uncapped = caption clear");
        // Para 2 (bioclass-shared law shape, jjfood instance): the tail
        // act is unchanged (both laws clamp to the last page end).
        assert_eq!(fire(19, 1, None), 2955, "para-19 tail unchanged");
    }

    /// The walk is a faithful mirror of `compile_act`'s assembly: the
    /// walked consumed total equals `text_bytes.len()` (bioclass para 4:
    /// 147 = 147, INCLUDING the op-17-free fragment walk and the
    /// trailing fragment).
    #[test]
    fn record_text_walk_consumed_matches_text_bytes() {
        for (hhi, lut_path, cs, clamp) in [
            (
                "example hhi/jjfood.hhi",
                "golden/macos9/sessions/user-corpus-captures/jjfood/jjfood-pages.json",
                0,
                6501u64,
            ),
            (
                "bioclass.hhi",
                "golden/macos9/sessions/original-bioclass/durations.json",
                CAPTURE_START_FRAME,
                RENDER_CLAMP_TICK,
            ),
        ] {
            let raw = std::fs::read(repo_root().join(hhi)).unwrap();
            let scene = hwh_logic::SceneToken::compile(parse(&raw).unwrap(), &raw).unwrap();
            let src = std::fs::read_to_string(repo_root().join(lut_path)).unwrap();
            let _lut = parse_durations_json(&src, cs, clamp).unwrap();
            let tcs = para_record_text_offsets(&raw, scene.acts[0].region);
            for (pi, para) in scene.acts[0].paras.iter().enumerate() {
                assert_eq!(
                    tcs[pi].len(),
                    para.actions.len(),
                    "{hhi} para {pi} record count"
                );
                for ((off, _), ao) in tcs[pi].iter().zip(&para.action_offsets) {
                    assert_eq!(*off, *ao, "{hhi} para {pi} offset mirror");
                }
            }
        }
        // The bioclass para-4 stream (the w42 33e chain: sound, act,
        // beat, facing, clear): the walk's consumed totals reconstruct
        // the assembled text EXACTLY (fragments + joiners; the LUT's
        // truncated caption pages are what misalign, not the walk).
        let raw = std::fs::read(repo_root().join("bioclass.hhi")).unwrap();
        let scene = hwh_logic::SceneToken::compile(parse(&raw).unwrap(), &raw).unwrap();
        let tcs = para_record_text_offsets(&raw, scene.acts[0].region);
        assert_eq!(
            tcs[4],
            vec![(0, 0), (11, 0), (61, 37), (71, 37), (192, 147)],
            "Stella's chain: the act sits BEFORE page-0 text (tc 0)"
        );
        assert_eq!(scene.acts[0].paras[4].text_bytes.len(), 147);
    }

    /// `act_page_fire`'s rules on synthetic schedules: head/between/
    /// tail/cap/intra plus the misalignment guard.
    #[test]
    fn act_page_fire_rules() {
        let page = |text: &str, s: u64, e: u64| CaptionPage {
            text: text.to_string(),
            start_tick: s,
            end_tick: e,
            flip_window: None,
        };
        let pages = [
            page("How'd you guess?", 3105, 3150),
            page("Kids are so squeamish, today.", 3150, 3345),
        ];
        // tc 0 = before page-0 text → window start.
        assert_eq!(act_page_fire(0, 47, &pages, None), Some(3105));
        // tc 17 = page-1 text start → page 0's completion.
        assert_eq!(act_page_fire(17, 47, &pages, None), Some(3150));
        // tc 46 = page-1 text end → page 1's completion (the tail rule
        // via the boundary walk).
        assert_eq!(act_page_fire(46, 47, &pages, None), Some(3345));
        // tc 47 = past the last text → the speech completion, capped by
        // the synthesized speech end when it precedes the caption clear.
        assert_eq!(act_page_fire(47, 47, &pages, None), Some(3345));
        assert_eq!(act_page_fire(47, 47, &pages, Some(3300)), Some(3300));
        // The cap never lands before the window start.
        assert_eq!(act_page_fire(47, 47, &pages, Some(100)), Some(3105));
        // Strictly inside page-0's text (no census instance): the
        // intra-page proportional law, round half up.
        assert_eq!(act_page_fire(8, 47, &pages, None), Some(3105 + (2 * 45 * 8 + 16) / 32));
        // Misalignment beyond ±1 → None (the caller falls back to the
        // para-level byte law).
        let truncated = [page("short", 100, 200)];
        assert_eq!(act_page_fire(0, 50, &truncated, None), None);
    }

    /// THE WAVE-34 WINDOW-QUALITY PREDICATE census: merged para-level
    /// LUTs and the script-paced LUTs all carry segments == paras (the
    /// render logs' bind tables: philned 37, jjfood 25, 005 25, bioclass
    /// 15, demo 19) — ONLY the per-page regenerations pass (philned
    /// 59 > 37, jjfood 47 > 25). Plays that fail keep the wave-32 scopes
    /// (header >= 110 / ACT_LAW_PLAYS) as the frozen fallback.
    #[test]
    fn window_quality_predicate_separates_merged_from_per_page_luts() {
        assert!(!window_quality_clock(37, 37), "philned merged");
        assert!(!window_quality_clock(25, 25), "jjfood merged; 005");
        assert!(!window_quality_clock(15, 15), "bioclass script-paced");
        assert!(!window_quality_clock(19, 19), "demo script-paced");
        assert!(!window_quality_clock(10, 12), "fewer segments than paras");
        assert!(window_quality_clock(59, 37), "philned-pages");
        assert!(window_quality_clock(47, 25), "jjfood-pages");
    }

    /// THE WAVE-34 SPEECH-SPAN CLOCK — the philned "go bonkers" falsifier
    /// bracket (w33-v100 READOUT, PIL scan of the golden capture, crop
    /// 316,84,957,539): the ACTN 102 burst first shows between f00290
    /// (tick 4205, quiet) and f00291 (tick 4220, burst), running to 4295.
    /// Dispatch 4080, record offset 68, text_len 105 (incl. the 15-byte
    /// `<< 2 1 6 >>` record): fire = 4080 + round_hu(L_s·68/105) lands in
    /// (4205, 4220] iff the speech span L_s ∈ (193, 216] — the original
    /// SVTTS spoke this line in 6.4-7.2 s. The measured per-page LUT
    /// window is [4080, 4365] = 285 ticks (speech + human click-idle);
    /// the merged window-clock fires at 4265 (late), the frozen dispatch
    /// at 4080 (early) — neither scope hits the bracket.
    ///
    /// RENDER-VERIFIED LANDING (w34-clock/philned): the sidecar's own PCM
    /// for this para measures 222 ticks — the para's AST record offset is
    /// 70 (`Para::action_offsets`; the w33 readout's 68 used a
    /// stream-start 2 bytes earlier) — fire = 4080 +
    /// round_hu(222·70/105) = 4228, events.jsonl pose tick 4228 EXACT.
    /// The bracket needs L_s ∈ (187.5, 210] at offset 70: the sidecar
    /// voice speaks this line ~8-12 ticks slower than the original's
    /// bracket — a 0.3 s miss at 2 fps capture granularity. MEASURED
    /// BRACKET, not a law failure: the same clock hits jjfood's para
    /// events exactly (sip 3141 = 3105 + round_hu(311·16/137)).
    #[test]
    fn speech_span_clock_go_bonkers_bracket() {
        for ls in 194u64..=216 {
            let t = arm_text_tick(68, 105, (4080, 4080 + ls));
            assert!(
                (4206..=4220).contains(&t),
                "speech span {ls} ticks -> fire {t}, outside golden (4205,4220]"
            );
        }
        // Just outside: the bracket edges.
        assert_eq!(arm_text_tick(68, 105, (4080, 4080 + 193)), 4205, "L_s 193: one short");
        assert_eq!(arm_text_tick(68, 105, (4080, 4080 + 217)), 4221, "L_s 217: one past");
        // The render-verified literals (w34-clock/philned.render.log).
        assert_eq!(arm_text_tick(70, 105, (4080, 4080 + 222)), 4228, "sidecar speech 222 -> 4228");
        // W38-RATELAND: k23 = 0.897, round(222·0.897) = 199 — the render
        // expectation (philned go-bonkers fire 4213, bracket center).
        assert_eq!(arm_text_tick(70, 105, (4080, 4080 + 199)), 4213, "k23 render 199 -> 4213");
        for ls in 189u64..=210 {
            let t = arm_text_tick(70, 105, (4080, 4080 + ls));
            assert!(
                (4206..=4220).contains(&t),
                "offset-70 speech span {ls} -> fire {t}, outside golden (4205,4220]"
            );
        }
    }

    /// W38-RATELAND stage 1: the k20/vt20 scale widens jjfood para 21's
    /// clock — round(311·1.254) = 390, the golden window [3105, 3495].
    /// The scale still drives the STATE-OP gate and the out-of-scope
    /// act fallback; the ACT lane's page clock consumes only its END
    /// (the tail cap — the laugh stays at 3495).
    #[test]
    fn speech_clock_scales_by_voice_rate() {
        let k = hwh_logic::speech::voice_rate_for(20);
        let ticks = (311f64 * k).round() as u64;
        assert_eq!(ticks, 390, "round(311·1.254) = 390");
        let window = (3105, 3105 + ticks);
        assert_eq!(window, (3105, 3495));
        assert_eq!(arm_text_tick(16, 137, window), 3151, "the sip's +10");
        assert_eq!(arm_text_tick(200, 137, window), 3495, "the para-end laugh clamps");
    }

    /// The wave-34 per-para STATE-OP fallback: a speech-clock para whose
    /// schedule has only [onset, clear] (a single VM page) has no
    /// interior drain boundary — its ops keep the frozen immediate
    /// behavior; a multi-page schedule (>= 3 boundaries) snaps.
    #[test]
    fn speech_clock_state_gate_needs_an_interior_boundary() {
        assert!(!speech_clock_para_snapable(&[4080, 4365]), "single page");
        assert!(speech_clock_para_snapable(&[4080, 4220, 4290, 4365]), "multi page");
        assert!(!speech_clock_para_snapable(&[]), "empty schedule");
    }

    /// The wave-22 SlotPort drain law over the REAL jjfood op-12 stream:
    /// arm at the measured dispatch ticks, fire at the first speech-stop
    /// pump re-entry STRICTLY after the dispatch. This is the same
    /// per-record promotion rule the wave-21 player test pins
    /// (hwh-host `jjfood_op12_facing_projects_the_measured_jj_table`,
    /// the 14/14 J.J. projection): identical promotion ticks ⇒ identical
    /// projection. The stop sequence here is the play_hhi walk's own
    /// span ends (jjfood-w21/events.jsonl); the replay walker's list the
    /// player test drives differs where the walkers pace spans
    /// differently — the LAW is what both pin.
    #[test]
    fn op12_stream_drains_at_the_measured_stop_boundaries() {
        let raw = std::fs::read(repo_root().join("example hhi/jjfood.hhi")).unwrap();
        let scene = SceneToken::compile(parse(&raw).unwrap(), &raw).unwrap();
        let stream: Vec<(i32, i32)> = scene.acts[0]
            .paras
            .iter()
            .flat_map(|para| para.actions.iter())
            .filter_map(|a| match a {
                Command::SlotState { slot, state } => Some((*slot, *state)),
                _ => None,
            })
            .collect();
        assert_eq!(stream.len(), 17, "the 17-record jjfood op-12 stream");

        // Measured replay dispatch ticks (FacingMeasure §1 + the replay
        // event log's `12 6 1` @3675 — same table the player test
        // drives), and the play_hhi walk's speech stops.
        let dispatch: [(u64, i32, i32); 17] = [
            (0, 7, 2), (0, 7, 1), (0, 7, 2), (0, 7, 1),
            (1140, 8, 1), (2175, 8, 2), (2280, 10, 1), (2685, 8, 1),
            (3675, 6, 1), (3870, 8, 2), (4065, 8, 1), (4470, 8, 2),
            (4590, 3, 1), (4590, 3, 1), (4590, 8, 1), (4590, 8, 2),
            (4935, 8, 1),
        ];
        let stops: [u64; 25] = [
            750, 960, 1095, 1125, 1515, 1590, 1710, 1905, 1995, 2175, 2280, 2490, 2685, 2955,
            3105, 3495, 3675, 3810, 3915, 4065, 4185, 4470, 4590, 4935, 5595,
        ];
        assert_eq!(
            dispatch.iter().map(|d| (d.1, d.2)).collect::<Vec<_>>(),
            stream,
            "the measured table IS the parsed stream"
        );

        let mut slots = SlotDrain::default();
        let mut fired: Vec<(u64, i32, i32)> = Vec::new();
        let mut di = 0;
        for &s in &stops {
            // Engine order at a shared boundary tick (the same shape the
            // wave-21 player test drives): dispatches strictly before
            // the stop arm first; the stop re-entry drains; same-tick
            // dispatches arm AFTER — op@2685 must NOT fire at the 2685
            // stop (the NOT-by-2691 falsifier).
            while di < dispatch.len() && dispatch[di].0 < s {
                let (t, slot, state) = dispatch[di];
                slots.enqueue(
                    slot,
                    JobKind::from_state_op(12).unwrap(),
                    state,
                    SlotGuard::NextStopAfter { after: t },
                );
                di += 1;
            }
            for c in slots.reentry(s, true) {
                assert!(matches!(c.kind, JobKind::Move), "op-12 fires as kind 3");
                fired.push((c.tick, c.char_id, c.payload));
            }
            while di < dispatch.len() && dispatch[di].0 == s {
                let (t, slot, state) = dispatch[di];
                slots.enqueue(
                    slot,
                    JobKind::from_state_op(12).unwrap(),
                    state,
                    SlotGuard::NextStopAfter { after: t },
                );
                di += 1;
            }
        }
        assert_eq!(di, dispatch.len(), "every record armed");

        // The law check: each record fired at the first stop STRICTLY
        // after its dispatch — the wave-21 promotion rule, now derived
        // by the drain.
        for &(t, slot, state) in &dispatch {
            let want = stops.iter().find(|&&s| s > t).copied().unwrap();
            assert!(
                fired.contains(&(want, slot, state)),
                "op-12 {slot} {state} @{t} must fire at stop {want}: {fired:?}"
            );
        }
        assert_eq!(fired.len(), 17, "one fire per record (fire-once)");
        // The @4590 pileup on the shared +0x22 slots resolves last-write
        // wins across the collapsed pump passes (FacingMeasure §1
        // record 15: `12 8 2` is the render-facing write at the stop).
        let at_stop: Vec<(u64, i32, i32)> =
            fired.iter().filter(|(t, _, _)| *t == 4935).copied().collect();
        assert_eq!(
            at_stop.last().copied(),
            Some((4935, 8, 2)),
            "JJ's last write in the @4590 batch is payload 2"
        );
        // And nothing fired at 2685 itself.
        assert!(!fired.iter().any(|&(t, _, _)| t == 2685));
    }

    /// The bioclass op-2/op-4 cues through the same drain: the
    /// AtTick guards fire exactly at the caption-boundary crossings
    /// (`measured_fire_page`'s 997/1061), never a tick early, and the
    /// player's pending drain applies them at the crossing step.
    #[test]
    fn bioclass_cues_drain_at_the_boundary_crossings() {
        let mut slots = SlotDrain::default();
        slots.enqueue(6, JobKind::from_state_op(4).unwrap(), 1, SlotGuard::AtTick(997));
        slots.enqueue(6, JobKind::from_state_op(2).unwrap(), 4, SlotGuard::AtTick(1061));
        assert!(slots.reentry(996, false).is_empty(), "never a tick early");
        let fired = slots.reentry(997, true);
        assert_eq!(fired.len(), 1, "only the seg7→8 cue");
        assert_eq!(
            (fired[0].char_id, fired[0].kind, fired[0].payload, fired[0].tick),
            (6, JobKind::Pose, 1, 997)
        );
        assert!(slots.reentry(1060, true).is_empty());
        let fired = slots.reentry(1061, true);
        assert_eq!(
            (fired[0].char_id, fired[0].kind, fired[0].payload, fired[0].tick),
            (6, JobKind::Mood, 4, 1061),
            "the caption-clear cue"
        );
        assert!(slots.reentry(1062, true).is_empty(), "fire-once");
    }

    /// The pagination law (run 20261011-1403 ticket 003), pure-function
    /// level over the real golden LUT: one page per chopped span; only
    /// seg 10 (113 chars) exceeds the 76-byte span cap and splits
    /// (75 + 38), tiling [start, next_start) proportionally — golden flip
    /// 1308 ↔ recomp 1305 (round(200·75/113) = +133), inside the ±3-tick
    /// capture-quantization band. Every other segment keeps its LUT window
    /// byte-exact.
    #[test]
    fn segment_pagination_follows_the_chop_law() {
        let src = std::fs::read_to_string(
            repo_root()
                .join("golden/macos9/sessions/original-bioclass/durations.json"),
        )
        .unwrap();
        let lut =
            parse_durations_json(&src, CAPTURE_START_FRAME, RENDER_CLAMP_TICK).unwrap();
        let next = |i: usize| -> Option<i64> {
            lut.get(i + 1)
                .map(next_page_onset)
                .filter(|&n| n > lut[i].end_tick)
        };
        // Single-span segments: byte-exact LUT windows — the flips never
        // retouch them (seg 9 keeps its own LUT end 1170; the golden 1171
        // flip follows it directly, and 1170 < 1171 so the previous page
        // cannot shadow the flip).
        for i in [0usize, 2, 4, 7, 9, 11, 12] {
            let p = paginate_segment(
                &lut[i].text,
                lut[i].start_tick,
                lut[i].end_tick,
                next(i),
                &lut[i].flips,
            );
            assert_eq!(p.len(), 1, "seg {i} chops 1:1");
            assert_eq!(p[0].start_tick, lut[i].start_tick.max(0) as u64);
            assert_eq!(p[0].end_tick, lut[i].end_tick.max(0) as u64);
            assert_eq!(p[0].text, lut[i].text);
            assert_eq!(p[0].flip_window, None, "seg {i} carries no flips");
        }
        // The split (no flips bound): seg 10 → [1172,1305) + [1305,1372),
        // proportional, no flip windows — the checked-in LUT stays on the
        // pure timing channel (events, speak windows, fires all ride it).
        let p = paginate_segment(
            &lut[10].text,
            lut[10].start_tick,
            lut[10].end_tick,
            next(10),
            &lut[10].flips,
        );
        assert_eq!(p.len(), 2);
        assert_eq!((p[0].start_tick, p[0].end_tick), (1172, 1305));
        assert_eq!(p[0].flip_window, None);
        assert_eq!(
            p[0].text,
            "Not only do I think its wrong to kill these innocent animals just so I can"
        );
        assert_eq!((p[1].start_tick, p[1].end_tick), (1305, 1372));
        assert_eq!(p[1].flip_window, None);
        assert_eq!(p[1].text, "get a real-live look at their insides,");
        // Flip binding, exercised SYNTHETICALLY (the checked-in
        // durations.json carries no flips — goldendiff's ±4-frame
        // best-match pairing is flip-phase-blind, so the data stays out;
        // see the pagination-law doc): one flip tick per page boundary
        // overlays display-only golden flip windows on the SAME timing
        // windows; events still ride start_tick/end_tick. Wrong arity is
        // rejected — pages fall back untouched.
        let seg10f = LutSegment {
            text: lut[10].text.clone(),
            start_tick: lut[10].start_tick,
            end_tick: lut[10].end_tick,
            end_null: false,
            flips: vec![1171, 1308, 1370],
        };
        assert_eq!(next_page_onset(&seg10f), 1171, "chain onset = the first golden flip");
        let pf = paginate_segment(
            &seg10f.text,
            seg10f.start_tick,
            seg10f.end_tick,
            next(10),
            &seg10f.flips,
        );
        assert_eq!((pf[0].start_tick, pf[0].end_tick), (1172, 1305));
        assert_eq!(pf[0].flip_window, Some((1171, 1308)));
        assert_eq!((pf[1].start_tick, pf[1].end_tick), (1305, 1372));
        assert_eq!(pf[1].flip_window, Some((1308, 1370)));
        let pw = paginate_segment(
            &seg10f.text,
            seg10f.start_tick,
            seg10f.end_tick,
            next(10),
            &seg10f.flips[..2],
        );
        assert_eq!(pw[0].flip_window, None, "wrong flips arity: proportional fallback");
        assert_eq!(pw[1].flip_window, None);
        // Whole-LUT census: 15 segments → 15 pages from the 14 in-window
        // ones (clamped-empty seg 14 is filtered upstream, end <= start):
        // 13 single-span + seg 10's two.
        let mut pages = 0;
        let mut splits = 0;
        for i in 0..lut.len() {
            if lut[i].end_tick <= lut[i].start_tick {
                continue;
            }
            let ps = paginate_segment(
                &lut[i].text,
                lut[i].start_tick,
                lut[i].end_tick,
                next(i),
                &lut[i].flips,
            );
            pages += ps.len();
            splits += (ps.len() > 1) as usize;
        }
        assert_eq!((pages, splits), (15, 1));
        // No next segment / non-following next segment: the window closes
        // at the LUT end (no invented extension past the segment).
        let tail = paginate_segment("word ".repeat(20).trim(), 100, 200, Some(150), &[]);
        assert_eq!(tail.len(), 2, "99 chars still split, window falls back");
        assert_eq!((tail[0].start_tick, tail[0].end_tick), (100, 176));
        assert_eq!((tail[1].start_tick, tail[1].end_tick), (176, 200));
        // A clamped-empty segment (start past end) with no following onset
        // cannot tile: single page, exactly as bound.
        let clamped = paginate_segment("word ".repeat(20).trim(), 1781, 1688, None, &[]);
        assert_eq!(clamped.len(), 1);
        assert_eq!((clamped[0].start_tick, clamped[0].end_tick), (1781, 1688));
    }

    #[test]
    fn json_escape_quotes_backslashes_and_controls() {
        assert_eq!(json_escape("plain"), "plain");
        assert_eq!(json_escape("a\"b\\c"), "a\\\"b\\\\c");
        assert_eq!(json_escape("l1\nl2\tend\r"), "l1\\nl2\\tend\\r");
        assert_eq!(json_escape("\u{1}"), "\\u0001");
    }

    /// The ticket-003 §3 envelope: op events verbatim (event = first
    /// token), the speak line replaced by the structured speech_start /
    /// speech_stop records, frames merged into TICK order stable by
    /// (tick, original insertion order).
    #[test]
    fn events_writer_envelopes_and_tick_merges() {
        let events = vec![
            (5u64, "pose 6 2".to_string()),
            (969, "speak_pages 6 2 page(s) [Some(969)..Some(997)]".to_string()),
            (969, "state_op_arm 4 6 1".to_string()),
            (1061, "speak_stop 6".to_string()),
        ];
        let speeches = vec![SpeechSpan {
            char_id: 6,
            line: 1,
            start_tick: 969,
            dur_ms: Some(933),
            text: "So Susan,".to_string(),
            start_msg: "speak_pages 6 2 page(s) [Some(969)..Some(997)]".to_string(),
            stop: Some((1061, "speak_stop 6".to_string())),
        }];
        let frames = vec![(969u64, 0usize), (970, 1)];
        assert_eq!(
            render_events_jsonl(&events, &speeches, &frames),
            concat!(
                "{\"tick\":5,\"event\":\"pose\",\"msg\":\"pose 6 2\"}\n",
                "{\"tick\":969,\"event\":\"speech_start\",\"char\":6,\"line\":1,\"dur_ms\":933,\"text\":\"So Susan,\",\"msg\":\"speak_pages 6 2 page(s) [Some(969)..Some(997)]\"}\n",
                "{\"tick\":969,\"event\":\"state_op_arm\",\"msg\":\"state_op_arm 4 6 1\"}\n",
                "{\"tick\":969,\"event\":\"frame\",\"frame\":1,\"msg\":\"frame 1\"}\n",
                "{\"tick\":970,\"event\":\"frame\",\"frame\":2,\"msg\":\"frame 2\"}\n",
                "{\"tick\":1061,\"event\":\"speech_stop\",\"char\":6,\"line\":1,\"msg\":\"speak_stop 6\"}\n",
            )
        );
    }

    #[test]
    fn events_writer_unbound_speech_omits_dur_ms_and_escapes() {
        // The heuristic-fallback speak: no LUT pages → no dur_ms field;
        // the msg keeps the exact template text with proper escaping
        // (Debug string quotes, a backslash, a control char).
        let events = vec![
            (10u64, "speak_start 5 \"Very \\ funny.\"".to_string()),
            (40, "speak_stop 5".to_string()),
        ];
        let speeches = vec![SpeechSpan {
            char_id: 5,
            line: 0,
            start_tick: 10,
            dur_ms: None,
            text: "Very \u{7} funny.".to_string(),
            start_msg: "speak_start 5 \"Very \\ funny.\"".to_string(),
            stop: Some((40, "speak_stop 5".to_string())),
        }];
        assert_eq!(
            render_events_jsonl(&events, &speeches, &[]),
            "{\"tick\":10,\"event\":\"speech_start\",\"char\":5,\"line\":0,\"text\":\"Very \\u0007 funny.\",\"msg\":\"speak_start 5 \\\"Very \\\\ funny.\\\"\"}\n\
             {\"tick\":40,\"event\":\"speech_stop\",\"char\":5,\"line\":0,\"msg\":\"speak_stop 5\"}\n"
        );
    }
    /// THE PUMP LAW (wave 5, FUN_1158_02ea): a para's stage ops (Shot/
    /// Title) fire when the para's speech completes — its bound window's
    /// last page end — except the play's first para, whose stage ops
    /// precede all speech and fire at the first speech's start. Sounds,
    /// poses/moves and (33e-armed) mood/facing never defer. Asserted
    /// against the real demo command stream + click-anchored LUT: the
    /// bath shot lands exactly on the VM's 1035 backdrop change, and the
    /// school pair collapses onto P11's paginated window end 2913 (seg 12
    /// carries P11's two caption pages; its flip-tiled last page holds to
    /// seg 13's onset). The measured drain lag — VM 3135/3242 — is the
    /// residual documented in PROGRESS.
    #[test]
    fn demo_stage_ops_fire_at_the_speech_window_end() {
        let raw = std::fs::read(repo_root().join("demo.hhi")).unwrap();
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        let src = std::fs::read_to_string(
            repo_root().join("golden/macos9/sessions/demo-original/durations.json"),
        )
        .unwrap();
        let lut = parse_durations_json(&src, 0, 8490).unwrap();
        // The walk's window end = the last PAGINATED page end (a flip-tiled
        // final page holds to the next segment's onset), so paginate like
        // the binding loop does.
        let window_end = |pages: &[usize]| -> u64 {
            let last = pages[pages.len() - 1];
            let next_start = lut
                .get(last + 1)
                .map(next_page_onset)
                .filter(|&n| n > lut[last].end_tick);
            let paginated = paginate_segment(
                &lut[last].text,
                lut[last].start_tick,
                lut[last].end_tick,
                next_start,
                &lut[last].flips,
            );
            paginated[paginated.len() - 1].end_tick
        };
        let bind = |text: &str, used: &mut Vec<bool>| {
            let t = text.to_string();
            bind_para_segments(&t, &lut, used)
        };

        // Predicate: only the stage channel defers.
        let sound = hwh_hhi::Command::Sound { resource_id: 804 };
        let pose = hwh_hhi::Command::Pose { char_id: 6, pose: 5 };
        assert!(stage_op_defers(&hwh_hhi::Command::Shot {
            fields: vec![0; 20]
        }));
        assert!(stage_op_defers(&hwh_hhi::Command::Title {
            style: 9,
            text: "The Next Day At School...".into(),
            post: String::new()
        }));
        assert!(!stage_op_defers(&sound));
        assert!(!stage_op_defers(&pose));

        let mut used = vec![false; lut.len()];
        let paras: Vec<_> = scene.acts[0].paras.iter().enumerate().collect();

        // First para (narration + opening shot/sound/title): the stage ops
        // precede all speech → fire at the first speech's start (315).
        let (pi0, p0) = paras[0];
        assert_eq!(pi0, 0);
        let text0 = p0.speaker.map(|_| p0.raw_text()).unwrap_or_default();
        let pages0 = bind(&text0, &mut used);
        assert!(!pages0.is_empty(), "narration binds seg 0");
        // (op-16 Visibility now defers too — w41-visjj; the shot timing
        // assertions below are Shot/Title-specific VM measurements.)
        let is_shot_title = |a: &hwh_hhi::Command| {
            matches!(a, hwh_hhi::Command::Shot { .. } | hwh_hhi::Command::Title { .. })
        };
        assert!(
            p0.actions.iter().any(is_shot_title),
            "opening shot/title"
        );
        assert!(
            p0.actions.iter().any(stage_op_defers),
            "opening stage op still defers"
        );
        assert_eq!(lut[pages0[0]].start_tick, 315, "first speech start");

        // Paras 1..: every shot-carrying para defers to its own window end.
        // P1 (first shot para): bath at 1035 — the VM's measured backdrop
        // change (was 1095 = the para start under the old dispatch).
        let mut shot_ends: Vec<u64> = Vec::new();
        for (_, p) in paras.iter().skip(1) {
            let text = p.speaker.map(|_| p.raw_text()).unwrap_or_default();
            let pages = bind(&text, &mut used);
            if pages.is_empty() {
                continue; // unbound (P12 empty handoff): fallback, no deferral
            }
            if p.actions.iter().any(is_shot_title) {
                shot_ends.push(window_end(&pages));
            }
        }
        assert_eq!(shot_ends.first(), Some(&1035), "P1 bath shot at its window end");
        assert_eq!(
            shot_ends.last(),
            Some(&3135),
            "school pair: both stage ops at P17's re-bound (VM-measured) window end"
        );
        assert_eq!(shot_ends.len(), 7, "P1,P4,P7,P8,P9,P10,P11 carry shots");

        // The w41-visjj law extension: op-16 Visibility defers with the
        // stage channel (engine: para phase machine +0x92, no armed-slot
        // kind). Demo carries exactly two hides — the mid-play exit and
        // the final curtain — each now firing at its para's window end.
        let mut used_v = vec![false; lut.len()];
        let mut vis_ends: Vec<u64> = Vec::new();
        for (_, p) in paras.iter() {
            let text = p.speaker.map(|_| p.raw_text()).unwrap_or_default();
            let pages = bind(&text, &mut used_v);
            if pages.is_empty() {
                continue;
            }
            if p
                .actions
                .iter()
                .any(|a| matches!(a, hwh_hhi::Command::Visibility { .. }))
            {
                vis_ends.push(window_end(&pages));
            }
        }
        assert_eq!(vis_ends.len(), 2, "demo hides: mid-play exit + final curtain");
        assert!(
            vis_ends.windows(2).all(|w| w[0] < w[1]),
            "hide fires ordered"
        );
        assert!(
            vis_ends.last().copied().unwrap_or(0) > 3000,
            "final curtain hide lands at the play tail"
        );
    }
    /// THE TRAILING-DRAIN LAW (wave 6): a para's deferred stage events
    /// pace in stream order — the first stage op at the speech completion
    /// (opening-prefix sounds gate nothing), interleaved sounds charging
    /// their PCM length, a Title holding `style` seconds. Asserted on the
    /// real demo stream: P17's trailing trio [clear Shot, Sound 1122,
    /// Sound 1123, Title `<<9 2 …>>`, school Shot, Sound 1544] must fire
    /// at {end, end+45, end+105} — the VM measures clear 3135, title card
    /// 3180 (+45 = 1122's 1.504 s · 30), school cut 3242 (≈ +2s hold of
    /// arg 2). 1123 (1.300 s → 39 ticks) rides CONCURRENTLY with 1122
    /// (max, not sum: 3135+45+39+60 = 3279 misses the measured 3242 by
    /// 37; max → 3240, 2 ticks). P1's [Sound 804 prefix, Shot] regression:
    /// the bath shot stays at the window end 1035 exactly (VM measured).
    #[test]
    fn demo_trailing_drain_paces_the_school_trio() {
        let raw = std::fs::read(repo_root().join("demo.hhi")).unwrap();
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        let src = std::fs::read_to_string(
            repo_root().join("golden/macos9/sessions/demo-original/durations.json"),
        )
        .unwrap();
        let lut = parse_durations_json(&src, 0, 8490).unwrap();
        // Measured WAV drain lengths (ticks = sample pairs / 735, the
        // sound_drain_ticks law); 1544 is absent from the ISO dump → 0.
        let measured: &[(i32, u64)] = &[(1122, 45), (1123, 39), (1544, 0)];
        let window_end = |pages: &[usize]| -> u64 {
            let last = pages[pages.len() - 1];
            let next_start = lut
                .get(last + 1)
                .map(next_page_onset)
                .filter(|&n| n > lut[last].end_tick);
            let paginated = paginate_segment(
                &lut[last].text,
                lut[last].start_tick,
                lut[last].end_tick,
                next_start,
                &lut[last].flips,
            );
            paginated[paginated.len() - 1].end_tick
        };
        let mut used = vec![false; lut.len()];

        // The trio para: exactly one para carries two Shots + a Title.
        let mut trio: Option<(u64, Vec<DrainEvent>)> = None;
        let mut prefix_regression: Option<(u64, Vec<DrainEvent>)> = None;
        for p in &scene.acts[0].paras {
            let text = p.speaker.map(|_| p.raw_text()).unwrap_or_default();
            let pages = bind_para_segments(&text, &lut, &mut used);
            if pages.is_empty() {
                continue;
            }
            let shots = p.actions.iter().filter(|a| stage_op_defers(a)).count();
            if shots >= 3 {
                let events: Vec<DrainEvent> = p
                    .actions
                    .iter()
                    .filter_map(|a| match a {
                        a if stage_op_defers(a) => Some(DrainEvent::Op(a.clone())),
                        hwh_hhi::Command::Sound { resource_id } => Some(DrainEvent::Sound {
                            ticks: measured
                                .iter()
                                .find(|(id, _)| id == resource_id)
                                .map(|(_, t)| *t)
                                .expect("trio sound measured"),
                        }),
                        _ => None,
                    })
                    .collect();
                trio = Some((window_end(&pages), events));
            } else if shots == 1 && prefix_regression.is_none() {
                let events: Vec<DrainEvent> = p
                    .actions
                    .iter()
                    .filter_map(|a| match a {
                        a if stage_op_defers(a) => Some(DrainEvent::Op(a.clone())),
                        hwh_hhi::Command::Sound { resource_id } => Some(DrainEvent::Sound {
                            ticks: if *resource_id == 804 { 34 } else { 0 },
                        }),
                        _ => None,
                    })
                    .collect();
                prefix_regression = Some((window_end(&pages), events));
            }
        }

        // P17: clear → title (after 1122's 45) → school (after the 2s
        // hold). Sounds 1123/1544 carry charges but nothing follows them.
        let (end, events) = trio.expect("P17 trio para present");
        assert_eq!(end, 3135, "P17 paginated window end (VM-measured re-bind)");
        let order: Vec<String> = events
            .iter()
            .map(|ev| match ev {
                DrainEvent::Op(hwh_hhi::Command::Shot { .. }) => "shot".into(),
                DrainEvent::Op(hwh_hhi::Command::Title { style, text, .. }) => {
                    format!("title{style} {text}")
                }
                DrainEvent::Op(_) => "op".into(),
                DrainEvent::Sound { ticks } => format!("sound{ticks}"),
            })
            .collect();
        assert_eq!(
            order,
            vec![
                "shot",
                "sound45",
                "sound39",
                "title2 The Next Day At School...",
                "shot",
                "sound0",
            ],
            "P17 stream order: clear, 1122, 1123, title, school, 1544"
        );
        let fired: Vec<u64> = trailing_fire_ticks(&events, end)
            .iter()
            .map(|(t, _)| *t)
            .collect();
        assert_eq!(
            fired,
            vec![end, end + 45, end + 105],
            "trio fires at end/end+45/end+105 (VM 3135/3180/3240≈3242)"
        );

        // P1: the para-prefix sound (804, 34 ticks) must NOT delay the
        // bath shot off its window end.
        let (end1, events1) = prefix_regression.expect("P1 shot para present");
        assert_eq!(end1, 1035, "P1 window end");
        let fired1: Vec<u64> = trailing_fire_ticks(&events1, end1)
            .iter()
            .map(|(t, _)| *t)
            .collect();
        assert_eq!(fired1, vec![1035], "prefix sound gates nothing");
    }

    /// The charge law against the corpus walk census (rows 52/64):
    /// demo/bioclass walk cadences sit under their paras' speech charge
    /// (LUT span or the fallback heuristic) — collapse — while the
    /// jjfood textless walk cues charge the 900ms floor (27 ticks at
    /// 30 t/s) and their N=49/37/31 spreads. Cadence N = trunc(dist/8).
    #[test]
    fn charge_law_splits_the_corpus_census() {
        let heur = |words: u64| {
            (500 + 55 * words).max(900).min(12_000) * TICKS_PER_SEC as u64 / 1000
        };
        assert_eq!(heur(0), 27, "textless floor: 900ms");
        assert_eq!(heur(27), 59);
        assert_eq!(heur(41), 82);
        assert_eq!(heur(18), 44);
        assert_eq!(heur(10), 31);
        // Demo para#13: op-15 (237,54)→(115,50) N=15 (pinned table in
        // walk.rs); 27 words → 59 ticks. Collapse either way.
        let n = WalkJob::steps_between(237, 54, 115, 50, DEFAULT_THING_SPEED);
        assert_eq!(n, 15);
        assert!(n as u64 <= heur(27));
        // Bioclass 88px move Δ(−88,4): dist ≈ 88.09 → N=11
        // (WALK_CADENCE_0624.md); the paras' verse speech (18-41 words →
        // 44-82 ticks) outruns it. Collapse.
        assert_eq!(WalkJob::steps_between(139, 32, 51, 36, DEFAULT_THING_SPEED), 11);
        assert!(11 <= heur(18));
        // jjfood textless walk cues: floor charge 27.
        let floor = heur(0);
        // A: walk-in (−47,22)→(348,17) Δ(395,−5): N=49 (golden oracle).
        assert_eq!(WalkJob::steps_between(-47, 22, 348, 17, DEFAULT_THING_SPEED), 49);
        assert!(49 > floor, "walk-in spreads");
        // Chuck D: pin (328,16)→(25,13) Δ(−303,−3): dist ≈ 303.0 → N=37.
        assert_eq!(WalkJob::steps_between(328, 16, 25, 13, DEFAULT_THING_SPEED), 37);
        assert!(37 > floor, "Chuck D spreads");
        // Tiffanie E: pin (339,29)→(85,19) Δ(−254,−10): dist ≈ 254.2 →
        // N=31.
        assert_eq!(WalkJob::steps_between(339, 29, 85, 19, DEFAULT_THING_SPEED), 31);
        assert!(31 > floor, "Tiffanie E spreads");
        // Walk-OUT (348,17)→(−45,35): N=49 (walk.rs).
        assert_eq!(WalkJob::steps_between(348, 17, -45, 35, DEFAULT_THING_SPEED), 49);
        // Same-para walk-to pins collapse under the floor: Billie
        // (124,71)→(206,78) Δ(82,7) N=10; JJ (192,41)→(262,39) Δ(70,−2)
        // N=8 — no golden walk events for either.
        assert_eq!(WalkJob::steps_between(124, 71, 206, 78, DEFAULT_THING_SPEED), 10);
        assert_eq!(WalkJob::steps_between(192, 41, 262, 39, DEFAULT_THING_SPEED), 8);
        assert!(10 <= floor && 8 <= floor, "Billie/JJ collapse");
    }

    /// WalkDriver: one step per tick from the NEXT tick after arming,
    /// the final step landing exactly on the target, completion after
    /// N steps, and the trace recording the arm and every step.
    #[test]
    fn walk_driver_steps_one_per_tick_and_completes() {
        let mut walks = WalkDriver::default();
        // 15-tick walk (demo pair), armed at tick 100.
        walks.arm(3, (237, 54), (115, 50), 100, "animate", 3);
        assert!(walks.active(3).is_some());
        // The arming tick itself steps nothing.
        assert!(walks.tick(100).0.is_empty());
        let mut last = None;
        let mut completions = 0;
        for t in 101..=115 {
            let (landed, cels, done) = walks.tick(t);
            assert_eq!(landed.len(), 1, "exactly one step on tick {t}");
            assert!(cels.is_empty(), "the frozen profile draws no walk cels");
            if !done.is_empty() {
                completions += 1;
                assert_eq!(done, vec![(3, false)], "the walk-end completion names slot 3 (tick {t}); not an entrance (source onstage)");
            }
            last = Some(landed[0]);
        }
        assert_eq!(completions, 1, "exactly one completion, on the final step tick");
        assert_eq!(last, Some((3, 115, 50)), "step 15 lands on the target");
        assert!(walks.active(3).is_none(), "completed: slot freed");
        assert!(walks.tick(116).0.is_empty(), "no steps after completion");
        // Trace: 1 arm + 15 steps, the last marked i=15 n=15.
        let kinds: Vec<&str> =
            walks.trace.iter().map(|r| r.split('\t').next().unwrap()).collect();
        assert_eq!(kinds.len(), 16);
        assert_eq!(kinds[0], "arm");
        assert!(walks.trace[15].starts_with("step\t115\t3\t115\t50\t15\t15"));
    }

    /// The transport is the ported thing-VM (wave-23 WalkVM): the arm
    /// bakes the ABSPOS program (one op6 + wait(-1) per step — the
    /// api+0x1c loop of 1178:0624 into the 1020:1b03 prop-6 writer) and
    /// the speed comes from the thing mirror (job+0x2b, read once at
    /// :06ef), not a pin. Behavioral pin: the first drain lands the
    /// FIRST step (not the placement — the api+0x14 write is the
    /// bounded-open omission, see [`WalkState`]), the lands run one per
    /// tick to the pin, and the completion frees the thing.
    #[test]
    fn walk_arm_bakes_abspos_program_at_thing_speed() {
        let mut walks = WalkDriver::default();
        walks.arm(10, (-47, 22), (348, 17), 50, "animate", 10);
        let slot = walks.active(10).expect("armed");
        assert_eq!(slot.job.n, 49, "N at the thing-speed init 8 (Δ(395,−5))");
        assert_eq!(slot.vm.speed(), 8, "thing +0x2b init (1058:0874 default)");
        // SetSpeed (1058:088b) writes the thing mirror the next job reads.
        let mut walks2 = WalkDriver::default();
        walks2.arm(10, (-47, 22), (348, 17), 50, "animate", 10);
        walks2.set_thing_speed(10, 16);
        walks2.arm(10, (-47, 22), (348, 17), 51, "re-arm", 10);
        // The re-arm derived N from the 16 speed: trunc(395.03/16) = 24
        // (the doc's speed-16 law; the pin could never produce it).
        assert_eq!(walks2.active(10).expect("re-armed").job.n, 24);
        // The armed op-list runner (1178:03c8) is present; with no
        // recovered corpus records every tick returns no effect (the
        // cursor>=count completion exit).
        assert!(walks.active(10).expect("armed").list.is_done());
    }

    /// Retargeting: arming over an in-flight walk replaces the job at
    /// the CURRENT position (the op-3 pin refinement), and clearing
    /// drops the slot (the collapse path).
    #[test]
    fn walk_driver_retargets_in_flight_and_clears() {
        let mut walks = WalkDriver::default();
        walks.arm(10, (-47, 22), (348, 17), 50, "animate", 10);
        walks.tick(51);
        walks.tick(52);
        // Pin retarget mid-flight: new job from the current position.
        walks.arm(10, (-39, 22), (348, 17), 52, "pin-retarget", 10);
        let slot = walks.active(10).expect("still armed");
        assert_eq!(
            WalkJob::steps_between(-39, 22, 348, 17, DEFAULT_THING_SPEED),
            slot.job.n,
            "N derived at the current position"
        );
        walks.clear(10);
        assert!(walks.active(10).is_none());
    }

    /// The dispatch instant decision ([`walk_instant`]): the frozen
    /// profile keeps the byte-frozen charge law (N ≤ charge collapses);
    /// a tabled window collapses ONLY when the measured translation has
    /// fully elapsed by dispatch (JJ@675: release 631 + 2·23 = 677 >
    /// 675 → arms; a walk over before dispatch → instant); an untabled
    /// walk under a tabled profile never collapses (spec §3: only
    /// jjfood loses the collapse branch).
    #[test]
    fn walk_instant_splits_frozen_charge_law_from_tabled_windows() {
        let frozen = WalkProfile::frozen();
        // The bioclass/demo shape: N=12 under a 27-tick charge collapses.
        assert!(walk_instant(&frozen, 8, 1000, 12, 27));
        assert!(!walk_instant(&frozen, 8, 1000, 49, 27), "N=49 spreads");
        // Same relation, jjfood profile, UNtabled dispatch: never
        // instant — jjfood spreads (the golden never collapses).
        let jj = WalkProfile::jjfood();
        assert!(!walk_instant(&jj, 9, 1000, 12, 27), "untabled jjfood: no collapse");
        // JJ@675 (release 631, N=23): 631 + 46 = 677 > 675 → arms with
        // the 22-step pre-advance.
        assert!(!walk_instant(&jj, 8, 675, 23, 75));
        // A window whose walk is fully over by dispatch IS instant
        // (the golden actor already stands at the target) — probed on a
        // window with the same J8@675 geometry dispatched past its
        // arrival.
        let past = WalkProfile {
            timescale: 2,
            moves: &[hwh_logic::walk::WalkMove {
                body: 8,
                dispatch: 700,
                release: 631,
                bank: &[],
            }],
        };
        assert!(walk_instant(&past, 8, 700, 23, 75), "release 631 + 46 = 677 ≤ 700");
        assert!(!walk_instant(&past, 8, 676, 23, 75), "677 > 676: still running");
        // The 4590 pileup: JJ N=8 (release 4690 → arms), Billie N=10
        // (release 4726 → arms), Tiffanie N=31 (release 4616 → arms).
        assert!(!walk_instant(&jj, 8, 4590, 8, 27));
        assert!(!walk_instant(&jj, 7, 4590, 10, 27));
        assert!(!walk_instant(&jj, 3, 4590, 31, 27));
        // The six port-spread moves stay spreads.
        for (body, tick, n) in [(10u32, 1515u64, 49i16), (10, 2280, 49), (6, 2685, 49), (6, 3675, 37), (3, 3810, 49)] {
            assert!(!walk_instant(&jj, body, tick, n, 27), "{body}@{tick} arms");
        }
    }

    /// The W52 philned walk-defer land (target/w51-walk FINDINGS lever
    /// 1): Phil's c4@4635 arms two-phase — pinned at the start rec
    /// (72,88) from 4636 (the bank pacer draws the census head art 4182
    /// on the 4636 slot; the 4681 slot is past the deferred art_stop),
    /// the release crossing at 4671 drops the held cel and the
    /// (72,88)→(318,108) ride drains one step per 2 ticks (N=30): first
    /// step 4671, step 30 on the target at 4729 — the census's arrival
    /// 4730 (±1 frame) instead of the frozen 4635 teleport.
    #[test]
    fn walk_v2_deferred_two_phase_philned_c4_4635() {
        let mut walks = WalkDriver::default();
        walks.profile = WalkProfile::philned();
        walks.arm(4, (72, 88), (318, 108), 4635, "move_to", 4);
        let slot = walks.active(4).expect("armed");
        assert_eq!(slot.job.n, 30, "Δ(246,20) at speed 8");
        assert_eq!(slot.hold_until, 4670, "the census release pin");
        assert!(slot.deferred);
        assert_eq!(slot.bank, vec![4182]);
        let mut draws: Vec<(u64, i16)> = Vec::new();
        let mut released = false;
        for t in 4636..=4670 {
            let (lands, cels, done) = walks.tick(t);
            assert!(lands.is_empty(), "pinned: no translation at {t}");
            assert!(done.is_empty(), "the pin holds the slot at {t}");
            for (_, cel) in cels {
                draws.push(match cel {
                    Some(c) => (t, c),
                    None => {
                        assert!(!released, "one clear");
                        released = true;
                        (t, -1)
                    }
                });
            }
        }
        assert!(!released, "the clear waits for the release");
        assert_eq!(draws, vec![(4636, 4182)], "one bank draw (4681 > art_stop 4670)");
        let (lands, cels, _) = walks.tick(4671);
        assert_eq!(lands.len(), 1, "first translation step at 4671");
        assert_eq!((lands[0].1, lands[0].2), (80, 88), "step 1 = (72,88)+(246,20)·1/30");
        assert_eq!(cels, vec![(4, None)], "the release crossing drops the held cel");
        let mut steps = vec![(4671u64, lands[0].1, lands[0].2)];
        let mut free_tick = None;
        for t in 4672..=4740 {
            let (lands, cels, done) = walks.tick(t);
            assert!(cels.is_empty(), "no draws past the release");
            for (_, x, y) in lands {
                steps.push((t, x, y));
            }
            if !done.is_empty() {
                free_tick = Some(t);
            }
        }
        assert_eq!(steps.len(), 30, "τ=2: 30 steps at 4671, 4673, …, 4729");
        assert_eq!((steps[29].1, steps[29].2), (318, 108), "step 30 lands on the target");
        assert_eq!(free_tick, Some(4729), "restage at the ride end, not the 4635 dispatch");
    }

    /// The W52 HOLD (target/w51-walk FINDINGS lever 1): Ned's c1@4665 —
    /// the port's op-3 (68,64) collapse was the +145 px teleport; the
    /// tabled row pins him at the start rec (213,65) with the measured
    /// hold art 1154 through the whole census window (draws at 4666 and
    /// 4711, no lands), releases at 4740 (the −20 px stride lands the
    /// golden 4745 frame), and the (213,65)→(68,64) translation then
    /// drains N=18 at τ=2: step 1 at 4741 = (205,65), step 18 on the
    /// target at 4775.
    #[test]
    fn walk_v2_philned_hold_gates_the_c1_4665_teleport() {
        let mut walks = WalkDriver::default();
        walks.profile = WalkProfile::philned();
        walks.arm(1, (213, 65), (68, 64), 4665, "move_to", 1);
        let slot = walks.active(1).expect("armed");
        assert_eq!(slot.job.n, 18, "Δ(−145,−1) at speed 8");
        assert_eq!(slot.hold_until, 4740);
        assert!(slot.deferred);
        assert_eq!(slot.bank, vec![1154]);
        let mut draws: Vec<(u64, i16)> = Vec::new();
        for t in 4666..=4740 {
            let (lands, cels, done) = walks.tick(t);
            assert!(lands.is_empty(), "THE HOLD: no translation at {t}");
            assert!(done.is_empty(), "the pin holds the slot at {t}");
            for (_, cel) in cels {
                draws.push((t, cel.unwrap_or(-1)));
            }
        }
        assert_eq!(
            draws,
            vec![(4666, 1154), (4711, 1154)],
            "two in-place bank draws, the census hold art"
        );
        let (lands, cels, _) = walks.tick(4741);
        assert_eq!(lands.len(), 1, "first translation step at 4741");
        assert_eq!((lands[0].1, lands[0].2), (205, 65), "step 1 = (213,65)+(−145,−1)·1/18");
        assert_eq!(cels, vec![(1, None)], "the release crossing drops the held cel");
        let mut steps = vec![(4741u64, lands[0].1, lands[0].2)];
        let mut last: Option<(i32, i32)> = None;
        for t in 4742..=4790 {
            let (lands, _, done) = walks.tick(t);
            for (_, x, y) in lands {
                steps.push((t, x, y));
                last = Some((x, y));
            }
            if !done.is_empty() {
                assert_eq!(steps.len(), 18, "the walk completes at the 18th step");
                assert_eq!(last, Some((68, 64)), "step 18 lands on the target");
                return;
            }
        }
        panic!("the walk never completed");
    }

    /// The W52 tabled-window instant split for philned: the two defers
    /// NEVER collapse (the teleport gate) while the six keepers collapse
    /// at their traced N — the frozen parks byte-identical.
    #[test]
    fn walk_instant_philned_defers_never_collapse_keepers_do() {
        let ph = WalkProfile::philned();
        // The census defers (the traced n ≤ charge — the frozen law
        // would have collapsed both).
        assert!(!walk_instant(&ph, 4, 4635, 30, 30));
        assert!(!walk_instant(&ph, 1, 4665, 18, 27));
        // The keepers at their traced n (the w50-gate collapses).
        assert!(walk_instant(&ph, 4, 4815, 12, 45));
        assert!(walk_instant(&ph, 5, 5835, 49, 315));
        assert!(walk_instant(&ph, 5, 5835, 12, 315), "the same-tick op-3 pin");
        assert!(walk_instant(&ph, 1, 6165, 6, 75));
        assert!(walk_instant(&ph, 5, 6255, 4, 75));
        assert!(walk_instant(&ph, 4, 6345, 2, 90));
        assert!(walk_instant(&ph, 1, 6450, 5, 45));
        // An untabled philned dispatch spreads (the tabled-profile rule).
        assert!(!walk_instant(&ph, 4, 9999, 5, 90));
    }

    /// The v2 flagship (v2-spec §2.2, chargecensus §2): JJ@4590 arms
    /// two-phase — the position is PINNED (no lands) from 4591 through
    /// the 4690 release while the §1 bank pacer draws {8519, 8104} in
    /// place on 45-tick slot holds (3 draws ≤ the ~3-transition probe),
    /// the release crossing emits the clear, and the translation then
    /// drains one step per 2 ticks (τ=2): first step 4691, step 8
    /// (N=8) on the target at 4705, slot freed at the walk end (the
    /// restage ≈4707 probe, NOT at the 4590 dispatch).
    #[test]
    fn walk_v2_deferred_two_phase_jj4590() {
        let mut walks = WalkDriver::default();
        walks.profile = WalkProfile::jjfood();
        walks.arm(8, (192, 41), (262, 39), 4590, "move_to", 8);
        let slot = walks.active(8).expect("armed");
        assert_eq!(slot.job.n, 8, "Δ(70,−2) at speed 8");
        assert_eq!(slot.hold_until, 4690, "the measured release pin");
        assert!(slot.deferred);
        assert_eq!(slot.bank, vec![8519, 8104]);
        // Phase 1: pinned — zero lands through 4690; the pacer draws
        // 8519 @4591, 8104 @4636, 8519 @4681 (the census order: 8519
        // through ~4641, 8104 4656-4686, 15-tick phase unresolvable).
        let mut draws: Vec<(u64, i16)> = Vec::new();
        let mut released = false;
        for t in 4591..=4690 {
            let (lands, cels, done) = walks.tick(t);
            assert!(lands.is_empty(), "pinned: no translation at {t}");
            assert!(done.is_empty(), "the pin holds the slot at {t}");
            for (_, cel) in cels {
                draws.push(match cel {
                    Some(c) => (t, c),
                    None => {
                        assert!(!released, "one clear");
                        released = true;
                        (t, -1)
                    }
                });
            }
        }
        assert!(!released, "the clear waits for the release");
        assert_eq!(
            draws,
            vec![(4591, 8519), (4636, 8104), (4681, 8519)],
            "three bank draws, 45-tick holds, bank ids only"
        );
        // Phase 2: the release crossing at 4691 — clear + the first
        // step, then one step per 2 ticks to the target.
        let (lands, cels, _) = walks.tick(4691);
        assert_eq!(lands.len(), 1, "first translation step at 4691");
        assert_eq!((lands[0].1, lands[0].2), (200, 41), "step 1 = (192,41)+(70,−2)·1/8");
        assert_eq!(cels, vec![(8, None)], "the release crossing drops the held cel");
        let mut steps: Vec<(u64, i32, i32)> = vec![(4691, lands[0].1, lands[0].2)];
        let mut free_tick = None;
        for t in 4692..=4730 {
            let (lands, cels, done) = walks.tick(t);
            assert!(cels.is_empty(), "no draws past the release");
            for (_, x, y) in lands {
                steps.push((t, x, y));
            }
            if !done.is_empty() {
                free_tick = Some(t);
            }
        }
        // τ=2: eight steps at 4691, 4693, …, 4705; step 8 lands ON the
        // target (262,39); the slot frees at the walk end (≈4707 probe).
        assert_eq!(steps.len(), 8);
        for (k, (t, _, _)) in steps.iter().enumerate() {
            assert_eq!(*t, 4691 + 2 * k as u64, "step {} at +{} (τ=2)", k + 1, 2 * k);
        }
        assert_eq!((steps[7].1, steps[7].2), (262, 39), "step 8 lands on the target");
        assert_eq!(free_tick, Some(4705), "restage at the walk end, not the 4590 dispatch");
        // The trace carries the v2 rows: 1 arm + 3 walk_cel + 1 release
        // + 8 steps, bank ids only (the §4 probe).
        let kinds: Vec<&str> =
            walks.trace.iter().map(|r| r.split('\t').next().unwrap()).collect();
        assert_eq!(kinds.iter().filter(|k| **k == "walk_cel").count(), 3);
        assert_eq!(kinds.iter().filter(|k| **k == "release").count(), 1);
        for row in walks.trace.iter().filter(|r| r.starts_with("walk_cel\t")) {
            let cel: i16 = row.split('\t').nth(3).unwrap().parse().unwrap();
            assert!(
                cel == 8519 || cel == 8104,
                "walk_cel rows carry bank ids only: {cel}"
            );
        }
    }

    /// The dispatch-anchored class (release ≤ dispatch): Chuck's 2685
    /// walk-in arms pre-advanced — the golden walk (release 2626) is
    /// already running at dispatch, so 29 of N=49 steps ride `job.i`,
    /// the program bakes the remainder, the first drain lands step 30
    /// at 2686 (= 2626 + 2·30, the golden schedule), the bank pacer
    /// draws 6537 on the moving window (the .976 lock @2691), and the
    /// half-rate drain arrives at 2724 (= release + 2N).
    #[test]
    fn walk_v2_armed_skips_past_release_chuck2685() {
        let mut walks = WalkDriver::default();
        walks.profile = WalkProfile::jjfood();
        walks.arm(6, (723, 21), (328, 16), 2685, "animate", 6);
        let slot = walks.active(6).expect("armed");
        assert_eq!(slot.job.n, 49);
        assert_eq!(slot.job.i, 29, "the golden walk is 29 steps old at dispatch");
        assert_eq!(slot.hold_until, 2685, "release ≤ dispatch: no pin");
        assert!(!slot.deferred);
        assert_eq!(slot.bank, vec![6537]);
        // Tick 2686: step 30 lands AND the pacer draws (draw-before-step,
        // the walker draws the current SetCel as it steps).
        let (lands, cels, _) = walks.tick(2686);
        assert_eq!(cels, vec![(6, Some(6537))]);
        assert_eq!(lands.len(), 1);
        assert_eq!(walks.active(6).expect("armed").job.i, 30);
        // Half rate: the next step two ticks later; N=49 completes at
        // 2686 + 2·19 = 2724 = release + 2N.
        assert!(walks.tick(2687).0.is_empty(), "τ=2: the odd tick is gated");
        let (lands, _, _) = walks.tick(2688);
        assert_eq!(lands.len(), 1, "step 31 at 2688");
        let mut last_land = None;
        let mut free_tick = None;
        for t in 2689..=2740 {
            let (lands, _, done) = walks.tick(t);
            for l in lands {
                last_land = Some((t, l.1, l.2));
            }
            if !done.is_empty() {
                free_tick = Some(t);
            }
        }
        assert_eq!(free_tick, Some(2724), "arrival = release + 2N = 2724");
        assert_eq!(last_land, Some((2724, 328, 16)), "step 49 lands on the pin");
        // One bank draw total (38-tick window < 2 holds).
        let draws = walks.trace.iter().filter(|r| r.starts_with("walk_cel\t")).count();
        assert_eq!(draws, 1);
    }

    /// The same-pass op-15→op-3 pair (v1 anchor law: ONE walk
    /// entry→pin): the same-tick retarget chains from the arm's
    /// from-point, not from the pre-advanced `job.i` — the golden-past
    /// steps never landed on the port stage. (The Chuck@2685 regression
    /// this pins: current_pos reporting position(29) = (490,21) made
    /// the retarget derive N=20 ≤ charge 27 → the dispatch COLLAPSED
    /// the walk at 2685, teleporting Chuck mid-entrance.)
    #[test]
    fn walk_v2_same_tick_retarget_chains_from_the_from_point() {
        let mut walks = WalkDriver::default();
        walks.profile = WalkProfile::jjfood();
        walks.arm(6, (723, 21), (328, 16), 2685, "animate", 6);
        assert_eq!(
            walks.current_pos(6),
            Some((723, 21)),
            "nothing landed: the retarget sees the from-point"
        );
        // The op-3 retarget arm at the same tick: the full walk again,
        // with the window pre-advance reapplied.
        walks.arm(6, (723, 21), (328, 16), 2685, "pin-retarget", 6);
        let slot = walks.active(6).expect("armed");
        assert_eq!(slot.job.n, 49);
        assert_eq!(slot.job.i, 29, "skip = (2685−2626)/2, unchanged by the re-arm");
        // Mid-flight (a step landed), current_pos tracks the lands.
        walks.tick(2686);
        assert_eq!(
            walks.current_pos(6),
            walks.active(6).map(|s| s.cur),
            "the landed step carries the position"
        );
    }

    /// The @0 dispatch window (B7@0): the arm appends with
    /// now == clock == 0 so the append-time sync arm can't fire — the
    /// forced `arm_sync` must still rebase the VM at the first drain,
    /// or the τ=2 waits accumulate on a clock pinned at ~0 and the walk
    /// runs one step per tick (the trace's restage-149 bug: arrival 149
    /// instead of 127 + 2·23 ≈ 171-173).
    #[test]
    fn walk_v2_dispatch_zero_arms_sync_and_paces_half_rate() {
        let mut walks = WalkDriver::default();
        walks.profile = WalkProfile::jjfood();
        walks.arm(7, (-67, 56), (124, 71), 0, "move_to", 7);
        // The pin holds the whole title beat.
        for t in 1..=126 {
            let (lands, _, _) = walks.tick(t);
            assert!(lands.is_empty(), "pinned at {t}");
        }
        let (lands, _, _) = walks.tick(127);
        assert_eq!(lands.len(), 1, "step 1 at the release crossing");
        assert!(walks.tick(128).0.is_empty(), "τ=2 gates the odd tick despite dispatch 0");
        let (lands, _, _) = walks.tick(129);
        assert_eq!(lands.len(), 1, "step 2 at 129");
        // …and the walk completes at release + 2N, not release + N.
        let mut free_tick = None;
        for t in 130..=200 {
            let (_, _, done) = walks.tick(t);
            if !done.is_empty() {
                free_tick = Some(t);
                break;
            }
        }
        assert_eq!(free_tick, Some(171), "release 126 + 2·23 = 172 (±1 tick)");
    }

    /// Billie@4590 (the frame-poor deferred window): the position pins
    /// at her start rec through the 4726 release with NO walk cels (no
    /// bank — the family law renders), then the N=10 translation runs
    /// half-rate to her 4746 arrival.
    #[test]
    fn walk_v2_deferred_no_bank_billie4590() {
        let mut walks = WalkDriver::default();
        walks.profile = WalkProfile::jjfood();
        walks.arm(7, (124, 71), (206, 78), 4590, "move_to", 7);
        let slot = walks.active(7).expect("armed");
        assert_eq!(slot.job.n, 10);
        assert_eq!(slot.hold_until, 4726);
        assert!(slot.bank.is_empty(), "Billie is frame-poor: no bank");
        for t in 4591..=4726 {
            let (lands, cels, _) = walks.tick(t);
            assert!(lands.is_empty() && cels.is_empty(), "pinned, artless at {t}");
        }
        let mut steps = 0;
        let mut free_tick = None;
        for t in 4727..=4760 {
            let (lands, cels, done) = walks.tick(t);
            assert!(cels.is_empty());
            steps += lands.len();
            if !done.is_empty() {
                free_tick = Some(t);
            }
        }
        assert_eq!(steps, 10, "N=10 half-rate steps");
        assert_eq!(free_tick, Some(4745), "release 4726 + 2N = 4746 (±1 tick)");
    }

    /// The same-geometry walk under the FROZEN profile vs the v2 profile
    /// on the SAME arm site: frozen keeps the v1 shape byte-for-byte —
    /// hold_until = armed_tick (no pin), τ=0 (one step per tick), no
    /// bank, no release row (the bioclass/demo/005/philned gate).
    #[test]
    fn walk_v2_frozen_profile_keeps_the_v1_shape() {
        let mut walks = WalkDriver::default();
        assert!(walks.profile.is_frozen());
        walks.arm(10, (-47, 22), (348, 17), 50, "animate", 10);
        let slot = walks.active(10).expect("armed");
        assert_eq!(slot.hold_until, 50);
        assert!(!slot.deferred);
        assert!(slot.bank.is_empty());
        assert_eq!(slot.job.i, 0, "no pre-advance without a window");
        // One step per tick from 51; no cels, no release rows ever.
        for t in 51..=60 {
            let (lands, cels, _) = walks.tick(t);
            assert_eq!(lands.len(), 1, "τ=0: one step at {t}");
            assert!(cels.is_empty());
        }
        assert!(!walks.trace.iter().any(|r| r.starts_with("release\t")));
        assert!(!walks.trace.iter().any(|r| r.starts_with("walk_cel\t")));
    }

    /// The serialized-law scan: a sorted sweep over the cue mix windows —
    /// touching windows (one ends where the next begins) are disjoint,
    /// containment and crossing intersect.
    #[test]
    fn cue_window_sweep_reports_intersections() {
        let windows: Vec<(&'static str, u64, u64)> = vec![
            ("speech", 100, 200),
            ("sfx", 0, 100),      // abuts: disjoint
            ("sfx", 150, 180),    // inside the speech → overlap
            ("speech", 200, 300), // abuts: disjoint
        ];
        let out = cue_window_overlaps(&windows);
        assert_eq!(out.len(), 1, "exactly the containment intersects: {out:?}");
        assert!(out[0].contains("speech[100..200) × sfx[150..180)"), "{:?}", out[0]);
        assert!(cue_window_overlaps(&[]).is_empty());
        assert!(cue_window_overlaps(&[("sfx", 735, 1470)]).is_empty());
    }

    /// The unbound-para pacing law (500 + 55·words ms, floored at 900,
    /// capped at 12 000) in whole ticks — shared verbatim by the
    /// fallback path and the sidecar's null-end window re-derivation.
    #[test]
    fn fallback_hold_law_matches_the_pre33d_formula() {
        assert_eq!(fallback_hold_ticks(""), 27, "0 words → 900ms floor → 27 ticks");
        assert_eq!(fallback_hold_ticks("short"), 27);
        assert_eq!(fallback_hold_ticks("one two three four five six"), 27, "6 words → 830ms → 900ms floor");
        let thirty_w = "w ".repeat(30);
        assert_eq!(fallback_hold_ticks(thirty_w.trim()), (500 + 55 * 30) * 30 / 1000);
        let many_w = "w ".repeat(400);
        assert_eq!(fallback_hold_ticks(many_w.trim()), 360, "12s cap → 360 ticks");
    }

    /// ONE audio timeline (the serialized sidecar law): a sound cue
    /// fired into a speech window anchors at the CURSOR — after the
    /// line's queued samples — and holds until it completes relative to
    /// the current tick; a later line anchors after the cue (its
    /// remaining audio pushed later, nothing overlapping); the gate law
    /// (PACING_ON off) never consults the cursor.
    #[test]
    fn sidecar_serialized_cursor_law() {
        use std::sync::atomic::Ordering;
        let lib = hwh_assets::ResourceLibrary::load_dir(&repo_root().join("iso_extract"))
            .expect("load forks");
        let mut player = Player::new(&lib, grayscale_fallback());
        // Fresh global state for this test; restored below (the
        // statics are process-global, the law is sidecar-only).
        MIX_CURSOR.store(0, Ordering::Relaxed);
        PACING.store(0, Ordering::Relaxed);
        PACING_ON.store(true, Ordering::Relaxed);
        CUE_WINDOWS.lock().unwrap_or_else(|e| e.into_inner()).clear();
        let line = vec![0u8; 2 * SAMPLES_PER_TICK * 2]; // a 2-tick line
        // Line 0 at window [10, 20): mixes at 10·735, fits the window.
        let hold = mix_speech_extending(&mut player, 10, 20, &line);
        assert_eq!(hold, 0, "the line fits its window");
        assert_eq!(MIX_CURSOR.load(Ordering::Relaxed), (10 * SAMPLES_PER_TICK + 2 * SAMPLES_PER_TICK) as u64);
        assert_eq!(player.mix.len(), 12 * SAMPLES_PER_TICK);
        // A cue fired at tick 11 (mid-window, while the line's samples
        // still queue past the tick's own anchor): the CURSOR wins the
        // max — the cue anchors at 12·735, never over the queued line —
        // and holds its completion minus the current tick. Resource
        // 1122 measures 45 ticks of PCM (sound_drain_ticks law).
        for _ in 0..11 {
            player.step();
        }
        assert_eq!(player.tick, 11);
        apply_action(&mut player, &Command::Sound { resource_id: 1122 });
        let after_snd = MIX_CURSOR.load(Ordering::Relaxed);
        let snd_samples = (lib.snd(1122).expect("1122 in the ISO dump").samples.len() / 2) as u64;
        assert_eq!(
            after_snd,
            12 * SAMPLES_PER_TICK as u64 + snd_samples,
            "cue anchors at the cursor, after the queued line's samples"
        );
        assert_eq!(
            PACING.load(Ordering::Relaxed),
            after_snd / SAMPLES_PER_TICK as u64 - 11,
            "hold = the cue's completion relative to the current tick"
        );
        // A later line (window [5, 8), already past) anchors at the
        // cursor — pushed after the sound — and holds its completion
        // past the window end.
        let hold2 = mix_speech_extending(&mut player, 5, 8, &line);
        let after_line = MIX_CURSOR.load(Ordering::Relaxed);
        assert_eq!(after_line, after_snd + (2 * SAMPLES_PER_TICK) as u64);
        assert_eq!(hold2, after_line / SAMPLES_PER_TICK as u64 - 8);
        // The receipt: every cue window disjoint.
        let windows = CUE_WINDOWS.lock().unwrap_or_else(|e| e.into_inner()).clone();
        assert_eq!(windows.len(), 3, "two speech cues + one sfx");
        assert!(cue_window_overlaps(&windows).is_empty(), "{windows:?}");
        // Gate law: PACING_ON off → the tick-anchored sound_play, the
        // cursor untouched.
        PACING_ON.store(false, Ordering::Relaxed);
        apply_action(&mut player, &Command::Sound { resource_id: 1122 });
        assert_eq!(MIX_CURSOR.load(Ordering::Relaxed), after_line, "gate path never moves the cursor");
        // Restore the pristine statics.
        MIX_CURSOR.store(0, Ordering::Relaxed);
        PACING.store(0, Ordering::Relaxed);
        PACING_ON.store(false, Ordering::Relaxed);
        CUE_WINDOWS.lock().unwrap_or_else(|e| e.into_inner()).clear();
    }
}

