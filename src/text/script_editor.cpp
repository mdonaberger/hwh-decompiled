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

// FUN_1090_025c @ 1090:025c — VoiceLineArray: constructor
//   Large function (~85 lines). Allocates and initializes a voice line array.
//   Creates 5 sub-arrays of voice line objects via FUN_1090_085b.
//   References: "Click on the Theater button and then click Play",
//   "You can view the many selections..."

// FUN_1090_04ff @ 1090:04ff — VoiceLineArray: validate references
//   Large function (~90 lines). Validates voice reference numbers.
//   Checks bounds (must be < 0x6e), voice count, and text range.
//   Reports errors: "Bad reference number", "This voice is unavailable",
//   "Duplicate filename and version"

// FUN_1090_085b @ 1090:085b — VoiceLineArray: array index operator
//   Bounds-checked array access. Returns pointer to element at param_2.
//   Calls FUN_10e0_1a6d on out-of-range: "Index out of range in Array"

// FUN_1090_089c @ 1090:089c — VoiceLineArray: allocate element
//   Allocates or reuses a voice line element. Calls FUN_1190_00be for
//   registration lock. Allocates backing storage via FUN_1000_4080.
//   Reports "Out of memory" if allocation fails.

// FUN_1090_0b84 @ 1090:0b84 — VoiceLineObject: constructor
//   Creates a voice line object with scene dialog header.
//   Calls FUN_1040_09ac to initialize the dialog structure.
//   References: "Header: hd ld ld hd" (dialog header format string)

// FUN_1090_10cc @ 1090:10cc — VoiceLineObject: compare position
//   Compares stored position (offset 0x44, 0x48) against parameters.
//   Returns 1 if match, 0 otherwise. Used for position lookup.

// FUN_1090_1102 @ 1090:1102 — VoiceLineObject: get element size
//   Returns 2 (word-sized elements in the voice line array).

// FUN_1090_1518 @ 1090:1518 — ScriptDocument: constructor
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

// FUN_1098_0282 @ 1098:0282 — ScriptDocument: show "full version" dialog
//   Displays a modal dialog for the demo/unregistered version.
//   References: "This voice is unavailable", "In the full version of Hollywood"

// FUN_1098_04f4 @ 1098:04f4 — ScriptDocument: get save filename
//   Opens a file chooser to select save destination.
//   Calls engine callback at DAT_11c0_4f0c + 0x52c for Save As dialog.

// FUN_1098_0553 @ 1098:0553 — ScriptDocument: get open filename
//   Opens a file chooser to select .hhi file for opening.
//   References: "Untitled" (default filename), calls engine at
//   DAT_11c0_4f0c + 0x538.

// FUN_1098_0716 @ 1098:0716 — ScriptDocument: load scene from file
//   Large function (~40 lines). Reads scene data from file into memory.
//   Allocates 0x26-byte buffer, loads via FUN_1068_085a, then calls
//   back into engine for processing.

// FUN_1098_0830 @ 1098:0830 — ScriptDocument: open and load script
//   Large function (~50 lines). Full script open sequence:
//   1. Checks dirty flag (DAT_11c0_4f50), prompts to save if needed
//   2. Allocates scene data buffer (0x119 bytes)
//   3. Calls FUN_1028_025c to initialize scene
//   4. Allocates and initializes text rendering (0xbd bytes via FUN_1138_02d2)
//   5. Stores references in DAT_11c0_4f48/4f50

// FUN_1098_0f2b @ 1098:0f2b — ScriptDocument: check unsaved changes
//   Large function (~80 lines). Walks all voice line arrays checking
//   for any dirty characters. Returns 1 if unsaved changes exist.

// FUN_1098_10ad @ 1098:10ad — ScriptDocument: prompt save changes
//   Large function (~60 lines). Checks each voice line for dirty state.
//   Prompts user to save if changes detected.

// FUN_1098_1170 @ 1098:1170 — ScriptDocument: save to file
//   Large function (~35 lines). Saves the script to the current filename.
//   Calls FUN_1098_0553 to get filename, then FUN_1098_0282 to commit.

// FUN_1098_1445 @ 1098:1445 — ScriptDocument: new script
//   Creates a new empty script document. Prompts to save existing if dirty.
//   Resets scene and reloads via FUN_1098_0830.

// FUN_1098_158f @ 1098:158f — ScriptDocument: save (no prompt)
//   Saves current script without prompting. Calls FUN_1098_0716 directly.

// FUN_1098_166c @ 1098:166c — ScriptDocument: save as new file
//   Prompts for filename via FUN_1098_18d7, then calls save sequence.
//   Calls FUN_1098_0830 to reload after saving.

// FUN_1098_1804 @ 1098:1804 — ScriptDocument: save as (alternate path)
//   Similar to FUN_1098_166c, gets filename then saves.

// FUN_1098_18d7 @ 1098:18d7 — ScriptDocument: get save path
//   Large function (~120 lines). Constructs the save file path.
//   Builds full path from current directory and filename.

// FUN_1098_1b12 @ 1098:1b12 — ScriptDocument: close script
//   Checks for unsaved changes, prompts to save, then closes.
//   Calls FUN_1098_0830 to reset the document state.


// ========================================================================
// SEGMENT 10a0: Dialog Line Objects (11 functions)
//
// Manages individual dialog lines within a scene. Each dialog line
// has properties for text content, timing, and voice association.
// These are the visible "speech bubbles" in the script editor.
// ========================================================================

// FUN_10a0_025c @ 10a0:025c — DialogLine: constructor (full)
//   Large function (~30 lines). Full constructor with all parameters
//   for creating a dialog line with timing and position data.

// FUN_10a0_02f7 @ 10a0:02f7 — DialogLine: constructor (partial)
//   Simplified constructor that calls FUN_10a0_025c with default values.

// FUN_10a0_035f @ 10a0:035f — DialogLine: destructor
//   Small cleanup function. Deallocates dialog line resources.

// FUN_10a0_049a @ 10a0:049a — DialogLine: remove all
//   Large function (~60 lines). Removes all dialog lines from the scene.
//   Iterates the array and calls FUN_10a0_035f on each element.

// FUN_10a0_04f4 @ 10a0:04f4 — DialogLine: remove at index
//   Removes a single dialog line at the specified index, calling
//   FUN_10a0_035f for cleanup.

// FUN_10a0_0536 @ 10a0:0536 — DialogLine: insert at index
//   Inserts a new dialog line at the given position in the array.

// FUN_10a0_060a @ 10a0:060a — DialogLine: get count
//   Returns the number of dialog lines in the array.

// FUN_10a0_0628 @ 10a0:0628 — DialogLine: insert with params
//   Wrapper that calls FUN_10a0_025c for insertion with all parameters.

// FUN_10a0_06a2 @ 10a0:06a2 — DialogLine: remove at index (with cleanup)
//   Calls FUN_10a0_02f7 then removes the element from the array.

// FUN_10a0_0709 @ 10a0:0709 — DialogLine: insert and cleanup old
//   Inserts a new line and optionally cleans up the old element.

// FUN_10a0_1884 @ 10a0:1884 — DialogLine: get text pointer
//   Returns a pointer to the text content of the dialog line.


// ========================================================================
// SEGMENT 10a8: Dialog Item Operations (3 functions)
//
// Operations on individual dialog items — the text units that make
// up speech bubbles and narration blocks in the script.
// ========================================================================

// FUN_10a8_081e @ 10a8:081e — DialogItem: constructor
//   Large function (~30 lines). Creates a dialog item with text content,
//   character association, and display properties.

// FUN_10a8_0a1c @ 10a8:0a1c — DialogItem: copy text content
//   Copies text from one dialog item to another.

// FUN_10a8_0a80 @ 10a8:0a80 — DialogItem: set text from string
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

// FUN_10f8_025c @ 10f8:025c — ScriptMode: constructor
//   Large function (~80 lines). Initializes the script mode document.
//   Sets up vtable entries for "File busy..." and "Close menu...".
//   Creates a sub-document via FUN_1090_1518.
//   References: "Close menu item doesn't work", "File busy..."

// FUN_10f8_064a @ 10f8:064a — ScriptMode: mark lines clean
//   Iterates 5 voice arrays and clears the dirty flag (offset 0x14)
//   on each character entry. Used after saving.

// FUN_10f8_06e2 @ 10f8:06e2 — ScriptMode: check if any line dirty
//   Large function (~45 lines). Scans all voice arrays for any
//   character with a non-zero dirty flag. Returns 1 if dirty found.

// FUN_10f8_07bc @ 10f8:07bc — ScriptMode: no-op / stub
//   Empty function. Placeholder in the script mode vtable.

// FUN_10f8_07d1 @ 10f8:07d1 — ScriptMode: find character by ID
//   Large function (~110 lines). Searches all voice arrays for a
//   character matching the given ID (compared at offset 0x12).
//   Reports "File not open" if no match found.

// FUN_10f8_0a4d @ 10f8:0a4d — ScriptMode: add character to scene
//   Large function (~25 lines). Adds a character to the scene:
//   1. Gets the voice array entry via FUN_10f8_1aab
//   2. Gets character count via FUN_10f8_0b16
//   3. Allocates actor via FUN_10c0_0dd0
//   4. Registers in scene token list via FUN_1020_095b

// FUN_10f8_0b16 @ 10f8:0b16 — ScriptMode: get character count
//   Returns the count of characters in the specified voice array slot.
//   Delegates to FUN_10f8_1aab for array access.

// FUN_10f8_0d7b @ 10f8:0d7b — ScriptMode: compile scene tokens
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

// FUN_10f8_1736 @ 10f8:1736 — ScriptMode: mark lines dirty
//   Iterates 5 voice arrays and sets the dirty flag (offset 0x14)
//   to 1 on each character entry. Used when content changes.

// FUN_10f8_17ce @ 10f8:17ce — SceneToken: constructor
//   Allocates a 0xc-byte scene token and initializes it.
//   Sets vtable entries for "Close menu..." and "File busy...".
//   Stores param_2 (position) and param_3 (character ref).

// FUN_10f8_1aab @ 10f8:1aab — ScriptMode: get voice array element
//   Bounds-checked access into the voice array (0x10-byte elements).
//   Calls FUN_10e0_1a6d on out-of-range: "Index out of range in Array"

// FUN_10f8_1aed @ 10f8:1aed — ScriptMode: init voice array
//   Large function (~40 lines). Initializes a voice array storage.
//   Allocates buffer via FUN_1000_3cc8 with size 0x348.
//   Reports "Out of memory" if allocation fails.


// ========================================================================
// SEGMENT 1198: Sound Output and Document Management (14 functions)
//
// Manages sound output channels and document objects for script
// files. Handles creating, opening, writing, and closing sound
// document objects associated with .hhi files.
// ========================================================================

// FUN_1198_025c @ 1198:025c — SoundDocument: constructor
//   Large function (~35 lines). Creates a sound document object (0x19 bytes).
//   Initializes with voice data pointer, position, and reference count.
//   If voice data provided, registers via FUN_1190_1dfe.

// FUN_1198_039f @ 1198:039f — SoundDocument: get voice handle
//   Returns the voice handle at offset 0x10.

// FUN_1198_03bf @ 1198:03bf — SoundDocument: get channel ID
//   Returns the sound channel ID at offset 0x14.

// FUN_1198_03db @ 1198:03db — SoundDocument: get voice params
//   Returns voice parameters from offsets 0x04 and 0x08 via output params.

// FUN_1198_067a @ 1198:067a — SoundDocument: create (zero-initialized)
//   Large function (~50 lines). Creates a sound document with all
//   parameters zero-initialized, then delegates to FUN_1198_025c.
//   Sets initial voice count to 3 (default).

// FUN_1198_075a @ 1198:075a — SoundDocument: get default voice count
//   Returns 3 (the default number of voice channels).

// FUN_1198_0772 @ 1198:0772 — SoundDocument: create (extended)
//   Large function (~25 lines). Creates an extended sound document (0x21 bytes)
//   with extra fields. Delegates base init to FUN_1198_067a.
//   Stores additional reference at offset 0x1d.

// FUN_1198_0a41 @ 1198:0a41 — SoundDocument: create from scene data
//   Very large function (~120 lines). Creates a sound document from
//   existing scene data. Walks character array to copy voice entries.
//   Sets up dialog handler via FUN_1088_0315.
//   Handles voice count validation (sets 0xFFFFFFFF if multiple entries).

// FUN_1198_0f1c @ 1198:0f1c — SoundDocument: open for playback
//   Very large function (~130 lines). Opens a sound document for playback:
//   1. Calls FUN_11b0_0000 to push exception handler
//   2. Creates sound document via FUN_1198_025c
//   3. Initializes dialog handler via FUN_1108_0e42
//   4. Sets playback mode (1=play, 2=stop, 3=pause)
//   5. Gets voice count via FUN_1198_1147
//   6. Calls FUN_1108_10a6 to start voice output
//   7. Calls FUN_1198_10cb if mode==1 (play mode)

// FUN_1198_10cb @ 1198:10cb — SoundDocument: start playback (no-op stub)
//   Empty function. Placeholder for playback start hook.

// FUN_1198_1147 @ 1198:1147 — SoundDocument: map mode to voice count
//   Maps playback mode to voice channel count:
//   Mode 1 → 7 channels, Mode 2 → 0, Mode 3 → 0.

// FUN_1198_14e7 @ 1198:14e7 — SoundDocument: open for writing
//   Creates a sound document opened for write access.
//   References: "Hollywood High ... HHI", "Attempt to open locked file"

// FUN_1198_15da @ 1198:15da — SoundDocument: create read-only
//   Creates a read-only sound document. Zero-initializes parameters.
//   References: "Hollywood High TM can only open", "A non-existent file"

// FUN_1198_18f2 @ 1198:18f2 — SoundDocument: create write-only
//   Creates a write-only sound document with position parameters.
//   References: "File or directory not found", "Hardware volume lock",
//   "File already open for writing"


// ========================================================================
// SEGMENT 11a0: Voice Selection and Channel Mapping (4 functions)
//
// Maps character voice selections to output channels and manages
// voice resource loading for scene playback.
// ========================================================================

// FUN_11a0_025c @ 11a0:025c — VoiceSelector: constructor
//   Large function (~70 lines). Creates a voice selector document.
//   Delegates to FUN_1198_025c for base initialization.
//   Sets vtable for "This voice is unavailable" context.
//   Calls FUN_11a0_047d to map voice type to channel count.

// FUN_11a0_047d @ 11a0:047d — VoiceSelector: map type to channels
//   Switch on voice type (1-10), returns channel count:
//   Types 1,2,3,8,9 → 3 channels; Types 4,5 → 0; Types 6,7,10 → 2.

// FUN_11a0_074b @ 11a0:074b — VoiceSelector: create with dialog
//   Very large function (~140 lines). Full voice selector creation:
//   1. Creates base sound document via FUN_1198_025c
//   2. Initializes dialog via FUN_1108_0e42
//   3. Loads voice parameters from scene data
//   4. Calls FUN_1108_10a6 to configure voice output
//   5. Calls FUN_1000_47c9 to copy path data
//   6. Gets channel count via FUN_11a0_08bf

// FUN_11a0_08bf @ 11a0:08bf — VoiceSelector: get default channels
//   Returns 3 (default voice channel count).


// ========================================================================
// SEGMENT 11a8: Character Voice/Sound Player Management (9 functions)
//
// Manages the character voice system during scene playback. Handles
// initialization, cleanup, and switching of voice properties for
// each character's speech.
// ========================================================================

// FUN_11a8_07b8 @ 11a8:07b8 — VoicePlayer: cleanup all channels
//   Cleans up 5 voice channels at offsets 0x27, 0x36, 0x45, 0x54, 0x63.
//   Also cleans up the animation list (0x90) and dialog (0x72).
//   Delegates to FUN_1058_1e34 (actor cleanup) and FUN_1060_040f.

// FUN_11a8_085d @ 11a8:085d — VoicePlayer: initialize all channels
//   Initializes 5 voice channels via FUN_1058_1ea6.
//   Sets up animation via FUN_1060_0315/034b/0563.
//   Enables actor display via FUN_1058_1a58.
//   Initializes dialog handler via FUN_1108_05fe.

// FUN_11a8_0c38 @ 11a8:0c38 — VoicePlayer: reset if not type 3
//   Calls FUN_11a8_07b8 (cleanup) only if param_3 != 3.
//   Used to reset voice state when changing playback modes.

// FUN_11a8_0c60 @ 11a8:0c60 — VoicePlayer: reset and reinitialize
//   Calls FUN_1178_1d80 to reset state, then if type == 3,
//   calls FUN_11a8_085d to reinitialize all voice channels.

// FUN_11a8_0d00 @ 11a8_0d00 — VoicePlayer: allocate single ref
//   Allocates a 1-byte reference object if param_1 is NULL.
//   Otherwise returns param_1 unchanged.

// FUN_11a8_0d36 @ 11a8:0d36 — VoicePlayer: create with text (variant A)
//   Allocates a 0x109-byte buffer, copies text via FUN_1000_47c9,
//   and stores param_4 as a word at offset 1.

// FUN_11a8_0d9c @ 11a8:0d9c — VoicePlayer: create with text (variant B)
//   Identical to FUN_11a8_0d36 — duplicate constructor for text+tag refs.

// FUN_11a8_0e5b @ 11a8:0e5b — VoicePlayer: create with tag
//   Allocates a 3-byte buffer, stores param_2 as a word at offset 1.

// FUN_11a8_0eeb @ 11a8:0eeb — VoicePlayer: allocate empty ref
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
//   - FUN_11b0_0000 pushes a new exception handler onto the stack
//   - FUN_11b0_030b pops/cleans up exception handlers
//   - FUN_11b0_18c9 is the actual throw/dispatch routine
//   - FUN_11b0_3cb6/3cdd manage the throw counter (re-entrancy guard)
// ========================================================================

// FUN_11b0_0000 @ 11b0:0000 — EH: push exception handler
//   Large function (~40 lines). Pushes a new exception registration onto
//   the stack. Sets up vtable pointers, source file references, and links
//   to the previous handler via pointer at address 0x14.
//   References: "Trying perform an action with a n...", "This voice is unavailable"

// FUN_11b0_006a @ 11b0:006a — EH: rethrow check
//   Checks if re-throwing is needed. If param is non-NULL, delegates to
//   FUN_1000_14db for current exception state.

// FUN_11b0_0106 @ 11b0:0106 — EH: get current exception
//   Returns the current exception object from the registration chain.

// FUN_11b0_01c2 @ 11b0:01c2 — EH: unwind one frame
//   Pops a single exception frame from the stack. Cleans up local
//   variables by calling destructors.

// FUN_11b0_030b @ 11b0:030b — EH: pop exception handler
//   Pops exception handlers until the matching frame is found.
//   Returns the previous handler depth.

// FUN_11b0_045d @ 11b0:045d — EH: terminate handler
//   Large function (~50 lines). Called on unhandled exception.
//   Displays error message and terminates the application.

// FUN_11b0_060a @ 11b0:060a — EH: unexpected handler
//   Large function (~45 lines). Called when an unexpected exception type
//   is thrown. Displays diagnostic and terminates.

// FUN_11b0_06d1 @ 11b0:06d1 — EH: set terminate handler
//   Installs a custom terminate handler function.

// FUN_11b0_09c7 @ 11b0:09c7 — EH: set unexpected handler
//   Installs a custom unexpected exception handler.

// FUN_11b0_0a64 @ 11b0:0a64 — EH: type descriptor lookup
//   Large function (~70 lines). Searches the type descriptor table
//   for a matching exception type. Used during catch matching.

// FUN_11b0_0bb5 @ 11b0:0bb5 — EH: catch matching
//   Large function (~70 lines). Determines if the current exception
//   matches the catch clause's expected type.

// FUN_11b0_0d25 @ 11b0:0d25 — EH: adjust pointer
//   Adjusts the exception object pointer for base class catch clauses.

// FUN_11b0_0dfe @ 11b0:0dfe — EH: build exception object
//   Large function (~55 lines). Copies the thrown exception object
//   into the catch handler's storage.

// FUN_11b0_0efd @ 11b0:0efd — EH: complex copy constructor
//   Very large function (~160 lines). Handles complex exception object
//   copying with nested type traversal.

// FUN_11b0_124c @ 11b0:124c — EH: delete exception object
//   Large function (~100 lines). Destroys the exception object by
//   calling its destructor and freeing memory.

// FUN_11b0_13f9 @ 11b0:13f9 — EH: scan exception table
//   Large function (~60 lines). Scans the exception table to find
//   matching handlers for the current throw site.

// FUN_11b0_1518 @ 11b0:1518 — EH: full stack unwind
//   Very large function (~170 lines). Performs a full stack unwind,
//   calling all pending destructors between throw and catch frames.

// FUN_11b0_18c9 @ 11b0:18c9 — EH: throw exception
//   The actual throw implementation. Locates the catch handler via
//   FUN_11b0_13f9, performs stack unwind, and transfers control.

// FUN_11b0_1921 @ 11b0:1921 — EH: rethrow current exception
//   Re-throws the currently handled exception without copying.

// FUN_11b0_19d6 @ 11b0:19d6 — EH: get exception type info
//   Returns type information for the current exception.

// FUN_11b0_19db @ 11b0:19db — EH: vector delete helper
//   Helper for deleting arrays of exception objects.

// FUN_11b0_1ada @ 11b0:1ada — EH: scalar deleting destructor
//   Calls destructor then frees memory (scalar variant).

// FUN_11b0_1adf @ 11b0:1adf — EH: vector deleting destructor
//   Calls destructor then frees memory (array variant).

// FUN_11b0_1f7e @ 11b0:1f7e — EH: check exception spec
//   Checks if a thrown type matches the function's exception specification.

// FUN_11b0_1fd0 @ 11b0:1fd0 — EH: match against spec list
//   Large function (~45 lines). Iterates exception specification list
//   to find a matching handler type.

// FUN_11b0_20b2 @ 11b0:20b2 — EH: convert to base class
//   Performs pointer adjustment for catching a derived exception as base.

// FUN_11b0_214d @ 11b0:214d — EH: dynamic cast helper
//   Runtime type checking for exception catch matching.

// FUN_11b0_2216 @ 11b0:2216 — EH: type compare
//   Compares two type descriptors for equality.

// FUN_11b0_2296 @ 11b0:2296 — EH: catch block setup
//   Large function (~120 lines). Sets up a catch block for execution,
//   copying the exception object into the catch variable.

// FUN_11b0_2540 @ 11b0:2540 — EH: local object destruction
//   Large function (~110 lines). Destroys local objects during
//   stack unwinding between the throw point and catch handler.

// FUN_11b0_27b0 @ 11b0:27b0 — EH: unwind to frame
//   Unwinds the stack to a specific frame, destroying objects along the way.

// FUN_11b0_2c51 @ 11b0:2c51 — EH: destroy local array
//   Destroys an array of local objects in reverse order.

// FUN_11b0_2cc3 @ 11b0:2cc3 — EH: virtual base offset
//   Calculates the offset to a virtual base class sub-object.

// FUN_11b0_2d42 @ 11b0:2d42 — EH: global object destruction
//   Large function (~130 lines). Manages destruction of global/static
//   objects registered with atexit() during DLL unload.

// FUN_11b0_3000 @ 11b0:3000 — EH: set new handler
//   Installs a custom operator new failure handler.

// FUN_11b0_3106 @ 11b0:3106 — EH: operator new (far)
//   Large function (~35 lines). Allocates memory via GlobalAlloc.
//   Calls the new handler if allocation fails, retries once.

// FUN_11b0_31b7 @ 11b0:31b7 — EH: operator new array (far)
//   Very large function (~210 lines). Allocates array memory with
//   construction of elements. Handles multi-dimensional arrays.

// FUN_11b0_3890 @ 11b0:3890 — EH: operator delete (far)
//   Large function (~115 lines). Frees memory allocated by operator new.
//   Handles both scalar and array deletions.

// FUN_11b0_3cb6 @ 11b0:3cb6 — EH: get throw counter
//   Returns the address of the re-entrancy counter. Used to track
//   whether an exception is currently being processed.

// FUN_11b0_3cc9 @ 11b0:3cc9 — EH: increment throw counter
//   Increments the re-entrancy counter (low word).

// FUN_11b0_3cdd @ 11b0:3cdd — EH: decrement throw counter
//   Decrements the re-entrancy counter (low word).

// FUN_11b0_3d4e @ 11b0:3d4e — EH: check throw state
//   Checks the throw counter to determine exception state.


// ========================================================================
// SEGMENT 11b8: Shared String/Buffer Reference Management (6 functions)
//
// Manages reference-counted string buffers used throughout the DLL.
// Implements a simple shared_ptr-like pattern for C strings:
//   - FUN_11b8_0000 creates a new reference
//   - FUN_11b8_0304 decrements reference count, frees if zero
//   - FUN_11b8_05ae concatenates two strings into a new buffer
//   - FUN_11b8_0697 frees the underlying buffer
//   - FUN_11b8_07cf resizes the buffer
//   - FUN_11b8_0831 calculates buffer size
//
// Each buffer has a reference count at the start. The caller
// manages the far pointer (segment 56, NE index).
// ========================================================================

// FUN_11b8_0000 @ 11b8:0000 — SharedString: create reference
//   Creates a shared string reference from a far pointer.
//   Increments the reference count at (*param_1)++.
//   Manages throw counter for exception safety.

// FUN_11b8_0304 @ 11b8:0304 — SharedString: release reference
//   Decrements the reference count. If count reaches zero, calls
//   FUN_11b8_0697 to free the underlying buffer.
//   If param_2 & 1, also calls FUN_1000_3f8a to free the handle.

// FUN_11b8_05ae @ 11b8:05ae — SharedString: concatenate
//   Large function (~35 lines). Creates a new buffer containing
//   param_2..param_4 concatenated with param_5..param_7.
//   Allocates param_4+param_7+1 bytes, copies both strings,
//   null-terminates.

// FUN_11b8_0697 @ 11b8:0697 — SharedString: free buffer
//   Frees the underlying character buffer via FUN_1000_45b1.
//   If param_2 & 1, also frees the handle via FUN_1000_3f8a.

// FUN_11b8_07cf @ 11b8:07cf — SharedString: resize buffer
//   Resizes the buffer to hold param_2 characters. Calls
//   FUN_1000_456e to reallocate. Reports error via FUN_11b0_045d
//   if reallocation fails.

// FUN_11b8_0831 @ 11b8:0831 — SharedString: calculate size
//   Returns the buffer size parameter (identity function for sizing).
