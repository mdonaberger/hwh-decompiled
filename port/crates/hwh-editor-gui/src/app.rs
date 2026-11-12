//! The editor app: menu bar, script pane, stage canvas, inspector +
//! cast picker, preview. The rustvoicetts GUI pattern (eframe 0.37,
//! `App::ui`).
//!
//! The cast picker's slot click opens THE DESIGN PICKER (the C's cast
//! screen look): one cell per ACTR design 1..22 — the pose-0 stance
//! icon at 2× plus the CastDb name, the slot's current design carrying
//! the chrome's red selection frame; a cell click stages through
//! `add_cast_member` (the CastBtn path) and closes the grid.
//! `HWH_EDITOR_PICKER_PROBE=<slot>` opens it on the first frame (the
//! GUI smoke seam — capture the popup without a click).
//!
//! Canvas feed: the contract's `hwh_editor::render_stage(&doc, &assets)`
//! → `StageFrame { 640×455 rgba }` → one egui texture, refreshed only on
//! the dirty flag (an edit frame), never per idle frame.
//!
//! Laws consumed, never re-derived: `stage_backdrop_cel` (the row×10 /
//! (scene+24)×10 pair per row_space — placement.rs), the actor window
//! rect (cel_resolution.rs law 3), the VOX voice map (hwh-editor::voice,
//! the 26-entry vt table over the 20 Win16 rows).

use std::path::PathBuf;

use eframe::egui;
use egui::{Color32, ColorImage, DragValue, TextureHandle, TextureOptions};

use hwh_assets::{cast::CastDb, Assets};
use hwh_host::{STAGE_H, STAGE_ORIGIN, STAGE_W};

use hwh_host::editor_ui::{Dialog as ChromeDialog, EditorHit, EditorState, EditorUi, MenuState, Pane as ChromePane, ScriptLine, TITLE_DURATION_DEFAULT};

use crate::model::{CastMember, Para, ParaKind, PlayDoc};
use crate::preview;
use crate::stage::{cast_thumbnails, hit_rects, ActorHit, CastThumb};

/// Editor modes: the live doc, a frozen preview frame from the walk,
/// or the theater (round 48: live playback — frames + the mixdown).
pub(crate) enum Mode {
    Edit,
    Preview(Box<preview::Preview>),
    Theater(Box<crate::theater::Theater>),
}

/// The editor shell's window-geometry law (WINDOW-GEOM round 106).
///
/// The golden editor document window is **652×488** — border rect
/// (314,142)–(965,629) in `golden/macos9/sessions/wake3.png` and the
/// byte-identical rect in `step_setting.png` — the same chrome class as
/// the VIS-4 theater facade (652×488 + 1-px shadow), with a 640-wide
/// content area that embeds the chrome plane at **1:1** (stage panel at
/// content (11,7) 500×250, `editor_ui::STAGE_PANEL`; strips span the
/// full 640 columns).
///
/// The port keeps its owner-adjudicated furniture (GUI-4 #1 the egui top
/// bar, #2 the 460-px script pane), which the 652-px golden window
/// cannot host beside the 640-px chrome; the shell therefore lands the
/// golden's *chrome scale* law instead of its raw rect: the window is
/// sized so the 640×455 chrome renders at zoom **1.0** (golden pixels
/// 1:1) — pane 460 + measured 19-px panel margins + chrome width, and
/// measured 96-px top region + chrome height + 6-px bottom margin.
pub const SCRIPT_PANE_W: f32 = 460.0;
pub const SHELL_MARGIN_W: f32 = 19.0;
pub const SHELL_TOP_H: f32 = 96.0;
pub const SHELL_MARGIN_H: f32 = 6.0;

/// Inner size that pins `fit_zoom` to exactly 1.0 for the editor chrome.
pub fn shell_inner_size() -> [f32; 2] {
    [
        SCRIPT_PANE_W + SHELL_MARGIN_W + f32::from(STAGE_W),
        SHELL_TOP_H + f32::from(STAGE_H) + SHELL_MARGIN_H,
    ]
}

/// The picker's open popup state (the chrome draws it; hit_test routes it).
pub struct ChromeMenu {
    /// Owned strings: the Voice picker's rows are runtime VOX names, not
    /// the corpus's 'static tables (round 108, GUI-9).
    pub items: Vec<String>,
    /// Optional per-item ⌘-key letters (the ENGINE.RF MENU 129 cmd-key
    /// bytes; the File popup's rows, GUI-4 #6's seam note: "the seam's
    /// items list is the single place to extend"). `None` = plain rows.
    pub keys: Option<Vec<String>>,
    pub checked: Option<usize>,
    pub x: i32,
    pub y: i32,
    pub pitch: f32,
    /// THE MENU KEYBOARD (round 165): the highlighted row (arrows
    /// step the REAL rows, skipping separators; Enter rides the same
    /// MenuItem dispatch the mouse rides). `None` = nothing lit.
    pub sel: Option<usize>,
    /// Draw the chrome menu bar above the popup (the File-menu seam's
    /// state; the dropdowns ride the editor chrome without a bar).
    pub bar: bool,
}

/// THE MENU STEP (round 165): arrows walk the popup's REAL rows,
/// skipping the separators (the "" rows the popup draws as gaps);
/// from no selection, Down takes the first real row, Up the last;
/// the ends pin.
fn step_menu(rows: &[String], cur: Option<usize>, up: bool) -> Option<usize> {
    let real = |i: usize| rows.get(i).is_some_and(|t| !t.is_empty());
    let cur = match cur {
        Some(c) if real(c) => c,
        _ => {
            return if up {
                (0..rows.len()).rev().find(|i| real(*i))
            } else {
                (0..rows.len()).find(|i| real(*i))
            };
        }
    };
    let mut i = cur as i32;
    loop {
        let n = i + if up { -1 } else { 1 };
        if n < 0 || n as usize >= rows.len() {
            return Some(cur);
        }
        i = n;
        if real(i as usize) {
            return Some(i as usize);
        }
    }
}

/// THE POPUP TYPE-AHEAD (round 166): one printable key press (no
/// ⌘ riding) is the letter Mac type-select seeks on. `Event::Text`
/// is egui's printable lane — arrows and modifiers stay out. The
/// popup CONSUMES the letter (the modal law: the focused line edit
/// under the popup must not also receive it).
fn menu_typed(ctx: &egui::Context) -> Option<char> {
    ctx.input_mut(|i| {
        if i.modifiers.command {
            return None;
        }
        let hit = i
            .events
            .iter()
            .find_map(|e| match e {
                egui::Event::Text(t) => t.chars().next().filter(|c| !c.is_whitespace()),
                _ => None,
            });
        if hit.is_some() {
            i.events.retain(|e| !matches!(e, egui::Event::Text(_)));
        }
        hit
    })
}

/// THE SEEK LAW (round 166): from the highlight, scan FORWARD
/// (cycling past the tail) for the first real row whose head letter
/// matches, case-insensitive — typing the same letter again walks to
/// the NEXT match. `None` = no row starts with the letter.
fn seek_menu(rows: &[String], cur: Option<usize>, ch: char) -> Option<usize> {
    let n = rows.len();
    if n == 0 {
        return None;
    }
    let start = cur.map_or(0, |c| (c + 1) % n);
    for k in 0..n {
        let i = (start + k) % n;
        if let Some(t) = rows.get(i) {
            if t.chars().next().is_some_and(|c| c.eq_ignore_ascii_case(&ch)) {
                return Some(i);
            }
        }
    }
    None
}
/// A doc snapshot's fingerprint (the close-guard's comparison key).
fn fingerprint(bytes: &[u8]) -> u64 {
    use std::hash::{Hash, Hasher};
    let mut h = std::collections::hash_map::DefaultHasher::new();
    bytes.hash(&mut h);
    h.finish()
}

pub struct EditorApp {
    pub doc: PlayDoc,
    /// The open/save path field (the rustvoicetts precedent: a typed
    /// path, no file-dialog dependency).
    pub path: String,
    pub root: Option<PathBuf>,
    pub assets: Option<Assets>,
    pub db: Option<CastDb>,
    /// The 22 designs' stance thumbnails (palette-realized images).
    pub thumbs: Vec<CastThumb>,
    /// Their egui textures (built lazily inside the UI pass).
    pub stage_tex: Option<TextureHandle>,
    pub hits: Vec<ActorHit>,
    pub dirty: bool,
    /// The title bar's last-sent string (round 168): send the OS
    /// command only on change.
    pub shown_title: String,
    /// The bar's dot state (round 168): the close-guard's unsaved
    /// verdict, re-measured on the mutation frames only.
    pub last_unsaved: bool,
    pub selected: Option<i16>,
    pub grab: Option<(f32, f32)>, // drag offset in stage pixels
    pub error: Option<String>,
    pub status: String,
    pub(crate) mode: Mode,
    /// The scene picker's edit buffer (applied through set_scene_row).
    pub scene_row_edit: i16,
    // ---- the pixel-exact chrome (hwh-host::editor_ui) ---------------------
    /// The bottom pane mode + the dialog over the stage + an open popup.
    pub chrome_pane: ChromePane,
    pub chrome_dialog: ChromeDialog,
    /// (items, checked, x, y, pitch)
        pub chrome_menu: Option<ChromeMenu>,
    /// The Titles dialog's edit buffer (an invisible TextEdit over the
    /// chrome's text area; committed through `PlayDoc::set_title`).
    pub title_edit: String,
    pub editor_ui: Option<EditorUi>,
    // The embedded font corpus (hwh-assets::faces) — the GUI formerly
    // read these from the gitignored golden/ tree at runtime.
    pub font_sans: &'static hwh_assets::GlyphAtlas,
    pub font_serif: &'static hwh_assets::GlyphAtlas,
    pub font_mini: &'static hwh_assets::GlyphAtlas,
    /// Picker thumbnails (owned cels; the state borrows them per frame).
    pub scene_thumbs: Vec<Option<hwh_assets::Im08Image>>,
    pub char_thumbs: Vec<Option<hwh_assets::Im08Image>>,
    pub pose_thumbs: Vec<Option<hwh_assets::Im08Image>>,
    /// The pose ids the design ACTUALLY ships (its POSE rows, id order) —
    /// the four wells show THESE, not a fixed quartet 0..3.
    pub pose_ids: Vec<i16>,
    /// The char strip's Actions… well: opens the design's pose list.
    pub action_open: bool,
    /// THE STRIP ART STAMP (round 185): `base:designs…` — the strip
    /// thumbs rebuild when the WINDOW, the cast, or a design moves
    /// (the pose wells' live re-resolution law on the strip's art).
    pub strip_stamp: String,
    /// THE ACTIONS POPUP HIGHLIGHT (round 170): the lit row's index
    /// in the pose list (Enter applies it, the button's lane).
    pub action_sel: Option<usize>,
    /// (design, facing, current pose) — flipping re-resolves the wells
    /// (mirrored art) and a pose/mood change moves the +57 red band.
    pub pose_key: Option<(u32, i16, Option<i16>)>,
    /// Per-design portrait composites (face+eye+mouth — the strip/profile
    /// law), resolved lazily for the selected member.
    pub portrait_cache: std::collections::HashMap<u32, Option<hwh_assets::Im08Image>>,
    /// The script pane's scroll (line-granular; clamped at draw).
    pub chrome_scroll: usize,
    /// THE THEATER PAUSE (round 190): SPACE freezes the head; the
    /// wall-clock walk resumes at the audio cursor (the pump's law).
    pub theater_paused: bool,
    /// THE LIVE TEXT SCROLL (round 148): the ord33 clip/seek law's
    /// production host (`hwh_editor::TextScroll`) — the pane's line
    /// block, the fn42 resize range, the fn44 top read, the fn46
    /// select seek (stride Move1 refills the row slot).
    pub scroll: hwh_editor::TextScroll,
    /// THE LIVE LINE-EDIT OBJECT (round 149): the edited row IS the
    /// ord34 TextList object — select `load`s the slot's bytes (the
    /// C++ pane's current-line ctor), typing re-`load`s (in-place
    /// re-init), `text()` is the TextDup2 display read.
    pub line_obj: hwh_editor::LineEdit,
    /// THE LIVE PICKER GATE (round 150): the design-picker popup IS
    /// the ord45 text-list pane — open ShowHide/Relink lights the
    /// cells, a cell click arms the pair (PairSet45: d1 = the design
    /// label LONG, d2 = the character slot) and confirms (PairApply45
    /// binds, Ord24Get fetches the picked kid, Sync45 keys the popup
    /// list), close-without-pick PairClear-disarms.
    pub picker_gate: hwh_editor::PickerGate,
    /// THE LIVE PASTE LINE (round 151): ⌘V runs the ord45 pane's
    /// ClipPaste45 — CF_TEXT through the CR-strip copy loop, the rows
    /// append to the doc; "Label<quote" resolves the speaker.
    pub paste: hwh_editor::ScriptPaste,
    /// THE LIVE PANE OPS (round 152): the Script pane's selection rides
    /// the ord45 DispId45 di == 3 op — the triple-query max ladder
    /// (ties fall to q3) lands the delta, the top rides top + r.
    pub pane_ops: hwh_editor::PaneOps,
    /// The picker's selected indices.
    pub chrome_scene_sel: Option<usize>,
    pub chrome_char_sel: Option<usize>,
    /// The open design picker: the character-slot index it picks for
    /// (the cast picker's art grid — one cell per ACTR design). None =
    /// closed.
    pub design_open: Option<usize>,
    /// THE PICKER KEYBOARD HIGHLIGHT (round 164): the arrow-key cell
    /// under selection in the open grid (None = none highlighted;
    /// Enter stages it, the CastBtn path).
    pub design_sel: Option<usize>,
    /// The 22 designs' pose-0 stance icons (`CelResolver::pose_thumb`,
    /// the +56 icon cel family), parallel to `thumbs` — resolved ONCE
    /// on first open; the cast DB never changes at runtime, so the
    /// cells never rebuild (unlike the pose wells' re-resolution law).
    pub design_icons: Vec<Option<hwh_assets::Im08Image>>,
    /// The icons' egui textures (built lazily inside the UI pass).
    pub design_tex: Vec<Option<TextureHandle>>,
    /// Where the grid opened (the slot click's screen point — the
    /// popup rides up-left of it, over the canvas).
    pub design_anchor: egui::Pos2,
    /// `HWH_EDITOR_PICKER_PROBE=<slot>`: open the design picker on the
    /// first frame — the GUI smoke seam (the `--nogui` gate cannot see
    /// egui widgets; this gives the capture path a click-free open).
    pub picker_probe: Option<usize>,
    /// `HWH_EDITOR_SCENE_PROBE=<slot>` (GUI-6 seam): the setting strip's
    /// red selection frame on that slot (a click-free scene-cell state).
    pub scene_probe: Option<usize>,
    /// `HWH_EDITOR_SCRIPT_PROBE=1` (GUI-6 seam): the script pane with
    /// para 0 selected + its edit zone focused (a click-free script
    /// state; binds only when the doc has script lines).
    pub script_probe: bool,
    /// `HWH_EDITOR_FILEMENU_PROBE=1` (GUI-6 seam): the chrome menu bar
    /// with the File menu popup open (MENU 129 items verbatim).
    pub filemenu_probe: bool,
    /// `HWH_EDITOR_THEATER_PROBE=1` (GUI-6 seam): enter the theater on
    /// the first frame (a click-free 🎬 state for the capture path).
    pub theater_probe: bool,
    /// The script pane's selected cue (an index into `doc.script`) —
    /// the line whose block the edit zone binds (click a line to select).
    pub script_sel: Option<usize>,
    /// The selected cue's edit buffer — egui owns the typing (cursor +
    /// selection); every change commits through `Para::set_text` (the
    /// Titles-dialog invisible-zone pattern, over the pane's own rows).
    pub script_edit: String,
    /// Focus the edit zone when it binds a freshly clicked line.
    pub script_focus: bool,
    /// Last frame's zone focus — while held, the buffer owns the text
    /// (a rejected write keeps the typing for the owner to fix); on
    /// blur it re-syncs from the para (another edit path may have won).
    pub script_focused: bool,
    /// THE SIZE-BOX GRAB (round 158): Some(offset into the thumb) while
    /// the scrollbar thumb is dragged — the top rides the inverse
    /// thumb law every drag frame (the Mac proportional scroller twin).
    pub thumb_grab: Option<i32>,
    /// THE INSERT RECORD (round 160): the Mac classic text undo is the
    /// LAST insert — ONE slot, and ⌘Z toggles it back and forth (the
    /// EDIT MENU 130 "Undo ⌘Z" item). Some((row, text)) = the record;
    /// `row_edited` marks that the focused row's text moved since the
    /// last selection change (the record files on leaving).
    pub undo_slot: Option<(usize, String)>,
    pub row_edited: bool,
    /// THE SCRAP CELL (round 161): Copy/Cut's row text, pasted by the
    /// Edit popup — the Mac scrap twin inside the port.
    pub clip_cell: Option<String>,
    pub vox: Vec<hwh_assets::tables::VoxVoice>,
    // ---- the BLTd gap-dialog state (GUI-7..GUI-11, round 108) -------------
    /// The close-guard baseline: the hash of the doc as last saved or
    /// opened. A differing current serialization = unsaved changes, and
    /// a close request routes through BLTd 131 (Save / Cancel / Don't
    /// Save) instead of exiting. A serialize-Err counts as unsaved (an
    /// unencodable state is exactly what the guard exists for).
    pub saved_hash: Option<u64>,
    /// Queued by the guard's Save / Don't Save arms (dispatch_hit has no
    /// egui ctx) — the ui tail sends the actual ViewportCommand::Close.
    pub pending_close: bool,
    /// Set by the Don't Save arm: the close that follows is sanctioned,
    /// the guard must not re-arm on the closing frame (the doc is still
    /// unsaved by definition).
    pub close_bypass: bool,
    /// The 202 name prompt's live edit buffer (the invisible zone owns
    /// the typing; commit = DialogOk onto the selected member).
    pub name_prompt_edit: String,
    /// The Voice picker's rows — the 26 VOX casting names, parallel to
    /// `vox` (the vt table is the picker's data, GUI-9).
    pub voice_names: Vec<String>,
    /// The Voice picker's selected row (an index into `voice_names`).
    pub voice_sel: usize,
    /// THE STRIP WINDOW (round 182): the cast strip's seven-slot
    /// window start — an index into the cast vec. Casts longer than
    /// the fixed seven strip thumbs ride the window (⇧←/⇧→; [INFERENCE]
    /// the window law, the C's strip handler is unrendered).
    pub strip_base: usize,
    /// The runtime-filled message of BLTd 207 (its static is authored
    /// empty; hosts supply the text).
    pub alert_message: String,
    /// `HWH_EDITOR_ALERT_PROBE=<id>` (GUI-7 seam): open that alert
    /// record (130/131/207/211) on the first frame.
    pub alert_probe: Option<i16>,
    /// `HWH_EDITOR_NAMEPROMPT_PROBE=1` (GUI-8 seam): the 202 prompt.
    ///
    /// Round-139 trigger verdict: src2-CONFIRMED NEGATIVE — no editor
    /// arm opens 202. The dialog ctor (HH16 seg 34 @1108:1fa4) is
    /// reachable only through the engine's api dispatch (seg 16's
    /// 369-element table; the ctor = element 248, sole references are
    /// the table's own fixups at seg16:0x12bc/0x12c3), and the ids
    /// 130..211 occur NOWHERE in HH16.EXE as code immediates or DGROUP
    /// data — they exist only in MAIN.RF. The trigger is a script/token
    /// payload, not editor code, so the GUI seam stays probe-only (the
    /// payload lane lives in hwh-logic's token stream, not the editor).
    pub nameprompt_probe: bool,
    /// `HWH_EDITOR_VOICE_PROBE=1` (GUI-9 seam): the 205 Voice picker.
    /// Same round-139 negative as the 202 prompt (element-248 script
    /// dispatch; no editor-side arm).
    pub voice_probe: bool,
    /// `HWH_EDITOR_ARTPANEL_PROBE=<id>` (GUI-11 seam): the 200/206
    /// splash screens.
    pub artpanel_probe: Option<i16>,
    /// `HWH_EDITOR_PROFILE_PROBE=1` (GUI-10 seam): the EXISTING Profile
    /// drawer, click-free — a capture seam, NOT the authentic trigger.
    ///
    /// Round-139 re-hunt (src2, complete): NEGATIVE. The ctor's only
    /// references are the api-table fixups (element 248); no code
    /// immediate or DGROUP table in HH16 carries 204/205; the NE entry
    /// table registers no dialog entry point. src2-confirmed
    /// unresolvable from the editor side — the opener (if any) is
    /// engine/token data (see docs/readouts/GUI-10.md).
    pub profile_probe: bool,
}

impl EditorApp {
    pub fn new() -> Self {
        EditorApp {
            doc: PlayDoc::new(),
            path: "play.hhi".into(),
            root: resolve_root(),
            assets: None,
            db: None,
            thumbs: Vec::new(),
            stage_tex: None,
            hits: Vec::new(),
            dirty: true,
            shown_title: String::new(),
            selected: None,
            grab: None,
            last_unsaved: true,
            error: None,
            status: "ready".into(),
            vox: Vec::new(),
            mode: Mode::Edit,
            scene_row_edit: 0,
            chrome_pane: ChromePane::Setup,
            chrome_dialog: ChromeDialog::None,
            chrome_menu: None,
            title_edit: String::new(),
            editor_ui: None,
            font_sans: hwh_assets::faces::Face::Helv.atlas(),
            font_serif: hwh_assets::faces::Face::Times.atlas(),
            font_mini: hwh_assets::faces::Face::Mini.atlas(),
            scene_thumbs: Vec::new(),
            char_thumbs: Vec::new(),
            strip_stamp: String::new(),
            pose_thumbs: Vec::new(),
            pose_ids: Vec::new(),
            action_open: false,
            action_sel: None,
            pose_key: None,
            portrait_cache: std::collections::HashMap::new(),
            chrome_scroll: 0,
            theater_paused: false,
            scroll: hwh_editor::TextScroll::new(),
            line_obj: hwh_editor::LineEdit::new(),
            picker_gate: hwh_editor::PickerGate::default(),
            paste: hwh_editor::ScriptPaste::default(),
            pane_ops: hwh_editor::PaneOps::default(),
            chrome_scene_sel: None,
            chrome_char_sel: None,
            design_open: None,
            design_sel: None,
            design_icons: Vec::new(),
            design_tex: Vec::new(),
            design_anchor: egui::pos2(210.0, 30.0),
            picker_probe: std::env::var("HWH_EDITOR_PICKER_PROBE")
                .ok()
                .and_then(|v| v.trim().parse::<usize>().ok()),
            scene_probe: std::env::var("HWH_EDITOR_SCENE_PROBE")
                .ok()
                .and_then(|v| v.trim().parse::<usize>().ok()),
            script_probe: std::env::var("HWH_EDITOR_SCRIPT_PROBE")
                .ok()
                .is_some_and(|v| v.trim() == "1"),
            filemenu_probe: std::env::var("HWH_EDITOR_FILEMENU_PROBE")
                .ok()
                .is_some_and(|v| v.trim() == "1"),
            theater_probe: std::env::var("HWH_EDITOR_THEATER_PROBE")
                .ok()
                .is_some_and(|v| v.trim() == "1"),
            script_sel: None,
            script_edit: String::new(),
            script_focus: false,
            script_focused: false,
            thumb_grab: None,
            saved_hash: None,
            pending_close: false,
            undo_slot: None,
            row_edited: false,
            clip_cell: None,
            close_bypass: false,
            name_prompt_edit: String::new(),
            voice_names: Vec::new(),
            voice_sel: 0,
            strip_base: 0,
            alert_message: String::new(),
            alert_probe: std::env::var("HWH_EDITOR_ALERT_PROBE")
                .ok()
                .and_then(|v| v.trim().parse::<i16>().ok()),
            nameprompt_probe: std::env::var("HWH_EDITOR_NAMEPROMPT_PROBE")
                .ok()
                .is_some_and(|v| v.trim() == "1"),
            voice_probe: std::env::var("HWH_EDITOR_VOICE_PROBE")
                .ok()
                .is_some_and(|v| v.trim() == "1"),
            artpanel_probe: std::env::var("HWH_EDITOR_ARTPANEL_PROBE")
                .ok()
                .and_then(|v| v.trim().parse::<i16>().ok()),
            profile_probe: std::env::var("HWH_EDITOR_PROFILE_PROBE")
                .ok()
                .is_some_and(|v| v.trim() == "1"),
        }
    }

    /// Resolve the asset store + cast db + thumbnail images (lazy, honest
    /// failure: the banner explains; script editing still works — the
    /// model needs no assets). Texture upload happens in the UI pass.
    fn ensure_assets(&mut self) {
        if self.assets.is_none() {
            let Some(root) = self.root.clone() else {
                self.error.get_or_insert_with(|| {
                    "asset root not found — set HWH_ROOT to the hwh-decompiled repo root".into()
                });
                return;
            };
            match Assets::open(&root) {
                Ok(a) => self.assets = Some(a),
                Err(e) => {
                    self.error = Some(format!("assets: {e}"));
                    return;
                }
            }
        }
        if self.db.is_none() {
            if let Some(assets) = &self.assets {
                self.db = Some(hwh_assets::cast::load(assets));
            }
        }
        if self.thumbs.is_empty() {
            if let (Some(assets), Some(db)) = (&self.assets, &self.db) {
                self.thumbs = cast_thumbnails(assets, db);
            }
        }
        if self.vox.is_empty() {
            if let Some(assets) = &self.assets {
                if let Ok(rf) = assets.rf("MAIN") {
                    if let Ok(v) = hwh_assets::tables::voices(&rf) {
                        // The picker's rows ride the table (GUI-9): the 26
                        // casting names, in VOX id order.
                        self.voice_names = v.iter().map(|row| row.name.clone()).collect();
                        self.vox = v;
                    }
                }
            }
        }
        if self.editor_ui.is_none() {
            if let Some(assets) = &self.assets {
                match EditorUi::new(assets) {
                    Ok(ui) => self.editor_ui = Some(ui),
                    Err(e) => {
                        self.error.get_or_insert_with(|| format!("editor chrome: {e}"));
                    }
                }
            }
        }
    }


    // ---- file operations ------------------------------------------------

    pub(crate) fn open_play(&mut self) {
        let bytes = match std::fs::read(&self.path) {
            Ok(b) => b,
            Err(e) => {
                self.error = Some(format!("open {}: {e}", self.path));
                return;
            }
        };
        match hwh_hhi::Play::parse(&bytes) {
            Ok(play) => {
                let mut doc = PlayDoc::from_play(&play);
                self.ensure_assets();
                if let Some(assets) = &self.assets {
                    // Design resolution runs AFTER import (no assets arg
                    // in the contract signature — EditorModel note).
                    doc = doc.with_designs(assets);
                }
                self.doc = doc;
                self.scene_row_edit = self.doc.scene_row;
                self.selected = None;
                // THE WELL LIGHTS (round 173): the wells' red frames
                // ride the OLD play's picks — a swapped doc opens
                // unlit (the strip's twin: no member staged, nothing
                // selected).
                self.chrome_char_sel = None;
                self.chrome_scene_sel = None;
                self.strip_base = 0; // the window rides the OLD vec
                // The doc's line stream was replaced: the edit zone's cue
                // index is stale — drop the selection (the buffer with it).
                self.script_sel = None;
                self.script_edit.clear();
                self.undo_slot = None; // the insert record rides the OLD doc
                self.row_edited = false;
                self.script_focus = false;
                self.refresh_scroll();
                self.mode = Mode::Edit;
                self.dirty = true;
                self.error = None;
                self.status = format!(
                    "opened {} — version {} · {} staged · {} lines · row_space {}",
                    self.path,
                    self.doc.version,
                    self.doc.cast.len(),
                    self.doc.script.len(),
                    self.doc.row_space
                );
                // The close-guard baseline: the doc as opened (its own
                // serialization, not the file bytes — with_designs may
                // normalize the stream).
                self.saved_hash = self.doc.try_serialize().ok().map(|b| fingerprint(&b));
            }
            Err(e) => self.error = Some(format!("parse {}: {e}", self.path)),
        }
    }

    fn save_play(&mut self) {
        // THE LIVE SAVE TABLE (round 147): CastFlushDirty rides FIRST —
        // fn13 HN08B6 streams the flush-slot arms (a Hit per dirty cast
        // cell, ds:0x2200, then the ds:0x221d tail) over the ord-32
        // table, and the checked export writes the file (the C++ ⌘S
        // order: flush the dirty cells, then the stream hits disk).
        let arms = self.doc.flush_save_table();
        let flushed = arms
            .iter()
            .filter(|a| matches!(a, hwh_editor::FlushArm::Hit { .. }))
            .count();
        // try_serialize: the checked export — an unencodable doc state is
        // an inline message, never a panic (EditorModel note).
        match self.doc.try_serialize() {
            Ok(bytes) => match std::fs::write(&self.path, &bytes) {
                Ok(()) => {
                    self.error = None;
                    self.status = format!(
                        "saved {} ({} bytes) · flushed {flushed} cell(s)",
                        self.path,
                        bytes.len()
                    );
                    // The close-guard baseline moves to what just hit disk.
                    self.saved_hash = Some(fingerprint(&bytes));
                }
                Err(e) => self.error = Some(format!("save {}: {e}", self.path)),
            },
            Err(e) => self.error = Some(format!("cannot save: {e}")),
        }
    }

    /// The close-guard predicate (GUI-7, BLTd 131): the doc's current
    /// serialization differs from the last save/open baseline. Checked
    /// only at a close request (one serialize, not per frame).
    fn unsaved_changes(&self) -> bool {
        match self.doc.try_serialize() {
            Ok(bytes) => self.saved_hash != Some(fingerprint(&bytes)),
            Err(_) => true,
        }
    }

    /// THE CLOSE LANE (round 169): the File popup's Close/Quit rows,
    /// the ⌘W/⌘Q twins and the title-bar box all ride this — unsaved
    /// changes opens the record's 131 alert, else the queued close
    /// (the guard's Save / Don't Save outcomes land pending_close).
    fn close_play(&mut self) {
        if !self.close_bypass
            && self.chrome_dialog != ChromeDialog::Alert(131)
            && self.unsaved_changes()
        {
            self.chrome_dialog = ChromeDialog::Alert(131);
        } else {
            self.pending_close = true;
        }
    }

    /// THE POSE LANE (round 170): `set_member_stance` with the design's
    /// own pose id — mood/facing ride through untouched. The window's
    /// button row and the keyboard Enter share this law.
    fn apply_pose(&mut self, slot: i16, mood: i16, facing: i16, pose: i16, name: &str) {
        if let Err(e) = self.doc.set_member_stance(slot, pose, mood, facing) {
            self.error = Some(e);
        } else {
            self.dirty = true;
            self.status = format!("pose {pose} — {name}");
            self.action_open = false;
        }
    }

    fn new_play(&mut self) {
        self.doc = PlayDoc::new();
        self.saved_hash = None; // a fresh play is unsaved changes (the 131 guard's domain)
        self.scene_row_edit = 0;
        self.selected = None;
        self.chrome_char_sel = None; // the well lights ride the swap
        self.chrome_scene_sel = None;
        self.strip_base = 0; // the window rides the OLD vec
        self.script_sel = None;
        self.script_edit.clear();
        self.undo_slot = None; // the insert record rides the OLD doc
        self.row_edited = false;
        self.scroll = hwh_editor::TextScroll::new(); // a fresh pane's line block
        self.mode = Mode::Edit;
        self.dirty = true;
        self.status = "new play".into();
    }

    /// Enter the theater (round 48): synthesize the doc's speech, walk
    /// the movie, and play frames + mixdown synced. `audio` false =
    /// the silent wall-clock lane (no device probing).
    fn run_theater(&mut self, audio: bool) {
        let Some(root) = self.root.clone() else {
            self.error = Some("theater needs the repo root (open a play first)".into());
            return;
        };
        let play = match self.doc.try_to_play() {
            Ok(p) => std::sync::Arc::new(p),
            Err(e) => {
                self.error = Some(format!("cannot play: {e}"));
                return;
            }
        };
        let assets = match hwh_assets::Assets::open(&root) {
            Ok(a) => a,
            Err(e) => {
                self.error = Some(format!("theater: {e}"));
                return;
            }
        };
        self.error = None;
        self.status = "theater: orchestrating…".into();
        // GUI-5: paint the doc's own stage compose immediately (the
        // ticket's "paint the first composed frame" law) — the theater
        // pane is never black while the synth + schedule walk prepare.
        let placeholder = {
            let a = self.assets.as_ref().expect("assets resolved above");
            let (stage, _) = hwh_editor::render_stage_index(&self.doc, a);
            stage.plane().to_vec()
        };
        let (t, _worker) = crate::theater::start(play, assets, root, audio, Some(placeholder));
        self.mode = Mode::Theater(Box::new(t));
        self.theater_paused = false; // a fresh walk starts running
    }

    fn run_preview(&mut self) {
        let Some(assets) = self.assets.as_ref() else {
            self.error = Some("preview needs the asset store".into());
            return;
        };
        let walked = self
            .doc
            .try_to_play()
            .map_err(|e| format!("cannot preview: {e}"))
            .and_then(|play| preview::preview_first_frame(&play, assets, self.root.as_deref()));
        match walked {
            Ok(p) => {
                self.status = format!(
                    "preview: tick 0 — {} commands, ticks {}..{}, {} staged, {} cast misses",
                    p.stats.commands,
                    p.stats.first_tick,
                    p.stats.last_tick,
                    p.stats.actors_staged,
                    p.stats.cast_misses.len()
                );
                self.error = None;
                self.mode = Mode::Preview(Box::new(p));
                self.theater_paused = false; // the twin starts lit (191)
            }
            Err(e) => self.error = Some(e),
        }
    }

    fn add_cast_member(&mut self, design: u32, name: &str, voice: u8) {
        // Next free slot above every staged slot AND every authored Char
        // slot (the doc's chars are the export's cast stream; export
        // synthesizes the Char line for members without one —
        // EditorModel: key the member's name + voice_type).
        let max_char_slot = self.doc.chars.iter().map(|c| c.slot as i16).max().unwrap_or(0);
        let max_cast_slot = self.doc.cast.iter().map(|m| m.slot).max().unwrap_or(0);
        let slot = max_char_slot.max(max_cast_slot) + 1;
        let mut member_name = name.to_string();
        if self.doc.cast.iter().any(|m| m.name == member_name) {
            member_name = format!("{name} {slot}");
        }
        self.doc.cast.push(CastMember {
            slot,
            design,
            name: member_name.clone(),
            x: 250, // the 500×250 backdrop plane's middle
            y: 125,
            z: 0,
            pose: 0,
            mood: 0,
            facing: 0,
            voice_type: voice,
        });
        self.doc.stage_cast_slot(slot); // live save table: new = DIRTY
        self.selected = Some(slot);
        self.dirty = true;
        self.status = format!("staged {member_name} (slot {slot}, design {design})");
    }

    /// Open the cast picker's design grid for character-slot `slot` (the
    /// click's screen point anchors it). The 22 pose-0 stance icons
    /// resolve ONCE, on first open — the cast DB is immutable at runtime,
    /// so the cells never rebuild (the pose wells' re-resolution law does
    /// not apply here: designs don't move under a slot).
    fn open_design_picker(&mut self, slot: usize, anchor: egui::Pos2) {
        self.design_open = Some(slot);
        self.design_sel = None; // a fresh grid starts unhighlighted
        self.design_anchor = anchor;
        self.picker_gate
            .open(&self.thumbs.iter().map(|t| t.design).collect::<Vec<u32>>());
        if self.design_icons.len() != self.thumbs.len() && !self.thumbs.is_empty() {
            let Some(assets) = self.assets.as_ref() else {
                // Honest failure, the banner convention (assets resolve
                // before the chrome draws; this arm guards the probe).
                self.error = Some("design picker needs the asset store".into());
                self.design_open = None;
                return;
            };
            let mut resolver = hwh_logic::CelResolver::new(assets);
            self.design_icons = self
                .thumbs
                .iter()
                .map(|t| resolver.pose_thumb(t.design, 0, false))
                .collect();
            let resolved = self.design_icons.iter().filter(|i| i.is_some()).count();
            self.status = format!(
                "design picker: {}/{} stance cells (designs {}..{})",
                resolved,
                self.thumbs.len(),
                self.thumbs.first().map_or(0, |t| t.design),
                self.thumbs.last().map_or(0, |t| t.design)
            );
        }
    }

    /// THE STAGING LAW (the CastBtn path verbatim, round 141): the
    /// round-150 pair gate arms (design, slot) via PairSet45, the
    /// confirm lane applies it (Ord44Bind, Ord24Get(di) = the picked
    /// kid, Sync45 keys the popup list), the voice rides the ACTR
    /// row, the member stages at center. The keyboard Enter lane
    /// (round 164) rides the SAME path.
    fn stage_design_cell(&mut self, k: usize) {
        if let (Some(slot), Some(t)) = (self.design_open, self.thumbs.get(k)) {
            self.picker_gate.arm(t.design as i32, slot as i32, -2);
            self.picker_gate.confirm(0, k as u16);
            let voice = self
                .db
                .as_ref()
                .and_then(|db| db.actrs.get(&t.design))
                .map_or(0u8, |a| u8::try_from(a.voice()).unwrap_or(0));
            let (d, n) = (t.design, t.name.clone());
            // THE FRAME FOLLOWS THE WELL (round 198): the picker's
            // slot is the cast-VECTOR position (round 183) — the
            // frame is a WINDOW slot (round 182), so the staging
            // path scrolls the window to the well it just staged
            // into and lights `slot % 7` (a raw `Some(9)` lit no
            // cell 0..7).
            self.strip_base = slot / 7;
            self.chrome_char_sel = Some(slot % 7);
            self.add_cast_member(d, &n, voice);
        }
        self.design_open = None;
        self.design_sel = None;
    }

    /// THE SETTING LANE (round 175): the setting strip's slot i — the
    /// doc's row-space law (stage_backdrop_cel): the tens base of the
    /// current row + the slot. The thumb click and the [ / ] keys ride
    /// this ONE fn; the restage rewrite relinks the pane (Relink45).
    fn select_setting(&mut self, i: usize) {
        self.chrome_scene_sel = Some(i);
        let base = self.doc.scene_row - self.doc.scene_row % 10;
        if let Err(e) = self.doc.set_scene_row(base + i as i16) {
            self.error = Some(e);
        } else {
            self.dirty = true;
            self.relight_script_pane();
            // THE STRIP REPORTS THE SLOT (round 215): the thumb
            // click is the mouse twin of the 175 `[`/`]` cycle —
            // it reports the same law (2014), 1-based slot.
            self.status = format!("setting strip → slot {}", i + 1);
        }
    }

    /// THE BAR COLUMN OPENER (round 195): opens a bar column's popup
    /// — the click's items/pen law verbatim (161/171) — so the mouse
    /// and the System 7 keyboard step share ONE builder. The apple
    /// column rides File's pen (the bar's first x, 171's seam).
    fn bar_popup(&mut self, col: usize) {
        let cols = hwh_host::editor_ui::menu_bar_cols(self.font_sans);
        let (items, keys): (Vec<(String, String)>, bool) = match col {
            0 => (
                vec![("About Hollywood High…".to_string(), String::new())],
                false,
            ),
            1 => (
                hwh_host::editor_ui::FILE_MENU_ITEMS
                    .iter()
                    .map(|(t, k, _)| (t.to_string(), k.to_string()))
                    .collect(),
                true,
            ),
            2 => (
                hwh_host::editor_ui::EDIT_MENU_ITEMS
                    .iter()
                    .map(|(t, k, _)| (t.to_string(), k.to_string()))
                    .collect(),
                true,
            ),
            _ => (vec![("Subscribe…".to_string(), String::new())], false),
        };
        let px = match col {
            0 | 1 => cols[0],
            2 => cols[1],
            _ => cols[2],
        };
        self.chrome_menu = Some(ChromeMenu {
            items: items.iter().map(|(t, _)| t.clone()).collect(),
            keys: keys.then(|| items.iter().map(|(_, k)| k.clone()).collect()),
            checked: None,
            x: px,
            y: hwh_host::editor_ui::MENU_BAR_H as i32,
            pitch: hwh_host::editor_ui::CHAR_MENU_PITCH,
            sel: None,
            bar: true,
        });
        self.dirty = true;
        self.status = format!("menu: {}", ["apple", "file", "edit", "online"][col.min(3)]);
    }

    /// The open popup's bar column (the step's start point). The
    /// apple column shares File's pen, so the pair steps File→Edit
    /// (171's seam law).
    fn bar_col(&self) -> usize {
        let cols = hwh_host::editor_ui::menu_bar_cols(self.font_sans);
        match self.chrome_menu.as_ref() {
            Some(m) if m.bar => {
                if m.x >= cols[2] {
                    3
                } else if m.x >= cols[1] {
                    2
                } else {
                    1
                }
            }
            _ => 1,
        }
    }

    // ---- canvas interaction ----------------------------------------------

    /// Topmost actor under a stage point (compose's z law: ascending z,
    /// stable — ties resolve to the last staged record).
    fn hit_test(&self, sx: f32, sy: f32) -> Option<i16> {
        let mut best: Option<(i16, i16)> = None; // (slot, z)
        for h in &self.hits {
            let inside = sx >= h.x as f32
                && sx < (h.x + h.w) as f32
                && sy >= h.y as f32
                && sy < (h.y + h.h) as f32;
            if inside {
                let z = self
                    .doc
                    .cast
                    .iter()
                    .find(|m| m.slot == h.slot)
                    .map_or(0, |m| m.z);
                if best.is_none_or(|(_, bz)| z >= bz) {
                    best = Some((h.slot, z));
                }
            }
        }
        best.map(|(slot, _)| slot)
    }

    // ---- script pane helpers ---------------------------------------------

    /// The speaker-picker entries: first Char record per slot (philned
    /// authors slot 4 twice — the first occurrence names it), plus a
    /// narrator fallback when the play ships none.
    fn speaker_entries(&self) -> Vec<(i16, String)> {
        let mut out: Vec<(i16, String)> = Vec::new();
        for ch in &self.doc.chars {
            if !out.iter().any(|(s, _)| *s == ch.slot as i16) {
                out.push((ch.slot as i16, ch.name.clone()));
            }
        }
        if !out.iter().any(|(s, _)| *s == 0) {
            out.insert(0, (0, "Narrator".into()));
        }
        out.sort_by_key(|(s, _)| *s);
        out
    }

    // ---- the script pane's own edit surface (click → select → type) ----

    /// The atlas advance law — editor_ui's `sans_width`/`serif_width`
    /// verbatim (the file advance, +8 rounded, per printable byte, in
    /// 16ths): the pane's click mapping and zone geometry must share
    /// the draw path's measurement, never a second opinion.
    fn atlas_width(atlas: &hwh_assets::GlyphAtlas, text: &str) -> i32 {
        text.bytes()
            .filter(|&b| b >= 0x20)
            .map(|ch| (atlas.file_advance_16(ch).unwrap_or_else(|| atlas.advance_16(ch)) + 8) >> 4)
            .sum()
    }

    /// THE PANE WRAP — editor_ui's `wrap_rows` law (private there; cited
    /// here because the zone must sit exactly where the chrome draws):
    /// word rows that fit `right - x` on serif advances; a first word
    /// wider than the budget keeps its own row (never dropped); empty
    /// text wraps to one empty row.
    fn pane_wrap_rows(atlas: &hwh_assets::GlyphAtlas, text: &str, x: i32, right: i32) -> Vec<String> {
        let max_w = right - x;
        let mut rows: Vec<String> = Vec::new();
        for word in text.split_whitespace() {
            let last = rows.last().cloned().unwrap_or_default();
            let candidate = if last.is_empty() { word.to_string() } else { format!("{last} {word}") };
            if Self::atlas_width(atlas, &candidate) > max_w && !last.is_empty() {
                rows.push(word.to_string());
            } else if let Some(r) = rows.last_mut() {
                *r = candidate;
            } else {
                rows.push(candidate);
            }
        }
        rows
    }

    /// THE ⌘Z TOGGLE (round 160/161): swap the single insert record
    /// with the row's text — press twice = back and forth (Mac classic).
    fn undo_toggle(&mut self) {
        if let Some((idx, text)) = self.undo_slot.take() {
            if let Some(para) = self.doc.script.get_mut(idx) {
                let cur = para.text.clone();
                match para.set_text(&text) {
                    Ok(()) => {
                        self.undo_slot = Some((idx, cur)); // the toggle
                        self.row_edited = true; // leaving re-files it
                        if self.script_sel == Some(idx) {
                            self.script_edit = text;
                        }
                        self.refresh_scroll(); // the slot rides the edit
                        // THE CONTENT-EDIT LAWS (round 205): a text
                        // swap relights the list control's row slots
                        // (the Relink45 five-slot copy law, the 872
                        // restage precedent) and reports through the
                        // status law (180).
                        self.relight_script_pane();
                        self.status = format!("undo → row {}", idx + 1);
                        self.dirty = true;
                        self.error = None;
                    }
                    Err(e) => self.error = Some(e),
                }
            }
        }
    }

    /// THE SCRAP CELL (round 161): the Mac clipboard twin inside the
    /// port — Copy files the selected row's text; the Edit popup's
    /// Paste replays it through the ClipPaste45 lane (⌘V stays the
    /// system Event::Paste twin, round 151).
    fn copy_sel_row(&mut self) {
        if let Some(idx) = self.script_sel {
            if let Some(p) = self.doc.script.get(idx) {
                self.clip_cell = Some(p.text.clone());
                self.status = format!("copied row {}", idx + 1);
            }
        }
    }

    fn clear_sel_row(&mut self) {
        if let Some(idx) = self.script_sel {
            if let Some(para) = self.doc.script.get_mut(idx) {
                match para.set_text("") {
                    Ok(()) => {
                        self.script_edit.clear();
                        self.refresh_scroll();
                        // THE CONTENT-EDIT LAWS (round 205, the
                        // undo lane's twin): relink + report.
                        self.relight_script_pane();
                        self.status = format!("clear row {}", idx + 1);
                        self.row_edited = true; // the clear is an insert twin
                        self.dirty = true;
                        self.error = None;
                    }
                    Err(e) => self.error = Some(e),
                }
            }
        }
    }

    /// THE SHARED SELECT LANE (round 163): file the leaving row's
    /// insert record, take the row, ride the one-stage pair lane
    /// (PairSet45 arm + PairApply45 apply — rounds 156/157/159).
    fn select_script_row(&mut self, idx: usize) {
        if idx >= self.doc.script.len() || self.script_sel == Some(idx) {
            return;
        }
        if self.row_edited {
            if let Some(old) = self.script_sel {
                if let Some(p) = self.doc.script.get(old) {
                    self.undo_slot = Some((old, p.text.clone()));
                }
            }
            self.row_edited = false;
        }
        self.script_sel = Some(idx);
        self.script_edit = self.doc.script[idx].text.clone();
        self.dirty = true;
        self.pane_ops.set_rows(self.doc.script.len());
        self.pane_ops.cell_click(idx as i32, 0, -2);
        self.pane_ops.pair_confirm(0, idx as u16);
        self.pane_ops.set_selection(self.script_sel);
        // THE WALK SCROLLS (round 201): the keyboard lane rides the
        // click lane's ord45 Make-Visible law (round 152) — the
        // standing TOP-ALIGN delta (q1 − q2 = fit − 1 ≥ 0, so the
        // ladder's q1 arm wins every case; the fit = 1 tie falls to
        // q3 = q1): r = idx − top — ANY walked row not already at
        // the pane top lands AT the top (walk-up slides the window
        // up with it); r = 0 (no-op) only when the row sits at the
        // top. The thumb syncs with the top (the click lane's twin).
        let fit = {
            let lines = self.chrome_lines();
            let from = self.chrome_scroll.min(lines.len());
            hwh_host::editor_ui::script_fit(&lines[from..], self.font_serif).max(1)
        };
        self.refresh_scroll();
        self.scroll.set_view(fit as u32);
        self.scroll.set_top(self.chrome_scroll as u32);
        if let Some(r) = self.pane_ops.make_visible(idx, self.chrome_scroll, fit) {
            let want = self.chrome_scroll as i32 + r;
            self.chrome_scroll = self.scroll.top_for(want as u32) as usize;
            self.scroll.set_top(self.chrome_scroll as u32);
        }
        // THE LANE REPORTS (round 204, the status law 180): the one
        // choke point carries the status for EVERY door — arrows,
        // type-ahead, block jump, first visit, paste pick. The row
        // rides the pane's own head law (163: a Speak row's head is
        // the cast name the pane prints, "Gus: …"; every other row
        // is its own text).
        self.status = {
            let p = &self.doc.script[idx];
            let head = if p.kind == ParaKind::Speak {
                self.doc
                    .cast
                    .iter()
                    .find(|m| m.slot == p.speaker_slot)
                    .map(|m| m.name.as_str())
                    .unwrap_or(p.text.as_str())
            } else {
                p.text.as_str()
            };
            format!("script row {} → {}", idx + 1, head)
        };
    }

    /// THE TYPE-AHEAD HEAD (round 163): the Speak row's head char is
    /// the CAST NAME at its speaker slot (the pane prints "Name:");
    /// every other row's head is its own text.
    fn row_head_matches(&self, c: char, k: usize) -> bool {
        let Some(p) = self.doc.script.get(k) else {
            return false;
        };
        let head = if p.kind == ParaKind::Speak {
            self.doc
                .cast
                .iter()
                .find(|m| m.slot == p.speaker_slot)
                .map(|m| m.name.as_str())
                .unwrap_or(p.text.as_str())
        } else {
            p.text.as_str()
        };
        head.chars().next().is_some_and(|h| h.eq_ignore_ascii_case(&c))
    }

    /// THE ⌘V LANE (round 151): ClipPaste45's rows append to the doc —
    /// a row's "Label<quote" pair (the Ord10Show/Ord2Insert law)
    /// resolves the speaker by cast name; a marker-less row rides the
    /// standing label (the pane's current speaker).
    fn paste_paras(&mut self, text: &str) {
        let rows = self.paste.paste_text(text);
        let added = rows.len();
        let standing = self.paste.label(); // the pane's current speaker
        for row in rows {
            let (label, body) = match row.split_once('<') {
                Some((l, rest)) => (l.trim(), rest.trim_end_matches('>').trim()),
                None => (standing.as_str(), row.as_str()),
            };
            let slot = self
                .doc
                .cast
                .iter()
                .find(|m| m.name.eq_ignore_ascii_case(label))
                .map(|m| m.slot)
                .or_else(|| self.doc.script.last().map(|p| p.speaker_slot))
                .unwrap_or(0);
            let mut para = Para::new(ParaKind::Speak, slot); // the op-7
            para.text = body.to_string(); // seeding law (the writer's
            self.doc.script.push(para); // canonical bytes)
        }
        if added > 0 {
            self.dirty = true;
            self.refresh_scroll();
            // THE CONTENT-EDIT LAW (round 206, the 205 twins): the
            // appended rows re-light the list control's slots.
            self.relight_script_pane();
            self.status = format!("pasted {added} line(s) (ClipPaste45)");
        }
    }

    /// THE APPEND LAW (round 206): the `+ Speak` / `+ Direction` /
    /// `+ Title` pushes ride the same content-edit twins as paste
    /// (205/206): refresh the line slots, re-light the list control,
    /// report through the status law (180), mark the doc dirty.
    fn append_row_laws(&mut self, kind: &str) {
        self.dirty = true;
        self.refresh_scroll();
        self.relight_script_pane();
        self.status = format!("added {kind} row {}", self.doc.script.len());
    }

    /// THE ROW EDIT LAW (round 207): the shared tail of every
    /// scaffold-row mutation (swap / remove / speaker / kind / text)
    /// — the append law (206) with the arm's own status line.
    fn row_edit_laws(&mut self, status: String) {
        self.dirty = true;
        self.refresh_scroll();
        self.relight_script_pane();
        self.status = status;
    }
    /// THE LIVE TEXT SCROLL (round 148): rebuild the pane's line block
    /// from the doc's script (the lane owns the 256-B line slots — the
    /// C's line records). Cheap (an O(lines) slot refill), so the pane
    /// refreshes every frame; the fn42 resize gate rides it.
    fn refresh_scroll(&mut self) {
        let texts: Vec<&str> = self.doc.script.iter().map(|p| p.text.as_str()).collect();
        self.scroll.set_lines(&texts);
    }

    /// THE RELIGHT TAIL (round 155): the frame relinks after a content
    /// edit — the geometry cells stamped (Extents = the live viewport,
    /// Find42 = the selection pair) and Relink45's five-slot copy law
    /// run. C++ law: a content edit (the restage rewrite from the
    /// scene well) re-lights the list control's row slots.
    fn relight_script_pane(&mut self) {
        let fit = {
            let lines = self.chrome_lines();
            let from = self.chrome_scroll.min(lines.len());
            hwh_host::editor_ui::script_fit(&lines[from..], self.font_serif).max(1)
        };
        self.pane_ops.set_rows(self.doc.script.len());
        self.pane_ops.set_geometry(self.chrome_scroll as i32, fit as i32);
        self.pane_ops.set_selection(self.script_sel);
        self.pane_ops.relight();
    }

    /// The visible lines' block geometry from `chrome_scroll` —
    /// `(top y, height, content x)` per line, the `draw_script_pane`
    /// layout: Scene/Speak content starts AFTER the drawn prefix at the
    /// wrap pen `rest`; a Direction line wraps its whole "(SFX: …)"
    /// string from the indent pen (there is no separate prefix). The
    /// chrome's ops display (the SCENE:/NAME:/SFX rows) owns the block
    /// left of `content x`; the edit zone owns the wrapped content.
    fn script_blocks(&self) -> Vec<(i32, i32, i32)> {
        use hwh_host::editor_ui::{SCRIPT_LINE_PITCH, SCRIPT_SFX_INDENT, SCRIPT_TEXT_AREA, SCRIPT_TEXT_PEN};
        let right = SCRIPT_TEXT_AREA.0 + SCRIPT_TEXT_AREA.2 as i32 - 8;
        let mut y = SCRIPT_TEXT_PEN.1;
        let mut out = Vec::new();
        for p in self.doc.script.iter().skip(self.chrome_scroll) {
            let (x0, text): (i32, String) = match p.kind {
                ParaKind::Title => {
                    let px = SCRIPT_TEXT_PEN.0 - 4;
                    let rest = px + Self::atlas_width(self.font_serif, "SCENE:") + 4;
                    (rest, p.text.clone())
                }
                ParaKind::Direction => (
                    SCRIPT_TEXT_PEN.0 + SCRIPT_SFX_INDENT,
                    format!("(SFX: {})", p.text),
                ),
                ParaKind::Speak => {
                    let who = self
                        .doc
                        .cast
                        .iter()
                        .find(|m| m.slot == p.speaker_slot)
                        .map_or("NARRATOR", |m| m.name.as_str());
                    let px = SCRIPT_TEXT_PEN.0 - 4;
                    let rest = px + Self::atlas_width(self.font_serif, &format!("{who}:")) + 5;
                    (rest, p.text.clone())
                }
            };
            let h = Self::pane_wrap_rows(self.font_serif, &text, x0, right).len() as i32
                * SCRIPT_LINE_PITCH;
            out.push((y, h, x0));
            y += h;
        }
        out
    }

    /// One script row: speaker picker, kind badge, text, reorder/remove.
    /// Edits apply through the model's EDIT methods (`para.set_text`
    /// rewrites the raw spans; EditorModel: safe on empty stage lines).
    fn script_row(&mut self, ui: &mut egui::Ui, idx: usize) {
        let Some(para) = self.doc.script.get(idx) else { return };
        let speakers = self.speaker_entries();
        let speaker = para.speaker_slot;
        let kind = para.kind;
        let empty_text = para.text.is_empty();

        // Local edit buffers (applied after the row closure).
        let mut new_text = para.text.clone();
        let mut new_speaker = speaker;
        let mut new_kind = kind;
        let mut move_up = false;
        let mut move_down = false;
        let mut remove = false;

        ui.horizontal(|ui| {
            egui::ComboBox::from_id_salt(format!("spk{idx}"))
                .selected_text(
                    speakers
                        .iter()
                        .find(|(s, _)| *s == speaker)
                        .map_or_else(|| format!("slot {speaker}"), |(_, n)| n.clone()),
                )
                .width(96.0)
                .show_ui(ui, |ui| {
                    for (s, n) in &speakers {
                        ui.selectable_value(&mut new_speaker, *s, n);
                    }
                });
            // The kind badge — click cycles Speak → Direction → Title.
            let (badge, tip) = match kind {
                ParaKind::Speak => ("SPK", "spoken line — click for direction"),
                ParaKind::Direction => ("DIR", "stage direction — click for title"),
                ParaKind::Title => ("TTL", "title card — click for spoken line"),
            };
            if ui.button(badge).on_hover_text(tip).clicked() {
                new_kind = match kind {
                    ParaKind::Speak => ParaKind::Direction,
                    ParaKind::Direction => ParaKind::Title,
                    ParaKind::Title => ParaKind::Speak,
                };
            }
            let edit = egui::TextEdit::singleline(&mut new_text)
                .id_salt(format!("para{idx}"))
                .desired_width((ui.available_width() - 96.0).max(40.0))
                .cursor_at_end(true);
            let edit = if empty_text {
                edit.hint_text("(stage line — ops replay verbatim)")
            } else {
                edit
            };
            ui.add(edit);
            if ui.button("↑").clicked() {
                move_up = true;
            }
            if ui.button("↓").clicked() {
                move_down = true;
            }
            if ui.button("✕").clicked() {
                remove = true;
            }
        });

        // THE STRUCTURE ROW LAWS (round 207): every arm of the
        // scaffold's row widget is a content edit — it marks the
        // doc dirty (the title dot / close guard measure UNSAVED
        // on the mutation frames; before this, structure edits
        // never set the flag and the record law slept), refreshes
        // the line slots, re-lights the list control (Relink45,
        // the 205/206 twins), and reports through the status law
        // (180).
        if move_up && idx > 0 {
            self.doc.script.swap(idx - 1, idx);
            // THE RECORD RIDES THE SHIFT (round 212, the 589/692
            // doctrine — the insert record rides the structure):
            // the ⌘Z slot is INDEX-keyed (160), so a swap/remove
            // strands its text on the shifted row — invalidate.
            self.undo_slot = None;
            self.row_edit_laws(format!("row {} moved up", idx + 1));
            return; // this row's contents moved up; done for this frame
        }
        if move_down && idx + 1 < self.doc.script.len() {
            self.doc.script.swap(idx, idx + 1);
            self.undo_slot = None;
            self.row_edit_laws(format!("row {} moved down", idx + 1));
            return;
        }
        if remove {
            self.doc.script.remove(idx);
            self.undo_slot = None;
            self.row_edit_laws(format!("removed row {}", idx + 1));
            return;
        }
        // (The status string is COLLECTED inside the `get_mut`
        // borrow and the laws run after it drops — the cast-name
        // lookup and the relight both need `self` free.)
        let mut edited: Option<String> = None;
        if let Some(para) = self.doc.script.get_mut(idx) {
            if para.speaker_slot != new_speaker {
                para.speaker_slot = new_speaker;
                edited = Some(format!("slot {new_speaker}"));
            }
            if para.kind != new_kind {
                para.kind = new_kind;
                match para.set_text(&new_text) {
                    Ok(()) => {
                        edited = Some(match new_kind {
                            ParaKind::Speak => "Speak",
                            ParaKind::Direction => "Direction",
                            ParaKind::Title => "Title",
                        }
                        .to_string())
                    }
                    Err(e) => self.error = Some(e),
                }
            } else if para.text != new_text {
                if let Err(e) = para.set_text(&new_text) {
                    // The text was rejected (poison law) — the para keeps
                    // its old bytes; the message explains, the box reverts
                    // next frame (the buffer clones para.text again).
                    self.error = Some(e);
                } else {
                    edited = Some(String::new());
                }
            }
        }
        if let Some(status) = edited {
            self.row_edit_laws(if status.is_empty() {
                format!("row {} edited", idx + 1)
            } else if status.starts_with("slot ") {
                let name = self
                    .doc
                    .cast
                    .iter()
                    .find(|m| m.slot == new_speaker)
                    .map_or_else(|| status.clone(), |m| m.name.clone());
                format!("row {} speaker → {name}", idx + 1)
            } else {
                format!("row {} → {status}", idx + 1)
            });
        }
    }
}

impl eframe::App for EditorApp {
    fn ui(&mut self, ui: &mut egui::Ui, _frame: &mut eframe::Frame) {
        // THE DOCUMENT TITLE (round 168): the Mac classic document
        // window — the play file's name in the title bar, and the
        // unsaved-changes dot (the close box's ● rides the bar while
        // the record has UNSAVED changes — the close-guard's own
        // fingerprint law, `unsaved_changes`, measured on the mutation
        // frames the repaint flag names; `dirty` alone is a repaint
        // flag, not the document state). Sent only when the string
        // changes.
        if self.dirty {
            self.last_unsaved = self.unsaved_changes();
        }
        let want_title = format!(
            "{}{}",
            window_title(&self.path),
            if self.last_unsaved { " \u{25cf}" } else { "" }
        );
        if self.shown_title != want_title {
            self.shown_title = want_title.clone();
            ui.ctx()
                .send_viewport_cmd(egui::ViewportCommand::Title(want_title));
        }
        // HWH_EDITOR_PICKER_PROBE=<slot>: the GUI smoke seam — open the
        // design picker on the first frame (a click-free capture path;
        // the value is the character-slot index, clamped to the row).
        if let Some(slot) = self.picker_probe.take() {
            self.ensure_assets();
            self.open_design_picker(slot.min(6), self.design_anchor);
        }
        // GUI-6 seams: the same first-frame pattern for the states the
        // sweep could only reach with brittle System-Events clicks.
        if let Some(slot) = self.scene_probe.take() {
            self.chrome_scene_sel = Some(slot.min(5));
            self.dirty = true;
        }
        if self.script_probe {
            self.script_probe = false;
            self.chrome_pane = ChromePane::Script;
            if !self.doc.script.is_empty() {
                // THE SHARED LANE TAKES FIRST VISIT (round 202):
                // para 0 binds through `select_script_row` (163) —
                // the pair arm/apply + the walk-scroll law (201)
                // ride the first click like any walked row; a stale
                // sel == 0 is a no-op there, the focus is the
                // probe's own binding.
                self.select_script_row(0);
                self.script_focus = true;
            }
            self.dirty = true;
        }
        if self.filemenu_probe {
            self.filemenu_probe = false;
            self.chrome_menu = Some(ChromeMenu {
                items: hwh_host::editor_ui::FILE_MENU_ITEMS
                    .iter()
                    .map(|(item, _, _)| item.to_string())
                    .collect(),
                keys: Some(
                    hwh_host::editor_ui::FILE_MENU_ITEMS
                        .iter()
                        .map(|(_, key, _)| key.to_string())
                        .collect(),
                ),
                checked: None,
                x: 26,
                y: hwh_host::editor_ui::MENU_BAR_H as i32,
                pitch: hwh_host::editor_ui::CHAR_MENU_PITCH,
                sel: None,
                bar: true,
            });
            self.dirty = true;
        }
        if self.theater_probe {
            self.theater_probe = false;
            self.run_theater(true);
        }
        // ---- the BLTd gap-dialog seams (round 108) ------------------------
        if let Some(id) = self.alert_probe.take() {
            self.ensure_assets();
            if hwh_host::editor_ui::BLTD_ALERT_IDS.contains(&id) {
                self.chrome_dialog = ChromeDialog::Alert(id);
                self.dirty = true;
            } else {
                self.error = Some(format!("alert probe: {id} is not an alert record"));
            }
        }
        if self.nameprompt_probe {
            self.nameprompt_probe = false;
            self.ensure_assets();
            self.name_prompt_edit.clear();
            self.chrome_dialog = ChromeDialog::NamePrompt;
            self.dirty = true;
        }
        if self.voice_probe {
            self.voice_probe = false;
            self.ensure_assets();
            // The picker opens on the staged member's current voice (the
            // selected vt row); voice 0 when nothing is staged.
            self.voice_sel = self
                .selected
                .and_then(|s| self.doc.cast.iter().find(|m| m.slot == s))
                .map(|m| m.voice_type as usize)
                .unwrap_or(0)
                .min(self.voice_names.len().saturating_sub(1));
            self.chrome_dialog = ChromeDialog::VoicePicker;
            self.dirty = true;
        }
        if let Some(id) = self.artpanel_probe.take() {
            self.ensure_assets();
            if hwh_host::editor_ui::BLTD_ART_PANEL_IDS.contains(&id) {
                self.chrome_dialog = ChromeDialog::ArtPanel(id);
                self.dirty = true;
            } else {
                self.error = Some(format!("art-panel probe: {id} is not a carrier record"));
            }
        }
        if self.profile_probe {
            self.profile_probe = false;
            self.ensure_assets();
            // A CAPTURE SEAM, not the authentic trigger: no decoded
            // opener of the Profile dialog exists in-tree (the round-108
            // hunt — docs/readouts/GUI-10.md).
            self.chrome_dialog = ChromeDialog::Profile;
            self.dirty = true;
        }

        // GUI-7 (BLTd 131): the close guard — a close request with
        // unsaved changes opens the record's three-button alert instead
        // of exiting (the veto keeps this frame's window alive).
        if ui.ctx().input(|i| i.viewport().close_requested())
            && !self.close_bypass
            && self.chrome_dialog != ChromeDialog::Alert(131)
            && self.unsaved_changes()
        {
            self.chrome_dialog = ChromeDialog::Alert(131);
            self.dirty = true;
            ui.ctx().send_viewport_cmd(egui::ViewportCommand::CancelClose);
        }
        // The guard's Save / Don't Save outcomes land here (dispatch_hit
        // has no egui ctx): one queued close, after the model ran.
        if self.pending_close {
            self.pending_close = false;
            ui.ctx().send_viewport_cmd(egui::ViewportCommand::Close);
        }

        // MENU 129's cmd-key bytes are ALL LIVE: ⌘N New, ⌘O Open,
        // ⌘S Save, ⌘W Close, ⌘Q Quit, ⌘P Print (consume_shortcut — the
        // keys never leak into a focused edit). Round 169 completed
        // the census (the popup's rows and these bytes ride one fn).
        let cmd_new = ui.ctx().input_mut(|i| {
            i.consume_shortcut(&egui::KeyboardShortcut::new(
                egui::Modifiers::COMMAND,
                egui::Key::N,
            ))
        });
        let cmd_open = ui.ctx().input_mut(|i| {
            i.consume_shortcut(&egui::KeyboardShortcut::new(
                egui::Modifiers::COMMAND,
                egui::Key::O,
            ))
        });
        let cmd_save = ui.ctx().input_mut(|i| {
            i.consume_shortcut(&egui::KeyboardShortcut::new(
                egui::Modifiers::COMMAND,
                egui::Key::S,
            ))
        });
        let cmd_close = ui.ctx().input_mut(|i| {
            i.consume_shortcut(&egui::KeyboardShortcut::new(
                egui::Modifiers::COMMAND,
                egui::Key::W,
            ))
        });
        let cmd_quit = ui.ctx().input_mut(|i| {
            i.consume_shortcut(&egui::KeyboardShortcut::new(
                egui::Modifiers::COMMAND,
                egui::Key::Q,
            ))
        });
        let cmd_print = ui.ctx().input_mut(|i| {
            i.consume_shortcut(&egui::KeyboardShortcut::new(
                egui::Modifiers::COMMAND,
                egui::Key::P,
            ))
        });
        if cmd_open {
            self.open_play();
        } else if cmd_new {
            self.new_play();
        } else if cmd_save {
            self.save_play();
        } else if cmd_close || cmd_quit {
            // THE CLOSE LANE (round 169, MENU 129's W/Q bytes): the
            // popup's Close/Quit rows ride the SAME fn.
            self.close_play();
        } else if cmd_print {
            self.status = "print: the page dialog is a P3 lane".into();
        }

        // THE PICKER KEYBOARD (round 164): the open design grid answers
        // the arrows (four cells per row — ±1 / ±4, clamped), Enter
        // stages the highlighted cell (the CastBtn path = arm +
        // confirm, the round-150 gate), Esc closes it (the PairClear45
        // disarm twin). The grid owns the keys while it is open (the
        // Mac modal-popup law).
        if self.design_open.is_some() && !self.thumbs.is_empty() && matches!(self.mode, Mode::Edit) {
            let (up, down, left, right, enter, esc) = ui.ctx().input_mut(|i| {
                (
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowUp),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowDown),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowLeft),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowRight),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::Enter),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::Escape),
                )
            });
            let n = self.thumbs.len();
            if esc {
                self.picker_gate.disarm(); // PairClear45 (fn6 0x0389)
                self.design_open = None;
                self.design_sel = None;
            } else if enter {
                self.stage_design_cell(self.design_sel.unwrap_or(0).min(n - 1));
            } else if up || down || left || right {
                let cur = self.design_sel.unwrap_or(0).min(n - 1) as i32;
                let d = match (up, down, left) {
                    (true, _, _) => -4,
                    (_, true, _) => 4,
                    (_, _, true) => -1,
                    _ => 1,
                };
                let next = (cur + d).clamp(0, n as i32 - 1) as usize;
                self.design_sel = Some(next);
                self.dirty = true;
                if let Some(t) = self.thumbs.get(next) {
                    self.status = format!("cell {} · {}", next + 1, t.name);
                }
            } else if let Some(ch) = menu_typed(ui.ctx()) {
                // THE GRID TYPE-AHEAD (round 166): the typed letter
                // jumps the highlight to the NEXT design whose name
                // starts with it (the same Mac type-select law).
                let names: Vec<String> =
                    self.thumbs.iter().map(|t| t.name.clone()).collect();
                if let Some(next) = seek_menu(&names, self.design_sel, ch) {
                    self.design_sel = Some(next);
                    self.dirty = true;
                    if let Some(t) = self.thumbs.get(next) {
                        self.status = format!("cell {} · {}", next + 1, t.name);
                    }
                }
            }
        }

        // THE MENU KEYBOARD (round 165): an open popup answers Up/Down
        // (stepping the REAL rows, skipping separator gaps — the Mac
        // menu law), Enter picks the highlighted row (the SAME
        // `MenuItem` dispatch the mouse rides), Esc closes it. The
        // purple highlight band (the popup draw's law) rides `sel`.
        if self.chrome_menu.is_some() && matches!(self.mode, Mode::Edit) {
            let (up, down, left, right, enter, esc) = ui.ctx().input_mut(|i| {
                (
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowUp),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowDown),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowLeft),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowRight),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::Enter),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::Escape),
                )
            });
            if esc {
                self.chrome_menu = None;
                self.dirty = true;
            } else if enter {
                if let Some(k) = self.chrome_menu.as_ref().and_then(|m| m.sel) {
                    self.dispatch_hit(
                        EditorHit::MenuItem(k),
                        egui::Pos2::ZERO,
                        egui::Rect::NOTHING,
                        1.0,
                    );
                }
            } else if left || right {
                // THE BAR STEP (round 195, System 7): ←/→ walk the
                // four bar columns (apple/File/Edit/Online, WRAPPING —
                // the bar is a ring), opening the next column's popup
                // with the click's own law. A non-bar popup (the
                // mood/voice wells) steps from File [INFERENCE: the
                // well popups share the bar's key law].
                let col = self.bar_col();
                let next = if left { (col + 3) % 4 } else { (col + 1) % 4 };
                self.bar_popup(next);
            } else if up || down {
                let (rows, cur) = match self.chrome_menu.as_ref() {
                    Some(m) => (m.items.clone(), m.sel),
                    None => (Vec::new(), None),
                };
                if let Some(next) = step_menu(&rows, cur, up) {
                    if let Some(m) = self.chrome_menu.as_mut() {
                        m.sel = Some(next);
                    }
                    self.dirty = true;
                }
            } else if let Some(ch) = menu_typed(ui.ctx()) {
                // THE TYPE-AHEAD (round 166): the typed letter jumps
                // to the NEXT real row whose head letter matches,
                // cycling from the highlight (Mac type-select).
                let (rows, cur) = match self.chrome_menu.as_ref() {
                    Some(m) => (m.items.clone(), m.sel),
                    None => (Vec::new(), None),
                };
                if let Some(next) = seek_menu(&rows, cur, ch) {
                    if let Some(m) = self.chrome_menu.as_mut() {
                        m.sel = Some(next);
                    }
                    self.dirty = true;
                }
            }
        }

        // THE BAR OPENER (round 196, reworded 198): F10 — the PORT'S
        // zero-mouse entry to the menu bar (the period convention;
        // classic Mac menu access was mouse + per-item ⌘-chords) —
        // opens the File column (the click
        // law, `bar_popup`); the step (195) walks from there, so the
        // bar is reachable with ZERO mouse. Rides the modal set
        // (nothing open over the bar) in Edit mode. [INFERENCE: F10
        // is the period convention; the C's bar key handling is
        // unrendered.]
        if matches!(self.mode, Mode::Edit)
            && self.chrome_menu.is_none()
            && self.chrome_dialog == ChromeDialog::None
            && self.design_open.is_none()
            && !self.action_open
        {
            let f10 = ui.ctx().input_mut(|i| {
                i.consume_key(egui::Modifiers::NONE, egui::Key::F10)
            });
            if f10 {
                self.bar_popup(1);
            }
        }

        // THE DIALOG KEYBOARD (round 167): the open chrome dialog
        // answers Enter with its DEFAULT button (the thick-bordered
        // one = DialogOk, the mouse OK's law) and Esc with the Cancel
        // button (System 7: the leftmost). Enter rides UNCONDITIONALLY
        // (the true System 7 law): the Titles/Name-Prompt zones carry
        // their text in the app-side buffers, and `DialogOk` IS their
        // commit — focused field or not, the same dispatch applies.
        if self.chrome_dialog != ChromeDialog::None && matches!(self.mode, Mode::Edit) {
            let (enter, esc) = ui.ctx().input_mut(|i| {
                (
                    i.consume_key(egui::Modifiers::NONE, egui::Key::Enter),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::Escape),
                )
            });
            if esc {
                self.dispatch_hit(
                    EditorHit::DialogCancel,
                    egui::Pos2::ZERO,
                    egui::Rect::NOTHING,
                    1.0,
                );
            } else if enter {
                self.dispatch_hit(
                    EditorHit::DialogOk,
                    egui::Pos2::ZERO,
                    egui::Rect::NOTHING,
                    1.0,
                );
            }
        }

        // THE ACTIONS POPUP KEYBOARD (round 170): the pose list answers
        // Up/Down (clamped, the lit row bolds in the list), Enter picks
        // the lit row (the SAME stance lane the button click rides),
        // Esc closes (the modal law).
        if self.action_open && matches!(self.mode, Mode::Edit) {
            let (up, down, enter, esc) = ui.ctx().input_mut(|i| {
                (
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowUp),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowDown),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::Enter),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::Escape),
                )
            });
            if esc {
                self.action_open = false;
                self.action_sel = None;
                self.dirty = true;
            } else if up || down || enter {
                let target = self
                    .selected
                    .and_then(|s| self.doc.cast.iter().find(|m| m.slot == s))
                    .map(|m| (m.slot, m.design, m.mood, m.facing))
                    .filter(|&(_, d, _, _)| d != 0);
                if let Some((slot, design, mood, facing)) = target {
                    let rows: Vec<(i16, String)> = self
                        .db
                        .as_ref()
                        .map(|db| {
                            (0..8i16)
                                .filter_map(|p| {
                                    db.poses.get(&(design, p as u16)).map(|r| (p, r.name.clone()))
                                })
                                .collect()
                        })
                        .unwrap_or_default();
                    if !rows.is_empty() {
                        if enter {
                            if let Some((pose, name)) =
                                rows.get(self.action_sel.unwrap_or(0).min(rows.len() - 1))
                            {
                                let (pose, name) = (*pose, name.clone());
                                self.apply_pose(slot, mood, facing, pose, &name);
                                self.action_sel = None;
                            }
                        } else {
                            let cur = self.action_sel.unwrap_or(0).min(rows.len() - 1);
                            let next = if up {
                                cur.saturating_sub(1)
                            } else {
                                (cur + 1).min(rows.len() - 1)
                            };
                            self.action_sel = Some(next);
                            self.dirty = true;
                            if let Some((pose, name)) = rows.get(next) {
                                self.status = format!("pose {pose} — {name}");
                            }
                        }
                    }
                }
            }
        }

        // THE CAST CYCLE KEYS (round 172): ← / → walk the cast strip
        // in the CAST VECTOR's order (the strip is a one-row list
        // control [INFERENCE — settled by the round-199 grep:
        // `FUN_1110_19ca` (HandleKeyDown) RENDERS as the key-state
        // UTILITY (GETASYNCKEYSTATE + the swapped-buttons 1/2
        // normalization, hh16_raw.c:38650), not a strip dispatcher —
        // the strip's own key law is unpinned by it; the
        // `FUN_1098_04fb` census row rides [VERIFY]]),
        // the wells and the stage's +57 red band follow the selection
        // (the strip-click twin; no drag grab — the keys only point).
        // The CONSUME rides the focus guard (the round-163 pair), so
        // a focused/armed script edit keeps its own ←/→ cursor.
        let cast_owns_arrows = matches!(self.mode, Mode::Edit)
            && !self.script_focus
            && !self.script_focused;
        let (cleft, cright) = ui.ctx().input_mut(|i| {
            (
                cast_owns_arrows && i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowLeft),
                cast_owns_arrows && i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowRight),
            )
        });
        if (cleft || cright) && !self.doc.cast.is_empty() {
            let n = self.doc.cast.len();
            let cur = self
                .selected
                .and_then(|s| self.doc.cast.iter().position(|m| m.slot == s));
            let next = match (cur, cleft) {
                (Some(i), true) => i.saturating_sub(1),
                (Some(i), false) => (i + 1).min(n - 1),
                (None, _) => 0,
            };
            if let Some(m) = self.doc.cast.get(next) {
                let (slot, name) = (m.slot, m.name.clone());
                self.selected = Some(slot);
                // The walk SCROLLS the window with it (round 182)
                // and LIGHTS the frame (round 197, the type-ahead/
                // click law — the red frame rides the walked member's
                // WINDOW slot; the wells' mirror follows `selected`).
                self.strip_base = next / 7;
                self.chrome_char_sel = Some(next % 7);
                self.dirty = true;
                self.status = format!("cast strip → {name} (slot {slot})");
            }
        }

        // THE STRIP WINDOW (round 182): ⇧← / ⇧→ slide the strip's
        // seven-slot window across a cast LONGER than seven (the
        // strip art is the fixed seven thumbs; the window is the
        // port's law for casts beyond them [INFERENCE]). The red
        // frame resets with the window — the next pick re-lights.
        if self.doc.cast.len() > 7 {
            let (wleft, wright) = ui.ctx().input_mut(|i| {
                (
                    cast_owns_arrows
                        && i.consume_key(
                            egui::Modifiers::SHIFT,
                            egui::Key::ArrowLeft,
                        ),
                    cast_owns_arrows
                        && i.consume_key(
                            egui::Modifiers::SHIFT,
                            egui::Key::ArrowRight,
                        ),
                )
            });
            if wleft || wright {
                let maxb = (self.doc.cast.len() - 1) / 7;
                self.strip_base = if wleft {
                    self.strip_base.saturating_sub(1)
                } else {
                    (self.strip_base + 1).min(maxb)
                };
                self.chrome_char_sel = None;
                self.status = format!(
                    "strip window → members {}..{}",
                    self.strip_base * 7 + 1,
                    ((self.strip_base + 1) * 7).min(self.doc.cast.len())
                );
            }
        }

        // THE STRIP ENTER (round 174): with the cycle lit and nothing
        // open over the strip, Enter opens the design picker for the
        // selected member — the slot click's twin at the strip's
        // default anchor. The cast strip runs MOUSE-FREE now: ←/→
        // pick the member, Enter opens the grid, the grid's arrows/
        // type-ahead move (rounds 164/166), Enter stages.
        if self.selected.is_some()
            && !self.doc.cast.is_empty()
            && self.design_open.is_none()
            && self.chrome_menu.is_none()
            && self.chrome_dialog == ChromeDialog::None
            && !self.action_open
            && !self.script_focus
            && !self.script_focused
        {
            let enter = ui.ctx().input_mut(|i| {
                i.consume_key(egui::Modifiers::NONE, egui::Key::Enter)
            });
            if enter {
                if let Some(pos) = self
                    .selected
                    .and_then(|s| self.doc.cast.iter().position(|m| m.slot == s))
                {
                    self.ensure_assets();
                    // The picker rides the cast VECTOR's position
                    // (the thumb click's windowed law, round 182) —
                    // the min(6) clamp is the seven THUMB art's, not
                    // the staging slot's: windowed members stage
                    // themselves, not slot 6.
                    self.open_design_picker(pos, self.design_anchor);
                }
            }
        }

        // THE SCENE CYCLE KEYS (round 175): [ and ] walk the setting
        // strip (six slots) — the doc row rides the strip's law (the
        // tens base of the current row + the slot: the backdrop-cel
        // family per row block) and the pane relinks (the restage
        // rewrite, the Relink45 five-slot law). The consume rides the
        // focus guard: a focused row edit keeps [ and ] as TYPE.
        let strip_owns = matches!(self.mode, Mode::Edit)
            && !self.script_focus
            && !self.script_focused;
        let (brk_l, brk_r) = ui.ctx().input_mut(|i| {
            (
                strip_owns && i.consume_key(egui::Modifiers::NONE, egui::Key::OpenBracket),
                strip_owns && i.consume_key(egui::Modifiers::NONE, egui::Key::CloseBracket),
            )
        });
        if brk_l || brk_r {
            let next = match self.chrome_scene_sel {
                Some(i) if brk_l => i.saturating_sub(1),
                Some(i) => (i + 1).min(5),
                None => 0,
            };
            self.select_setting(next);
            self.status = format!("setting strip → slot {}", next + 1);
        }

        // THE BLOCK JUMP (round 181): ⇧[ / ⇧] hop the scene row a TENS
        // BLOCK (the strip rides row-space: base = row − row%10, the
        // six slots are base..base+5 — the backdrop-cel family per
        // block). The lit slot rides through; the row clamps to the
        // SCENE census's blocks (0..=90) [INFERENCE: the block
        // stride is the strip's own row law; ⇧ as the block key is
        // the port's choice]. Pane relinks (the restage rewrite).
        let (blk_l, blk_r) = ui.ctx().input_mut(|i| {
            (
                strip_owns
                    && i.consume_key(
                        egui::Modifiers::SHIFT,
                        egui::Key::OpenBracket,
                    ),
                strip_owns
                    && i.consume_key(
                        egui::Modifiers::SHIFT,
                        egui::Key::CloseBracket,
                    ),
            )
        });
        if blk_l || blk_r {
            let d: i16 = if blk_l { -10 } else { 10 };
            let row = (self.doc.scene_row + d).clamp(0, 90);
            if row != self.doc.scene_row {
                // set_scene_row owns the rewrite (the row-space law);
                // the lit slot rides through untouched.
                if let Err(e) = self.doc.set_scene_row(row) {
                    self.error = Some(e);
                } else {
                    self.dirty = true;
                    self.relight_script_pane();
                    // THE CLAMP HEALS THE FRAME (round 198): at the
                    // row-90 boundary the clamp squashes the row's
                    // remainder; the lit slot re-derives from the
                    // landed row (a no-op on normal jumps).
                    self.chrome_scene_sel =
                        Some(((row % 10).clamp(0, 5)) as usize);
                    self.status = format!("setting block → row {row}");
                }
            }
        }

        // THE STRIP DELETE (round 176): Delete strikes the lit strip
        // slot — the Mac one-row list control's clear twin (round 163's
        // Del law on the script pane). The member leaves the cast (the
        // vec shifts), the live save table marks the slot DIRTY (the
        // round-147 law), and the selection keeps the lit slot: the
        // SUCCESSOR slides into it and rides lit, the classic list law
        // (the tail falls back to the last member).
        if strip_owns && !self.doc.cast.is_empty() && self.selected.is_some() {
            let del = ui.ctx().input_mut(|i| {
                i.consume_key(egui::Modifiers::NONE, egui::Key::Delete)
            });
            if del {
                if let Some(pos) = self
                    .selected
                    .and_then(|s| self.doc.cast.iter().position(|m| m.slot == s))
                {
                    let struck = self.doc.cast.remove(pos);
                    self.doc.stage_cast_slot(struck.slot);
                    self.selected = self
                        .doc
                        .cast
                        .get(pos)
                        .or_else(|| self.doc.cast.last())
                        .map(|m| m.slot);
                    self.dirty = true;
                    self.status = format!("struck {} (slot {})", struck.name, struck.slot);
                }
            }
        }

        // THE STRIP TYPE-AHEAD (round 177): a letter JUMPS the strip to
        // the next member whose name starts with it (the round-166
        // seek law: from the lit slot, scan forward cycling past the
        // tail; the same letter again walks to the NEXT match) and
        // lights the wells with it — the strip is the cast screen's
        // list control. The letter rides the round-166 consume law:
        // the strip takes it BEFORE the focused edit zone can.
        if strip_owns
            && !self.doc.cast.is_empty()
            && self.design_open.is_none()
            && self.chrome_menu.is_none()
            && self.chrome_dialog == ChromeDialog::None
            && !self.action_open
        {
            if let Some(ch) = menu_typed(ui.ctx()) {
                let names: Vec<String> =
                    self.doc.cast.iter().map(|m| m.name.clone()).collect();
                let cur = self.selected.and_then(|s| {
                    self.doc.cast.iter().position(|m| m.slot == s)
                });
                if let Some(pos) = seek_menu(&names, cur, ch) {
                    if let Some(m) = self.doc.cast.get(pos) {
                        let name = m.name.clone();
                        self.selected = Some(m.slot);
                        // The window follows the hit (round 182): the
                        // red frame rides the member's WINDOW slot.
                        self.strip_base = pos / 7;
                        self.chrome_char_sel = Some(pos % 7);
                        self.status = format!("strip type-ahead {name}");
                }
            }
        }
        }

        // THE SCENE ENTER (round 178): Enter with the setting strip
        // lit (and the cast strip's Enter lane silent — it consumes
        // first) flips the pane to Setup: the EditSceneOval twin.
        // The setting lane is keyboard-complete now: [ / ] walk the
        // slots (175), Enter opens the Setup pane the row rides.
        if strip_owns && self.chrome_scene_sel.is_some() {
            let enter = ui.ctx().input_mut(|i| {
                i.consume_key(egui::Modifiers::NONE, egui::Key::Enter)
            });
            if enter {
                self.chrome_pane = ChromePane::Setup;
                self.status = "setup pane up (setting strip)".into();
            }
        }

        // THE PANE FLIP KEY (round 179, gated pre-commit): TAB toggles
        // the pane — Setup ↔ Script — the ScriptOval/SceneOval twin
        // under the keyboard. TAB is a BARE key, so it rides the
        // round-163 focus guard (a focused row edit keeps it as
        // TYPE) plus the dialog-closed guard: an open dialog owns its
        // field (the Titles/NamePrompt TextEdits), Tab belongs to the
        // dialog's field ring [INFERENCE: classic-Mac convention;
        // the C's TAB handling is unrendered].
        let tab = ui.ctx().input_mut(|i| {
            strip_owns
                && self.chrome_dialog == ChromeDialog::None
                && i.consume_key(egui::Modifiers::NONE, egui::Key::Tab)
        });
        if tab {
            self.chrome_pane = match self.chrome_pane {
                ChromePane::Setup => ChromePane::Script,
                ChromePane::Script => ChromePane::Setup,
            };
            self.status = format!("pane: {}", match self.chrome_pane {
                ChromePane::Setup => "setup",
                ChromePane::Script => "script",
            });
        }

        // THE POSE CYCLE (round 188): ⇧↑ / ⇧↓ walk the lit member's
        // pose through its design's pose LIST (the four wells'
        // `pose_ids` — the well click's law on the keyboard; the
        // stance stores the design's own pose id, the cel law keys
        // (design, id)). The Actions popup (round 170) reaches the
        // full 20-pose list; this key walks the well row itself.
        // The well's +57 red band follows (selected_pose mirrors the
        // member's stance). The consume rides the strip's focus
        // guard; the pose law itself is the well click's (168).
        if strip_owns
            && self.selected.is_some()
            && !self.pose_ids.is_empty()
            && self.design_open.is_none()
            && self.chrome_menu.is_none()
            && self.chrome_dialog == ChromeDialog::None
            && !self.action_open
        {
            let (pup, pdown) = ui.ctx().input_mut(|i| {
                (
                    i.consume_key(
                        egui::Modifiers::SHIFT,
                        egui::Key::ArrowUp,
                    ),
                    i.consume_key(
                        egui::Modifiers::SHIFT,
                        egui::Key::ArrowDown,
                    ),
                )
            });
            if pup || pdown {
                let slot = self.selected;
                let cur = self
                    .doc
                    .cast
                    .iter()
                    .find(|m| Some(m.slot) == slot)
                    .and_then(|m| self.pose_ids.iter().position(|&p| p == m.pose))
                    .unwrap_or(0);
                let next = if pup {
                    cur.saturating_sub(1)
                } else {
                    (cur + 1).min(self.pose_ids.len() - 1)
                };
                if let (Some(&pose), Some(m)) = (
                    self.pose_ids.get(next),
                    self.doc.cast.iter().find(|m| Some(m.slot) == slot),
                ) {
                    if pose != m.pose {
                        let (mood, facing, name) = (m.mood, m.facing, m.name.clone());
                        self.apply_pose(slot.unwrap(), mood, facing, pose, &name);
                    }
                }
            }
        }

        // THE EDIT-MENU ⌘Z TWIN (round 160): Mac classic text undo is
        // the LAST insert — ONE slot, and ⌘Z toggles the record and
        // the row's text (EDIT MENU 130's "Undo" ⌘Z item; the menu
        // key rides even while a widget is focused).
        let cmd_undo = ui.ctx().input_mut(|i| {
            i.consume_shortcut(&egui::KeyboardShortcut::new(
                egui::Modifiers::COMMAND,
                egui::Key::Z,
            ))
        });
        if cmd_undo {
            self.undo_toggle();
        }

        // THE KEYBOARD SELECT (round 157): the pane's Up/Down arrows
        // move the selection (the C++ list control's keyboard twin) —
        // the same one-stage pair lane a row click rides (round 156):
        // PairSet45 arms the row's id, PairApply45 applies. The pair
        // cell + relight ride the pane frame (round 153).
        // The keyboard rides the PANE only while NO widget owns it —
        // egui's live focus census (the edit zone's TextEdit, the
        // scene DragValue's native arrow stepping, a prompt zone).
        // The script_focus latch is only the one-shot arm: it stands
        // cleared while the zone types, so it alone cannot gate.
        let pane_owns_keys = matches!(self.mode, Mode::Edit)
            && self.chrome_pane == ChromePane::Script
            && !self.doc.script.is_empty()
            && ui.ctx().memory(|m| m.focused().is_none());
        if pane_owns_keys {
            let (up, down, pgup, pgdn) = ui.ctx().input_mut(|i| {
                (
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowUp),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowDown),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::PageUp),
                    i.consume_key(egui::Modifiers::NONE, egui::Key::PageDown),
                )
            });
            if up || down || pgup || pgdn {
                let rows = self.doc.script.len();
                // THE PAGE LAW (round 159): the page keys step the
                // pane's own fit (the same fit the scroll thumbs) —
                // the C++ list control's page-key twin.
                let (fit, _) = self.script_page();
                let step = if pgup || pgdn { fit.max(1) } else { 1 };
                let next = match (self.script_sel, up || pgup) {
                    (Some(i), true) => i.saturating_sub(step),
                    (Some(i), false) => (i + step).min(rows - 1),
                    (None, _) => 0,
                };
                self.select_script_row(next);
            }
            // THE EDIT-MENU KEY BYTES (round 162, MENU 130's ⌘ column):
            // the pane-key census (Mac keystroke law — a focused field
            // keeps egui's native inline cut/copy, the ⌘V twin's law).
            let cut = ui.ctx().input_mut(|i| {
                i.consume_shortcut(&egui::KeyboardShortcut::new(
                    egui::Modifiers::COMMAND,
                    egui::Key::X,
                ))
            });
            let copy = ui.ctx().input_mut(|i| {
                i.consume_shortcut(&egui::KeyboardShortcut::new(
                    egui::Modifiers::COMMAND,
                    egui::Key::C,
                ))
            });
            let all = ui.ctx().input_mut(|i| {
                i.consume_shortcut(&egui::KeyboardShortcut::new(
                    egui::Modifiers::COMMAND,
                    egui::Key::A,
                ))
            });
            if cut {
                self.copy_sel_row();
                self.clear_sel_row(); // Cut = copy + clear (the Mac law)
                // THE CUT REPORTS THE CUT (round 212): the copy +
                // clear chain's last writer said "clear row N";
                // the compound key is its own event.
                if let Some(idx) = self.script_sel {
                    self.status = format!("cut row {}", idx + 1);
                }
            } else if copy {
                self.copy_sel_row();
            } else if all {
                self.status = "select all: the pane rides one pair slot".into();
            }
            // THE MAC LIST KEYS (round 163): Backspace selects the row
            // ABOVE (the classic list-control law), Delete = Clear (the
            // MENU 130 item lane). TYPE-AHEAD: a plain character jumps
            // to the NEXT row whose head starts with it, wrapping
            // [INFERENCE — the Mac type-select over the pane's heads:
            // the Speak row's head is its speaker's cast name].
            let bs = ui.ctx().input_mut(|i| {
                i.consume_key(egui::Modifiers::NONE, egui::Key::Backspace)
            });
            let del = ui.ctx().input_mut(|i| {
                i.consume_key(egui::Modifiers::NONE, egui::Key::Delete)
            });
            if bs {
                if let Some(i) = self.script_sel {
                    self.select_script_row(i.saturating_sub(1));
                }
            } else if del {
                self.clear_sel_row();
            } else {
                let ch = ui.ctx().input(|i| {
                    i.events.iter().find_map(|e| match e {
                        egui::Event::Text(t) => t.chars().next(),
                        _ => None,
                    })
                });
                if let Some(c) = ch {
                    let rows = self.doc.script.len();
                    let start = self.script_sel.map_or(0, |i| i + 1);
                    let hit = (start..rows)
                        .find(|&k| self.row_head_matches(c, k))
                        .or_else(|| (0..rows.min(start)).find(|&k| self.row_head_matches(c, k)));
                    if let Some(k) = hit {
                        self.select_script_row(k);
                    }
                }
            }
        }

        // MENU 129's ⌘V byte twin (round 151): the pane paste (a focused
        // row edit keeps TextEdit's native inline paste).
        let clip = if self.chrome_pane == ChromePane::Script && !self.script_focus {
            ui.ctx().input_mut(|i| {
                if i.consume_shortcut(&egui::KeyboardShortcut::new(
                    egui::Modifiers::COMMAND,
                    egui::Key::V,
                )) {
                    i.events.iter().find_map(|e| match e {
                        egui::Event::Paste(s) => Some(s.clone()),
                        _ => None,
                    })
                } else {
                    None
                }
            })
        } else {
            None
        };
        if let Some(clip) = clip {
            if !clip.is_empty() {
                self.paste_paras(&clip);
            }
        }

        // ---- top bar -----------------------------------------------------
        egui::Panel::top("bar")
            .frame(egui::Frame::default().inner_margin(6.0))
            .show(ui, |ui| {
                ui.horizontal(|ui| {
                    ui.menu_button("File", |ui| {
                        if ui.button("New Play").clicked() {
                            ui.close();
                            self.new_play();
                        }
                        if ui.button("Open .hhi…").clicked() {
                            ui.close();
                            self.open_play();
                        }
                        if ui.button("Save").clicked() {
                            ui.close();
                            self.save_play();
                        }
                    });
                    ui.separator();
                    ui.label("path:");
                    ui.add(
                        egui::TextEdit::singleline(&mut self.path)
                            .id_salt("path")
                            .desired_width(220.0),
                    );
                    if ui.button("Open").clicked() {
                        self.open_play();
                    }
                    if ui.button("Save").clicked() {
                        self.save_play();
                    }
                    if ui.button("New").clicked() {
                        self.new_play();
                    }
                    ui.separator();
                    match &self.mode {
                        Mode::Edit => {
                            if ui.button("▶ Preview (frame @ tick 0)").clicked() {
                                self.run_preview();
                            }
                            if ui.button("🎬 Play movie (theater)").clicked() {
                                self.run_theater(true);
                            }
                        }
                        Mode::Preview(_) => {
                            if ui.button("✎ Back to edit").clicked() {
                                self.mode = Mode::Edit;
                                self.dirty = true;
                            }
                        }
                        Mode::Theater(_) => {
                            if ui.button("⏹ Stop").clicked() {
                                self.mode = Mode::Edit;
                                self.dirty = true;
                            }
                        }
                    }
                });
                ui.horizontal(|ui| {
                    ui.weak(format!(
                        "v{} · scene_row {} ({}) · cel {} · {} staged · {} lines",
                        self.doc.version,
                        self.doc.scene_row,
                        if self.doc.row_space {
                            "op-8 row space"
                        } else {
                            "op-18 scene space"
                        },
                        self.doc
                            .stage_backdrop_cel()
                            .map_or_else(|| "none".to_string(), |c| c.to_string()),
                        self.doc.cast.len(),
                        self.doc.script.len()
                    ));
                    if let Some(e) = &self.error {
                        ui.colored_label(Color32::LIGHT_RED, format!("⚠ {e}"));
                    } else {
                        ui.weak(&self.status);
                    }
                });
            });

        // ---- left: the script pane ----------------------------------------
        egui::Panel::left("script")
            .resizable(false)
            .exact_size(460.0)
            .show(ui, |ui| {
                ui.horizontal(|ui| {
                    ui.label("Title:");
                    // EDIT through set_title (rewrites the op-9/op-8 token;
                    // Err = the writer's poison law, shown inline).
                    let mut title = self.doc.title.clone();
                    if ui
                        .add(
                            egui::TextEdit::singleline(&mut title)
                                .id_salt("title")
                                .desired_width(ui.available_width()),
                        )
                        .changed()
                    {
                        if let Err(e) = self.doc.set_title(&title) {
                            self.error = Some(e);
                        }
                    }
                });
                ui.horizontal(|ui| {
                    ui.label(if self.doc.row_space {
                        "Scene row:"
                    } else {
                        "Scene id:"
                    });
                    if ui
                        .add(DragValue::new(&mut self.scene_row_edit).range(0..=99))
                        .lost_focus()
                    {
                        if let Err(e) = self.doc.set_scene_row(self.scene_row_edit) {
                            self.error = Some(e);
                        } else {
                            self.dirty = true;
                            self.relight_script_pane(); // scene edit relinks
                        }
                    }
                    ui.weak(format!(
                        "(cel {})",
                        self.doc
                            .stage_backdrop_cel()
                            .map_or_else(|| "none".to_string(), |c| c.to_string())
                    ));
                });
                ui.separator();
                egui::ScrollArea::vertical()
                    .id_salt("script-list")
                    .show(ui, |ui| {
                        let mut i = 0;
                        while i < self.doc.script.len() {
                            self.script_row(ui, i);
                            i += 1;
                        }
                    });
                ui.separator();
                ui.horizontal(|ui| {
                    if ui.button("+ Speak").clicked() {
                        let mut para = Para::new(ParaKind::Speak, 0);
                        para.set_text("").expect("empty text is valid");
                        self.doc.script.push(para);
                        self.append_row_laws("Speak");
                    }
                    if ui.button("+ Direction").clicked() {
                        let mut para = Para::new(ParaKind::Direction, 0);
                        para.set_text("").expect("empty text is valid");
                        self.doc.script.push(para);
                        self.append_row_laws("Direction");
                    }
                    if ui.button("+ Title").clicked() {
                        let mut para = Para::new(ParaKind::Title, 0);
                        para.set_text(&self.doc.title).expect("doc title is valid text");
                        self.doc.script.push(para);
                        self.append_row_laws("Title");
                    }
                });
            });

        // ---- center: the stage + inspector column ----------------------------
        egui::CentralPanel::default().show(ui, |ui| {
            // Preview swap-back when edits resumed under a frozen frame.
            if self.dirty && matches!(self.mode, Mode::Preview(_)) {
                self.mode = Mode::Edit;
            }
            // THE THEATER KEYS (round 190): SPACE pauses/resumes the
            // walk (the pump is wall-clock-anchored: the head FREEZES
            // on the lit frame and resumes at the wall, the tape
            // keeps running underneath — the port's pause law
            // [INFERENCE]); ESCENDS back to the editor (the theater
            // screen's Done button's keyboard twin). The lane rides
            // Theater AND Preview (round 191 — the silent wall-clock
            // twin: the same keys drive the same pause law), before
            // the pump.
            if matches!(self.mode, Mode::Theater(_) | Mode::Preview(_)) {
                let (space, esc, left, right) = ui.ctx().input_mut(|i| {
                    (
                        i.consume_key(egui::Modifiers::NONE, egui::Key::Space),
                        i.consume_key(egui::Modifiers::NONE, egui::Key::Escape),
                        i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowLeft),
                        i.consume_key(egui::Modifiers::NONE, egui::Key::ArrowRight),
                    )
                });
                // THE SCRUB LANE (round 208, predicate fix 211):
                // while PAUSED, ← / → step the head through the
                // BUFFERED frames (theater.rs:74 — frames stay so
                // "scrub-back works"; the 209 sync gate is what
                // makes the back-step real — pre-209 the live
                // cursor's sync_head overran every back-step
                // within a frame). The tape now FREEZES with the
                // head (209); resume snaps the head to the resumed
                // tick's frame — a viewing lane, not a seek.
                // Theater-only: Preview (191) is a single frozen
                // frame plane — no frame stream to scrub.
                // [INFERENCE: the port's inspection twin; the C's
                // theater keys unrendered]
                if self.theater_paused {
                    if let Mode::Theater(t) = &mut self.mode {
                        if !t.frames.is_empty() {
                            let stepped = match (left, right) {
                                (true, false) if t.head > 0 => {
                                    t.head -= 1;
                                    true
                                }
                                (false, true) if t.head + 1 < t.frames.len() => {
                                    t.head += 1;
                                    true
                                }
                                _ => false,
                            };
                            if stepped {
                                self.status = format!(
                                    "theater: frame {}/{} @ tick {}",
                                    t.head + 1,
                                    t.frames.len(),
                                    t.frames[t.head].0
                                );
                            }
                        }
                    }
                }
                if space {
                    self.theater_paused = !self.theater_paused;
                    // THE TAPE RIDES THE FREEZE (round 209): the
                    // cpal stream PAUSES with the head (the 197-era
                    // "audio runs underneath" [INFERENCE] is retired
                    // — the Mac tape deck stops with the freeze).
                    // The cursor rides the stream, so the display
                    // tick freezes too; resume continues from the
                    // frozen position (190's law, now coherent).
                    if let Mode::Theater(t) = &mut self.mode {
                        if let Some(p) = t.playing.as_mut() {
                            if let Err(e) = p.set_paused(self.theater_paused) {
                                self.error = Some(e); // the cpal lane
                            }
                        } else {
                            // THE SILENT FREEZE (round 209b): with
                            // no stream to stop, the WALL stops —
                            // pause latches the elapsed span,
                            // resume re-anchors `wall` to the latch
                            // so the display tick CONTINUES from
                            // the frozen tick (no forward jump).
                            if self.theater_paused {
                                t.pause_pos = Some(t.wall.elapsed());
                            } else if let Some(elapsed) = t.pause_pos.take() {
                                t.wall = std::time::Instant::now() - elapsed;
                            }
                        }
                    }
                    self.status = if self.theater_paused {
                        "theater: paused (tape stopped)".into()
                    } else if let Mode::Theater(t) = &self.mode {
                        if t.playing.is_some() {
                            "theater: resuming at the audio cursor".into()
                        } else {
                            "theater: resuming at the wall clock".into()
                        }
                    } else {
                        "theater: resuming".into()
                    };
                }
                if esc {
                    self.mode = Mode::Edit;
                    self.status = "back from the theater".into();
                }
            }
            // Theater branch (round 48): drain worker messages, sync
            // the head to the audio cursor, paint, and keep repainting
            // at the 30 Hz pump cadence.
            if let Mode::Theater(t) = &mut self.mode {
                if !self.theater_paused {
                    t.pump();
                }
                if let Some(e) = t.failed.clone() {
                    self.error = Some(e);
                    self.mode = Mode::Edit;
                    self.dirty = true;
                    return;
                }
                let tick = if t.ready { t.display_tick() } else { t.frontier_tick() };
                // THE FREEZE IS A TRUE FREEZE (round 209): the head
                // sync rides the pause gate — the silent wall-clock
                // lane no longer crawls the head during a pause
                // (190's named law, made real for both lanes: audio
                // freezes via the stream, silent via this gate).
                if !self.theater_paused {
                    t.sync_head(tick);
                }
                let view = t
                    .frames
                    .get(t.head)
                    .map(|(_, plane)| plane.clone())
                    .or_else(|| t.placeholder.clone());
                let (total, buffered, head, done, ready, status) =
                    (t.total_ticks, t.frames.len(), t.head, t.done, t.ready, t.status.clone());
                // Round-141 polish: when the walk finishes, the top bar
                // mirrors the theater lane's terminal status
                // ("N frames buffered") instead of the stale
                // "theater: orchestrating…" set at entry.
                if done {
                    self.status = format!("theater: {status}");
                }
                if let Some(plane) = view {
                    let mut fb =
                        hwh_host::Framebuffer::sized(hwh_host::STAGE_W, hwh_host::STAGE_H);
                    fb.plane_mut().copy_from_slice(&plane);
                    self.paint_theater(ui, &fb, footer_row_y(ui));
                } else {
                    ui.spinner();
                    ui.weak(&status);
                }
                let frac = (tick as f32 / total.max(1) as f32).clamp(0.0, 1.0);
                ui.add(
                    egui::ProgressBar::new(frac).text(format!(
                        "tick {tick}/{total} · frame {}/{} {}",
                        head + 1,
                        buffered,
                        if done { "· buffered" } else { "· streaming" }
                    )),
                );
                if !done || tick < total || !ready {
                    ui.ctx().request_repaint_after(std::time::Duration::from_millis(33));
                } else {
                    ui.weak("🎬 end of movie — ⏹ Stop returns to the editor");
                }
                return;
            }
            if let Mode::Preview(p) = &self.mode {
                let fb = p.fb.clone();
                let stats = p.stats.clone();
                self.paint_theater(ui, &fb, footer_row_y(ui));
                ui.weak(format!(
                    "PREVIEW — walked first frame @ tick 0 · {} commands · cast misses: {}",
                    stats.commands,
                    if stats.cast_misses.is_empty() {
                        "none".to_string()
                    } else {
                        stats.cast_misses.join(", ")
                    }
                ));
                return;
            }
            // The pixel-exact editor chrome: the canvas IS the editor
            // surface (hwh-host::editor_ui over the hwh-host framebuffer);
            // every click routes through editor_ui::hit_test. The model
            // calls are the same ones the egui scaffold used.
            if self.dirty || self.stage_tex.is_none() {
                self.refresh_chrome(ui.ctx());
            }
            let zoom = fit_zoom(ui);
            let size = egui::vec2(f32::from(STAGE_W) * zoom, f32::from(STAGE_H) * zoom);
            let (response, painter) = ui.allocate_painter(size, egui::Sense::click_and_drag());
            let rect = response.rect;
            if let Some(tex) = &self.stage_tex {
                painter.image(
                    tex.id(),
                    rect,
                    egui::Rect::from_min_max(egui::pos2(0.0, 0.0), egui::pos2(1.0, 1.0)),
                    Color32::WHITE,
                );
            }
            // The selection outline (theater window coords → widget coords).
            let outline = self.selected.and_then(|slot| {
                self.hits
                    .iter()
                    .find(|h| h.slot == slot)
                    .map(|h| window_rect_to_widget(rect, zoom, h))
            });
            if let Some(r) = outline {
                painter.rect_stroke(r, 0.0, egui::Stroke::new(1.5, Color32::YELLOW), egui::StrokeKind::Inside);
            }
            // Canvas point → chrome canvas coords (the widget is zoom-scaled).
            let canvas_pt = |p: egui::Pos2| -> (i32, i32) {
                (
                    ((p.x - rect.left()) / zoom).round() as i32,
                    ((p.y - rect.top()) / zoom).round() as i32,
                )
            };
            // The drag path: only the stage panel drags actors; the point is
            // converted to THEATER window coords (panel (11,7) ↔ origin
            // (70,21): +59,+14) for the existing actor law.
            let theater_pt = |p: egui::Pos2| -> (f32, f32) {
                let (cx, cy) = canvas_pt(p);
                (
                    cx as f32 - 11.0 + STAGE_ORIGIN.0 as f32,
                    cy as f32 - 7.0 + STAGE_ORIGIN.1 as f32,
                )
            };
            let hit_now = response
                .interact_pointer_pos()
                .map(canvas_pt)
                .map(|(x, y)| {
                    let lines = self.chrome_lines();
                    let st = self.chrome_state(&lines);
                    hwh_host::editor_ui::hit_test(x, y, &st)
                });

            if response.drag_started() {
                if let Some(p) = response.interact_pointer_pos() {
                    if matches!(hit_now, Some(EditorHit::StagePanel(_, _)) | None) {
                        let (sx, sy) = theater_pt(p);
                        if let Some(slot) = self.hit_test(sx, sy) {
                            let (gx, gy) = self
                                .doc
                                .cast
                                .iter()
                                .find(|m| m.slot == slot)
                                .map_or((0.0, 0.0), |m| (f32::from(m.x), f32::from(m.y)));
                            self.selected = Some(slot);
                            self.grab = Some((sx - gx, sy - gy));
                        } else {
                            self.selected = None;
                        }
                    }
                }
                if matches!(hit_now, Some(EditorHit::ScrollTrough(_))) {
                    // THE SIZE-BOX GRAB (round 158): a press ON the thumb
                    // grabs it (the offset into the thumb rides the
                    // drag); below/above stay the page-toward law.
                    if let Some(p) = response.interact_pointer_pos() {
                        let (px, py) = canvas_pt(p);
                        let (fit, len) = self.script_page();
                        let max = len.saturating_sub(fit);
                        let (tx, ty, tw, th) = hwh_host::editor_ui::script_thumb_rect(
                            len,
                            self.chrome_scroll.min(max),
                            fit,
                        );
                        let _ = (tx, tw);
                        if px >= tx && py >= ty && py < ty + th as i32 {
                            self.thumb_grab = Some(py - ty);
                        }
                    }
                }
            }
            if response.dragged() {
                if let Some(off) = self.thumb_grab {
                    // THE THUMB DRAG (round 158): the size box inverse —
                    // the pointer row minus the grab offset IS the thumb
                    // top; the scroll top rides the inverse scale, the
                    // clamp is the thumb law's own (resize range).
                    if let Some(p) = response.interact_pointer_pos() {
                        let (_, py) = canvas_pt(p);
                        let (fit, len) = self.script_page();
                        let top =
                            hwh_host::editor_ui::script_thumb_top_to_scroll(py - off, len, fit);
                        if top != self.chrome_scroll {
                            self.chrome_scroll = top;
                            self.dirty = true;
                        }
                    }
                } else if let (Some(slot), Some((gx, gy))) = (self.selected, self.grab) {
                    if let Some(p) = response.interact_pointer_pos() {
                        let (sx, sy) = theater_pt(p);
                        if let Err(e) =
                            self.doc.move_member(slot, (sx - gx).round() as i16, (sy - gy).round() as i16)
                        {
                            self.error = Some(e);
                        } else {
                            self.dirty = true;
                        }
                    }
                }
            }
            if response.clicked() {
                if let (Some(p), Some(hit)) = (response.interact_pointer_pos(), hit_now.clone()) {
                    self.dispatch_hit(hit, p, rect, zoom);
                }
            }
            if response.drag_stopped() {
                // THE SIZE-BOX RELEASE: the thumb keeps the top it rode to.
                self.thumb_grab = None;
            }

            // The invisible interaction zones: an egui TextEdit floats over
            // the Titles dialog's text area (the chrome renders the field;
            // egui owns the typing; commit = DialogOk through set_title).
            if self.chrome_dialog == ChromeDialog::Titles {
                let area = egui::Rect::from_min_size(
                    egui::pos2(
                        rect.left() + 67.0 * zoom,
                        rect.top() + 96.0 * zoom,
                    ),
                    egui::vec2(189.0 * zoom, 57.0 * zoom),
                );
                egui::Area::new(egui::Id::unique("title-edit-zone"))
                    .fixed_pos(area.left_top())
                    .show(ui.ctx(), |ui| {
                        ui.set_max_size(area.size());
                        ui.add_sized(
                            area.size(),
                            egui::TextEdit::multiline(&mut self.title_edit).id_salt("title-edit"),
                        );
                    });
            }
            // GUI-8: the 202 name prompt's invisible zone — the chrome
            // renders the kind-18 edit well; egui owns the typing over
            // it (the Titles edit-zone pattern); commit = DialogOk.
            if self.chrome_dialog == ChromeDialog::NamePrompt {
                let area = egui::Rect::from_min_size(
                    egui::pos2(
                        rect.left() + 244.0 * zoom,
                        rect.top() + 166.0 * zoom,
                    ),
                    egui::vec2(157.0 * zoom, 141.0 * zoom),
                );
                egui::Area::new(egui::Id::unique("name-prompt-zone"))
                    .fixed_pos(area.left_top())
                    .show(ui.ctx(), |ui| {
                        ui.set_max_size(area.size());
                        ui.add_sized(
                            area.size(),
                            egui::TextEdit::singleline(&mut self.name_prompt_edit)
                                .id_salt("name-prompt-edit"),
                        );
                    });
            }
            // THE SCRIPT PANE'S EDIT ZONE (typing in the pane itself): the
            // selected cue's wrapped block gets a live egui TextEdit —
            // typing, cursor, selection — starting at the wrap pen, so
            // the chrome's ops display (the SCENE:/NAME:/SFX prefix and
            // every other line) stays in place around it. Every change
            // commits through `Para::set_text` and marks the doc dirty
            // (an edit frame — the stage/pane repaint rides the dirty
            // flag like every other edit path).
            if self.chrome_pane == ChromePane::Script {
                // Structure may have moved the cue (a remove/reorder in
                // the scaffold): clamp the index, drop a dead selection.
                self.script_sel = self.script_sel.filter(|&i| i < self.doc.script.len());
                if self.script_sel.is_none() {
                    self.script_edit.clear();
                }
                if let Some(idx) = self.script_sel {
                    // Scroll the pane's own law until the block fits the
                    // white area (the same fit the scrollbar thumbs).
                    // THE LIVE CLIP LAW (ord33 fn42/fn44): the pane's
                    // resize range is [0, rows−fit]; the top rides the
                    // ClipGet read (lo + off, the 0x13e9 bounds arm).
                    let fit = {
                        let lines = self.chrome_lines();
                        let from = self.chrome_scroll.min(lines.len());
                        hwh_host::editor_ui::script_fit(&lines[from..], self.font_serif).max(1)
                    };
                    self.refresh_scroll();
                    self.scroll.set_view(fit as u32);
                    self.scroll.set_top(self.chrome_scroll as u32);
                    // THE ord45 MAKE-VISIBLE OP (round 152, DispId45
                    // di == 3): the triple-query engine answers the
                    // top-align (id 3) / bottom-align (0xf) / sum (0x10)
                    // deltas, the pinned max ladder picks r (ties fall
                    // to q3), and the top rides top + r through the
                    // fn44 ClipGet. q1 − q2 = fit − 1 > 0 makes the
                    // STANDING LAW the top-align: the row lands at the
                    // window top (the hand top/bottom clamp was the
                    // same law's two-window shrink; r = 0 = no-op).
                    self.pane_ops.set_rows(self.doc.script.len());
                    if let Some(r) = self.pane_ops.make_visible(idx, self.chrome_scroll, fit) {
                        let want = self.chrome_scroll as i32 + r;
                        self.chrome_scroll = self.scroll.top_for(want as u32) as usize;
                        self.dirty = true;
                    }
                    // THE PANE REDRAW (round 153): the geometry cells
                    // ride the ord42 engine (Extents = viewport, Find42
                    // = the selection pair) and the frame relights via
                    // Relink45 — the five-slot copy law per row, the
                    // pair carried.
                    self.pane_ops.set_geometry(self.chrome_scroll as i32, fit as i32);
                    self.pane_ops.set_selection(self.script_sel);
                    self.pane_ops.relight();
                    let blocks = self.script_blocks();
                    if let Some(&(by, bh, bx)) = blocks.get(idx - self.chrome_scroll) {
                        // Re-sync the buffer when the para changed OUTSIDE
                        // the zone (another edit path won while unfocused);
                        // while focused the buffer owns the text — a
                        // rejected write keeps the typing for the owner
                        // to fix inline.
                        if !self.script_focus && !self.script_focused {
                            // THE SELECT (ord33 fn46 ScrollSeek): the
                            // pane's +4 register rides the target's
                            // length, the seek's stride Move1 re-fills
                            // the row slot from the top row, and the
                            // edit buffer reads the slot (the C's
                            // select-then-edit law).
                            self.scroll.sync_line_len(idx);
                            self.scroll.seek_row(idx);
                            self.script_edit = self.scroll.row_text(idx as u32);
                            self.line_obj.load(&self.script_edit); // ord34 row ctor
                        }
                        let (tx, _, tw, _) = hwh_host::editor_ui::SCRIPT_TEXT_AREA;
                        let right = tx + tw as i32 - 8;
                        let area = egui::Rect::from_min_size(
                            egui::pos2(
                                rect.left() + bx as f32 * zoom,
                                rect.top() + by as f32 * zoom,
                            ),
                            egui::vec2((right - bx) as f32 * zoom, bh.max(17) as f32 * zoom),
                        );
                        let want_focus = self.script_focus;
                        let mut buf = std::mem::take(&mut self.script_edit);
                        let mut changed = false;
                        egui::Area::new(egui::Id::unique("script-edit-zone"))
                            .fixed_pos(area.left_top())
                            .show(ui.ctx(), |ui| {
                                ui.set_max_size(area.size());
                                // The pane's surface is white with black
                                // ink: light visuals or the zone would
                                // drop a dark slab over the chrome.
                                *ui.visuals_mut() = egui::Visuals::light();
                                let r = ui.add_sized(
                                    area.size(),
                                    egui::TextEdit::multiline(&mut buf).id_salt("script-edit"),
                                );
                                if want_focus {
                                    r.request_focus();
                                }
                                self.script_focused = r.has_focus();
                                changed = r.changed();
                            });
                        self.script_edit = buf;
                        self.script_focus = false;
                        if changed {
                            // THE LINE-UNIT LAW (doc.rs): one Para is one
                            // script line — LF is a format structural byte
                            // (the writer's validate_display_text rejects
                            // it, never sanitizes). The zone is multiline
                            // for WRAP; Enter is not a paragraph break.
                            if self.script_edit.contains('\n') {
                                self.script_edit.retain(|c| c != '\n' && c != '\r');
                            }
                            if let Some(para) = self.doc.script.get_mut(idx) {
                                match para.set_text(&self.script_edit) {
                                    Ok(()) => {
                                        self.row_edited = true; // the insert rides
                                        self.refresh_scroll(); // the slot rides the edit
                                        self.line_obj.load(&self.script_edit); // buffer rides typing
                                        self.dirty = true;
                                        self.error = None;
                                    }
                                    Err(e) => self.error = Some(e),
                                }
                            }
                        }
                    }
                }
            }
        });
        // THE ANIMATION PICKER (the char strip's Actions… well): EVERY
        // pose the design ships (the wells show the first four; the
        // picker scrolls). Click = set_member_stance with the design's
        // own pose id — mood/facing ride through untouched.
        if self.action_open {
            let target = self
                .selected
                .and_then(|s| self.doc.cast.iter().find(|m| m.slot == s))
                .map(|m| (m.slot, m.design, m.mood, m.facing))
                .filter(|&(_, d, _, _)| d != 0);
            match target {
                Some((slot, design, mood, facing)) => {
                    let rows: Vec<(i16, String)> = self
                        .db
                        .as_ref()
                        .map(|db| {
                            (0..8i16)
                                .filter_map(|p| {
                                    db.poses.get(&(design, p as u16)).map(|r| {
                                        (p, r.name.clone())
                                    })
                                })
                                .collect()
                        })
                        .unwrap_or_default();
                    egui::Window::new("Actions…")
                        .id(egui::Id::unique("action-picker"))
                        .default_pos([140.0, 120.0])
                        .show(ui.ctx(), |ui| {
                            egui::ScrollArea::vertical()
                                .id_salt("action-list")
                                .max_height(240.0)
                                .show(ui, |ui| {
                                    if rows.is_empty() {
                                        ui.weak("this design ships no POSE rows");
                                    }
                                    for (k, (pose, name)) in rows.iter().enumerate() {
                                        // THE LIT ROW (round 170): the
                                        // keyboard highlight rides the
                                        // list's own row (bold ink).
                                        let rich =
                                            egui::RichText::new(format!("{pose} — {name}"));
                                        let rich = if self.action_sel == Some(k) {
                                            rich.strong()
                                        } else {
                                            rich
                                        };
                                        if ui.add(egui::Button::new(rich)).clicked() {
                                            self.apply_pose(slot, mood, facing, *pose, name);
                                        }
                                    }
                                });
                        });
                }
                None => self.action_open = false,
            }
        }

        // THE DESIGN PICKER (the cast picker's art grid — the C's cast
        // screen look): one cell per ACTR design 1..22 (the CastDb order,
        // Larry first … Lilly 12 … Ed 22), 4 columns × 6 rows. Each cell
        // is the design's pose-0 stance icon at 2× (the +56 icon cel
        // family, nearest-sampled so the ink stays crisp) over its CastDb
        // name; the slot's current design carries the chrome's red
        // selection frame (RED_RGB — the +57 band's editor-side twin).
        // A cell click stages through the CastBtn path (`add_cast_member`
        // — the same call the direct slot click took) and closes.
        if self.design_open.is_some() && self.design_icons.len() == self.thumbs.len() {
            // The icon textures: built once, lazily inside the UI pass
            // (the old thumbnail-picker precedent).
            if self.design_tex.len() != self.thumbs.len() {
                let ctx = ui.ctx();
                let entries = self.assets.as_ref().map(|a| a.realized());
                let icons = &self.design_icons;
                self.design_tex = icons
                    .iter()
                    .enumerate()
                    .map(|(k, icon)| match (icon, entries) {
                        (Some(img), Some(entries)) => Some(ctx.load_texture(
                            format!("design-icon-{k}"),
                            stance_icon_rgba(img, entries),
                            TextureOptions::NEAREST,
                        )),
                        _ => None,
                    })
                    .collect();
            }
            // The cells, captured up front (the Window closure borrows
            // them; the pick applies after it returns).
            let cells: Vec<(u32, &str, Option<&TextureHandle>)> = self
                .thumbs
                .iter()
                .zip(&self.design_tex)
                .map(|(t, tex)| (t.design, t.name.as_str(), tex.as_ref()))
                .collect();
            let sel_design = self
                .design_open
                .and_then(|i| self.thumbs.get(i))
                .map(|t| t.design);
            // The keyboard highlight (round 166): the lit cell rides
            // the theme's selection band (the popup highlight family).
            let lit_k = self.design_sel;
            let mut open = true;
            let mut picked: Option<usize> = None;
            let anchor = self.design_anchor;
            // Open up-left of the click (the slots sit at the window's
            // bottom): the 6-row grid rises over the canvas.
            let pos = egui::pos2((anchor.x - 224.0).max(8.0), (anchor.y - 750.0).max(30.0));
            egui::Window::new("Choose your characters")
                .id(egui::Id::unique("design-picker"))
                .fixed_pos(pos)
                .resizable(false)
                .open(&mut open)
                .show(ui.ctx(), |ui| {
                    egui::Grid::new("design-grid")
                        .num_columns(4)
                        .spacing([6.0, 6.0])
                        .show(ui, |ui| {
                            for (k, &(design, name, tex)) in cells.iter().enumerate() {
                                let selected = Some(design) == sel_design;
                                let clicked = ui
                                    .vertical(|ui| {
                                        let resp = if let Some(tex) = tex {
                                            let img = egui::Image::from_texture(tex)
                                                .fit_to_exact_size(egui::vec2(100.0, 96.0));
                                            ui.add(
                                                egui::Button::image(img)
                                                    .min_size(egui::vec2(100.0, 96.0)),
                                            )
                                        } else {
                                            // The honest miss (no invented
                                            // art): the design number cell.
                                            ui.add_sized(
                                                [100.0, 96.0],
                                                egui::Label::new(format!("design {design}")),
                                            )
                                        };
                                        let stroke = if selected {
                                            egui::Stroke::new(3.0, Color32::from_rgb(208, 64, 56))
                                        } else {
                                            egui::Stroke::new(1.0, Color32::GRAY)
                                        };
                                        ui.painter().rect_stroke(
                                            resp.rect,
                                            2.0,
                                            stroke,
                                            egui::StrokeKind::Middle,
                                        );
                                        if lit_k == Some(k) {
                                            let sel =
                                                &ui.style().visuals.selection;
                                            ui.painter().rect_filled(
                                                resp.rect,
                                                2.0,
                                                // The theme fill is OPAQUE
                                                // (egui 0.37 `from_rgb`):
                                                // alpha it so the stance
                                                // icon shows through.
                                                sel.bg_fill.gamma_multiply(0.35),
                                            );
                                            ui.painter().rect_stroke(
                                                resp.rect,
                                                2.0,
                                                sel.stroke,
                                                egui::StrokeKind::Middle,
                                            );
                                        }
                                        let label = egui::RichText::new(name).small();
                                        if selected {
                                            ui.label(label.strong());
                                        } else {
                                            ui.weak(label);
                                        }
                                        resp.clicked()
                                    })
                                    .inner;
                                if clicked {
                                    picked = Some(k);
                                }
                                if (k + 1) % 4 == 0 {
                                    ui.end_row();
                                }
                            }
                        });
                });
            if let Some(k) = picked {
                // THE STAGING LAW extracted (round 164) — the CastBtn
                // path + pair gate ride `stage_design_cell` (the grid's
                // keyboard Enter lane runs the SAME fn).
                self.stage_design_cell(k);
            } else if !open {
                self.picker_gate.disarm(); // PairClear45 (fn6 0x0389)
                self.design_open = None;
            }
        }
    }
}

impl EditorApp {
    /// The script pane's lines (the chrome borrows the WHOLE doc — the
    /// scroll law windows it; the pane clips at its bottom band).
    fn chrome_lines(&self) -> Vec<ScriptLine<'_>> {
        self.doc
            .script
            .iter()
            .map(|p| match p.kind {
                ParaKind::Title => ScriptLine::Scene(p.text.as_str()),
                ParaKind::Direction => ScriptLine::Sfx(p.text.as_str()),
                ParaKind::Speak => ScriptLine::Speak(
                    self.doc
                        .cast
                        .iter()
                        .find(|m| m.slot == p.speaker_slot)
                        .map_or("NARRATOR", |m| m.name.as_str()),
                    p.text.as_str(),
                ),
            })
            .collect()
    }

    /// Assemble the chrome state (borrows the doc's strings — refresh-scope
    /// only).
    fn chrome_state<'a>(&'a self, lines: &'a [ScriptLine<'a>]) -> EditorState<'a> {
        let sel_member = self.selected.and_then(|s| self.doc.cast.iter().find(|m| m.slot == s));
        let name = sel_member.map_or("Narrator", |m| m.name.as_str());
        let mood_idx = sel_member.map(|m| m.mood).unwrap_or(9);
        // The member's OWN hobby (the ACTR word — HBBY id 1..29) drives the
        // strip mini text + the profile row; the ROLE is the play's own
        // `Char:` role id (hwh-hhi Character.role, the round-42 pin: Larry
        // 11 = "slacker" is the round-8 golden UI pin), falling back to the
        // design's ACTR defaultRole word (words[7], round 43) for a cast
        // member the Char table doesn't cover. ROLES is 0-based over ids
        // 1..27 — index = id − 1; id 0 (none) rides the pane's `ROLES.get`
        // miss and renders "".
        let hobby_idx = sel_member
            .and_then(|m| self.db.as_ref().and_then(|db| db.actrs.get(&m.design)))
            .map(|a| a.hobby().saturating_sub(1).clamp(0, 28) as usize);
        let role_idx = sel_member
            .and_then(|m| {
                self.doc
                    .chars
                    .iter()
                    .find(|c| c.slot as i16 == m.slot)
                    .map(|c| c.role)
                    .filter(|&r| r != 0)
                    .or_else(|| {
                        self.db
                            .as_ref()
                            .and_then(|db| db.actrs.get(&m.design))
                            .map(|a| a.default_role() as i32)
                            .filter(|&r| r != 0)
                    })
            })
            .map(|r| (r - 1).max(0) as usize)
            .unwrap_or(usize::MAX);
        // The strip mini's role line = the member's role SINGULAR (the
        // same pinned role law as the profile row); the hobby line is the
        // HOBBY activity form. An unwired role (no Char row, no ACTR
        // default) renders "".
        let mini = hobby_idx.map(|i| {
            let role = if role_idx == usize::MAX {
                ""
            } else {
                hwh_host::editor_ui::ROLES
                    .get(role_idx)
                    .map(|r| r.0)
                    .unwrap_or("")
            };
            (role, hwh_host::editor_ui::HOBBIES[i].2)
        });
        // MenuState borrows the popup's rows per frame (the Voice picker's
        // rows are owned VOX names; the corpus tables stay 'static).
        let menu = self.chrome_menu.as_ref().map(|m| MenuState {
            items: m.items.iter().map(|s| s.as_str()).collect(),
            keys: m
                .keys
                .as_ref()
                .map(|k| k.iter().map(|s| s.as_str()).collect()),
            checked: m.checked,
            highlighted: m.sel,
            x: m.x,
            y: m.y,
            pitch: m.pitch,
            with_menu_bar: m.bar,
        });
        EditorState {
            pane: self.chrome_pane,
            dialog: self.chrome_dialog,
            strip_loaded: !self.doc.cast.is_empty() || self.doc.stage_backdrop_cel().is_some(),
            name_text: name,
            mood_text: Some(
                hwh_host::editor_ui::MOODS
                    .get(mood_idx.clamp(0, 19) as usize)
                    .copied()
                    .unwrap_or("mischievous"),
            ),
            mini_text: mini,
            scene_thumbs: self.scene_thumbs.iter().map(|o| o.as_ref()).collect(),
            selected_scene: self.chrome_scene_sel,
            char_thumbs: self.char_thumbs.iter().map(|o| o.as_ref()).collect(),
            selected_char: self.chrome_char_sel,
            pose_thumbs: self.pose_thumbs.iter().map(|o| o.as_ref()).collect(),
            // The lit well = the member's pose id FOUND IN THE LIST (the
            // strip's ids need not be the quartet 0..3).
            selected_pose: sel_member.and_then(|m| self.pose_ids.iter().position(|&p| p == m.pose)),
            flip_on: sel_member.is_some_and(|m| m.facing != 0),
            action_on: self.action_open,
            script_lines: lines,
            script_scroll: self.chrome_scroll.min(self.doc.script.len().saturating_sub(1)),
            menu,
            selected_sound: None,
            title_text: self.title_edit.as_str(),
            title_duration: TITLE_DURATION_DEFAULT,
            pron_text: self.title_edit.as_str(),
            pron_change_all: false,
            idea_text: "Suddenly, a story begins!",
            profile_name: name,
            profile_role: role_idx, // the Char role id − 1 (the round-42/43 law; MAX = none)
            profile_hobby: hobby_idx.unwrap_or(7),
            profile_voice: sel_member
                .and_then(|m| hwh_editor::voice::vox_name(m.voice_type, &self.vox))
                .unwrap_or("voice n/a"),
            profile_portrait: sel_member
                .and_then(|m| self.portrait_cache.get(&m.design))
                .and_then(|o| o.as_ref()),
            profile_is_narrator: name == "Narrator",
            name_prompt_text: self.name_prompt_edit.as_str(),
            voice_names: self.voice_names.as_slice(),
            voice_picker_sel: self.voice_sel,
            alert_message: self.alert_message.as_str(),
        }
    }

    /// The script pane's page geometry (fit, total) under the serif atlas.
    fn script_page(&self) -> (usize, usize) {
        let len = self.doc.script.len();
        let fit = hwh_host::editor_ui::script_fit(&self.chrome_lines(), self.font_serif);
        (fit.min(len), len)
    }

    /// Dispatch a chrome hit to the model (the SAME model calls the egui
    /// scaffold used — the interaction map only re-routes them).
    fn dispatch_hit(&mut self, hit: EditorHit, p: egui::Pos2, rect: egui::Rect, zoom: f32) {
        match hit {
            EditorHit::None => {}
            EditorHit::MenuBar(x) => {
                // THE LIVE MENU BAR (round 161): the MBAR 128 label's
                // column opens that menu's popup — items verbatim (the
                // bar column law, MBAR 128). Round 195: the column
                // mapping and the popup build moved to `bar_popup` so
                // the keyboard step (System 7 ←/→) rides ONE law.
                let cols = hwh_host::editor_ui::menu_bar_cols(self.font_sans);
                let col = if x < cols[0] {
                    0
                } else if x < cols[1] {
                    1
                } else if x < cols[2] {
                    2
                } else {
                    3
                };
                let open_px = match col {
                    0 | 1 => cols[0],
                    2 => cols[1],
                    _ => cols[2],
                };
                if self
                    .chrome_menu
                    .as_ref()
                    .is_some_and(|m| m.bar && m.x == open_px)
                {
                    // THE TOGGLE (round 171): clicking the OPEN label
                    // closes its popup (Mac's click-again dismissal).
                    self.chrome_menu = None;
                    self.dirty = true;
                    return;
                }
                self.bar_popup(col);
            }
            EditorHit::ScriptOval => {
                // Toggle the bottom pane; the oval reads the other mode.
                self.chrome_pane = match self.chrome_pane {
                    ChromePane::Setup => ChromePane::Script,
                    ChromePane::Script => ChromePane::Setup,
                };
                self.dirty = true;
            }
            EditorHit::EditSceneOval => {
                self.chrome_pane = ChromePane::Setup;
                self.dirty = true;
                // THE OVAL SPEAKS LIKE THE KEY (round 215): the
                // scene-Enter twin (2139) reports the flip.
                self.status = "setup pane up (setting strip)".into();
            }
            EditorHit::TheaterOval => {
                self.run_preview();
            }
            EditorHit::PlayBtn => {
                self.run_preview();
            }
            EditorHit::SfxBtn => {
                self.chrome_dialog = ChromeDialog::SoundEffects;
                self.dirty = true;
            }
            EditorHit::IdeaBtn => {
                self.chrome_dialog = ChromeDialog::IdeaMachine;
                self.dirty = true;
            }
            EditorHit::TitleBtn => {
                self.title_edit = self.doc.title.clone();
                self.chrome_dialog = ChromeDialog::Titles;
                self.dirty = true;
            }
            EditorHit::PronBtn => {
                self.chrome_dialog = ChromeDialog::Pronounce;
                self.dirty = true;
            }
            EditorHit::NameDropdown => {
                let names: Vec<String> =
                    hwh_host::editor_ui::CAST_NAMES.iter().map(|s| s.to_string()).collect();
                self.chrome_menu = Some(ChromeMenu {
                    items: names,
                    keys: None,
                    checked: None,
                    x: 3,
                    y: 307,
                    pitch: hwh_host::editor_ui::CHAR_MENU_PITCH,
                    sel: None,
                    bar: false,
                });
                self.dirty = true;
            }
            EditorHit::MoodDropdown => {
                let moods: Vec<String> =
                    hwh_host::editor_ui::MOODS.iter().map(|s| s.to_string()).collect();
                let checked = self
                    .selected
                    .and_then(|s| self.doc.cast.iter().find(|m| m.slot == s))
                    .map(|m| m.mood.clamp(0, 19) as usize);
                self.chrome_menu = Some(ChromeMenu {
                    items: moods,
                    keys: None,
                    checked,
                    x: 168,
                    y: 307,
                    pitch: hwh_host::editor_ui::MOOD_MENU_PITCH,
                    // System 7 popups open lit on the checked row:
                    // arrows walk from the current value, Enter alone
                    // re-selects it (round 166).
                    sel: checked,
                    bar: false,
                });
                self.dirty = true;
            }
            EditorHit::MenuItem(i) => {
                let which = self.chrome_menu.take();
                self.dirty = true;
                let Some(m) = which else { return };
                let items = m.items;
                if items.len() == 1 && items[0] == "About Hollywood High…" {
                    // THE APPLE MENU (round 162): About opens the alert
                    // record — BLTd 130 [INFERENCE: the box's record id
                    // and text are the BLTd payload, unrendered].
                    self.chrome_dialog = ChromeDialog::Alert(130);
                } else if items.len() == 1 {
                    // The Online column's single row (the P3 stub).
                    self.status = "online: the P3 lane (Subscribe…)".into();
                } else if items.len() == hwh_host::editor_ui::MOODS.len() {
                    // The mood menu: set_member_stance keeps pose/facing.
                    if let Some(slot) = self.selected {
                        if let Some(m) = self.doc.cast.iter().find(|m| m.slot == slot) {
                            let (pose, facing) = (m.pose, m.facing);
                            let (x, y) = (m.x, m.y);
                            if let Err(e) = self.doc.set_member_stance(slot, pose, i as i16, facing) {
                                self.error = Some(e);
                            } else {
                                let _ = (x, y);
                                self.dirty = true; // the stage's mood re-select repaints
                                self.status = format!("mood → {}", hwh_host::editor_ui::MOODS[i]);
                            }
                        }
                    }
                } else if items.len() == self.voice_names.len() && !self.voice_names.is_empty() {
                    // GUI-9: the Voice picker's row select — the 26-entry
                    // vt table IS the picker's data; the member's voice
                    // type indexes VOX (0..=25, the round-40/41 law). The
                    // same plain-field write path `add_cast_member` owns.
                    if let Some(slot) = self.selected {
                        if let Some(m) = self.doc.cast.iter_mut().find(|m| m.slot == slot) {
                            m.voice_type = i as u8;
                            self.status = format!("voice → {}", self.voice_names[i]);
                            self.dirty = true;
                        }
                    } else {
                        self.status = "voice picker: no staged member to recast".into();
                    }
                } else if items.len() == hwh_host::editor_ui::EDIT_MENU_ITEMS.len() {
                    // THE EDIT POPUP (round 161, MENU 130): the Mac edit
                    // commands ride the pane's selected row — Undo is the
                    // ⌘Z twin (the single insert record), Cut/Copy/Clear
                    // move the row's text through the port's scrap cell,
                    // Paste replays the scrap on the ClipPaste45 lane.
                    match i {
                        0 => self.undo_toggle(),
                        2 => {
                            self.copy_sel_row();
                            self.clear_sel_row();
                        }
                        3 => self.copy_sel_row(),
                        4 => {
                            if let Some(t) = self.clip_cell.clone() {
                                self.paste_paras(&t);
                            }
                        }
                        5 => self.clear_sel_row(),
                        7 => {
                            self.status =
                                "select all: the pane rides one pair slot".into();
                        }
                        _ => {} // the separators
                    }
                } else if items.len() == hwh_host::editor_ui::FILE_MENU_ITEMS.len() {
                    // The chrome File popup (ENGINE.RF MENU 129): the
                    // top bar's three actions + the close-guard law for
                    // Close/Quit; the print pair stays the P3 lane.
                    match i {
                        0 => self.new_play(),
                        1 => self.open_play(),
                        4 => self.save_play(),
                        2 | 10 => self.close_play(),
                        5 => self.status = "save as: the path field is the port lane".into(),
                        7 | 8 => self.status = "print: the page dialog is a P3 lane".into(),
                        _ => {}
                    }
                } else if items.len() == hwh_host::editor_ui::CAST_NAMES.len() {
                    // The Character well's popup (editor-08): a pick
                    // stages that kid through the CastBtn path — the
                    // design and voice ride the ACTR row.
                    let name = hwh_host::editor_ui::CAST_NAMES[i];
                    let picked = self.db.as_ref().and_then(|db| {
                        db.actrs
                            .values()
                            .find(|a| a.name == name)
                            .map(|a| (a.id, u8::try_from(a.voice()).unwrap_or(0)))
                    });
                    match picked {
                        Some((d, v)) => {
                            self.add_cast_member(d, name, v);
                            self.chrome_char_sel =
                                self.selected.map(|s| usize::try_from(s).unwrap_or(0));
                        }
                        None => {
                            self.status =
                                format!("cast: {name} has no ACTR row (design unbound)");
                        }
                    }
                }
            }
            EditorHit::PoseThumb(i) => {
                // The well index is a SLOT in the design's pose list; the
                // stance stores the design's own pose id (the cel law keys
                // (design, id) — ids need not be 0..3).
                let Some(&pose) = self.pose_ids.get(i) else {
                    return;
                };
                if let Some(slot) = self.selected {
                    if let Some(m) = self.doc.cast.iter().find(|m| m.slot == slot) {
                        let (mood, facing, design) = (m.mood, m.facing, m.design);
                        if let Err(e) = self.doc.set_member_stance(slot, pose, mood, facing) {
                            self.error = Some(e);
                        } else {
                            self.dirty = true;
                            // THE WELL REPORTS (round 212): the
                            // thumb click rides the apply_pose
                            // status law (672: `pose N — name`,
                            // the db row's name; the well is the
                            // mouse twin of the 188 keyboard cycle).
                            let name = self
                                .db
                                .as_ref()
                                .and_then(|db| db.poses.get(&(design, pose as u16)))
                                .map_or_else(String::new, |r| r.name.clone());
                            self.status = if name.is_empty() {
                                format!("pose {pose}")
                            } else {
                                format!("pose {pose} — {name}")
                            };
                        }
                    }
                }
            }
            EditorHit::FlipBtn => {
                if let Some(slot) = self.selected {
                    if let Some(m) = self.doc.cast.iter().find(|m| m.slot == slot) {
                        // THE MIRROR TOGGLE (the +50 arm law, state.rs:
                        // mirrored ⇔ facing ≠ mat_facing, and an op-18-
                        // staged member materializes facing 0 — doc.rs
                        // CastMember::facing): 0 → 1 arms the mirrored
                        // cel family, any mirrored facing → 0 restores
                        // the front view. The wells re-resolve mirrored
                        // art (pose_key) and the stage repaints on the
                        // dirty flag — the same edit frame a pose click
                        // takes.
                        let facing = if m.facing == 0 { 1 } else { 0 };
                        let (pose, mood) = (m.pose, m.mood);
                        if let Err(e) = self.doc.set_member_stance(slot, pose, mood, facing) {
                            self.error = Some(e);
                        } else {
                            self.dirty = true;
                            // THE MIRROR REPORTS (round 213): the
                            // flip button is the mouse twin of the
                            // mirror law; the wells ride the same
                            // status doctrine as the pose well (212).
                            self.status = format!("mirror {}", if facing == 1 { "on" } else { "off" });
                        }
                    }
                }
            }
            EditorHit::ActionBtn => {
                // The char strip's Actions… well: the animation picker
                // (the design's pose list over the canvas; cel-903 art
                // carries the pressed state via `action_open`).
                self.action_open = !self.action_open;
                self.action_sel = None; // a fresh list opens unlit
            }
            EditorHit::SettingThumb(i) => self.select_setting(i),
            EditorHit::CharacterThumb(i) => {
                // THE CAST PICKER'S SLOT CLICK opens the design grid (the
                // C's cast screen look — one cell per ACTR design 1..22)
                // instead of staging the palette entry directly: every
                // design is reachable, the slot's current design framed.
                // The cell click takes the staging path verbatim
                // (add_cast_member — the CastBtn law, in the popup block).
                // THE CLICK SELECTS (round 187): the windowed member
                // becomes the selection (the wells' mirror follows
                // it — role/hobby/voice/pose all repaint), the red
                // frame rides the clicked thumb, and the grid opens.
                if let Some(m) = self.doc.cast.get(self.strip_base * 7 + i) {
                    self.selected = Some(m.slot);
                    self.chrome_char_sel = Some(i);
                    self.status = format!("cast strip → {} (slot {})", m.name, m.slot);
                }
                self.open_design_picker(self.strip_base * 7 + i, p);
            }
            EditorHit::ScrollUp => {
                self.chrome_scroll = self.chrome_scroll.saturating_sub(1);
                self.dirty = true;
            }
            EditorHit::ScrollDown => {
                let (fit, len) = self.script_page();
                self.chrome_scroll = self
                    .scroll
                    .top_for(((self.chrome_scroll + 1).min(len.saturating_sub(fit))) as u32)
                    as usize;
                self.dirty = true;
            }
            EditorHit::ScrollTrough(cy) => {
                // Page toward the click: above the thumb pages up, below
                // the thumb pages down, on the thumb stays.
                let (fit, len) = self.script_page();
                let max = len.saturating_sub(fit);
                let (_, ty, _, th) =
                    hwh_host::editor_ui::script_thumb_rect(len, self.chrome_scroll.min(max), fit);
                let page = fit.max(1);
                self.chrome_scroll = if cy < ty {
                    self.chrome_scroll.saturating_sub(page)
                } else if cy >= ty + th as i32 {
                    (self.chrome_scroll + page).min(max)
                } else {
                    self.chrome_scroll
                };
                self.dirty = true;
            }
            EditorHit::ScriptPane => {
                // Click-to-select: the pane's rows ARE the cue list (the
                // chrome keeps drawing them — the ops display); the
                // clicked block binds the edit zone (typing, cursor,
                // selection — the Titles-dialog zone pattern).
                let cx = ((p.x - rect.left()) / zoom).round() as i32;
                let cy = ((p.y - rect.top()) / zoom).round() as i32;
                let (ax, ay, aw, ah) = hwh_host::editor_ui::SCRIPT_TEXT_AREA;
                if cx >= ax && cx < ax + aw as i32 && cy >= ay && cy < ay + ah as i32 {
                    let blocks = self.script_blocks();
                    let mut pick = None;
                    for (k, &(by, bh, _)) in blocks.iter().enumerate() {
                        if cy >= by && cy < by + bh {
                            pick = Some(k);
                            break;
                        }
                    }
                    // Below the last block (or between wrapped rows):
                    // the last VISIBLE line — typing extends it.
                    let pick = pick.unwrap_or(blocks.len().saturating_sub(1));
                    let idx = self.chrome_scroll + pick;
                    if idx < self.doc.script.len() {
                        if self.script_sel != Some(idx) {
                            // THE SHARED LANE TAKES THE PASTE PICK
                            // (round 203): the leaving-row INSERT
                            // RECORD (160), the pair arm/apply (156/
                            // 163) and the walk-scroll law (201) all
                            // ride — the paste pick behaves exactly
                            // like a walked row; the focus is the
                            // pick's own binding (typing extends the
                            // last VISIBLE line).
                            self.select_script_row(idx);
                            self.script_focus = true;
                        }
                        self.dirty = true;
                    } else if self.doc.script.is_empty() {
                        self.status =
                            "the pane edits existing lines — add one (+ Speak / + Direction) first"
                                .into();
                    }
                }
            }
            EditorHit::StagePanel(cx, cy) => {
                // Map to theater coords and select the actor under the point.
                let sx = cx as f32 - 11.0 + STAGE_ORIGIN.0 as f32;
                let sy = cy as f32 - 7.0 + STAGE_ORIGIN.1 as f32;
                self.selected = self.hit_test(sx, sy);
            }
            EditorHit::DialogCancel => {
                self.chrome_dialog = ChromeDialog::None;
                self.dirty = true;
            }
            EditorHit::DialogSave => {
                // GUI-7, BLTd 131's Save arm: write the play, then the
                // queued close lands after dispatch (the ui tail).
                self.save_play();
                self.chrome_dialog = ChromeDialog::None;
                self.dirty = true;
                self.pending_close = true;
            }
            EditorHit::DialogDontSave => {
                // GUI-7, BLTd 131's Don't Save arm: close without saving
                // (the queue sends the real ViewportCommand::Close; the
                // bypass keeps the still-unsaved doc from re-guarding).
                self.chrome_dialog = ChromeDialog::None;
                self.dirty = true;
                self.close_bypass = true;
                self.pending_close = true;
            }
            EditorHit::DialogVoiceWell => {
                // GUI-9: the kind-26 well opens the picker's popup — the
                // 26 VOX casting rows (the vt table) at the well.
                if self.voice_names.is_empty() {
                    self.status = "voice picker: the VOX table needs the asset store".into();
                } else {
                    self.chrome_menu = Some(ChromeMenu {
                        items: self.voice_names.clone(),
                        keys: None,
                        checked: Some(self.voice_sel.min(self.voice_names.len() - 1)),
                        x: 220,
                        y: 356,
                        pitch: hwh_host::editor_ui::CHAR_MENU_PITCH,
                        sel: Some(self.voice_sel.min(self.voice_names.len() - 1)),
                        bar: false,
                    });
                }
                self.dirty = true;
            }
            EditorHit::DialogOk => {
                if self.chrome_dialog == ChromeDialog::Titles {
                    let text = self.title_edit.clone();
                    if let Err(e) = self.doc.set_title(&text) {
                        self.error = Some(e);
                    }
                } else if self.chrome_dialog == ChromeDialog::NamePrompt {
                    // GUI-8: the typed name lands on the staged member
                    // (the same plain-field write `add_cast_member`
                    // performs; the Char-stream rename law is a P3 lane).
                    let text = self.name_prompt_edit.trim().to_string();
                    if !text.is_empty() {
                        if let Some(slot) = self.selected {
                            if let Some(m) = self.doc.cast.iter_mut().find(|m| m.slot == slot) {
                                m.name = text.clone();
                                self.status = format!("named slot {slot} {text:?}");
                            }
                        } else {
                            self.status = "name prompt: no staged member to name".into();
                        }
                    }
                }
                self.chrome_dialog = ChromeDialog::None;
                self.dirty = true;
            }
            EditorHit::DialogSpeak | EditorHit::DialogPronSpeak | EditorHit::DialogSilence => {
                self.status = "speak: voice preview is a P3 lane".into();
            }
            EditorHit::DialogChangeAll => {
                self.status = "pron: dictionary is a P3 lane".into();
            }
            EditorHit::DialogIdeaStory | EditorHit::DialogIdeaTwist | EditorHit::DialogIdeaDialogue => {
                self.status = "idea machine: generators are a P3 lane".into();
            }
        }
        let _ = (p, rect, zoom);
    }

    /// Refresh the chrome canvas: the theater compose + the editor UI over
    /// it, RGBA into the shared stage texture.
    fn refresh_chrome(&mut self, ctx: &egui::Context) {
        self.ensure_assets();
        let Some(assets) = self.assets.as_ref() else { return };
        let Some(ui) = self.editor_ui.as_ref() else { return };
        let (sans, serif, mini) = (self.font_sans, self.font_serif, self.font_mini);
        // Thumbnails: the picker strips are the DB's own CONSTANT palette
        // pages (GUI-2/GUI-3 law, the editor-01 golden) — never a doc view:
        //   • the setting strip shows DEFAULT_SCENE_PICKER's six finished
        //     thumbs (rows 35..40) whether the play is Untitled or loaded;
        //   • the character strip shows the seven default-cast portraits
        //     (ACTR 11..17 — Gus, Lilly, Matt, Jenny, Susan, Gary, Ruth,
        //     the demo cast's first seven designs; golden slot order).
        // The pose wells below stay the SELECTED member's live poses.
        {
            let mut resolver = hwh_logic::CelResolver::new(assets);
            // THE LIVE STRIP + SCENE ART (rounds 185/186): the seven
            // cast thumbs are the WINDOW's members' own portrait icons
            // (cel +0, 80x48 — the picker slot's 1:1 art), the six
            // setting thumbs the CURRENT BLOCK's rows (base..base+5,
            // the strip's row law — the RF's finished thumbs, cel
            // row*10+2, 94x48). Slots/rows the RF has no art for fall
            // back to the golden sets (designs 11..17;
            // DEFAULT_SCENE_PICKER), so the demo renders IDENTICALLY.
            // The rebuild is STAMPED (window + cast designs + scene
            // row) — the pose wells' re-resolution law, paid only
            // when it changes.
            let stamp = format!(
                "{}:{}|S{}",
                self.strip_base,
                self.doc
                    .cast
                    .iter()
                    .map(|m| m.design.to_string())
                    .collect::<Vec<_>>()
                    .join(","),
                self.doc.scene_row
            );
            if self.strip_stamp != stamp {
                self.strip_stamp = stamp;
                self.char_thumbs.clear();
                self.scene_thumbs.clear();
            }
            // THE LIVE SCENE ART (round 186, the round-185 twin): the
            // six setting thumbs are the CURRENT BLOCK's rows
            // (base..base+5 — select_setting's row law).
            if self.scene_thumbs.is_empty() {
                let base = self.doc.scene_row - self.doc.scene_row % 10;
                for k in 0..6i16 {
                    let row = base + k;
                    match resolver.scene_thumb(row) {
                        Some(t) => self.scene_thumbs.push(Some(t)),
                        None => {
                            let id = hwh_host::editor_ui::DEFAULT_SCENE_PICKER
                                .get(k as usize)
                                .copied()
                                .unwrap_or(10);
                            self.scene_thumbs
                                .push(resolver.scene_thumb((id / 10) as i16));
                        }
                    }
                }
            }
            if self.char_thumbs.is_empty() {
                for k in 0..7usize {
                    let d = self
                        .doc
                        .cast
                        .get(self.strip_base * 7 + k)
                        .map(|m| m.design)
                        .filter(|&d| d != 0)
                        .unwrap_or(11 + k as u32);
                    self.char_thumbs.push(resolver.portrait_cel(d));
                }
            }
            // Pose wells: the SELECTED member's design, mirrored when the
            // member faces the other way (the mirrored thumbs are the
            // FLIP art — pose_thumb mirrors the cel in place), and the
            // member's CURRENT pose lit with the +57 red band (exactly
            // one well — the strip's own art, never a drawn frame).
            let sel_member = self
                .selected
                .and_then(|s| self.doc.cast.iter().find(|m| m.slot == s));
            let pose_design = sel_member
                .map(|m| m.design)
                .filter(|&d| d != 0)
                .or_else(|| self.doc.cast.iter().find(|m| m.design != 0).map(|m| m.design));
            // THE FLIP LAW (cast DB): an icon is mirrored iff the member's
            // facing differs from the design's authored facing0 (ACTR w12;
            // facing + facing0 = 3 on ACTORS1 designs, 0/2 quartets on the
            // rest — Lilly's pose-3 well is the authored unmirrored frame).
            let pose_facing = sel_member
                .map(|m| {
                    self.db
                        .as_ref()
                        .and_then(|db| db.actrs.get(&m.design))
                        .map_or(m.facing != 0, |a| (m.facing as u16) != a.facing0())
                })
                .unwrap_or(false);
            let sel_pose = sel_member.map(|m| m.pose);
            // Re-resolve when the lit pose MOVES too (a well click or a
            // mood re-select changes the band), not just on design/flip.
            let pose_key = pose_design.map(|d| (d, i16::from(pose_facing), sel_pose));
            if self.pose_key != pose_key {
                self.pose_key = pose_key;
                self.pose_thumbs.clear();
                self.pose_ids.clear();
                if let Some(d) = pose_design {
                    // THE POSE-ID LAW (cast DB): the wells are the design's
                    // own POSE rows in id order — a design whose poses
                    // start at 1 gets wells 1.., not a padded 0..3 quartet.
                    let ids: Vec<i16> = self
                        .db
                        .as_ref()
                        .map(|db| {
                            (0..8i16)
                                .filter(|p| db.poses.contains_key(&(d, *p as u16)))
                                .collect()
                        })
                        .unwrap_or_default();
                    self.pose_ids = if ids.is_empty() {
                        // No POSE rows for this design (an unresolved/
                        // design-0 member): the wells stay the 0..3
                        // pose-KEY quartet — the strip's key model, not a
                        // decoded table row (the round-82 re-read: the
                        // DB's 88 POSE rows cover every real design 1..22
                        // with 4 rows each, so this arm is the no-design
                        // placeholder only, and the golden shows the same
                        // 4 empty wells for it).
                        (0..4i16).collect()
                    } else {
                        ids.into_iter().take(4).collect()
                    };
                    for pose in self.pose_ids.iter().copied() {
                        self.pose_thumbs.push(resolver.pose_thumb_sel(
                            d,
                            pose,
                            pose_facing,
                            sel_pose == Some(pose),
                        ));
                    }
                }
                while self.pose_thumbs.len() < 4 {
                    self.pose_thumbs.push(None);
                }
            }
            // The selected member's profile portrait (cached per design,
            // eyes/mouth at the MEMBER's mood — the expr overlay law).
            if let Some(d) = pose_design {
                let mood = self
                    .doc
                    .cast
                    .iter()
                    .find(|m| m.design == d)
                    .map_or(1, |m| m.mood.max(1));
                let portrait = resolver.portrait_bust(d, mood);
                self.portrait_cache.entry(d).or_insert(portrait);
            }
        }
        // The actor window rects (the selection outline + the drag law).
        if let Some(db) = self.db.as_ref() {
            self.hits = hit_rects(&self.doc, assets, db);
        }
        // The stage source: the theater compose (or the bare fill for an
        // empty doc — the scene-68 law).
        let mut stage = if self.doc.stage_backdrop_cel().is_some() || !self.doc.cast.is_empty() {
            let (stage, _) = hwh_editor::render_stage_index(&self.doc, assets);
            stage
        } else {
            let mut stage = hwh_host::Framebuffer::new();
            stage.clear(hwh_host::compositor::CANVAS_FILL);
            stage
        };
        // THE ACTIVE-TARGET RING (the owner's item-5 law): 5px #00FF00
        // around the SELECTED actor's silhouette on the stage.
        if let (Some(m), Some(ui)) = (
            self.selected.and_then(|s| self.doc.cast.iter().find(|m| m.slot == s)),
            self.editor_ui.as_ref(),
        ) {
            if m.design != 0 {
                let arm = m.facing != 0;
                // The stage's OWN pose law (the mood re-select) and the
                // compositor's stage→window translation — the ring must
                // hug the pixels the stage actually drew.
                let pose =
                    hwh_logic::cel_resolution::mood_pose_of(m.design, m.mood).unwrap_or(m.pose);
                let mut resolver = hwh_logic::CelResolver::new(assets);
                if let Some((mask, (ox, oy))) =
                    resolver.actor_outline_mask(m.design, pose, arm, m.mood)
                {
                    let (wx, wy) = hwh_host::placement::stage_to_window(
                        i32::from(m.x) + ox,
                        i32::from(m.y) + oy,
                    );
                    hwh_host::editor_ui::paint_stage_ring(&mut stage, &mask, (wx, wy), 5, ui.green);
                }
            }
        }
        let lines = self.chrome_lines();
        let state = self.chrome_state(&lines);
        let mut fb = hwh_host::Framebuffer::new();
        ui.draw(&mut fb, &stage, &state, sans, serif, mini);
        // Index → RGBA (the realized palette).
        let entries = assets.realized();
        let rgba: Vec<u8> = fb
            .plane()
            .iter()
            .flat_map(|&idx| {
                let c = &entries[idx as usize];
                [c.r, c.g, c.b, 255]
            })
            .collect();
        let image = ColorImage::from_rgba_unmultiplied(
            [fb.width() as usize, fb.height() as usize],
            &rgba,
        );
        match self.stage_tex.as_mut() {
            Some(tex) => tex.set(image, TextureOptions::default()),
            None => {
                self.stage_tex = Some(ctx.load_texture("editor-chrome", image, TextureOptions::default()));
            }
        }
        self.dirty = false;
    }
}

impl EditorApp {
}


impl EditorApp {
    /// Paint the PLAY VIEW (theater playback + the frozen preview) inside
    /// the OS9 window facade (VIS-4): the 640×455 stage embeds at facade
    /// (6,24) — the golden registration, canvas row 21 = the stage
    /// frame-line interior edge at raw 105 — with the .hhi file name as
    /// the title string. Presentational only: no hit targets change (the
    /// play modes take no clicks), the canvas pixels pass through
    /// untouched, and the close/zoom widgets are the captured static art.
    fn paint_theater(
        &mut self,
        ui: &mut egui::Ui,
        fb: &hwh_host::Framebuffer,
        footer: f32,
    ) {
        // Owned RGBA first (Assets is not Clone; scoped borrow).
        let rgba = {
            let Some(assets) = self.assets.as_ref() else { return };
            let palette = hwh_host::Palette::from_realized(assets.realized());
            let entries = palette.entries();
            fb.plane()
                .iter()
                .flat_map(|&idx| {
                    let c = &entries[idx as usize];
                    [c.r, c.g, c.b, 255]
                })
                .collect::<Vec<u8>>()
        };
        let stage = ColorImage::from_rgba_unmultiplied(
            [STAGE_W as usize, STAGE_H as usize],
            &rgba,
        );
        // The title: the play file's name (the original's window shows
        // DEMO.HHI), measured at 1× for the stripe clearing, painted at
        // the facade zoom on top of the facade image.
        let title = window_title(&self.path);
        let title_w = ui.ctx().fonts_mut(|f| {
            f.layout_no_wrap(
                title.clone(),
                egui::FontId::proportional(crate::os9::TITLE_FONT_SIZE),
                Color32::BLACK,
            )
            .size()
            .x
        });
        let image = crate::os9::facade(&stage, title_w);
        match self.stage_tex.as_mut() {
            Some(tex) => tex.set(image, TextureOptions::default()),
            None => {
                self.stage_tex = Some(ui.ctx().load_texture("stage", image, TextureOptions::default()));
            }
        }
        let zoom = fit_zoom_dims_reserve(
            ui,
            crate::os9::FACADE_W as f32,
            crate::os9::FACADE_H as f32,
            footer,
        );
        let size = egui::vec2(
            crate::os9::FACADE_W as f32 * zoom,
            crate::os9::FACADE_H as f32 * zoom,
        );
        let (rect, _) = ui.allocate_exact_size(size, egui::Sense::hover());
        if let Some(tex) = &self.stage_tex {
            ui.painter().image(
                tex.id(),
                rect,
                egui::Rect::from_min_max(egui::pos2(0.0, 0.0), egui::pos2(1.0, 1.0)),
                Color32::WHITE,
            );
        }
        ui.painter().text(
            egui::pos2(
                rect.left() + crate::os9::TITLE_CENTER_X * zoom,
                rect.top() + crate::os9::TITLE_CENTER_Y * zoom,
            ),
            egui::Align2::CENTER_CENTER,
            title,
            egui::FontId::proportional(crate::os9::TITLE_FONT_SIZE * zoom),
            Color32::BLACK,
        );
    }
}

/// One stance icon → an egui texture image: the chrome's own palette
/// realization (`Assets::realized`), with the sprite 0-law carried in (a
/// drawn source index 0 is BLACK ink, not the palette's slot 0) and 255
/// as the transparent filler (the Im08 convention).
fn stance_icon_rgba(img: &hwh_assets::Im08Image, entries: &[hwh_assets::Rgb; 256]) -> ColorImage {
    let rgba: Vec<u8> = img
        .pixels
        .iter()
        .flat_map(|&i| {
            if i == 255 {
                [0, 0, 0, 0]
            } else if i == 0 {
                [0, 0, 0, 255]
            } else {
                let c = entries[i as usize];
                [c.r, c.g, c.b, 255]
            }
        })
        .collect();
    ColorImage::from_rgba_unmultiplied([img.width as usize, img.height as usize], &rgba)
}

/// Window-plane rect → widget rect through the stage origin + zoom.
fn window_rect_to_widget(rect: egui::Rect, zoom: f32, h: &ActorHit) -> egui::Rect {
    egui::Rect::from_min_max(
        egui::pos2(
            rect.left() + (STAGE_ORIGIN.0 as f32 + h.x as f32) * zoom,
            rect.top() + (STAGE_ORIGIN.1 as f32 + h.y as f32) * zoom,
        ),
        egui::pos2(
            rect.left() + (STAGE_ORIGIN.0 as f32 + (h.x + h.w) as f32) * zoom,
            rect.top() + (STAGE_ORIGIN.1 as f32 + (h.y + h.h) as f32) * zoom,
        ),
    )
}

/// Fit zoom for a `w`×`h` image inside the available rect.
fn fit_zoom_dims(ui: &egui::Ui, w: f32, h: f32) -> f32 {
    fit_zoom_dims_reserve(ui, w, h, 0.0)
}

/// Fit zoom that RESERVES `reserve_y` of the available height for the
/// caller's footer row (the theater progress bar / the preview label) —
/// the facade + its footer fit the panel in one column, no clipping.
fn fit_zoom_dims_reserve(ui: &egui::Ui, w: f32, h: f32, reserve_y: f32) -> f32 {
    let avail = ui.available_size();
    ((avail.x / w).min((avail.y - reserve_y) / h)).clamp(0.5, 2.5)
}

/// The reserved footer row's cost: one interactive row + item spacing.
fn footer_row_y(ui: &egui::Ui) -> f32 {
    ui.spacing().interact_size.y + ui.spacing().item_spacing.y
}

/// Fit zoom for the 640×455 stage inside the available rect.
fn fit_zoom(ui: &egui::Ui) -> f32 {
    fit_zoom_dims(ui, f32::from(STAGE_W), f32::from(STAGE_H))
}

/// The OS9 window title: the play file's name (the original shows the
/// .hhi file name — golden DEMO.HHI). An empty path is the Mac
/// "untitled" convention.
fn window_title(path: &str) -> String {
    std::path::Path::new(path)
        .file_name()
        .map(|s| s.to_string_lossy().into_owned())
        .filter(|s| !s.is_empty())
        .unwrap_or_else(|| "untitled".to_string())
}

/// The repo root: HWH_ROOT, else walk up from cwd for `iso_extract/`.
fn resolve_root() -> Option<PathBuf> {
    if let Ok(root) = std::env::var("HWH_ROOT") {
        let p = PathBuf::from(root);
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

#[cfg(test)]
mod window_geom_tests {
    use super::*;

    /// The golden law (WINDOW-GEOM): the editor document window is
    /// 652×488 — border rect (314,142)–(965,629) in wake3.png, byte-
    /// identical in step_setting.png, the theater facade's chrome class —
    /// with a 640-wide content area holding the chrome plane 1:1.
    #[test]
    fn golden_editor_window_is_652x488_with_640_content() {
        assert_eq!((652, 488), (965 - 314 + 1, 629 - 142 + 1));
        // the port chrome plane is the golden content width
        assert_eq!(640, i32::from(STAGE_W));
        // and the golden stage panel sits at content (11,7) 500×250
        assert_eq!((11, 7, 500, 250), hwh_host::editor_ui::STAGE_PANEL);
    }

    /// The shell sizes itself so the chrome renders at golden-true
    /// zoom 1.0 (golden pixels 1:1) beside the owner-kept 460-px script
    /// pane and under the owner-kept egui top bar.
    #[test]
    fn shell_inner_size_pins_fit_zoom_to_one() {
        let [w, h] = shell_inner_size();
        assert_eq!(w, SCRIPT_PANE_W + SHELL_MARGIN_W + f32::from(STAGE_W));
        assert_eq!(h, SHELL_TOP_H + f32::from(STAGE_H) + SHELL_MARGIN_H);
        // fit_zoom_dims' inputs: the central panel's available rect is the
        // shell interior minus the pane/margins the law names.
        let avail_w = w - SCRIPT_PANE_W - SHELL_MARGIN_W;
        let avail_h = h - SHELL_TOP_H - SHELL_MARGIN_H;
        let zoom = (avail_w / f32::from(STAGE_W)).min(avail_h / f32::from(STAGE_H)).clamp(0.5, 2.5);
        assert_eq!(zoom, 1.0);
    }

    /// The File popup's REAL rows (ENGINE.RF MENU 129): arrows step
    /// past the separator gaps, the ends pin, and an unlit popup opens
    /// on its first (Down) / last (Up) real row (round 165).
    #[test]
    fn menu_step_skips_the_separator_gaps() {
        let rows: Vec<String> = hwh_host::editor_ui::FILE_MENU_ITEMS
            .iter()
            .map(|(item, _, _)| item.to_string())
            .collect();
        // Close (2) → Save (4): the "" at 3 is a gap, not a row.
        assert_eq!(step_menu(&rows, Some(2), false), Some(4));
        // SaveAs (5) → PageSetup (7): the "" at 6 is a gap.
        assert_eq!(step_menu(&rows, Some(5), false), Some(7));
        // New (0) pins at the head, Quit (10) at the tail.
        assert_eq!(step_menu(&rows, Some(0), true), Some(0));
        assert_eq!(step_menu(&rows, Some(10), false), Some(10));
        // No highlight: Down takes New, Up takes Quit.
        assert_eq!(step_menu(&rows, None, false), Some(0));
        assert_eq!(step_menu(&rows, None, true), Some(10));
        assert_eq!(rows.len(), 11);
    }

    /// The same-file rows, type-ahead: 's' from no highlight lands
    /// Save (the first match from the head), typing it again CYCLES
    /// to SaveAs, letters wrap past the tail, and a letter no row
    /// starts with changes nothing (round 166).
    #[test]
    fn menu_seek_cycles_from_the_highlight() {
        let rows: Vec<String> = hwh_host::editor_ui::FILE_MENU_ITEMS
            .iter()
            .map(|(item, _, _)| item.to_string())
            .collect();
        assert_eq!(seek_menu(&rows, None, 's'), Some(4)); // Save
        assert_eq!(seek_menu(&rows, Some(4), 'S'), Some(5)); // SaveAs, case-free
        assert_eq!(seek_menu(&rows, Some(5), 's'), Some(4)); // wraps forward
        assert_eq!(seek_menu(&rows, None, 'q'), Some(10)); // Quit
        assert_eq!(seek_menu(&rows, Some(10), 'x'), None); // no X row
    }
}
