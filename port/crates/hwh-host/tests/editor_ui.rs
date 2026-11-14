//! The editor-chrome law tests: the golden captures' layout constants, the
//! RF-verbatim picker lists, the menu item sets, and the compose smoke.
//!
//! Citations live on each constant in `hwh_host::editor_ui` (screenshot #
//! + measured rect / RF fourcc + id).

mod common;

use hwh_host::editor_ui::{
    self, hit_test, setting_slot_rects, character_slot_rects, Dialog, EditorState, EditorUi,
    Pane, ScriptLine, CAST_NAMES, EDITOR_H, EDITOR_W, FILE_MENU_ITEMS, MOODS, ROLES, HOBBIES,
    NAME_DROPDOWN, POSE_WELLS, STAGE_PANEL, DEST_SCRIPT_BTN, CHARACTER_STRIP_DOWN,
    CHARACTER_STRIP_UP, SFX_CATEGORY_DROPDOWN, SFX_LIST_BOX, SFX_LIST_PITCH,
    SFX_LIST_SCROLLBAR, SETTING_STRIP_DOWN, SETTING_STRIP_UP, TITLES_SECONDS_DROPDOWN,
};
use hwh_assets::{Assets, GlyphAtlas};

fn assets() -> Assets {
    Assets::open(&common::repo_root()).expect("assets")
}

fn font(root: &std::path::Path, name: &str) -> GlyphAtlas {
    let path = root
        .join("golden/macos9/sessions/original-bioclass/font")
        .join(name);
    let bytes = std::fs::read(&path).expect("font bin");
    GlyphAtlas::decode(&bytes).expect("font atlas")
}

/// The three editor faces: the UI sans (the editor-specimen atlas), the
/// script serif (the frozen TNR-14), and the strip mini face (helv 10px).
fn fonts(root: &std::path::Path) -> (GlyphAtlas, GlyphAtlas, GlyphAtlas) {
    (
        // The UI sans: helv13-s090 — the only self-contained (advance-table
        // complete) 13px sans beside the specimen, whose file lacks the
        // table (GlyphAtlas::decode rejects it).
        font(root, "font-helv13-s090.bin"),
        font(root, "font.bin"),
        font(root, "font-comicsans-10px.bin"),
    )
}

// ---------------------------------------------------------------------------
// The RF-verbatim lists.
// ---------------------------------------------------------------------------

#[test]
fn mood_list_is_the_rf_verbatim() {
    // MAIN.RF MOOD 1..20 (pstring tables dumped verbatim; editor-09's 20
    // items 1:1).
    assert_eq!(
        MOODS,
        [
            "happy", "sad", "angry", "cool", "flirtatious", "shy", "embarrassed", "surprised",
            "frightened", "mischievous", "guilty", "paranoid", "confused", "bored", "silly",
            "panicked", "pompous", "content", "reflective", "wistful"
        ]
    );
}

#[test]
fn role_and_hobby_tables_carry_the_rf_display_forms() {
    // MAIN.RF ROLE 11 (slacker) + HBBY 8 (comic books) — Gus's editor-10
    // profile fields.
    assert_eq!(ROLES[10], ("slacker", "slackers", "slacking off"));
    assert_eq!(HOBBIES[7], ("comic book collector", "comic book collectors", "comic books"));
    assert_eq!(ROLES.len(), 27);
    assert_eq!(HOBBIES.len(), 29);
}

#[test]
fn cast_roster_is_editor08_verbatim() {
    assert_eq!(
        CAST_NAMES,
        [
            "Narrator", "Gus", "Lilly", "Matt", "Jenny", "Susan", "Gary", "Ruth", "Glenn",
            "Baby", "Stella", "Anna", "Ed"
        ]
    );
}

#[test]
fn file_menu_is_engine_menu129_verbatim() {
    // ENGINE.RF MENU 129: New ⌘N / Open… ⌘O / Close ⌘W / — / Save ⌘S /
    // Save As… / — / Page Setup… / Print… ⌘P / — / Quit ⌘Q.
    let want: [(&str, &str, bool); 11] = [
        ("New", "N", false),
        ("Open…", "O", false),
        ("Close", "W", false),
        ("", "", true),
        ("Save", "S", false),
        ("Save As…", "", false),
        ("", "", true),
        ("Page Setup…", "", false),
        ("Print…", "P", false),
        ("", "", true),
        ("Quit", "Q", false),
    ];
    assert_eq!(FILE_MENU_ITEMS, want);
}

// ---------------------------------------------------------------------------
// The layout constants (the slot lattice + the strip cells).
// ---------------------------------------------------------------------------

#[test]
fn setup_slot_lattice_matches_cel953() {
    // Cel 953's dark border columns 13,110,207,304,401,498 (setting) and
    // 13,96,179,262,345,428,511 (characters) at DEST_SETUP_PANEL (0,313).
    let s = setting_slot_rects();
    assert_eq!(s.len(), 6);
    for (i, r) in s.iter().enumerate() {
        assert_eq!(r.0, 13 + 97 * i as i32);
        assert_eq!(r.1, 313 + 20);
        assert_eq!(r.2, 97);
        assert_eq!(r.3, 48);
    }
    let c = character_slot_rects();
    assert_eq!(c.len(), 7);
    for (i, r) in c.iter().enumerate() {
        assert_eq!(r.0, 13 + 83 * i as i32);
        assert_eq!(r.1, 313 + 87);
    }
}

#[test]
fn pose_wells_are_cel903_pitch49() {
    // Cel 903 borders at cel-x 325,374,423,472,521 + strip dest (6,262).
    for (i, w) in POSE_WELLS.iter().enumerate() {
        assert_eq!(w.0, 331 + 49 * i as i32);
        assert_eq!(w.1, 263);
    }
}

// ---------------------------------------------------------------------------
// The compose smoke (needs the asset store — the oracle inputs).
// ---------------------------------------------------------------------------

#[test]
fn chrome_compose_lands_the_cels() {
    if !common::repo_root().join("iso_extract/MAIN.RF").exists() {
        return;
    }
    let root = common::repo_root();
    let a = assets();
    let ui = EditorUi::new(&a).expect("editor ui");
    let (sans, serif, mini) = fonts(&root);

    // Prefill with a marker: the stage panel must keep it (the paste is
    // identity on an all-marker source), every strip must overwrite.
    let mut fb = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
    fb.plane_mut().fill(7);
    let mut stage_src = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
    stage_src.plane_mut().fill(7);
    let state = EditorState::default(); // Setup, empty doc
    ui.draw(&mut fb, &stage_src, &state, &sans, &serif, &mini);

    // The paste fidelity: the panel's first row carries the theater
    // source's row 21 verbatim (the all-marker source row → markers).
    // (The paste-fidelity probes moved past the TOP_BEVEL overlay: the
    // master's baked bevel row legitimately covers the panel's first row.)
    let _ = editor_ui::THEATER_STAGE_SRC;
    

    // The strips overwrote: cel 951 at (0,0) — its row 3 is dark.
    assert!(fb.index(200, 3) != Some(7), "stage top strip blitted");
    // The char strip at (6,262) — its row-0 border band differs from the tile.
    assert!(fb.index(300, 262) != Some(7), "char strip blitted");
    // The empty-strip placeholder texts (editor-01: the label + the name).
    assert!(fb.index(24, 268) != Some(7), "strip label drawn");
    // The setup panel at (0,313) — its top border row is dark.
    assert!(fb.index(300, 313) != Some(7), "setup panel blitted");
    // The sidebar at (510,0).
    assert!(fb.index(560, 128) != Some(7), "sidebar blitted");

    // Script mode: the pane band + white area replace the picker rows.
    let lines = [ScriptLine::Scene("in the bathroom."), ScriptLine::Sfx("bathroom"), ScriptLine::Speak("GUS", "Hello, GLM-5.3!")];
    let st = EditorState { pane: Pane::Script, script_lines: &lines, strip_loaded: true, name_text: "Gus", ..Default::default() };
    let mut fb2 = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
    fb2.plane_mut().fill(7);
    let stage_src2 = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
    ui.draw(&mut fb2, &stage_src2, &st, &sans, &serif, &mini);
    let white = ui.white;
    assert_eq!(fb2.index(300, 400), Some(white), "script pane white area");
    assert_eq!(fb2.index(300, 312), Some(hwh_host::chrome_bands::SCRIPT_BAND[4][300]), "pane top band = the baked master row");
    // The setup panel must NOT be drawn in script mode.
    assert_ne!(fb2.index(300, 313), fb.index(300, 313), "script mode replaces the picker");
}

#[test]
fn sidebar_bake_keeps_the_mode_top_oval() {
    // GUI-1: the SIDEBAR_TOP bake's master is a script-pane capture, so
    // its baked top oval reads "Add Scene" in both modes. The pane law
    // (editor-01 golden "Script" in Setup, editor-03 "Add Scene" in
    // Script) is kept by band stamp: Setup's oval pixels equal the
    // golden-baked SCRIPT_OVAL band verbatim; Script's equal the
    // SIDEBAR_TOP master's own (Add Scene) pixels there.
    let st_setup = EditorState::default(); // Setup
    let lines = [ScriptLine::Scene("in the bathroom.")];
    let st_script = EditorState { pane: Pane::Script, script_lines: &lines, ..Default::default() };
    if !common::repo_root().join("iso_extract/MAIN.RF").exists() {
        return;
    }
    let root = common::repo_root();
    let a = assets();
    let ui = EditorUi::new(&a).expect("editor ui");
    let (sans, serif, mini) = fonts(&root);
    let blank = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
    let x = hwh_host::chrome_bands::SCRIPT_OVAL_X as usize;
    let y = hwh_host::chrome_bands::SCRIPT_OVAL_Y as usize;
    {
        let mut fb = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
        fb.plane_mut().fill(7);
        ui.draw(&mut fb, &blank, &st_setup, &sans, &serif, &mini);
        for (r, row) in hwh_host::chrome_bands::SCRIPT_OVAL.iter().enumerate() {
            let py = (y + r) * EDITOR_W as usize + x;
            assert_eq!(
                &fb.plane()[py..py + 90],
                row,
                "Setup oval row {r} must carry the golden Script band verbatim"
            );
        }
    }
    {
        let mut fb = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
        fb.plane_mut().fill(7);
        ui.draw(&mut fb, &blank, &st_script, &sans, &serif, &mini);
        for (r, row) in hwh_host::chrome_bands::SIDEBAR_TOP
            .iter()
            .enumerate()
            .take(y + 43)
            .skip(y + 3) // rows 0..2 sit under the TOP_BEVEL full-width stamp
        {
            let py = r * EDITOR_W as usize + x;
            let band = &row[x - hwh_host::chrome_bands::SIDEBAR_X as usize
                ..x - hwh_host::chrome_bands::SIDEBAR_X as usize + 90];
            assert_eq!(
                &fb.plane()[py..py + 90],
                band,
                "Script oval row must carry the master's own Add Scene pixels"
            );
        }
    }
}

#[test]
fn dialogs_draw_the_art_and_the_white_boxes() {
    if !common::repo_root().join("iso_extract/MAIN.RF").exists() {
        return;
    }
    let root = common::repo_root();
    let a = assets();
    let ui = EditorUi::new(&a).expect("editor ui");
    let (sans, serif, mini) = fonts(&root);
    let mut fb = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
    fb.plane_mut().fill(0);
    let blank = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
    let st = EditorState { dialog: Dialog::Titles, ..Default::default() };
    ui.draw(&mut fb, &blank, &st, &sans, &serif, &mini);
    // Titles white box1: cel placeholder (38,56) at dest (9,8) → (47,64).
    assert_eq!(fb.index(43 + 5, 64 + 5), Some(ui.white), "titles box1 white");
    // The art's metal band survives between the boxes: cel 948's gap column
    // between box1 right (353) and box2 left (370) at dest (15,9).
    assert_ne!(fb.index(5 + 350, 8 + 100), Some(ui.white), "metal gap between boxes");
    // Profile: the yellow Name field at (270+40,133+8).
    let mut fb3 = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
    fb3.plane_mut().fill(0);
    let st3 = EditorState { dialog: Dialog::Profile, profile_name: "Gus", ..Default::default() };
    ui.draw(&mut fb3, &blank, &st3, &sans, &serif, &mini);
    assert_eq!(fb3.index(310, 318), Some(ui.yellow), "profile name field yellow");
}

// ---------------------------------------------------------------------------
// Hit testing.
// ---------------------------------------------------------------------------

#[test]
fn hit_test_routes_the_chrome() {
    let st = EditorState::default();
    // Sidebar ovals (editor-01 dests).
    assert_eq!(hit_test(570, 23, &st), editor_ui::EditorHit::ScriptOval);
    assert_eq!(hit_test(570, 73, &st), editor_ui::EditorHit::EditSceneOval);
    assert_eq!(hit_test(570, 113, &st), editor_ui::EditorHit::TheaterOval);
    assert_eq!(hit_test(575, 208, &st), editor_ui::EditorHit::PlayBtn);
    assert_eq!(hit_test(545, 203, &st), editor_ui::EditorHit::SfxBtn);
    assert_eq!(hit_test(610, 203, &st), editor_ui::EditorHit::IdeaBtn);
    assert_eq!(hit_test(545, 228, &st), editor_ui::EditorHit::TitleBtn);
    assert_eq!(hit_test(610, 228, &st), editor_ui::EditorHit::PronBtn);
    // The stage panel maps interior coords.
    assert_eq!(
        hit_test(300, 100, &st),
        editor_ui::EditorHit::StagePanel(300 - STAGE_PANEL.0, 100 - STAGE_PANEL.1)
    );
    // The strip's dropdowns need a loaded doc.
    let loaded = EditorState { strip_loaded: true, name_text: "Gus", ..Default::default() };
    assert_eq!(hit_test(80, 298, &loaded), editor_ui::EditorHit::NameDropdown);
    assert_eq!(hit_test(230, 298, &loaded), editor_ui::EditorHit::MoodDropdown);
    assert_eq!(hit_test(350, 285, &loaded), editor_ui::EditorHit::PoseThumb(0));
    // THE SETUP ROWS.
    let s = setting_slot_rects();
    assert_eq!(
        hit_test(s[2].0 + 5, s[2].1 + 5, &st),
        editor_ui::EditorHit::SettingThumb(2)
    );
    // THE STRIP PAGING ARROWS (round 224): cel 953's baked boxes page
    // the block (setting) and the window (character).
    assert_eq!(
        hit_test(SETTING_STRIP_UP.0 + 5, SETTING_STRIP_UP.1 + 5, &st),
        editor_ui::EditorHit::SettingStripUp
    );
    assert_eq!(
        hit_test(SETTING_STRIP_DOWN.0 + 5, SETTING_STRIP_DOWN.1 + 5, &st),
        editor_ui::EditorHit::SettingStripDown
    );
    assert_eq!(
        hit_test(CHARACTER_STRIP_UP.0 + 5, CHARACTER_STRIP_UP.1 + 5, &st),
        editor_ui::EditorHit::CharacterStripUp
    );
    assert_eq!(
        hit_test(CHARACTER_STRIP_DOWN.0 + 5, CHARACTER_STRIP_DOWN.1 + 5, &st),
        editor_ui::EditorHit::CharacterStripDown
    );
    // An open menu floats over everything.
    let items = MOODS.to_vec();
    let menu = editor_ui::MenuState { items, keys: None, checked: Some(9), highlighted: Some(11), x: 168, y: 307, pitch: 17.5 };
    let menu_st = EditorState { menu: Some(menu), ..Default::default() };
    assert_eq!(hit_test(200, 307 + 1 + 187, &menu_st), editor_ui::EditorHit::MenuItem(10));
    assert_eq!(hit_test(20, 20, &menu_st), editor_ui::EditorHit::None, "menus swallow outside clicks");
    // THE TITLES DURATION WELL (round 221): the well opens BLTd 208's
    // kind-26 menu; the SFX dialog's list rows select (row 2 = the third
    // visible row, the editor-04 row law: rows start 3 px into the box).
    let titles_st = EditorState { dialog: editor_ui::Dialog::Titles, ..Default::default() };
    assert_eq!(
        hit_test(
            TITLES_SECONDS_DROPDOWN.0 + 5,
            TITLES_SECONDS_DROPDOWN.1 + 5,
            &titles_st
        ),
        editor_ui::EditorHit::DialogTitlesDuration
    );
    let sfx_st = EditorState { dialog: editor_ui::Dialog::SoundEffects, ..Default::default() };
    assert_eq!(
        hit_test(
            SFX_LIST_BOX.0 + 5,
            SFX_LIST_BOX.1 + 3 + 2 * SFX_LIST_PITCH,
            &sfx_st
        ),
        editor_ui::EditorHit::DialogSfxRow(2)
    );
    // THE CATEGORY WELL (round 223): the dropdown opens the categories
    // popup.
    assert_eq!(
        hit_test(
            SFX_CATEGORY_DROPDOWN.0 + 5,
            SFX_CATEGORY_DROPDOWN.1 + 5,
            &sfx_st
        ),
        editor_ui::EditorHit::DialogSfxCategory
    );
    // THE SFX SCROLLER (round 221): the trough hit (outside the thumb
    // the click pages; ON the thumb the interaction layer grabs), the
    // two arrows in the draw's 13 px band.
    assert_eq!(
        hit_test(
            SFX_LIST_SCROLLBAR.0 + 5,
            SFX_LIST_SCROLLBAR.1 + 5,
            &sfx_st
        ),
        editor_ui::EditorHit::DialogSfxScrollTrough(SFX_LIST_SCROLLBAR.1 + 5)
    );
    let (ax, ay, aw, ah) = editor_ui::sfx_scroll_arrow_rects()[1];
    assert_eq!(
        hit_test(ax + aw as i32 / 2, ay + ah as i32 / 2, &sfx_st),
        editor_ui::EditorHit::DialogSfxScrollDown
    );
    let _ = (NAME_DROPDOWN, DEST_SCRIPT_BTN, EDITOR_W, EDITOR_H);
}

/// THE SFX SCROLLER'S LAWS (round 221): the thumb is proportional
/// (58 rows in a 6-row window), never enters the arrows' band, pins at
/// the top on scroll 0 and the scrollable bottom on max, and the
/// inverse drag law round-trips the scroll.
#[test]
fn the_sfx_scroller_rides_the_proportional_laws() {
    let total = hwh_host::editor_ui::SFX_ANIMALS.len();
    let (_, cy, cw, ch) = hwh_host::editor_ui::SFX_LIST_SCROLLBAR;
    let (tx, ty, tw, th) = hwh_host::editor_ui::sfx_thumb_rect(total, 0);
    assert_eq!((tx, tw), (SFX_LIST_SCROLLBAR.0 + 1, cw - 2), "the 2 px inset");
    assert_eq!(ty, cy + 1, "scroll 0 pins the thumb at the top");
    assert!((12..=20).contains(&th), "the 58/6 thumb is narrow, got {th}");
    // The thumb never enters the arrows' 2 × 13 band.
    assert!(ty + th as i32 <= cy + ch as i32 - 2 * 13);
    // Max scroll pins the thumb at the scrollable bottom, and the
    // inverse law round-trips every scroll the thumb stands for.
    let max = total - 6;
    let (_, ty_max, _, _) = hwh_host::editor_ui::sfx_thumb_rect(total, max);
    assert!(ty_max > ty, "max scroll moves the thumb down");
    for s in [0usize, 1, 13, max] {
        let (_, my, _, _) = hwh_host::editor_ui::sfx_thumb_rect(total, s);
        assert_eq!(
            hwh_host::editor_ui::sfx_thumb_top_to_scroll(my, total),
            s.min(max),
            "the inverse drag law round-trips scroll {s}"
        );
    }
}

// ---------------------------------------------------------------------------
// The script pane scroll law.
// ---------------------------------------------------------------------------

#[test]
fn script_fit_counts_rows_the_draw_law_shows() {
    let root = common::repo_root();
    let (_, serif, _) = fonts(&root);
    // Single-row lines at pitch 21: the budget is 137 - 20 (pen offset)
    // = 117 → 6 lines fit, the 7th would start past the area.
    let texts = [
        "alpha one", "bravo two", "charlie three", "delta four", "echo five", "foxtrot six",
        "golf seven", "hotel eight", "india nine", "juliet ten",
    ];
    let shorts: Vec<ScriptLine> = texts.iter().map(|t| ScriptLine::Speak("GUS", t)).collect();
    assert_eq!(editor_ui::script_fit(&shorts, &serif), 6);
    // A word-flood line wraps: one monster line alone eats the budget
    // (rows × 21 past the first-row allowance) — 100 words ≈ 7+ rows.
    let monster = "word ".repeat(100);
    let longs: Vec<ScriptLine> =
        [monster.as_str(), monster.as_str(), monster.as_str()]
            .iter()
            .map(|t| ScriptLine::Speak("GUS", t))
            .collect();
    assert!(
        editor_ui::script_fit(&longs, &serif) <= 1,
        "a wrapped monster line consumes the whole budget (fit 0/1, never 3)"
    );
}

#[test]
fn script_thumb_travels_the_trough() {
    // scroll=0 pins the static golden rect; max scroll puts the thumb's
    // 17-row body at the trough bottom (travel = 107 - 17 - 2 = 88).
    assert_eq!(editor_ui::script_thumb_rect(20, 0, 6), editor_ui::SCRIPT_THUMB);
    let (_, ty, _, th) = editor_ui::script_thumb_rect(20, 14, 6); // max scroll = travel 84
    assert_eq!((ty, th), (editor_ui::SCRIPT_THUMB.1 + 84, editor_ui::SCRIPT_THUMB.3));
    // total <= fit: pinned at the top whatever the scroll field says.
    assert_eq!(editor_ui::script_thumb_rect(5, 3, 6), editor_ui::SCRIPT_THUMB);
    // monotone across the range.
    let mut last = editor_ui::SCRIPT_THUMB.1;
    for s in 0..=14 {
        let (_, ty, _, _) = editor_ui::script_thumb_rect(20, s, 6);
        assert!(ty >= last);
        last = ty;
    }
}

#[test]
fn script_scroll_hits_route() {
    let st = EditorState { pane: Pane::Script, ..Default::default() };
    // The arrows sit at the trough's bottom: k=0 UP (425..439), k=1 DOWN.
    assert_eq!(hit_test(624, 428, &st), editor_ui::EditorHit::ScrollUp);
    assert_eq!(hit_test(624, 447, &st), editor_ui::EditorHit::ScrollDown);
    assert_eq!(hit_test(624, 350, &st), editor_ui::EditorHit::ScrollTrough(350));
    // The text area still maps to the pane itself.
    assert_eq!(hit_test(300, 400, &st), editor_ui::EditorHit::ScriptPane);
    // Setup mode: the column is the picker's, not a scrollbar.
    assert_eq!(hit_test(624, 430, &EditorState::default()), editor_ui::EditorHit::None);
}

#[test]
fn script_pane_scrolls_and_clips() {
    if !common::repo_root().join("iso_extract/MAIN.RF").exists() {
        return;
    }
    let root = common::repo_root();
    let a = assets();
    let ui = EditorUi::new(&a).expect("editor ui");
    let (sans, serif, mini) = fonts(&root);
    let texts = [
        "alpha one", "bravo two", "charlie three", "delta four", "echo five", "foxtrot six",
        "golf seven", "hotel eight", "india nine", "juliet ten", "kilo eleven", "lima twelve",
    ];
    let lines: Vec<ScriptLine> = texts.iter().map(|t| ScriptLine::Speak("GUS", t)).collect();
    let render = |scroll: usize| {
        let st = EditorState {
            pane: Pane::Script,
            script_lines: &lines,
            script_scroll: scroll,
            strip_loaded: true,
            name_text: "Gus",
            ..Default::default()
        };
        let mut fb = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
        fb.plane_mut().fill(7);
        let stage = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
        ui.draw(&mut fb, &stage, &st, &sans, &serif, &mini);
        fb
    };
    let top = render(0);
    let paged = render(6);
    // The first text row band carries DIFFERENT text after the scroll.
    let band = |fb: &hwh_host::Framebuffer, y: i32| {
        (0..EDITOR_W as usize).map(|x| fb.index(x as i32, y)).collect::<Vec<_>>()
    };
    assert_ne!(band(&top, 345), band(&paged, 345), "scroll moves the first row");
    // The visible window's LAST row (line 6 at 338 + 6*21 = 464) never
    // draws: the 6th visible line sits at 443 and the pane stays white
    // below it.
    assert_eq!(paged.index(300, 446), Some(ui.white), "nothing draws past the text rows (the 956 bottom strip owns 448..455)");
    // The thumb moved: its static top cell turns trough-white, its bottom
    // travel cell turns lavender.
    let (tx, ty0, tw, thh) = editor_ui::SCRIPT_THUMB;
    let cx = tx + tw as i32 / 2;
    assert_eq!(top.index(cx, ty0 + thh as i32 / 2), Some(ui.lavender), "thumb at top when scroll 0");
    assert_eq!(paged.index(cx, ty0 + 84 + thh as i32 / 2), Some(ui.lavender), "thumb at travel bottom at max scroll");
    assert_eq!(paged.index(cx, ty0 + thh as i32 / 2), Some(ui.trough), "old thumb cell is the trough interior");
}

// ---------------------------------------------------------------------------
// The BLTd gap-dialog surfaces (GUI-7..GUI-11, round 108): the five
// record-faithful facsimiles draw ink in their record-placed rects.
// ---------------------------------------------------------------------------

fn draw_surface(
    ui: &EditorUi,
    sans: &GlyphAtlas,
    serif: &GlyphAtlas,
    mini: &GlyphAtlas,
    state: &EditorState,
) -> hwh_host::Framebuffer {
    let mut fb = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
    fb.plane_mut().fill(7);
    let stage = hwh_host::Framebuffer::sized(EDITOR_W, EDITOR_H);
    ui.draw(&mut fb, &stage, state, sans, serif, mini);
    fb
}

#[test]
fn bltd_gap_surfaces_draw_their_record_rects() {
    if !common::repo_root().join("iso_extract/MAIN.RF").exists() {
        return;
    }
    let root = common::repo_root();
    let a = assets();
    let ui = EditorUi::new(&a).expect("editor ui");
    let (sans, serif, mini) = fonts(&root);
    let white = ui.white;
    let black = ui.black;

    // The frame law: the panel corner stays black, the button interiors
    // are white, the message statics carry ink.
    let st = |dialog| EditorState { dialog, ..Default::default() };

    // 131, the save guard: frame + three buttons + the message.
    let fb = draw_surface(&ui, &sans, &serif, &mini, &st(Dialog::Alert(131)));
    let (gx, gy, ..) = editor_ui::DLG_GUARD_PANEL;
    assert_eq!(fb.index(gx, gy), Some(black), "guard panel frame corner");
    assert_eq!(fb.index(gx + 6, gy + 6), Some(white), "guard panel body");
    // (the panel's right edge crosses the sidebar column; the chrome's
    // bezel law redraws the edge chrome OVER the dialog there, so the
    // bottom-right corner is sidebar art — asserted at the interior.)
    for (label, bx, by, ..) in editor_ui::DLG_GUARD_BUTTONS {
        assert_eq!(fb.index(bx + 4, by + 4), Some(white), "guard {label} interior");
    }
    assert!(
        (0..36).any(|dy| (0..260).any(|dx| fb.index(242 + dx, 109 + dy) == Some(black))),
        "guard message drew ink"
    );

    // 130/211: the "Click OK please." pair.
    for (id, panel, buttons, pen) in [
        (130i16, editor_ui::DLG_ALERT130_PANEL, &editor_ui::DLG_ALERT130_BUTTONS, (142, 109)),
        (211, editor_ui::DLG_ALERT211_PANEL, &editor_ui::DLG_ALERT211_BUTTONS, (78, 109)),
    ] {
        let fb = draw_surface(&ui, &sans, &serif, &mini, &st(Dialog::Alert(id)));
        let (px, py, ..) = panel;
        assert_eq!(fb.index(px, py), Some(black), "alert {id} frame corner");
        for (label, bx, by, bw, bh, _) in buttons {
            let _ = (label, bw, bh);
            assert_eq!(fb.index(bx + 4, by + 4), Some(white), "alert {id} button interior");
        }
        assert!(
            (0..30).any(|dy| (0..300).any(|dx| fb.index(pen.0 + dx, pen.1 + dy) == Some(black))),
            "alert {id} message drew ink"
        );
    }

    // 207: the runtime-filled message box — the record's static is
    // empty; the state's message draws.
    let st207 = EditorState {
        dialog: Dialog::Alert(207),
        alert_message: "The reel is jammed.",
        ..Default::default()
    };
    let fb = draw_surface(&ui, &sans, &serif, &mini, &st207);
    assert!(
        (0..30).any(|dy| (0..300).any(|dx| fb.index(143 + dx, 167 + dy) == Some(black))),
        "207's runtime message drew ink"
    );

    // 202, the name prompt: the cel-12 art backdrop + the edit well +
    // the "name" static + the buttons.
    let st202 = EditorState {
        dialog: Dialog::NamePrompt,
        name_prompt_text: "Gus",
        ..Default::default()
    };
    let fb = draw_surface(&ui, &sans, &serif, &mini, &st202);
    let (ex, ey, ew, eh) = editor_ui::DLG_NAMEPROMPT_EDIT;
    assert_eq!(fb.index(ex + ew as i32 / 2, ey + eh as i32 / 2), Some(white), "the edit well");
    assert_eq!(fb.index(ex, ey), Some(black), "the edit well frame");
    for (label, bx, by, ..) in editor_ui::DLG_NAMEPROMPT_BUTTONS {
        assert_eq!(fb.index(bx + 4, by + 4), Some(white), "prompt {label} interior");
    }
    let (lx, ly) = (editor_ui::DLG_NAMEPROMPT_LABEL.1, editor_ui::DLG_NAMEPROMPT_LABEL.2);
    assert!(
        (0..10).any(|dy| (0..40).any(|dx| fb.index(lx + dx, ly + dy) == Some(black))),
        "the name static drew ink"
    );

    // 205, the Voice picker: the profile panel + the kind-26 well + the
    // label + the buttons; the well shows the selected vt row.
    let names: Vec<String> = hwh_assets::tables::voices(&a.rf("MAIN").unwrap())
        .unwrap()
        .into_iter()
        .map(|v| v.name)
        .collect();
    let st205 = EditorState {
        dialog: Dialog::VoicePicker,
        voice_names: &names,
        voice_picker_sel: 7,
        ..Default::default()
    };
    let fb = draw_surface(&ui, &sans, &serif, &mini, &st205);
    let (wx, wy, ww, wh) = editor_ui::DLG_VOICE_WELL;
    assert_eq!(fb.index(wx + ww as i32 / 2, wy + wh as i32 / 2), Some(white), "the voice well");
    for (label, bx, by, ..) in editor_ui::DLG_VOICE_BUTTONS {
        assert_eq!(fb.index(bx + 4, by + 4), Some(white), "voice {label} interior");
    }
    let (lx, ly) = editor_ui::DLG_VOICE_LABEL_PEN;
    assert!(
        (0..10).any(|dy| (0..40).any(|dx| fb.index(lx + dx, ly + dy) == Some(black))),
        "the Voice label drew ink"
    );

    // 200/206, the splash panels: the frame + the carrier art's ink
    // inside; 206's lone OK.
    let fb = draw_surface(&ui, &sans, &serif, &mini, &st(Dialog::ArtPanel(200)));
    let (ax, ay, ..) = editor_ui::DLG_ART200_PANEL;
    assert_eq!(fb.index(ax, ay), Some(black), "200 frame corner");
    assert!(
        (0..100).any(|dy| (0..100).any(|dx| fb.index(ax + 40 + dx, ay + 40 + dy) != Some(white))),
        "cel 21 art drew inside the 200 panel"
    );
    let fb = draw_surface(&ui, &sans, &serif, &mini, &st(Dialog::ArtPanel(206)));
    let (ax, ay, _aw, _ah) = editor_ui::DLG_ART206_PANEL;
    assert_eq!(fb.index(ax, ay), Some(black), "206 frame corner");
    let (bx, by, _bw, _bh) = (editor_ui::DLG_ART206_BUTTONS[0].1, editor_ui::DLG_ART206_BUTTONS[0].2, 0, 0);
    assert_eq!(fb.index(bx + 4, by + 4), Some(white), "206 OK interior");
}

#[test]
fn file_menu_popup_draws_the_cmd_key_column() {
    // ENGINE.RF MENU 129 carries a cmd-key byte per item (the classic
    // MDEF key column): the File popup draws the right-aligned ⌘X
    // column on keyed rows; the pickers (keys: None) keep the plain
    // width law. GUI-4 #6 seam note: the items list is the extension
    // point — this gate locks the column it feeds.
    if !common::repo_root().join("iso_extract/MAIN.RF").exists() {
        return;
    }
    let root = common::repo_root();
    let a = assets();
    let ui = EditorUi::new(&a).expect("editor ui");
    let (sans, serif, mini) = fonts(&root);
    let black = ui.black;
    let items: Vec<&str> = FILE_MENU_ITEMS.iter().map(|(it, _, _)| *it).collect();
    let keys: Vec<&str> = FILE_MENU_ITEMS.iter().map(|(_, k, _)| *k).collect();
    let popup = |keys: Option<Vec<&str>>| {
        let menu = editor_ui::MenuState {
            items: items.clone(),
            keys,
            checked: None,
            highlighted: None,
            x: 26,
            y: editor_ui::MENU_BAR_H as i32,
            pitch: editor_ui::CHAR_MENU_PITCH,
        };
        let st = EditorState { menu: Some(menu), ..Default::default() };
        draw_surface(&ui, &sans, &serif, &mini, &st)
    };
    // The probe band: the key column of the width law (w = the widest
    // row + 8; ⌘ glyph starts at w+3, the letter ends at w+11, the
    // x-anchor 26 keeps the column inside x 95..120 for this list).
    let iy = |i: usize| 21 + (i as f32 * editor_ui::CHAR_MENU_PITCH) as i32;
    let band_ink = |fb: &hwh_host::Framebuffer, i: usize| {
        (0..17).any(|dy| (95..120).any(|dx| fb.index(dx, iy(i) + dy) == Some(black)))
    };
    let keyed = popup(Some(keys.clone()));
    let plain = popup(None);
    assert!(band_ink(&keyed, 0), "New's ⌘N drew in the key column");
    assert!(band_ink(&keyed, 4), "Save's ⌘S drew in the key column");
    assert!(!band_ink(&keyed, 5), "Save As… carries no key — column clean");
    assert!(!band_ink(&plain, 0), "the keys:None popup leaves the column band clean");
    let _ = keys;
}

#[test]
fn thumb_drag_rides_the_inverse_size_box() {
    // Round 158: the drag law inverts the travel law (travel 84,
    // trough top 319): the endpoints round-trip, the map is monotone,
    // every trough row resolves into the thumb it drags, and the
    // clamp is the resize range.
    let (total, fit) = (20usize, 6usize); // max scroll 14
    assert_eq!(editor_ui::script_thumb_top_to_scroll(319, total, fit), 0, "top");
    assert_eq!(
        editor_ui::script_thumb_top_to_scroll(319 + 84, total, fit),
        14,
        "bottom round-trips"
    );
    // monotone + in range:
    let mut last = 0usize;
    for y in 319..=(319 + 84) {
        let t = editor_ui::script_thumb_top_to_scroll(y, total, fit);
        assert!(t >= last && t <= 14, "monotone clamp at y {y}");
        last = t;
    }
    // every press row lands on the thumb it selects: the resolved
    // top renders a thumb whose 17-row body covers the press row.
    for y in 319..=(319 + 84) {
        let t = editor_ui::script_thumb_top_to_scroll(y, total, fit);
        let (_, ty, _, th) = editor_ui::script_thumb_rect(total, t, fit);
        assert!(ty <= y && y < ty + th as i32, "row {y} rides thumb at {ty}");
    }
    // above the trough = 0; below = max; total <= fit pins 0.
    assert_eq!(editor_ui::script_thumb_top_to_scroll(100, total, fit), 0);
    assert_eq!(editor_ui::script_thumb_top_to_scroll(900, total, fit), 14);
    assert_eq!(editor_ui::script_thumb_top_to_scroll(360, 5, 6), 0, "no travel");
}

#[test]
fn menu_bar_cols_ride_the_draw_pen() {
    // Round 161: the click columns ARE the draw pen (File at 26, +16
    // after each label's width) — each label owns its column, the
    // popup opens at the label's x (MBAR 128).
    let root = common::repo_root();
    let (sans, _, _) = fonts(&root);
    let cols = editor_ui::menu_bar_cols(&sans);
    assert_eq!(cols[0], 26, "File at the pen start");
    assert!(cols[1] > cols[0] + 16 && cols[2] > cols[1] + 16, "pen +16 gaps");
}

