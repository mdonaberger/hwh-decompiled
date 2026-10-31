/*
 * MAIN16.DLL — Script Editor, Text, and Voice Management
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 1090, 1098, 10a0, 10a8, 10f8, 1198, 11a0, 11a8, 11b0, 11b8
 *
 * This subsystem manages the script editing, text display, and voice/sound
 * output in Hollywood High. It handles:
 *   - Script line/voice arrays (segment 1090)
 *   - File open/save/close and script I/O (segment 1098)
 *   - Dialog line objects and editing (segment 10a0)
 *   - Dialog item operations (segment 10a8)
 *   - Script mode: compilation, scene token mapping, playback (segment 10f8)
 *   - Sound output and document management (segment 1198)
 *   - Voice selection and channel mapping (segment 11a0)
 *   - Character voice/sound player cleanup (segment 11a8)
 *   - Runtime exception handling and stack unwinding (segment 11b0)
 *   - Shared string/buffer reference management (segment 11b8)
 *
 * String references:
 *   "Click on the Theater button and then click Play"
 *   "You can view the many selections..."
 *   "This voice is unavailable"
 *   "Untitled" (default script name)
 *   "Do you want to save your changes?"
 *   "In the full version of Hollywood..."
 *   "Bad reference number"
 *   "File not open"
 *   "Out of memory"
 *   "Index out of range in Array"
 *   "No slot found in Map"
 *   "Hollywood High ... HHI"
 *   "PageSetup menu item doesn't work"
 *   "Print menu item doesn't work"
 *   "Close menu item doesn't work"
 *   "Open menu item doesn't work"
 *   "New menu item doesn't work"
 *   "You blew it scriptmode"
 *   "Duplicate filename and version"
 *   "Trying perform an action with a n..."
 *
 * Raw Ghidra output: decomp/main16_raw.c
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 1090: Voice/Line Array Management (8 functions)
//
// Manages arrays of voice lines within a script. Each script has
// voice line arrays indexed 0-4 (5 total) for character dialog.
// These arrays hold references to voice data objects used during
// scene playback.
// ========================================================================

// VoiceLineArray::VoiceLineArray @ 1090:025c (FUN_1090_025c)
//   Large function (~85 lines). Allocates and initializes a voice line array.
//   Creates 5 sub-arrays of voice line objects via VoiceLineArray::At (FUN_1090_085b).
//   References: "Click on the Theater button and then click Play",
//   "You can view the many selections..."

// VoiceLineArray::ValidateRefs @ 1090:04ff (FUN_1090_04ff)
//   Large function (~90 lines). Validates voice reference numbers.
//   Checks bounds (must be < 0x6e), voice count, and text range.
//   Reports errors: "Bad reference number", "This voice is unavailable",
//   "Duplicate filename and version"

// VoiceLineArray::At @ 1090:085b (FUN_1090_085b)
//   Bounds-checked array access. Returns pointer to element at param_2.
//   Calls Fatal (FUN_10e0_1a6d) on out-of-range: "Index out of range in Array"

// VoiceLineArray::AllocElem @ 1090:089c (FUN_1090_089c)
//   Allocates or reuses a voice line element. Calls RegistryLock (FUN_1190_00be) for
//   registration lock. Allocates backing storage via Alloc (FUN_1000_4080).
//   Reports "Out of memory" if allocation fails.

// VoiceLineObject::VoiceLineObject @ 1090:0b84 (FUN_1090_0b84)
//   Creates a voice line object with scene dialog header.
//   Calls Ctor (FUN_1040_09ac) to initialize the dialog structure.
//   References: "Header: hd ld ld hd" (dialog header format string)

// VoiceLineObject::ComparePos @ 1090:10cc (FUN_1090_10cc)
//   Compares stored position (offset 0x44, 0x48) against parameters.
//   Returns 1 if match, 0 otherwise. Used for position lookup.

// VoiceLineObject::ElemSize @ 1090:1102 (FUN_1090_1102)
//   Returns 2 (word-sized elements in the voice line array).

// ScriptDocument::ScriptDocument @ 1090:1518 (FUN_1090_1518)
//   Large function (~60 lines). Initializes a script document.
//   Sets up document vtable, name ("Untitled"), close handler, and
//   change tracking.
//   References: "Hollywood High ... HHI", "Untitled", "pUntitled",
//   "Do you want to save your changes?", "Driver reference number"


// ========================================================================
// SEGMENT 1098: Script File I/O (14 functions)
//
// Handles file open, save, close, and new operations for .hhi scripts.
// Manages the script document lifecycle including dirty state tracking,
// file chooser dialogs, and unsaved-changes prompts.
// ========================================================================

// ShowFullVersionDialog @ 1098:0282 (FUN_1098_0282)
//   Displays a modal dialog for the demo/unregistered version.
//   References: "This voice is unavailable", "In the full version of Hollywood"

// GetSaveFilename @ 1098:04f4 (FUN_1098_04f4)
//   Opens a file chooser to select save destination.
//   Calls engine callback at DAT_11c0_4f0c + 0x52c for Save As dialog.

// GetOpenFilename @ 1098:0553 (FUN_1098_0553)
//   Opens a file chooser to select .hhi file for opening.
//   References: "Untitled" (default filename), calls engine at
//   DAT_11c0_4f0c + 0x538.

// LoadSceneFromFile @ 1098:0716 (FUN_1098_0716)
//   Large function (~40 lines). Reads scene data from file into memory.
//   Allocates 0x26-byte buffer, loads via DialogCtor (FUN_1068_085a), then calls
//   back into engine for processing.

// OpenScript @ 1098:0830 (FUN_1098_0830)
//   Large function (~50 lines). Full script open sequence:
//   1. Checks dirty flag (DAT_11c0_4f50), prompts to save if needed
//   2. Allocates scene data buffer (0x119 bytes)
//   3. Calls ShowfileCtor (FUN_1028_025c) to initialize scene
//   4. Allocates and initializes text rendering (0xbd bytes via FUN_1138_02d2)
//   5. Stores references in DAT_11c0_4f48/4f50

// HasUnsavedChanges @ 1098:0f2b (FUN_1098_0f2b)
//   Large function (~80 lines). Walks all voice line arrays checking
//   for any dirty characters. Returns 1 if unsaved changes exist.

// PromptSaveChanges @ 1098:10ad (FUN_1098_10ad)
//   Large function (~60 lines). Checks each voice line for dirty state.
//   Prompts user to save if changes detected.

// SaveToFile @ 1098:1170 (FUN_1098_1170)
//   Large function (~35 lines). Saves the script to the current filename.
//   Calls GetOpenFilename (FUN_1098_0553) to get filename, then ShowFullVersionDialog (FUN_1098_0282) to commit.

// NewScript @ 1098:1445 (FUN_1098_1445)
//   Creates a new empty script document. Prompts to save existing if dirty.
//   Resets scene and reloads via OpenScript (FUN_1098_0830).

// SaveNoPrompt @ 1098:158f (FUN_1098_158f)
//   Saves current script without prompting. Calls LoadSceneFromFile (FUN_1098_0716) directly.

// SaveAsNew @ 1098:166c (FUN_1098_166c)
//   Prompts for filename via GetSavePath (FUN_1098_18d7), then calls save sequence.
//   Calls OpenScript (FUN_1098_0830) to reload after saving.

// SaveAsAlt @ 1098:1804 (FUN_1098_1804)
//   Similar to SaveAsNew (FUN_1098_166c), gets filename then saves.

// GetSavePath @ 1098:18d7 (FUN_1098_18d7)
//   Large function (~120 lines). Constructs the save file path.
//   Builds full path from current directory and filename.

// CloseScript @ 1098:1b12 (FUN_1098_1b12)
//   Checks for unsaved changes, prompts to save, then closes.
//   Calls OpenScript (FUN_1098_0830) to reset the document state.


// ========================================================================
// SEGMENT 10a0: Dialog Line Objects (11 functions)
//
// Manages individual dialog lines within a scene. Each dialog line
// has properties for text content, timing, and voice association.
// These are the visible "speech bubbles" in the script editor.
// ========================================================================

// DialogLine::DialogLine @ 10a0:025c (FUN_10a0_025c)
//   Large function (~30 lines). Full constructor with all parameters
//   for creating a dialog line with timing and position data.

// DialogLine::CreateDefault @ 10a0:02f7 (FUN_10a0_02f7)
//   Simplified constructor that calls DialogLine::DialogLine (FUN_10a0_025c) with default values.

// DialogLine::~DialogLine @ 10a0:035f (FUN_10a0_035f)
//   Small cleanup function. Deallocates dialog line resources.

// DialogLine::RemoveAll @ 10a0:049a (FUN_10a0_049a)
//   Large function (~60 lines). Removes all dialog lines from the scene.
//   Iterates the array and calls DialogLine::~DialogLine (FUN_10a0_035f) on each element.

// DialogLine::RemoveAt @ 10a0:04f4 (FUN_10a0_04f4)
//   Removes a single dialog line at the specified index, calling
//   DialogLine::~DialogLine (FUN_10a0_035f) for cleanup.

// DialogLine::InsertAt @ 10a0:0536 (FUN_10a0_0536)
//   Inserts a new dialog line at the given position in the array.

// DialogLine::GetCount @ 10a0:060a (FUN_10a0_060a)
//   Returns the number of dialog lines in the array.

// DialogLine::InsertFull @ 10a0:0628 (FUN_10a0_0628)
//   Wrapper that calls DialogLine::DialogLine (FUN_10a0_025c) for insertion with all parameters.

// DialogLine::RemoveWithCleanup @ 10a0:06a2 (FUN_10a0_06a2)
//   Calls DialogLine::CreateDefault (FUN_10a0_02f7) then removes the element from the array.

// DialogLine::InsertAndCleanup @ 10a0:0709 (FUN_10a0_0709)
//   Inserts a new line and optionally cleans up the old element.

// DialogLine::Init @ 10a0:1884 (FUN_10a0_1884)
//   Returns a pointer to the text content of the dialog line.


// ========================================================================
// SEGMENT 10a8: Dialog Item Operations (3 functions)
//
// Operations on individual dialog items — the text units that make
// up speech bubbles and narration blocks in the script.
// ========================================================================

// DialogItem::DialogItem @ 10a8:081e (FUN_10a8_081e)
//   Large function (~30 lines). Creates a dialog item with text content,
//   character association, and display properties.

// DialogItem::CopyText @ 10a8:0a1c (FUN_10a8_0a1c)
//   Copies text from one dialog item to another.

// DialogItem::SetText @ 10a8:0a80 (FUN_10a8_0a80)
//   Sets the dialog item's text content from a C string.


// ========================================================================
// SEGMENT 10f8: Script Mode — Compilation and Playback (12 functions)
//
// The script mode engine. Manages the transition from editable script
// to playable scene, including:
//   - Script-to-scene token compilation
//   - Map allocation for character positions
//   - Scene token insertion and deletion
//   - Playback state management
// ========================================================================

// ScriptMode::ScriptMode @ 10f8:025c (FUN_10f8_025c)
//   Large function (~80 lines). Initializes the script mode document.
//   Sets up vtable entries for "File busy..." and "Close menu...".
//   Creates a sub-document via ScriptDocument::ScriptDocument (FUN_1090_1518).
//   References: "Close menu item doesn't work", "File busy..."

// MarkLinesClean @ 10f8:064a (FUN_10f8_064a)
//   Iterates 5 voice arrays and clears the dirty flag (offset 0x14)
//   on each character entry. Used after saving.

// AnyLineDirty @ 10f8:06e2 (FUN_10f8_06e2)
//   Large function (~45 lines). Scans all voice arrays for any
//   character with a non-zero dirty flag. Returns 1 if dirty found.

// ScriptMode::Noop @ 10f8:07bc (FUN_10f8_07bc)
//   Empty function. Placeholder in the script mode vtable.

// FindCharById @ 10f8:07d1 (FUN_10f8_07d1)
//   Large function (~110 lines). Searches all voice arrays for a
//   character matching the given ID (compared at offset 0x12).
//   Reports "File not open" if no match found.

// ScriptMode::AddChar @ 10f8:0a4d (FUN_10f8_0a4d)
//   Large function (~25 lines). Adds a character to the scene:
//   1. Gets the voice array entry via VoiceArrayAt (FUN_10f8_1aab)
//   2. Gets character count via GetCharCount (FUN_10f8_0b16)
//   3. Allocates actor via ObjLoad (FUN_10c0_0dd0)
//   4. Registers in scene token list via ListInsert (FUN_1020_095b)

// GetCharCount @ 10f8:0b16 (FUN_10f8_0b16)
//   Returns the count of characters in the specified voice array slot.
//   Delegates to VoiceArrayAt (FUN_10f8_1aab) for array access.

// CompileSceneTokens @ 10f8:0d7b (FUN_10f8_0d7b)
//   Very large function (~420 lines). The main compilation engine.
//   Converts the editable script into runtime scene tokens:
//   1. Iterates 5 voice arrays
//   2. For each character, creates a scene token
//   3. Allocates map slots for character positions
//   4. Handles position overlap detection and resolution
//   5. Links scene tokens into the playback chain
//   References: "You blew it scriptmode", "New menu item doesn't work",
//   "No slot found in Map", "Print menu item doesn't work",
//   "Close menu item doesn't work", "Open menu item doesn't work"

// MarkLinesDirty @ 10f8:1736 (FUN_10f8_1736)
//   Iterates 5 voice arrays and sets the dirty flag (offset 0x14)
//   to 1 on each character entry. Used when content changes.

// PlaySceneTokenCtor @ 10f8:17ce (FUN_10f8_17ce)
//   Allocates a 0xc-byte scene token and initializes it.
//   Sets vtable entries for "Close menu..." and "File busy...".
//   Stores param_2 (position) and param_3 (character ref).

// VoiceArrayAt @ 10f8:1aab (FUN_10f8_1aab)
//   Bounds-checked access into the voice array (0x10-byte elements).
//   Calls Fatal (FUN_10e0_1a6d) on out-of-range: "Index out of range in Array"

// InitVoiceArray @ 10f8:1aed (FUN_10f8_1aed)
//   Large function (~40 lines). Initializes a voice array storage.
//   Allocates buffer via Fill (FUN_1000_3cc8) with size 0x348.
//   Reports "Out of memory" if allocation fails.


// ========================================================================
// SEGMENT 1198: Sound Output and Document Management (14 functions)
//
// Manages sound output channels and document objects for script
// files. Handles creating, opening, writing, and closing sound
// document objects associated with .hhi files.
// ========================================================================

// SoundDocument::SoundDocument @ 1198:025c (FUN_1198_025c)
//   Large function (~35 lines). Creates a sound document object (0x19 bytes).
//   Initializes with voice data pointer, position, and reference count.
//   If voice data provided, registers via RegisterId (FUN_1190_1dfe).

// SoundDocument::GetVoiceHandle @ 1198:039f (FUN_1198_039f)
//   Returns the voice handle at offset 0x10.

// UtteranceDone @ 1198:03bf (FUN_1198_03bf)
//   Returns the sound channel ID at offset 0x14.

// SoundDocument::GetVoiceParams @ 1198:03db (FUN_1198_03db)
//   Returns voice parameters from offsets 0x04 and 0x08 via output params.

// SoundDocument::Create @ 1198:067a (FUN_1198_067a)
//   Large function (~50 lines). Creates a sound document with all
//   parameters zero-initialized, then delegates to SoundDocument::SoundDocument (FUN_1198_025c).
//   Sets initial voice count to 3 (default).

// SoundDocument::GetDefaultVoiceCount @ 1198:075a (FUN_1198_075a)
//   Returns 3 (the default number of voice channels).

// StopRequestCtor @ 1198:0772 (FUN_1198_0772)
//   (the old "create (extended)" label was wrong — PROGRESS row StopSpeech (FUN_1158_1eba): this is the 33-byte STOP-request ctor)
//   Large function (~25 lines). Creates an extended sound document (0x21 bytes)
//   with extra fields. Delegates base init to SoundDocument::Create (FUN_1198_067a).
//   Stores additional reference at offset 0x1d.

// SoundDocument::CreateFromScene @ 1198:0a41 (FUN_1198_0a41)
//   Very large function (~120 lines). Creates a sound document from
//   existing scene data. Walks character array to copy voice entries.
//   Sets up dialog handler via SubProc::EditControl (FUN_1088_0315).
//   Handles voice count validation (sets 0xFFFFFFFF if multiple entries).

// SoundDocument::OpenForPlayback @ 1198:0f1c (FUN_1198_0f1c)
//   Very large function (~130 lines). Opens a sound document for playback:
//   1. Calls EhPushHandler (FUN_11b0_0000) to push exception handler
//   2. Creates sound document via SoundDocument::SoundDocument (FUN_1198_025c)
//   3. Initializes dialog handler via StringCtor (FUN_1108_0e42)
//   4. Sets playback mode (1=play, 2=stop, 3=pause)
//   5. Gets voice count via MapModeToVoiceCount (FUN_1198_1147)
//   6. Calls StringAssign (FUN_1108_10a6) to start voice output
//   7. Calls SoundDocument::StartPlayback (FUN_1198_10cb) if mode==1 (play mode)

// SoundDocument::StartPlayback @ 1198:10cb (FUN_1198_10cb)
//   Empty function. Placeholder for playback start hook.

// MapModeToVoiceCount @ 1198:1147 (FUN_1198_1147)
//   Maps playback mode to voice channel count:
//   Mode 1 → 7 channels, Mode 2 → 0, Mode 3 → 0.

// SoundDocument::OpenForWrite @ 1198:14e7 (FUN_1198_14e7)
//   Creates a sound document opened for write access.
//   References: "Hollywood High ... HHI", "Attempt to open locked file"

// SoundDocument::CreateReadOnly @ 1198:15da (FUN_1198_15da)
//   Creates a read-only sound document. Zero-initializes parameters.
//   References: "Hollywood High TM can only open", "A non-existent file"

// SoundDocument::CreateWriteOnly @ 1198:18f2 (FUN_1198_18f2)
//   Creates a write-only sound document with position parameters.
//   References: "File or directory not found", "Hardware volume lock",
//   "File already open for writing"


// ========================================================================
// SEGMENT 11a0: Voice Selection and Channel Mapping (4 functions)
//
// Maps character voice selections to output channels and manages
// voice resource loading for scene playback.
// ========================================================================

// VoiceSelector::VoiceSelector @ 11a0:025c (FUN_11a0_025c)
//   Large function (~70 lines). Creates a voice selector document.
//   Delegates to SoundDocument::SoundDocument (FUN_1198_025c) for base initialization.
//   Sets vtable for "This voice is unavailable" context.
//   Calls VoiceChannel (FUN_11a0_047d) to map voice type to channel count.

// VoiceChannel @ 11a0:047d (FUN_11a0_047d)
//   Switch on voice type (1-10), returns channel count:
//   Types 1,2,3,8,9 → 3 channels; Types 4,5 → 0; Types 6,7,10 → 2.

// VoiceSelector::Create @ 11a0:074b (FUN_11a0_074b)
//   Very large function (~140 lines). Full voice selector creation:
//   1. Creates base sound document via SoundDocument::SoundDocument (FUN_1198_025c)
//   2. Initializes dialog via StringCtor (FUN_1108_0e42)
//   3. Loads voice parameters from scene data
//   4. Calls StringAssign (FUN_1108_10a6) to configure voice output
//   5. Calls FarCopy (FUN_1000_47c9) to copy path data
//   6. Gets channel count via VoiceSelector::GetDefaultChannels (FUN_11a0_08bf)

// VoiceSelector::GetDefaultChannels @ 11a0:08bf (FUN_11a0_08bf)
//   Returns 3 (default voice channel count).


// ========================================================================
// SEGMENT 11a8: Character Voice/Sound Player Management (9 functions)
//
// Manages the character voice system during scene playback. Handles
// initialization, cleanup, and switching of voice properties for
// each character's speech.
// ========================================================================

// VoicePlayer::CleanupAll @ 11a8:07b8 (FUN_11a8_07b8)
//   Cleans up 5 voice channels at offsets 0x27, 0x36, 0x45, 0x54, 0x63.
//   Also cleans up the animation list (0x90) and dialog (0x72).
//   Delegates to CursorSave (FUN_1058_1e34) (actor cleanup) and ActorHide (FUN_1060_040f).

// VoicePlayer::InitAll @ 11a8:085d (FUN_11a8_085d)
//   Initializes 5 voice channels via CursorRestore (FUN_1058_1ea6).
//   Sets up animation via Repaint (FUN_1060_0315)/034b/0563.
//   Enables actor display via ToggleApply (FUN_1058_1a58).
//   Initializes dialog handler via DialogHide (FUN_1108_05fe).

// VoicePlayer::ResetIfNotType3 @ 11a8:0c38 (FUN_11a8_0c38)
//   Calls VoicePlayer::CleanupAll (FUN_11a8_07b8) (cleanup) only if param_3 != 3.
//   Used to reset voice state when changing playback modes.

// VoicePlayer::ResetAndInit @ 11a8:0c60 (FUN_11a8_0c60)
//   Calls ValidateName (FUN_1178_1d80) to reset state, then if type == 3,
//   calls VoicePlayer::InitAll (FUN_11a8_085d) to reinitialize all voice channels.

// VoicePlayer::AllocRef @ 11a8:0d00 (FUN_11a8_0d00)
//   Allocates a 1-byte reference object if param_1 is NULL.
//   Otherwise returns param_1 unchanged.

// VoicePlayer::CreateTextA @ 11a8:0d36 (FUN_11a8_0d36)
//   Allocates a 0x109-byte buffer, copies text via FarCopy (FUN_1000_47c9),
//   and stores param_4 as a word at offset 1.

// VoicePlayer::CreateTextB @ 11a8:0d9c (FUN_11a8_0d9c)
//   Identical to VoicePlayer::CreateTextA (FUN_11a8_0d36) — duplicate constructor for text+tag refs.

// VoicePlayer::CreateWithTag @ 11a8:0e5b (FUN_11a8_0e5b)
//   Allocates a 3-byte buffer, stores param_2 as a word at offset 1.

// VoicePlayer::AllocEmptyRef @ 11a8:0eeb (FUN_11a8_0eeb)
//   Allocates a 1-byte reference object. Minimal allocation wrapper.


// ========================================================================
// SEGMENT 11b0: Runtime Exception Handling (42 functions)
//
// Borland C++ runtime support for exception handling and stack
// unwinding. Segment 55 (NE index) — the infrastructure that
// underlies all C++ try/catch/throw in the DLL.
//
// Key concepts:
//   - Exception stack: linked list of exception registration records
//   - Each record has vtable, source file info, and prev pointer
//   - EhPushHandler (FUN_11b0_0000) pushes a new exception handler onto the stack
//   - EhPopHandler (FUN_11b0_030b) pops/cleans up exception handlers
//   - EhThrow (FUN_11b0_18c9) is the actual throw/dispatch routine
//   - EhGetThrowCount (FUN_11b0_3cb6)/EhDecThrowCount (FUN_11b0_3cdd) manage the throw counter (re-entrancy guard)
// ========================================================================

// EhPushHandler @ 11b0:0000 (FUN_11b0_0000)
//   Large function (~40 lines). Pushes a new exception registration onto
//   the stack. Sets up vtable pointers, source file references, and links
//   to the previous handler via pointer at address 0x14.
//   References: "Trying perform an action with a n...", "This voice is unavailable"

// EhRethrowCheck @ 11b0:006a (FUN_11b0_006a)
//   Checks if re-throwing is needed. If param is non-NULL, delegates to
//   ChainHeadObj (FUN_1000_14db) for current exception state.

// EhGetException @ 11b0:0106 (FUN_11b0_0106)
//   Returns the current exception object from the registration chain.

// EhUnwindFrame @ 11b0:01c2 (FUN_11b0_01c2)
//   Pops a single exception frame from the stack. Cleans up local
//   variables by calling destructors.

// EhPopHandler @ 11b0:030b (FUN_11b0_030b)
//   Pops exception handlers until the matching frame is found.
//   Returns the previous handler depth.

// EhTerminate @ 11b0:045d (FUN_11b0_045d)
//   Large function (~50 lines). Called on unhandled exception.
//   Displays error message and terminates the application.

// EhUnexpected @ 11b0:060a (FUN_11b0_060a)
//   Large function (~45 lines). Called when an unexpected exception type
//   is thrown. Displays diagnostic and terminates.

// EhSetTerminate @ 11b0:06d1 (FUN_11b0_06d1)
//   Installs a custom terminate handler function.

// EhSetUnexpected @ 11b0:09c7 (FUN_11b0_09c7)
//   Installs a custom unexpected exception handler.

// EhTypeLookup @ 11b0:0a64 (FUN_11b0_0a64)
//   Large function (~70 lines). Searches the type descriptor table
//   for a matching exception type. Used during catch matching.

// EhCatchMatch @ 11b0:0bb5 (FUN_11b0_0bb5)
//   Large function (~70 lines). Determines if the current exception
//   matches the catch clause's expected type.

// EhAdjustPointer @ 11b0:0d25 (FUN_11b0_0d25)
//   Adjusts the exception object pointer for base class catch clauses.

// EhBuildObject @ 11b0:0dfe (FUN_11b0_0dfe)
//   Large function (~55 lines). Copies the thrown exception object
//   into the catch handler's storage.

// EhCopyObject @ 11b0:0efd (FUN_11b0_0efd)
//   Very large function (~160 lines). Handles complex exception object
//   copying with nested type traversal.

// EhDeleteObject @ 11b0:124c (FUN_11b0_124c)
//   Large function (~100 lines). Destroys the exception object by
//   calling its destructor and freeing memory.

// EhScanTable @ 11b0:13f9 (FUN_11b0_13f9)
//   Large function (~60 lines). Scans the exception table to find
//   matching handlers for the current throw site.

// EhUnwind @ 11b0:1518 (FUN_11b0_1518)
//   Very large function (~170 lines). Performs a full stack unwind,
//   calling all pending destructors between throw and catch frames.

// EhThrow @ 11b0:18c9 (FUN_11b0_18c9)
//   The actual throw implementation. Locates the catch handler via
//   EhScanTable (FUN_11b0_13f9), performs stack unwind, and transfers control.

// EhRethrow @ 11b0:1921 (FUN_11b0_1921)
//   Re-throws the currently handled exception without copying.

// EhGetTypeInfo @ 11b0:19d6 (FUN_11b0_19d6)
//   Returns type information for the current exception.

// EhVectorDeleteHelper @ 11b0:19db (FUN_11b0_19db)
//   Helper for deleting arrays of exception objects.

// EhScalarDtor @ 11b0:1ada (FUN_11b0_1ada)
//   Calls destructor then frees memory (scalar variant).

// EhVectorDtor @ 11b0:1adf (FUN_11b0_1adf)
//   Calls destructor then frees memory (array variant).

// EhCheckSpec @ 11b0:1f7e (FUN_11b0_1f7e)
//   Checks if a thrown type matches the function's exception specification.

// EhMatchSpec @ 11b0:1fd0 (FUN_11b0_1fd0)
//   Large function (~45 lines). Iterates exception specification list
//   to find a matching handler type.

// EhToBase @ 11b0:20b2 (FUN_11b0_20b2)
//   Performs pointer adjustment for catching a derived exception as base.

// EhDynamicCast @ 11b0:214d (FUN_11b0_214d)
//   Runtime type checking for exception catch matching.

// EhTypeCompare @ 11b0:2216 (FUN_11b0_2216)
//   Compares two type descriptors for equality.

// EhCatchSetup @ 11b0:2296 (FUN_11b0_2296)
//   Large function (~120 lines). Sets up a catch block for execution,
//   copying the exception object into the catch variable.

// EhDestroyLocals @ 11b0:2540 (FUN_11b0_2540)
//   Large function (~110 lines). Destroys local objects during
//   stack unwinding between the throw point and catch handler.

// EhUnwindToFrame @ 11b0:27b0 (FUN_11b0_27b0)
//   Unwinds the stack to a specific frame, destroying objects along the way.

// EhDestroyLocalArray @ 11b0:2c51 (FUN_11b0_2c51)
//   Destroys an array of local objects in reverse order.

// EhVbaseOffset @ 11b0:2cc3 (FUN_11b0_2cc3)
//   Calculates the offset to a virtual base class sub-object.

// EhDestroyGlobals @ 11b0:2d42 (FUN_11b0_2d42)
//   Large function (~130 lines). Manages destruction of global/static
//   objects registered with atexit() during DLL unload.

// EhSetNewHandler @ 11b0:3000 (FUN_11b0_3000)
//   Installs a custom operator new failure handler.

// NewFar @ 11b0:3106 (FUN_11b0_3106)
//   Large function (~35 lines). Allocates memory via GlobalAlloc.
//   Calls the new handler if allocation fails, retries once.

// NewArrayFar @ 11b0:31b7 (FUN_11b0_31b7)
//   Very large function (~210 lines). Allocates array memory with
//   construction of elements. Handles multi-dimensional arrays.

// DeleteFar @ 11b0:3890 (FUN_11b0_3890)
//   Large function (~115 lines). Frees memory allocated by operator new.
//   Handles both scalar and array deletions.

// EhGetThrowCount @ 11b0:3cb6 (FUN_11b0_3cb6)
//   Returns the address of the re-entrancy counter. Used to track
//   whether an exception is currently being processed.

// EhIncThrowCount @ 11b0:3cc9 (FUN_11b0_3cc9)
//   Increments the re-entrancy counter (low word).

// EhDecThrowCount @ 11b0:3cdd (FUN_11b0_3cdd)
//   Decrements the re-entrancy counter (low word).

// EhCheckThrowState @ 11b0:3d4e (FUN_11b0_3d4e)
//   Checks the throw counter to determine exception state.


// ========================================================================
// SEGMENT 11b8: Shared String/Buffer Reference Management (6 functions)
//
// Manages reference-counted string buffers used throughout the DLL.
// Implements a simple shared_ptr-like pattern for C strings:
//   - SharedStringCreate (FUN_11b8_0000) creates a new reference
//   - SharedStringRelease (FUN_11b8_0304) decrements reference count, frees if zero
//   - SharedStringConcat (FUN_11b8_05ae) concatenates two strings into a new buffer
//   - SharedStringFree (FUN_11b8_0697) frees the underlying buffer
//   - SharedStringResize (FUN_11b8_07cf) resizes the buffer
//   - SharedStringSizeOf (FUN_11b8_0831) calculates buffer size
//
// Each buffer has a reference count at the start. The caller
// manages the far pointer (segment 56, NE index).
// ========================================================================

// SharedStringCreate @ 11b8:0000 (FUN_11b8_0000)
//   Creates a shared string reference from a far pointer.
//   Increments the reference count at (*param_1)++.
//   Manages throw counter for exception safety.

// SharedStringRelease @ 11b8:0304 (FUN_11b8_0304)
//   Decrements the reference count. If count reaches zero, calls
//   SharedStringFree (FUN_11b8_0697) to free the underlying buffer.
//   If param_2 & 1, also calls FarFree (FUN_1000_3f8a) to free the handle.

// SharedStringConcat @ 11b8:05ae (FUN_11b8_05ae)
//   Large function (~35 lines). Creates a new buffer containing
//   param_2..param_4 concatenated with param_5..param_7.
//   Allocates param_4+param_7+1 bytes, copies both strings,
//   null-terminates.

// SharedStringFree @ 11b8:0697 (FUN_11b8_0697)
//   Frees the underlying character buffer via Free (FUN_1000_45b1).
//   If param_2 & 1, also frees the handle via FarFree (FUN_1000_3f8a).

// SharedStringResize @ 11b8:07cf (FUN_11b8_07cf)
//   Resizes the buffer to hold param_2 characters. Calls
//   Realloc (FUN_1000_456e) to reallocate. Reports error via EhTerminate (FUN_11b0_045d)
//   if reallocation fails.

// SharedStringSizeOf @ 11b8:0831 (FUN_11b8_0831)
//   Returns the buffer size parameter (identity function for sizing).
