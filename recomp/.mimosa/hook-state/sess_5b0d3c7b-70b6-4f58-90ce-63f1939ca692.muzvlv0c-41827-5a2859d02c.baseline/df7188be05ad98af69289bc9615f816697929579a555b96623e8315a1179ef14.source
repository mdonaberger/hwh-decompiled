//! play_hhi — headless playback of a real `.hhi` play (the ticket 017
//! pipeline, demo.hhi as the test play):
//!
//!   parse → compile → place cast → dispatch paras over ticks →
//!   frames/ PNGs + audio.wav + events.jsonl + meta.toml (goldencap format)
//!
//! Timing: 30 ticks/sec. Speech duration heuristic (no golden LUT for
//! demo.hhi yet): 500 ms + 55 ms/word, min 900 ms. Sounds mix offline.
//!
//! Usage: cargo run -p hwh-app --bin play_hhi -- <play.hhi> <session_dir> [--fps N]

use hwh_assets::pngenc;
use hwh_hhi::parse;
use hwh_host::player::{Player, STAGE_H, STAGE_W, TICKS_PER_SEC};
use hwh_logic::dispatch::HostDispatch;
use hwh_logic::tokens::SceneToken;
use std::path::{Path, PathBuf};

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let (script, out_dir) = (args[1].clone(), args[2].clone());
    let frame_fps: u32 = args
        .iter()
        .position(|a| a == "--fps")
        .and_then(|i| args.get(i + 1))
        .and_then(|s| s.parse().ok())
        .unwrap_or(10);
    // Duration LUT: TSV of `dur_seconds \t text` (from a golden capture's
    // caption spans). Matched by normalized text prefix at speak time.
    // --no-actors: pre-baked scenes (BioClass/Demo) carry their cast inside
    // the background image; sprite placement is for user-built scenes.
    let no_actors = args.iter().any(|a| a == "--no-actors");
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
    let lut: Vec<(String, u64)> = args
        .iter()
        .position(|a| a == "--lut")
        .and_then(|i| args.get(i + 1))
        .map(|p| std::fs::read_to_string(p).expect("read lut"))
        .map(|s| {
            s.lines()
                .filter_map(|l| {
                    let (d, t) = l.split_once('\t')?;
                    Some((t.trim().to_string(), (d.trim().parse::<f64>().ok()? * 1000.0) as u64))
                })
                .collect()
        })
        .unwrap_or_default();
    if !lut.is_empty() {
        println!("LUT loaded: {} entries", lut.len());
    }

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

    let mut player = Player::new(&lib, pal);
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
        player.bg_override = true;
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
    for (i, &cid) in placed.iter().enumerate() {
        let body = scene
            .play
            .char_by_slot(cid)
            .map(|c| c.body_type)
            .unwrap_or(0);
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
            z: i as i32,
            visible: false,
            pose: 1,
        });
        player.log(&format!("cast {cid} body={body} (offstage) z={i}"));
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

    // ── Playback walk: dispatch each act's paras; speech holds ticks.
    let words = |t: &str| t.split_whitespace().count() as u64;
    let mut total_ticks: u64 = 0;
    let frames_every = TICKS_PER_SEC / frame_fps.max(1);
    let mut frames: Vec<Vec<u8>> = Vec::new();
    let mut frame_events: Vec<(u64, usize)> = Vec::new();

    for (ai, act) in scene.acts.iter().enumerate() {
        player.log(&format!("act {ai} begin ({} paras)", act.paras.len()));
        for (pi, para) in act.paras.iter().enumerate() {
            // stage actions for this para
            dispatch_actions(&mut player, &scene, ai, pi);
            // speech holds the timeline
            if let Some(cid) = para.speaker {
                let text = para.raw_text();
                if text.trim().is_empty() {
                    continue;
                }
                player.speak_start(cid, &text);
                let heuristic = (500 + 55 * words(&text)).max(900).min(12_000);
                // LUT match: normalized 40-char prefix of the spoken text.
                // LUT keys match on the first 3 words (captions may cover
                // only part of a long scrolling line).
                let norm = |t: &str| -> String {
                    t.split_whitespace()
                        .take(3)
                        .collect::<Vec<_>>()
                        .join(" ")
                        .to_lowercase()
                };
                let key = norm(&text);
                let dur = lut
                    .iter()
                    .find(|(t, _)| norm(t) == key)
                    .map(|(_, d)| *d)
                    .unwrap_or(heuristic);
                let ticks = dur * TICKS_PER_SEC as u64 / 1000;
                for _ in 0..ticks {
                    if player.tick % frames_every as u64 == 0 {
                        player.render();
                        frame_events.push((player.tick, frames.len()));
                        frames.push(player.buffers.final_frame.pixels.clone());
                    }
                    player.step();
                }
                player.speak_stop(cid);
                total_ticks += ticks;
            } else {
                // pure stage direction: 6 ticks settle
                for _ in 0..6 {
                    if player.tick % frames_every as u64 == 0 {
                        player.render();
                        frame_events.push((player.tick, frames.len()));
                        frames.push(player.buffers.final_frame.pixels.clone());
                    }
                    player.step();
                }
                total_ticks += 6;
            }
            let _ = pi;
        }
        player.log(&format!("act {ai} end"));
    }
    let _ = total_ticks;

    // ── Write session
    let out = Path::new(&out_dir);
    std::fs::create_dir_all(out.join("frames")).unwrap();
    for (i, px) in frames.iter().enumerate() {
        let p = out.join(format!("frames/{:06}.png", i + 1));
        assert!(pngenc::write_indexed(&p, px, STAGE_W, STAGE_H, &player.pal, None));
    }
    player.write_wav(&out.join("audio.wav")).unwrap();
    let mut meta = String::new();
    meta.push_str(&format!("name = \"{}\"\n", Path::new(&script).file_name().unwrap().to_string_lossy()));
    meta.push_str(&format!("source = \"{}\"\n", script));
    meta.push_str(&format!("fps = \"{frame_fps}\"\n"));
    meta.push_str(&format!("ticks = \"{}\"\n", player.tick));
    meta.push_str("tick_rate = \"30\"\n");
    meta.push_str("stage = \"640x320\"\n");
    std::fs::write(out.join("meta.toml"), meta).unwrap();
    let mut ev = String::new();
    for (t, m) in &player.events {
        ev.push_str(&format!("{{\"tick\":{},\"event\":\"{}\"}}\n", t, m.replace('"', "'")));
    }
    for (tick, fi) in &frame_events {
        ev.push_str(&format!("{{\"tick\":{},\"event\":\"frame\",\"frame\":{}}}\n", tick, fi + 1));
    }
    std::fs::write(out.join("events.jsonl"), ev).unwrap();
    println!(
        "session: {} frames, {} ticks ({:.1}s), {} events -> {}",
        frames.len(),
        player.tick,
        player.tick as f64 / TICKS_PER_SEC as f64,
        player.events.len(),
        out.display()
    );
}

/// Dispatch one para's stage actions (index-based; dispatcher::dispatch_act
/// walks whole acts — this walks a single para).
fn dispatch_actions(player: &mut Player, scene: &SceneToken, ai: usize, pi: usize) {
    use hwh_hhi::Command;
    let act = &scene.acts[ai];
    let para = &act.paras[pi];
    for action in &para.actions {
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
            Command::Sound { resource_id } => player.sound_play(*resource_id),
            Command::Shot { fields } => player.shot(fields),
            Command::Title { style, text } => player.title(*style, text),
            Command::Beat { beat } => player.beat(*beat),
            Command::WordReplace { .. } | Command::Speak { .. } => {}
            Command::Unknown { opcode, args } => {
                player.log(&format!("unknown-op {opcode} {args:?}"));
            }
        }
    }
}

/// Split into sentence pages on ". " / "! " / "? " boundaries (keeps the
/// punctuation; skips common abbreviations), matching the original's
/// caption pagination.
fn split_sentences(text: &str) -> Vec<String> {
    let mut out = Vec::new();
    let mut cur = String::new();
    let chars: Vec<char> = text.chars().collect();
    let mut i = 0;
    while i < chars.len() {
        let c = chars[i];
        cur.push(c);
        if (c == '.' || c == '!' || c == '?')
            && i + 1 < chars.len()
            && chars[i + 1] == ' '
            && cur.trim().len() > 2
        {
            let words: Vec<&str> = cur.split_whitespace().collect();
            let last = words.last().copied().unwrap_or("");
            if !matches!(last, "Mr." | "Mrs." | "Dr." | "Ms.") {
                out.push(cur.clone());
                cur.clear();
            }
        }
        i += 1;
    }
    if !cur.trim().is_empty() {
        out.push(cur);
    }
    out
}
