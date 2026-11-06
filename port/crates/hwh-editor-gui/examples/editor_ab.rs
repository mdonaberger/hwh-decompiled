//! The editor-chrome A/B: composes the pixel-exact editor canvas with a
//! loaded play and archives the PNGs beside the golden captures
//! (golden/editor-portion/reference/editor-{01,03,05,09}.ab.png).
//!
//! Four states:
//!   • editor-01 — the empty Setup surface (picker rows, blank strip);
//!   • editor-03 — the script pane (hippie's first lines, the staged cast);
//!   • editor-05 — the Titles dialog over the stage;
//!   • editor-09 — the mood menu open at the strip (the editor-09 law).
//!
//! Run: cargo run --release -p hwh-editor-gui --example editor_ab

use hwh_assets::{Assets, GlyphAtlas};
use hwh_editor::{render_stage_index, PlayDoc};
use hwh_host::editor_ui::{EditorState, EditorUi, MenuState, Pane, ScriptLine, MOODS};
use hwh_host::Framebuffer;
use std::path::{Path, PathBuf};

fn repo_root() -> PathBuf {
    std::env::var_os("HWH_ROOT")
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../.."))
}

fn font(root: &Path, name: &str) -> GlyphAtlas {
    let bytes = std::fs::read(
        root.join("golden/macos9/sessions/original-bioclass/font")
            .join(name),
    )
    .expect("font bin");
    GlyphAtlas::decode(&bytes).expect("font atlas")
}

fn write(path: &Path, fb: &Framebuffer, ui: &EditorUi) {
    let ok = hwh_assets::png::write_indexed(
        path,
        fb.plane(),
        fb.width().into(),
        fb.height().into(),
        ui.palette.entries(),
        None,
    );
    println!("wrote {} ({ok})", path.display());
}

fn main() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let ui = EditorUi::new(&assets).expect("editor ui");
    let sans = font(&root, "font-helv13-s090.bin");
    let serif = font(&root, "font.bin");
    let mini = font(&root, "font-comicsans-10px.bin");
    let out = root.join("golden/editor-portion/reference");
    std::fs::create_dir_all(&out).ok();

    // ---- state 1: editor-01, the empty Setup surface -----------------------
    // The empty doc's stage = the bare canvas fill (the scene-68 law).
    let empty = EditorState {
        name_text: "Narrator",
        ..Default::default()
    };
    let mut stage = Framebuffer::new();
    stage.clear(hwh_host::compositor::CANVAS_FILL);
    let mut fb = Framebuffer::new();
    ui.draw(&mut fb, &stage, &empty, &sans, &serif, &mini);
    write(&out.join("editor-01.ab.png"), &fb, &ui);

    // ---- the loaded play (hippie; a bare doc as the fallback) --------------
    let play_path = root.join("example hhi/hippie.hhi");
    let doc = std::fs::read(&play_path)
        .ok()
        .and_then(|bytes| hwh_hhi::Play::parse(&bytes).ok())
        .map(|p| PlayDoc::from_play(&p).with_designs(&assets))
        .unwrap_or_else(|| PlayDoc::new().with_designs(&assets));

    let mut resolver = hwh_logic::CelResolver::new(&assets);
    // Scene thumbnails: the six backdrops of the doc's row space.
    let mut scene_thumbs: Vec<Option<hwh_assets::Im08Image>> = Vec::new();
    for k in 0..6u32 {
        scene_thumbs.push(resolver.scene_backdrop(doc.scene_row as u32 * 10 + k));
    }
    // Character thumbnails: the first seven cast designs' stance cels.
    let mut char_thumbs: Vec<Option<hwh_assets::Im08Image>> = Vec::new();
    for d in doc.cast.iter().map(|m| m.design).take(7) {
        char_thumbs.push(resolver.actor_cel(d, 0, false).map(|c| c.image));
    }
    while char_thumbs.len() < 7 {
        char_thumbs.push(None);
    }
    // The staged member's four poses (the first resolved design).
    let mut pose_thumbs: Vec<Option<hwh_assets::Im08Image>> = Vec::new();
    if let Some(m) = doc.cast.iter().find(|m| m.design != 0) {
        for pose in 0..4i16 {
            pose_thumbs.push(resolver.actor_cel(m.design, pose, false).map(|c| c.image));
        }
    }
    while pose_thumbs.len() < 4 {
        pose_thumbs.push(None);
    }
    let scene_refs: Vec<Option<&hwh_assets::Im08Image>> =
        scene_thumbs.iter().map(|o| o.as_ref()).collect();
    let char_refs: Vec<Option<&hwh_assets::Im08Image>> =
        char_thumbs.iter().map(|o| o.as_ref()).collect();
    let pose_refs: Vec<Option<&hwh_assets::Im08Image>> =
        pose_thumbs.iter().map(|o| o.as_ref()).collect();

    // ---- state 2: editor-03, the script pane --------------------------------
    let lines: Vec<ScriptLine> = doc
        .script
        .iter()
        .take(6)
        .map(|p| match p.kind {
            hwh_editor::ParaKind::Title => ScriptLine::Scene(p.text.as_str()),
            hwh_editor::ParaKind::Direction => ScriptLine::Sfx(p.text.as_str()),
            hwh_editor::ParaKind::Speak => ScriptLine::Speak(
                doc.cast
                    .iter()
                    .find(|m| m.slot == p.speaker_slot)
                    .map(|m| m.name.as_str())
                    .unwrap_or("NARRATOR"),
                p.text.as_str(),
            ),
        })
        .collect();
    let name_owned = doc
        .cast
        .first()
        .map(|m| m.name.clone())
        .unwrap_or_else(|| "Gus".to_string());
    let name = name_owned.as_str();
    let script_state = EditorState {
        pane: Pane::Script,
        strip_loaded: true,
        name_text: name,
        mood_text: Some(MOODS[9]), // mischievous — the e03 state
        mini_text: Some(("slacker", "comic books")),
        scene_thumbs: scene_refs.clone(),
        char_thumbs: char_refs.clone(),
        pose_thumbs: pose_refs.clone(),
        selected_pose: Some(2),
        script_lines: &lines,
        ..Default::default()
    };
    {
        let (stage, _) = render_stage_index(&doc, &assets);
        let mut fb = Framebuffer::new();
        ui.draw(&mut fb, &stage, &script_state, &sans, &serif, &mini);
        write(&out.join("editor-03.ab.png"), &fb, &ui);
    }

    // ---- state 3: editor-05, the Titles dialog ------------------------------
    let titles_state = EditorState {
        pane: Pane::Script,
        dialog: hwh_host::editor_ui::Dialog::Titles,
        strip_loaded: true,
        name_text: name,
        mood_text: Some(MOODS[9]),
        mini_text: Some(("slacker", "comic books")),
        pose_thumbs: pose_refs.clone(),
        script_lines: &lines,
        ..Default::default()
    };
    {
        let (stage, _) = render_stage_index(&doc, &assets);
        let mut fb = Framebuffer::new();
        ui.draw(&mut fb, &stage, &titles_state, &sans, &serif, &mini);
        write(&out.join("editor-05.ab.png"), &fb, &ui);
    }

    // ---- state 4: the mood menu (editor-09 law, at the strip) --------------
    let menu_state = EditorState {
        pane: Pane::Script,
        strip_loaded: true,
        name_text: name,
        mood_text: Some(MOODS[9]),
        mini_text: Some(("slacker", "comic books")),
        pose_thumbs: pose_refs.clone(),
        script_lines: &lines,
        menu: Some(MenuState {
            items: MOODS.to_vec(),
            checked: Some(9),
            highlighted: Some(11),
            x: 168,
            y: 307,
            pitch: 17.5,
            with_menu_bar: true,
        }),
        ..Default::default()
    };
    {
        let (stage, _) = render_stage_index(&doc, &assets);
        let mut fb = Framebuffer::new();
        ui.draw(&mut fb, &stage, &menu_state, &sans, &serif, &mini);
        write(&out.join("editor-09.ab.png"), &fb, &ui);
    }

    // A hit-test pass over the script surface (the interaction map smoke).
    for (x, y) in [(570, 30), (80, 298), (350, 285), (300, 120), (600, 400)] {
        let hit = hwh_host::editor_ui::hit_test(x, y, &script_state);
        println!("hit ({x},{y}) = {hit:?}");
    }
    println!("A/B PNGs written to {}", out.display());
}
