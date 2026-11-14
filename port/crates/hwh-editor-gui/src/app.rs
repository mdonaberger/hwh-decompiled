//! The editor app — THE CHROME-ONLY SHELL (round 216): the window shows
//! the original's screen and nothing else — the menu-bar strip (the
//! chrome's MBAR 128 law, `compose_screen`) above the OS9 window facade
//! (`os9::facade`, the 652×488 golden class) around the 640×455 census
//! chrome plane (`hwh-host::editor_ui`). Every click routes through
//! `editor_ui::hit_test`; the bar's clicks ride `screen_strip_click`.
//! The egui-era furniture (the top toolbar, the 460-px side script
//! pane, the design grid + Actions windows, the progress footer) is
//! retired — see PROGRESS.md round 216.
//!
//! Interaction laws consumed, never re-derived: `stage_backdrop_cel`
//! (the row×10 / (scene+24)×10 pair per row_space — placement.rs), the
//! actor window rect (cel_resolution.rs law 3), the VOX voice map
//! (hwh-editor::voice, the 26-entry vt table over the 20 Win16 rows),
//! KEY-LAW.md's keyboard census. Errors surface as the runtime-filled
//! BLTd 207 alert (`fail`); statuses stay written (the 180 doctrine),
//! log-only — the original has no status strip.

use std::path::PathBuf;

use eframe::egui;
use egui::{Color32, ColorImage, TextureHandle, TextureOptions};

use hwh_assets::{cast::CastDb, Assets};
use hwh_host::{Framebuffer, STAGE_ORIGIN};

use hwh_host::editor_ui::{Dialog as ChromeDialog, EditorHit, EditorState, EditorUi, MenuState, Pane as ChromePane, ScriptLine, TITLE_DURATION_DEFAULT};

use crate::model::{CastMember, Para, ParaKind, PlayDoc};
use crate::stage::{hit_rects, ActorHit};

/// Editor modes: the live doc or the theater (round 48: live playback —
/// frames + the mixdown). The frozen-frame preview lane is RETIRED
/// (round 216): the original's Theater oval and Play button enter the
/// theater directly, and the port does the same.
pub(crate) enum Mode {
    /// THE BOOT LANE (round 217): the "main" activity's own startup —
    /// the splash (MAIN.RF Im08 9, scene 9 "nowhere", INTRO-LANE §2)
    /// and the 56-cel credits roll (cels 20..75, 5 ticks/cel — the
    /// owner's 6 fps ruling, INTRO-LANE §7), then the editor. Silent:
    /// the roll's `snd` bands never shipped (INTRO-LANE §6).
    Intro(crate::intro::Intro),
    Edit,
    Theater(Box<crate::theater::Theater>),
}

/// The intro lane's total length: the splash dwell + the roll
/// (352 ticks ≈ 11.7 s at the 30 Hz law).
pub const INTRO_TOTAL_TICKS: u32 = crate::intro::SPLASH_TICKS + 56 * crate::intro::ROLL_TICKS_PER_CEL;

/// THE SCREEN SHELL (round 216): the viewport IS the original's screen
/// slice — the app's menu bar strip (`editor_ui::MENU_BAR_H`, drawn by
/// the chrome's own MBAR 128 law) directly above the document window
/// facade (`os9::FACADE_W×FACADE_H`, the 652×488 golden window + its
/// 1-px shadow; the WINDOW-GEOM law), both at golden 1:1 zoom. The
/// egui-era furniture (top toolbar, 460-px side script pane) is
/// stripped — the chrome plane is the whole interface.
pub fn shell_inner_size() -> [f32; 2] {
    [
        crate::os9::FACADE_W as f32,
        hwh_host::editor_ui::MENU_BAR_H as f32 + crate::os9::FACADE_H as f32,
    ]
}

/// The popup's payload — what a row select DOES (round 223: one enum
/// replaces the flag creep; the length-ladder pickers stay `Rows`).
pub enum MenuPayload {
    /// The length-ladder pickers (the name/mood/voice/cast wells' rows —
    /// the dispatch keys off the row count, the 162-era arms).
    Rows,
    /// The Titles duration rows (BLTd 208's kind-26 menu): a select
    /// sets the picked duration.
    Durations,
    /// The SFX category rows (round 223): a select switches the list
    /// (the scroll + selection reset — a new category's head).
    Categories,
    /// The actions picker (round 216): the design's pose rows — a
    /// select applies the stance on the captured (slot, mood, facing).
    Poses {
        rows: Vec<(i16, String)>,
        target: (i16, i16, i16),
    },
}

/// THE SETTING PALETTE (round 227): the strips are PALETTE BROWSERS —
/// the arrows page through every setting and every kid (the original's
/// browser law; the goldens pin page 0: setting rows 35..40, character
/// designs 11..17 — Gus..Ruth). The setting carousel holds every row
/// with thumbs (35..66, then 11..29 — 51 rows, `(row − 35) mod 51`).
const SETTING_PALETTE_LEN: usize = 51;
const SETTING_PAGE_ROWS: usize = 6;
const SETTING_PAGES: usize = SETTING_PALETTE_LEN.div_ceil(SETTING_PAGE_ROWS);

/// The palette position of a scene row — `None` for rows the carousel
/// doesn't hold (the fresh doc's row 0, the 30..34 gap, 67+): they
/// never light a well (the honest state).
fn palette_setting_pos(row: i16) -> Option<usize> {
    if (35..=66).contains(&row) {
        Some((row - 35) as usize)
    } else if (11..=29).contains(&row) {
        Some((row + 21) as usize) // the second run starts at pos 32 = row 11
    } else {
        None
    }
}

/// The scene row at a palette position (`35..66`, then `11..29`).
fn palette_setting_row(pos: usize) -> Option<i16> {
    if pos >= SETTING_PALETTE_LEN {
        return None;
    }
    Some(if pos < 32 { 35 + pos as i16 } else { 11 + (pos - 32) as i16 })
}

/// THE CHARACTER PALETTE (round 227): the 22-design carousel rotated to
/// the golden's page 0 (designs 11..17) — `pos = (design − 11) mod 22`.
const CHARACTER_PALETTE_LEN: usize = 22;
const CHARACTER_PAGE_SLOTS: usize = 7;
const CHARACTER_PAGES: usize = CHARACTER_PALETTE_LEN.div_ceil(CHARACTER_PAGE_SLOTS);

/// The palette position of a design.
fn palette_design_pos(design: u32) -> usize {
    ((design as i32 - 11 + CHARACTER_PALETTE_LEN as i32).rem_euclid(CHARACTER_PALETTE_LEN as i32))
        as usize
}

/// The design at a palette position (`11..22`, then `1..10`).
fn palette_design(pos: usize) -> Option<u32> {
    if pos >= CHARACTER_PALETTE_LEN {
        return None;
    }
    Some(if pos < 12 { 11 + pos as u32 } else { 1 + (pos - 12) as u32 })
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
    /// TRUE = the SCREEN BAR's popup (round 216): the host renders it
    /// in the screen strip (`EditorUi::draw_menu_bar` + the popup at
    /// `MENU_BAR_H`), never in the canvas plane. FALSE = an in-window
    /// dropdown (the wells'), drawn by the canvas compose.
    pub bar: bool,
    /// The open popup's bar column (round 219): 0 = the apple, 1..3 =
    /// File/Edit/Online — `draw_menu_bar` inverts the open title (the
    /// System 7 law). `Some` only on bar popups; `None` elsewhere.
    pub bar_col: Option<usize>,
    /// The payload (round 223's enum): what a row select does.
    pub payload: MenuPayload,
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
    /// The screen texture (round 216: ONE composed image — the menu-bar
    /// strip + the window facade — refreshed on the dirty flag).
    pub stage_tex: Option<TextureHandle>,
    /// The editor chrome plane, raw (round 216): the index framebuffer
    /// `refresh_chrome` composes; `paint_screen` wraps it in the screen
    /// (bar strip + facade) and uploads the texture.
    pub chrome_plane_fb: Option<Framebuffer>,
    pub hits: Vec<ActorHit>,
    pub dirty: bool,
    pub selected: Option<i16>,
    pub grab: Option<(f32, f32)>, // drag offset in stage pixels
    pub status: String,
    pub(crate) mode: Mode,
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
    /// THE PROJECTOR CONTROL'S PLAY ART (round 219): MAIN.RF Im08 931 —
    /// the seg-13 control object's other state. The frozen frame carries
    /// 932 (the compose's always-playing law); while paused the GUI
    /// overlays 931 at the same dest, and clicking the control toggles
    /// (the seg-13 control object's own two arts, `11a8:03c0`).
    pub theater_play_cel: Option<hwh_assets::Im08Image>,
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
    /// THE LIVE PASTE LINE (round 151): ⌘V runs the ord45 pane's
    /// ClipPaste45 — CF_TEXT through the CR-strip copy loop, the rows
    /// append to the doc; "Label<quote" resolves the speaker.
    pub paste: hwh_editor::ScriptPaste,
    /// THE LIVE PANE OPS (round 152): the Script pane's selection rides
    /// the ord45 DispId45 di == 3 op — the triple-query max ladder
    /// (ties fall to q3) lands the delta, the top rides top + r.
    pub pane_ops: hwh_editor::PaneOps,
    /// The picker's selected indices (the LIT SLOTS — the lanes set
    /// them; the thumbs rebuild keeps them page-consistent).
    pub chrome_scene_sel: Option<usize>,
    pub chrome_char_sel: Option<usize>,
    /// THE SETTING PALETTE PAGE (round 227): the browser window's page
    /// over the 51-row carousel (the arrows page; the golden's page 0 =
    /// rows 35..40). The character strip's `strip_base` is the same
    /// law over the 22-design carousel.
    pub setting_page: usize,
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
    /// THE PRONOUNCE FIELD'S BUFFER (round 222): the invisible zone owns
    /// the typing; the chrome draws it in the kind-18 well. The
    /// dictionary behavior behind OK/Change All stays the P3 lane.
    pub pron_edit: String,
    /// The Voice picker's rows — the 26 VOX casting names, parallel to
    /// `vox` (the vt table is the picker's data, GUI-9).
    pub voice_names: Vec<String>,
    /// The Voice picker's selected row (an index into `voice_names`).
    pub voice_sel: usize,
    /// THE TITLES DURATION (round 221): the picked row of BLTd 208's
    /// kind-26 menu (2/4/6/8/10 Seconds; the captured default = "4
    /// Seconds"). The dropdown selects; the op-17 token's duration arg
    /// stays [VERIFY] — no writer exists in doc.rs.
    pub titles_duration: usize,
    /// THE SFX LIST'S SELECTION (round 221): the clicked row (the
    /// editor-04 golden's row-3 state); the draw highlights it.
    pub sfx_selected: Option<usize>,
    /// THE SFX LIST'S SCROLL (round 221): the window's first row — the
    /// thumb's law, the arrows' ±1, the trough's page-toward.
    pub sfx_scroll: usize,
    /// THE SFX CATEGORIES (round 223): MAIN.RF sndF 0..13 decoded — the
    /// dialog's whole data model (the dropdown's rows + each list).
    pub sfx: Vec<hwh_assets::sfx::SfxCategory>,
    /// The selected category (an index into `sfx`).
    pub sfx_category: usize,
    /// THE IDEA GENERATOR (round 226): the per-role STR# bands decoded
    /// (`hwh_assets::idea`), the three buttons' cycling picks, and the
    /// composed story in the well (the golden's captured seed at open).
    pub idea_bands: Vec<hwh_assets::idea::RoleBand>,
    pub idea_picks: [usize; 3],
    pub idea_text: String,
    /// THE SFX THUMB GRAB (round 221): the script pane's size-box law —
    /// the offset into the thumb rides the drag.
    pub sfx_thumb_grab: Option<i32>,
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
            // THE UNTITLED LAW (round 217): a fresh play is untitled —
            // the facade's title bar reads "untitled" (the Mac
            // convention, `window_title`'s empty-path arm) until a play
            // is opened (`--open FILE` is the port's file lane).
            path: String::new(),
            root: resolve_root(),
            assets: None,
            db: None,
            stage_tex: None,
            chrome_plane_fb: None,
            hits: Vec::new(),
            dirty: true,
            selected: None,
            grab: None,
            status: "ready".into(),
            vox: Vec::new(),
            // THE BOOT LANE (round 217): the launch opens on the main
            // activity's intro (splash + credits roll), exactly like the
            // original's every launch. HWH_EDITOR_NO_INTRO=1 skips it —
            // a port dev seam for the capture loop, not a behavior.
            mode: if std::env::var("HWH_EDITOR_NO_INTRO").ok().as_deref() == Some("1") {
                Mode::Edit
            } else {
                Mode::Intro(crate::intro::Intro::start())
            },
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
            pose_key: None,
            portrait_cache: std::collections::HashMap::new(),
            chrome_scroll: 0,
            theater_paused: false,
            theater_play_cel: None,
            scroll: hwh_editor::TextScroll::new(),
            line_obj: hwh_editor::LineEdit::new(),
            paste: hwh_editor::ScriptPaste::default(),
            pane_ops: hwh_editor::PaneOps::default(),
            chrome_scene_sel: None,
            chrome_char_sel: None,
            setting_page: 0,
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
            pron_edit: String::new(),
            voice_names: Vec::new(),
            voice_sel: 0,
            titles_duration: TITLE_DURATION_DEFAULT,
            sfx_selected: None,
            sfx_scroll: 0,
            sfx_thumb_grab: None,
            sfx: Vec::new(),
            sfx_category: 0,
            idea_bands: Vec::new(),
            idea_picks: [0; 3],
            idea_text: String::new(),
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

    /// THE PORT'S ONLY ERROR SURFACE (round 216): the original has no
    /// status strip — a failure opens the runtime-filled alert record
    /// (BLTd 207, the corpus's message box; its static is authored
    /// empty, hosts supply the text — `EditorState::alert_message`).
    /// The banner goes to stderr too (a headless diagnosis aid).
    fn fail(&mut self, msg: impl Into<String>) {
        let msg = msg.into();
        eprintln!("hwh-editor-gui: {msg}");
        self.alert_message = msg;
        self.chrome_dialog = ChromeDialog::Alert(207);
    }

    /// Resolve the asset store + cast db (lazy, honest failure: the
    /// 207 alert explains; script editing still works — the model needs
    /// no assets). Texture upload happens in the UI pass.
    fn ensure_assets(&mut self) {
        if self.assets.is_none() {
            let Some(root) = self.root.clone() else {
                self.fail("asset root not found — set HWH_ROOT to the hwh-decompiled repo root");
                return;
            };
            match Assets::open(&root) {
                Ok(a) => self.assets = Some(a),
                Err(e) => {
                    self.fail(format!("assets: {e}"));
                    return;
                }
            }
        }
        if self.db.is_none() {
            if let Some(assets) = &self.assets {
                self.db = Some(hwh_assets::cast::load(assets));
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
        if self.sfx.is_empty() {
            if let Some(assets) = &self.assets {
                // THE SFX DIALOG'S DATA MODEL (round 223): the fourteen
                // category tables (the dropdown's rows + each list).
                self.sfx = hwh_assets::sfx::sfx_categories(assets);
            }
        }
        if self.idea_bands.is_empty() {
            if let Some(assets) = &self.assets {
                if let Ok(rf) = assets.rf("MAIN") {
                    // THE IDEA GENERATOR'S CORPUS (round 226): the per-role
                    // STR# bands (the three buttons' sentence pools).
                    self.idea_bands = hwh_assets::idea::role_bands(&rf)
                        .unwrap_or_default();
                }
            }
        }
        if self.editor_ui.is_none() {
            if let Some(assets) = &self.assets {
                match EditorUi::new(assets) {
                    Ok(ui) => self.editor_ui = Some(ui),
                    Err(e) => self.fail(format!("editor chrome: {e}")),
                }
            }
        }
    }


    // ---- file operations ------------------------------------------------

    pub(crate) fn open_play(&mut self) {
        if self.path.is_empty() {
            self.fail("no file is open — launch with --open FILE (the port's file lane)");
            return;
        }
        let bytes = match std::fs::read(&self.path) {
            Ok(b) => b,
            Err(e) => {
                self.fail(format!("open {}: {e}", self.path));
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
                self.selected = None;
                // THE WELL LIGHTS (round 173): the wells' red frames
                // ride the OLD play's picks — a swapped doc opens
                // unlit (the strip's twin: no member staged, nothing
                // selected).
                self.chrome_char_sel = None;
                self.chrome_scene_sel = None;
                self.strip_base = 0; // the palette page rides the OLD doc
                self.setting_page = 0;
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
            Err(e) => self.fail(format!("parse {}: {e}", self.path)),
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
        // an alert, never a panic (EditorModel note).
        if self.path.is_empty() {
            self.fail("cannot save: no file is open — the port's file lane rides --open");
            return;
        }
        match self.doc.try_serialize() {
            Ok(bytes) => match std::fs::write(&self.path, &bytes) {
                Ok(()) => {
                    self.status = format!(
                        "saved {} ({} bytes) · flushed {flushed} cell(s)",
                        self.path,
                        bytes.len()
                    );
                    // The close-guard baseline moves to what just hit disk.
                    self.saved_hash = Some(fingerprint(&bytes));
                }
                Err(e) => self.fail(format!("save {}: {e}", self.path)),
            },
            Err(e) => self.fail(format!("cannot save: {e}")),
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
            self.fail(e);
        } else {
            self.dirty = true;
            self.status = format!("pose {pose} — {name}");
            self.action_open = false;
        }
    }

    fn new_play(&mut self) {
        self.doc = PlayDoc::new();
        self.saved_hash = None; // a fresh play is unsaved changes (the 131 guard's domain)
        self.selected = None;
        self.chrome_char_sel = None; // the well lights ride the swap
        self.chrome_scene_sel = None;
        self.strip_base = 0; // the palette page rides the OLD doc
        self.setting_page = 0;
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
            self.fail("theater needs the repo root (open a play first)");
            return;
        };
        let play = match self.doc.try_to_play() {
            Ok(p) => std::sync::Arc::new(p),
            Err(e) => {
                self.fail(format!("cannot play: {e}"));
                return;
            }
        };
        let assets = match hwh_assets::Assets::open(&root) {
            Ok(a) => a,
            Err(e) => {
                self.fail(format!("theater: {e}"));
                return;
            }
        };
        self.status = "theater: orchestrating…".into();
        // GUI-5: paint the doc's own stage compose immediately (the
        // ticket's "paint the first composed frame" law) — the theater
        // pane is never black while the synth + schedule walk prepare.
        // ROUND 218: the placeholder carries the THEATER CHROME — the
        // view is session-static (readout 000 §1/§3: the surround is
        // 100% static across the golden frames), so entering the
        // theater shows the theater screen (strips + projector button
        // over the stage), exactly what the walk's own frames render
        // through `compose`'s chrome stage.
        let placeholder = {
            let a = self.assets.as_ref().expect("assets resolved above");
            let (stage, _) = hwh_editor::render_stage_index(&self.doc, a);
            let mut fb = hwh_host::Framebuffer::sized(hwh_host::STAGE_W, hwh_host::STAGE_H);
            fb.plane_mut().copy_from_slice(stage.plane());
            if let Some(ch) = hwh_host::TheaterChrome::load(a) {
                for (cel, &(dx, dy)) in ch.cels.iter().zip(hwh_host::CHROME_DESTS.iter()) {
                    // Opaque blit (None): the strips' own 241 fill IS the
                    // theater background — skipping 255 would punch holes.
                    hwh_host::blit::blit_indices(
                        &mut fb,
                        &cel.pixels,
                        cel.width,
                        cel.height,
                        dx,
                        dy,
                        None,
                    );
                }
                let b = &ch.projector_button;
                hwh_host::blit::blit_indices(
                    &mut fb,
                    &b.pixels,
                    b.width,
                    b.height,
                    hwh_host::PROJECTOR_BUTTON_DEST.0,
                    hwh_host::PROJECTOR_BUTTON_DEST.1,
                    None,
                );
            }
            fb.plane().to_vec()
        };
        let (t, _worker) = crate::theater::start(play, assets, root, audio, Some(placeholder));
        self.mode = Mode::Theater(Box::new(t));
        self.theater_paused = false; // a fresh walk starts running
        // THE PROJECTOR CONTROL's other state (round 219): 931 rides in
        // for the paused overlay (the frozen frames carry 932).
        self.theater_play_cel = self.assets.as_ref().and_then(|a| {
            a.im08("MAIN", hwh_host::PROJECTOR_BUTTON_CEL_PLAY)
        });
    }

    /// THE IDEA GENERATOR (round 226): the button composes a sentence
    /// from the role band's idea pool — the SELECTED member's role
    /// picks the band (no member staged → role 1's, the census's first
    /// pool); the tokens substitute from the staged cast + the scene's
    /// name + the member's mood/role/hobby. Each button cycles its own
    /// pick (deterministic — the port carries no PRNG). The golden's
    /// captured seed line rides at dialog open (`IdeaBtn`).
    fn idea_generate(&mut self, kind: usize) {
        self.ensure_assets();
        if self.idea_bands.is_empty() {
            self.status = "idea machine: the STR# bands need the asset store".into();
            return;
        }
        // THE BAND: the selected member's role id (the Char row's word,
        // else the ACTR default — the chrome_state role law).
        let member = self
            .selected
            .and_then(|s| self.doc.cast.iter().find(|m| m.slot == s));
        let role_id = member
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
                            .map(|a| i32::from(a.default_role()))
                    })
            })
            .unwrap_or(1) as u16;
        let band = self
            .idea_bands
            .iter()
            .find(|b| b.role_id == role_id)
            .or_else(|| self.idea_bands.first())
            .expect("the bands decode non-empty");
        // The SUBS: the staged cast in slot order (up to Name4), the
        // scene's own name (SCNE for the doc's row), the member's mood
        // word, the role's title forms, the hobby's forms.
        let names: Vec<&str> = self
            .doc
            .cast
            .iter()
            .take(4)
            .map(|m| m.name.as_str())
            .collect();
        let setting = self.scene_name().unwrap_or_default();
        let mood = member
            .map(|m| {
                hwh_host::editor_ui::MOODS
                    .get(m.mood.clamp(0, 19) as usize)
                    .copied()
                    .unwrap_or("happy")
            })
            .unwrap_or("happy");
        let (role_title, role_title_plural) = member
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
                            .map(|a| i32::from(a.default_role()))
                    })
            })
            .and_then(|role| {
                let rf = self.assets.as_ref()?.rf("MAIN").ok()?;
                let records = hwh_assets::tables::roles(&rf).ok()?;
                records
                    .iter()
                    .find(|r| i32::from(r.id) == role)
                    .map(|r| (r.singular.clone(), r.plural.clone()))
            })
            .unwrap_or_else(|| ("babysitter".into(), "babysitters".into()));
        let (hobby_gerund, hobby_plural) = member
            .and_then(|m| {
                self.db
                    .as_ref()
                    .and_then(|db| db.actrs.get(&m.design))
                    .map(|a| a.hobby())
            })
            .and_then(|hobby| {
                let rf = self.assets.as_ref()?.rf("MAIN").ok()?;
                let records = hwh_assets::tables::hobbies(&rf).ok()?;
                records
                    .iter()
                    .find(|r| r.id == hobby)
                    .map(|r| (r.gerund.clone(), r.plural.clone()))
            })
            .unwrap_or_else(|| ("eating junk food".into(), "junk food".into()));
        // SheHe's gender mapping is unpinned (the ACTR word decodes, the
        // even/odd reading does not) — the caller supplies "she" [VERIFY].
        let subs = hwh_assets::idea::IdeaSubs {
            names: &names,
            setting: &setting,
            mood,
            role_title: &role_title,
            role_title_plural: &role_title_plural,
            hobby_gerund: &hobby_gerund,
            hobby_plural: &hobby_plural,
            she_he: "she",
        };
        // The pool: the band's PLAIN rows filtered by the cast (the mood
        // intros + statements ride the theater speech lane).
        let rows = hwh_assets::idea::idea_rows(band, names.len());
        if rows.is_empty() {
            self.status = "idea machine: this role's pool is empty".into();
            return;
        }
        let pick = self.idea_picks[kind];
        self.idea_picks[kind] = pick + 1;
        let row = rows[pick % rows.len()];
        self.idea_text = hwh_assets::idea::compose(row, band, &subs, pick);
        self.dirty = true;
        self.status = format!(
            "idea: {} words (band role {})",
            self.idea_text.split_whitespace().count(),
            band.role_id
        );
    }

    /// The SCNE record's own name for the doc's current row (the
    /// Setting{k} substitution's source; the walk law MAIN+SCENES1/2/3,
    /// the id = the row — the round-226 read).
    fn scene_name(&self) -> Option<String> {
        let assets = self.assets.as_ref()?;
        let row = self.doc.scene_row;
        for stem in ["MAIN", "SCENES1", "SCENES2", "SCENES3"] {
            let rf = assets.rf(stem).ok()?;
            let res = rf.resources.iter().find(|r| r.type_code == "SCNE" && r.id == row)?;
            let data = rf.data_of(res)?;
            if let Ok(rec) = hwh_assets::scene::decode(&data) {
                return Some(rec.name);
            }
        }
        None
    }

    /// THE PAUSE TOGGLE (round 219, one law for both lanes): SPACE and
    /// the projector control click. THE TAPE RIDES THE FREEZE (round
    /// 209): the cpal stream PAUSES with the head (the cursor rides the
    /// stream, so the display tick freezes too; resume continues from
    /// the frozen position; with no stream to stop, the WALL stops —
    /// pause latches the elapsed span, resume re-anchors `wall` to the
    /// latch so the display tick CONTINUES from the frozen tick (no
    /// forward jump).
    fn toggle_theater_pause(&mut self) {
        self.theater_paused = !self.theater_paused;
        if let Mode::Theater(t) = &mut self.mode {
            if let Some(p) = t.playing.as_mut() {
                if let Err(e) = p.set_paused(self.theater_paused) {
                    self.fail(e); // the cpal lane
                }
            } else if self.theater_paused {
                t.pause_pos = Some(t.wall.elapsed());
            } else if let Some(elapsed) = t.pause_pos.take() {
                t.wall = std::time::Instant::now() - elapsed;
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
        self.dirty = true;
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

    // Round 216: the design grid (a port-built 4×6 egui surface with no
    // census) is retired — the staging surface is the captured name
    // popup (editor-08's well law; the CAST_NAMES dispatch arm), which
    // covers every named design 11..22 plus Narrator.

    /// THE SETTING PALETTE'S PAGE LAW (round 227): the strip's baked
    /// ↑/↓ page the browser window over the 51-row carousel (the
    /// original's palette browser). The doc row's lit frame rides
    /// page-aware: it shows only if the landed page contains the row.
    fn page_setting_palette(&mut self, d: i32) {
        let page = (self.setting_page as i32 + d).clamp(0, SETTING_PAGES as i32 - 1) as usize;
        if page == self.setting_page {
            return;
        }
        self.setting_page = page;
        // THE LIT FRAME IS PAGE-AWARE: the doc row's slot shows only on
        // its own page (a frame on a row the page doesn't hold would
        // lie about the doc's state).
        let pos = palette_setting_pos(self.doc.scene_row);
        self.chrome_scene_sel = pos
            .filter(|p| p / SETTING_PAGE_ROWS == page)
            .map(|p| p % SETTING_PAGE_ROWS);
        self.dirty = true;
        let first = palette_setting_row(page * SETTING_PAGE_ROWS).unwrap_or(35);
        self.status = format!("setting palette → rows {first}..");
    }

    /// THE CAST PALETTE'S PAGE LAW (round 227): the character strip's
    /// baked ↑/↓ page the browser window over the 22-design carousel
    /// (unconditional — the arrows function for every cast size).
    fn slide_strip_window(&mut self, d: i32) {
        let base = (self.strip_base as i32 + d).clamp(0, CHARACTER_PAGES as i32 - 1) as usize;
        if base == self.strip_base {
            return;
        }
        self.strip_base = base;
        self.chrome_char_sel = None;
        self.dirty = true;
        let first = palette_design(base * CHARACTER_PAGE_SLOTS).unwrap_or(11);
        self.status = format!("cast palette → designs {first}..");
    }

    /// THE SETTING LANE (round 175): the setting strip's slot i — the
    /// doc's row-space law (stage_backdrop_cel): the tens base of the
    /// current row + the slot. The thumb click and the [ / ] keys ride
    /// this ONE fn; the restage rewrite relinks the pane (Relink45).
    fn select_setting(&mut self, i: usize) {
        self.chrome_scene_sel = Some(i);
        // THE PALETTE CLICK (round 227): the slot selects its palette
        // row (the page's base + the slot — the browsable carousel).
        let row = palette_setting_row(self.setting_page * SETTING_PAGE_ROWS + i)
            .unwrap_or(self.doc.scene_row);
        if let Err(e) = self.doc.set_scene_row(row) {
            self.fail(e);
        } else {
            self.dirty = true;
            self.relight_script_pane();
            // THE STRIP REPORTS THE ROW (rounds 215/227): the thumb
            // click names the palette row it selected (1-based slot
            // rode the pre-palette law).
            self.status = format!("setting strip → row {row}");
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
            bar_col: Some(col),
            payload: MenuPayload::Rows,
        });
        self.dirty = true;
        self.status = format!("menu: {}", ["apple", "file", "edit", "online"][col.min(3)]);
    }

    /// The current category's sounds (the SFX list's rows; empty = no
    /// data loaded).
    fn sfx_sounds(&self) -> &[String] {
        self.sfx
            .get(self.sfx_category)
            .map_or(&[][..], |c| &c.sounds)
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

    /// THE SCREEN STRIP's clicks (round 216): `p` is a widget point in
    /// the strip rows (above the facade). An open bar popup owns its
    /// rows (MenuItem dispatch, the canvas popup's identical arm); a
    /// label column opens/toggles its menu (the round-171 law); a
    /// click beside the popup dismisses it (the Mac law).
    fn screen_strip_click(&mut self, p: egui::Pos2, rect: egui::Rect, zoom: f32) {
        let sx = ((p.x - rect.left()) / zoom).round() as i32;
        let sy = ((p.y - rect.top()) / zoom).round() as i32;
        let bar_h = hwh_host::editor_ui::MENU_BAR_H as i32;
        let cols = hwh_host::editor_ui::menu_bar_cols(self.font_sans);
        let col_of = |x: i32| -> usize {
            if x < cols[0] {
                0
            } else if x < cols[1] {
                1
            } else if x < cols[2] {
                2
            } else {
                3
            }
        };
        if let Some(m) = self.chrome_menu.as_ref().filter(|m| m.bar) {
            let h = (m.items.len() as f32 * m.pitch).ceil() as i32;
            if sy >= bar_h && sy < bar_h + h + 2 && sx >= m.x {
                let idx = ((sy - bar_h - 1) as f32 / m.pitch) as usize;
                if idx < m.items.len() {
                    self.dispatch_hit(EditorHit::MenuItem(idx), p, rect, zoom);
                }
                return;
            }
            if sy < bar_h {
                let col = col_of(sx);
                let open_px = match col {
                    0 | 1 => cols[0],
                    2 => cols[1],
                    _ => cols[2],
                };
                if m.x == open_px {
                    // THE TOGGLE (round 171): clicking the OPEN label
                    // closes its popup (Mac's click-again dismissal).
                    self.chrome_menu = None;
                    self.dirty = true;
                    return;
                }
                self.bar_popup(col);
                return;
            }
            // Beside the popup (or on a foreign bar row): dismiss.
            self.chrome_menu = None;
            self.dirty = true;
            return;
        }
        if sy < bar_h {
            self.bar_popup(col_of(sx));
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
                    }
                    Err(e) => self.fail(e),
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
                    }
                    Err(e) => self.fail(e),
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

}

impl eframe::App for EditorApp {
    fn ui(&mut self, ui: &mut egui::Ui, _frame: &mut eframe::Frame) {
        // Round 216: the OS window title is fixed ("Hollywood High",
        // main.rs) — the play file's name lives in the FACADE's title
        // bar (the golden's law), and the egui-era dirty dot is retired.
        // GUI-6 seams: the first-frame pattern for the states the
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
                bar_col: Some(1),
                payload: MenuPayload::Rows,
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
                self.fail(format!("alert probe: {id} is not an alert record"));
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
                self.fail(format!("art-panel probe: {id} is not a carrier record"));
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

        // Round 216: the Actions popup's OWN keyboard block is retired —
        // the pose list IS a `chrome_menu` now, so THE MENU KEYBOARD
        // (arrows/Enter/Esc/type-ahead) above drives it, and its
        // MenuItem dispatch rides the poses arm.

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
                // The walk SCROLLS the palette page with it (round 182's
                // law remapped to the browser: the page follows the
                // walked member's DESIGN) and LIGHTS the frame (round
                // 197 — the red frame rides the design's palette slot;
                // the wells' mirror follows `selected`).
                let pos = palette_design_pos(m.design);
                self.strip_base = pos / CHARACTER_PAGE_SLOTS;
                self.chrome_char_sel = Some(pos % CHARACTER_PAGE_SLOTS);
                self.dirty = true;
                self.status = format!("cast strip → {name} (slot {slot})");
            }
        }

        // THE PALETTE PAGE KEYS (round 182, remapped 227): ⇧← / ⇧→ page
        // the character strip's browser window over the 22-design
        // carousel — the arrows' keyboard twins (the mouse law's
        // clamp + the frame reset + the palette status). The red
        // frame resets with the page — the next pick re-lights.
        {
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
                let base = if wleft {
                    self.strip_base.saturating_sub(1)
                } else {
                    (self.strip_base + 1).min(CHARACTER_PAGES - 1)
                };
                if base != self.strip_base {
                    self.strip_base = base;
                    self.chrome_char_sel = None;
                    let first =
                        palette_design(base * CHARACTER_PAGE_SLOTS).unwrap_or(11);
                    self.status =
                        format!("cast palette → designs {first}..");
                }
            }
        }

        // Round 216: the strip's Enter lane rode the design grid, which
        // is retired — the staging surface is the name popup (the
        // NameDropdown's captured law); the strip keys stay ←/→/⇧/type-
        // ahead/Delete.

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
                    self.fail(e);
                } else {
                    self.dirty = true;
                    self.relight_script_pane();
                    // THE PALETTE FOLLOWS THE ROW (round 227): the lit
                    // slot re-derives from the landed row's palette
                    // position, and the browser page follows it (the
                    // selection stays visible — the Mac browser law).
                    if let Some(pos) = palette_setting_pos(row) {
                        self.setting_page = pos / SETTING_PAGE_ROWS;
                        self.chrome_scene_sel = Some(pos % SETTING_PAGE_ROWS);
                    }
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
                        // The palette page follows the hit (round 182's
                        // law remapped to the browser): the red frame
                        // rides the member's design's palette slot.
                        let dpos = palette_design_pos(m.design);
                        self.strip_base = dpos / CHARACTER_PAGE_SLOTS;
                        self.chrome_char_sel = Some(dpos % CHARACTER_PAGE_SLOTS);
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

        // Round 216: the egui top toolbar and the 460-px side script
        // pane are STRIPPED — the File/Edit/Online bar is the chrome's
        // screen strip (drawn below), the title edits through the Titles
        // dialog, the scene rides the setting strip, and the script
        // pane is the chrome's own Script mode (Tab flips it; ⌘V adds
        // rows — the ord45 ClipPaste45 law; the Edit menu's Clear and
        // the Delete key remove).

        // ---- center: the stage + inspector column ----------------------------
        {
            // THE BOOT LANE (round 217): the intro plays before the
            // editor — the original opens on the main activity's
            // splash + credits roll on EVERY launch (INTRO-LANE §1/§7;
            // silent — §6). Done → the editor (the doc, if `--open`
            // pre-loaded it, is already in place).
            if matches!(self.mode, Mode::Intro(_)) {
                self.ensure_assets();
                let done = match &self.mode {
                    Mode::Intro(i) => i.done() || self.assets.is_none(),
                    _ => true,
                };
                if done {
                    self.mode = Mode::Edit;
                    self.dirty = true;
                } else {
                    let tick = if let Mode::Intro(i) = &self.mode { i.tick() } else { 0 };
                    self.paint_intro(ui, tick);
                    return;
                }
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
            if matches!(self.mode, Mode::Theater(_)) {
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
                    // THE PROJECTOR CONTROL (round 219): SPACE rides the
                    // same toggle the button click drives — one law.
                    self.toggle_theater_pause();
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
                    self.fail(e);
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
                let (total, done, ready, status) =
                    (t.total_ticks, t.done, t.ready, t.status.clone());
                // Round-141 polish: when the walk finishes, the status
                // lane carries the theater's terminal line ("N frames
                // buffered") instead of the stale entry line.
                if done {
                    self.status = format!("theater: {status}");
                }
                if let Some(plane) = view {
                    let mut fb =
                        hwh_host::Framebuffer::sized(hwh_host::STAGE_W, hwh_host::STAGE_H);
                    fb.plane_mut().copy_from_slice(&plane);
                    // THE PROJECTOR CONTROL'S DRAWN STATE (round 219):
                    // the frozen frame carries 932 (the compose's
                    // always-playing law); while PAUSED the control's
                    // PLAY art (931) overlays at the same dest — the
                    // drawn state follows the control.
                    if self.theater_paused {
                        if let Some(cel) = self.theater_play_cel.as_ref() {
                            hwh_host::blit::blit_indices(
                                &mut fb,
                                &cel.pixels,
                                cel.width,
                                cel.height,
                                hwh_host::PROJECTOR_BUTTON_DEST.0,
                                hwh_host::PROJECTOR_BUTTON_DEST.1,
                                None,
                            );
                        }
                    }
                    let (rect, _zoom, response) = self.paint_screen(ui, &fb);
                    // THE THEATER'S TWO CONTROLS (rounds 218/219):
                    // THE EXIT SIGN (round 218): the pink sign in strip
                    // 961's band — the census pink bbox (581,15)–(636,63)
                    // at the strip's (0,271) dest = the frame rect
                    // (581,286)–(636,334) — is the theater screen's own
                    // leave control. A click on it returns to the editor
                    // (the same lane the Esc key drives, round 190).
                    // [INFERENCE: the golden frames show the sign but
                    // never a click on it; the leave law is the sign's
                    // label's own convention.]
                    // THE PROJECTOR CONTROL (round 219): the seg-13
                    // control object's button at its compose dest
                    // (113,427) 30×33 — a click toggles play/pause
                    // (the Space key's lane; the art follows).
                    if response.clicked() {
                        if let Some(p) = response.interact_pointer_pos() {
                            // The facade embeds the 640×455 frame at
                            // (6,24) (os9::CANVAS_X/Y, the VIS-2 law).
                            let fx = ((p.x - rect.left()) / _zoom).round() as i32
                                - crate::os9::CANVAS_X;
                            let fy = (((p.y - rect.top()) / _zoom).round() as i32
                                - self.bar_strip_rows())
                                - crate::os9::CANVAS_Y;
                            let (bx, by) = hwh_host::PROJECTOR_BUTTON_DEST;
                            if (581..=636).contains(&fx) && (286..=334).contains(&fy) {
                                self.mode = Mode::Edit;
                                self.status = "back from the theater (exit sign)".into();
                                self.dirty = true;
                            } else if (bx..bx + 30).contains(&fx) && (by..by + 33).contains(&fy)
                            {
                                self.toggle_theater_pause();
                            }
                        }
                    }
                }
                if !done || tick < total || !ready {
                    ui.ctx().request_repaint_after(std::time::Duration::from_millis(33));
                }
                return;
            }
            // The pixel-exact editor chrome: the canvas IS the editor
            // surface (hwh-host::editor_ui over the hwh-host framebuffer);
            // every click routes through editor_ui::hit_test. The model
            // calls are the same ones the egui scaffold used.
            if self.dirty || self.stage_tex.is_none() {
                self.refresh_chrome();
            }
            // THE SCREEN (round 216): the widget is the composed image —
            // the menu-bar strip rides ABOVE the facade, so every canvas
            // coordinate is the widget point minus the strip's rows.
            let bar_rows = self.bar_strip_rows();
            let (rect, zoom, response) = {
                let fb = self.chrome_plane_fb.clone().unwrap_or_default();
                self.paint_screen(ui, &fb)
            };
            // Canvas point → chrome canvas coords (the widget is zoom-scaled
            // and offset by the strip).
            let canvas_pt = |p: egui::Pos2| -> (i32, i32) {
                (
                    ((p.x - rect.left()) / zoom).round() as i32,
                    (((p.y - rect.top()) / zoom).round() as i32 - bar_rows),
                )
            };
            // The facade's top edge in widget coords (the edit zones' pen).
            let facade_top = rect.top() + bar_rows as f32 * zoom;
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
                if matches!(hit_now, Some(EditorHit::DialogSfxScrollTrough(_))) {
                    // THE SFX THUMB GRAB (round 221): the 158 law's twin
                    // over the dialog's scroller.
                    if let Some(p) = response.interact_pointer_pos() {
                        let (_, py) = canvas_pt(p);
                        let total = self.sfx_sounds().len();
                        let (_, ty, _, th) =
                            hwh_host::editor_ui::sfx_thumb_rect(total, self.sfx_scroll);
                        if py >= ty && py < ty + th as i32 {
                            self.sfx_thumb_grab = Some(py - ty);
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
                } else if let Some(off) = self.sfx_thumb_grab {
                    // THE SFX THUMB DRAG (round 221): the same inverse —
                    // the drag drives the list window.
                    if let Some(p) = response.interact_pointer_pos() {
                        let (_, py) = canvas_pt(p);
                        let total = self.sfx_sounds().len();
                        let top = hwh_host::editor_ui::sfx_thumb_top_to_scroll(py - off, total);
                        if top != self.sfx_scroll {
                            self.sfx_scroll = top;
                            self.dirty = true;
                        }
                    }
                } else if let (Some(slot), Some((gx, gy))) = (self.selected, self.grab) {
                    if let Some(p) = response.interact_pointer_pos() {
                        let (sx, sy) = theater_pt(p);
                        if let Err(e) =
                            self.doc.move_member(slot, (sx - gx).round() as i16, (sy - gy).round() as i16)
                        {
                            self.fail(e);
                        } else {
                            self.dirty = true;
                        }
                    }
                }
            }
            if response.clicked() {
                if let Some(p) = response.interact_pointer_pos() {
                    let sx = ((p.x - rect.left()) / zoom).round() as i32;
                    let raw_y = ((p.y - rect.top()) / zoom).round() as i32;
                    // THE CLOSE BOX (round 217): the facade's captured
                    // widget at (635..646, 4..15) closes the document
                    // window in the original — the port rides the same
                    // lane the File popup's Close row does (the 131
                    // guard). [INFERENCE: the widget art is static in
                    // every captured session; the box's press state is
                    // unrendered — the click law is the Mac close-box
                    // convention.]
                    let fy = raw_y - bar_rows;
                    if (crate::os9::BOX_Y..=(crate::os9::BOX_Y + 11)).contains(&fy)
                        && (crate::os9::BOX_X..=(crate::os9::BOX_X + 11)).contains(&sx)
                    {
                        self.close_play();
                    } else if raw_y < bar_rows {
                        // THE SCREEN STRIP (round 216): rows above the
                        // facade are the menu bar's — its labels open
                        // the popups, an open popup's rows dispatch.
                        // Round 195's EditorHit lane (the in-canvas
                        // fold) is retired with it.
                        self.screen_strip_click(p, rect, zoom);
                    } else if let Some(hit) = hit_now.clone() {
                        self.dispatch_hit(hit, p, rect, zoom);
                    } else if self.chrome_menu.as_ref().is_some_and(|m| m.bar) {
                        // A click beside an open bar popup dismisses it
                        // (the Mac menu law; the canvas never hosts it).
                        self.chrome_menu = None;
                        self.dirty = true;
                    }
                }
            }
            if response.drag_stopped() {
                // THE SIZE-BOX RELEASE: the thumb keeps the top it rode to.
                self.thumb_grab = None;
                self.sfx_thumb_grab = None;
            }

            // The invisible interaction zones: an egui TextEdit floats over
            // the Titles dialog's text area (the chrome renders the field
            // AND the text it commits; the zone is fully transparent —
            // frame off, ink transparent — so the chrome's own Times-14
            // render is the only visible text; commit = DialogOk through
            // set_title). Round 216: the zones ride the facade's top edge
            // (the strip rows sit above it).
            if self.chrome_dialog == ChromeDialog::Titles {
                let area = egui::Rect::from_min_size(
                    egui::pos2(rect.left() + 67.0 * zoom, facade_top + 96.0 * zoom),
                    egui::vec2(189.0 * zoom, 57.0 * zoom),
                );
                egui::Area::new(egui::Id::unique("title-edit-zone"))
                    .fixed_pos(area.left_top())
                    .show(ui.ctx(), |ui| {
                        mac_selection(ui);
                        ui.set_max_size(area.size());
                        ui.add_sized(
                            area.size(),
                            egui::TextEdit::multiline(&mut self.title_edit)
                                .id_salt("title-edit")
                                .frame(egui::Frame::NONE)
                                .text_color(Color32::TRANSPARENT),
                        );
                    });
            }
            // GUI-8: the 202 name prompt's invisible zone — the chrome
            // renders the kind-18 edit well; egui owns the typing over
            // it (the Titles edit-zone pattern); commit = DialogOk.
            if self.chrome_dialog == ChromeDialog::NamePrompt {
                let area = egui::Rect::from_min_size(
                    egui::pos2(rect.left() + 244.0 * zoom, facade_top + 166.0 * zoom),
                    egui::vec2(157.0 * zoom, 141.0 * zoom),
                );
                egui::Area::new(egui::Id::unique("name-prompt-zone"))
                    .fixed_pos(area.left_top())
                    .show(ui.ctx(), |ui| {
                        mac_selection(ui);
                        ui.set_max_size(area.size());
                        ui.add_sized(
                            area.size(),
                            egui::TextEdit::singleline(&mut self.name_prompt_edit)
                                .id_salt("name-prompt-edit")
                                .frame(egui::Frame::NONE)
                                .text_color(Color32::TRANSPARENT),
                        );
                    });
            }
            // THE PRONOUNCE FIELD'S ZONE (round 222): the third typed
            // field — the kind-18 well at PRON_INPUT; the chrome draws
            // the committed bytes (`pron_edit`), the zone owns the
            // typing invisibly (the mac_selection band). The dictionary
            // behavior behind OK/Change All stays the P3 lane.
            if self.chrome_dialog == ChromeDialog::Pronounce {
                let (ix, iy, iw, ih) = hwh_host::editor_ui::PRON_INPUT;
                let area = egui::Rect::from_min_size(
                    egui::pos2(
                        rect.left() + (ix + 4) as f32 * zoom,
                        facade_top + (iy + 4) as f32 * zoom,
                    ),
                    egui::vec2((iw - 8) as f32 * zoom, (ih - 8) as f32 * zoom),
                );
                egui::Area::new(egui::Id::unique("pron-edit-zone"))
                    .fixed_pos(area.left_top())
                    .show(ui.ctx(), |ui| {
                        mac_selection(ui);
                        ui.set_max_size(area.size());
                        ui.add_sized(
                            area.size(),
                            egui::TextEdit::singleline(&mut self.pron_edit)
                                .id_salt("pron-edit")
                                .frame(egui::Frame::NONE)
                                .text_color(Color32::TRANSPARENT),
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
                                facade_top + by as f32 * zoom,
                            ),
                            egui::vec2((right - bx) as f32 * zoom, bh.max(17) as f32 * zoom),
                        );
                        let want_focus = self.script_focus;
                        let mut buf = std::mem::take(&mut self.script_edit);
                        let mut changed = false;
                        egui::Area::new(egui::Id::unique("script-edit-zone"))
                            .fixed_pos(area.left_top())
                            .show(ui.ctx(), |ui| {
                                mac_selection(ui);
                                ui.set_max_size(area.size());
                                // Round 216: the zone is FULLY transparent
                                // (frame off, ink transparent) — the pane's
                                // chrome renders every committed byte in its
                                // own Times-14 face (the commit below runs
                                // per keystroke, so the display IS live);
                                // the zone only owns the cursor/selection
                                // state, invisibly.
                                let r = ui.add_sized(
                                    area.size(),
                                    egui::TextEdit::multiline(&mut buf)
                                        .id_salt("script-edit")
                                        .frame(egui::Frame::NONE)
                                        .text_color(Color32::TRANSPARENT),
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
                                    }
                                    Err(e) => self.fail(e),
                                }
                            }
                        }
                    }
                }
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
        // Round 216: BAR menus are excluded — they render in the screen
        // strip (paint_screen), never in the canvas plane.
        let menu = self
            .chrome_menu
            .as_ref()
            .filter(|m| !m.bar)
            .map(|m| MenuState {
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
            selected_sound: self.sfx_selected,
            sfx_scroll: self.sfx_scroll,
            sfx: &self.sfx,
            sfx_category: self.sfx_category,
            title_text: self.title_edit.as_str(),
            title_duration: self.titles_duration,
            pron_text: self.pron_edit.as_str(),
            pron_change_all: false,
            idea_text: self.idea_text.as_str(),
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
            EditorHit::TheaterOval | EditorHit::PlayBtn => {
                // Round 216: the original's Theater oval and Play button
                // enter the THEATER (the movie plays, audio and all) —
                // the frozen-frame preview lane they used to arm is
                // retired with the egui furniture.
                self.run_theater(true);
            }
            EditorHit::SfxBtn => {
                self.chrome_dialog = ChromeDialog::SoundEffects;
                // The list opens at the head (the golden's scroll-0 state).
                self.sfx_scroll = 0;
                self.sfx_thumb_grab = None;
                self.dirty = true;
            }
            EditorHit::IdeaBtn => {
                self.chrome_dialog = ChromeDialog::IdeaMachine;
                // THE GOLDEN'S SEED (editor-07's captured well state):
                // the dialog opens with the prompt line; the buttons
                // replace it with the composed corpus sentences.
                self.idea_text = "Suddenly, a story begins!".into();
                self.idea_picks = [0; 3];
                self.dirty = true;
            }
            EditorHit::TitleBtn => {
                self.title_edit = self.doc.title.clone();
                self.chrome_dialog = ChromeDialog::Titles;
                self.dirty = true;
            }
            EditorHit::PronBtn => {
                self.chrome_dialog = ChromeDialog::Pronounce;
                self.pron_edit.clear(); // the field opens empty (no persisted dictionary lane)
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
                    bar_col: None,
                    payload: MenuPayload::Rows,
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
                    bar_col: None,
                    payload: MenuPayload::Rows,
                });
                self.dirty = true;
            }
            EditorHit::MenuItem(i) => {
                let which = self.chrome_menu.take();
                self.dirty = true;
                let Some(m) = which else { return };
                let items = m.items;
                // THE PAYLOAD (round 223's enum): what the row select
                // does — the pose list applies the stance, the duration
                // rows set the picked duration, the category rows switch
                // the SFX list; Rows falls through to the length ladders.
                match &m.payload {
                    MenuPayload::Poses { rows, target } => {
                        if let Some(&(pose, ref name)) = rows.get(i) {
                            let (slot, mood, facing) = *target;
                            self.apply_pose(slot, mood, facing, pose, name);
                        }
                        return;
                    }
                    MenuPayload::Durations => {
                        // The well's chrome display rides `titles_duration`;
                        // the op-17 token write stays [VERIFY] — no doc
                        // writer.
                        self.titles_duration =
                            i.min(hwh_host::editor_ui::TITLE_DURATIONS.len() - 1);
                        self.status = format!(
                            "titles: {}",
                            hwh_host::editor_ui::TITLE_DURATIONS[self.titles_duration]
                        );
                        return;
                    }
                    MenuPayload::Categories => {
                        // THE CATEGORY SWITCH (round 223): the list is the
                        // new category's sounds, at its head, unselected.
                        self.sfx_category = i.min(self.sfx.len().saturating_sub(1));
                        self.sfx_scroll = 0;
                        self.sfx_selected = None;
                        self.dirty = true;
                        return;
                    }
                    MenuPayload::Rows => {}
                }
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
                                self.fail(e);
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
                            self.fail(e);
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
                            self.fail(e);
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
                // THE ACTIONS PICKER (round 216 re-home): the design's
                // pose list IS a chrome popup now — the SAME surface the
                // mood/voice wells draw (the popup law), riding the
                // generic menu keyboard. The well's pressed cel rides
                // `action_open` while the list is up.
                if self.action_open {
                    self.action_open = false;
                    self.chrome_menu = None;
                } else {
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
                                        db.poses
                                            .get(&(design, p as u16))
                                            .map(|r| (p, r.name.clone()))
                                    })
                                    .collect()
                            })
                            .unwrap_or_default();
                        if rows.is_empty() {
                            self.status = "actions: this design ships no POSE rows".into();
                        } else {
                            // System 7 popups open lit on the member's own
                            // pose row (the mood menu's law).
                            let checked = self
                                .doc
                                .cast
                                .iter()
                                .find(|m| m.slot == slot)
                                .and_then(|m| rows.iter().position(|(p, _)| *p == m.pose));
                            self.action_open = true;
                            self.chrome_menu = Some(ChromeMenu {
                                items: rows.iter().map(|(_, n)| n.clone()).collect(),
                                keys: None,
                                checked,
                                x: 560,
                                y: 310,
                                pitch: hwh_host::editor_ui::CHAR_MENU_PITCH,
                                sel: checked,
                                bar: false,
                                bar_col: None,
                                payload: MenuPayload::Poses {
                                    rows,
                                    target: (slot, mood, facing),
                                },
                            });
                        }
                    } else {
                        self.status = "actions: stage a character first".into();
                    }
                }
                self.dirty = true;
            }
            EditorHit::SettingThumb(i) => self.select_setting(i),
            EditorHit::SettingStripUp => self.page_setting_palette(-1),
            EditorHit::SettingStripDown => self.page_setting_palette(1),
            EditorHit::CharacterStripUp => self.slide_strip_window(-1),
            EditorHit::CharacterStripDown => self.slide_strip_window(1),
            EditorHit::CharacterThumb(i) => {
                // THE PALETTE CLICK (round 227): the slot's design — a
                // staged member with that design SELECTS (the round-187
                // law's remap); an unstaged design STAGES (the CastBtn
                // path — the original's casting click).
                let Some(design) =
                    palette_design(self.strip_base * CHARACTER_PAGE_SLOTS + i)
                else {
                    return;
                };
                if let Some(m) = self.doc.cast.iter().find(|m| m.design == design) {
                    self.selected = Some(m.slot);
                    self.chrome_char_sel = Some(i);
                    self.status = format!("cast strip → {} (slot {})", m.name, m.slot);
                    self.dirty = true;
                } else {
                    let picked = self.db.as_ref().and_then(|db| db.actrs.get(&design)).map(
                        |a| {
                            (
                                a.name.clone(),
                                u8::try_from(a.voice()).unwrap_or(0),
                            )
                        },
                    );
                    match picked {
                        Some((name, voice)) => {
                            self.add_cast_member(design, &name, voice);
                            self.chrome_char_sel = Some(i);
                        }
                        None => {
                            self.status =
                                format!("cast: design {design} has no ACTR row");
                        }
                    }
                }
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
                            "the pane edits existing lines — add rows with \u{2318}V paste (ClipPaste45)"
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
            EditorHit::DialogIdeaStory | EditorHit::DialogIdeaTwist | EditorHit::DialogIdeaDialogue => {
                // THE IDEA GENERATOR (round 226): the button composes a
                // sentence from the SELECTED member's role band (the
                // per-role STR# pool), the tokens substituted from the
                // staged cast + the scene's name + the member's mood/
                // role/hobby. Each button cycles its own pick (the
                // deterministic law — no PRNG in the port). The
                // button→table mapping rides [VERIFY]: the corpus pins
                // the pools, not which button draws which stride.
                self.idea_generate(match hit {
                    EditorHit::DialogIdeaStory => 0,
                    EditorHit::DialogIdeaTwist => 1,
                    _ => 2,
                });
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
                        bar_col: None,
                        payload: MenuPayload::Rows,
                    });
                }
                self.dirty = true;
            }
            EditorHit::DialogSfxCategory => {
                // THE CATEGORY POPUP (round 223): the decoded categories
                // (sndF 0..13's names, table order) at the well; System 7
                // popups open lit on the current category.
                if self.sfx.is_empty() {
                    self.status = "sfx: the category tables need the asset store".into();
                } else {
                    self.chrome_menu = Some(ChromeMenu {
                        items: self.sfx.iter().map(|c| c.name.clone()).collect(),
                        keys: None,
                        checked: Some(self.sfx_category.min(self.sfx.len() - 1)),
                        x: hwh_host::editor_ui::SFX_CATEGORY_DROPDOWN.0,
                        y: hwh_host::editor_ui::SFX_CATEGORY_DROPDOWN.1
                            + hwh_host::editor_ui::SFX_CATEGORY_DROPDOWN.3 as i32,
                        pitch: hwh_host::editor_ui::CHAR_MENU_PITCH,
                        sel: Some(self.sfx_category.min(self.sfx.len() - 1)),
                        bar: false,
                        bar_col: None,
                        payload: MenuPayload::Categories,
                    });
                }
                self.dirty = true;
            }
            EditorHit::DialogTitlesDuration => {
                // BLTd 208's kind-26 menu (the round-107 audit): the five
                // authored rows at the well; System 7 popups open lit on
                // the current value (the mood menu's law).
                self.chrome_menu = Some(ChromeMenu {
                    items: hwh_host::editor_ui::TITLE_DURATIONS
                        .iter()
                        .map(|s| s.to_string())
                        .collect(),
                    keys: None,
                    checked: Some(self.titles_duration),
                    x: hwh_host::editor_ui::TITLES_SECONDS_DROPDOWN.0,
                    y: hwh_host::editor_ui::TITLES_SECONDS_DROPDOWN.1
                        + hwh_host::editor_ui::TITLES_SECONDS_DROPDOWN.3 as i32,
                    pitch: hwh_host::editor_ui::CHAR_MENU_PITCH,
                    sel: Some(self.titles_duration),
                    bar: false,
                    bar_col: None,
                    payload: MenuPayload::Durations,
                });
                self.dirty = true;
            }
            EditorHit::DialogSfxRow(i) => {
                // The clicked row selects (the draw highlights it — the
                // editor-04 golden's row-3 state); the absolute row
                // indexes the CURRENT category's sounds.
                let last = self.sfx_sounds().len().saturating_sub(1);
                self.sfx_selected = Some(i.min(last));
                self.dirty = true;
            }
            EditorHit::DialogSfxScrollUp => {
                self.sfx_scroll = self.sfx_scroll.saturating_sub(1);
                self.dirty = true;
            }
            EditorHit::DialogSfxScrollDown => {
                let max = self
                    .sfx_sounds()
                    .len()
                    .saturating_sub(hwh_host::editor_ui::SFX_LIST_FIT);
                self.sfx_scroll = (self.sfx_scroll + 1).min(max);
                self.dirty = true;
            }
            EditorHit::DialogSfxScrollTrough(cy) => {
                // Page toward the click outside the thumb (the script
                // pane's law); ON the thumb = the drag grabs it (the
                // size-box law, round 158's twin).
                let total = self.sfx_sounds().len();
                let (_, ty, _, th) =
                    hwh_host::editor_ui::sfx_thumb_rect(total, self.sfx_scroll);
                if cy >= ty && cy < ty + th as i32 {
                    self.sfx_thumb_grab = Some(cy - ty);
                } else {
                    let page = hwh_host::editor_ui::SFX_LIST_FIT;
                    let max = total.saturating_sub(hwh_host::editor_ui::SFX_LIST_FIT);
                    self.sfx_scroll = if cy < ty {
                        self.sfx_scroll.saturating_sub(page)
                    } else {
                        (self.sfx_scroll + page).min(max)
                    };
                }
                self.dirty = true;
            }
            EditorHit::DialogOk => {
                if self.chrome_dialog == ChromeDialog::Titles {
                    let text = self.title_edit.clone();
                    if let Err(e) = self.doc.set_title(&text) {
                        self.fail(e);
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
        }
        let _ = (p, rect, zoom);
    }

    /// Refresh the chrome canvas: the theater compose + the editor UI
    /// over it, into the raw plane `paint_screen` presents.
    fn refresh_chrome(&mut self) {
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
            // THE PALETTE PAGES (round 227): both strips are palette
            // browsers — the setting thumbs are the carousel rows at
            // `setting_page` (page 0 = the golden's 35..40), the
            // character thumbs the designs at `strip_base` (page 0 =
            // the golden's 11..17). Doc-independent — the constant
            // palette page law (GUI-2/3); the rebuild is stamped on the
            // PAGES alone.
            let stamp = format!("S{}|C{}", self.setting_page, self.strip_base);
            if self.strip_stamp != stamp {
                self.strip_stamp = stamp;
                self.char_thumbs.clear();
                self.scene_thumbs.clear();
            }
            if self.scene_thumbs.is_empty() {
                for k in 0..SETTING_PAGE_ROWS {
                    let pos = self.setting_page * SETTING_PAGE_ROWS + k;
                    self.scene_thumbs.push(
                        palette_setting_row(pos).and_then(|row| resolver.scene_thumb(row)),
                    );
                }
            }
            if self.char_thumbs.is_empty() {
                for k in 0..CHARACTER_PAGE_SLOTS {
                    let pos = self.strip_base * CHARACTER_PAGE_SLOTS + k;
                    self.char_thumbs.push(
                        palette_design(pos).and_then(|d| resolver.portrait_cel(d)),
                    );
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
        // Round 216: the chrome plane is stored RAW (the index plane) —
        // the SCREEN composition (the bar strip + the facade + the bar
        // popup) happens in `paint_screen`, the one surface the window
        // shows.
        self.chrome_plane_fb = Some(fb);
        self.dirty = false;
    }
}

impl EditorApp {
    /// THE BOOT LANE's paint (round 217): the intro plane fullscreen —
    /// the activity draws on the whole screen, no window chrome —
    /// composed per tick (the splash, then the credits roll) and
    /// repainting at the 30 Hz law. A missing cel is the honest miss.
    fn paint_intro(&mut self, ui: &mut egui::Ui, tick: u32) {
        self.ensure_assets();
        let rgba = {
            let Some(assets) = self.assets.as_ref() else { return };
            let Mode::Intro(intro) = &mut self.mode else { return };
            intro.compose(assets, tick);
            let palette = hwh_host::Palette::from_realized(assets.realized());
            let entries = palette.entries();
            intro
                .fb
                .plane()
                .iter()
                .flat_map(|&idx| {
                    let c = &entries[idx as usize];
                    [c.r, c.g, c.b, 255]
                })
                .collect::<Vec<u8>>()
        };
        let image = ColorImage::from_rgba_unmultiplied(
            [usize::from(crate::intro::INTRO_W), usize::from(crate::intro::INTRO_H)],
            &rgba,
        );
        match self.stage_tex.as_mut() {
            Some(tex) => tex.set(image, TextureOptions::default()),
            None => {
                self.stage_tex =
                    Some(ui.ctx().load_texture("intro", image, TextureOptions::default()));
            }
        }
        // Fullscreen at golden zoom (fit inside the viewport, centered).
        let zoom = fit_zoom(ui, f32::from(crate::intro::INTRO_H));
        let size = egui::vec2(
            f32::from(crate::intro::INTRO_W) * zoom,
            f32::from(crate::intro::INTRO_H) * zoom,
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
        ui.ctx()
            .request_repaint_after(std::time::Duration::from_millis(33));
    }

    /// THE SCREEN COMPOSITION (round 216): one opaque image = the app's
    /// menu-bar strip (the chrome's MBAR 128 law, always up — the
    /// original's screen bar is visible whenever the app is frontmost)
    /// with the OS9 window facade (VIS-4) around the mode plane (the
    /// editor chrome canvas, or the theater stage). A bar popup
    /// (File/Edit/Online) renders INTO the strip below the bar rows —
    /// the screen-bar drop, over the facade's top edge exactly as the
    /// original's popup hangs over its document window. Returns the
    /// widget rect + zoom for the interaction map.
    fn paint_screen(
        &mut self,
        ui: &mut egui::Ui,
        fb: &hwh_host::Framebuffer,
    ) -> (egui::Rect, f32, egui::Response) {
        // The widget first: the composed screen at golden zoom (the
        // early-return paths still hand back a live interaction rect).
        let bar_rows = self.bar_strip_rows();
        let total_h = crate::os9::FACADE_H as f32 + bar_rows as f32;
        let zoom = fit_zoom(ui, total_h);
        let size = egui::vec2(crate::os9::FACADE_W as f32 * zoom, total_h * zoom);
        let (rect, response) = ui.allocate_exact_size(size, egui::Sense::click_and_drag());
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
        let Some(assets) = self.assets.as_ref() else {
            return (rect, zoom, response);
        };
        let Some(chrome) = self.editor_ui.as_ref() else {
            return (rect, zoom, response);
        };
        let image = compose_screen(
            chrome,
            assets,
            fb,
            self.chrome_menu.as_ref().filter(|m| m.bar),
            self.font_sans,
            title_w,
        );
        match self.stage_tex.as_mut() {
            Some(tex) => tex.set(image, TextureOptions::default()),
            None => {
                self.stage_tex =
                    Some(ui.ctx().load_texture("screen", image, TextureOptions::default()));
            }
        }
        // 5. The paint + the title ink (the widget was allocated at the
        //    head; the strip rows ride ABOVE the facade's title bar).
        if let Some(tex) = &self.stage_tex {
            ui.painter().image(
                tex.id(),
                rect,
                egui::Rect::from_min_max(egui::pos2(0.0, 0.0), egui::pos2(1.0, 1.0)),
                Color32::WHITE,
            );
        }
        // The facade's title ink rides ABOVE the strip rows.
        ui.painter().text(
            egui::pos2(
                rect.left() + crate::os9::TITLE_CENTER_X * zoom,
                rect.top() + (bar_rows as f32 + crate::os9::TITLE_CENTER_Y) * zoom,
            ),
            egui::Align2::CENTER_CENTER,
            title,
            egui::FontId::proportional(crate::os9::TITLE_FONT_SIZE * zoom),
            Color32::BLACK,
        );
        (rect, zoom, response)
    }

    /// The strip's occupied rows this frame: the bar, plus an open bar
    /// popup's height (the same law `draw_popup_menu` renders by).
    fn bar_strip_rows(&self) -> i32 {
        hwh_host::editor_ui::MENU_BAR_H as i32
            + self
                .chrome_menu
                .as_ref()
                .filter(|m| m.bar)
                .map_or(0, |m| (m.items.len() as f32 * m.pitch).ceil() as i32 + 2)
    }
}


/// THE SELECTION BAND (round 220): the invisible edit zones own the
/// typing; the chrome paints the text. egui's theme-blue selection would
/// bleed over the chrome's Times-14 — the zones style their selection as
/// a neutral translucent band instead (a highlight the eye reads as the
/// Mac's). [INFERENCE: System 7's highlight color is uncaptured; the
/// neutral band is the port's choice.]
fn mac_selection(ui: &mut egui::Ui) {
    let vs = ui.visuals_mut();
    vs.selection.bg_fill = Color32::from_black_alpha(70);
    vs.selection.stroke = egui::Stroke::NONE;
}

/// Fit zoom for the composed screen (the strip + the facade) inside the
/// available rect; the shell opens sized to it, so the golden zoom is 1.0.
fn fit_zoom(ui: &egui::Ui, total_h: f32) -> f32 {
    let avail = ui.available_size();
    ((avail.x / crate::os9::FACADE_W as f32).min(avail.y / total_h)).clamp(0.5, 2.5)
}

/// THE SCREEN COMPOSITION (round 216, the shared law of `paint_screen`
/// and `--screen-probe`): the mode plane → the OS9 facade (VIS-4), then
/// the menu-bar strip drawn OVER the facade's top edge — the bar rows
/// from the chrome's MBAR 128 law, an open bar popup below them (the
/// screen-bar drop), the bar gray for the uncovered sliver right of the
/// 640-wide bar in this 653-wide screen slice. `title_w` is the title
/// ink width in 1× px (the stripe clearing's input).
fn compose_screen(
    chrome: &EditorUi,
    assets: &Assets,
    fb: &Framebuffer,
    bar_menu: Option<&ChromeMenu>,
    sans: &hwh_assets::GlyphAtlas,
    title_w: f32,
) -> ColorImage {
    // 1. The mode plane → RGBA.
    let palette = hwh_host::Palette::from_realized(assets.realized());
    let entries = palette.entries();
    let plane_rgba: Vec<u8> = fb
        .plane()
        .iter()
        .flat_map(|&idx| {
            let c = &entries[idx as usize];
            [c.r, c.g, c.b, 255]
        })
        .collect();
    let plane = ColorImage::from_rgba_unmultiplied(
        [fb.width() as usize, fb.height() as usize],
        &plane_rgba,
    );
    // 2. The facade around the plane (the VIS-4 law).
    let facade = crate::os9::facade(&plane, title_w);
    // 3. The menu-bar strip: the bar (plus the open popup below it) into
    //    a sentinel-cleared framebuffer. THE SENTINEL DODGES THE INK SET:
    //    the chrome's black resolves to slot 255 in this palette (the
    //    Im08 transparent slot), so a naive 255 sentinel would punch the
    //    label glyphs transparent. Any slot outside the bar/popup draws'
    //    ink set is unrepresentable in the strip and safe to test.
    let bar_rows = hwh_host::editor_ui::MENU_BAR_H as i32
        + bar_menu.map_or(0, |m| {
            (m.items.len() as f32 * m.pitch).ceil() as i32 + 2
        });
    let reserved = [
        chrome.red,
        chrome.yellow,
        chrome.blue,
        chrome.lavender,
        chrome.gray_shadow,
        chrome.menu_bg,
        chrome.black,
        chrome.white,
        chrome.menu_hl,
    ];
    let sentinel = (0..=255u8)
        .find(|s| !reserved.contains(s))
        .expect("256 slots minus a 9-slot ink set always leaves a sentinel");
    let mut strip = Framebuffer::sized(
        hwh_host::editor_ui::EDITOR_W,
        bar_rows as u16,
    );
    strip.plane_mut().fill(sentinel);
    chrome
        .draw_menu_bar(&mut strip, sans, bar_menu.and_then(|m| m.bar_col));
    if let Some(m) = bar_menu {
        let menu = MenuState {
            items: m.items.iter().map(|s| s.as_str()).collect(),
            keys: m
                .keys
                .as_ref()
                .map(|k| k.iter().map(|s| s.as_str()).collect()),
            checked: m.checked,
            highlighted: m.sel,
            x: m.x,
            y: hwh_host::editor_ui::MENU_BAR_H as i32,
            pitch: m.pitch,
        };
        chrome.draw_popup_menu(&mut strip, &menu, sans);
    }
    let strip_rgba: Vec<u8> = strip
        .plane()
        .iter()
        .flat_map(|&idx| {
            if idx == sentinel {
                [0, 0, 0, 0]
            } else {
                let c = &entries[idx as usize];
                [c.r, c.g, c.b, 255]
            }
        })
        .collect();
    // 4. The compose: the strip rows over the facade's top edge, the
    //    facade below.
    let (bg_r, bg_g, bg_b) = hwh_host::editor_ui::MENU_BG_RGB;
    let fw = facade.width();
    let fh = facade.height();
    let total_h = fh + bar_rows as usize;
    let strip_w = hwh_host::editor_ui::EDITOR_W as usize;
    let mut out = vec![Color32::from_rgb(bg_r, bg_g, bg_b); fw * total_h];
    for y in 0..total_h {
        for x in 0..fw {
            let o = y * fw + x;
            if y < bar_rows as usize {
                if x < strip_w {
                    let s = y * strip_w + x;
                    if strip_rgba[s * 4 + 3] != 0 {
                        out[o] = Color32::from_rgb(
                            strip_rgba[s * 4],
                            strip_rgba[s * 4 + 1],
                            strip_rgba[s * 4 + 2],
                        );
                    }
                }
            } else {
                out[o] = facade.pixels[(y - bar_rows as usize) * fw + x];
            }
        }
    }
    ColorImage {
        size: [fw, total_h],
        source_size: egui::Vec2::new(fw as f32, total_h as f32),
        pixels: out,
    }
}

/// The probe's chrome handle (`--screen-probe`): the EditorUi the
/// composition needs.
pub struct ScreenChrome {
    pub ui: EditorUi,
    pub sans: &'static hwh_assets::GlyphAtlas,
}

pub fn chrome_for_probe(assets: &Assets) -> Result<ScreenChrome, String> {
    Ok(ScreenChrome {
        ui: EditorUi::new(assets)?,
        sans: hwh_assets::faces::Face::Helv.atlas(),
    })
}

/// The probe's screen: the empty Setup surface + the File popup open
/// (the GUI-6 seam's rows) through [`compose_screen`]. Returns P6 RGB
/// bytes + dims.
pub fn compose_screen_probe(chrome: &ScreenChrome, assets: &Assets) -> (Vec<u8>, u32, u32) {
    let _plane = Framebuffer::new(); // index 0 = the canvas fill
    let stage = Framebuffer::new();
    let serif = hwh_assets::faces::Face::Times.atlas();
    let mini = hwh_assets::faces::Face::Mini.atlas();
    let st = EditorState::default();
    let mut fb = Framebuffer::new();
    chrome
        .ui
        .draw(&mut fb, &stage, &st, chrome.sans, serif, mini);
    let items: Vec<String> = hwh_host::editor_ui::FILE_MENU_ITEMS
        .iter()
        .map(|(t, _, _)| t.to_string())
        .collect();
    let keys: Vec<String> = hwh_host::editor_ui::FILE_MENU_ITEMS
        .iter()
        .map(|(_, k, _)| k.to_string())
        .collect();
    let menu = ChromeMenu {
        items,
        keys: Some(keys),
        checked: None,
        x: 26,
        y: hwh_host::editor_ui::MENU_BAR_H as i32,
        pitch: hwh_host::editor_ui::CHAR_MENU_PITCH,
        sel: None,
        bar: true,
        bar_col: Some(1),
        payload: MenuPayload::Rows,
    };
    let image = compose_screen(
        &chrome.ui,
        assets,
        &fb,
        Some(&menu),
        chrome.sans,
        crate::os9::GOLDEN_TITLE_WIDTH,
    );
    let rgb: Vec<u8> = image
        .pixels
        .iter()
        .flat_map(|c| [c.r(), c.g(), c.b()])
        .collect();
    let w = image.width() as u32;
    let h = image.height() as u32;
    (rgb, w, h)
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

    /// THE PALETTE PAGE LAWS (round 227): the arrows page the browser
    /// windows with the clamps at both ends, the character page resets
    /// the lit frame, and the setting page keeps the lit frame ONLY
    /// when the landed page holds the doc's row (the page-aware law).
    #[test]
    fn the_palette_pages_law() {
            let mut app = EditorApp::new();
            assert_eq!(app.setting_page, 0);
            assert_eq!(app.strip_base, 0);

            // THE SETTING PAGE: +1 pages, the ends clamp, and the lit slot
            // rides page-aware — the fresh doc's row 0 is OFF-carousel (the
            // palette starts at row 11), so the lit is None on every page
            // (the honest state: nothing selected).
            app.page_setting_palette(1);
            assert_eq!(app.setting_page, 1);
            assert_eq!(
                palette_setting_pos(app.doc.scene_row),
                None,
                "the fresh row 0 rides no carousel position"
            );
            assert_eq!(app.chrome_scene_sel, None, "the lit rides page-aware");

            // THE END CLAMPS: paging to the last page and past it pins.
            app.setting_page = SETTING_PAGES - 1;
            app.page_setting_palette(1);
            assert_eq!(app.setting_page, SETTING_PAGES - 1, "the end clamps");
            app.page_setting_palette(-1);
            assert_eq!(app.setting_page, SETTING_PAGES - 2);

            // THE CHARACTER PAGE: +1 pages unconditionally (the 227 law —
            // no cast-size gate), the lit frame resets with the page, and
            // the ends clamp.
            app.slide_strip_window(1);
            assert_eq!(app.strip_base, 1);
            assert_eq!(app.chrome_char_sel, None, "the frame resets with the page");
            app.strip_base = CHARACTER_PAGES - 1;
            app.slide_strip_window(1);
            assert_eq!(app.strip_base, CHARACTER_PAGES - 1, "the end clamps");
            app.slide_strip_window(-1);
            assert_eq!(app.strip_base, CHARACTER_PAGES - 2);

            // THE CAROUSELS: the row/design round-trips over the full
            // universe (every pos maps back to its row/design).
            for p in 0..SETTING_PALETTE_LEN {
                let row = palette_setting_row(p).expect("every pos in the len maps");
                assert_eq!(palette_setting_pos(row), Some(p), "the row round-trips at {p}");
            }
            for p in 0..CHARACTER_PALETTE_LEN {
                let d = palette_design(p).expect("every pos in the len maps");
                assert_eq!(palette_design_pos(d), p, "the design round-trips at {p}");
            }
        }

    /// The golden law (WINDOW-GEOM): the editor document window is
    /// 652×488 — border rect (314,142)–(965,629) in wake3.png, byte-
    /// identical in step_setting.png, the theater facade's chrome class —
    /// with a 640-wide content area holding the chrome plane 1:1.
    #[test]
    fn golden_editor_window_is_652x488_with_640_content() {
        assert_eq!((652, 488), (965 - 314 + 1, 629 - 142 + 1));
        // the port chrome plane is the golden content width
        assert_eq!(640, i32::from(hwh_host::STAGE_W));
        // and the golden stage panel sits at content (11,7) 500×250
        assert_eq!((11, 7, 500, 250), hwh_host::editor_ui::STAGE_PANEL);
    }

    /// THE SCREEN SHELL (round 216): the viewport = the menu-bar strip
    /// (the chrome's MENU_BAR_H) + the OS9 facade — sized so the strip,
    /// the facade and the chrome plane all render at golden zoom 1.0.
    #[test]
    fn shell_inner_size_is_the_bar_strip_plus_the_facade() {
        let [w, h] = shell_inner_size();
        assert_eq!(w, crate::os9::FACADE_W as f32);
        assert_eq!(
            h,
            hwh_host::editor_ui::MENU_BAR_H as f32 + crate::os9::FACADE_H as f32
        );
        // fit_zoom's inputs: the whole composed height fits the shell.
        let zoom = (w / crate::os9::FACADE_W as f32)
            .min(h / (hwh_host::editor_ui::MENU_BAR_H as f32 + crate::os9::FACADE_H as f32))
            .clamp(0.5, 2.5);
        assert_eq!(zoom, 1.0);
    }

    /// The strip's occupied rows: the bar alone, plus an open bar
    /// popup's height (the draw law's rows+2 frame).
    #[test]
    fn bar_strip_rows_tracks_the_popup() {
        let mut app = EditorApp::new();
        assert_eq!(app.bar_strip_rows(), hwh_host::editor_ui::MENU_BAR_H as i32);
        app.chrome_menu = Some(ChromeMenu {
            items: vec!["New".into(), "Open…".into()],
            keys: None,
            checked: None,
            x: 26,
            y: hwh_host::editor_ui::MENU_BAR_H as i32,
            pitch: hwh_host::editor_ui::CHAR_MENU_PITCH,
            sel: None,
            bar: true,
            bar_col: Some(1),
            payload: MenuPayload::Rows,
        });
        let want = hwh_host::editor_ui::MENU_BAR_H as i32
            + (2.0 * hwh_host::editor_ui::CHAR_MENU_PITCH).ceil() as i32
            + 2;
        assert_eq!(app.bar_strip_rows(), want);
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
