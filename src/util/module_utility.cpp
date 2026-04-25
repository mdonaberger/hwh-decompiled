/*
 * MAIN16.DLL — Module Initialization, Utility Functions, and Win16 API
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 1000, 1008, 1010, 1018, 1070, 10b0, 10c8, 10e0,
 *                  1110, 1118, 1120, 1128, 1130, 1138, 1140, 11c8
 *
 * This is the catch-all file for remaining MAIN16.DLL functions that
 * don't fit into the scene, sprite, text, or auth subsystems:
 *   - DLL entry point and initialization (segment 1000)
 *   - Host library and _SCRIPTMAIN dispatch (segment 1008)
 *   - Data segment stub (segment 1010)
 *   - Engine API wrappers (segment 1018)
 *   - String, array, and file management utilities (segments 1000, 1110-1140)
 *   - Scene rendering helpers (segment 10e0)
 *   - Win16 API import thunks (segment 11c8)
 *
 * Raw Ghidra output: decomp/main16_raw.c
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 1000: DLL Entry, Utility, and Runtime (150 functions)
//
// The largest segment. Contains the DLL entry point, WEP (Windows Exit
// Procedure), string utilities, memory management helpers, file I/O
// wrappers, and the central _SCRIPTMAIN dispatch loop.
// ========================================================================

// ---- Entry and Initialization ----

// entry @ 1000:0000 — DLL entry point (LibMain)
//   Called when MAIN16.DLL is loaded. Initializes global state,
//   calls FUN_1000_0117 for setup, then delegates to FUN_1008_1daa
//   for _SCRIPTMAIN registration.

// FUN_1000_00b3 @ 1000:00b3 — DLL shutdown (part 1)
//   Calls FUN_1000_015b to clean up global state during DLL unload.

// FUN_1000_00c5 @ 1000:00c5 — DLL shutdown (part 2)

// FUN_1000_00c6 @ 1000:00c6 — DLL shutdown (part 3)

// FUN_1000_00c7 @ 1000:00c7 — WEP (Windows Exit Procedure)
//   Standard Win16 DLL termination callback. Calls FUN_1008_1dd1
//   for cleanup, then FUN_1000_499a for final state reset.

// FUN_1000_0113 @ 1000:0113 — Get current module path
//   Returns the path string for the current DLL module.

// FUN_1000_0117 @ 1000:0117 — Initialize global state
//   Large function (~35 lines). Sets up module-level globals,
//   registers the DLL with the host application.

// FUN_1000_015b @ 1000:015b — Cleanup global state
//   Large function (~40 lines). Tears down module-level globals.

// ---- Dialog/UI Helpers ----

// FUN_1000_019c @ 1000:019c — Display modal dialog
//   Shows a modal dialog from the DLL's dialog resource.

// FUN_1000_0252 @ 1000:0252 — Close active dialog
//   Closes the currently active modal dialog.

// FUN_1000_0276 @ 1000:0276 — Large dialog dispatch
//   Very large function (~200 lines). Complex dialog procedure that
//   handles multiple dialog items, user input, and callback dispatch.

// ---- Memory/Buffer Utilities ----

// FUN_1000_041f @ 1000:041f — No-op stub
//   Empty function. Used as placeholder in vtables.

// FUN_1000_0424 @ 1000:0424 — Complex callback dispatcher
//   Very large function (~180 lines). Dispatches callbacks to the
//   host application based on selector and parameters.

// FUN_1000_073f @ 1000:073f — Display two-line message
//   Shows a two-line message box via FUN_1000_019c.

// FUN_1000_0747 @ 1000:0747 — Display error message
//   Shows an error dialog with message text from parameters.

// FUN_1000_07c6 @ 1000:07c6 — Register dialog callback
//   Registers a callback function for dialog interaction.

// FUN_1000_09e4 @ 1000:09e4 — Read dialog item value
//   Large function (~25 lines). Reads a value from a dialog control.

// FUN_1000_0a02 @ 1000:0a02 — Process dialog messages
//   Large function (~70 lines). Message loop for modal dialogs.
//   Handles button clicks and text input events.

// FUN_1000_0b0c @ 1000:0b0c — Dialog close handler
//   Delegates to FUN_1000_0c1c for dialog item cleanup.

// FUN_1000_0c1c @ 1000:0c1c — Get dialog item index
//   Large function (~20 lines). Maps a dialog control ID to its
//   index in the dialog item array.

// ---- String/Array Utilities ----

// FUN_1000_0ce7 @ 1000:0ce7 — Get module filename
//   Returns the filename portion of the DLL path.

// FUN_1000_0d14 @ 1000:0d14 — Far memory copy
//   Large function (~30 lines). Copies data between far memory regions.
//   Used for passing data across segment boundaries.

// FUN_1000_0d88 @ 1000:0d88 — String concatenation helper
//   Concatenates two strings, checking for NULL via FUN_1000_0f52.

// FUN_1000_0e00 @ 1000:0e00 — Far memory copy (with length)
//   Large function (~30 lines). Copies a specified number of bytes
//   between far memory regions.

// FUN_1000_0e26 @ 1000:0e26 — Far memory fill
//   Large function (~30 lines). Fills a far memory region with a value.

// FUN_1000_0e4e @ 1000:0e4e — Far memory set (wrapper)
//   Wrapper for FUN_1000_0e26 with reversed parameter order.

// FUN_1000_0e74 @ 1000:0e74 — Far memory compare
//   Large function (~55 lines). Compares two far memory regions.

// FUN_1000_0ecd @ 1000:0ecd — Far memory compare (wrapper)
//   Wrapper for FUN_1000_0e74 with reordered parameters.

// FUN_1000_0ef4 @ 1000:0ef4 — String compare (case-sensitive)
//   Large function (~40 lines). Compares two far strings character by character.

// FUN_1000_0f26 @ 1000:0f26 — String search (find substring)
//   Large function (~35 lines). Searches for param_2 within param_1.

// FUN_1000_0f52 @ 1000:0f52 — String length
//   Returns the length of a far string (like strlen for far pointers).

// FUN_1000_0f76 @ 1000:0f76 — String compare (max N chars)
//   Large function (~40 lines). Compares up to param_3 characters
//   of two far strings (like strncmp).

// FUN_1000_0fb0 @ 1000:0fb0 — String copy (max N chars)
//   Large function (~40 lines). Copies up to param_3 characters
//   from param_2 to param_1 (like strncpy).

// ---- Menu/Command Dispatch ----

// FUN_1000_1052 @ 1000:1052 — Parse menu command
//   Large function (~60 lines). Parses a command string into tokens
//   for menu dispatch. Calls FUN_1000_5030 for string splitting.

// FUN_1000_1117 @ 1000:1117 — Handle menu command
//   Delegates to FUN_1000_1052 for menu command parsing and dispatch.

// FUN_1000_113c @ 1000:113c — Dispatch menu command (variant 1)
//   Delegates to FUN_1000_1052 for processing.

// FUN_1000_115b @ 1000:115b — Dispatch menu command (variant 2)
//   Delegates to FUN_1000_1052 for processing.

// FUN_1000_117a @ 1000:117a — Dispatch menu command (variant 3)
//   Delegates to FUN_1000_1052 for processing.

// FUN_1000_1199 @ 1000:1199 — Dispatch menu command (variant 4)
//   Delegates to FUN_1000_1052 for processing.

// FUN_1000_11b8 @ 1000:11b8 — Allocate and init object
//   Allocates memory, calls FUN_1000_1117 and FUN_1000_115b.

// FUN_1000_11d7 @ 1000:11d7 — Allocate timer entry
//   Creates a timer entry using "Times" string and DAT_11c0_3f76.

// FUN_1000_120a @ 1000:120a — Allocate array (size 0x18)
//   Allocates an 0x18-byte array element via FUN_1000_11b8.

// FUN_1000_124a @ 1000:124a — Insert into sorted array
//   Finds the correct position and inserts via FUN_1000_1199/117a/113c.

// FUN_1000_127d @ 1000:127d — Build sorted array
//   Large function (~60 lines). Constructs a sorted array of objects
//   using FUN_1000_120a and FUN_1000_124a for insertion.

// FUN_1000_1344 @ 1000:1344 — Reallocate array
//   Large function (~25 lines). Reallocates and copies array data.

// FUN_1000_13c1 @ 1000:13c1 — Binary search in array
//   Large function (~55 lines). Performs binary search using
//   FUN_1000_1344 for allocation and comparison.

// FUN_1000_14db @ 1000:14db — Get current document
//   Large function (~50 lines). Returns the active document pointer
//   from the application's document stack.

// ---- File I/O ----

// FUN_1000_17a0 @ 1000:17a0 — Get file handle
//   Returns the file handle at the specified index.

// FUN_1000_17de @ 1000:17de — Get file handle (wrapper)
//   Wrapper for FUN_1000_17a0.

// FUN_1000_17f2 @ 1000:17f2 — Check file open
//   Returns whether a file handle is valid/open.

// FUN_1000_180a @ 1000:180a — Close file
//   Large function (~20 lines). Closes a file by its handle index.

// ---- Expression Evaluation Engine ----

// FUN_1000_1d3a @ 1000:1d3a — Evaluate expression (top level)
//   Calls FUN_1000_1d41 then FUN_1000_1d4a for expression evaluation.

// FUN_1000_1d41 @ 1000:1d41 — Evaluate expression (inner)
//   Large function (~30 lines). Recursive expression evaluator.

// FUN_1000_1d4a @ 1000:1d4a — Evaluate expression (core)
//   Large function (~30 lines). Core expression parsing and evaluation.

// FUN_1000_1d52 @ 1000:1d52 — Evaluate expression with context
//   Delegates to FUN_1000_1db6 for actual evaluation.

// FUN_1000_1d6c @ 1000:1d6c — Push expression result
//   Large function (~20 lines). Pushes an expression result onto the stack.

// FUN_1000_1d79 @ 1000:1d79 — Pop expression operand
//   Large function (~25 lines). Pops an operand from the expression stack.

// FUN_1000_1d82 @ 1000:1d82 — Push expression operand
//   Large function (~25 lines). Pushes an operand onto the expression stack.

// FUN_1000_1db6 @ 1000:1db6 — Execute expression script
//   Very large function (~430 lines). The main script execution engine.
//   Parses and executes bytecode-like instructions for the expression
//   evaluator. Handles arithmetic, comparison, function calls, and
//   variable access.

// ---- Data Structure Operations ----

// FUN_1000_2214 @ 1000:2214 — Tree: find node by key
//   Large function (~45 lines). Searches a tree structure for a node
//   matching the given key.

// FUN_1000_22ee @ 1000:22ee — Tree: iterate and process
//   Large function (~25 lines). Iterates over tree nodes, calling
//   FUN_1000_2214 for each.

// FUN_1000_2342 @ 1000:2342 — Tree: find and process
//   Large function (~40 lines). Finds a node and processes it.

// FUN_1000_2420 @ 1000:2420 — Tree: count nodes
//   Large function (~45 lines). Counts nodes in the tree structure.

// FUN_1000_269c @ 1000:269c — Tree: walk (wrapper)
//   Wrapper for FUN_1000_26c0.

// FUN_1000_26c0 @ 1000:26c0 — Tree: walk with callback
//   Large function (~65 lines). Walks the tree, calling callbacks
//   for each node. Handles insertion, deletion, and balancing.

// FUN_1000_286a @ 1000:286a — Tree: bulk operation
//   Very large function (~90 lines). Performs bulk operations on
//   tree nodes with byte-level comparison.

// FUN_1000_2bdf @ 1000:2bdf — Tree: delegate operation
//   Delegates to FUN_1000_1d52 for tree operation dispatch.

// FUN_1000_2c2c @ 1000:2c2c — Buffer: get size
//   Large function (~20 lines). Returns the size of a buffer.

// FUN_1000_2c56 @ 1000:2c56 — Buffer: resize
//   Large function (~10 lines). Resizes a buffer to the given size.

// FUN_1000_2cb4 @ 1000:2cb4 — File: read into buffer
//   Large function (~85 lines). Reads data from a file into a buffer,
//   handling partial reads and error conditions.

// FUN_1000_2e62 @ 1000:2e62 — File: open for read
//   Large function (~30 lines). Opens a file for reading.

// FUN_1000_2e86 @ 1000:2e86 — File: open for write
//   Large function (~25 lines). Opens a file for writing.

// FUN_1000_2ebe @ 1000:2ebe — File: write buffer
//   Writes buffer contents to a file.

// FUN_1000_2edd @ 1000:2edd — File: close handle
//   Closes a file handle.

// FUN_1000_2ef3 @ 1000:2ef3 — File: create with path
//   Large function (~60 lines). Creates a file with full path handling.

// FUN_1000_3082 @ 1000:3082 — File: get size
//   Large function (~25 lines). Returns the size of an open file.

// FUN_1000_30f0 @ 1000:30f0 — File: read block
//   Large function (~35 lines). Reads a block of data from file.

// FUN_1000_3178 @ 1000:3178 — File: write block
//   Large function (~35 lines). Writes a block of data to file.

// FUN_1000_3212 @ 1000:3212 — File: seek
//   Large function (~15 lines). Seeks to a position in a file.

// FUN_1000_326c @ 1000:326c — File: get position
//   Returns the current file position.

// FUN_1000_3283 @ 1000:3283 — File: flush (variant 1)
//   Delegates to FUN_1000_32a0 for file flush.

// FUN_1000_328d @ 1000:328d — File: flush (variant 2)
//   Delegates to FUN_1000_32a0 for file flush.

// FUN_1000_3292 @ 1000:3292 — File: flush (variant 3)
//   Delegates to FUN_1000_32a0 for file flush.

// FUN_1000_32a0 @ 1000:32a0 — File: flush (implementation)
//   Large function (~70 lines). The actual file flush implementation.
//   Writes buffered data to disk.

// FUN_1000_3331 @ 1000:3331 — Get file system info
//   Large function (~20 lines). Returns file system information.

// FUN_1000_3348 @ 1000:3348 — Format file path
//   Very large function (~65 lines). Formats a file path string,
//   handling drive letters, directories, and extensions.

// FUN_1000_33c8 @ 1000:33c8 — Build path (wrapper)
//   Wrapper for FUN_1000_3348 with default parameters.

// FUN_1000_33e8 @ 1000:33e8 — Get current directory
//   Returns the current working directory.

// FUN_1000_3417 @ 1000:3417 — Parse file specification
//   Very large function (~180 lines). Parses a complex file specification
//   string into components (drive, path, name, extension).

// FUN_1000_35be @ 1000:35be — Extract filename from path
//   Large function (~45 lines). Extracts the filename component from
//   a full path string.

// thunk_FUN_1000_0276 @ 1000:36d4 — Thunk for FUN_1000_0276
//   Thunk (trampoline) for the dialog dispatch function.

// FUN_1000_3cc8 @ 1000:3cc8 — Allocate memory block
//   Large function (~100 lines). Allocates a memory block from the
//   global heap with the specified size and attributes.

// FUN_1000_3f8a @ 1000:3f8a — Free memory block
//   Large function (~10 lines). Frees a previously allocated memory block.

// FUN_1000_3fa4 @ 1000:3fa4 — Lock memory block
//   Locks a global memory block and returns a pointer.

// FUN_1000_3fbe @ 1000:3fbe — Unlock memory block
//   Unlocks a previously locked global memory block.

// FUN_1000_4000 @ 1000:4000 — Get memory block size
//   Returns the size of a global memory block.

// FUN_1000_402a @ 1000:402a — Allocate global memory
//   Large function (~15 lines). Allocates memory via GlobalAlloc.

// FUN_1000_4080 @ 1000:4080 — Allocate global memory (large)
//   Allocates a larger global memory block.

// FUN_1000_4094 @ 1000:4094 — Free global memory
//   Frees a global memory block allocated by FUN_1000_402a.

// FUN_1000_40ea @ 1000:40ea — Reallocate global memory
//   Large function (~10 lines). Reallocates a global memory block.

// FUN_1000_4106 @ 1000:4106 — Debug trace entry
//   Logs function entry for debugging purposes.

// FUN_1000_412e @ 1000:412e — Get debug level
//   Returns the current debug trace level.

// FUN_1000_4138 @ 1000:4138 — Set debug level
//   Sets the debug trace level.

// FUN_1000_419d @ 1000:419d — Debug assert
//   Large function (~80 lines). Asserts a condition and displays
//   an error dialog if the assertion fails.

// FUN_1000_432f @ 1000:432f — String: tokenize
//   Large function (~45 lines). Tokenizes a string by delimiters.

// FUN_1000_4397 @ 1000:4397 — String: to uppercase
//   Large function (~15 lines). Converts a string to uppercase.

// FUN_1000_43ad @ 1000:43ad — String: to lowercase
//   Large function (~60 lines). Converts a string to lowercase.

// FUN_1000_446d @ 1000:446d — String: trim whitespace
//   Removes leading and trailing whitespace from a string.

// FUN_1000_44a7 @ 1000:44a7 — String: find character
//   Finds the first occurrence of a character in a string.

// FUN_1000_44be @ 1000:44be — String: reverse find character
//   Finds the last occurrence of a character in a string.

// FUN_1000_44d2 @ 1000:44d2 — String: compare (no case)
//   Case-insensitive string comparison.

// FUN_1000_4552 @ 1000:4552 — Allocate near memory
//   Allocates memory from the near heap.

// FUN_1000_456e @ 1000:456e — Reallocate near memory
//   Reallocates memory on the near heap.

// FUN_1000_45b1 @ 1000:45b1 — Free near memory
//   Frees memory allocated from the near heap.

// FUN_1000_45ce @ 1000:45ce — Allocate far memory
//   Large function (~20 lines). Allocates memory from the far heap.

// FUN_1000_469a @ 1000:469a — Register window class
//   Large function (~20 lines). Registers a window class for the DLL.

// FUN_1000_46cc @ 1000:46cc — Create window
//   Large function (~50 lines). Creates a window using a registered class.

// FUN_1000_47c9 @ 1000:47c9 — String copy (far)
//   Large function (~30 lines). Copies a string between far pointers.

// FUN_1000_47eb @ 1000:47eb — String concatenate (far)
//   Large function (~40 lines). Concatenates two far strings.

// FUN_1000_480c @ 1000:480c — String length (far)
//   Returns the length of a far string.

// FUN_1000_4828 @ 1000:4828 — String compare (far)
//   Compares two far strings.

// FUN_1000_48a6 @ 1000:48a6 — Get window text
//   Retrieves the text content of a window/control.

// FUN_1000_48ea @ 1000:48ea — Get dialog item text
//   Retrieves text from a dialog control.

// FUN_1000_48ef @ 1000:48ef — Set dialog item text
//   Large function (~40 lines). Sets the text of a dialog control.

// FUN_1000_4985 @ 1000:4985 — Enable dialog item
//   Enables or disables a dialog control.

// FUN_1000_499a @ 1000:499a — Show dialog item
//   Shows or hides a dialog control.

// FUN_1000_49b6 @ 1000:49b6 — Set dialog item focus
//   Sets the input focus to a dialog control.

// FUN_1000_49d0 @ 1000:49d0 — Dialog message loop
//   Large function (~60 lines). Runs the dialog message loop,
//   dispatching messages to the dialog procedure.

// FUN_1000_4be6 @ 1000:4be6 — List box: add string
//   Large function (~15 lines). Adds a string to a list box control.

// FUN_1000_4c64 @ 1000:4c64 — List box: get selection
//   Large function (~50 lines). Gets the currently selected item
//   from a list box control.

// FUN_1000_4cee @ 1000:4cee — Combo box: add string
//   Large function (~25 lines). Adds a string to a combo box.

// FUN_1000_4d6d @ 1000:4d6d — Combo box: get selection
//   Large function (~40 lines). Gets the selected item from a combo box.

// FUN_1000_4e48 @ 1000:4e48 — Combo box: find string
//   Large function (~25 lines). Finds a string in a combo box.

// FUN_1000_4eaa @ 1000:4eaa — Combo box: set selection
//   Large function (~25 lines). Sets the selected item in a combo box.

// FUN_1000_4f60 @ 1000:4f60 — Combo box: delete item
//   Large function (~25 lines). Removes an item from a combo box.

// FUN_1000_4f97 @ 1000:4f97 — Combo box: get count
//   Returns the number of items in a combo box.

// FUN_1000_5030 @ 1000:5030 — String: split by delimiter
//   Large function (~15 lines). Splits a string into parts.

// FUN_1000_5052 @ 1000:5052 — String: format integer
//   Formats an integer as a string.

// FUN_1000_5058 @ 1000:5058 — String: parse integer
//   Parses a string as an integer.

// FUN_1000_53ea @ 1000:53ea — Load string resource
//   Large function (~15 lines). Loads a string from the resource table.

// FUN_1000_5403 @ 1000:5403 — Load dialog resource
//   Large function (~15 lines). Loads a dialog template resource.

// FUN_1000_5462 @ 1000:5462 — Load bitmap resource
//   Large function (~25 lines). Loads a bitmap from resources.

// FUN_1000_54f0 @ 1000:54f0 — Load icon resource
//   Large function (~80 lines). Loads an icon from resources.

// FUN_1000_573f @ 1000:573f — Get resource size
//   Returns the size of a resource in bytes.

// FUN_1000_57ca @ 1000:57ca — Lock resource
//   Large function (~50 lines). Locks a resource in memory.

// FUN_1000_59ca @ 1000:59ca — Free resource
//   Frees a previously loaded resource.

// FUN_1000_5a0e @ 1000:5a0e — Load cursor resource
//   Large function (~40 lines). Loads a cursor from resources.

// FUN_1000_5d1c @ 1000:5d1c — Load menu resource
//   Large function (~110 lines). Loads a menu from resources.

// FUN_1000_5f1b @ 1000:5f1b — Load accelerator table
//   Large function (~60 lines). Loads keyboard accelerator table.


// ========================================================================
// SEGMENT 1008: Host Library and Script Dispatch (27 functions)
//
// The host library interface. Contains _SCRIPTMAIN (the main entry
// point called by HH16.EXE) and the dispatch table for all script
// commands. Functions here bridge between the host engine and the
// DLL's internal implementations.
// ========================================================================

// FUN_1008_01c9 @ 1008:01c9 — Script dispatch (main)
//   Very large function (~280 lines). The main script command dispatcher.
//   Handles initialization, command parsing, and delegation.

// FUN_1008_0284 @ 1008:0284 — Script: process scene command
//   Large function (~75 lines). Processes scene-related script commands.

// FUN_1008_03c3 @ 1008:03c3 — Script: process actor command
//   Large function (~40 lines). Processes actor-related commands.

// FUN_1008_0548 @ 1008:0548 — Script: get actor property
//   Returns a property value from the current actor.

// FUN_1008_059c @ 1008:059c — Script: set actor property
//   Large function (~270 lines). Sets a property on the current actor.

// FUN_1008_0823 @ 1008:0823 — Script: process dialog command
//   Very large function (~230 lines). Handles dialog box creation,
//   text display, and user interaction commands.

// FUN_1008_0a43 @ 1008:0a43 — Script: get system property
//   Large function (~30 lines). Returns a system-level property.

// FUN_1008_0ab9 @ 1008:0ab9 — Script: set system property
//   Large function (~25 lines). Sets a system-level property.

// FUN_1008_0b88 @ 1008:0b88 — Script: create scene object
//   Large function (~15 lines). Creates a new scene object.

// FUN_1008_0bde @ 1008:0bde — Script: destroy scene object
//   Large function (~15 lines). Destroys a scene object.

// FUN_1008_0d71 @ 1008:0d71 — Script: get scene property
//   Large function (~20 lines). Returns a scene property value.

// FUN_1008_0dba @ 1008:0dba — Script: set scene property
//   Large function (~15 lines). Sets a scene property value.

// FUN_1008_0e2f @ 1008:0e2f — Script: load resource
//   Large function (~15 lines). Loads a resource from disk.

// FUN_1008_0ec1 @ 1008:0ec1 — Script: free resource
//   Large function (~15 lines). Frees a loaded resource.

// FUN_1008_0ef8 @ 1008:0ef8 — Script: play sound
//   Large function (~15 lines). Starts playing a sound effect.

// FUN_1008_100d @ 1008:100d — Script: stop sound
//   Large function (~15 lines). Stops a playing sound effect.

// FUN_1008_103c @ 1008:103c — Script: set volume
//   Large function (~15 lines). Sets the audio volume level.

// FUN_1008_10f9 @ 1008:10f9 — Script: get mouse position
//   Large function (~15 lines). Returns the mouse cursor position.

// FUN_1008_112f @ 1008:112f — Script: set cursor shape
//   Large function (~15 lines). Changes the mouse cursor appearance.

// FUN_1008_1165 @ 1008:1165 — Script: set cursor position
//   Large function (~15 lines). Moves the mouse cursor.

// FUN_1008_119e @ 1008:119e — Script: get key state
//   Large function (~15 lines). Returns the state of a keyboard key.

// FUN_1008_11d5 @ 1008:11d5 — Script: wait for input
//   Large function (~15 lines). Pauses script until user input.

// FUN_1008_1509 @ 1008:1509 — Script: process text command
//   Large function (~30 lines). Handles text rendering commands.

// FUN_1008_1ba7 @ 1008:1ba7 — Script: timer management
//   Large function (~20 lines). Manages script timers.

// FUN_1008_1daa @ 1008:1daa — _SCRIPTMAIN entry point
//   Large function (~15 lines). The main entry point called by
//   HH16.EXE. Registers the script dispatch table.

// FUN_1008_1dd1 @ 1008:1dd1 — _SCRIPTMAIN cleanup
//   Large function (~40 lines). Cleanup called when the DLL is unloaded.


// ========================================================================
// SEGMENT 1010: Data Segment Stub (1 function)
//
// A single stub function that references data in the auto data segment.
// ========================================================================

// FUN_1010_0073 @ 1010:0073 — Data segment reference
//   Returns a pointer to data in the auto data segment (index 0x39).
//   Used to access initialized data from the DLL's data segment.


// ========================================================================
// SEGMENT 1018: Engine API Wrappers (19 functions)
//
// Wrappers around the HH16.EXE engine API. These functions provide
// the DLL's interface to the host application's services like
// rendering, sound, and input handling.
// ========================================================================

// FUN_1018_0ded @ 1018:0ded — Engine: render scene objects
//   Large function (~110 lines). Walks the scene object list and
//   renders each visible object to the screen.

// FUN_1018_0edc @ 1018:0edc — Engine: update display
//   Large function (~25 lines). Refreshes the display after rendering.

// FUN_1018_0f2b @ 1018:0f2b — Engine: main game loop
//   Very large function (~310 lines). The main game loop. Handles
//   timer events, animation updates, input processing, and rendering.

// FUN_1018_130d @ 1018:130d — Engine: get window handle
//   Returns the main application window handle.

// FUN_1018_1340 @ 1018:1340 — Engine: get instance handle
//   Returns the application instance handle.

// FUN_1018_1427 @ 1018:1427 — Engine: register callback
//   Large function (~90 lines). Registers a callback function with
//   the engine for event notification.

// FUN_1018_16b2 @ 1018:16b2 — Engine: unregister callback
//   Large function (~100 lines). Removes a previously registered callback.

// FUN_1018_17bc @ 1018:17bc — Engine: post message
//   Large function (~90 lines). Posts a message to the engine's message queue.

// FUN_1018_1c8c @ 1018:1c8c — Engine: get system metrics
//   Returns system metric values (screen size, color depth, etc.).

// FUN_1018_1cb1 @ 1018:1cb1 — Engine: get display info
//   Large function (~80 lines). Returns display device information.

// FUN_1018_1eb6 @ 1018:1eb6 — Engine: create offscreen buffer
//   Large function (~60 lines). Creates an offscreen drawing buffer.

// FUN_1018_2150 @ 1018:2150 — Engine: destroy offscreen buffer
//   Large function (~30 lines). Destroys an offscreen buffer.

// FUN_1018_2259 @ 1018:2259 — Engine: bit block transfer
//   Large function (~60 lines). Performs a BitBlt operation between buffers.

// FUN_1018_23d0 @ 1018:23d0 — Engine: draw text
//   Large function (~25 lines). Renders text to a drawing surface.

// FUN_1018_2502 @ 1018:2502 — Engine: draw line
//   Large function (~25 lines). Draws a line on the drawing surface.

// FUN_1018_2790 @ 1018:2790 — Engine: fill rectangle
//   Fills a rectangle with a solid color.

// FUN_1018_27c0 @ 1018:27c0 — Engine: set drawing color
//   Sets the current foreground drawing color.

// FUN_1018_2857 @ 1018:2857 — Engine: set background color
//   Sets the current background drawing color.

// FUN_1018_28b9 @ 1018:28b9 — Engine: set drawing mode
//   Sets the raster operation mode for drawing.


// ========================================================================
// SEGMENT 1070: Miscellaneous (1 function)
// ========================================================================

// FUN_1070_10f6 @ 1070:10f6 — Unknown: single utility function
//   Single function in this segment. Purpose unclear from decompilation.


// ========================================================================
// SEGMENT 10b0: Miscellaneous (1 function)
// ========================================================================

// FUN_10b0_16d5 @ 10b0:16d5 — Unknown: single utility function
//   Single function in this segment. Purpose unclear from decompilation.


// ========================================================================
// SEGMENT 10c8: Miscellaneous (1 function)
// ========================================================================

// FUN_10c8_1ab7 @ 10c8:1ab7 — Unknown: single utility function
//   Single function in this segment. Purpose unclear from decompilation.


// ========================================================================
// SEGMENT 10e0: Scene Rendering Helpers (6 functions)
//
// Scene rendering and character display management. Handles the
// visual presentation of characters in different modes (scene,
// script, playback) and manages character animation state.
// ========================================================================

// FUN_10e0_0951 @ 10e0:0951 — SceneRenderer: cleanup character sprites
//   Large function (~25 lines). Cleans up character sprite data based
//   on mode (param_3). If mode==3, cleans all sprite slots.
//   Delegates to FUN_1058_1b29 for actor cleanup.

// FUN_10e0_0a51 @ 10e0:0a51 — SceneRenderer: initialize character display
//   Very large function (~90 lines). Sets up character display properties
//   based on the scene mode. Enables/disables sprite visibility based on
//   character type and state.

// FUN_10e0_18d0 @ 10e0:18d0 — SceneRenderer: initialize base
//   Large function (~20 lines). Base initialization for scene rendering.

// FUN_10e0_191a @ 10e0:191a — SceneRenderer: error handler
//   Displays an error message for scene rendering failures.

// FUN_10e0_1963 @ 10e0:1963 — SceneRenderer: fatal error
//   Displays a fatal error and aborts scene rendering.

// FUN_10e0_1a6d @ 10e0:1a6d — SceneRenderer: assertion failure
//   Large function (~30 lines). Reports an assertion failure with
//   file and message text.


// ========================================================================
// SEGMENT 1110: Timer and Animation (6 functions)
//
// Manages animation timers and frame advancement for scene playback.
// ========================================================================

// FUN_1110_0280 @ 1110:0280 — Timer: create animation timer
//   Large function (~75 lines). Creates a timer for animation frame
//   advancement with specified interval and callback.

// FUN_1110_09e4 @ 1110:09e4 — Timer: stop animation
//   Large function (~25 lines). Stops a running animation timer.

// FUN_1110_0a91 @ 1110:0a91 — Timer: pause animation
//   Large function (~25 lines). Pauses a running animation.

// FUN_1110_0b3e @ 1110:0b3e — Timer: resume animation
//   Large function (~25 lines). Resumes a paused animation.

// FUN_1110_0beb @ 1110:0beb — Timer: set frame rate
//   Large function (~50 lines). Sets the animation frame rate.

// FUN_1110_0d1b @ 1110:0d1b — Timer: get current frame
//   Returns the current animation frame number.


// ========================================================================
// SEGMENT 1118: Character Property Accessors (4 functions)
//
// Getters and setters for character display properties during playback.
// ========================================================================

// FUN_1118_0279 @ 1118:0279 — CharacterProperty: get speech text
//   Large function (~25 lines). Returns the current speech text.

// FUN_1118_0638 @ 1118:0638 — CharacterProperty: get animation state
//   Large function (~25 lines). Returns the current animation state.

// FUN_1118_0691 @ 1118:0691 — CharacterProperty: set animation state
//   Large function (~25 lines). Sets the animation state.

// FUN_1118_0788 @ 1118:0788 — CharacterProperty: reset display
//   Large function (~25 lines). Resets a character's display properties.


// ========================================================================
// SEGMENT 1120: Script Token Management (9 functions)
//
// Manages script tokens — the atomic units of the script language
// that represent commands, values, and control flow.
// ========================================================================

// FUN_1120_0ac8 @ 1120:0ac8 — ScriptToken: constructor
//   Large function (~30 lines). Creates a new script token.

// FUN_1120_0b79 @ 1120:0b79 — ScriptToken: destructor
//   Large function (~25 lines). Destroys a script token.

// FUN_1120_0bec @ 1120:0bec — ScriptToken: evaluate
//   Large function (~15 lines). Evaluates the token's value.

// FUN_1120_0c34 @ 1120:0c34 — ScriptToken: assign value
//   Large function (~25 lines). Assigns a value to the token.

// FUN_1120_1472 @ 1120:1472 — ScriptToken: get type
//   Returns the token's data type.

// FUN_1120_152a @ 1120:152a — ScriptToken: set type
//   Large function (~15 lines). Sets the token's data type.

// FUN_1120_1814 @ 1120:1814 — ScriptToken: convert to string
//   Large function (~30 lines). Converts the token value to a string.

// FUN_1120_1c81 @ 1120:1c81 — ScriptToken: convert from string
//   Large function (~10 lines). Parses a string value into the token.

// FUN_1120_1ccc @ 1120:1ccc — ScriptToken: compare values
//   Large function (~30 lines). Compares two token values.


// ========================================================================
// SEGMENT 1128: Script Variable Management (12 functions)
//
// Manages script variables — named storage locations in the script
// execution environment. Handles variable lookup, assignment, and
// scope management.
// ========================================================================

// FUN_1128_0772 @ 1128:0772 — Variable: create scope
//   Large function (~55 lines). Creates a new variable scope.

// FUN_1128_0914 @ 1128:0914 — Variable: destroy scope
//   Large function (~10 lines). Destroys a variable scope.

// FUN_1128_094c @ 1128:094c — Variable: lookup by name
//   Large function (~10 lines). Finds a variable by name in the scope.

// FUN_1128_0da1 @ 1128:0da1 — Variable: get value
//   Large function (~25 lines). Returns a variable's current value.

// FUN_1128_120c @ 1128:120c — Variable: set value
//   Large function (~25 lines). Sets a variable's value.

// FUN_1128_1552 @ 1128:1552 — Variable: get name
//   Large function (~30 lines). Returns a variable's name string.

// FUN_1128_1586 @ 1128:1586 — Variable: get type
//   Returns a variable's data type.

// FUN_1128_15be @ 1128:15be — Variable: set type
//   Large function (~10 lines). Sets a variable's data type.

// FUN_1128_15dc @ 1128:15dc — Variable: get scope depth
//   Returns the variable's scope nesting depth.

// FUN_1128_15f8 @ 1128:15f8 — Variable: enumerate
//   Large function (~15 lines). Enumerates all variables in a scope.

// FUN_1128_170e @ 1128:170e — Variable: count in scope
//   Large function (~65 lines). Returns the count of variables in a scope.

// FUN_1128_1821 @ 1128:1821 — Variable: clear scope
//   Large function (~15 lines). Removes all variables from a scope.


// ========================================================================
// SEGMENT 1130: Expression Evaluation (3 functions)
//
// Expression evaluation for the script engine. Handles arithmetic,
// comparison, and logical expressions.
// ========================================================================

// FUN_1130_025c @ 1130:025c — Expression: evaluate
//   Large function (~20 lines). Evaluates a script expression.

// FUN_1130_05a8 @ 1130:05a8 — Expression: optimize
//   Very large function (~150 lines). Optimizes an expression tree
//   by constant folding and simplification.

// FUN_1130_0703 @ 1130:0703 — Expression: compile
//   Large function (~35 lines). Compiles an expression into bytecode.


// ========================================================================
// SEGMENT 1138: Text Rendering Engine (14 functions)
//
// The text rendering subsystem. Handles font management, text layout,
// word wrapping, and drawing text onto the scene display.
// ========================================================================

// FUN_1138_02d2 @ 1138:02d2 — TextEngine: constructor
//   Large function (~390 lines). Initializes the text rendering engine
//   with font, size, color, and layout parameters.

// FUN_1138_0bf1 @ 1138:0bf1 — TextEngine: destructor
//   Large function (~10 lines). Cleans up text rendering resources.

// FUN_1138_0c1b @ 1138:0c1b — TextEngine: set font
//   Large function (~10 lines). Changes the current text font.

// FUN_1138_0c72 @ 1138:0c72 — TextEngine: set text color
//   Large function (~40 lines). Sets the text rendering color.

// FUN_1138_0cad @ 1138:0cad — TextEngine: set background mode
//   Large function (~25 lines). Sets the background rendering mode
//   (transparent or opaque).

// FUN_1138_0cff @ 1138:0cff — TextEngine: set text alignment
//   Large function (~10 lines). Sets the text alignment (left, center, right).

// FUN_1138_0db2 @ 1138:0db2 — TextEngine: measure text width
//   Very large function (~350 lines). Measures the width of a text string
//   in the current font. Handles word wrapping calculations.

// FUN_1138_111d @ 1138:111d — TextEngine: draw text
//   Large function (~30 lines). Renders text at the specified position.

// FUN_1138_1213 @ 1138:1213 — TextEngine: draw text in rect
//   Large function (~80 lines). Draws text within a clipping rectangle,
//   handling word wrap and ellipsis.

// FUN_1138_1395 @ 1138:1395 — TextEngine: word wrap
//   Very large function (~260 lines). Performs word wrapping on a text
//   string, breaking it into lines that fit within the specified width.

// FUN_1138_1b6c @ 1138:1b6c — TextEngine: get line count
//   Large function (~15 lines). Returns the number of wrapped lines.

// FUN_1138_1f09 @ 1138:1f09 — TextEngine: get line text
//   Large function (~35 lines). Returns the text of a specific wrapped line.

// FUN_1138_25e6 @ 1138:25e6 — TextEngine: get line height
//   Returns the height of a text line in pixels.

// FUN_1138_260d @ 1138:260d — TextEngine: get total height
//   Returns the total height of all wrapped lines.


// ========================================================================
// SEGMENT 1140: Drawing Utilities (4 functions)
//
// Low-level drawing utility functions used by the text and scene
// rendering subsystems.
// ========================================================================

// FUN_1140_0348 @ 1140:0348 — Drawing: fill rectangle
//   Large function (~25 lines). Fills a rectangle with a solid color.

// FUN_1140_086d @ 1140:086d — Drawing: draw border
//   Large function (~25 lines). Draws a border around a rectangle.

// FUN_1140_0ab5 @ 1140:0ab5 — Drawing: draw text background
//   Large function (~25 lines). Draws a colored background behind text.

// FUN_1140_0dc4 @ 1140:0dc4 — Drawing: invert rectangle
//   Large function (~25 lines). Inverts the colors in a rectangular area.


// ========================================================================
// SEGMENT 11c8: Win16 API Import Thunks (35 functions)
//
// Win16 API import thunks — small wrapper functions that jump to the
// actual Windows API implementations. These are generated by the
// NE loader for imported functions from USER.EXE, GDI.EXE, and
// KERNEL.EXE. Each thunk is a simple far jump through the import
// address table.
//
// These are NOT decompiled functions — they are linker-generated
// trampolines. Listed here for completeness.
// ========================================================================

// FUN_11c8_0000 — Thunk: KERNEL.GlobalAlloc
// FUN_11c8_0010 — Thunk: KERNEL.GlobalFree
// FUN_11c8_0020 — Thunk: KERNEL.GlobalLock
// FUN_11c8_0030 — Thunk: KERNEL.GlobalUnlock
// FUN_11c8_0040 — Thunk: KERNEL.GlobalHandle
// FUN_11c8_0050 — Thunk: KERNEL.GlobalReAlloc
// FUN_11c8_0060 — Thunk: KERNEL.GlobalSize
// FUN_11c8_0070 — Thunk: KERNEL.GetCurrentTask
// FUN_11c8_0080 — Thunk: KERNEL.GetModuleHandle
// FUN_11c8_0090 — Thunk: KERNEL.GetProcAddress
// FUN_11c8_00a0 — Thunk: KERNEL.LoadLibrary
// FUN_11c8_00b0 — Thunk: KERNEL.FreeLibrary
// FUN_11c8_00c0 — Thunk: USER.GetFocus
// FUN_11c8_00d0 — Thunk: USER.SetFocus
// FUN_11c8_00e0 — Thunk: USER.GetActiveWindow
// FUN_11c8_00f0 — Thunk: USER.SetActiveWindow
// FUN_11c8_0100 — Thunk: USER.MessageBox
// FUN_11c8_0110 — Thunk: USER.GetWindowText
// FUN_11c8_0120 — Thunk: USER.SetWindowText
// FUN_11c8_0130 — Thunk: USER.GetDlgItemText
// FUN_11c8_0140 — Thunk: USER.SetDlgItemText
// FUN_11c8_0150 — Thunk: USER.EnableWindow
// FUN_11c8_0160 — Thunk: USER.ShowWindow
// FUN_11c8_0170 — Thunk: USER.IsWindowVisible
// FUN_11c8_0180 — Thunk: USER.GetDC
// FUN_11c8_0190 — Thunk: USER.ReleaseDC
// FUN_11c8_01a0 — Thunk: USER.BeginPaint
// FUN_11c8_01b0 — Thunk: USER.EndPaint
// FUN_11c8_01c0 — Thunk: GDI.CreateSolidBrush
// FUN_11c8_01d0 — Thunk: GDI.SelectObject
// FUN_11c8_01e0 — Thunk: GDI.DeleteObject
// FUN_11c8_01f0 — Thunk: GDI.Rectangle
// FUN_11c8_0200 — Thunk: GDI.SetBkColor
// FUN_11c8_0210 — Thunk: GDI.SetTextColor
// FUN_11c8_0220 — Thunk: GDI.TextOut
