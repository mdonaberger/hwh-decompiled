//! The editor-chrome A/B: composes the pixel-exact editor canvas with a
//! loaded play and archives the PNGs beside the golden captures
//! (golden/editor-portion/reference/editor-{01,03,05,09,04,10}.ab.png).
//!
//! Six states:
//!   • editor-01 — the empty Setup surface (POPULATED picker rows, blank
//!     strip, the sidebar ovals' teal wells);
//!   • editor-03 — the script pane (hippie's first lines, the staged cast,
//!     word-wrapped at the pane width);
//!   • editor-05 — the Titles dialog over the stage (white stripe field,
//!     rounded white boxes, bold buttons);
//!   • editor-09 — the mood menu open at the strip (the editor-09 law —
//!     unchanged per the owner);
//!   • editor-04 — the Sound Effects dialog (Category "Animals" + the
//!     sound list from the sndF census, row 3 selected);
//!   • editor-10 — the Character Profile dialog (the Gus portrait
//!     composite + the Name/Role/Hobby/Voice fields).
//!
//! Run: cargo run --release -p hwh-editor-gui --example editor_ab

use hwh_assets::{Assets, GlyphAtlas};
use hwh_editor::{render_stage_index, PlayDoc};
use hwh_host::editor_ui::{
    strip_mini_text, EditorState, EditorUi, MenuState, Pane, ScriptLine, MOODS,
    ROLES, HOBBIES, DEFAULT_SCENE_PICKER,
};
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

/// The ACTIVE-target stage ring (the owner's item-5 law) over the first
/// resolved cast member — the same paint the app performs on its selected
/// member.
fn ring_selected(doc: &hwh_editor::PlayDoc, assets: &hwh_assets::Assets, ui: &EditorUi, stage: &mut hwh_host::Framebuffer) {
    let Some(m) = doc.cast.iter().find(|m| m.design != 0) else { return };
    let mut r = hwh_logic::CelResolver::new(assets);
    let arm = m.facing != 0;
    let pose = hwh_logic::cel_resolution::mood_pose_of(m.design, m.mood).unwrap_or(m.pose);
    if let Some((mask, (ox, oy))) = r.actor_outline_mask(m.design, pose, arm, m.mood) {
        let (wx, wy) =
            hwh_host::placement::stage_to_window(i32::from(m.x) + ox, i32::from(m.y) + oy);
        hwh_host::editor_ui::paint_stage_ring(stage, &mask, (wx, wy), 5, ui.green);
    }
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

    let mut resolver = hwh_logic::CelResolver::new(&assets);

    // ---- the picker art (the owner's populate law) -------------------------
    // Scene slots: the six consecutive backdrops the golden shows
    // (DEFAULT_SCENE_PICKER = rows 35..40), area-average squeezed.
    let mut scene_thumbs: Vec<Option<hwh_assets::Im08Image>> = Vec::new();
    for id in DEFAULT_SCENE_PICKER {
        scene_thumbs.push(resolver.scene_thumb((id / 10) as i16));
    }
    // Character slots: the demo cast's first seven designs' face+eye+mouth
    // composites (ACTR 11..17 = Gus, Lilly, Matt, Jenny, Susan, Gary, Ruth
    // — the golden slot order), 1:1 head crops.
    let mut char_thumbs: Vec<Option<hwh_assets::Im08Image>> = Vec::new();
    for d in 11..=17u32 {
        // The RF's own finished portrait icon (cel +0, 80x48 — 1:1 slot).
        char_thumbs.push(resolver.portrait_cel(d));
    }

    // ---- the loaded play (hippie; a bare doc as the fallback) --------------
    let play_path = root.join("example hhi/hippie.hhi");
    let doc = std::fs::read(&play_path)
        .ok()
        .and_then(|bytes| hwh_hhi::Play::parse(&bytes).ok())
        .map(|p| PlayDoc::from_play(&p).with_designs(&assets))
        .unwrap_or_else(|| PlayDoc::new().with_designs(&assets));

    // The profile portrait: the doc's first member's layered icon at
    // their OWN mood (the expr-overlay eye law).
    let profile_portrait_img = doc
        .cast
        .first()
        .and_then(|m| resolver.portrait_bust(m.design, m.mood));

    // The staged member's four poses (the first resolved design).
    let mut pose_thumbs: Vec<Option<hwh_assets::Im08Image>> = Vec::new();
    if let Some(m) = doc.cast.iter().find(|m| m.design != 0) {
        let flipped = m.facing != 0;
        for pose in 0..4i16 {
            let selected = m.pose.clamp(0, 3) == pose;
            pose_thumbs.push(resolver.pose_thumb_sel(m.design, pose, flipped, selected));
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

    // ---- state 1: editor-01, the empty Setup surface -----------------------
    // The empty doc's stage = the bare canvas fill (the scene-68 law).
    let empty = EditorState {
        name_text: "Narrator",
        scene_thumbs: scene_refs.clone(),
        char_thumbs: char_refs.clone(),
        ..Default::default()
    };
    let mut stage = Framebuffer::new();
    stage.clear(hwh_host::compositor::CANVAS_FILL);
    let mut fb = Framebuffer::new();
    ui.draw(&mut fb, &stage, &empty, &sans, &serif, &mini);
    write(&out.join("editor-01.ab.png"), &fb, &ui);

    // ---- state 2: editor-03, the script pane --------------------------------
    // The FULL doc (the app's own law — the scroll windows it; the pane
    // clips at its bottom band).
    let lines: Vec<ScriptLine> = doc
        .script
        .iter()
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
    // The member's OWN metadata — the live app law: the ACTR hobby word
    // (HBBY id) + the VOX voice name; role stays the golden's slacker
    // ([VERIFY] the w12 role word is unpinned).
    let cast_db = hwh_assets::cast::load(&assets);
    let hobby_idx = doc
        .cast
        .first()
        .and_then(|m| cast_db.actrs.get(&m.design))
        .map(|a| a.hobby().saturating_sub(1).clamp(0, 28) as usize)
        .unwrap_or(7);
    let vox: Vec<hwh_assets::tables::VoxVoice> = assets
        .rf("MAIN")
        .ok()
        .and_then(|rf| hwh_assets::tables::voices(&rf).ok())
        .unwrap_or_default();
    let voice_label = doc
        .cast
        .first()
        .and_then(|m| hwh_editor::voice::vox_name(m.voice_type, &vox))
        .unwrap_or("voice n/a");
    let mini_pair = strip_mini_text(ROLES[10].0, HOBBIES[hobby_idx].2);
    let mini_role = mini_pair.0.as_str();
    let mini_hobby = mini_pair.1.as_str();
    let script_state = EditorState {
        pane: Pane::Script,
        strip_loaded: true,
        name_text: name,
        mood_text: Some(MOODS[9]), // mischievous — the e03 state
        mini_text: Some((mini_role, mini_hobby)),
        scene_thumbs: scene_refs.clone(),
        char_thumbs: char_refs.clone(),
        pose_thumbs: pose_refs.clone(),
        selected_pose: Some(2),
        script_lines: &lines,
        ..Default::default()
    };
    {
        let (mut stage, _) = render_stage_index(&doc, &assets);
        ring_selected(&doc, &assets, &ui, &mut stage);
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
        mini_text: Some((mini_role, mini_hobby)),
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
        mini_text: Some((mini_role, mini_hobby)),
        pose_thumbs: pose_refs.clone(),
        script_lines: &lines,
        menu: Some(MenuState {
            items: MOODS.to_vec(),
            keys: None,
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

    // ---- state 5: editor-04, the Sound Effects dialog -----------------------
    // The sound list = the MAIN.RF sndF census (hwh-assets::sfx), the
    // golden's row 3 selected.
    let sfx_state = EditorState {
        pane: Pane::Script,
        dialog: hwh_host::editor_ui::Dialog::SoundEffects,
        strip_loaded: true,
        name_text: name,
        mood_text: Some(MOODS[9]),
        mini_text: Some((mini_role, mini_hobby)),
        pose_thumbs: pose_refs.clone(),
        script_lines: &lines,
        selected_sound: Some(3),
        ..Default::default()
    };
    {
        let (stage, _) = render_stage_index(&doc, &assets);
        let mut fb = Framebuffer::new();
        ui.draw(&mut fb, &stage, &sfx_state, &sans, &serif, &mini);
        write(&out.join("editor-04.ab.png"), &fb, &ui);
    }

    // ---- state 6: editor-10, the Character Profile dialog -------------------
    let profile_state = EditorState {
        pane: Pane::Script,
        dialog: hwh_host::editor_ui::Dialog::Profile,
        strip_loaded: true,
        name_text: name,
        mood_text: Some(MOODS[9]),
        mini_text: Some((mini_role, mini_hobby)),
        pose_thumbs: pose_refs.clone(),
        script_lines: &lines,
        profile_name: name,
        profile_role: 10, // slacker — [VERIFY] the ACTR role word (w12)
        profile_hobby: hobby_idx,
        profile_voice: voice_label,
        profile_portrait: profile_portrait_img.as_ref(),
        profile_is_narrator: false,
        ..Default::default()
    };
    {
        let (stage, _) = render_stage_index(&doc, &assets);
        let mut fb = Framebuffer::new();
        ui.draw(&mut fb, &stage, &profile_state, &sans, &serif, &mini);
        write(&out.join("editor-10.ab.png"), &fb, &ui);
    }

    // ---- state 7: editor-12, the script pane SCROLLED (the live window) ----
    // One page down: the same doc, the thumb at its traveled position.
    let fit = hwh_host::editor_ui::script_fit(&lines, &serif);
    let scroll = fit.min(lines.len().saturating_sub(1)).max(1);
    let scrolled_state = EditorState {
        pane: Pane::Script,
        strip_loaded: true,
        name_text: name,
        mood_text: Some(MOODS[9]),
        mini_text: Some((mini_role, mini_hobby)),
        scene_thumbs: scene_refs.clone(),
        char_thumbs: char_refs.clone(),
        pose_thumbs: pose_refs.clone(),
        selected_pose: Some(2),
        script_lines: &lines,
        script_scroll: scroll,
        ..Default::default()
    };
    {
        let (stage, _) = render_stage_index(&doc, &assets);
        let mut fb = Framebuffer::new();
        ui.draw(&mut fb, &stage, &scrolled_state, &sans, &serif, &mini);
        write(&out.join("editor-12.ab.png"), &fb, &ui);
    }

    // ---- state 8: editor-13, the LOADED setup surface ------------------------
    // The picker with the palette icons + the ACTIVE-target green outline
    // (the owner's item-1 law: the doc-selected member's icon).
    let loaded_setup = EditorState {
        pane: Pane::Setup,
        strip_loaded: true,
        name_text: name,
        mood_text: Some(MOODS[9]),
        mini_text: Some((mini_role, mini_hobby)),
        scene_thumbs: scene_refs.clone(),
        char_thumbs: char_refs.clone(),
        pose_thumbs: pose_refs.clone(),
        selected_pose: Some(2),
        selected_char: Some(0),
        ..Default::default()
    };
    {
        let (mut stage, _) = render_stage_index(&doc, &assets);
        ring_selected(&doc, &assets, &ui, &mut stage);
        let mut fb = Framebuffer::new();
        ui.draw(&mut fb, &stage, &loaded_setup, &sans, &serif, &mini);
        write(&out.join("editor-13.ab.png"), &fb, &ui);
    }

    // A hit-test pass over the script surface (the interaction map smoke).
    for (x, y) in [(570, 30), (80, 298), (350, 285), (300, 120), (600, 400), (624, 430), (624, 350)] {
        let hit = hwh_host::editor_ui::hit_test(x, y, &script_state);
        println!("hit ({x},{y}) = {hit:?}");
    }
    println!("A/B PNGs written to {}", out.display());
}
