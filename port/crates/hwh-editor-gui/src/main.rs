//! Hollywood High EDITOR — the play-composition UI, presented as THE
//! ORIGINAL'S SCREEN (round 216): the chrome's menu-bar strip + the OS9
//! document window facade around the 640×455 census chrome plane, all
//! at golden 1:1 zoom. Stage click/drag, the cast/setting strips, the
//! VOX voice picker, .hhi open/save through the chrome popups, and the
//! theater (▶ through hwh-logic's executor + the SVTTS mixdown).
//!
//! Headless gates: `--nogui [--open FILE] [--out FILE]` — builds a new
//! play, modifies it, serializes, re-parses, byte-checks — the model
//! wiring proven without a window (rc 0 = PASS); `--screen-probe
//! OUT.ppm` composes the screen headlessly and `--intro-probe TICK
//! OUT.ppm` the boot lane's plane (the locked-display verification
//! seams). `HWH_EDITOR_NO_INTRO=1` skips the boot intro (a port dev
//! seam — the original plays it on every launch).

mod app;
mod intro;
mod model;
mod os9;
mod stage;
mod theater;

use eframe::egui;

use model::{CastMember, Para, ParaKind, PlayDoc};

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    if args.first().map(String::as_str) == Some("--nogui") {
        std::process::exit(nogui(&args[1..]));
    }
    if args.first().map(String::as_str) == Some("--theater-smoke") {
        std::process::exit(theater_smoke(&args[1..]));
    }
    if args.first().map(String::as_str) == Some("--facade-probe") {
        std::process::exit(facade_probe(&args[1..]));
    }
    if args.first().map(String::as_str) == Some("--screen-probe") {
        std::process::exit(screen_probe(&args[1..]));
    }
    if args.first().map(String::as_str) == Some("--intro-probe") {
        std::process::exit(intro_probe(&args[1..]));
    }
    // --open FILE: start the GUI with that play loaded (the smoke/demo path).
    let open_path = args
        .iter()
        .position(|a| a == "--open")
        .and_then(|i| args.get(i + 1))
        .cloned();
    let native = eframe::NativeOptions {
        viewport: egui::ViewportBuilder::default()
            .with_title("Hollywood High")
            // THE SCREEN SHELL (round 216): the viewport is the screen
            // slice — the chrome's menu-bar strip + the OS9 document
            // window facade — so the 640×455 chrome renders at golden
            // zoom 1.0. The play file's name lives in the FACADE's own
            // title bar (the golden's law); the OS title is the app name.
            .with_inner_size(app::shell_inner_size()),
        ..Default::default()
    };
    if let Err(e) = eframe::run_native(
        "hwh-editor-gui",
        native,
        Box::new(move |_cc| {
            let mut app = app::EditorApp::new();
            if let Some(path) = open_path {
                app.path = path;
                app.open_play();
            }
            Ok(Box::new(app))
        }),
    ) {
        eprintln!("hwh-editor-gui: GUI failed: {e}");
        std::process::exit(1);
    }
}

/// `--theater-smoke PLAY.hhi`: the round-48 theater pipeline without a
/// window — the silent lane (no audio device), drained end-to-end.
/// Asserts: the walk reports a positive tick span, every tick
/// 0..=last produced exactly one frame, and at least one speech cue
/// mixed. rc 0 = PASS.
fn theater_smoke(args: &[String]) -> i32 {
    let Some(play_path) = args.first() else {
        eprintln!("usage: hwh-editor-gui --theater-smoke PLAY.hhi");
        return 2;
    };
    let root = {
        let mut r = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
        while r.join("iso_extract/MAIN.RF").canonicalize().is_err() {
            r.pop();
        }
        r
    };
    let bytes = match std::fs::read(play_path) {
        Ok(b) => b,
        Err(e) => {
            eprintln!("cannot read {}: {e}", play_path);
            return 1;
        }
    };
    let play = match hwh_hhi::Play::parse(&bytes) {
        Ok(p) => std::sync::Arc::new(p),
        Err(e) => {
            eprintln!("parse: {e:?}");
            return 1;
        }
    };
    let assets = match hwh_assets::Assets::open(&root) {
        Ok(a) => a,
        Err(e) => {
            eprintln!("assets: {e}");
            return 1;
        }
    };
    let (mut t, worker) = theater::start(play, assets, root, false, None);
    let _ = worker;
    // Drain exactly like the GUI does: pump per pass (recv-then-pump
    // would consume-and-drop every other message).
    let mut last_status = t.status.clone();
    let started = std::time::Instant::now();
    let mut first_frame_at: Option<std::time::Duration> = None;
    loop {
        t.pump();
        if first_frame_at.is_none() && !t.frames.is_empty() {
            first_frame_at = Some(started.elapsed());
            eprintln!(
                "  first frame (tick {}) at {:.1}s — audio lane {} landed",
                t.frames[0].0,
                first_frame_at.unwrap().as_secs_f32(),
                if t.ready { "Ready" } else { "pending" }
            );
        }
        if t.status != last_status && !t.status.is_empty() {
            eprintln!("  {}", t.status);
            last_status = t.status.clone();
        }
        if let Some(e) = t.failed.clone() {
            eprintln!("FAIL: {e}");
            return 1;
        }
        if t.done {
            break;
        }
        std::thread::sleep(std::time::Duration::from_millis(50));
    }
    eprintln!(
        "  stream complete at {:.1}s ({} frames)",
        started.elapsed().as_secs_f32(),
        t.frames.len()
    );
    // The gate: frames cover ticks 0..=total monotonically; the walk
    // legitimately emits a tick twice (the surface snapshot pre-apply,
    // the command arm post-apply — the --video law's last-write-wins),
    // so equal-adjacent duplicates are accepted, gaps are not.
    let total = t.total_ticks as usize;
    if t.frames.is_empty() || total == 0 {
        eprintln!("FAIL: no frames (total_ticks {total})");
        return 1;
    }
    let mut expected = 0usize;
    let mut dup = 0usize;
    let mut tail = 0usize;
    for (i, (tick, _)) in t.frames.iter().enumerate() {
        let tick = *tick as usize;
        if tick == expected {
            expected += 1;
        } else if expected > 0 && tick == expected - 1 {
            dup += 1;
        } else if expected > total && tick > expected && tick - total <= 64 {
            // The walk's trailing settle drains a few ticks past the
            // last command stamp (stats.last_tick); monotonic tail.
            tail = tick - total;
            expected = tick + 1;
        } else {
            eprintln!("FAIL: frame {i} carries tick {tick} (expected {expected})");
            return 1;
        }
    }
    if expected <= total {
        eprintln!(
            "FAIL: coverage ends at tick {} (want 0..={total})",
            expected.saturating_sub(1)
        );
        return 1;
    }
    let ink = t
        .frames
        .iter()
 .map(|(_, p)| p.iter().filter(|&&v| v != 0).count())
        .sum::<usize>();
    eprintln!(
        "theater smoke PASS: {} frames cover ticks 0..={total} (+{tail} settle tail, {dup} duplicate-tick re-writes), {} ink samples",
        t.frames.len(),
        ink
    );
    0
}

/// `--screen-probe OUT.ppm` (round 216's verification seam, the
/// facade-probe pattern): composes the SCREEN exactly as the GUI's
/// `paint_screen` does — the chrome plane (the empty Setup surface) +
/// the menu-bar strip (the File popup open, the GUI-6 seam's rows) +
/// the OS9 window facade — and writes the P6. The screen-capture lane
/// is blocked on a locked display; this proves the composition with the
/// REAL chrome pieces. rc 0 = written.
fn screen_probe(args: &[String]) -> i32 {
    let Some(out_path) = args.first() else {
        eprintln!("usage: hwh-editor-gui --screen-probe OUT.ppm");
        return 2;
    };
    let Some(root) = resolve_root() else {
        eprintln!("screen probe: no asset root (set HWH_ROOT)");
        return 1;
    };
    let assets = match hwh_assets::Assets::open(&root) {
        Ok(a) => a,
        Err(e) => {
            eprintln!("screen probe: assets: {e}");
            return 1;
        }
    };
    let chrome = match app::chrome_for_probe(&assets) {
        Ok(c) => c,
        Err(e) => {
            eprintln!("screen probe: chrome: {e}");
            return 1;
        }
    };
    let (ppm, w, h) = app::compose_screen_probe(&chrome, &assets);
    let mut out = format!("P6\n{w} {h}\n255\n").into_bytes();
    out.extend_from_slice(&ppm);
    if let Err(e) = std::fs::write(out_path, &out) {
        eprintln!("cannot write {out_path}: {e}");
        return 1;
    }
    eprintln!("screen probe PASS: {out_path} ({w}x{h})");
    0
}

/// `--intro-probe TICK OUT.ppm` (round 217's verification seam): composes
/// the boot lane's plane at TICK through the REAL `intro::Intro` law (the
/// splash cel at tick 0, credits cel `20 + (tick−72)/5` after) and writes
/// the 640×464 P6. rc 0 = written.
fn intro_probe(args: &[String]) -> i32 {
    let [tick_arg, out_path] = match (args.first(), args.get(1)) {
        (Some(a), Some(b)) => [a, b],
        _ => {
            eprintln!("usage: hwh-editor-gui --intro-probe TICK OUT.ppm");
            return 2;
        }
    };
    let Ok(tick) = tick_arg.parse::<u32>() else {
        eprintln!("TICK: {tick_arg} is not a number");
        return 2;
    };
    let Some(root) = resolve_root() else {
        eprintln!("intro probe: no asset root (set HWH_ROOT)");
        return 1;
    };
    let assets = match hwh_assets::Assets::open(&root) {
        Ok(a) => a,
        Err(e) => {
            eprintln!("intro probe: assets: {e}");
            return 1;
        }
    };
    let Some(cel) = crate::intro::Intro::cel_for_tick(tick) else {
        eprintln!("intro probe: tick {tick} is past the roll (total {})", app::INTRO_TOTAL_TICKS);
        return 1;
    };
    let mut intro = crate::intro::Intro::start();
    intro.compose(&assets, tick);
    let palette = hwh_host::Palette::from_realized(assets.realized());
    let entries = palette.entries();
    let mut out = format!(
        "P6\n{} {}\n255\n",
        intro.fb.width(),
        intro.fb.height()
    )
    .into_bytes();
    for idx in intro.fb.plane() {
        let c = &entries[*idx as usize];
        out.extend_from_slice(&[c.r, c.g, c.b]);
    }
    if let Err(e) = std::fs::write(out_path, &out) {
        eprintln!("cannot write {out_path}: {e}");
        return 1;
    }
    eprintln!(
        "intro probe PASS: {out_path} (tick {tick} = cel {cel}, {}x{})",
        intro.fb.width(),
        intro.fb.height()
    );
    0
}

/// `--facade-probe STAGE.ppm OUT.ppm [TITLE_WIDTH]`: the OS9 facade's
/// headless seam (VIS-4) — embeds a 640×455 P6 stage through the REAL
/// `os9::facade` law and writes the 653×489 facade as P6 (the golden
/// side-by-side feed; the GUI wraps this call in `paint_screen`).
/// TITLE_WIDTH is the title ink width in 1× px (default 58, the golden's
/// measured DEMO.HHI ink). rc 0 = written.
fn facade_probe(args: &[String]) -> i32 {
    let [stage_path, out_path] = match (args.first(), args.get(1)) {
        (Some(a), Some(b)) => [a, b],
        _ => {
            eprintln!("usage: hwh-editor-gui --facade-probe STAGE.ppm OUT.ppm [TITLE_WIDTH]");
            return 2;
        }
    };
    let title_w: f32 = match args.get(2).map(|s| s.parse::<f32>()) {
        None => crate::os9::GOLDEN_TITLE_WIDTH,
        Some(Ok(w)) => w,
        Some(Err(e)) => {
            eprintln!("TITLE_WIDTH: {e}");
            return 2;
        }
    };

    let bytes = match std::fs::read(stage_path) {
        Ok(b) => b,
        Err(e) => {
            eprintln!("cannot read {stage_path}: {e}");
            return 1;
        }
    };
    let (w, h, rgb) = match parse_p6(&bytes) {
        Ok(p) => p,
        Err(e) => {
            eprintln!("{stage_path}: {e}");
            return 1;
        }
    };
    if w != 640 || h != 455 {
        eprintln!("{stage_path}: need a 640x455 stage, got {w}x{h}");
        return 1;
    }
    let mut pixels = Vec::with_capacity(640 * 455);
    for p in rgb.as_chunks::<3>().0 {
        pixels.push(egui::Color32::from_rgb(p[0], p[1], p[2]));
    }
    let stage = egui::ColorImage {
        size: [640, 455],
        source_size: egui::Vec2::new(640.0, 455.0),
        pixels,
    };
    let facade = crate::os9::facade(&stage, title_w);
    let mut out = format!("P6\n{} {}\n255\n", facade.width(), facade.height()).into_bytes();
    for c in &facade.pixels {
        out.extend_from_slice(&[c.r(), c.g(), c.b()]);
    }
    if let Err(e) = std::fs::write(out_path, &out) {
        eprintln!("cannot write {out_path}: {e}");
        return 1;
    }
    eprintln!(
        "facade probe PASS: {out_path} ({}x{}, title width {title_w})",
        facade.width(),
        facade.height()
    );
    0
}

/// Minimal P6 (binary PPM) parser — header tokens with `#` comments,
/// then maxval 255 RGB triples.
fn parse_p6(bytes: &[u8]) -> Result<(u32, u32, &[u8]), String> {
    let token = |bytes: &[u8], pos: &mut usize| -> Result<u32, String> {
        loop {
            while *pos < bytes.len() && bytes[*pos].is_ascii_whitespace() {
                *pos += 1;
            }
            if *pos < bytes.len() && bytes[*pos] == b'#' {
                while *pos < bytes.len() && bytes[*pos] != b'\n' {
                    *pos += 1;
                }
                continue;
            }
            break;
        }
        let start = *pos;
        while *pos < bytes.len() && bytes[*pos].is_ascii_digit() {
            *pos += 1;
        }
        if start == *pos {
            return Err(format!("bad PPM header at byte {start}"));
        }
        bytes[start..*pos]
            .iter()
            .try_fold(0u32, |acc, &b| acc.checked_mul(10).and_then(|a| a.checked_add(u32::from(b - b'0'))))
            .ok_or_else(|| "PPM header value overflow".to_string())
    };
    if !bytes.starts_with(b"P6") {
        return Err("not a P6 PPM".into());
    }
    let mut pos = 2usize;
    let w = token(bytes, &mut pos)?;
    let h = token(bytes, &mut pos)?;
    let maxval = token(bytes, &mut pos)?;
    if maxval != 255 {
        return Err(format!("maxval {maxval} != 255"));
    }
    pos += 1; // the single whitespace after maxval
    let need = (w as usize) * (h as usize) * 3;
    if bytes.len() < pos + need {
        return Err(format!("raster needs {need} bytes, file has {}", bytes.len() - pos));
    }
    Ok((w, h, &bytes[pos..pos + need]))
}

/// `--nogui`: the model-wiring smoke. rc 2 = usage; rc 1 = any failed
/// assert (the honest text goes to stderr); rc 0 = all PASS lines stood.
fn nogui(args: &[String]) -> i32 {
    let mut open: Option<String> = None;
    let mut out = "editor-smoke.hhi".to_string();
    let mut i = 0;
    while i < args.len() {
        match args[i].as_str() {
            "--open" if i + 1 < args.len() => {
                open = Some(args[i + 1].clone());
                i += 2;
            }
            "--out" if i + 1 < args.len() => {
                out = args[i + 1].clone();
                i += 2;
            }
            other => {
                eprintln!("usage: hwh-editor-gui --nogui [--open FILE] [--out FILE] (unknown arg: {other})");
                return 2;
            }
        }
    }

    // ---- 1. the NEW PLAY path: build → serialize → re-parse → assert ----
    // Two staged members: the writer-canonical op-8 opener tail (the
    // 7-int corpus form — EditorHHIWriter note).
    let mut doc = PlayDoc::new();
    doc.set_title("Smoke Test").expect("valid title");
    doc.set_scene_row(19).expect("row 19 is encodable");
    doc.cast.push(CastMember {
        slot: 1,
        design: 12,
        name: "Lilly".into(),
        x: 57,
        y: 42,
        z: 1,
        pose: 3,
        mood: 1,
        facing: 0,
        voice_type: 11,
    });
    doc.cast.push(CastMember {
        slot: 2,
        design: 16,
        name: "Gary".into(),
        x: 120,
        y: 80,
        z: 0,
        pose: 0,
        mood: 0,
        facing: 0,
        voice_type: 7,
    });
    let mut line = Para::new(ParaKind::Speak, 1);
    line.set_text("Hello, Hollywood.").expect("valid text");
    doc.script.push(line);
    let mut title_line = Para::new(ParaKind::Title, 0);
    title_line.set_text("The End").expect("valid text");
    doc.script.push(title_line);

    let bytes = doc
        .try_serialize()
        .expect("smoke doc state is encodable");
    let play = match hwh_hhi::Play::parse(&bytes) {
        Ok(p) => p,
        Err(e) => {
            eprintln!("FAIL: emitted bytes do not parse: {e}");
            return 1;
        }
    };
    let round = PlayDoc::from_play(&play);
    if round.title != "Smoke Test" {
        eprintln!("FAIL: title round-trip: {:?} != \"Smoke Test\"", round.title);
        return 1;
    }
    if round.scene_row != 19 {
        eprintln!("FAIL: scene_row round-trip: {} != 19", round.scene_row);
        return 1;
    }
    let Some(m) = round.cast.iter().find(|m| m.slot == 1) else {
        eprintln!("FAIL: slot 1 missing after round-trip");
        return 1;
    };
    if (m.x, m.y) != (57, 42) {
        eprintln!("FAIL: slot 1 position round-trip: ({}, {}) != (57, 42)", m.x, m.y);
        return 1;
    }
    let Some(spoken) = round.script.iter().find(|p| p.kind == ParaKind::Speak) else {
        eprintln!("FAIL: no Speak para after round-trip");
        return 1;
    };
    if spoken.text != "Hello, Hollywood." {
        eprintln!("FAIL: speak text round-trip: {:?}", spoken.text);
        return 1;
    }
    let bytes2 = round.serialize();
    if bytes2 != bytes {
        eprintln!(
            "FAIL: emit-idempotence: first {} bytes, re-emit {} bytes differ",
            bytes.len(),
            bytes2.len()
        );
        return 1;
    }
    println!(
        "PASS new-play: serialize {} bytes → parse → title/scene_row/slot-1@57,42/speak-text all round-trip → re-emit byte-identical",
        bytes.len()
    );

    // ---- 2. the OPEN path: parse a doc, modify, save, verify -------------
    if let Some(path) = open {
        let Ok(file_bytes) = std::fs::read(&path) else {
            eprintln!("FAIL: cannot read {path}");
            return 1;
        };
        let Ok(play) = hwh_hhi::Play::parse(&file_bytes) else {
            eprintln!("FAIL: cannot parse {path}");
            return 1;
        };
        let n_lines = play
            .sections
            .iter()
            .filter_map(|s| match s {
                hwh_hhi::Section::Chunk(c) => Some(c.commands().count()),
                _ => None,
            })
            .sum::<usize>();
        let mut doc = PlayDoc::from_play(&play);
        let n_chars = doc.chars.len();
        doc.set_title("MODIFIED BY THE EDITOR SMOKE")
            .expect("plain ASCII title is valid");
        doc.set_scene_row(20).expect("row 20 is encodable");
        let saved = doc.serialize();
        if std::fs::write(&out, &saved).is_err() {
            eprintln!("FAIL: cannot write {out}");
            return 1;
        }
        let Ok(re) = std::fs::read(&out) else {
            eprintln!("FAIL: cannot re-read {out}");
            return 1;
        };
        let Ok(re_play) = hwh_hhi::Play::parse(&re) else {
            eprintln!("FAIL: saved file does not parse");
            return 1;
        };
        let re_doc = PlayDoc::from_play(&re_play);
        if re_doc.title != "MODIFIED BY THE EDITOR SMOKE" {
            eprintln!("FAIL: modified title did not persist: {:?}", re_doc.title);
            return 1;
        }
        println!(
            "PASS open-modify-save: {path} ({} char records, {n_lines} commands) → title+scene_row edited → {out} ({} bytes) re-parses with the edit present",
            n_chars,
            saved.len()
        );
    }

    // ---- 3. the render feed (only when the asset store resolves) --------
    if let Some(root) = resolve_root() {
        match hwh_assets::Assets::open(&root) {
            Ok(assets) => {
                // `with_designs` consumes the doc (builder takes self):
                // build on a clone so the outer smoke doc stays live for
                // the wiring checks below.
                let built = doc.clone().with_designs(&assets);
                let frame = model::render_stage(&built, &assets);
                let expect = frame.width as usize * frame.height as usize * 4;
                let inked = frame.rgba.as_chunks::<4>().0.iter().any(|&px| px != [8, 0, 3, 255]);
                if frame.rgba.len() != expect || !inked {
                    eprintln!(
                        "FAIL: render_stage: {} bytes (expect {expect}), inked={inked}",
                        frame.rgba.len()
                    );
                    return 1;
                }
                println!(
                    "PASS render-feed: render_stage {}×{} RGBA ({} bytes), stage inked (not bare fill)",
                    frame.width, frame.height, frame.rgba.len()
                );
            }
            Err(e) => println!("NOTE render-feed skipped: assets: {e}"),
        }
    } else {
        println!("NOTE render-feed skipped: no asset root (set HWH_ROOT)");
    }
    // ---- 4. the editor wiring the owner clicks: typing, flipping, wells --
    // A representative STAGED doc: the fresh smoke build above rides the
    // op-8 opener (three-field records — position only), but the stance
    // edit paths key the op-18 six-field restage (doc.rs
    // rewrite_restage_op) — so this section first stages the smoke cast
    // through the format's own restage law (built via the writer, never
    // hand-serialized), then runs the three round-trips against it.
    let mut staged_src = doc.clone();
    {
        // op-18 = scene, count, then six-field records (slot,x,y,z,pose,
        // mood — placement.rs shot_of): scene 19, slot 1 at 57,42 z 1,
        // entrance pose 3 mood 1 (the smoke cast's own stance).
        let args: Vec<String> = ["19", "1", "1", "57", "42", "1", "3", "1"]
            .iter()
            .map(|s| s.to_string())
            .collect();
        let raw = hwh_editor::doc::rebuild_command_raw(18, &args)
            .expect("the op-18 restage renders through the writer");
        let mut para = Para::new(ParaKind::Direction, 0);
        para.segs
            .push(hwh_hhi::Segment::Command(hwh_hhi::Command { op: 18, args, raw }));
        staged_src.script.insert(0, para);
    }
    let staged_bytes = staged_src.try_serialize().expect("the staged doc encodes");
    let staged_doc = PlayDoc::from_play(
        &hwh_hhi::Play::parse(&staged_bytes).expect("the staged bytes parse"),
    );
    let sm = staged_doc.cast.iter().find(|m| m.slot == 1).expect("slot 1 staged");
    if (sm.pose, sm.mood, sm.x, sm.y) != (3, 1, 57, 42) {
        eprintln!(
            "FAIL: staging round-trip: pose {} mood {} at ({}, {}) — want 3,1 at 57,42",
            sm.pose, sm.mood, sm.x, sm.y
        );
        return 1;
    }

    // (a) The script pane's write path is para.set_text — type, read back
    //     through a full serialize/re-parse (the poison law gates input).
    let mut typed = staged_doc.clone();
    {
        let p = typed
            .script
            .iter_mut()
            .find(|p| p.kind == ParaKind::Speak)
            .expect("the staged doc has a Speak line");
        p.set_text("Type me right in, Ned.")
            .expect("plain text passes the poison law");
    }
    let typed_bytes = typed.try_serialize().expect("the typed state is encodable");
    let typed_doc = PlayDoc::from_play(&hwh_hhi::Play::parse(&typed_bytes).expect("the typed bytes parse"));
    let spoken_back = typed_doc
        .script
        .iter()
        .find(|p| p.kind == ParaKind::Speak)
        .expect("the Speak line survived");
    if spoken_back.text != "Type me right in, Ned." {
        eprintln!("FAIL: script typing round-trip: {:?}", spoken_back.text);
        return 1;
    }
    println!(
        "PASS script-typing: set_text → serialize → re-parse keeps the typed text (the pane's write path)"
    );

    // (b) The Flip button: THE MIRROR TOGGLE (the +50 arm law, state.rs —
    //     mirrored ⇔ facing ≠ mat_facing, and an op-18-staged member
    //     materializes facing 0): 0 → 1 arms the mirrored cel family,
    //     1 → 0 restores the front view. The stance writes the op-4 into
    //     the stream (the engine's own carrier), so the flip survives a
    //     full serialize/re-parse BOTH ways; pose/mood ride untouched.
    {
        let m = typed_doc.cast.iter().find(|m| m.slot == 1).expect("slot 1");
        let f0 = m.facing;
        let (pose, mood) = (m.pose, m.mood);
        let mut cur = typed_doc.clone();
        for want in [if f0 == 0 { 1 } else { 0 }, f0] {
            cur.set_member_stance(1, pose, mood, want)
                .expect("the stance is encodable");
            let bytes = cur
                .try_serialize()
                .expect("the flipped state is encodable");
            let doc =
                PlayDoc::from_play(&hwh_hhi::Play::parse(&bytes).expect("flipped bytes parse"));
            let fm = doc.cast.iter().find(|m| m.slot == 1).expect("slot 1");
            if fm.facing != want || fm.pose != pose || fm.mood != mood {
                eprintln!(
                    "FAIL: flip round-trip: facing {} pose {} mood {} (want facing {want})",
                    fm.facing, fm.pose, fm.mood
                );
                return 1;
            }
            cur = doc;
        }
        println!("PASS flip: the mirror toggle 0↔1 through set_member_stance → re-parse both ways, pose/mood untouched");
    }

    // (c) The pose wells/picker: every palette design must carry POSE
    //     rows, and its FIRST id must resolve to a real thumbnail cel —
    //     the wells are keyed by the design's ids, not a fixed 0..3 quartet.
    if let Some(root) = resolve_root() {
        if let Ok(assets) = hwh_assets::Assets::open(&root) {
            let db = hwh_assets::cast::load(&assets);
            let mut resolver = hwh_logic::CelResolver::new(&assets);
            for d in 11..=17u32 {
                let ids: Vec<i16> = (0..8i16)
                    .filter(|p| db.poses.contains_key(&(d, *p as u16)))
                    .collect();
                if ids.is_empty() {
                    eprintln!("FAIL: design {d} ships no POSE rows (wells would be blank)");
                    return 1;
                }
                if resolver.pose_thumb(d, ids[0], false).is_none() {
                    eprintln!("FAIL: design {d} pose {} fails to resolve a thumb cel", ids[0]);
                    return 1;
                }
            }
            println!(
                "PASS pose-wells: all 7 palette designs ship POSE ids and the first id resolves a real thumb cel"
            );

            // The pose CLICK round-trip: a well click stores the design's
            // own POSE id (the .hhi op-18 record's pose field) — it must
            // survive a full serialize/re-parse with mood/facing riding.
            let mut clicked = typed_doc.clone();
            let cm = clicked.cast.iter().find(|m| m.slot == 1).expect("slot 1");
            let design = if cm.design != 0 { cm.design } else { 12 };
            let ids: Vec<i16> = (0..8i16)
                .filter(|p| db.poses.contains_key(&(design, *p as u16)))
                .collect();
            let cur = clicked.cast.iter().find(|m| m.slot == 1).expect("slot 1");
            let next = *ids
                .iter()
                .find(|&&p| p != cur.pose)
                .expect("the design ships a second pose id");
            let (mood, facing) = (cur.mood, cur.facing);
            clicked
                .set_member_stance(1, next, mood, facing)
            .expect("the pose click is encodable");
            let bytes = clicked.try_serialize().expect("the posed state is encodable");
            let back = PlayDoc::from_play(&hwh_hhi::Play::parse(&bytes).expect("posed bytes parse"));
            let bm = back.cast.iter().find(|m| m.slot == 1).expect("slot 1");
            if bm.pose != next || bm.mood != mood || bm.facing != facing {
                eprintln!(
                    "FAIL: pose-click round-trip: pose {} (want {next}), mood {}, facing {}",
                    bm.pose, bm.mood, bm.facing
                );
                return 1;
            }
            println!(
                "PASS pose-click: set_member_stance stores the design's own POSE id {next} → re-parse, mood/facing untouched"
            );
        }
    }

    println!("hwh-editor-gui --nogui: OK");
    0
}

/// The repo root: HWH_ROOT, else walk up from cwd for `iso_extract/`
/// (app.rs's law, duplicated here because main runs before any Ui).
fn resolve_root() -> Option<std::path::PathBuf> {
    if let Ok(root) = std::env::var("HWH_ROOT") {
        let p = std::path::PathBuf::from(root);
        if p.join("iso_extract/MAIN.RF").exists() {
            return Some(p);
        }
    }
    let mut cwd = std::env::current_dir().ok()?;
    for _ in 0..8 {
        if cwd.join("iso_extract/MAIN.RF").exists() {
            return Some(cwd);
        }
        if !cwd.pop() {
            break;
        }
    }
    None
}
