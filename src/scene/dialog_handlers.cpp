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

// FUN_1048_025c @ 1048:025c — SceneDialog: constructor
//   Allocates and initializes the scene editing dialog.

// FUN_1048_0895 @ 1048:0895 — SceneDialog: destructor
// FUN_1048_091d @ 1048:091d — SceneDialog: WM_INITDIALOG handler
//   Called when the dialog is first created. Sets up controls and fonts.

// FUN_1048_0db0 @ 1048:0db0 — SceneDialog: main DlgProc
//   Large function (~60 lines). The main dialog procedure that dispatches
//   Windows messages (WM_COMMAND, WM_PAINT, WM_SIZE, etc.)

// FUN_1048_0e4f @ 1048:0e4f — SceneDialog: WM_COMMAND handler
//   Dispatches menu/toolbar commands.

// FUN_1048_0e98 @ 1048:0e98 — SceneDialog: WM_PAINT handler
//   Handles dialog repainting.

// FUN_1048_0ece @ 1048:0ece — SceneDialog: WM_SIZE handler
//   Handles dialog resizing.

// FUN_1048_0f50 @ 1048:0f50 — SceneDialog: WM_MOUSEMOVE handler
//   Handles mouse movement for drag operations.

// FUN_1048_108f @ 1048:108f — SceneDialog: WM_LBUTTONDOWN handler
//   Handles left-click selection of scene elements.

// FUN_1048_10fc @ 1048:10fc — SceneDialog: WM_LBUTTONUP handler
//   Handles mouse button release (end drag).

// FUN_1048_115f @ 1048:115f — SceneDialog: check demo mode
//   Returns whether the app is running in demo mode.
//   References: "You_can_view_the_many_selections..."

// FUN_1048_11a9 @ 1048:11a9 — SceneDialog: show demo message
//   Displays a message about available features in demo mode.

// FUN_1048_11e8 @ 1048:11e8 — SceneDialog: WM_KEYDOWN handler
//   Handles keyboard input (arrow keys, delete, etc.)

// FUN_1048_1262 @ 1048:1262 — SceneDialog: get selected element

// FUN_1048_1294 @ 1048:1294 — SceneDialog: set selected element

// FUN_1048_12cd @ 1048:12cd — SceneDialog: update toolbar state
//   Enables/disables toolbar buttons based on selection.

// FUN_1048_1350 @ 1048:1350 — SceneDialog: context menu handler
//   Large function (~40 lines). Shows right-click context menu.

// FUN_1048_13f7 @ 1048:13f7 — SceneDialog: toolbar button handler
// FUN_1048_1458 @ 1048:1458 — SceneDialog: status bar update
// FUN_1048_15e2 @ 1048:15e2 — SceneDialog: idle processing


// ========================================================================
// SEGMENT 1078: Menu Command Handlers (7 functions)
// ========================================================================

// FUN_1078_0059 @ 1078:0059 — Menu: File→New handler
//   References: "New_menu_item_doesn_t_work"
//   In full version: creates a new scene document.
//   In demo: shows "New menu item doesn't work" message.

// FUN_1078_01a8 @ 1078:01a8 — Menu: File→Open handler
//   Large function (~30 lines).
//   References: "Open_menu_item_doesn_t_work"
//   In full version: opens file browser dialog.

// FUN_1078_063d @ 1078:063d — Menu: File→Close handler
//   References: "Close_menu_item_doesn_t_work"

// FUN_1078_0698 @ 1078:0698 — Menu: File→Save handler
//   Saves the current scene document.

// FUN_1078_0758 @ 1078:0758 — Menu: File→Save As handler
//   Large function (~20 lines).
//   References: "Save_As_menu_item_doesn_t_work"
//   In full version: shows Save As dialog.

// FUN_1078_08b1 @ 1078:08b1 — Menu: File→Print handler
//   References: "Print_menu_item_doesn_t_work"

// FUN_1078_08e1 @ 1078:08e1 — Menu: File→Page Setup handler
//   References: "PageSetup_menu_item_doesn_t_work"


// ========================================================================
// SEGMENT 1080: Large Dialog Procedures (13 functions)
//
// These are the BIG dialog procedures — each is hundreds of lines of
// decompiled code. They implement the core UI for scene editing.
// ========================================================================

// FUN_1080_05c9 @ 1080:05c9 — MainSceneWndProc
//   Large function (~50 lines). The main scene window procedure.
//   Dispatches WM_CREATE, WM_DESTROY, WM_SIZE, WM_PAINT, etc.

// FUN_1080_0785 @ 1080:0785 — SceneEditorDlgProc
//   Large function (~60 lines). Dialog procedure for the scene editor.
//   Handles WM_INITDIALOG, WM_COMMAND, WM_NOTIFY.

// FUN_1080_08af @ 1080:08af — CharacterSelectDlgProc
//   Large function (~55 lines). Dialog for selecting characters
//   to add to the scene.

// FUN_1080_09d3 @ 1080:09d3 — ScenePropertiesDlgProc
//   Large function (~100 lines). Dialog for editing scene properties
//   (background, dimensions, title, author).

// FUN_1080_0c51 @ 1080:0c51 — TextEditDlgProc
//   THE LARGEST DIALOG PROC (~550 lines!).
//   Handles the script text editing dialog. Manages:
//   - Text selection and clipboard operations
//   - Character speech input
//   - Undo/redo support
//   - Drag-and-drop text editing
//   - Keyboard shortcuts

// FUN_1080_111f @ 1080:111f — AboutBoxDlgProc
//   Simple dialog showing the Hollywood High about box.

// FUN_1080_1150 @ 1080:1150 — RegistrationDlgProc
//   Dialog procedure for the registration/activation dialog.

// FUN_1080_23d6 @ 1080:23d6 — SaveChangesDlgProc
//   Large function (~70 lines). "Do you want to save your changes?" dialog.
//   References: "Do_you_want_to_save_your_changes"

// FUN_1080_24e6 @ 1080:24e6 — OverwriteConfirmDlgProc
//   Confirms file overwrite.

// FUN_1080_254a @ 1080:254a — ErrorReportDlgProc
//   Large function (~30 lines). Shows error details to user.

// FUN_1080_25a8 @ 1080:25a8 — ProgressDialogProc
//   Large function (~25 lines). Shows progress for long operations.

// FUN_1080_25e5 @ 1080:25e5 — FontSelectDlgProc
//   Large function (~30 lines). Font selection dialog.

// FUN_1080_2633 @ 1080:2633 — VoiceSelectDlgProc
//   Large function (~30 lines). TTS voice selection dialog.


// ========================================================================
// SEGMENT 1088: Dialog Sub-Procedures (8 functions)
// ========================================================================

// FUN_1088_0039 @ 1088:0039 — SubProc: custom draw handler
//   Large function (~25 lines). Custom drawing for dialog controls.

// FUN_1088_00dd @ 1088:00dd — SubProc: list box handler
//   Large function (~15 lines). Custom list box behavior.

// FUN_1088_01b6 @ 1088:01b6 — SubProc: combo box handler
//   Large function (~45 lines). Custom combo box behavior.

// FUN_1088_0315 @ 1088:0315 — SubProc: edit control handler
//   Large function (~25 lines). Custom edit control for text input.

// FUN_1088_1d63 @ 1088:1d63 — SubProc: scroll bar handler
// FUN_1088_1e06 @ 1088:1e06 — SubProc: button handler
// FUN_1088_1e24 @ 1088:1e24 — SubProc: static control handler
// FUN_1088_1e42 @ 1088:1e42 — SubProc: toolbar handler


// ========================================================================
// SEGMENT 1108: Dialog/UI Management (21 functions)
//
// Higher-level UI management including dialog creation, registration,
// and the confirmation/prompt dialogs.
// ========================================================================

// FUN_1108_025c @ 1108:025c — DialogManager: create dialog
//   Large function (~40 lines). Creates and registers a new dialog.

// FUN_1108_0356 @ 1108:0356 — DialogManager: destroy dialog
//   Large function (~40 lines). Destroys a dialog and releases resources.

// FUN_1108_05b9 @ 1108:05b9 — DialogManager: show dialog
// FUN_1108_05fe @ 1108:05fe — DialogManager: hide dialog

// FUN_1108_0667 @ 1108:0667 — DialogManager: update dialog layout
//   Large function (~140 lines!). Complex layout recalculation.

// FUN_1108_07a9 @ 1108:07a9 — DialogManager: process dialog message
//   Large function (~40 lines).

// FUN_1108_0b3f @ 1108:0b3f — DialogManager: get active dialog
// FUN_1108_0e42 @ 1108:0e42 — PromptDialog: create
//   Large function (~55 lines). Creates a prompt/confirmation dialog.

// FUN_1108_0f3c @ 1108:0f3c — PromptDialog: process result

// FUN_1108_0fa8 @ 1108:0fa8 — ConfirmDialog: create
//   Large function (~35 lines). Creates a yes/no confirmation dialog.

// FUN_1108_105a @ 1108:105a — ConfirmDialog: show
// FUN_1108_10a6 @ 1108:10a6 — MessageDialog: create
//   Large function (~30 lines). Creates an informational message dialog.

// FUN_1108_11fd @ 1108:11fd — InputDialog: create
//   Large function (~30 lines). Creates a text input dialog.

// FUN_1108_12cc @ 1108:12cc — FileDialog: create
//   Large function (~40 lines). Creates a file open/save dialog.

// FUN_1108_13e5 @ 1108:13e5 — FontDialog: create
// FUN_1108_1486 @ 1108:1486 — ColorDialog: create
// FUN_1108_1595 @ 1108:1595 — PrintDialog: create

// FUN_1108_163c @ 1108:163c — DialogUtils: center dialog on screen
// FUN_1108_1668 @ 1108:1668 — DialogUtils: set dialog icon

// FUN_1108_1907 @ 1108:1907 — DialogUtils: load string resource
//   Large function (~55 lines). Loads a string from the resource table.

// FUN_1108_1d6a @ 1108:1d6a — DialogUtils: format dialog string
