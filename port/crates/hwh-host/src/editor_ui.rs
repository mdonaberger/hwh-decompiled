// law: THE PIXEL-EXACT EDITOR CHROME — the 1996 Mac editor's layout and
// widgets rendered over the hwh-host framebuffer. Ground truth:
//   • golden/editor-portion/reference/editor-{01..11}.png — 2× retina
//     captures of the Mac OS 9 editor window (window interior = canvas
//     origin screenshot (36,57), scale EXACTLY 2.0, canvas 640×455 —
//     pinned by the MAIN.RF cel-953 slot lattice: cel slot borders
//     (13,20)/(110,20)/… land on screenshot (62,723)/(256,723)/… for all
//     six setting slots and all seven character slots simultaneously;
//     interior 1280×910 = 2×640×2×455).
//   • iso_extract/MAIN.RF Im08 cels — the chrome art itself (the dest table
//     below cites the template match / lattice that pinned each dest).
//   • iso_extract/MAIN.RF MOOD 1..20 / ROLE 1..27 / HBBY 1..29 — the picker
//     lists verbatim (pstring tables, mac_roman).
//   • iso_extract/ENGINE.RF MENU 129/130 — the File/Edit menus verbatim
//     (item text + ⌘ keys, classic MDEF format).
//
// This is the MAC APP's own UI surface (not the playback engine truth):
// the editor canvas is the same 640×455 plane as the theater view, but the
// arrangement is the editor's (stage panel upper-left + sidebar + character
// strip + setup picker / script pane, dialogs over the stage). Colors are
// resolved through the realized palette (nearest-RGB at compose time) —
// the plane stays indexed, `stage_frame_of` handles the RGBA readback.
//
// Deviations are marked [INFERENCE] at each constant (the tiled window
// noise phase, the ±1 px of the 2× resample slop).
#![allow(dead_code)]

use crate::blit::{blit_indices, blit_ui_indices};
use crate::framebuffer::{Framebuffer, Palette};
use hwh_assets::{GlyphAtlas, Im08Image};

// ---------------------------------------------------------------------------
// LAYOUT CONSTANTS — every rect in canvas (640×455) coordinates, cited.
// ---------------------------------------------------------------------------

/// The editor window/canvas size (editor-01: interior 1280×910 @2×).
pub const EDITOR_W: u16 = 640;
pub const EDITOR_H: u16 = 455;

/// The stage panel interior (editor-01 stage black (53,70)-(1056,570) @2× →
/// (11,7)-(511,257); right edge at 510 where cel 952's cyan edge starts).
pub const STAGE_PANEL: (i32, i32, u32, u32) = (11, 7, 500, 250);

/// The stage interior's source rect in the THEATER compose (render_stage /
/// hwh-host::compose): the backdrop origin [`crate::placement::STAGE_ORIGIN`]
/// with the 500×250 interior.
pub const THEATER_STAGE_SRC: (i32, i32) = crate::placement::STAGE_ORIGIN;

/// MAIN.RF Im08 cel ids of the editor chrome (the extracted names):
pub const CEL_STAGE_LEFT: i16 = 950; // "stage Left" 11×250
pub const CEL_STAGE_TOP: i16 = 951; // "stage top" 640×7
pub const CEL_SIDEBAR: i16 = 952; // "panel" 130×257
pub const CEL_CHAR_STRIP: i16 = 903; // "char strip" 628×48 (loaded: star+4 pose wells+flip/action wells)
pub const CEL_CHAR_STRIP_EMPTY: i16 = 902; // 628×48 (empty doc: name+mood+star+one long cell)
pub const CEL_SETUP_PANEL: i16 = 953; // "setup char_bkgd panel" 640×150
/// The script pane's REAL frame art (the owner's round-13 ruling: the
/// bevel tiles and prints from these, not flat black): left 6×136,
/// bottom 640×7, right 6×136; the scrollbar's own 17×17 arrow buttons.
pub const CEL_PANE_LEFT: i16 = 955;
pub const CEL_PANE_BOTTOM: i16 = 956;
pub const CEL_PANE_RIGHT: i16 = 957;
pub const CEL_ARROW_UP: i16 = 991;
pub const CEL_ARROW_DOWN: i16 = 994;
pub const CEL_SETTING_OUT: i16 = 5; // "blank setting butto out" 92×46
pub const CEL_SETTING_IN: i16 = 6; // "Blank Setting Button In" 94×48
pub const CEL_CHAR_OUT: i16 = 7; // "Blank Character Button Out" 80×48
pub const CEL_CHAR_IN: i16 = 8; // "Blank Character Button In" 80×48

// Sidebar oval buttons — dests template-matched on editor-01 (diff 19..33):
pub const DEST_SCRIPT_BTN: (i32, i32) = (533, 5); // 904 scriptBtnUp 90×43 (owner's −7y overrule)
pub const DEST_EDIT_SCENE_BTN: (i32, i32) = (534, 52); // 800 90×44
pub const DEST_THEATER_BTN: (i32, i32) = (533, 96); // 912 90×44
pub const DEST_SFX_BTN: (i32, i32) = (533, 173); // 918 25×35
pub const DEST_PLAY_BTN: (i32, i32) = (562, 189); // 915 31×44
pub const DEST_IDEA_BTN: (i32, i32) = (599, 173); // 921 25×35
pub const DEST_TITLE_BTN: (i32, i32) = (533, 213); // 945 25×35
pub const DEST_PRON_BTN: (i32, i32) = (599, 213); // 940 25×35
/// The pressed (down) cel ids, same dests: 905/801/913/916/919/922/946/941.
/// The disabled cels: 901/802/914/917/920/923/947/942.
//
// The character strip dest (editor-01 strip top border row 581 @2× → 262;
/// cell borders align with cel 903's 163.5/297/325 at x-offset +6).
pub const DEST_CHAR_STRIP: (i32, i32) = (6, 262);

/// The four pose wells inside cel 903 (borders at cel-x 325,374,423,472,521
/// — pitch 49) at dest (6,262): interior rects.
pub const POSE_WELLS: [(i32, i32, u32, u32); 4] = [
    (331, 263, 48, 46),
    (380, 263, 48, 46),
    (429, 263, 48, 46),
    (478, 263, 48, 46),
];

/// The strip's dropdown cells (cel-x: name 0..163, mood 164..296, + dest):
/// the dropdowns draw at the cells' lower band (editor-03 golden: border
/// rows 290/307 — the ab's 289/306 were one row high, the owner's "just
/// slightly out of bounds"; name dropdown (3,290)-(160,307), mood
/// (169,290)-(300,307) — the golden's border columns 169/300).
pub const NAME_DROPDOWN: (i32, i32, u32, u32) = (8, 288, 158, 18); // +5x; −2y (golden box top 288)
pub const MOOD_DROPDOWN: (i32, i32, u32, u32) = (169, 288, 132, 18); // −2y (golden 288)
/// The role/hobby mini text lines above the mood dropdown (editor-03
/// golden: "Slacker" / "ComicBooks" — the role singular and the hobby
/// short form, first letters capitalized, the hobby's spaces removed;
/// [`strip_mini_text`] builds the pair). helv-10px face.
pub const ROLE_HOBBY_TEXT: (i32, i32) = (176, 268);

/// The flip / action wells are BAKED into the loaded strip cel 903 (the
/// golden e03 carries the red arrow + the tumbling kid at the strip's own
/// positions: arrow canvas 532..559, kid 566..628). The cels 924/927 are a
/// DIFFERENT rendering (anchors (527,216)/(580,216) in a foreign 216-row
/// layout; their kid art is 23 rows tall vs the baked 42) — blitting them
/// over the strip clipped the arrow head and drew a misaligned kid. The
/// up-state draws NOTHING here; the pressed cels 925/928 draw at the
/// baked well anchors ((527,262)/(580,262) — the cel anchors' x + the
/// strip's 262 row) when the interaction layer asks [INFERENCE: the
/// corpus goldens never show the pressed states].
pub const DEST_FLIP: (i32, i32) = (527, 262);
pub const DEST_ACTION: (i32, i32) = (580, 262);
pub const CEL_FLIP_UP: i16 = 924;
pub const CEL_FLIP_DOWN: i16 = 925;
pub const CEL_ACTION_UP: i16 = 927;
pub const CEL_ACTION_DOWN: i16 = 928;

/// The setup picker panel dest (editor-01 slot lattice: cel slot border
/// (13,20) ↔ screenshot (62,723) → canvas (0,313); interior bottom lands on
/// the window bottom edge exactly (cel rows 143+ clip below 455)).
pub const DEST_SETUP_PANEL: (i32, i32) = (0, 313);

/// Setting slots (cel 953 borders x 13,110,207,304,401,498 y 20..68) at
/// [`DEST_SETUP_PANEL`]: the six slot rects (border-inclusive).
pub fn setting_slot_rects() -> Vec<(i32, i32, u32, u32)> {
    (0..6)
        .map(|i| (13 + 97 * i, 333, 97, 48))
        .collect()
}

/// THE STRIP PAGING ARROWS (round 224): cel 953's baked ↑/↓ boxes
/// beside each strip (measured off the editor-01 A/B render — 14×19
/// each at canvas x 603..616). The setting pair pages the scene-row
/// BLOCK (the ⇧[ / ⇧] law's mouse twin, round 181); the character pair
/// pages the cast strip's seven-slot window (the ⇧← / ⇧→ law's mouse
/// twin, round 182).
pub const SETTING_STRIP_UP: (i32, i32, u32, u32) = (603, 333, 14, 20);
pub const SETTING_STRIP_DOWN: (i32, i32, u32, u32) = (603, 365, 14, 19);
pub const CHARACTER_STRIP_UP: (i32, i32, u32, u32) = (603, 400, 14, 19);
pub const CHARACTER_STRIP_DOWN: (i32, i32, u32, u32) = (603, 433, 14, 19);

/// Character slots (cel 953 borders x 13,96,179,262,345,428,511 y 87..135).
pub fn character_slot_rects() -> Vec<(i32, i32, u32, u32)> {
    (0..7)
        .map(|i| (13 + 83 * i, 400, 83, 48))
        .collect()
}

/// Slot interiors (border + 1): where the thumbnail art draws.
pub const SETTING_SLOT_INNER: (i32, i32, u32, u32) = (14, 335, 93, 45);
pub const CHARACTER_SLOT_INNER: (i32, i32, u32, u32) = (14, 402, 79, 45);

// ---- dialogs (art dests fitted from the white-box laws of e04/05/06/07/10) --

/// ---- SFX dialog (dest nudged UP 3 per the owner).
/// Sound Effects art cel 11 (488×238) dest — the owner's nudge UP 3px
/// (measured −2 against the golden, applied as ruled).
pub const DEST_DLG_SFX: (i32, i32) = (11, 12); // the owner's −4x
/// Cel 11's white box placeholders (cel coords, from the art's black rects).
pub const DLG_SFX_BOXES: [(i32, i32, u32, u32); 2] = [(29, 48, 305, 167), (346, 48, 113, 167)];
/// The measured live controls inside the SFX dialog (canvas coords):
pub const SFX_CATEGORY_LABEL: (i32, i32) = (61, 75); // "Category:" text pen
pub const SFX_CATEGORY_DROPDOWN: (i32, i32, u32, u32) = (127, 73, 199, 18);
pub const SFX_LIST_BOX: (i32, i32, u32, u32) = (58, 102, 269, 97);
/// List rows: 6 visible, pitch 16 (editor-04 rows at y 105+16k).
pub const SFX_LIST_ROWS: u32 = 6;
pub const SFX_LIST_PITCH: i32 = 16;
/// The list scrollbar at the box's right (lavender thumb at top, two square
/// arrow buttons at the bottom).
pub const SFX_LIST_SCROLLBAR: (i32, i32, u32, u32) = (311, 104, 16, 94);
/// Button rows carry the record's authored style word (the ring law:
/// bit 0x0008 rings, bit 0x0004 terminates — the builder decode at
/// 1108:1446). 203: Silence 0x0000, Cancel 0x0804, OK 0x000c.
pub const DLG_SFX_BUTTONS: [(&str, i32, i32, u32, u32, u16); 3] = [
    ("Silence", 377, 83, 69, 19, 0x0000),
    ("Cancel", 377, 132, 69, 19, 0x0804),
    ("OK", 377, 176, 69, 19, 0x000c), // default (double ring)
];

/// Titles art cel 948 (505×254) dest — the owner's nudge LEFT 4 / UP 2.
pub const DEST_DLG_TITLES: (i32, i32) = (5, 8); // the owner's −4x
/// The heading pen (canvas): BLACK "Titles" over the baked band.
pub const TITLES_HEADING_PEN: (i32, i32) = (78, 45); // over the baked watermark
pub const DLG_TITLES_BOXES: [(i32, i32, u32, u32); 2] = [(38, 56, 305, 167), (355, 56, 113, 167)];
/// Measured live controls (canvas): title text area, label, seconds dropdown.
pub const TITLES_TEXT_AREA: (i32, i32, u32, u32) = (57, 95, 189, 57);
pub const TITLES_ON_SCREEN_LABEL: (i32, i32) = (57, 185);
pub const TITLES_SECONDS_DROPDOWN: (i32, i32, u32, u32) = (165, 184, 128, 18);
/// 208: Cancel 0x0804, OK 0x0004 — the OK carries the terminate bit but
/// NOT the ring bit (editor-05 confirms: its OK draws plain).
pub const DLG_TITLES_BUTTONS: [(&str, i32, i32, u32, u32, u16); 2] = [
    ("Cancel", 384, 132, 58, 19, 0x0804),
    ("OK", 383, 177, 60, 25, 0x0004), // no ring — style 0x0004 only
];

/// Pronunciation art cel 943 (612×238) dest (e06 fit (15,14.5)).
pub const DEST_DLG_PRON: (i32, i32) = (15, 15);
pub const DLG_PRON_BOXES: [(i32, i32, u32, u32); 2] = [(18, 42, 418, 178), (472, 42, 113, 178)];
pub const PRON_LOOKS_LABEL: (i32, i32) = (57, 90);
pub const PRON_INPUT: (i32, i32, u32, u32) = (57, 133, 225, 23);
pub const PRON_CHANGE_ALL: (i32, i32, u32, u32) = (68, 236, 15, 15); // checkbox + label right
/// 209: Speak 0x0000, Cancel 0x0804, OK 0x000c.
pub const DLG_PRON_BUTTONS: [(&str, i32, i32, u32, u32, u16); 3] = [
    ("Speak", 511, 79, 74, 17, 0x0000),
    ("Cancel", 518, 163, 57, 17, 0x0804),
    ("OK", 515, 193, 65, 24, 0x000c), // default
];

/// Idea Machine art cel 10 (612×239) dest (e07 fit (15,19)).
pub const DEST_DLG_IDEA: (i32, i32) = (15, 19);
pub const DLG_IDEA_BOXES: [(i32, i32, u32, u32); 2] = [(16, 39, 386, 184), (408, 39, 186, 184)];
/// The story text pen (the generated sentence, serif face).
pub const IDEA_STORY_PEN: (i32, i32) = (60, 68);
/// 201: the three arm buttons carry style 0x0000 (they fill the well —
/// the terminate bit is absent, matching the wndproc decode).
pub const IDEA_BUTTONS: [(&str, i32, i32, u32, u32, u16); 3] = [
    ("Story Starter", 456, 68, 114, 20, 0x0000),
    ("Plot Twist", 456, 108, 114, 20, 0x0000),
    ("Dialogue", 456, 148, 114, 20, 0x0000),
];
/// The dotted separator above Cancel/OK, and the two buttons.
pub const IDEA_SEP_Y: i32 = 186;
/// 201: Cancel 0x0804, OK 0x000c.
pub const DLG_IDEA_OK_BUTTONS: [(&str, i32, i32, u32, u32, u16); 2] = [
    ("Cancel", 443, 200, 61, 20, 0x0804),
    ("OK", 524, 197, 58, 26, 0x000c), // default ring
];

/// Character Profile art cel 13 (614×176; the "(Narrator)" placeholder).
/// Dest: the owner's round-15i ruling — 20px further down (254→274):
/// the background wraps the elements at their approved positions.
pub const DEST_DLG_PROFILE: (i32, i32) = (12, 274);
pub const DLG_PROFILE_BOX: (i32, i32, u32, u32) = (20, 30, 575, 138); // cel coords
/// The portrait slot (canvas). For Narrator the art's own "(Narrator)"
/// cell draws; for a character the portrait fills it.
pub const DLG_PROFILE_PORTRAIT: (i32, i32, u32, u32) = (47, 309, 158, 128); // the ART's full slot panel + the owner's +14y
/// The four fields (yellow Name, dropdowns Role/Hobby/Voice), pitch 35.
pub const PROFILE_NAME_FIELD: (i32, i32, u32, u32) = (270, 310, 178, 18);
pub const PROFILE_FIELD_PITCH: i32 = 35;
pub const PROFILE_FIELD_LABELS: [&str; 4] = ["Name:", "Role:", "Hobby:", "Voice:"];
pub const PROFILE_LABEL_PEN: (i32, i32) = (225, 315);
/// The dotted vertical separator + the three buttons.
pub const PROFILE_SEP_X: i32 = 470;
/// 204: Speak 0x0002, Cancel 0x0806, OK 0x000e (editor-10: OK rings).
pub const DLG_PROFILE_BUTTONS: [(&str, i32, i32, u32, u32, u16); 3] = [
    ("Speak", 498, 324, 70, 18, 0x0002),
    ("Cancel", 498, 363, 70, 17, 0x0806),
    ("OK", 495, 401, 75, 19, 0x000e), // default
];

// ---- the BLTd gap dialogs (GUI-7..GUI-11, round 108) -----------------------
//
// The five record-faithful surfaces the round-107 audit ticketed. Their
// geometry is THE RECORD PLACEMENT LAW (bltd_ui::place: (left+4, top+4)
// sized (right−left, bottom−top)) over the census-locked records — the
// census rows live in hwh-assets/tests/bltd.rs and the gates in
// hwh-host/tests/bltd_ui.rs keep every constant below locked to the
// decode. Origins: 130/211/131 place their windows absolutely (the
// record's own rects); the size-only records center on the 640×455
// canvas (the bltd_ui example law) — except 205, whose window AND
// kind-17 carrier ("13") equal the Character Profile's (204), so it
// takes the profile's capture-derived dest. The default ring follows the
// DECODED STYLE LAW (round 139): the runtime builder reads the item's
// authored style word — bit 0x0008 → BS_DEFPUSHBUTTON (the ring), bit
// 0x0004 → the click terminates the dialog with the item's id as the
// result. src2 evidence (HH16 seg 34, the BLTd consumer): the builder
// tests `test al, 8` at 1108:1446 and ors 1 into the control style at
// 1108:144a (default vs plain class params at ds:0x3394/0x339b); the
// dialog wndproc tests `test al, 4` at 1108:0356 and 1108:059a, storing
// the item id at dialog+0x26 and closing through 1108:2124. The
// captures agree: editor-10's Profile OK (style 0x000e) draws the bold
// ring, editor-05's Titles OK (style 0x0004) draws plain — the round-108
// label-keyed reading (Don't Save rings) is refuted; the guard rings
// Save (0x000e).

/// The alert family (GUI-7): the four BLTd records drawn as plain
/// panels — 130/211 the "Click OK please." pair, 131 the save guard,
/// 207 the runtime-filled message box.
pub const BLTD_ALERT_IDS: [i16; 4] = [130, 131, 207, 211];
/// The art-carrier screens (GUI-11): kind-17-only records whose carrier
/// string names the backdrop Im08 cel.
pub const BLTD_ART_PANEL_IDS: [i16; 2] = [200, 206];

/// The 202 carrier ("12") and the splash carrier ("21") — the carrier id
/// = the dialog's backdrop Im08 cel (proven in-tree by 201↔10, 203↔11,
/// 204↔13, 208↔948, 209/210↔943); 205's carrier is the profile's 13.
pub const CEL_DLG_NAME_PROMPT: i16 = 12;
pub const CEL_DLG_VOICE: i16 = 13;
pub const CEL_DLG_SPLASH: i16 = 21;

/// 130 "Click OK please." — window (62,93) 388×104 absolute.
pub const DLG_ALERT130_PANEL: (i32, i32, u32, u32) = (62, 93, 388, 104);
pub const DLG_ALERT130_MESSAGE: (&str, i32, i32, i32) = ("Click OK please.", 142, 109, 300);
pub const DLG_ALERT130_BUTTONS: [(&str, i32, i32, u32, u32, u16); 1] =
    [("OK", 362, 169, 80, 20, 0x000c)];
/// 211 — the taller twin, window (62,93) 388×124 absolute.
pub const DLG_ALERT211_PANEL: (i32, i32, u32, u32) = (62, 93, 388, 124);
pub const DLG_ALERT211_MESSAGE: (&str, i32, i32, i32) = ("Click OK please.", 78, 109, 364);
pub const DLG_ALERT211_BUTTONS: [(&str, i32, i32, u32, u32, u16); 1] =
    [("OK", 362, 189, 80, 20, 0x000c)];
/// 131 the save guard — window (220,90) 315×100 absolute. Labels
/// verbatim from the record (the U+2019 apostrophe in "Don't Save").
/// Styles verbatim: Save 0x000e (rings), Cancel 0x0c04, Don't Save
/// 0x0004 (the terminate-only bit — the round-108 audit reading that
/// made Don't Save the ringed button is refuted by the builder decode).
pub const DLG_GUARD_PANEL: (i32, i32, u32, u32) = (220, 90, 315, 100);
pub const DLG_GUARD_MESSAGE: (&str, i32, i32, i32) =
    ("Save changes to this document before closing?", 242, 109, 262);
pub const DLG_GUARD_BUTTONS: [(&str, i32, i32, u32, u32, u16); 3] = [
    ("Save", 450, 164, 84, 20, 0x000e),
    ("Cancel", 374, 164, 64, 20, 0x0c04),
    ("Don\u{2019}t Save", 242, 164, 85, 20, 0x0004),
];
/// 207 — the runtime-filled message box, window 376×135 (size-only →
/// centered at (132,160)); its static is EMPTY in the record — the
/// runtime fills the text, so the drawer takes it from
/// [`EditorState::alert_message`].
pub const DLG_MSGBOX207_PANEL: (i32, i32, u32, u32) = (132, 160, 376, 135);
pub const DLG_MSGBOX207_MESSAGE_PEN: (i32, i32, i32) = (143, 167, 325);
pub const DLG_MSGBOX207_BUTTONS: [(&str, i32, i32, u32, u32, u16); 1] =
    [("OK", 406, 248, 62, 20, 0x000c)];

/// 202 the "name" prompt — window 224×292 (size-only → centered at
/// (208,81)), drawn over the cel-12 art (the record's carrier "12").
pub const DLG_NAMEPROMPT_ORIGIN: (i32, i32) = (208, 81);
/// The kind-22 "name" static, the kind-18 edit well, then the buttons —
/// canvas rects (origin + place).
pub const DLG_NAMEPROMPT_LABEL: (&str, i32, i32) = ("name", 245, 144);
pub const DLG_NAMEPROMPT_EDIT: (i32, i32, u32, u32) = (242, 164, 161, 145);
/// 202: Cancel 0x0804, OK 0x000c.
pub const DLG_NAMEPROMPT_BUTTONS: [(&str, i32, i32, u32, u32, u16); 2] =
    [("Cancel", 242, 325, 70, 20, 0x0804), ("OK", 335, 325, 64, 20, 0x000c)];

/// 205 the Voice picker — the record's window (175,614) and carrier
/// ("13") equal the Character Profile's, so it renders at the profile's
/// own dest over the same art.
pub const DLG_VOICE_ORIGIN: (i32, i32) = DEST_DLG_PROFILE;
/// The kind-26 "Voice" well (record value 58 — the builder's only
/// nonzero create param, the kind-26 handler's input), its label pen
/// (bltd_ui's above-right law), and the buttons.
pub const DLG_VOICE_WELL: (i32, i32, u32, u32) = (220, 336, 236, 20);
pub const DLG_VOICE_LABEL_PEN: (i32, i32) = (220, 324);
pub const DLG_VOICE_LABEL: &str = "Voice";
/// 205: Cancel 0x0804, OK 0x000c.
pub const DLG_VOICE_BUTTONS: [(&str, i32, i32, u32, u32, u16); 2] =
    [("Cancel", 502, 341, 74, 20, 0x0804), ("OK", 506, 388, 66, 20, 0x000c)];

/// 200/206 the splash panels — windows 386×352 / 588×433 (size-only →
/// centered at (127,51) / (26,11)); cel 21 (402×368) downscales to fit
/// the 200 window and draws 1:1 centered in 206's (the draw_scaled_fit
/// law: fit never upscales). 206's lone OK at the record-placed rect.
pub const DLG_ART200_PANEL: (i32, i32, u32, u32) = (127, 51, 386, 352);
pub const DLG_ART206_PANEL: (i32, i32, u32, u32) = (26, 11, 588, 433);
/// 206: the lone OK at the record-placed rect, style 0x000e (rings).
pub const DLG_ART206_BUTTONS: [(&str, i32, i32, u32, u32, u16); 1] =
    [("OK", 495, 405, 78, 18, 0x000e)];

/// The record window of BLTd `id`: (x, y, w, h) on the editor canvas.
/// Absolute for 130/211/131; centered for the size-only records; 205
/// pinned to the profile dest. The draw arms + the hit table + the
/// decode-locked tests all consume this one law.
pub fn bltd_dialog_origin(id: i16) -> Option<(i32, i32, u32, u32)> {
    match id {
        130 => Some(DLG_ALERT130_PANEL),
        131 => Some(DLG_GUARD_PANEL),
        207 => Some(DLG_MSGBOX207_PANEL),
        211 => Some(DLG_ALERT211_PANEL),
        202 => Some((DLG_NAMEPROMPT_ORIGIN.0, DLG_NAMEPROMPT_ORIGIN.1, 224, 292)),
        205 => Some((DLG_VOICE_ORIGIN.0, DLG_VOICE_ORIGIN.1, 614, 175)),
        200 => Some(DLG_ART200_PANEL),
        206 => Some(DLG_ART206_PANEL),
        _ => None,
    }
}

/// The alert/message-box buttons of record `id` (the kind-12 census rows
/// through the origin law, with each row's authored style word).
pub fn alert_buttons(id: i16) -> &'static [(&'static str, i32, i32, u32, u32, u16)] {
    match id {
        130 => &DLG_ALERT130_BUTTONS,
        131 => &DLG_GUARD_BUTTONS,
        207 => &DLG_MSGBOX207_BUTTONS,
        211 => &DLG_ALERT211_BUTTONS,
        _ => &[],
    }
}

/// The alert's static text: the record label, except 207 whose static is
/// runtime-filled (the state's message replaces the empty label).
pub fn alert_message(id: i16, runtime: &str) -> &str {
    match id {
        130 => DLG_ALERT130_MESSAGE.0,
        131 => DLG_GUARD_MESSAGE.0,
        207 => runtime,
        211 => DLG_ALERT211_MESSAGE.0,
        _ => "",
    }
}

/// The alert static's pen + wrap width (the record-placed rect origin).
pub fn alert_message_pen(id: i16) -> (i32, i32, i32) {
    match id {
        130 => (DLG_ALERT130_MESSAGE.1, DLG_ALERT130_MESSAGE.2, DLG_ALERT130_MESSAGE.3),
        131 => (DLG_GUARD_MESSAGE.1, DLG_GUARD_MESSAGE.2, DLG_GUARD_MESSAGE.3),
        207 => DLG_MSGBOX207_MESSAGE_PEN,
        211 => (DLG_ALERT211_MESSAGE.1, DLG_ALERT211_MESSAGE.2, DLG_ALERT211_MESSAGE.3),
        _ => (0, 0, 0),
    }
}

/// THE DEFAULT RING LAW (round 139, the src2 decode): a button rings iff
/// its authored style word carries bit 0x0008 — the BLTd builder tests
/// exactly that bit (`test al, 8` @ HH16 1108:1446) and ors 1 into the
/// control style (@1108:144a, BS_DEFPUSHBUTTON; the plain class at
/// ds:0x339b otherwise). The companion bit 0x0004 is NOT the ring: the
/// dialog wndproc tests it (@1108:0356/0x059a) to terminate the dialog
/// with the clicked item's id as the result. Captures agree — editor-10
/// Profile OK (0x000e) rings, editor-05 Titles OK (0x0004) is plain —
/// so the round-108 label-keyed law ("OK or Don't Save") is superseded:
/// 131 rings Save, 208's OK draws plain.
pub fn is_default_button(style: u16) -> bool {
    style & 0x0008 != 0
}

// ---- script pane (editor-03: pane bands measured at 2×) --------------------

/// The pane's top black band (editor-03 rows 312..317, full width) and the
/// white text area (6..617), scrollbar 618..634, arrows at the bottom.
pub const SCRIPT_TOP_BAND: (i32, i32, u32, u32) = (3, 312, 637, 6);
/// The text area (golden-measured: white x 7..616, rows 318..452; a 1px
/// gray bevel column at x 6; the 2-row bottom band 453/454 below).
pub const SCRIPT_TEXT_AREA: (i32, i32, u32, u32) = (7, 318, 610, 135);
pub const SCRIPT_TEXT_LEFT_BEVEL: (i32, i32, u32, u32) = (6, 318, 1, 135);
/// The scrollbar trough (golden: gray 228, x 617..634, rows 318..421 —
/// the 17×17 arrow buttons BELOW it at rows 421..455).
pub const SCRIPT_SCROLLBAR: (i32, i32, u32, u32) = (617, 318, 17, 103);
pub const SCRIPT_ARROWS_AT: (i32, i32) = (617, 421);
pub const SCRIPT_THUMB: (i32, i32, u32, u32) = (619, 319, 14, 17);
/// The two square arrow buttons at the trough's bottom (editor-03 rows
/// 425..440..455).
pub const SCRIPT_SCROLL_ARROW_H: u32 = 17;
/// The script text pen: line 1 ("SCENE:") text band 338..353, pitch 21.5.
pub const SCRIPT_TEXT_PEN: (i32, i32) = (38, 338);
pub const SCRIPT_LINE_PITCH: i32 = 21;
/// Serif indent for an SFX paren line, speaker lines start at the pen.
pub const SCRIPT_SFX_INDENT: i32 = 10;

/// One script line's block height in px — the SAME word-wrap law the draw
/// path takes ([`wrapped_height`], first-row pen + pitch per wrapped row).
fn script_line_height(line: &ScriptLine, serif: &GlyphAtlas) -> i32 {
    let right = SCRIPT_TEXT_AREA.0 + SCRIPT_TEXT_AREA.2 as i32 - 8;
    match line {
        ScriptLine::Scene(s) => {
            let px = SCRIPT_TEXT_PEN.0 - 4;
            let rest = px + serif_width(serif, "SCENE:") + 4;
            wrapped_height(serif, s, rest, right, SCRIPT_LINE_PITCH)
        }
        ScriptLine::Sfx(s) => {
            let px = SCRIPT_TEXT_PEN.0 + SCRIPT_SFX_INDENT;
            wrapped_height(serif, &format!("(SFX: {s})"), px, right, SCRIPT_LINE_PITCH)
        }
        ScriptLine::Speak(who, s) => {
            let px = SCRIPT_TEXT_PEN.0 - 4;
            let rest = px + serif_width(serif, &format!("{who}:")) + 5;
            wrapped_height(serif, s, rest, right, SCRIPT_LINE_PITCH)
        }
    }
}

/// How many script lines fit the white area from the top (the scroll page
/// unit and the thumb denominator — a line counts when its whole wrapped
/// block ends inside the area).
pub fn script_fit(lines: &[ScriptLine], serif: &GlyphAtlas) -> usize {
    let budget = SCRIPT_TEXT_AREA.3 as i32 - (SCRIPT_TEXT_PEN.1 - SCRIPT_TEXT_AREA.1);
    let mut used = 0;
    let mut n = 0;
    for line in lines {
        used += script_line_height(line, serif);
        // The LAST line's trailing pitch is not owed (the draw law starts
        // a line while its first row lands in-area): 6 single-row lines
        // fit the 117-row budget, the 7th does not.
        if used - SCRIPT_LINE_PITCH > budget {
            break;
        }
        n += 1;
    }
    n
}

/// The scrollbar thumb rect for a scroll position: the thumb's 17-row body
/// travels the trough rows ABOVE the two arrow buttons (1px inner margin),
/// proportionally to the line scroll. `scroll=0` pins the static golden
/// rect ([`SCRIPT_THUMB`]); `total <= fit` pins it at the top.
pub fn script_thumb_rect(total: usize, scroll: usize, fit: usize) -> (i32, i32, u32, u32) {
    let (_, sby, _, sbh) = SCRIPT_SCROLLBAR;
    let trough_h = sbh as i32; // the arrows draw BELOW the trough now
    let (thx, _, thw, thh) = SCRIPT_THUMB;
    let thh = thh as i32;
    let travel = (trough_h - thh - 2).max(0);
    let max_scroll = total.saturating_sub(fit);
    let t = scroll.min(max_scroll) as i32;
    let denom = max_scroll.max(1) as i32;
    let ty = sby + 1 + t * travel / denom;
    (thx, ty, thw, thh as u32)
}

/// THE SIZE-BOX INVERSE (round 158): the drag law — a thumb-top row
/// `ty` (the pointer y minus the grab offset into the thumb) maps
/// back to the scroll TOP the thumb stands for. The exact inverse
/// scale of [`script_thumb_rect`]'s law (travel = trough − thumb − 2,
/// `t * travel / max`); the 16-bit integer division rides the same
/// arithmetic ([INFERENCE] — the C++ size box is the classic Mac
/// proportional scroller; the trough/thumb geometry is the golden
/// measurement). Clamped to the resize range (`total − fit`).
pub fn script_thumb_top_to_scroll(ty: i32, total: usize, fit: usize) -> usize {
    let (_, sby, _, sbh) = SCRIPT_SCROLLBAR;
    let (_, _, _, thh) = SCRIPT_THUMB;
    let travel = (sbh as i32 - thh as i32 - 2).max(0);
    let max_scroll = total.saturating_sub(fit);
    if travel == 0 {
        return 0;
    }
    let dy = (ty - (sby + 1)).max(0);
    ((dy * max_scroll as i32) / travel).min(max_scroll as i32) as usize
}

/// THE SFX SCROLLER (round 221): the dialog list's own proportional
/// scroller over [`SFX_LIST_SCROLLBAR`]'s census rect — the same
/// arithmetic as the script pane's laws (the Mac scroller twin), with
/// the arrows sharing the trough's bottom band (2 × 13, the draw's
/// arrow band). The thumb height rides fit/total (a 58-row list in a
/// 6-row window ≈ 12 px).
pub const SFX_LIST_FIT: usize = 6;
pub const SFX_ARROW_H: i32 = 13;

/// The trough's scrollable rows (the arrows' band excluded).
fn sfx_travel_h() -> i32 {
    let (_, _, _, ch) = SFX_LIST_SCROLLBAR;
    ch as i32 - 2 * SFX_ARROW_H - 2
}

/// The thumb rect for `(total, scroll)` — [`script_thumb_rect`]'s law
/// over the SFX trough.
pub fn sfx_thumb_rect(total: usize, scroll: usize) -> (i32, i32, u32, u32) {
    let (cx, cy, cw, _) = SFX_LIST_SCROLLBAR;
    let travel_h = sfx_travel_h();
    let th_h = (travel_h * SFX_LIST_FIT as i32 / total.max(1) as i32).clamp(12, travel_h);
    let max_scroll = total.saturating_sub(SFX_LIST_FIT);
    let t = scroll.min(max_scroll) as i32;
    let denom = max_scroll.max(1) as i32;
    let ty = cy + 1 + t * (travel_h - th_h - 2).max(0) / denom;
    (cx + 1, ty, cw - 2, th_h as u32)
}

/// The inverse drag law ([`script_thumb_top_to_scroll`]'s twin): a
/// thumb-top row maps to the scroll top it stands for.
pub fn sfx_thumb_top_to_scroll(ty: i32, total: usize) -> usize {
    let (_, cy, _, _) = SFX_LIST_SCROLLBAR;
    let travel_h = sfx_travel_h();
    let th_h = (travel_h * SFX_LIST_FIT as i32 / total.max(1) as i32).clamp(12, travel_h);
    let max_scroll = total.saturating_sub(SFX_LIST_FIT);
    let travel = (travel_h - th_h - 2).max(0);
    if travel == 0 {
        return 0;
    }
    let dy = (ty - (cy + 1)).max(0);
    ((dy * max_scroll as i32) / travel).min(max_scroll as i32) as usize
}

/// The two square arrow buttons at the trough's bottom (the draw's
/// 13 px band, stacked).
pub fn sfx_scroll_arrow_rects() -> [(i32, i32, u32, u32); 2] {
    let (cx, cy, cw, ch) = SFX_LIST_SCROLLBAR;
    let ay = cy + ch as i32 - 2 * SFX_ARROW_H;
    [
        (cx + 1, ay, cw - 2, SFX_ARROW_H as u32),
        (cx + 1, ay + SFX_ARROW_H, cw - 2, SFX_ARROW_H as u32),
    ]
}

// ---- menus ------------------------------------------------------------------

/// The menu bar (editor-11: bar height 20, bg 213; menus Apple/File/Edit/
/// Online per the MBAR 128 law).
pub const MENU_BAR_H: u32 = 20;
/// File menu items verbatim from ENGINE.RF MENU 129 (text, ⌘ key, separator).
pub const FILE_MENU_ITEMS: [(&str, &str, bool); 11] = [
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

/// THE BAR COLUMN LAW (round 161): the draw_menu_bar pen — File at 26,
/// each label's x = the running pen, +16 after each label's width. The
/// menu bar's click columns ride the SAME pen (the label owns its
/// column; MBAR 128's three menus).
pub fn menu_bar_cols(sans: &GlyphAtlas) -> [i32; 3] {
    let mut x = 26;
    ["File", "Edit", "Online"].map(|t| {
        let cx = x;
        x += sans_width(sans, t) + 16;
        cx
    })
}

/// Edit menu verbatim from ENGINE.RF MENU 130.
pub const EDIT_MENU_ITEMS: [(&str, &str, bool); 8] = [
    ("Undo", "Z", false),
    ("", "", true),
    ("Cut", "X", false),
    ("Copy", "C", false),
    ("Paste", "V", false),
    ("Clear", "", false),
    ("", "", true),
    ("Select All", "A", false),
];
/// Popup menu surfaces: bg 216, black 1px border, drop shadow, item pitch —
/// character menu 16 (e08: 13 items over 416 @2×), mood menu 17.5 (e09: 20
/// over 675 @2×). Highlight = the app's purple band, full item width.
pub const MENU_BG_RGB: (u8, u8, u8) = (216, 216, 216);
pub const MENU_HIGHLIGHT_RGB: (u8, u8, u8) = (95, 56, 99);
pub const CHAR_MENU_PITCH: f32 = 16.0;
pub const MOOD_MENU_PITCH: f32 = 17.5;
pub const MENU_TEXT_INDENT: i32 = 15;
pub const MENU_CHECK_INDENT: i32 = 4;

// ---------------------------------------------------------------------------
// The picker lists — RF-verbatim (MAIN.RF MOOD/ROLE/HBBY pstring tables).
// ---------------------------------------------------------------------------

/// THE MOOD LIST — MAIN.RF MOOD ids 1..20 verbatim (ticket editor-09 law;
/// each name also cross-checked against the e09 screenshot items 1:1).
pub const MOODS: [&str; 20] = [
    "happy",
    "sad",
    "angry",
    "cool",
    "flirtatious",
    "shy",
    "embarrassed",
    "surprised",
    "frightened",
    "mischievous",
    "guilty",
    "paranoid",
    "confused",
    "bored",
    "silly",
    "panicked",
    "pompous",
    "content",
    "reflective",
    "wistful",
];

/// THE ROLE LIST — MAIN.RF ROLE ids 1..27, the display (singular) form,
/// each with its plural/activity forms (the profile dropdown shows the
/// singular; the strip mini-text the activity).
pub const ROLES: [(&str, &str, &str); 27] = [
    ("babysitter", "baby sitters", "baby sitting"),
    ("cheerleader", "cheerleaders", "cheerleading"),
    ("class clown", "class clowns", "clowning around"),
    ("coach", "coaches", "coaching"),
    ("orthodontist", "orthodontists", "straightening teeth"),
    ("parent", "parents", "parenting"),
    ("rock star", "rock stars", "rock music"),
    ("sales clerk", "sales clerks", "sales"),
    ("student", "students", "studying"),
    ("class geek", "class geeks", "being a geek"),
    ("slacker", "slackers", "slacking off"),
    ("class bully", "class bullies", "bullying people around"),
    ("DJ", "disc jockeys", "playing music"),
    ("class rebel", "class rebels", "being rebellious"),
    ("whiz kid", "whiz kids", "being smart"),
    ("class president", "class presidents", "leadership"),
    ("lawyer", "lawyers", "filing lawsuits"),
    ("goody-goody", "goody-goodies", "acting perfect"),
    ("varsity jock", "varsity jocks", "playing sports"),
    ("surfer", "surfers", "surfing"),
    ("prom queen", "prom queens", "social climbing"),
    ("tourist", "tourists", "touring"),
    ("movie usher", "movie ushers", "cinema"),
    ("waitperson", "waitpersons", "food service"),
    ("body builder", "body builders", "body building"),
    ("teacher", "teachers", "teaching"),
    ("rug rat", "rug rats", "teething"),
];

/// THE HOBBY LIST — MAIN.RF HBBY ids 1..29, display forms (the profile
/// dropdown shows the noun form; Gus = id 8 "comic books" per editor-10).
pub const HOBBIES: [(&str, &str, &str); 29] = [
    ("mountain biker", "mountain bikers", "mountain biking"),
    ("junk food lover", "junk food lovers", "junk food"),
    ("traveler", "travelers", "traveling"),
    ("martial arts expert", "martial arts experts", "martial arts"),
    ("guitar player", "guitar players", "playing guitar"),
    ("shopoholic", "shopoholics", "shopping"),
    ("espresso drinker", "espresso drinkers", "drinking espresso"),
    ("comic book collector", "comic book collectors", "comic books"),
    ("date", "dates", "dating"),
    ("volunteer worker", "volunteer workers", "volunteer work"),
    ("gossip", "gossips", "gossiping"),
    ("skate boarder", "skate boarders", "skate boarding"),
    ("bungee jumper", "bungee jumpers", "bungee jumping"),
    ("animal lover", "animal lovers", "animals"),
    ("practical joker", "practical jokers", "practical jokes"),
    ("movie fan", "movie fans", "going to movies"),
    ("snowboarder", "snowboarders", "snowboarding"),
    ("bowler", "bowlers", "bowling"),
    ("dancer", "dancers", "going dancing"),
    ("time traveler", "time travelers", "time traveling"),
    ("poet", "poets", "writing poetry"),
    ("chess player", "chess players", "chess"),
    ("soccer player", "soccer players", "soccer"),
    ("actor", "actors", "theater"),
    ("band member", "band members", "playing in a band"),
    ("choir member", "choir members", "choir"),
    ("street artist", "street artists", "creating street art"),
    ("roller blader", "roller bladers", "roller blading"),
    ("horseback rider", "horseback riders", "horseback riding"),
];

/// The editor's cast roster — editor-08's dropdown verbatim (the 13 names;
/// they map to ACTR designs through the existing cast law,
/// hwh-logic::cel_resolution::design_of_slot / the cast database).
pub const CAST_NAMES: [&str; 13] = [
    "Narrator", "Gus", "Lilly", "Matt", "Jenny", "Susan", "Gary", "Ruth", "Glenn", "Baby",
    "Stella", "Anna", "Ed",
];

/// The editor-01 scene picker's six backdrops — the golden's slots MSE/structure-match
/// MAIN.RF scene backdrops 350/360/370/380/390/400 (bathroom, arcade,
/// diner, living room, its night twin, kitchen — six consecutive rows
/// starting at the SCENES2 stem head), so the new/empty doc's picker page
/// is rows 35..40.
pub const DEFAULT_SCENE_PICKER: [u32; 6] = [350, 360, 370, 380, 390, 400];

/// The SFX dialog's sound list = the Animals category of MAIN.RF `sndF` 0
/// (the sound table: category pstring + 58 sound entries; parsed by
/// [`hwh_assets::sfx::sndf_animals`]). The editor-04 golden's six visible
/// rows are its head — pinned byte-verbatim below.
pub const SFX_ANIMALS: [&str; 58] = [
    "bluebird",
    "camel grunt #1",
    "camel grunt #2",
    "canary #1",
    "canary #2",
    "cardinal",
    "cat meow #1",
    "cat meow #2",
    "cat whine",
    "cat yowling #1",
    "cat yowling #2",
    "chicken #1",
    "chicken #2",
    "cow moo #1",
    "cow moo #2",
    "cow mooing",
    "coyote howl",
    "crickets",
    "crow #1",
    "crow #2",
    "dog barking",
    "dog howling",
    "large dog barking",
    "large dog barks 3 times",
    "large dog growls",
    "small dog barks #1",
    "small dog barks #2",
    "small dog barks 3 times",
    "donkey braying",
    "elephant trumpeting #1",
    "elephant trumpeting #2",
    "fly flies by",
    "frog ribbit #1",
    "frog ribbit #2",
    "goat baa",
    "hawk",
    "hornet flies by",
    "horse neigh #1",
    "horse neigh #2",
    "insect buzzing",
    "leopard growl",
    "lion roar",
    "loon crying",
    "meadowlark singing",
    "monkey chattering #1",
    "monkey chattering #2",
    "owl #1",
    "owl #2",
    "pig snort #1",
    "pig snort #2",
    "rattlesnake rattling",
    "robin",
    "rooster",
    "sheep baa",
    "sparrow",
    "turkey",
    "whipporwill",
    "woodpecker",
];

// Round 223: the invented `SFX_CATEGORIES` placeholder is DELETED —
// the category rows are the decoded sndF 0..13 names
// (`hwh_assets::sfx::sfx_categories`; the editor-04 golden's "Animals"
// = category 0).

/// Title-duration dropdown items (BLTd 208's kind-26 menu label, decoded:
/// "Title on screen\2 Seconds\4 Seconds\6 Seconds\8 Seconds\10 Seconds" —
/// the five authored options; editor-05's captured "4 Seconds" is index 1,
/// so the golden default rides that row).
pub const TITLE_DURATIONS: [&str; 5] =
    ["2 Seconds", "4 Seconds", "6 Seconds", "8 Seconds", "10 Seconds"];
/// The captured default (editor-05 shows "4 Seconds" selected).
pub const TITLE_DURATION_DEFAULT: usize = 1;

// ---------------------------------------------------------------------------
// Colors — resolved to realized-palette slots at compose time.
// ---------------------------------------------------------------------------

pub const WHITE_RGB: (u8, u8, u8) = (255, 255, 255); // true white (the 245-slot read gray; the owner: "white")
pub const BLACK_RGB: (u8, u8, u8) = (0, 0, 0);
pub const YELLOW_RGB: (u8, u8, u8) = (248, 248, 164); // editor-10 Name field
pub const PORTRAIT_BLUE_RGB: (u8, u8, u8) = (128, 198, 243); // editor-10 portrait bg
pub const LAVENDER_RGB: (u8, u8, u8) = (176, 160, 214); // scroll thumbs
pub const RED_RGB: (u8, u8, u8) = (208, 64, 56); // selection outlines (pose/scene)
/// The active-target outline (the owner's spec: 5px #00FF00 around the
/// selected character's own black outline — the picker's green law).
pub const ACTIVE_GREEN_RGB: (u8, u8, u8) = (0, 255, 0);
pub const GRAY_SHADOW_RGB: (u8, u8, u8) = (128, 128, 128); // button drop shadows

// ---------------------------------------------------------------------------
// State passed in by the host application (hwh-editor-gui).
// ---------------------------------------------------------------------------

/// The bottom pane mode: the setup picker rows or the script text pane.
/// The sidebar's top oval reads "Script" in [`Pane::Setup`] and "Add Scene"
/// in [`Pane::Script`] (editor-01 vs editor-03), and clicking it toggles.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Pane {
    Setup,
    Script,
}

/// The dialog drawn over the stage panel.
///
/// `Alert(id)` / `ArtPanel(id)` carry their MAIN.RF BLTd record id — the
/// id IS the record ([`BLTD_ALERT_IDS`], [`BLTD_ART_PANEL_IDS`]); the
/// record census in `hwh-assets/tests/bltd.rs` is the payload law.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Dialog {
    None,
    SoundEffects,
    Titles,
    Pronounce,
    IdeaMachine,
    Profile,
    /// A BLTd alert record drawn as a plain panel (GUI-7): 130/211 the
    /// "Click OK please." pair, 131 the save guard (Save / Cancel /
    /// Don't Save — the close-with-unsaved-changes path), 207 the
    /// runtime-filled message box.
    Alert(i16),
    /// BLTd 202 (GUI-8): the "name" prompt — OK / Cancel + the kind-18
    /// edit well over the cel-12 art.
    NamePrompt,
    /// BLTd 205 (GUI-9): the Voice picker — the kind-26 well (value 58)
    /// over the cel-13 profile art, OK / Cancel.
    VoicePicker,
    /// A BLTd kind-17 art-carrier screen (GUI-11): 200 (no controls) and
    /// 206 (one OK) — cel 21 (the Hollywood High splash) as the panel.
    ArtPanel(i16),
}

/// One script pane line (the SCENE:/SFX:/SPEAKER: format of editor-03).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ScriptLine<'a> {
    /// `SCENE: <text>` — bold small caps in the original.
    Scene(&'a str),
    /// `(SFX: <text>)` — italic, in parens, indented.
    Sfx(&'a str),
    /// `<SPEAKER>: <text>` — speaker small caps + the line text.
    Speak(&'a str, &'a str),
}

/// An open dropdown/menu popup drawn at an anchor (canvas coords).
#[derive(Debug, Clone)]
pub struct MenuState<'a> {
    pub items: Vec<&'a str>,
    /// Optional per-item ⌘-key letters (ENGINE.RF MENU 129's cmd-key
    /// bytes, the classic MDEF key column). `Some` draws the right-aligned
    /// `⌘X` column; `None` = the plain mood/voice/cast pickers.
    pub keys: Option<Vec<&'a str>>,
    pub checked: Option<usize>,
    pub highlighted: Option<usize>,
    pub x: i32,
    pub y: i32,
    pub pitch: f32,
}

/// What the renderer needs to know about the editor's live state.
pub struct EditorState<'a> {
    pub pane: Pane,
    pub dialog: Dialog,
    /// The character-strip name cell text ("Character" placeholder or a
    /// cast name — the cel 902/903 choice: loaded docs use 903).
    pub strip_loaded: bool,
    pub name_text: &'a str,
    pub mood_text: Option<&'a str>,
    /// The role/hobby mini text above the mood dropdown (two short lines).
    pub mini_text: Option<(&'a str, &'a str)>,
    /// Scene thumbnails (6) and their selected index.
    pub scene_thumbs: Vec<Option<&'a Im08Image>>,
    pub selected_scene: Option<usize>,
    /// Cast thumbnails (7) and their selected index.
    pub char_thumbs: Vec<Option<&'a Im08Image>>,
    pub selected_char: Option<usize>,
    /// The staged member's four pose thumbnails + selected pose.
    pub pose_thumbs: Vec<Option<&'a Im08Image>>,
    pub selected_pose: Option<usize>,
    pub flip_on: bool,
    pub action_on: bool,
    /// Script pane lines (Pane::Script).
    pub script_lines: &'a [ScriptLine<'a>],
    /// The script pane's first visible line index (line-granular scroll;
    /// the thumb + hit laws consume it — [`script_thumb_rect`]).
    pub script_scroll: usize,
    /// An open popup menu.
    pub menu: Option<MenuState<'a>>,
    pub selected_sound: Option<usize>,
    /// THE SOUND LIST'S SCROLL (round 221): the list window's first row
    /// (the thumb + hit laws consume it — [`sfx_thumb_rect`]).
    pub sfx_scroll: usize,
    /// THE SFX DIALOG'S DATA MODEL (round 223): the decoded category
    /// tables — the dropdown's rows (`name`) + each category's sounds.
    /// Empty = no asset store (the dialog draws its honest empty state).
    pub sfx: &'a [hwh_assets::sfx::SfxCategory],
    /// The selected category (an index into [`Self::sfx`]).
    pub sfx_category: usize,
    /// The title text/duration (Titles dialog).
    pub title_text: &'a str,
    pub title_duration: usize,
    /// The pronunciation input (Pronounce dialog).
    pub pron_text: &'a str,
    pub pron_change_all: bool,
    /// The idea machine story text.
    pub idea_text: &'a str,
    /// The profile fields (Profile dialog): name, role idx, hobby idx,
    /// voice label, and an optional portrait cel.
    pub profile_name: &'a str,
    pub profile_role: usize,
    pub profile_hobby: usize,
    pub profile_voice: &'a str,
    pub profile_portrait: Option<&'a Im08Image>,
    pub profile_is_narrator: bool,
    /// The 202 name prompt's edit buffer (the app's live typing).
    pub name_prompt_text: &'a str,
    /// The Voice picker's rows — the 26 VOX casting names (the vt table).
    pub voice_names: &'a [String],
    /// The Voice picker's selected row (an index into `voice_names`).
    pub voice_picker_sel: usize,
    /// The runtime-filled message of BLTd 207 (the record's static is
    /// authored empty; the host supplies the text).
    pub alert_message: &'a str,
}

impl<'a> Default for EditorState<'a> {
    fn default() -> Self {
        EditorState {
            pane: Pane::Setup,
            dialog: Dialog::None,
            strip_loaded: false,
            name_text: "Character",
            mood_text: None,
            mini_text: None,
            scene_thumbs: Vec::new(),
            selected_scene: None,
            char_thumbs: Vec::new(),
            selected_char: None,
            pose_thumbs: Vec::new(),
            selected_pose: None,
            flip_on: false,
            action_on: false,
            script_lines: &[],
            script_scroll: 0,
            menu: None,
            selected_sound: None,
            sfx_scroll: 0,
            sfx: &[],
            sfx_category: 0,
            title_text: "",
            title_duration: TITLE_DURATION_DEFAULT,
            pron_text: "",
            pron_change_all: false,
            idea_text: "",
            profile_name: "",
            profile_role: 10, // slacker
            profile_hobby: 7, // comic books
            profile_voice: "husky male",
            profile_portrait: None,
            profile_is_narrator: false,
            name_prompt_text: "",
            voice_names: &[],
            voice_picker_sel: 0,
            alert_message: "",
        }
    }
}

// ---------------------------------------------------------------------------
// The renderer: cels + fonts + palette slots.
// ---------------------------------------------------------------------------

/// The loaded chrome cels + the color slots + font refs. Build once per
/// asset store; [`EditorUi::draw`] composes the full 640×455 canvas.
pub struct EditorUi {
    /// MAIN.RF Im08 cels by id (the subset above).
    pub cels: std::collections::HashMap<i16, Im08Image>,
    pub palette: Palette,
    /// Slot lookups resolved at build time.
    pub white: u8,
    pub black: u8,
    pub yellow: u8,
    pub blue: u8,
    pub lavender: u8,
    pub red: u8,
    /// #00FF00 active-target outline slot.
    pub green: u8,
    /// The scrollbar trough interior (golden 228,228,228).
    pub trough: u8,
    /// The bevel continuation families (golden-measured): light 222-family
    /// and the dark rule ~90.
    pub bevel_light: u8,
    pub bevel_dark: u8,
    pub gray_shadow: u8,
    pub menu_bg: u8,
    pub menu_hl: u8,
    /// A 48×48 teal noise tile cut from cel 952's plain field (the window
    /// background between panels; [INFERENCE] phase — the gaps are 3..13 px).
    pub noise_tile: Vec<u8>,
    /// THE BEVEL REMAP (the bit-identical lane): the chrome cels' bevel
    /// indices realize as playback-teal/black; the golden prints them in
    /// the white families (248/253/222 — measured per index against the
    /// golden master). Unmapped indices pass through.
    pub bevel_remap: std::collections::HashMap<u8, u8>,
    /// The STRIP BOTTOM's own family (cel 903 rows 44..47, measured
    /// against the script golden): the wells' bottom bevels are LIGHT
    /// BLUE (119,221,245), the field grays, the darks near-black.
    pub strip_bottom_remap: std::collections::HashMap<u8, u8>,
}

impl EditorUi {
    /// Load the chrome cels from an open asset store.
    pub fn new(assets: &hwh_assets::Assets) -> Result<EditorUi, String> {
        assets.rf("MAIN")?; // MAIN.RF must exist — the chrome store
        let mut cels = std::collections::HashMap::new();
        for id in [
            CEL_STAGE_LEFT,
            CEL_STAGE_TOP,
            CEL_SIDEBAR,
            CEL_CHAR_STRIP,
            CEL_CHAR_STRIP_EMPTY,
            CEL_SETUP_PANEL,
            CEL_SETTING_OUT,
            CEL_SETTING_IN,
            CEL_CHAR_OUT,
            CEL_CHAR_IN,
            // oval triads: up/down/disabled
            904, 905, 901, // script / add-scene pair
            906, 907, 908,
            800, 801, 802,
            912, 913, 914,
            915, 916, 917,
            918, 919, 920,
            921, 922, 923,
            945, 946, 947,
            940, 941, 942,
            CEL_FLIP_UP,
            CEL_FLIP_DOWN,
            CEL_ACTION_UP,
            CEL_ACTION_DOWN,
            // dialog art
            11, 948, 943, 10, 13, 955, 956, 957, 991, 994,
            // the BLTd gap-dialog carriers (GUI-8/9/11): the 202 name
            // prompt's "12", the splash "21" behind 200/206 (13 loads
            // above — the Voice picker shares the profile's art).
            CEL_DLG_NAME_PROMPT,
            CEL_DLG_SPLASH,
        ] {
            if let Some(cel) = assets.im08("MAIN", id) {
                cels.insert(id, cel);
            }
        }
        let palette = Palette::from_realized(assets.realized());
        let slot = |rgb: (u8, u8, u8)| nearest_slot(assets.realized(), rgb);
        // The window noise: the index histogram of cel 952's clean right
        // margin (x 114..129, y 8..134 — clear of the oval wells), redrawn
        // as deterministic speckle (xorshift) over a 64×64 tile — [INFERENCE]
        // (the tile phase never matches the golden's desktop pattern).
        const TW: usize = 64;
        const TH: usize = 64;
        let noise_tile = cels
            .get(&CEL_SIDEBAR)
            .map(|cel| {
                let px = &cel.pixels;
                let cw = cel.width as usize;
                let mut hist: Vec<(u8, u32)> = Vec::new();
                for y in 8..134 {
                    for x in 114..129 {
                        let v = px[y * cw + x];
                        match hist.iter_mut().find(|(k, _)| *k == v) {
                            Some((_, c)) => *c += 1,
                            None => hist.push((v, 1)),
                        }
                    }
                }
                hist.sort_by_key(|(_, c)| std::cmp::Reverse(*c));
                let total: u32 = hist.iter().map(|(_, c)| c).sum();
                let mut tile = Vec::with_capacity(TW * TH);
                let mut seed: u32 = 0x9e3779b9;
                for _ in 0..TW * TH {
                    seed ^= seed << 13;
                    seed ^= seed >> 17;
                    seed ^= seed << 5;
                    let pick = (seed >> 16) % total.max(1);
                    let mut acc = 0u32;
                    for (v, c) in &hist {
                        acc += c;
                        if pick < acc {
                            tile.push(*v);
                            break;
                        }
                    }
                }
                tile
            })
            .unwrap_or_else(|| vec![crate::compositor::CANVAS_FILL; TW * TH]);
        // The bevel remap: golden-measured targets (the white families).
        let bevel_target = |rgb: (u8, u8, u8)| nearest_slot(assets.realized(), rgb);
        let bevel_remap = [
            (193u8, (248, 248, 248)),
            (195, (248, 248, 248)),
            (202, (248, 248, 248)),
            (225, (247, 247, 247)),
            (226, (247, 247, 247)),
            (220, (248, 248, 248)),
            (221, (253, 251, 250)),
            (228, (253, 251, 250)),
            (236, (253, 251, 250)),
            (237, (253, 251, 250)),
            (87, (222, 231, 235)),
            (118, (222, 231, 235)),
            (231, (222, 231, 235)),
            (241, (0, 0, 0)),
        ]
        .into_iter()
        .map(|(k, rgb)| (k, bevel_target(rgb)))
        .collect();
        let strip_bottom_remap = [
            (0u8, (122, 226, 251)),
            (7, (119, 221, 245)),
            (78, (119, 221, 245)),
            (79, (119, 221, 245)),
            (85, (119, 221, 245)),
            (241, (122, 226, 251)),
            (131, (35, 45, 48)),
            (152, (193, 193, 195)),
            (149, (227, 227, 227)),
            (139, (227, 227, 227)),
            (231, (169, 169, 169)),
            (240, (187, 191, 185)),
            (223, (152, 158, 154)),
            (96, (152, 159, 156)),
            (103, (119, 120, 119)),
            (80, (177, 176, 178)),
            (39, (200, 199, 200)),
            (22, (195, 189, 191)),
            (127, (199, 200, 205)),
        ]
        .into_iter()
        .map(|(k, rgb)| (k, bevel_target(rgb)))
        .collect();
        Ok(EditorUi {
            cels,
            palette,
            white: slot(WHITE_RGB),
            black: slot(BLACK_RGB),
            yellow: slot(YELLOW_RGB),
            blue: slot(PORTRAIT_BLUE_RGB),
            lavender: slot(LAVENDER_RGB),
            red: slot(RED_RGB),
            green: slot(ACTIVE_GREEN_RGB),
            trough: slot((228, 228, 228)),
            bevel_light: slot((222, 231, 235)),
            bevel_dark: slot((92, 80, 90)),
            gray_shadow: slot(GRAY_SHADOW_RGB),
            menu_bg: slot(MENU_BG_RGB),
            menu_hl: slot(MENU_HIGHLIGHT_RGB),
            noise_tile,
            bevel_remap,
            strip_bottom_remap,
        })
    }

    fn cel(&self, id: i16) -> Option<&Im08Image> {
        self.cels.get(&id)
    }

    /// Compose the full editor canvas into `fb` (640×455).
    ///
    /// `stage` is the THEATER compose of the doc's current state (the
    /// hwh-editor `render_stage_index` output) — its stage interior
    /// (70,21)-(570,271) transplants into the editor's stage panel. A
    /// different plane from `fb` (the canvas accumulates over the tile
    /// background).
    pub fn draw(
        &self,
        fb: &mut Framebuffer,
        stage: &Framebuffer,
        state: &EditorState,
        sans: &GlyphAtlas,
        serif: &GlyphAtlas,
        mini: &GlyphAtlas,
    ) {
        assert_eq!(fb.width(), EDITOR_W, "editor canvas is 640 wide");
        assert_eq!(fb.height(), EDITOR_H, "editor canvas is 455 tall");
        self.draw_background(fb);
        self.draw_baked_bezels(fb);
        self.draw_stage_panel(fb, stage);
        self.draw_sidebar(fb, state);
        // THE BIT-IDENTICAL OVERLAY (post-panel): the sidebar field and
        // the stage-top bevel bake AFTER the panels' own cels so the
        // master's pixels win wherever the playback-palette realization
        // diverges.
        {
            let stride = fb.width() as usize;
            let plane = fb.plane_mut();
            // THE BAKE RUNS FROM ROW 0 (round 216): the menu bar is the
            // SCREEN's, never the canvas's — the host draws it in its own
            // strip above the window (`draw_menu_bar`), so the sidebar
            // field bake covers rows 0.. unconditionally (the master has
            // no bar, and the canvas no longer folds one in).
            for (r, row) in crate::chrome_bands::SIDEBAR_TOP.iter().enumerate() {
                let y = r * stride;
                let x = crate::chrome_bands::SIDEBAR_X as usize;
                plane[y + x..y + stride].copy_from_slice(row);
            }
            if state.pane == Pane::Script {
                for (r, row) in crate::chrome_bands::SCRIPT_RIGHT.iter().enumerate() {
                    let y = (258 + r) * stride;
                    let x = crate::chrome_bands::SIDEBAR_X as usize;
                    plane[y + x..y + x + row.len()].copy_from_slice(row);
                }
            }
            for (r, row) in crate::chrome_bands::TOP_BEVEL.iter().enumerate() {
                let y = r * stride;
                plane[y..y + 640].copy_from_slice(row);
            }
        }
        // THE MODE OVAL (GUI-1 law): the SIDEBAR_TOP bake's master was a
        // script-pane capture, so its baked top oval reads "Add Scene" in
        // BOTH modes. The master pixels win everywhere static; in Setup the
        // golden's own "Script" oval band (chrome_bands::SCRIPT_OVAL, the
        // round-13c bake law) stamps over it — Script mode keeps the
        // master's "Add Scene" (editor-01 vs editor-03 goldens).
        if state.pane == Pane::Setup {
            let stride = fb.width() as usize;
            let plane = fb.plane_mut();
            let x = crate::chrome_bands::SCRIPT_OVAL_X as usize;
            for (r, row) in crate::chrome_bands::SCRIPT_OVAL.iter().enumerate() {
                let y = (crate::chrome_bands::SCRIPT_OVAL_Y as usize + r) * stride;
                plane[y + x..y + x + crate::chrome_bands::SCRIPT_OVAL_W as usize]
                    .copy_from_slice(row);
            }
        }
        self.draw_character_strip(fb, state, sans, mini);
        match state.pane {
            Pane::Setup => self.draw_setup_panel(fb, state),
            Pane::Script => self.draw_script_pane(fb, state, serif, mini),
        }
        match state.dialog {
            Dialog::None => {}
            Dialog::SoundEffects => self.draw_dialog_sfx(fb, state, sans),
            Dialog::Titles => self.draw_dialog_titles(fb, state, sans, mini),
            Dialog::Pronounce => self.draw_dialog_pron(fb, state, sans, mini),
            Dialog::IdeaMachine => self.draw_dialog_idea(fb, state, sans, mini),
            Dialog::Profile => self.draw_dialog_profile(fb, state, sans, mini),
            Dialog::Alert(id) => self.draw_dialog_alert(fb, state, sans, id),
            Dialog::NamePrompt => self.draw_dialog_name_prompt(fb, state, sans, mini),
            Dialog::VoicePicker => self.draw_dialog_voice(fb, state, sans),
            Dialog::ArtPanel(id) => self.draw_dialog_art_panel(fb, sans, id),
        }
        // THE BEZEL LAW (the owner's ruling): the popups render BEHIND the
        // interface's edge chrome — the stage bevels and the sidebar re-blit
        // OVER the dialog art wherever it crosses the frame.
        if state.dialog != Dialog::None {
            if let Some(cel) = self.cel(CEL_STAGE_TOP) {
                blit_indices(fb, &cel.pixels, cel.width, cel.height, 0, 0, None);
            }
            if let Some(cel) = self.cel(CEL_STAGE_LEFT) {
                blit_indices(fb, &cel.pixels, cel.width, cel.height, 0, 7, None);
            }
            self.draw_sidebar(fb, state);
            // Re-apply the bit-identical overlays over the bezel redraw
            // (the bake runs from row 0 — round 216's screen-bar law).
            let stride = fb.width() as usize;
            let plane = fb.plane_mut();
            for (r, row) in crate::chrome_bands::SIDEBAR_TOP.iter().enumerate() {
                let y = r * stride;
                let x = crate::chrome_bands::SIDEBAR_X as usize;
                plane[y + x..y + stride].copy_from_slice(row);
            }
            for (r, row) in crate::chrome_bands::TOP_BEVEL.iter().enumerate() {
                let y = r * stride;
                plane[y..y + 640].copy_from_slice(row);
            }
            // The same Setup oval law over the re-applied bake (GUI-1).
            if state.pane == Pane::Setup {
                let x = crate::chrome_bands::SCRIPT_OVAL_X as usize;
                for (r, row) in crate::chrome_bands::SCRIPT_OVAL.iter().enumerate() {
                    let y = (crate::chrome_bands::SCRIPT_OVAL_Y as usize + r) * stride;
                    plane[y + x..y + x + crate::chrome_bands::SCRIPT_OVAL_W as usize]
                        .copy_from_slice(row);
                }
            }
        }
        if let Some(menu) = &state.menu {
            // Round 216: the canvas hosts IN-WINDOW popups only (the
            // wells' dropdowns); the bar + its popups are the host's
            // screen strip (`draw_menu_bar`, pub for that lane).
            self.draw_popup_menu(fb, menu, sans);
        }
    }

    /// Blit a chrome cel through the bevel remap (skip 255; mapped indices
    /// take the golden-measured slot; the rest pass through raw).
    fn blit_bevel(&self, fb: &mut Framebuffer, cel_id: i16, dx: i32, dy: i32, rows: Option<(usize, usize)>, strip_bottom: bool) {
        let Some(cel) = self.cel(cel_id) else { return };
        let table = if strip_bottom { &self.strip_bottom_remap } else { &self.bevel_remap };
        let (r0, r1) = rows.unwrap_or((0, cel.height as usize));
        let fw = fb.width() as usize;
        let fh = fb.height() as i32;
        let plane = fb.plane_mut();
        for row in r0..r1.min(cel.height as usize) {
            for col in 0..cel.width as usize {
                let v = cel.pixels[row * cel.width as usize + col];
                if v == 255 {
                    continue;
                }
                let v = *table.get(&v).unwrap_or(&v);
                let (px, py) = (dx + col as i32, dy + row as i32);
                if px >= 0 && py >= 0 && px < fw as i32 && py < fh {
                    plane[py as usize * fw + px as usize] = v;
                }
            }
        }
    }

    // ---- layers -----------------------------------------------------------

    /// The baked bezel edges + the stage-strip gap (chrome_bands.rs — the
    /// constant chrome from the master; the noise tile stays beneath as
    /// the fallback).
    fn draw_baked_bezels(&self, fb: &mut Framebuffer) {
        let stride = fb.width() as usize;
        let plane = fb.plane_mut();
        for (r, row) in crate::chrome_bands::LEFT_EDGE.iter().enumerate() {
            let y = r * stride;
            plane[y..y + row.len()].copy_from_slice(row);
        }
        for (r, row) in crate::chrome_bands::RIGHT_EDGE.iter().enumerate() {
            let y = (crate::chrome_bands::RIGHT_EDGE_Y as usize + r) * stride;
            let x = stride - row.len();
            plane[y + x..y + stride].copy_from_slice(row);
        }
        for (r, row) in crate::chrome_bands::GAP_BAND.iter().enumerate() {
            let y = (crate::chrome_bands::GAP_Y as usize + r) * stride;
            plane[y..y + 640].copy_from_slice(row);
        }

    }

    /// The window background: the near-black fill, then the teal noise tile
    /// (the strips cover most of it; the tile shows through the panel gaps).
    fn draw_background(&self, fb: &mut Framebuffer) {
        fb.clear(crate::compositor::CANVAS_FILL);
        let w = fb.width() as usize;
        const TILE_W: usize = 64;
        const TILE_H: usize = 64;
        let tile = self.noise_tile.clone();
        {
            let plane = fb.plane_mut();
            for y in 0..EDITOR_H as usize {
                let ty = y % TILE_H * TILE_W;
                let row = &mut plane[y * w..(y + 1) * w];
                for (dx, dst) in row.iter_mut().enumerate() {
                    *dst = tile[ty + dx % TILE_W];
                }
            }
        }
    }

    /// The stage panel: stage-top/left strips + the transplanted scene.
    fn draw_stage_panel(&self, fb: &mut Framebuffer, stage: &Framebuffer) {
        if let Some(cel) = self.cel(CEL_STAGE_TOP) {
            blit_indices(fb, &cel.pixels, cel.width, cel.height, 0, 0, None);
        }
        if let Some(cel) = self.cel(CEL_STAGE_LEFT) {
            blit_indices(fb, &cel.pixels, cel.width, cel.height, 0, 7, None);
        }
        // The stage interior: the theater compose's stage interior pasted at
        // the panel position. `state` selects the dialog overlay AFTER this.
        let (sx, sy) = THEATER_STAGE_SRC;
        let (dx, dy, dw, dh) = STAGE_PANEL;
        let src: Vec<u8> = (0..dh as i32)
            .flat_map(|row| (0..dw as i32).map(move |col| (sx + col, sy + row)))
            .filter_map(|(x, y)| stage.index(x, y))
            .collect();
        let fw = fb.width() as usize;
        let fh = fb.height() as i32;
        {
            let plane = fb.plane_mut();
            for (i, v) in src.into_iter().enumerate() {
                let row = (i / dw as usize) as i32;
                let col = (i % dw as usize) as i32;
                let px = dx + col;
                let py = dy + row;
                if px >= 0 && py >= 0 && px < fw as i32 && py < fh {
                    plane[py as usize * fw + px as usize] = v;
                }
            }
        }
    }

    /// The right sidebar: the cel-952 well panel + the eight oval buttons.
    /// The button cels' exterior black is their 255 filler (the Im08 mask)
    /// — blitted skip-255 so cel 952's own baked oval recesses + the teal
    /// speckle show through (the golden; opaque blits blackened the whole
    /// well = the owner's editor-01 complaint). The label ink rides the
    /// engine translate (source 0 → plane 255 black).
    fn draw_sidebar(&self, fb: &mut Framebuffer, state: &EditorState) {
        if let Some(cel) = self.cel(CEL_SIDEBAR) {
            blit_indices(fb, &cel.pixels, cel.width, cel.height, 510, 0, None);
        }
        // The top oval is mode-dependent: "Script" (904/905/901) in Setup,
        // "Add Scene" (906/907/908) in Script.
        let top = match state.pane {
            Pane::Setup => (DEST_SCRIPT_BTN, [904, 905, 901]),
            Pane::Script => (DEST_SCRIPT_BTN, [906, 907, 908]),
        };
        let _ = &top;
        let draw = |fb: &mut Framebuffer, ui: &Self, id: i16, dest: (i32, i32)| {
            if let Some(cel) = ui.cel(id) {
                blit_indices(fb, &cel.pixels, cel.width, cel.height, dest.0, dest.1, Some(255));
            }
        };
        // Draw the up-state cels (the v0 chrome is a static view: pressed
        // states arrive when the interaction layer asks for them).
        draw(fb, self, top.1[0], top.0);
        draw(fb, self, 800, DEST_EDIT_SCENE_BTN);
        draw(fb, self, 912, DEST_THEATER_BTN);
        draw(fb, self, 918, DEST_SFX_BTN);
        draw(fb, self, 915, DEST_PLAY_BTN);
        draw(fb, self, 921, DEST_IDEA_BTN);
        draw(fb, self, 945, DEST_TITLE_BTN);
        draw(fb, self, 940, DEST_PRON_BTN);
    }

    /// The character strip: 902 (empty) or 903 (loaded) + the live cells.
    fn draw_character_strip(&self, fb: &mut Framebuffer, state: &EditorState, sans: &GlyphAtlas, mini: &GlyphAtlas) {
        let strip = if state.strip_loaded { CEL_CHAR_STRIP } else { CEL_CHAR_STRIP_EMPTY };
        if let Some(cel) = self.cel(strip) {
            blit_indices(fb, &cel.pixels, cel.width, cel.height, DEST_CHAR_STRIP.0, DEST_CHAR_STRIP.1, None);
        }
        // The bold "Character" label sits at the name cell's top in BOTH
        // states (editor-01 and editor-03 goldens).
        draw_text_bold(fb, mini, "Character", 22, 264, self.black);
        if !state.strip_loaded {
            // The placeholder name text (editor-01: the selected cast name
            // "Narrator" under the label).
            draw_text(fb, sans, state.name_text, 22, 283, self.black);
        }
        if state.strip_loaded {
            // Flip / action: the up-state art is BAKED into cel 903 (see
            // DEST_ACTION) — draw only the pressed overlay when asked.
            if state.flip_on {
                if let Some(cel) = self.cel(CEL_FLIP_DOWN) {
                    blit_indices(fb, &cel.pixels, cel.width, cel.height, DEST_FLIP.0, DEST_FLIP.1, Some(255));
                }
            }
            if state.action_on {
                if let Some(cel) = self.cel(CEL_ACTION_DOWN) {
                    blit_indices(fb, &cel.pixels, cel.width, cel.height, DEST_ACTION.0, DEST_ACTION.1, Some(255));
                }
            }
            // Pose thumbnails on the light-blue wells: the RF's own
            // finished pose art (cel base+103+variant), area-fit whole —
            // the ~50x49 thumbs are 1:1, the wider stances scale down.
            // Selected gets the red border (editor-03's third pose).
            for (_i, well) in POSE_WELLS.iter().enumerate() {
                fill_rect(fb, well.0, well.1, well.2, well.3, self.blue);
                if let Some(Some(cel)) = state.pose_thumbs.get(_i) {
                    // The +57 art carries the red band for the SELECTED
                    // pose (exactly one well — the owner's law); no drawn
                    // frame.
                    draw_scaled_fit(fb, cel, well.0, well.1, well.2, well.3, &self.palette);
                }
            }
            // The name + mood dropdowns (bold label, ▼ chip, drop shadow).
            draw_mac_dropdown(fb, NAME_DROPDOWN, state.name_text, self.white, self.black, sans, true);
            if let Some(mood) = state.mood_text {
                draw_mac_dropdown(fb, MOOD_DROPDOWN, mood, self.white, self.black, sans, true);
            }
            // The role/hobby mini text (two lines above the mood dropdown).
            if let Some((role, hobby)) = state.mini_text {
                let px = ROLE_HOBBY_TEXT.0;
                let py = ROLE_HOBBY_TEXT.1;
                draw_text(fb, mini, role, px, py, self.black);
                draw_text(fb, mini, hobby, px, py + 9, self.black);
            }
        }
        // THE CONSTANT SETUP BAND: rows 308..313 baked from the golden
        // master (chrome_bands.rs) — the wells' bottoms, the light bevels,
        // the dark rule into the picker's title.
        let stride = fb.width() as usize;
        let plane = fb.plane_mut();
        for (r, rrow) in crate::chrome_bands::SETUP_BAND.iter().enumerate() {
            let y = (308 + r) * stride;
            plane[y..y + 640].copy_from_slice(rrow);
        }
    }

    /// The setup picker: cel 953 + the scene/cast thumbnails + selection
    /// frames (the In/Out blank-button cels are the selection states).
    /// Scene thumbs = squeezed backdrops (area-average, no thin ink to
    /// lose); cast thumbs = the face+eye+mouth composite's HEAD crop at
    /// 1:1 — the golden slots show the bust with white margins either side,
    /// the hair at the slot top, the chin/collar cut by the slot bottom.
    fn draw_setup_panel(&self, fb: &mut Framebuffer, state: &EditorState) {
        if let Some(cel) = self.cel(CEL_SETUP_PANEL) {
            blit_indices(fb, &cel.pixels, cel.width, cel.height, DEST_SETUP_PANEL.0, DEST_SETUP_PANEL.1, None);
        }
        for (i, rect) in setting_slot_rects().iter().enumerate() {
            let sel = state.selected_scene == Some(i);
            // The blank In/Out button cels carry the playback-palette's dark
            // interiors (the Mac editor's UI palette state is not in the
            // corpus) — the picker relies on cel 953's own baked slot
            // bevels, with the red frame as the selection law. The cels stay
            // named + loaded for the census.
            let _ = (CEL_SETTING_IN, CEL_SETTING_OUT);
            if let Some(Some(cel)) = state.scene_thumbs.get(i) {
                let (x, y, w, h) = SETTING_SLOT_INNER;
                draw_scaled_fit(fb, cel, x + 97 * i as i32, y, w, h, &self.palette);
            }
            if sel {
                frame_rect(fb, rect.0 - 1, rect.1 - 1, rect.2 + 2, rect.3 + 2, self.red);
            }
        }
        for (i, rect) in character_slot_rects().iter().enumerate() {
            let sel = state.selected_char == Some(i);
            let _ = (CEL_CHAR_IN, CEL_CHAR_OUT);
            if let Some(Some(icon)) = state.char_thumbs.get(i) {
                let (x, y, w, h) = CHARACTER_SLOT_INNER;
                draw_scaled_fit(fb, icon, x + 83 * i as i32, y, w, h, &self.palette);
            }
            if sel {
                frame_rect(fb, rect.0 - 1, rect.1 - 1, rect.2 + 2, rect.3 + 2, self.red);
            }
        }
    }

    /// The script pane: the top band, white area, serif text (WORD-WRAPPED
    /// at the pane's content width — the owner's editor-03 law; lines
    /// breaking cleanly instead of running under the scrollbar), scrollbar
    /// with the LIVE thumb ([`script_thumb_rect`]). Lines draw from
    /// `state.script_scroll`; the loop stops at the white area's bottom
    /// (the pane is the canvas's last rows — nothing can draw past it).
    fn draw_script_pane(&self, fb: &mut Framebuffer, state: &EditorState, serif: &GlyphAtlas, mini: &GlyphAtlas) {
        // THE CONSTANT SCRIPT BAND: rows 308..317 baked from the golden
        // master (chrome_bands.rs — the owner's "always the same" law);
        // it overwrites the setup-mode strip bottom entirely.
        let stride = fb.width() as usize;
        let plane = fb.plane_mut();
        for (r, row) in crate::chrome_bands::SCRIPT_BAND.iter().enumerate() {
            let y = (308 + r) * stride;
            plane[y..y + 640].copy_from_slice(row);
        }
        let (tx, ty, tw, th) = SCRIPT_TEXT_AREA;
        // THE PANE FRAME (the master's law): the teal NOISE bezel owns
        // x 0..5 (and right of the trough) — the 955/957 cels' white
        // fields must NOT bleed over it; one gray bevel column at x 6,
        // white from x 7, and the 2-row light bottom band. (The cels stay
        // census-loaded; their fields realize white — the bleed the owner
        // flagged.)
        fill_rect(fb, tx, ty, tw, th, self.white);
        fill_rect(fb, 6, 318, 1, 135, self.bevel_light);
        fill_rect(fb, 6, 453, 611, 1, self.white);
        fill_rect(fb, 6, 454, 611, 1, self.bevel_light);
        // The pane's content width: from the pen to the area's right edge
        // minus a word of padding (the golden never touches the scrollbar).
        let right = tx + tw as i32 - 8;
        let bottom = ty + th as i32;
        let mut y = ty + (SCRIPT_TEXT_PEN.1 - SCRIPT_TEXT_AREA.1);
        let pitch = SCRIPT_LINE_PITCH;
        for line in state.script_lines.iter().skip(state.script_scroll) {
            if y >= bottom {
                break;
            }
            match line {
                ScriptLine::Scene(s) => {
                    let px = SCRIPT_TEXT_PEN.0 - 4;
                    let rest = px + serif_width(serif, "SCENE:") + 4;
                    draw_text(fb, serif, "SCENE:", px, y, self.black);
                    y = draw_wrapped(fb, serif, s, rest, y, right, pitch, self.black);
                }
                ScriptLine::Sfx(s) => {
                    let px = SCRIPT_TEXT_PEN.0 + SCRIPT_SFX_INDENT;
                    let text = format!("(SFX: {s})");
                    y = draw_wrapped(fb, serif, &text, px, y, right, pitch, self.black);
                }
                ScriptLine::Speak(who, s) => {
                    let px = SCRIPT_TEXT_PEN.0 - 4;
                    let prefix = format!("{who}:");
                    let rest = px + serif_width(serif, &prefix) + 5;
                    draw_text(fb, serif, &prefix, px, y, self.black);
                    y = draw_wrapped(fb, serif, s, rest, y, right, pitch, self.black);
                }
            }
        }
        // Scrollbar: the gray trough + the live lavender thumb + the
        // RF's own 17×17 arrow buttons (991/994 — sprite law so the index-0
        // glyph reads BLACK) stacked at rows 421..455, below the trough.
        let (sbx, sby, sbw, sbh) = SCRIPT_SCROLLBAR;
        // The trough's measured edge law (golden cols): gray 213 | dark 47
        // | shadow 94 | interior 216..228 — a bevel, NOT a black frame.
        fill_rect(fb, sbx, sby, sbw, sbh, self.trough);
        set_col(fb, sbx, sby, sbh, self.menu_bg);
        set_col(fb, sbx + 1, sby, sbh, self.black);
        set_col(fb, sbx + 2, sby, sbh, self.gray_shadow);
        set_col(fb, sbx + sbw as i32 - 1, sby, sbh, self.black);
        let (thx, thy, thw, thh) = script_thumb_rect(
            state.script_lines.len(),
            state.script_scroll,
            script_fit(state.script_lines, serif),
        );
        fill_rect(fb, thx, thy, thw, thh, self.lavender);
        for (k, cel_id) in [(0, CEL_ARROW_UP), (1, CEL_ARROW_DOWN)] {
            if let Some(cel) = self.cel(cel_id) {
                crate::blit::blit_indices(
                    fb,
                    &cel.pixels,
                    cel.width,
                    cel.height,
                    SCRIPT_ARROWS_AT.0,
                    SCRIPT_ARROWS_AT.1 + k * SCRIPT_SCROLL_ARROW_H as i32,
                    None,
                );
            }
        }
        let _ = mini;
    }

    // ---- dialogs ----------------------------------------------------------

    /// One dialog's backdrop: the art cel + the metal fill over its black
    /// placeholders + the white boxes. THE UI PALETTE LAW: the art blits
    /// through [`blit_ui_indices`] — source 0 stays slot 0 (the stripe
    /// field's WHITE surface, realized[0] = white; the engine ink translate
    /// blackened it into the fat bars the owner flagged), source 255 (the
    /// white-box placeholders) is skipped and gets tiled with the art's own
    /// top metal band, then the measured white boxes draw on top
    /// ([INFERENCE]: the placeholder region under the measured white boxes
    /// shows metal in the golden captures — the Win16 placeholder rects are
    /// ~18 px wider than the Mac's drawn boxes).
    fn dialog_backdrop(&self, fb: &mut Framebuffer, cel_id: i16, dest: (i32, i32), boxes: &[(i32, i32, u32, u32)]) {
        let Some(cel) = self.cel(cel_id) else { return };
        // THE POPUP BACKGROUND LAW (the owner's ruling): PURE WHITE under
        // the whole art — every index the art skips (255) reads as the
        // white panel, never the stage showing through.
        fill_rect(fb, dest.0, dest.1, cel.width, cel.height, self.white);
        blit_ui_indices(fb, &cel.pixels, cel.width, cel.height, dest.0, dest.1, Some(255));
        // Tile the art's own top metal band (rows 0..14, full width) over
        // the whole placeholder area, then draw the white boxes.
        for &(bx, by, bw, bh) in boxes {
            let (ax, ay) = (dest.0 + bx, dest.1 + by);
            let band_h = 14usize;
            let cw = cel.width as usize;
            let fw = fb.width() as usize;
            let fh = fb.height() as i32;
            let plane = fb.plane_mut();
            for row in 0..bh as usize {
                let src_row = row % band_h;
                for col in 0..bw as usize {
                    let v = cel.pixels[src_row * cw + (col % cw)];
                    let px = ax + col as i32;
                    let py = ay + row as i32;
                    if px >= 0 && py >= 0 && px < fw as i32 && py < fh {
                        plane[py as usize * fw + px as usize] = v;
                    }
                }
            }
            fill_rect(fb, ax, ay, bw, bh, self.white);
            frame_round_rect(fb, ax, ay, bw, bh, self.black);
        }
    }

    fn draw_dialog_sfx(&self, fb: &mut Framebuffer, state: &EditorState, sans: &GlyphAtlas) {
        self.dialog_backdrop(fb, 11, DEST_DLG_SFX, &DLG_SFX_BOXES);
        draw_text(fb, sans, "Category:", SFX_CATEGORY_LABEL.0, SFX_CATEGORY_LABEL.1, self.black);
        // The category dropdown shows the SELECTED category's name (the
        // decode's data model; the golden's "Animals" = category 0).
        let cat_name = state
            .sfx
            .get(state.sfx_category)
            .map_or("Animals", |c| c.name.as_str());
        draw_mac_dropdown(
            fb,
            SFX_CATEGORY_DROPDOWN,
            cat_name,
            self.white,
            self.black,
            sans,
            false,
        );
        // The list box + rows + selection (the SELECTED category's
        // sounds, a 6-row window at `sfx_scroll`; the golden highlights
        // row 3 of the Animals head — scroll 0's third row).
        let (lx, ly, lw, lh) = SFX_LIST_BOX;
        fill_rect(fb, lx, ly, lw, lh, self.white);
        frame_rect(fb, lx, ly, lw, lh, self.black);
        let sounds: &[String] = state
            .sfx
            .get(state.sfx_category)
            .map_or(&[][..], |c| &c.sounds);
        let max_scroll = sounds.len().saturating_sub(SFX_LIST_FIT);
        let scroll = state.sfx_scroll.min(max_scroll);
        for (i, cat) in sounds.iter().skip(scroll).take(SFX_LIST_FIT).enumerate() {
            let ry = ly + 2 + i as i32 * SFX_LIST_PITCH;
            if state.selected_sound == Some(scroll + i) {
                fill_rect(fb, lx + 2, ry, lw - SFX_LIST_SCROLLBAR.2 - 3, SFX_LIST_PITCH as u32, self.yellow);
            }
            draw_text(fb, sans, cat, lx + 8, ry + 2, self.black);
        }
        // The scrollbar (the proportional thumb, arrows bottom) — the
        // round-221 scroller laws over the category's own total.
        let (cx, cy, cw, ch) = SFX_LIST_SCROLLBAR;
        frame_rect(fb, cx, cy, cw, ch, self.black);
        let (thx, thy, thw, thh) = sfx_thumb_rect(sounds.len(), scroll);
        fill_rect(fb, thx, thy, thw, thh, self.lavender);
        for (ax, ay, aw, ah) in sfx_scroll_arrow_rects() {
            fill_rect(fb, ax, ay, aw, ah, self.menu_bg);
            frame_rect(fb, ax, ay, aw, ah, self.black);
        }
        for (label, bx, by, bw, bh, style) in DLG_SFX_BUTTONS {
            draw_mac_button(fb, label, (bx, by, bw, bh), is_default_button(style), &self.btn_colors(), sans, true);
        }
    }

    fn draw_dialog_titles(&self, fb: &mut Framebuffer, state: &EditorState, sans: &GlyphAtlas, mini: &GlyphAtlas) {
        self.dialog_backdrop(fb, 948, DEST_DLG_TITLES, &DLG_TITLES_BOXES);
        // "Create a title:" label + the multi-line text input.
        draw_text(fb, sans, "Create a title:", 67, 78, self.black);
        let (tx, ty, tw, th) = TITLES_TEXT_AREA;
        fill_rect(fb, tx, ty, tw, th, self.white);
        frame_rect(fb, tx, ty, tw, th, self.black);
        if !state.title_text.is_empty() {
            draw_text(fb, mini, state.title_text, tx + 4, ty + 4, self.black);
        }
        draw_text(fb, sans, "Title on screen:", TITLES_ON_SCREEN_LABEL.0, TITLES_ON_SCREEN_LABEL.1, self.black);
        let dur = TITLE_DURATIONS.get(state.title_duration).copied().unwrap_or(TITLE_DURATIONS[TITLE_DURATION_DEFAULT]);
        draw_mac_dropdown(fb, TITLES_SECONDS_DROPDOWN, dur, self.white, self.black, sans, true);
        for (label, bx, by, bw, bh, style) in DLG_TITLES_BUTTONS {
            draw_mac_button(fb, label, (bx, by, bw, bh), is_default_button(style), &self.btn_colors(), sans, true);
        }
    }

    fn draw_dialog_pron(&self, fb: &mut Framebuffer, state: &EditorState, sans: &GlyphAtlas, mini: &GlyphAtlas) {
        self.dialog_backdrop(fb, 943, DEST_DLG_PRON, &DLG_PRON_BOXES);
        draw_text(fb, sans, "Looks like:", PRON_LOOKS_LABEL.0, PRON_LOOKS_LABEL.1, self.black);
        draw_text(fb, sans, state.pron_text, PRON_LOOKS_LABEL.0, PRON_LOOKS_LABEL.1 + 16, self.black);
        draw_text(fb, sans, "Sounds like:", PRON_LOOKS_LABEL.0, PRON_LOOKS_LABEL.1 + 34, self.black);
        let (ix, iy, iw, ih) = PRON_INPUT;
        fill_rect(fb, ix, iy, iw, ih, self.white);
        frame_rect(fb, ix, iy, iw, ih, self.black);
        draw_text(fb, mini, state.pron_text, ix + 4, iy + 4, self.black);
        // The Change All checkbox + label.
        let (cx, cy, cw, ch) = PRON_CHANGE_ALL;
        fill_rect(fb, cx, cy, cw, ch, self.white);
        frame_rect(fb, cx, cy, cw, ch, self.black);
        if state.pron_change_all {
            for d in 0..cw as i32 - 2 {
                set_px(fb, cx + 2 + d, cy + 2 + d, self.black);
                set_px(fb, cx + 2 + d, cy + ch as i32 - 3 - d, self.black);
            }
        }
        draw_text(fb, sans, "Change All", cx + cw as i32 + 6, cy + 1, self.black);
        for (label, bx, by, bw, bh, style) in DLG_PRON_BUTTONS {
            draw_mac_button(fb, label, (bx, by, bw, bh), is_default_button(style), &self.btn_colors(), sans, true);
        }
    }

    fn draw_dialog_idea(&self, fb: &mut Framebuffer, state: &EditorState, sans: &GlyphAtlas, mini: &GlyphAtlas) {
        self.dialog_backdrop(fb, 10, DEST_DLG_IDEA, &DLG_IDEA_BOXES);
        // The story text (wrapped at the box interior).
        wrap_text(fb, mini, state.idea_text, IDEA_STORY_PEN.0, IDEA_STORY_PEN.1, 330, self.black);
        for (label, bx, by, bw, bh, style) in IDEA_BUTTONS {
            draw_mac_button(fb, label, (bx, by, bw, bh), is_default_button(style), &self.btn_colors(), sans, true);
        }
        // The dotted separator.
        let mut x = 440;
        while x < 600 {
            set_px(fb, x, IDEA_SEP_Y, self.black);
            x += 3;
        }
        for (label, bx, by, bw, bh, style) in DLG_IDEA_OK_BUTTONS {
            draw_mac_button(fb, label, (bx, by, bw, bh), is_default_button(style), &self.btn_colors(), sans, true);
        }
    }

    fn draw_dialog_profile(&self, fb: &mut Framebuffer, state: &EditorState, sans: &GlyphAtlas, mini: &GlyphAtlas) {
        // THE PROFILE BACKDROP — the original cel-13 art through the
        // standard dialog path (white backing + art + the interior box),
        // exactly as it rendered before the round-15 experiments: just
        // pushed down to (12,255) so the background wraps the elements.
        self.dialog_backdrop(fb, CEL_DLG_VOICE, DEST_DLG_PROFILE, &[DLG_PROFILE_BOX]);
        // The portrait slot: light blue + the face+eye+mouth composite
        // scaled to FILL the slot (upscale allowed — the golden's head
        // spans ~60% of the 158-px slot; the 66-px composite face rides
        // ~1.15×), nearest sampling so the 1px ink survives.
        let (px, py, pw, ph) = DLG_PROFILE_PORTRAIT;
        if !state.profile_is_narrator {
            fill_rect(fb, px, py, pw, ph, self.blue);
            if let Some(cel) = state.profile_portrait {
                draw_composite_fit(fb, cel, px, py, pw, ph);
            }
        }
        // The four labeled fields.
        for (i, label) in PROFILE_FIELD_LABELS.iter().enumerate() {
            let fy = PROFILE_NAME_FIELD.1 + i as i32 * PROFILE_FIELD_PITCH;
            draw_text(fb, sans, label, PROFILE_LABEL_PEN.0, fy + 4, self.black);
            let field = (PROFILE_NAME_FIELD.0, fy, PROFILE_NAME_FIELD.2, PROFILE_NAME_FIELD.3);
            let text = match i {
                0 => state.profile_name,
                1 => ROLES.get(state.profile_role).map(|r| r.0).unwrap_or(""),
                2 => HOBBIES.get(state.profile_hobby).map(|h| h.2).unwrap_or(""),
                _ => state.profile_voice,
            };
            if i == 0 {
                fill_rect(fb, field.0, field.1, field.2, field.3, self.yellow);
                frame_rect(fb, field.0, field.1, field.2, field.3, self.black);
                draw_text(fb, mini, text, field.0 + 5, field.1 + 3, self.black);
            } else {
                draw_mac_dropdown(fb, field, text, self.white, self.black, sans, true);
            }
        }
        // The dotted separator (rides the dialog dest).
        let mut y = 317;
        while y < 427 {
            set_px(fb, PROFILE_SEP_X, y, self.black);
            y += 3;
        }
        for (label, bx, by, bw, bh, style) in DLG_PROFILE_BUTTONS {
            draw_mac_button(fb, label, (bx, by, bw, bh), is_default_button(style), &self.btn_colors(), sans, true);
        }
    }

    // ---- the BLTd gap dialogs (GUI-7..GUI-11, round 108) -------------------

    /// A BLTd alert record (130/131/207/211) drawn as a plain panel: the
    /// bltd_ui panel law (black frame, white body, the +4 client inset
    /// the placement law already bakes into every placed rect) with the
    /// record's kind-22 static word-wrapped at its rect and its kind-12
    /// buttons through the chrome's Mac-button law. The record carries
    /// no kind-17 carrier — these alerts are the one dialog family with
    /// NO backdrop art, so the panel chrome is the record-faithful body.
    fn draw_dialog_alert(&self, fb: &mut Framebuffer, state: &EditorState, sans: &GlyphAtlas, id: i16) {
        let Some((ox, oy, w, h)) = bltd_dialog_origin(id) else { return };
        fill_rect(fb, ox, oy, w, h, self.black);
        fill_rect(fb, ox + 2, oy + 2, w - 4, h - 4, self.white);
        let (mx, my, mw) = alert_message_pen(id);
        wrap_text(fb, sans, alert_message(id, state.alert_message), mx, my, mw, self.black);
        for (label, bx, by, bw, bh, style) in alert_buttons(id).iter().copied() {
            draw_mac_button(fb, label, (bx, by, bw, bh), is_default_button(style), &self.btn_colors(), sans, true);
        }
    }

    /// BLTd 202, the "name" prompt: the cel-12 art (the record's carrier
    /// "12" — the tall metallic panel with the black well) at the
    /// centered origin, the record's kind-22 "name" static and kind-18
    /// edit well at their placed rects, OK / Cancel through the
    /// chrome's button law. The app floats its invisible TextEdit over
    /// the well (the Titles edit-zone pattern) and owns the typing.
    fn draw_dialog_name_prompt(&self, fb: &mut Framebuffer, state: &EditorState, sans: &GlyphAtlas, mini: &GlyphAtlas) {
        let (ox, oy) = DLG_NAMEPROMPT_ORIGIN;
        self.dialog_backdrop(fb, CEL_DLG_NAME_PROMPT, (ox, oy), &[]);
        draw_text(fb, sans, DLG_NAMEPROMPT_LABEL.0, DLG_NAMEPROMPT_LABEL.1, DLG_NAMEPROMPT_LABEL.2, self.black);
        let (ex, ey, ew, eh) = DLG_NAMEPROMPT_EDIT;
        fill_rect(fb, ex, ey, ew, eh, self.white);
        frame_rect(fb, ex, ey, ew, eh, self.black);
        draw_text(fb, mini, state.name_prompt_text, ex + 5, ey + 5, self.black);
        for (label, bx, by, bw, bh, style) in DLG_NAMEPROMPT_BUTTONS {
            draw_mac_button(fb, label, (bx, by, bw, bh), is_default_button(style), &self.btn_colors(), sans, true);
        }
    }

    /// BLTd 205, the Voice picker: the record's window AND kind-17
    /// carrier ("13") equal the Character Profile's, so the panel
    /// renders at the profile's dest over the same cel-13 art. The
    /// record's controls: the kind-26 "Voice" well (create param 58 —
    /// the corpus's only nonzero value, the round-46 law) with its
    /// label at the above-right pen, showing the selected VOX row of
    /// [`EditorState::voice_names`]; Cancel / OK at their placed rects.
    fn draw_dialog_voice(&self, fb: &mut Framebuffer, state: &EditorState, sans: &GlyphAtlas) {
        self.dialog_backdrop(fb, CEL_DLG_VOICE, DLG_VOICE_ORIGIN, &[DLG_PROFILE_BOX]);
        draw_text(fb, sans, DLG_VOICE_LABEL, DLG_VOICE_LABEL_PEN.0, DLG_VOICE_LABEL_PEN.1, self.black);
        let sel = state
            .voice_names
            .get(state.voice_picker_sel)
            .map(|s| s.as_str())
            .unwrap_or(state.profile_voice);
        draw_mac_dropdown(fb, DLG_VOICE_WELL, sel, self.white, self.black, sans, true);
        for (label, bx, by, bw, bh, style) in DLG_VOICE_BUTTONS {
            draw_mac_button(fb, label, (bx, by, bw, bh), is_default_button(style), &self.btn_colors(), sans, true);
        }
    }

    /// A BLTd art-carrier screen (200/206): the record's window as a
    /// white panel with the carrier-named art — cel 21, the Hollywood
    /// High splash (402×368) — through the fit law (`draw_scaled_fit`:
    /// 200's 386×352 window downscales the art to fill; 206's 588×433
    /// window draws it 1:1, centered — the fit never upscales). 206's
    /// lone OK draws at its record-placed rect; 200 has no controls.
    /// [INFERENCE, documented]: the record names the carrier cel but
    /// carries no placement law for the art inside the window — the fit
    /// law is the facade's own reuse, not a decoded placement.
    fn draw_dialog_art_panel(&self, fb: &mut Framebuffer, sans: &GlyphAtlas, id: i16) {
        let Some((ox, oy, w, h)) = bltd_dialog_origin(id) else { return };
        fill_rect(fb, ox, oy, w, h, self.white);
        frame_rect(fb, ox, oy, w, h, self.black);
        if let Some(cel) = self.cel(CEL_DLG_SPLASH) {
            draw_scaled_fit(fb, cel, ox + 2, oy + 2, w - 4, h - 4, &self.palette);
        }
        if id == 206 {
            for (label, bx, by, bw, bh, style) in DLG_ART206_BUTTONS {
                draw_mac_button(fb, label, (bx, by, bw, bh), is_default_button(style), &self.btn_colors(), sans, true);
            }
        }
    }

    // ---- menus ------------------------------------------------------------

    /// THE MENU BAR (the SCREEN's, round 216): the host composes it into
    /// its own strip ABOVE the document window — the original's bar is
    /// screen furniture, not window content (bg 213, the rainbow apple +
    /// File Edit Online; editor-11; the MBAR 128 law's three menus).
    /// `open_col` (round 219): the open popup's bar column — System 7
    /// inverts the open title (black box, white ink; the apple's glyph
    /// box inverts with it). [INFERENCE: the System 7 convention; no
    /// golden shows the app's bar with a menu open.]
    pub fn draw_menu_bar(&self, fb: &mut Framebuffer, sans: &GlyphAtlas, open_col: Option<usize>) {
        fill_rect(fb, 0, 0, u32::from(EDITOR_W), MENU_BAR_H, self.menu_bg);
        // The apple glyph (the rainbow rings simplified to a banded disc).
        let cx = 10;
        let cy = MENU_BAR_H as i32 / 2;
        let apple_inverted = open_col == Some(0);
        if apple_inverted {
            // The glyph's own box inverts (rows 3..17, cols 3..18).
            fill_rect(fb, 3, 3, 15, 14, self.black);
        }
        for dy in -5..6 {
            for dx in -5..6 {
                let d = dx * dx + dy * dy;
                if (4..=25).contains(&d) {
                    let band = if apple_inverted {
                        self.white // the inverted apple reads white-on-black
                    } else {
                        match (dy + 5) / 3 {
                            0 => self.red,
                            1 => self.yellow,
                            2 => self.blue,
                            _ => self.lavender,
                        }
                    };
                    set_px(fb, cx + dx, cy + dy, band);
                }
            }
        }
        let mut x = 26;
        for (col, title) in ["File", "Edit", "Online"].iter().enumerate() {
            let open = open_col == Some(col + 1);
            if open {
                // The title's own text box (+4 px shoulders) inverts.
                let w = sans_width(sans, title);
                fill_rect(fb, x - 4, 3, u32::try_from(w + 8).unwrap_or(60), 14, self.black);
                draw_text(fb, sans, title, x, 3, self.white);
            } else {
                draw_text(fb, sans, title, x, 3, self.black);
            }
            x += sans_width(sans, title) + 16;
        }
    }

    /// One popup menu surface (editor-08/09/11; pub since round 216):
    /// the canvas lane renders the wells' dropdowns; the screen strip
    /// renders the bar's popups into its own framebuffer. bg 216, black
    /// border, shadow, checked item ✓, purple full-width highlight, sans.
    pub fn draw_popup_menu(&self, fb: &mut Framebuffer, menu: &MenuState, sans: &GlyphAtlas) {
        let pitch = menu.pitch;
        let item_h = pitch as i32;
        let h = (menu.items.len() as f32 * pitch).ceil() as u32 + 2;
        let mut w = 40u32;
        let key_col = menu.keys.is_some();
        for (i, it) in menu.items.iter().enumerate() {
            let mut row = sans_width(sans, it) as u32 + MENU_TEXT_INDENT as u32 + 12;
            if key_col {
                // The key column: ⌘ glyph (7 px) + 2 px gap + the letter
                // + 6 px right margin, riding the widest row.
                let k = menu.keys.as_ref().and_then(|v| v.get(i).copied()).unwrap_or("");
                row += if k.is_empty() { 0 } else { 9 + sans_width(sans, k) as u32 + 6 };
            }
            w = w.max(row);
        }
        w += 8;
        // Shadow, then the surface.
        fill_rect(fb, menu.x + 2, menu.y + 2, w, h, self.gray_shadow);
        fill_rect(fb, menu.x, menu.y, w, h, self.menu_bg);
        frame_rect(fb, menu.x, menu.y, w, h, self.black);
        for (i, item) in menu.items.iter().enumerate() {
            let iy = menu.y + 1 + (i as f32 * pitch) as i32;
            if menu.highlighted == Some(i) {
                fill_rect(fb, menu.x + 1, iy, w - 2, item_h as u32, self.menu_hl);
            }
            let ink = if menu.highlighted == Some(i) { self.white } else { self.black };
            if menu.checked == Some(i) {
                draw_check(fb, menu.x + MENU_CHECK_INDENT, iy + item_h / 2, ink);
            }
            draw_text(fb, sans, item, menu.x + MENU_TEXT_INDENT, iy + (item_h - 9) / 2, ink);
            if let Some(k) = menu.keys.as_ref().and_then(|v| v.get(i).copied()) {
                if !k.is_empty() {
                    let kw = sans_width(sans, k);
                    let kx = menu.x + w as i32 - 6 - kw - 9;
                    draw_cmd(fb, kx, iy + (item_h - 7) / 2, ink);
                    draw_text(fb, sans, k, kx + 9, iy + (item_h - 9) / 2, ink);
                }
            }
        }
    }
}

// ---------------------------------------------------------------------------
// Primitives (private).
// ---------------------------------------------------------------------------

/// The ⌘ loop glyph, procedural (the faces carry no code 0xB4; the
/// `draw_check` precedent): four corner loops + the center square ring
/// on a 7×7 field, 1-px strokes.
fn draw_cmd(fb: &mut Framebuffer, x: i32, y: i32, ink: u8) {
    const RING: [(i32, i32); 5] = [(0, 0), (4, 0), (0, 4), (4, 4), (2, 2)];
    for (rx, ry) in RING {
        for d in 0..3 {
            set_px(fb, x + rx + d, y + ry, ink);
            set_px(fb, x + rx + d, y + ry + 2, ink);
            set_px(fb, x + rx, y + ry + d, ink);
            set_px(fb, x + rx + 2, y + ry + d, ink);
        }
    }
}

fn nearest_slot(entries: &[hwh_assets::Rgb; 256], rgb: (u8, u8, u8)) -> u8 {
    let (r, g, b) = (rgb.0 as i32, rgb.1 as i32, rgb.2 as i32);
    let mut best = 0u8;
    let mut best_d = i32::MAX;
    for (i, e) in entries.iter().enumerate() {
        let d = (e.r as i32 - r).pow(2) + (e.g as i32 - g).pow(2) + (e.b as i32 - b).pow(2);
        if d < best_d {
            best_d = d;
            best = i as u8;
        }
    }
    best
}

/// Ordered-dither quantization (the QuickDraw CopyBits look): pick the
/// nearest realized slot, or its runner-up when a 4×4 Bayer threshold
/// says this pixel should carry the second color — averages between two
/// palette entries render as a mix instead of snapping back to a hard
/// edge (the anti-alias law for the strong downscales).
fn dither_slot(entries: &[hwh_assets::Rgb; 256], rgb: (u8, u8, u8), x: i32, y: i32) -> u8 {
    const BAYER: [[u8; 4]; 4] = [
        [0, 8, 2, 10],
        [12, 4, 14, 6],
        [3, 11, 1, 9],
        [15, 7, 13, 5],
    ];
    let (r, g, b) = (rgb.0 as i32, rgb.1 as i32, rgb.2 as i32);
    let mut best = 0u8;
    let mut second = 0u8;
    let mut best_d = i32::MAX;
    let mut second_d = i32::MAX;
    for (i, e) in entries.iter().enumerate() {
        let d = (e.r as i32 - r).pow(2) + (e.g as i32 - g).pow(2) + (e.b as i32 - b).pow(2);
        if d < best_d {
            second_d = best_d;
            second = best;
            best_d = d;
            best = i as u8;
        } else if d < second_d {
            second_d = d;
            second = i as u8;
        }
    }
    if second_d == i32::MAX {
        return best;
    }
    let t = BAYER[(y & 3) as usize][(x & 3) as usize] as i32 + 1; // 1..16
    // Fraction of the way the average sits toward the second entry.
    let frac = best_d * 16 / (best_d + second_d).max(1);
    if t < frac {
        second
    } else {
        best
    }
}

fn set_px(fb: &mut Framebuffer, x: i32, y: i32, slot: u8) {
    let w = fb.width() as usize;
    if x >= 0 && y >= 0 && x < w as i32 && y < fb.height() as i32 {
        fb.plane_mut()[y as usize * w + x as usize] = slot;
    }
}

fn set_col(fb: &mut Framebuffer, x: i32, y: i32, h: u32, slot: u8) {
    for row in 0..h as i32 {
        set_px(fb, x, y + row, slot);
    }
}

fn fill_rect(fb: &mut Framebuffer, x: i32, y: i32, w: u32, h: u32, slot: u8) {
    for row in 0..h as i32 {
        for col in 0..w as i32 {
            set_px(fb, x + col, y + row, slot);
        }
    }
}

fn frame_rect(fb: &mut Framebuffer, x: i32, y: i32, w: u32, h: u32, slot: u8) {
    for col in 0..w as i32 {
        set_px(fb, x + col, y, slot);
        set_px(fb, x + col, y + h as i32 - 1, slot);
    }
    for row in 0..h as i32 {
        set_px(fb, x, y + row, slot);
        set_px(fb, x + w as i32 - 1, y + row, slot);
    }
}

/// Draw one 1bpp atlas glyph string top-left at (x, y) in `slot`.
fn draw_text(fb: &mut Framebuffer, atlas: &GlyphAtlas, text: &str, x: i32, y: i32, slot: u8) {
    let mut pen = x;
    for ch in text.bytes() {
        if ch < 0x20 {
            continue;
        }
        if ch != b' ' {
            if let Some(g) = atlas.glyph(ch) {
                for row in 0..g.height as i32 {
                    for col in 0..g.width as i32 {
                        if g.bit(col as u32, row as u32) {
                            set_px(fb, pen + col, y + row, slot);
                        }
                    }
                }
            }
        }
        pen += (atlas.file_advance_16(ch).unwrap_or_else(|| atlas.advance_16(ch)) + 8) >> 4;
    }
}

/// THE SYNTHETIC-BOLD LAW: the corpus carries no bold face that decodes
/// (the helv12-bold bins lack the advance table), so BOLD = the glyph
/// twice, 1 px apart — QuickDraw's own synthetic-bold smear. Everything
/// the goldens draw bold (dialog buttons, dropdown labels, the strip
/// label) goes through this.
fn draw_text_bold(fb: &mut Framebuffer, atlas: &GlyphAtlas, text: &str, x: i32, y: i32, slot: u8) {
    draw_text(fb, atlas, text, x, y, slot);
    draw_text(fb, atlas, text, x + 1, y, slot);
}

fn sans_width(atlas: &GlyphAtlas, text: &str) -> i32 {
    text.bytes()
        .filter(|&b| b >= 0x20)
        .map(|ch| (atlas.file_advance_16(ch).unwrap_or_else(|| atlas.advance_16(ch)) + 8) >> 4)
        .sum()
}

fn sans_width_bold(atlas: &GlyphAtlas, text: &str) -> i32 {
    sans_width(atlas, text) + text.len().max(1) as i32 - 1
}

fn serif_width(atlas: &GlyphAtlas, text: &str) -> i32 {
    sans_width(atlas, text)
}

/// Word-wrap `text` at `max_w` (sans advances) drawing lines from (x, y).
/// Returns the NEXT line's y (final y + pitch) so callers chaining lines
/// advance past the wraps.
fn wrap_text(fb: &mut Framebuffer, atlas: &GlyphAtlas, text: &str, x: i32, y: i32, max_w: i32, slot: u8) {
    let mut line = String::new();
    let mut ly = y;
    for word in text.split_whitespace() {
        let candidate = if line.is_empty() { word.to_string() } else { format!("{line} {word}") };
        if sans_width(atlas, &candidate) > max_w && !line.is_empty() {
            draw_text(fb, atlas, &line, x, ly, slot);
            ly += 13;
            line = word.to_string();
        } else {
            line = candidate;
        }
    }
    if !line.is_empty() {
        draw_text(fb, atlas, &line, x, ly, slot);
    }
}

/// THE SCRIPT-PANE WRAP (the owner's editor-03 law): break `text` into
/// word rows that fit `right - x` using the serif advances — ONE law
/// shared by the draw path and the measurement path ([`wrapped_height`],
/// the scroll fit). A first word wider than the budget stays on its own
/// row (never dropped); empty text wraps to one empty row.
fn wrap_rows(atlas: &GlyphAtlas, text: &str, x: i32, right: i32) -> Vec<String> {
    let max_w = right - x;
    let mut rows: Vec<String> = Vec::new();
    for word in text.split_whitespace() {
        let last = rows.last().cloned().unwrap_or_default();
        let candidate = if last.is_empty() { word.to_string() } else { format!("{last} {word}") };
        if serif_width(atlas, &candidate) > max_w && !last.is_empty() {
            rows.push(word.to_string());
        } else if let Some(r) = rows.last_mut() {
            *r = candidate;
        } else {
            rows.push(candidate);
        }
    }
    rows
}

/// The wrapped block's height (rows × pitch — what [`draw_wrapped`]
/// advances y by).
fn wrapped_height(atlas: &GlyphAtlas, text: &str, x: i32, right: i32, pitch: i32) -> i32 {
    wrap_rows(atlas, text, x, right).len() as i32 * pitch
}

/// Draw the wrapped rows, each continuation line dropping a full pitch and
/// CONTINUING AT THE SAME PEN X. Returns the next line's y.
#[allow(clippy::too_many_arguments)]
fn draw_wrapped(
    fb: &mut Framebuffer,
    atlas: &GlyphAtlas,
    text: &str,
    x: i32,
    y: i32,
    right: i32,
    pitch: i32,
    slot: u8,
) -> i32 {
    let mut ly = y;
    for row in &wrap_rows(atlas, text, x, right) {
        draw_text(fb, atlas, row, x, ly, slot);
        ly += pitch;
    }
    ly + pitch
}

/// The button ink colors (resolved palette slots).
struct BtnColors {
    white: u8,
    black: u8,
    shadow: u8,
}

impl EditorUi {
    fn btn_colors(&self) -> BtnColors {
        BtnColors { white: self.white, black: self.black, shadow: self.gray_shadow }
    }
}

/// A Mac popup control: white face, black border, BOLD label (QuickDraw
/// synthetic bold), the big filled ▼ chip, and the 2px drop shadow — the
/// editor-03/05/10 goldens all carry them. `bold` distinguishes the
/// label-carrying controls (strip dropdowns, seconds/sound/profile
/// pickers) from plain ones.
fn draw_mac_dropdown(
    fb: &mut Framebuffer,
    rect: (i32, i32, u32, u32),
    text: &str,
    white: u8,
    black: u8,
    sans: &GlyphAtlas,
    bold: bool,
) {
    let (x, y, w, h) = rect;
    // The drop shadow (2 px right + below, the Mac CDEF law).
    fill_rect(fb, x + 2, y + 2, w, h, black);
    fill_rect(fb, x, y, w, h, white);
    frame_rect(fb, x, y, w, h, black);
    if bold {
        draw_text_bold(fb, sans, text, x + 5, y + (h as i32 - 9) / 2 + 1, black);
    } else {
        draw_text(fb, sans, text, x + 5, y + (h as i32 - 9) / 2 + 1, black);
    }
    // The ▼ chip: a filled triangle ~7 px wide, 4 tall, near the right
    // edge (the golden's chip, editor-03/05) — widest at the top.
    let tx = x + w as i32 - 13;
    let ty = y + h as i32 / 2;
    for d in 0..4 {
        let half = 3 - d;
        for dx in -half..=half {
            set_px(fb, tx + dx, ty - 2 + d, black);
        }
    }
}

/// A Mac push button: white face, ROUNDED black border (radius 3 — the
/// golden's pill corners), drop shadow, centered BOLD label; the default
/// button gets the double ring (2 px black, 1 px gap). `bold` = the
/// synthetic-bold smear (the owner's editor-05 Cancel/OK law).
fn draw_mac_button(
    fb: &mut Framebuffer,
    label: &str,
    rect: (i32, i32, u32, u32),
    default: bool,
    colors: &BtnColors,
    sans: &GlyphAtlas,
    bold: bool,
) {
    let (x, y, w, h) = rect;
    let white = colors.white;
    let black = colors.black;
    let shadow = colors.shadow;

    if default {
        frame_round_rect(fb, x - 2, y - 2, w + 4, h + 4, black);
    }
    fill_rect(fb, x + 2, y + h as i32, w, 2, shadow); // the drop shadow
    fill_rect(fb, x + w as i32, y + 2, 2, h, shadow);
    fill_round_rect(fb, x, y, w, h, white, 3);
    frame_round_rect(fb, x, y, w, h, black);
    let tw = if bold { sans_width_bold(sans, label) } else { sans_width(sans, label) };
    let tx = x + (w as i32 - tw) / 2;
    let ty = y + (h as i32 - 9) / 2 + 1;
    if bold {
        draw_text_bold(fb, sans, label, tx, ty, black);
    } else {
        draw_text(fb, sans, label, tx, ty, black);
    }
}

/// A ✓ glyph (two strokes) at (x, mid).
fn draw_check(fb: &mut Framebuffer, x: i32, mid: i32, slot: u8) {
    for d in 0..4 {
        set_px(fb, x + d, mid - 2 + d / 2, slot);
    }
    for d in 0..6 {
        set_px(fb, x + 3 + d, mid + 1 - d / 2, slot);
    }
}

/// THE ROUNDED-RECT WIDGET LAW (the owner's editor-05 note: "the Mac's
/// rounded-rect widget law"): a 1px border whose corners cut `r` pixels
/// diagonally-steps — the golden's corner curve. Radius 3 = the dialog
/// boxes/buttons.
fn frame_round_rect(fb: &mut Framebuffer, x: i32, y: i32, w: u32, h: u32, slot: u8) {
    const R: i32 = 3;
    let wi = w as i32;
    let hi = h as i32;
    for row in 0..hi {
        let cut = if row < R { R - row } else if row >= hi - R { row - (hi - R - 1) } else { 0 };
        let x0 = x + cut;
        let x1 = x + wi - 1 - cut;
        if x1 < x0 {
            continue;
        }
        set_px(fb, x0, y + row, slot);
        set_px(fb, x1, y + row, slot);
    }
    for col in 0..wi {
        let cut = if col < R { R - col } else if col >= wi - R { col - (wi - R - 1) } else { 0 };
        let y0 = y + cut;
        let y1 = y + hi - 1 - cut;
        if y1 < y0 {
            continue;
        }
        set_px(fb, x + col, y0, slot);
        set_px(fb, x + col, y1, slot);
    }
}

/// A rounded filled rect (same corner law, filled interior).
fn fill_round_rect(fb: &mut Framebuffer, x: i32, y: i32, w: u32, h: u32, slot: u8, r: i32) {
    for row in 0..h as i32 {
        let cut = if row < r { r - row } else if row >= h as i32 - r { row - (h as i32 - r - 1) } else { 0 };
        let span = w as i32 - 2 * cut;
        if span <= 0 {
            continue;
        }
        for col in 0..span {
            set_px(fb, x + cut + col, y + row, slot);
        }
    }
}

/// Draw `cel` scaled to FIT inside (w, h) at (x, y) — area-average downscale
/// through the palette, quantized back to the nearest realized slot. The
/// fit never upscales (a smaller cel draws 1:1, centered).
fn draw_scaled_fit(fb: &mut Framebuffer, cel: &Im08Image, x: i32, y: i32, w: u32, h: u32, palette: &Palette) {
    let cw = cel.width;
    let ch = cel.height;
    let entries = palette.entries();
    // THE SPRITE 0-LAW: a drawn source index 0 is BLACK (the engine's
    // src-0→black translate) — the chrome palette's slot 0 is the UI
    // WHITE, which inverted the scene thumbs' black fields.
    let black = nearest_slot(entries, (0, 0, 0));
    // Skip fully-transparent cels' borders: compute the opaque bbox first.
    let mut x0 = cw as i32;
    let mut y0 = ch as i32;
    let mut x1: i32 = -1;
    let mut y1: i32 = -1;
    for row in 0..ch as i32 {
        for col in 0..cw as i32 {
            if cel.pixels[(row * cw as i32 + col) as usize] != 255 {
                x0 = x0.min(col);
                y0 = y0.min(row);
                x1 = x1.max(col);
                y1 = y1.max(row);
            }
        }
    }
    if x1 < x0 {
        return; // fully transparent — draw nothing (the honest miss law)
    }
    let bw = (x1 - x0 + 1) as u32;
    let bh = (y1 - y0 + 1) as u32;
    let scale_x = w as f32 / bw as f32;
    let scale_y = h as f32 / bh as f32;
    let scale = scale_x.min(scale_y).min(1.0);
    let dw = ((bw as f32 * scale).floor() as u32).max(1);
    let dh = ((bh as f32 * scale).floor() as u32).max(1);
    let ox = x + (w as i32 - dw as i32) / 2;
    let oy = y + (h as i32 - dh as i32) / 2;
    let inv = 1.0 / scale;
    for dy in 0..dh as i32 {
        let sy0 = y0 + ((dy as f32 * inv).floor() as i32).max(0);
        let sy1 = (y0 + ((((dy + 1) as f32 * inv).floor() as i32) - 1).max(0)).min(y1);
        for dx in 0..dw as i32 {
            let sx0 = x0 + ((dx as f32 * inv).floor() as i32).max(0);
            let sx1 = (x0 + ((((dx + 1) as f32 * inv).floor() as i32) - 1).max(0)).min(x1);
            let mut r = 0i32;
            let mut g = 0i32;
            let mut b = 0i32;
            let mut n = 0i32;
            for sy in sy0..=sy1 {
                for sx in sx0..=sx1 {
                    let idx = cel.pixels[(sy * cw as i32 + sx) as usize];
                    if idx == 255 {
                        continue;
                    }
                    let c = &entries[if idx == 0 { black as usize } else { idx as usize }];
                    r += c.r as i32;
                    g += c.g as i32;
                    b += c.b as i32;
                    n += 1;
                }
            }
            if n == 0 {
                continue;
            }
            let slot = dither_slot(
                entries,
                ((r / n) as u8, (g / n) as u8, (b / n) as u8),
                ox + dx,
                oy + dy,
            );
            set_px(fb, ox + dx, oy + dy, slot);
        }
    }
}

/// THE POSE THUMB (the owner's editor-03 outline law): the pose cel's HEAD
/// BAND — the top ~70% of its opaque bbox — scaled to fit the well at
/// NEAREST sampling (no averaging: the 1px index-0 ink survives as black;
/// the old area-average squeezed the whole body and washed the outline
/// into gray), top-anchored, x-centered, clipped to the well.
fn draw_head_thumb(
    fb: &mut Framebuffer,
    cel: &Im08Image,
    x: i32,
    y: i32,
    w: u32,
    h: u32,
    palette: &Palette,
) {
    let (bw, bh, x0, y0) = opaque_bbox(cel);
    // The head band: the top 70% of the opaque art, area-averaged (the
    // owner's anti-alias ruling — nearest sampling left the strong
    // downscale pixelated).
    let band_h = ((bh as f32 * 0.70).ceil() as u32).max(1);
    let sx = w as f32 / bw as f32;
    let sy = h as f32 / band_h as f32;
    let scale = sx.min(sy);
    let dw = ((bw as f32 * scale).floor() as u32).max(1).min(w);
    let dh = ((band_h as f32 * scale).floor() as u32).max(1).min(h);
    let ox = x + (w as i32 - dw as i32) / 2;
    let oy = y;
    blit_scaled_area(fb, cel, x0, y0, bw, band_h, ox, oy, dw, dh, palette);
}

/// THE PICKER PORTRAIT (the owner's editor-01 law): the face+eye+mouth
/// composite (built by [`portrait_composite`]) cropped 1:1 to its HEAD
/// region — the crop centers on the head band's ink centroid, spans the
/// slot, and clips at the slot bottom (the golden: hair at the slot top,
/// white margins either side, chin/collar cut below).
fn draw_head_crop(fb: &mut Framebuffer, cel: &Im08Image, x: i32, y: i32, w: u32, h: u32) {
    let (bw, bh, x0, y0) = opaque_bbox(cel);
    let band_h = ((bh as f32 * 0.70).ceil() as u32).max(1).min(bh);
    // The head band's ink centroid → the crop's center x.
    let mut sum = 0i64;
    let mut n = 0i64;
    for row in 0..band_h as usize {
        for col in 0..bw as usize {
            if cel.pixels[(y0 as usize + row) * cel.width as usize + x0 as usize + col] != 255 {
                sum += col as i64;
                n += 1;
            }
        }
    }
    let cx = if n > 0 { (sum / n) as i32 } else { bw as i32 / 2 };
    let mut cx0 = x0 + cx - w as i32 / 2;
    if bw as i32 >= w as i32 {
        cx0 = cx0.clamp(x0, x0 + bw as i32 - w as i32);
    } else {
        cx0 = x0 + (bw as i32 - w as i32) / 2;
    }
    for row in 0..h as usize {
        let sy = (y0 as usize) + row;
        if row >= band_h as usize {
            break;
        }
        for col in 0..w as usize {
            let sx = cx0 + col as i32;
            if sx < x0 || sx >= x0 + bw as i32 {
                continue;
            }
            let v = cel.pixels[sy * cel.width as usize + sx as usize];
            if v == 255 {
                continue;
            }
            set_px(fb, x + col as i32, y + row as i32, if v == 0 { 255 } else { v });
        }
    }
}

/// THE PROFILE PORTRAIT: the composite scaled to fill the slot (upscale
/// ALLOWED — the golden's bust rides ~1.15×), nearest sampling, skip-255,
/// index 0 → black ink.
fn draw_composite_fit(fb: &mut Framebuffer, cel: &Im08Image, x: i32, y: i32, w: u32, h: u32) {
    let (bw, bh, x0, y0) = opaque_bbox(cel);
    let sx = w as f32 / bw as f32;
    let sy = h as f32 / bh as f32;
    let scale = sx.min(sy);
    let dw = ((bw as f32 * scale).round() as u32).max(1).min(w);
    let dh = ((bh as f32 * scale).round() as u32).max(1).min(h);
    let ox = x + (w as i32 - dw as i32) / 2;
    let oy = y + (h as i32 - dh as i32) / 2;
    blit_scaled_nearest(fb, cel, x0, y0, bw, bh, ox, oy, dw, dh);
}

/// THE ACTIVE-TARGET RING (the owner's law): a 5px #00FF00 band around
/// the SELECTED actor's silhouette ON THE STAGE — the ring is the
/// dilated mask MINUS the mask (the actor's own pixels are left
/// untouched; only the backdrop around the figure turns green).
pub fn paint_stage_ring(
    stage: &mut Framebuffer,
    mask: &Im08Image,
    mask_origin: (i32, i32),
    r: i32,
    slot: u8,
) {
    let (mw, mh) = (mask.width as usize, mask.height as usize);
    let opaque = |x: usize, y: usize| x < mw && y < mh && mask.pixels[y * mw + x] != 255;
    let inside = |x: i32, y: i32| {
        x >= 0 && y >= 0 && (x as usize) < mw && (y as usize) < mh
    };
    // Dilation by r via a work plane; then paint ring-only pixels.
    let fw = mw as i32 + 2 * r;
    let fh = mh as i32 + 2 * r;
    let mut dil = vec![false; (fw * fh) as usize];
    for y in 0..mh {
        for x in 0..mw {
            if !opaque(x, y) {
                continue;
            }
            for ddy in -r..=r {
                for ddx in -r..=r {
                    let px = x as i32 + ddx + r;
                    let py = y as i32 + ddy + r;
                    if px >= 0 && py >= 0 && (px as usize) < fw as usize && (py as usize) < fh as usize {
                        dil[py as usize * fw as usize + px as usize] = true;
                    }
                }
            }
        }
    }
    let (mx, my) = mask_origin;
    let w = stage.width() as usize;
    let h = stage.height();
    let plane = stage.plane_mut();
    for row in 0..fh {
        for col in 0..fw {
            if !dil[row as usize * fw as usize + col as usize] {
                continue;
            }
            let sx = mx - r + col;
            let sy = my - r + row;
            if sx < 0 || sy < 0 || sx >= w as i32 || sy >= h as i32 {
                continue;
            }
            // Ring only: skip the actor's own pixels.
            if inside(sx - mx, sy - my) && opaque((sx - mx) as usize, (sy - my) as usize) {
                continue;
            }
            plane[sy as usize * w + sx as usize] = slot;
        }
    }
}

/// The cel's opaque (non-255) bounding box: (w, h, x0, y0).
fn opaque_bbox(cel: &Im08Image) -> (u32, u32, i32, i32) {
    let cw = cel.width as usize;
    let ch = cel.height as usize;
    let mut x0 = cw as i32;
    let mut y0 = ch as i32;
    let mut x1: i32 = -1;
    let mut y1: i32 = -1;
    for row in 0..ch {
        for col in 0..cw {
            if cel.pixels[row * cw + col] != 255 {
                x0 = x0.min(col as i32);
                y0 = y0.min(row as i32);
                x1 = x1.max(col as i32);
                y1 = y1.max(row as i32);
            }
        }
    }
    if x1 < x0 {
        return (1, 1, 0, 0);
    }
    ((x1 - x0 + 1) as u32, (y1 - y0 + 1) as u32, x0, y0)
}

/// Area-average (box-filter) downscale of a source band, quantized back
/// to the nearest realized slot — the anti-aliased pose-thumb law (the
/// owner's request: the wells' art is a strong downscale; nearest
/// sampling leaves it pixelated).
#[allow(clippy::too_many_arguments)]
fn blit_scaled_area(
    fb: &mut Framebuffer,
    cel: &Im08Image,
    sx0: i32,
    sy0: i32,
    sw: u32,
    sh: u32,
    dx0: i32,
    dy0: i32,
    dw: u32,
    dh: u32,
    palette: &Palette,
) {
    let cw = cel.width as usize;
    let entries = palette.entries();
    let black = nearest_slot(entries, (0, 0, 0));
    for dy in 0..dh as i32 {
        let sy_a = sy0 + ((dy as f32 * sh as f32 / dh as f32).floor() as i32).max(0);
        let sy_b = (sy0 + (((dy + 1) as f32 * sh as f32 / dh as f32).ceil() as i32) - 1)
            .min(sy0 + sh as i32 - 1);
        for dx in 0..dw as i32 {
            let sx_a = sx0 + ((dx as f32 * sw as f32 / dw as f32).floor() as i32).max(0);
            let sx_b = (sx0 + (((dx + 1) as f32 * sw as f32 / dw as f32).ceil() as i32) - 1)
                .min(sx0 + sw as i32 - 1);
            let (mut r, mut g, mut b, mut n) = (0i32, 0i32, 0i32, 0i32);
            let mut sy = sy_a;
            while sy <= sy_b {
                let mut sx = sx_a;
                while sx <= sx_b {
                    if sx >= 0
                        && sy >= 0
                        && (sx as usize) < cw
                        && (sy as usize) < cel.height as usize
                    {
                        let v = cel.pixels[sy as usize * cw + sx as usize];
                        if v != 255 {
                            let c = &entries[if v == 0 { black as usize } else { v as usize }];
                            r += c.r as i32;
                            g += c.g as i32;
                            b += c.b as i32;
                            n += 1;
                        }
                    }
                    sx += 1;
                }
                sy += 1;
            }
            if n == 0 {
                continue;
            }
            let slot = dither_slot(entries, ((r / n) as u8, (g / n) as u8, (b / n) as u8), dx0 + dx, dy0 + dy);
            set_px(fb, dx0 + dx, dy0 + dy, slot);
        }
    }
}

/// Nearest-neighbor sample of a source rect into a (dw × dh) dest — the
/// sprite blit law at scale: skip 255, translate source 0 → plane 255
/// (black ink), clipped. NO allocation, NO palette round-trip: the thin
/// ink survives verbatim.
#[allow(clippy::too_many_arguments)]
fn blit_scaled_nearest(
    fb: &mut Framebuffer,
    cel: &Im08Image,
    sx0: i32,
    sy0: i32,
    sw: u32,
    sh: u32,
    dx0: i32,
    dy0: i32,
    dw: u32,
    dh: u32,
) {
    let cw = cel.width as usize;
    let fw = fb.width() as usize;
    let fh = fb.height() as i32;
    let plane = fb.plane_mut();
    for dy in 0..dh as i32 {
        let py = dy0 + dy;
        if py < 0 || py >= fh {
            continue;
        }
        let sy = sy0 + ((dy as f32 * sh as f32 / dh as f32) as i32).min(sh as i32 - 1);
        for dx in 0..dw as i32 {
            let px = dx0 + dx;
            if px < 0 || px >= fw as i32 {
                continue;
            }
            let sx = sx0 + ((dx as f32 * sw as f32 / dw as f32) as i32).min(sw as i32 - 1);
            let v = cel.pixels[sy as usize * cw + sx as usize];
            if v == 255 {
                continue;
            }
            plane[py as usize * fw + px as usize] = if v == 0 { 255 } else { v };
        }
    }
}

// ---------------------------------------------------------------------------
// Public composition helpers (the host/GUI builds the picker art here).
// ---------------------------------------------------------------------------

/// THE PICKER PORTRAIT SOURCE (the owner's editor-01 law: "the ACTORS RF
/// stance art or the face/eye overlay composite"): merge the FACE cel
/// (base+4), the EYE overlay (base+10+w1, neutral when `eye` is the base
/// form) and the closed-lips MOUTH (base+30) into one Im08 in the actor
/// window's coordinate space — each layer at its own Im08 anchor minus the
/// stage pin (11,7), skip-255, index 0 ink preserved. The composite feeds
/// [`draw_head_crop`] (picker slots) and [`draw_composite_fit`] (the
/// profile dialog's portrait).
pub fn portrait_composite(
    face: &Im08Image,
    eye: Option<&Im08Image>,
    mouth: Option<&Im08Image>,
) -> Im08Image {
    const PIN_X: i32 = 11;
    const PIN_Y: i32 = 7;
    let layers: [Option<&Im08Image>; 3] = [Some(face), eye, mouth];
    let mut x0 = i32::MAX;
    let mut y0 = i32::MAX;
    let mut x1 = i32::MIN;
    let mut y1 = i32::MIN;
    for l in layers.iter().flatten() {
        let ax = l.anchor_x as i32 - PIN_X;
        let ay = l.anchor_y as i32 - PIN_Y;
        x0 = x0.min(ax);
        y0 = y0.min(ay);
        x1 = x1.max(ax + l.width as i32);
        y1 = y1.max(ay + l.height as i32);
    }
    let w = (x1 - x0).max(1) as u32;
    let h = (y1 - y0).max(1) as u32;
    let mut pixels = vec![255u8; (w * h) as usize];
    for l in layers.iter().flatten() {
        let ax = l.anchor_x as i32 - PIN_X - x0;
        let ay = l.anchor_y as i32 - PIN_Y - y0;
        for row in 0..l.height as usize {
            for col in 0..l.width as usize {
                let v = l.pixels[row * l.width as usize + col];
                if v == 255 {
                    continue;
                }
                pixels[(ay + row as i32) as usize * w as usize + (ax + col as i32) as usize] = v;
            }
        }
    }
    Im08Image {
        width: w,
        height: h,
        anchor_x: x0 as i16,
        anchor_y: y0 as i16,
        pixels,
        row_bytes: ((w + 3) & !3) as usize,
        transparent_index: Some(255),
        mask: None,
    }
}

/// THE STRIP MINI TEXT (the editor-03 golden: "Slacker" / "ComicBooks") —
/// the role's singular form and the hobby's short form, first letters
/// capitalized, the hobby's spaces dropped.
pub fn strip_mini_text(role_singular: &str, hobby_short: &str) -> (String, String) {
    let cap = |s: &str| {
        let mut c = s.to_string();
        if let Some(f) = c.get_mut(0..1) {
            f.make_ascii_uppercase();
        }
        c
    };
    (cap(role_singular), cap(&hobby_short.replace(' ', "")))
}

// ---------------------------------------------------------------------------
// Hit testing — the interaction layer's map (editor rect → widget).
// ---------------------------------------------------------------------------

/// A clicked chrome widget (canvas coordinates via the 2× display scale).
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum EditorHit {
    /// The stage panel (canvas coords within) — actor hit-testing continues
    /// in the interaction layer.
    StagePanel(i32, i32),
    ScriptOval,
    EditSceneOval,
    TheaterOval,
    PlayBtn,
    SfxBtn,
    IdeaBtn,
    TitleBtn,
    PronBtn,
    NameDropdown,
    MoodDropdown,
    PoseThumb(usize),
    FlipBtn,
    ActionBtn,
    SettingThumb(usize),
    /// THE STRIP PAGING ARROWS (round 224): cel 953's baked boxes — the
    /// block jump's (181) and the strip window's (182) mouse twins.
    SettingStripUp,
    SettingStripDown,
    CharacterStripUp,
    CharacterStripDown,
    CharacterThumb(usize),
    /// The script pane's scrollbar: the up/down arrow buttons (k=0 is UP —
    /// the golden's own bottom order) and the trough above them (carries
    /// the click y — the page-toward-click law).
    ScrollUp,
    ScrollDown,
    ScrollTrough(i32),
    ScriptPane,
    DialogCancel,
    DialogOk,
    /// The save guard's Save / Don't Save arms (BLTd 131 — the close
    /// guard; Save saves then closes, Don't Save closes without saving).
    DialogSave,
    DialogDontSave,
    /// The Voice picker's kind-26 well (BLTd 205): opens the 26-row vt
    /// table as the picker's popup.
    DialogVoiceWell,
    /// The Titles dialog's duration well (round 221): opens BLTd 208's
    /// kind-26 menu — the five authored rows.
    DialogTitlesDuration,
    /// The SFX dialog's category well (round 223): opens the decoded
    /// categories popup (the sndF 0..13 names).
    DialogSfxCategory,
    /// The SFX dialog's list row (round 221): the clicked row selects
    /// (the WINDOWED list's absolute row — `sfx_scroll` + the visible
    /// row).
    DialogSfxRow(usize),
    /// The SFX scrollbar's trough (round 221): pages toward the click
    /// outside the thumb; the interaction layer grabs the thumb when
    /// the press lands on it.
    DialogSfxScrollTrough(i32),
    /// The SFX scrollbar's arrows (round 221): step one row.
    DialogSfxScrollUp,
    DialogSfxScrollDown,
    DialogSpeak,
    DialogSilence,
    DialogIdeaStory,
    DialogIdeaTwist,
    DialogIdeaDialogue,
    DialogPronSpeak,
    DialogChangeAll,
    /// An open menu's item.
    MenuItem(usize),
    None,
}

fn within(x: i32, y: i32, r: (i32, i32, u32, u32)) -> bool {
    x >= r.0 && y >= r.1 && x < r.0 + r.2 as i32 && y < r.1 + r.3 as i32
}

/// Map a canvas point to the widget under it. `dialog_btn` distinguishes the
/// dialog's OK/Cancel/Speak group per [`Dialog`].
pub fn hit_test(x: i32, y: i32, state: &EditorState) -> EditorHit {
    // Menus float above everything.
    if let Some(menu) = &state.menu {
        let h = (menu.items.len() as f32 * menu.pitch).ceil() as i32;
        let mut w = 40i32;
        // (width recomputed loosely; the interaction layer uses the same law)
        w += 120;
        if x >= menu.x && x < menu.x + w && y >= menu.y && y < menu.y + h + 2 {
            let idx = ((y - menu.y - 1) as f32 / menu.pitch) as usize;
            if idx < menu.items.len() {
                return EditorHit::MenuItem(idx);
            }
        }
        return EditorHit::None;
    }
    // Round 216: the canvas no longer claims rows 0..MENU_BAR_H — the
    // menu bar is the SCREEN's, drawn by the host in its own strip; the
    // bar's hits never reach this canvas map.
    // Dialogs own the stage area.
    if state.dialog != Dialog::None {
        for (label, bx, by, bw, bh, _) in match state.dialog {
            Dialog::SoundEffects => DLG_SFX_BUTTONS.to_vec(),
            Dialog::Titles => DLG_TITLES_BUTTONS.to_vec(),
            Dialog::Pronounce => DLG_PRON_BUTTONS.to_vec(),
            Dialog::IdeaMachine => DLG_IDEA_OK_BUTTONS.to_vec(),
            Dialog::Profile => DLG_PROFILE_BUTTONS.to_vec(),
            // The BLTd gap surfaces: the census-derived button rows.
            Dialog::Alert(id) => alert_buttons(id).to_vec(),
            Dialog::NamePrompt => DLG_NAMEPROMPT_BUTTONS.to_vec(),
            Dialog::VoicePicker => DLG_VOICE_BUTTONS.to_vec(),
            Dialog::ArtPanel(206) => DLG_ART206_BUTTONS.to_vec(),
            Dialog::ArtPanel(_) => Vec::new(),
            Dialog::None => Vec::new(),
        } {
            if within(x, y, (bx, by, bw, bh)) {
                return match label {
                    "Cancel" => EditorHit::DialogCancel,
                    "OK" => EditorHit::DialogOk,
                    "Save" => EditorHit::DialogSave,
                    "Don\u{2019}t Save" => EditorHit::DialogDontSave,
                    "Speak" => EditorHit::DialogSpeak,
                    "Silence" => EditorHit::DialogSilence,
                    "Story Starter" => EditorHit::DialogIdeaStory,
                    "Plot Twist" => EditorHit::DialogIdeaTwist,
                    _ => EditorHit::DialogIdeaDialogue,
                };
            }
        }
        if state.dialog == Dialog::VoicePicker && within(x, y, DLG_VOICE_WELL) {
            return EditorHit::DialogVoiceWell;
        }
        // THE TITLES DURATION WELL (round 221): BLTd 208's kind-26 menu
        // (the round-107 audit) carries exactly the five authored rows —
        // the well opens that picker.
        if state.dialog == Dialog::Titles && within(x, y, TITLES_SECONDS_DROPDOWN) {
            return EditorHit::DialogTitlesDuration;
        }
        // THE CATEGORY WELL (round 223): the dropdown opens the decoded
        // categories popup (the sndF 0..13 names, in table order).
        if state.dialog == Dialog::SoundEffects && within(x, y, SFX_CATEGORY_DROPDOWN) {
            return EditorHit::DialogSfxCategory;
        }
        // The scrollbar FIRST (round 221): it sits INSIDE the list box's
        // right edge (the census rects overlap — 311..327 ⊂ 58..327).
        // The trough pages toward the click outside the thumb (the
        // interaction layer grabs the thumb), the two arrows step (the
        // draw's 13 px band). The list's rows come second: a click
        // selects the row (the WINDOWED list's absolute row).
        if state.dialog == Dialog::SoundEffects {
            if within(x, y, SFX_LIST_SCROLLBAR) {
                for (k, (ax, ay, aw, ah)) in sfx_scroll_arrow_rects()
                    .iter()
                    .enumerate()
                {
                    if within(x, y, (*ax, *ay, *aw, *ah)) {
                        return if k == 0 {
                            EditorHit::DialogSfxScrollUp
                        } else {
                            EditorHit::DialogSfxScrollDown
                        };
                    }
                }
                return EditorHit::DialogSfxScrollTrough(y);
            }
            if within(x, y, SFX_LIST_BOX) {
                let row = ((y - SFX_LIST_BOX.1 - 3) / SFX_LIST_PITCH)
                    .clamp(0, SFX_LIST_ROWS as i32 - 1);
                return EditorHit::DialogSfxRow(state.sfx_scroll + row as usize);
            }
        }
        if state.dialog == Dialog::Pronounce && within(x, y, PRON_CHANGE_ALL) {
            return EditorHit::DialogChangeAll;
        }
        if matches!(
            state.dialog,
            Dialog::SoundEffects
                | Dialog::Titles
                | Dialog::Pronounce
                | Dialog::IdeaMachine
                | Dialog::Profile
                | Dialog::Alert(_)
                | Dialog::NamePrompt
                | Dialog::VoicePicker
                | Dialog::ArtPanel(_)
        ) {
            return EditorHit::None;
        }
    }
    // Sidebar buttons.
    let oval_w = 90u32;
    if within(x, y, (DEST_SCRIPT_BTN.0, DEST_SCRIPT_BTN.1, oval_w, 44)) {
        return EditorHit::ScriptOval;
    }
    if within(x, y, (DEST_EDIT_SCENE_BTN.0, DEST_EDIT_SCENE_BTN.1, oval_w, 44)) {
        return EditorHit::EditSceneOval;
    }
    if within(x, y, (DEST_THEATER_BTN.0, DEST_THEATER_BTN.1, oval_w, 44)) {
        return EditorHit::TheaterOval;
    }
    if within(x, y, (DEST_PLAY_BTN.0, DEST_PLAY_BTN.1, 31, 44)) {
        return EditorHit::PlayBtn;
    }
    if within(x, y, (DEST_SFX_BTN.0, DEST_SFX_BTN.1, 25, 35)) {
        return EditorHit::SfxBtn;
    }
    if within(x, y, (DEST_IDEA_BTN.0, DEST_IDEA_BTN.1, 25, 35)) {
        return EditorHit::IdeaBtn;
    }
    if within(x, y, (DEST_TITLE_BTN.0, DEST_TITLE_BTN.1, 25, 35)) {
        return EditorHit::TitleBtn;
    }
    if within(x, y, (DEST_PRON_BTN.0, DEST_PRON_BTN.1, 25, 35)) {
        return EditorHit::PronBtn;
    }
    // Character strip.
    if state.strip_loaded {
        if within(x, y, NAME_DROPDOWN) {
            return EditorHit::NameDropdown;
        }
        if within(x, y, MOOD_DROPDOWN) {
            return EditorHit::MoodDropdown;
        }
        for (i, well) in POSE_WELLS.iter().enumerate() {
            if within(x, y, *well) {
                return EditorHit::PoseThumb(i);
            }
        }
        if within(x, y, (DEST_FLIP.0, DEST_FLIP.1, 54, 48)) {
            return EditorHit::FlipBtn;
        }
        if within(x, y, (564, 262, 70, 48)) {
            return EditorHit::ActionBtn;
        }
    }
    // Setup picker rows.
    if state.pane == Pane::Setup && y >= 313 {
        // THE STRIP PAGING ARROWS first (round 224): cel 953's baked
        // boxes beside each strip — the block jump's and the strip
        // window's mouse twins.
        if within(x, y, SETTING_STRIP_UP) {
            return EditorHit::SettingStripUp;
        }
        if within(x, y, SETTING_STRIP_DOWN) {
            return EditorHit::SettingStripDown;
        }
        if within(x, y, CHARACTER_STRIP_UP) {
            return EditorHit::CharacterStripUp;
        }
        if within(x, y, CHARACTER_STRIP_DOWN) {
            return EditorHit::CharacterStripDown;
        }
        for (i, rect) in setting_slot_rects().iter().enumerate() {
            if within(x, y, *rect) {
                return EditorHit::SettingThumb(i);
            }
        }
        for (i, rect) in character_slot_rects().iter().enumerate() {
            if within(x, y, *rect) {
                return EditorHit::CharacterThumb(i);
            }
        }
    }
    // The stage panel (AFTER the strip so the strip wins at overlaps).
    if within(x, y, STAGE_PANEL) {
        return EditorHit::StagePanel(x - STAGE_PANEL.0, y - STAGE_PANEL.1);
    }
    if y >= 312 && state.pane == Pane::Script {
        // The scrollbar owns its column: arrows first (k=0 UP — the draw
        // law's own order), then the trough (page toward the click).
        let (sbx, sby, sbw, sbh) = SCRIPT_SCROLLBAR;
        let (ax, ay) = SCRIPT_ARROWS_AT;
        if within(x, y, (ax, ay, sbw, SCRIPT_SCROLL_ARROW_H)) {
            return EditorHit::ScrollUp;
        }
        if within(
            x,
            y,
            (
                ax,
                ay + SCRIPT_SCROLL_ARROW_H as i32,
                sbw,
                SCRIPT_SCROLL_ARROW_H,
            ),
        ) {
            return EditorHit::ScrollDown;
        }
        if within(x, y, (sbx, sby, sbw, sbh)) {
            return EditorHit::ScrollTrough(y);
        }
        return EditorHit::ScriptPane;
    }
    EditorHit::None
}
