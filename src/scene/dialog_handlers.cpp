/*
 * MAIN16.DLL — Dialog Handlers
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 1048, 1078, 1080, 1088, 1108
 *
 * These segments implement the Windows dialog procedures (DlgProc) and
 * menu handlers for the scene editing UI. They handle:
 *   - Menu command dispatch (File→New/Open/Save/Save As/Print/Page Setup/Close)
 *   - Dialog box creation and management
 *   - User interaction callbacks for the scene editor
 *   - Window procedure hooks for keyboard/mouse input
 *   - Print/Page Setup dialog integration
 *
 * String references reveal the menu handlers:
 *   "Open_menu_item_doesn_t_work"  — stub for demo/locked version
 *   "New_menu_item_doesn_t_work"   — stub for demo/locked version
 *   "Close_menu_item_doesn_t_work" — stub for demo/locked version
 *   "Save_As_menu_item_doesn_t_work" — stub for demo/locked version
 *   "Print_menu_item_doesn_t_work"  — stub for demo/locked version
 *   "PageSetup_menu_item_doesn_t_work" — stub for demo/locked version
 *   "Do_you_want_to_save_your_changes" — save confirmation dialog
 *
 * In the demo version, many menu items are replaced with stubs that
 * show "doesn't work" messages. The full version has working implementations.
 *
 * Raw Ghidra output: decomp/main16_raw.c
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 1048: Scene Dialog Procedures (20 functions)
//
// These functions implement the main scene editing dialog — the primary
// UI where users compose scenes, assign characters, and write scripts.
// ========================================================================

// SceneDialog::SceneDialog @ 1048:025c (FUN_1048_025c)
//   Allocates and initializes the scene editing dialog.

// SceneDialog::~SceneDialog @ 1048:0895 (FUN_1048_0895)
//   SceneDialog: destructor
// SceneDialog::OnInitDialog @ 1048:091d (FUN_1048_091d)
//   Called when the dialog is first created. Sets up controls and fonts.

// IsPunct @ 1048:0db0 (FUN_1048_0db0)
//   (the old "SceneDialog: main DlgProc" label was wrong — punctuation classifier (main16_raw.c:10107))
//   Large function (~60 lines). The main dialog procedure that dispatches
//   Windows messages (WM_COMMAND, WM_PAINT, WM_SIZE, etc.)

// IsSentenceBreak @ 1048:0e4f (FUN_1048_0e4f)
//   (the old "WM_COMMAND handler" label was wrong — sentence-break classifier)
//   Dispatches menu/toolbar commands.

// IsSpace @ 1048:0e98 (FUN_1048_0e98)
//   (the old "WM_PAINT handler" label was wrong — CR/LF/space classifier (main16_raw.c:10194))
//   Handles dialog repainting.

// CapitalizeSentences @ 1048:0ece (FUN_1048_0ece)
//   (the old "WM_SIZE handler" label was wrong — sentence capitalizer)
//   Handles dialog resizing.

// CollapseSpaceBeforePunct @ 1048:0f50 (FUN_1048_0f50)
//   (the old "WM_MOUSEMOVE handler" label was wrong — space-before-punct collapser)
//   Handles mouse movement for drag operations.

// IsSentenceEnd @ 1048:108f (FUN_1048_108f)
//   (the old "WM_LBUTTONDOWN handler" label was wrong — sentence-end flag (main16_raw.c:10297))
//   Handles left-click selection of scene elements.

// IsVowel @ 1048:10fc (FUN_1048_10fc)
//   (the old "WM_LBUTTONUP handler" label was wrong — AEIOU classifier [NAMED 2026-10-19; body at main16_raw.c:10338])
//   Handles mouse button release (end drag).

// IsAlnum @ 1048:115f (FUN_1048_115f)
//   (the old "check demo mode" label was wrong — digit||alpha classifier [NAMED 2026-10-19; body at main16_raw.c:10375])
//   Returns whether the app is running in demo mode.
//   References: "You_can_view_the_many_selections..."

// IsAlpha @ 1048:11a9 (FUN_1048_11a9)
//   (the old "show demo message" label was wrong — A-Za-z classifier [NAMED 2026-10-19; body at main16_raw.c:10397])
//   Displays a message about available features in demo mode.

// IsDigit @ 1048:11e8 (FUN_1048_11e8)
//   (the old "WM_KEYDOWN handler" label was wrong — 0-9 classifier)
//   Handles keyboard input (arrow keys, delete, etc.)

// IsLower @ 1048:1262 (FUN_1048_1262)
//   (the old "get selected element" label was wrong — a-z classifier)

// ToUpper @ 1048:1294 (FUN_1048_1294)
//   (the old "set selected element" label was wrong — lower-to-upper)

// SceneDialog::UpdateToolbar @ 1048:12cd (FUN_1048_12cd)
//   Enables/disables toolbar buttons based on selection.

// SceneDialog::ContextMenu @ 1048:1350 (FUN_1048_1350)
//   Large function (~40 lines). Shows right-click context menu.

// Strncat @ 1048:13f7 (FUN_1048_13f7)
//   (the old "toolbar button handler" label was wrong — bounded append + terminate [NAMED 2026-10-19; body at main16_raw.c:10542])
// StrInsert @ 1048:1458 (FUN_1048_1458)
//   (the old "status bar update" label was wrong — shift tail then copy insert [NAMED 2026-10-19; body at main16_raw.c:10566])
// RefreshText @ 1048:15e2 (FUN_1048_15e2)
//   (the old "idle processing" label was wrong — CollapseSpaceBeforePunct + record refresh [NAMED 2026-10-19; body at main16_raw.c:10592])


// ========================================================================
// SEGMENT 1078: Menu Command Handlers (7 functions)
// ========================================================================

// MenuFileNew @ 1078:0059 (FUN_1078_0059)
//   References: "New_menu_item_doesn_t_work"
//   In full version: creates a new scene document.
//   In demo: shows "New menu item doesn't work" message.

// MenuFileOpen @ 1078:01a8 (FUN_1078_01a8)
//   Large function (~30 lines).
//   References: "Open_menu_item_doesn_t_work"
//   In full version: opens file browser dialog.

// MenuFileClose @ 1078:063d (FUN_1078_063d)
//   References: "Close_menu_item_doesn_t_work"

// MenuFileSave @ 1078:0698 (FUN_1078_0698)
//   Saves the current scene document.

// MenuFileSaveAs @ 1078:0758 (FUN_1078_0758)
//   Large function (~20 lines).
//   References: "Save_As_menu_item_doesn_t_work"
//   In full version: shows Save As dialog.

// MenuFilePrint @ 1078:08b1 (FUN_1078_08b1)
//   References: "Print_menu_item_doesn_t_work"

// MenuFilePageSetup @ 1078:08e1 (FUN_1078_08e1)
//   References: "PageSetup_menu_item_doesn_t_work"


// ========================================================================
// SEGMENT 1080: Large Dialog Procedures (13 functions)
//
// These are the BIG dialog procedures — each is hundreds of lines of
// decompiled code. They implement the core UI for scene editing.
// ========================================================================

// MainSceneWndProc @ 1080:05c9 (FUN_1080_05c9)
//   Large function (~50 lines). The main scene window procedure.
//   Dispatches WM_CREATE, WM_DESTROY, WM_SIZE, WM_PAINT, etc.

// SceneEditorDlgProc @ 1080:0785 (FUN_1080_0785)
//   Large function (~60 lines). Dialog procedure for the scene editor.
//   Handles WM_INITDIALOG, WM_COMMAND, WM_NOTIFY.

// CharacterSelectDlgProc @ 1080:08af (FUN_1080_08af)
//   Large function (~55 lines). Dialog for selecting characters
//   to add to the scene.

// ScenePropertiesDlgProc @ 1080:09d3 (FUN_1080_09d3)
//   Large function (~100 lines). Dialog for editing scene properties
//   (background, dimensions, title, author).

// TextEditDlgProc @ 1080:0c51 (FUN_1080_0c51)
//   THE LARGEST DIALOG PROC (~550 lines!).
//   Handles the script text editing dialog. Manages:
//   - Text selection and clipboard operations
//   - Character speech input
//   - Undo/redo support
//   - Drag-and-drop text editing
//   - Keyboard shortcuts

// AboutBox @ 1080:111f (FUN_1080_111f)
//   Simple dialog showing the Hollywood High about box.

// RegistrationDlgProc @ 1080:1150 (FUN_1080_1150)
//   Dialog procedure for the registration/activation dialog.

// SaveChangesDlgProc @ 1080:23d6 (FUN_1080_23d6)
//   Large function (~70 lines). "Do you want to save your changes?" dialog.
//   References: "Do_you_want_to_save_your_changes"

// OverwriteConfirmDlgProc @ 1080:24e6 (FUN_1080_24e6)
//   Confirms file overwrite.

// ErrorReportDlgProc @ 1080:254a (FUN_1080_254a)
//   Large function (~30 lines). Shows error details to user.

// ProgressDialogProc @ 1080:25a8 (FUN_1080_25a8)
//   Large function (~25 lines). Shows progress for long operations.

// FontSelectDlgProc @ 1080:25e5 (FUN_1080_25e5)
//   Large function (~30 lines). Font selection dialog.

// VoiceSelectDlgProc @ 1080:2633 (FUN_1080_2633)
//   Large function (~30 lines). TTS voice selection dialog.


// ========================================================================
// SEGMENT 1088: Dialog Sub-Procedures (8 functions)
// ========================================================================

// SubProc::CustomDraw @ 1088:0039 (FUN_1088_0039)
//   Large function (~25 lines). Custom drawing for dialog controls.

// SubProc::ListBox @ 1088:00dd (FUN_1088_00dd)
//   Large function (~15 lines). Custom list box behavior.

// SubProc::ComboBox @ 1088:01b6 (FUN_1088_01b6)
//   Large function (~45 lines). Custom combo box behavior.

// SubProc::EditControl @ 1088:0315 (FUN_1088_0315)
//   Large function (~25 lines). Custom edit control for text input.

// SubProc::ScrollBar @ 1088:1d63 (FUN_1088_1d63)
//   SubProc: scroll bar handler
// SubProc::Button @ 1088:1e06 (FUN_1088_1e06)
//   SubProc: button handler
// SubProc::Static @ 1088:1e24 (FUN_1088_1e24)
//   SubProc: static control handler
// SubProc::Toolbar @ 1088:1e42 (FUN_1088_1e42)
//   SubProc: toolbar handler


// ========================================================================
// SEGMENT 1108: Dialog/UI Management (21 functions)
//
// Higher-level UI management including dialog creation, registration,
// and the confirmation/prompt dialogs.
// ========================================================================

// DialogBaseCtor @ 1108:025c (FUN_1108_025c)
//   Large function (~40 lines). Creates and registers a new dialog.

// DialogBaseDtor @ 1108:0356 (FUN_1108_0356)
//   Large function (~40 lines). Destroys a dialog and releases resources.

// Dismiss @ 1108:05b9 (FUN_1108_05b9)
//   (census "show dialog" conflicts with the map "dismiss" finding — map kept)
// DialogHide @ 1108:05fe (FUN_1108_05fe)
//   DialogManager: hide dialog

// UpdateLayout @ 1108:0667 (FUN_1108_0667)
//   Large function (~140 lines!). Complex layout recalculation.

// ProcessMessage @ 1108:07a9 (FUN_1108_07a9)
//   Large function (~40 lines).

// GetActive @ 1108:0b3f (FUN_1108_0b3f)
//   DialogManager: get active dialog
// StringCtor @ 1108:0e42 (FUN_1108_0e42)
//   (the old "PromptDialog: create" label was wrong — string-record ctor (rope.rs))
//   Large function (~55 lines). Creates a prompt/confirmation dialog.

// StrDrop @ 1108:0f3c (FUN_1108_0f3c)
//   PromptDialog: process result

// StringCopy @ 1108:0fa8 (FUN_1108_0fa8)
//   (the old "ConfirmDialog: create" label was wrong — string copy ctor)
//   Large function (~35 lines). Creates a yes/no confirmation dialog.

// ConfirmShow @ 1108:105a (FUN_1108_105a)
//   ConfirmDialog: show
// StringAssign @ 1108:10a6 (FUN_1108_10a6)
//   (the old "MessageDialog: create" label was wrong — string assign (rope.rs))
//   Large function (~30 lines). Creates an informational message dialog.

// InputCreate @ 1108:11fd (FUN_1108_11fd)
//   Large function (~30 lines). Creates a text input dialog.

// BufGrow @ 1108:12cc (FUN_1108_12cc)
//   Large function (~40 lines). Creates a file open/save dialog.

// BufReserve @ 1108:13e5 (FUN_1108_13e5)
//   FontDialog: create
// BufAppend @ 1108:1486 (FUN_1108_1486)
//   ColorDialog: create
// PrintDialog @ 1108:1595 (FUN_1108_1595)
//   PrintDialog: create

// CenterDialog @ 1108:163c (FUN_1108_163c)
//   DialogUtils: center dialog on screen
// RecRefresh @ 1108:1668 (FUN_1108_1668)
//   DialogUtils: set dialog icon

// LoadString @ 1108:1907 (FUN_1108_1907)
//   Large function (~55 lines). Loads a string from the resource table.

// FormatDialogString @ 1108:1d6a (FUN_1108_1d6a)
//   DialogUtils: format dialog string
