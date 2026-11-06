//! Hollywood High EDITOR — the play-composition UI (the EditorGui lane).
//!
//! GUI: the script pane (one row per para: speaker picker, kind badge,
//! text, add/remove/reorder), the stage canvas (render_stage feed;
//! click to select, drag to move, live pose/mood/facing steppers), the
//! cast picker (the 22 ACTR designs as stance thumbnails), the VOX voice
//! picker (the 26-entry vt table), File open/save of .hhi plays, and the
//! ▶ Preview (the doc walked through hwh-logic's executor to its first
//! frame at tick 0).
//!
//! Headless gate: `--nogui [--open FILE] [--out FILE]` — builds a new
//! play, modifies it, serializes, re-parses, byte-checks — the model
//! wiring proven without a window (rc 0 = PASS).

mod app;
mod model;
mod preview;
mod stage;

use eframe::egui;

use model::{CastMember, Para, ParaKind, PlayDoc};

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    if args.first().map(String::as_str) == Some("--nogui") {
        std::process::exit(nogui(&args[1..]));
    }
    // --open FILE: start the GUI with that play loaded (the smoke/demo path).
    let open_path = args
        .iter()
        .position(|a| a == "--open")
        .and_then(|i| args.get(i + 1))
        .cloned();
    let native = eframe::NativeOptions {
        viewport: egui::ViewportBuilder::default()
            .with_title("Hollywood High Editor")
            .with_inner_size([1280.0, 800.0]),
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
                let doc = doc.with_designs(&assets);
                let frame = model::render_stage(&doc, &assets);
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
