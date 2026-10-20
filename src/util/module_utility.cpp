/*
 * MAIN16.DLL — Module Initialization, Utility Functions, and Win16 API
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Wave-64 naming pass (2026-10-19). Evidence lines follow BCPP-STYLE.md:
 * `// <NewName> @ <seg>:<off> (FUN_<seg>_<off>)` — the FUN_ id is the
 * permanent crosswalk. Names come from w64-rename-map.json (port names,
 * CamelCase), PROGRESS.md decoded laws, and the bodies in
 * decomp/main16_raw.c. Fresh body-derived names are marked
 * [NAMED 2026-10-19; body at main16_raw.c:<line>].
 *
 * GROUND TRUTH (wave-64 body audit): segment 1000 is the statically
 * linked Borland C++ 4.x RTL + DLL startup band. The census role labels
 * that predate this pass (dialogs, menus, combo boxes, resources, trees,
 * "expression engine") describe functions that DO NOT EXIST here; they
 * are preserved verbatim below each evidence line as census history, but
 * the RTL/body-derived name in the evidence line is authoritative
 * (BCPP-STYLE.md law 4). Segments 1008/1010/1018+ are MAIN16's own
 * engine-api relay band and app objects; per-entry notes record the
 * decoded api slot or ledger law where one exists.
 *
 * NOTE: the real Windows Exit Procedure is `WEP @ 1000:00d1`
 * (main16_raw.c:151) — it is NOT the FUN_1000_00c5 / FUN_1000_00c6 / FUN_1000_00c7 trio below.
 * It calls FUN_1008_1dd1 then FUN_1000_499a, and references
 * "In the full version of Hollywood..." data. Not listed as its own
 * census row (pre-existing gap, flagged in the wave-64 report).
 *
 * Raw Ghidra output: decomp/main16_raw.c (MAIN16.DLL),
 *                    decomp/hh16_raw.c (HH16.EXE)
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 1000: Borland RTL + DLL Startup (150 functions)
//
// The largest segment. Contains the c0 startup init/exit table walkers,
// the DOS exit path, the KERNEL GetProcAddress linkage stubs, the
// far-string/memory primitives, the __vprinter/printf engine, the stdio
// FILE band (fflush/putc/fwrite/open/write), the conversion engines
// (__realfmt, __longtoa, __scan_real, __scanbynum, ldiv), the
// GlobalAlloc-backed far heap (malloc/realloc/free + new-handler), the
// error/signal/abort machinery, and the DOS time/localtime/tzset band.
// A small entry-table cluster (0x1052-0x14db) is MAIN16's own KERNEL
// dynamic-linkage + growable entry table, not RTL.
//
// Census labels below the evidence lines are PRE-DECODE guesses kept for
// history; most are wrong (see banner note above).
// ========================================================================

// ---- Entry and Initialization ----

// Borland RTL — exit-table walk thunk @ 1000:00b3 (FUN_1000_00b3)
//   [NAMED 2026-10-19; body at main16_raw.c:105] tail-calls the
//   exit-table walker FUN_1000_015b.

//   census: FUN_1000_00b3 @ 1000:00b3 — DLL shutdown (part 1)
//   Calls FUN_1000_015b to clean up global state during DLL unload.

// Borland RTL — return thunk (no-op, exit path 1) @ 1000:00c5 (FUN_1000_00c5)
//   [NAMED 2026-10-19; body at main16_raw.c:117] immediate far return.

//   census: FUN_1000_00c5 @ 1000:00c5 — DLL shutdown (part 2)

// Borland RTL — return thunk (no-op, exit path 2) @ 1000:00c6 (FUN_1000_00c6)
//   [NAMED 2026-10-19; body at main16_raw.c:128] immediate far return.

//   census: FUN_1000_00c6 @ 1000:00c6 — DLL shutdown (part 3)

// Borland RTL — DOS int 21h exit (AH=4Ch) @ 1000:00c7 (FUN_1000_00c7)
//   [NAMED 2026-10-19; body at main16_raw.c:139] swi 0x21; the census
//   "WEP" label was wrong (see WEP @ 1000:00d1 in the file header).

//   census: FUN_1000_00c7 @ 1000:00c7 — WEP (Windows Exit Procedure)
//   Standard Win16 DLL termination callback. Calls FUN_1008_1dd1
//   for cleanup, then FUN_1000_499a for final state reset.

// DgroupAnchorGet @ 1000:0113 (FUN_1000_0113)
//   [NAMED 2026-10-19; body at main16_raw.c:179] returns a far pointer
//   into the DGROUP message/anchor area at 11c0:11c0 (inside the
//   "Click on the Theater button..." constant region). The census
//   "module path" label was wrong. Port name register_0000.

//   census: FUN_1000_0113 @ 1000:0113 — Get current module path
//   Returns the path string for the current DLL module.

// Borland RTL — init-table walker (ascending priority) @ 1000:0117 (FUN_1000_0117)
//   [NAMED 2026-10-19; body at main16_raw.c:190] walks 6-byte init
//   entries (SI..DI), runs lowest priority byte first, marks -1 when
//   done. Same shape as the HH16.EXE 1000:011e law (PROGRESS row
//   "init-table walk, all targets Borland CRT").

//   census: FUN_1000_0117 @ 1000:0117 — Initialize global state
//   Large function (~35 lines). Sets up module-level globals,
//   registers the DLL with the host application.

// Borland RTL — exit-table walker (descending priority) @ 1000:015b (FUN_1000_015b)
//   [NAMED 2026-10-19; body at main16_raw.c:230] same 6-byte walk but
//   highest priority first (LIFO teardown).

//   census: FUN_1000_015b @ 1000:015b — Cleanup global state
//   Large function (~40 lines). Tears down module-level globals.

// ---- Float / conversion band ----

// Borland RTL — x87 store range check @ 1000:019c (FUN_1000_019c)
//   [NAMED 2026-10-19; body at main16_raw.c:270] exponent-range check
//   for float/double stores; sets errno DAT_11c0_0030 = 0x22 on
//   overflow. Called by the x87 store path 1000:0747.

//   census: FUN_1000_019c @ 1000:019c — Display modal dialog
//   Shows a modal dialog from the DLL's dialog resource.

// Borland RTL — __realfmt trailing-zero trim (%g) @ 1000:0252 (FUN_1000_0252)
//   [NAMED 2026-10-19; body at main16_raw.c:303] strips trailing '0's
//   when (DL & 0x5f) == 'G' — the %g/%G trailing-zero suppression used
//   by __realfmt.

//   census: FUN_1000_0252 @ 1000:0252 — Close active dialog
//   Closes the currently active modal dialog.

// Borland RTL — __realfmt @ 1000:0276 (FUN_1000_0276)
//   Roles: __realfmt. Body main16_raw.c:327 — float-to-text formatting
//   for %f/%e/%g: digit assembly, 'E'+sign+exponent emission, special
//   cases (inf / "nan"), calls the decimal-digit backend 1000:07c6 and
//   the %g trim 1000:0252. Port name call_realfmt.

//   census: FUN_1000_0276 @ 1000:0276 — Large dialog dispatch
//   Very large function (~200 lines). Complex dialog procedure that
//   handles multiple dialog items, user input, and callback dispatch.

// Borland RTL — no-op stub (vtable filler) @ 1000:041f (FUN_1000_041f)
//   [NAMED 2026-10-19; body at main16_raw.c:527] empty near return.

//   census: FUN_1000_041f @ 1000:041f — No-op stub
//   Empty function. Used as placeholder in vtables.

// Borland RTL — __scan_real @ 1000:0424 (FUN_1000_0424)
//   Roles: __scan_real. Body main16_raw.c:538 — real-number scanner:
//   getchar/ungetc function pointers, +/-/INF/NAN literals, digit
//   accumulation, E/e exponent with 0x1344 (=4932) overflow clamp,
//   result class in *param_7 (0 invalid / 1 normal / 2 subnormal).
//   Port names call_getc/call_ungetc are its getc/ungetc params.

//   census: FUN_1000_0424 @ 1000:0424 — Complex callback dispatcher
//   Very large function (~180 lines). Dispatches callbacks to the
//   host application based on selector and parameters.

// Borland RTL — no-op stub (scan band) @ 1000:073f (FUN_1000_073f)
//   [NAMED 2026-10-19; body at main16_raw.c:724] empty near return.

//   census: FUN_1000_073f @ 1000:073f — Display two-line message
//   Shows a two-line message box via FUN_1000_019c.

// Borland RTL — x87 ST0 store w/ float/double conversion @ 1000:0747 (FUN_1000_0747)
//   Roles: fstp. Body main16_raw.c:735 — stores ST0 to memory with
//   type selector: float (range check via 1000:019c), double, or
//   10-byte long double. Port names x87_store/x87_drop.

//   census: FUN_1000_0747 @ 1000:0747 — Display error message
//   Shows an error dialog with message text from parameters.

// Borland RTL — longdouble→decimal digits (realfmt backend) @ 1000:07c6 (FUN_1000_07c6)
//   [NAMED 2026-10-19; body at main16_raw.c:762] clears the sign word
//   and dispatches through a conversion table; returns digit count
//   (0x7fff/0x7ffe for inf/nan) + digit string for __realfmt. Port
//   name from_f64.

//   census: FUN_1000_07c6 @ 1000:07c6 — Register dialog callback
//   Registers a callback function for dialog interaction.

// Borland RTL — binary byte→2-digit BCD helper @ 1000:09e4 (FUN_1000_09e4)
//   [NAMED 2026-10-19; body at main16_raw.c:781] divides DX by 100/10
//   and packs two BCD nibbles; used by the packed-BCD converter below.

//   census: FUN_1000_09e4 @ 1000:09e4 — Read dialog item value
//   Large function (~25 lines). Reads a value from a dialog control.

// Borland RTL — longdouble→packed BCD (overflow 0x99 fill) @ 1000:0a02 (FUN_1000_0a02)
//   Roles: frndint. Body main16_raw.c:805 — converts ST0 to 10-byte
//   packed BCD with the BCD helper 1000:09e4; overflow fills 0x99.
//   Port name ftol_chops_toward_zero.

//   census: FUN_1000_0a02 @ 1000:0a02 — Process dialog messages
//   Large function (~70 lines). Message loop for modal dialogs.
//   Handles button clicks and text input events.

// Borland RTL — scan_real exponent range adjust @ 1000:0b0c (FUN_1000_0b0c)
//   [NAMED 2026-10-19; body at main16_raw.c:879] tail-calls the clamp
//   with BP+1; reached from __scan_real's range-error path.

//   census: FUN_1000_0b0c @ 1000:0b0c — Dialog close handler
//   Delegates to FUN_1000_0c1c for dialog item cleanup.

// Borland RTL — subnormal exponent clamp @ 1000:0c1c (FUN_1000_0c1c)
//   [NAMED 2026-10-19; body at main16_raw.c:893] clamps |x| against
//   the 0x1345 (4933) long-double exponent bound and shifts.

//   census: FUN_1000_0c1c @ 1000:0c1c — Get dialog item index
//   Large function (~20 lines). Maps a dialog control ID to its
//   index in the dialog item array.

// Borland RTL — __ftol @ 1000:0ce7 (FUN_1000_0ce7)
//   Roles: ftol, fistp qword. Ledger wave-13: "x87 chop at 1000:0ce7"
//   (walk cadence N = trunc(dist/speed)). Body main16_raw.c:915.

//   census: FUN_1000_0ce7 @ 1000:0ce7 — Get module filename
//   Returns the filename portion of the DLL path.

// ---- Far memory / far strings ----

// Borland RTL — movmem (far forward copy) @ 1000:0d14 (FUN_1000_0d14)
//   [NAMED 2026-10-19; body at main16_raw.c:930] word-loop + odd-byte
//   tail forward copy (Borland movmem semantics; identical body to
//   the _fmemcpy at 1000:0e00). Roles: rep movsw.

//   census: FUN_1000_0d14 @ 1000:0d14 — Far memory copy
//   Large function (~30 lines). Copies data between far memory regions.
//   Used for passing data across segment boundaries.

// Borland RTL — fstrrchr @ 1000:0d88 (FUN_1000_0d88)
//   Roles: fstrrchr. Body main16_raw.c:963 — fstrlen+1, scan backward
//   for the char. Census "string concatenation" was wrong.

//   census: FUN_1000_0d88 @ 1000:0d88 — String concatenation helper
//   Concatenates two strings, checking for NULL via FUN_1000_0f52.

// Borland RTL — _fmemcpy @ 1000:0e00 (FUN_1000_0e00)
//   Roles: rep movsw. Port name memcpy_1000_0e00. Body main16_raw.c:990.

//   census: FUN_1000_0e00 @ 1000:0e00 — Far memory copy (with length)
//   Large function (~30 lines). Copies a specified number of bytes
//   between far memory regions.

// Borland RTL — _fmemset @ 1000:0e26 (FUN_1000_0e26)
//   [NAMED 2026-10-19; body at main16_raw.c:1023] far fill: odd-byte
//   lead, word loop, odd-byte tail.

//   census: FUN_1000_0e26 @ 1000:0e26 — Far memory fill
//   Large function (~30 lines). Fills a far memory region with a value.

// Borland RTL — setmem wrapper (args swapped vs fmemset) @ 1000:0e4e (FUN_1000_0e4e)
//   [NAMED 2026-10-19; body at main16_raw.c:1057] classic Borland
//   setmem(void*, int n, char v) parameter order over _fmemset.

//   census: FUN_1000_0e4e @ 1000:0e4e — Far memory set (wrapper)
//   Wrapper for FUN_1000_0e26 with reversed parameter order.

// Borland RTL — _fmemcmp @ 1000:0e74 (FUN_1000_0e74)
//   [NAMED 2026-10-19; body at main16_raw.c:1070] far compare with
//   backward walk when regions overlap.

//   census: FUN_1000_0e74 @ 1000:0e74 — Far memory compare
//   Large function (~55 lines). Compares two far memory regions.

// Borland RTL — fmemcmp wrapper (args reordered) @ 1000:0ecd (FUN_1000_0ecd)
//   [NAMED 2026-10-19; body at main16_raw.c:1127].

//   census: FUN_1000_0ecd @ 1000:0ecd — Far memory compare (wrapper)
//   Wrapper for FUN_1000_0e74 with reordered parameters.

// Borland RTL — fstrcmp @ 1000:0ef4 (FUN_1000_0ef4)
//   Roles: fstrcmp. Body main16_raw.c:1141.

//   census: FUN_1000_0ef4 @ 1000:0ef4 — String compare (case-sensitive)
//   Large function (~40 lines). Compares two far strings character by character.

// Borland RTL — fstrcpy @ 1000:0f26 (FUN_1000_0f26)
//   Roles: fstrcpy. Body main16_raw.c:1181 (census "find substring" was
//   wrong). Port band uses it as the workhorse copy (e.g. 1000:5d1c).

//   census: FUN_1000_0f26 @ 1000:0f26 — String search (find substring)
//   Large function (~35 lines). Searches for param_2 within param_1.

// Borland RTL — fstrlen @ 1000:0f52 (FUN_1000_0f52)
//   Roles: fstrlen. Body main16_raw.c:1217 (NULL far → 0). Port name
//   strlen_0f52.

//   census: FUN_1000_0f52 @ 1000:0f52 — String length
//   Returns the length of a far string (like strlen for far pointers).

// Borland RTL — fstrncmp @ 1000:0f76 (FUN_1000_0f76)
//   Roles: fstrncmp. Body main16_raw.c:1247. Port name strncmp_0f76.

//   census: FUN_1000_0f76 @ 1000:0f76 — String compare (max N chars)
//   Large function (~40 lines). Compares up to param_3 characters
//   of two far strings (like strncmp).

// Borland RTL — fstrncpy @ 1000:0fb0 (FUN_1000_0fb0)
//   Roles: fstrncpy. Body main16_raw.c:1290 (zero-fills the remainder).

//   census: FUN_1000_0fb0 @ 1000:0fb0 — String copy (max N chars)
//   Large function (~40 lines). Copies up to param_3 characters
//   from param_2 to param_1 (like strncpy).

// ---- KERNEL linkage + MAIN16 entry table (app code, not RTL) ----

// KernelGlobalApiResolve @ 1000:1052 (FUN_1000_1052)
//   [NAMED 2026-10-19; body at main16_raw.c:1333] GetModuleHandle("K"),
//   GetProcAddress for GlobalAlloc/GlobalFree/GlobalLock/GlobalUnlock/
//   GlobalHandle into DAT_11c0_50a2..50b4; failure → fatal 1000:5030
//   ("Failure to find GlobalAlloc..."). Census "parse menu command" was
//   wrong. Port test name global_alloc refers to its callers.

//   census: FUN_1000_1052 @ 1000:1052 — Parse menu command
//   Large function (~60 lines). Parses a command string into tokens
//   for menu dispatch. Calls FUN_1000_5030 for string splitting.

// GlobalAllocThunk @ 1000:1117 (FUN_1000_1117)
//   [NAMED 2026-10-19; body at main16_raw.c:1397] lazy thunk: resolves
//   KERNEL linkage via 1000:1052 if needed, then tail-calls
//   *DAT_11c0_50a2 (GlobalAlloc).

//   census: FUN_1000_1117 @ 1000:1117 — Allocate and init object (decomp label)
//   Port test name malloc_free_roundtrip_over_consumer_heap.

// GlobalFreeThunk @ 1000:113c (FUN_1000_113c)
//   [NAMED 2026-10-19; body at main16_raw.c:1412] lazy thunk to
//   *DAT_11c0_50a6 (GlobalFree).

//   census: FUN_1000_113c @ 1000:113c — Dispatch menu command (variant 1)
//   Delegates to FUN_1000_1052 for processing.

// GlobalLockThunk @ 1000:115b (FUN_1000_115b)
//   [NAMED 2026-10-19; body at main16_raw.c:1427] lazy thunk to
//   *DAT_11c0_50aa (GlobalLock).

//   census: FUN_1000_115b @ 1000:115b — Dispatch menu command (variant 2)
//   Delegates to FUN_1000_1052 for processing.

// GlobalUnlockThunk @ 1000:117a (FUN_1000_117a)
//   [NAMED 2026-10-19; body at main16_raw.c:1442] lazy thunk to
//   *DAT_11c0_50ae (GlobalUnlock).

//   census: FUN_1000_117a @ 1000:117a — Dispatch menu command (variant 3)
//   Delegates to FUN_1000_1052 for processing.

// GlobalHandleThunk @ 1000:1199 (FUN_1000_1199)
//   [NAMED 2026-10-19; body at main16_raw.c:1457] lazy thunk to
//   *DAT_11c0_50b2 (GlobalHandle).

//   census: FUN_1000_1199 @ 1000:1199 — Dispatch menu command (variant 4)
//   Delegates to FUN_1000_1052 for processing.

// GlobalAllocLock @ 1000:11b8 (FUN_1000_11b8)
//   [NAMED 2026-10-19; body at main16_raw.c:1472] GlobalAllocThunk
//   (flags 0x42 = GMEM_MOVEABLE|GMEM_ZEROINIT) + GlobalLockThunk.
//   Roles: push 0x128 call-site size.

//   census: FUN_1000_11b8 @ 1000:11b8 — Allocate and init object
//   Allocates memory, calls FUN_1000_1117 and FUN_1000_115b.

// EntryTableGrow @ 1000:11d7 (FUN_1000_11d7)
//   [NAMED 2026-10-19; body at main16_raw.c:1487] GlobalAllocLock of
//   DAT_11c0_3f76 * 6 bytes — grows the 6-byte-strided entry table.

//   census: FUN_1000_11d7 @ 1000:11d7 — Allocate timer entry
//   Creates a timer entry using "Times" string and DAT_11c0_3f76.

// EntryTableSeedEntry @ 1000:120a (FUN_1000_120a)
//   [NAMED 2026-10-19; body at main16_raw.c:1502] allocates a 0x18-byte
//   entry via 1000:11b8 and stamps words 0x60/0x1b9 + two far pointers
//   into the DGROUP message area (11c0:11b0).

//   census: FUN_1000_120a @ 1000:120a — Allocate array (size 0x18)
//   Allocates an 0x18-byte array element via FUN_1000_11b8.

// EntryTableReleaseBlock @ 1000:124a (FUN_1000_124a)
//   [NAMED 2026-10-19; body at main16_raw.c:1521] GlobalHandle →
//   GlobalUnlock → GlobalFree chain for a table block.

//   census: FUN_1000_124a @ 1000:124a — Insert into sorted array
//   Finds the correct position and inserts via FUN_1000_1199/117a/113c.

// EntryTableInit @ 1000:127d (FUN_1000_127d)
//   [NAMED 2026-10-19; body at main16_raw.c:1542] allocates the 0x18
//   table header (magic 0xFEED at +0xb), stores SS into DAT_11c0_3f78,
//   seeds the fallback entry 1000:120a.

//   census: FUN_1000_127d @ 1000:127d — Build sorted array
//   Large function (~60 lines). Constructs a sorted array of objects
//   using FUN_1000_120a and FUN_1000_124a for insertion.

// EntryTableExpand @ 1000:1344 (FUN_1000_1344)
//   [NAMED 2026-10-19; body at main16_raw.c:1607] grows the table by
//   param_1 entries: EntryTableGrow, movmem old→new, release old block.

//   census: FUN_1000_1344 @ 1000:1344 — Reallocate array
//   Large function (~25 lines). Reallocates and copies array data.

// EntryTableFind @ 1000:13c1 (FUN_1000_13c1)
//   [NAMED 2026-10-19; body at main16_raw.c:1635] scans 6-byte entries
//   for key param_1 (0x800 flag and +0x16 == -0x113/0xFEED checks),
//   fills the first empty slot otherwise.

//   census: FUN_1000_13c1 @ 1000:13c1 — Binary search in array
//   Large function (~55 lines). Performs binary search using
//   FUN_1000_1344 for allocation and comparison.

// EntryTableGetOrCreate @ 1000:14db (FUN_1000_14db)
//   [NAMED 2026-10-19; body at main16_raw.c:1690] get-or-create keyed
//   entry: table init 1000:127d, find 1000:13c1, expand 1000:1344.
//   Port test name chain_head_obj refers to its callers.

//   census: FUN_1000_14db @ 1000:14db — Get current document
//   Large function (~50 lines). Returns the active document pointer
//   from the application's document stack.

// ---- stdio / DOS file band ----

// Borland RTL — __IOerror @ 1000:17a0 (FUN_1000_17a0)
//   [NAMED 2026-10-19; body at main16_raw.c:1742] maps a DOS error to
//   errno via the table at DGROUP:0x4468 (cap 0x57), stores the raw
//   code in DAT_11c0_4466. Census "get file handle" was wrong.

//   census: FUN_1000_17a0 @ 1000:17a0 — Get file handle
//   Returns the file handle at the specified index.

// Borland RTL — __IOerror passthrough @ 1000:17de (FUN_1000_17de)
//   [NAMED 2026-10-19; body at main16_raw.c:1765] returns param after
//   the __IOerror call.

//   census: FUN_1000_17de @ 1000:17de — Get file handle (wrapper)
//   Wrapper for FUN_1000_17a0.

// Borland RTL — DOS ioctl device-info check (isatty core) @ 1000:17f2 (FUN_1000_17f2)
//   [NAMED 2026-10-19; body at main16_raw.c:1777] int 21h, returns
//   DX & 0x80 (device bit). Port name dos_ioctl_devinfo.

//   census: FUN_1000_17f2 @ 1000:17f2 — Check file open
//   Returns whether a file handle is valid/open.

// Borland RTL — _close @ 1000:180a (FUN_1000_180a)
//   [NAMED 2026-10-19; body at main16_raw.c:1793] clears the handle
//   flag word bit 0x200 at DGROUP:0x43fe[fd], int 21h close, error →
//   __IOerror.

//   census: FUN_1000_180a @ 1000:180a — Close file
//   Large function (~20 lines). Closes a file by its handle index.

// Borland RTL — realfmt digit emit (outer) @ 1000:1d3a (FUN_1000_1d3a)
//   [NAMED 2026-10-19; body at main16_raw.c:1820] BCD-adjust digit
//   chain used by __vprinter's %f path (case 0x0e).

//   census: FUN_1000_1d3a @ 1000:1d3a — Evaluate expression (top level)
//   Calls FUN_1000_1d41 then FUN_1000_1d4a for expression evaluation.

// Borland RTL — realfmt digit emit (mid) @ 1000:1d41 (FUN_1000_1d41)
//   Port name bcd_add. Body main16_raw.c:1852.

//   census: FUN_1000_1d41 @ 1000:1d41 — Evaluate expression (inner)
//   Large function (~30 lines). Recursive expression evaluator.

// Borland RTL — realfmt digit emit (core) @ 1000:1d4a (FUN_1000_1d4a)
//   Port name bcd_add. Body main16_raw.c:1883.

//   census: FUN_1000_1d4a @ 1000:1d4a — Evaluate expression (core)
//   Large function (~30 lines). Core expression parsing and evaluation.

// Borland RTL — __vprinter entry thunk @ 1000:1d52 (FUN_1000_1d52)
//   [NAMED 2026-10-19; body at main16_raw.c:1914] tail-calls __vprinter
//   (format machinery in SI). Reached by sprintf below.

//   census: FUN_1000_1d52 @ 1000:1d52 — Evaluate expression with context
//   Delegates to FUN_1000_1db6 for actual evaluation.

// Borland RTL — vprinter strlen helper @ 1000:1d6c (FUN_1000_1d6c)
//   [NAMED 2026-10-19; body at main16_raw.c:1928] far strlen scan used
//   for width/precision padding inside __vprinter.

//   census: FUN_1000_1d6c @ 1000:1d6c — Push expression result
//   Large function (~20 lines). Pushes an expression result onto the stack.

// Borland RTL — vprinter putc (buffered) @ 1000:1d79 (FUN_1000_1d79)
//   [NAMED 2026-10-19; body at main16_raw.c:1953] stores one char,
//   flushes through the output function when the 0x50 buffer empties.

//   census: FUN_1000_1d79 @ 1000:1d79 — Pop expression operand
//   Large function (~25 lines). Pops an operand from the expression stack.

// Borland RTL — vprinter flush @ 1000:1d82 (FUN_1000_1d82)
//   [NAMED 2026-10-19; body at main16_raw.c:1985] flushes the pending
//   0x50-char block through the output function. Port name emit.

//   census: FUN_1000_1d82 @ 1000:1d82 — Push expression operand
//   Large function (~25 lines). Pushes an operand onto the expression stack.

// Borland RTL — __vprinter @ 1000:1db6 (FUN_1000_1db6)
//   Roles: __printf. Body main16_raw.c:2011 (426 lines): full format
//   engine — flags -+0 # space, width/precision, %d/i via __longtoa,
//   %u/%o/%x/%X, %e/%E via the __realfmt thunk, %f via the digit emit
//   chain, %c/%s/%n/%%; port names call_printf_flush/printf_long_and_
//   percent describe its edges. Census "execute expression script" was
//   wrong.

//   census: FUN_1000_1db6 @ 1000:1db6 — Execute expression script
//   Very large function (~430 lines). The main script execution engine.
//   Parses and executes bytecode-like instructions for the expression
//   evaluator. Handles arithmetic, comparison, function calls, and
//   variable access.

// Borland RTL — fflush @ 1000:2214 (FUN_1000_2214)
//   [NAMED 2026-10-19; body at main16_raw.c:2437] flushes a FILE's
//   write buffer through the __write path; NULL FILE → flush-all.
//   Census "tree find node by key" was wrong. Port name
//   open_stamps_openfd_and_defaults refers to its callers.

//   census: FUN_1000_2214 @ 1000:2214 — Tree: find node by key
//   Large function (~45 lines). Searches a tree structure for a node
//   matching the given key.

// Borland RTL — flushall @ 1000:22ee (FUN_1000_22ee)
//   [NAMED 2026-10-19; body at main16_raw.c:2484] walks the FILE table
//   (DAT_11c0_43fc entries at 11c0:4014), fflush each buffered stream.
//   Port test name pump_0106 refers to its callers.

//   census: FUN_1000_22ee @ 1000:22ee — Tree: iterate and process
//   Large function (~25 lines). Iterates over tree nodes, calling
//   FUN_1000_2214 for each.

// Borland RTL — flushall write-pending path @ 1000:2342 (FUN_1000_2342)
//   [NAMED 2026-10-19; body at main16_raw.c:2514] same FILE-table walk
//   restricted to streams with pending write data; reached from
//   fflush(NULL).

//   census: FUN_1000_2342 @ 1000:2342 — Tree: find and process
//   Large function (~40 lines). Finds a node and processes it.

// Borland RTL — file buffer newline count @ 1000:2420 (FUN_1000_2420)
//   [NAMED 2026-10-19; body at main16_raw.c:2558] pending-size plus
//   '\n' count over a FILE's buffer (text-mode position accounting).

//   census: FUN_1000_2420 @ 1000:2420 — Tree: count nodes
//   Large function (~45 lines). Counts nodes in the tree structure.

// Borland RTL — putc wrapper @ 1000:269c (FUN_1000_269c)
//   [NAMED 2026-10-19; body at main16_raw.c:2609] decrements the
//   buffered count and tail-calls the fputc core.

//   census: FUN_1000_269c @ 1000:269c — Tree: walk (wrapper)
//   Wrapper for FUN_1000_26c0.

// Borland RTL — fputc core @ 1000:26c0 (FUN_1000_26c0)
//   [NAMED 2026-10-19; body at main16_raw.c:2622] buffered char store,
//   flush on '\n'/'\r' or full buffer, unbuffered path via the DOS
//   write primitive (with device hook).

//   census: FUN_1000_26c0 @ 1000:26c0 — Tree: walk with callback
//   Large function (~65 lines). Walks the tree, calling callbacks
//   for each node. Handles insertion, deletion, and balancing.

// Borland RTL — fwrite @ 1000:286a (FUN_1000_286a)
//   Roles: fwrite. Body main16_raw.c:2688 — buffered/direct write
//   paths over the fputc core and __write.

//   census: FUN_1000_286a @ 1000:286a — Tree: bulk operation
//   Very large function (~90 lines). Performs bulk operations on
//   tree nodes with byte-level comparison.

// Borland RTL — sprintf @ 1000:2bdf (FUN_1000_2bdf)
//   Roles: sprintf. Body main16_raw.c:2787 — NULs the target, builds
//   the stack output stub, and calls the __vprinter entry thunk.
//   Port names fmt_1000_2bdf/format_2bdf.

//   census: FUN_1000_2bdf @ 1000:2bdf — Buffer: get size
//   Large function (~20 lines). Returns the size of a buffer.

// Borland RTL — string-stream getc (scanf) @ 1000:2c2c (FUN_1000_2c2c)
//   [NAMED 2026-10-19; body at main16_raw.c:2800] byte cursor read that
//   returns -1 at NUL — the input function for the scanf family.

//   census: FUN_1000_2c2c @ 1000:2c2c — Buffer: get size
//   Large function (~20 lines). Returns the size of a buffer.

// Borland RTL — string-stream ungetc (scanf) @ 1000:2c56 (FUN_1000_2c56)
//   [NAMED 2026-10-19; body at main16_raw.c:2824] decrements the byte
//   cursor (pushback for the scanner).

//   census: FUN_1000_2c56 @ 1000:2c56 — Buffer: resize
//   Large function (~10 lines). Resizes a buffer to the given size.

// Borland RTL — __write (LF→CRLF text translate) @ 1000:2cb4 (FUN_1000_2cb4)
//   Roles: _write. Body main16_raw.c:2836 — 128-byte staging buffer,
//   '\n' → "\r\n" translation, chunked writes through the DOS write
//   primitive; direct path when unbuffered.

//   census: FUN_1000_2cb4 @ 1000:2cb4 — File: read into buffer
//   Large function (~85 lines). Reads data from a file into a buffer,
//   handling partial reads and error conditions.

// Borland RTL — DOS open primitive @ 1000:2e62 (FUN_1000_2e62)
//   [NAMED 2026-10-19; body at main16_raw.c:2928] int 21h open; CF →
//   __IOerror. Port name int21.

//   census: FUN_1000_2e62 @ 1000:2e62 — File: open for read
//   Large function (~30 lines). Opens a file for reading.

// Borland RTL — DOS creat primitive @ 1000:2e86 (FUN_1000_2e86)
//   [NAMED 2026-10-19; body at main16_raw.c:2952] int 21h create;
//   clears the handle flag word on success.

//   census: FUN_1000_2e86 @ 1000:2e86 — File: open for write
//   Large function (~25 lines). Opens a file for writing.

// Borland RTL — DOS chmod primitive @ 1000:2ebe (FUN_1000_2ebe)
//   [NAMED 2026-10-19; body at main16_raw.c:2979] int 21h attribute
//   get/set used by the open core for O_CREAT paths.

//   census: FUN_1000_2ebe @ 1000:2ebe — File: write buffer
//   Writes buffer contents to a file.

// Borland RTL — DOS close primitive @ 1000:2edd (FUN_1000_2edd)
//   [NAMED 2026-10-19; body at main16_raw.c:2999] int 21h close.

//   census: FUN_1000_2edd @ 1000:2edd — File: close handle
//   Closes a file handle.

// Borland RTL — open @ 1000:2ef3 (FUN_1000_2ef3)
//   Roles: open. Body main16_raw.c:3014 — full open core: default
//   share flags from DAT_11c0_4462, O_CREAT attribute handling,
//   truncate/Exclusive logic, handle flag stamp (0x1000 buffer size,
//   text/binary bits), ioctl device check.

//   census: FUN_1000_2ef3 @ 1000:2ef3 — File: create with path
//   Large function (~60 lines). Creates a file with full path handling.

// Borland RTL — DOS open handle (flag stamp) @ 1000:3082 (FUN_1000_3082)
//   [NAMED 2026-10-19; body at main16_raw.c:3106] int 21h handle fetch
//   that stamps the access-mode bits into DGROUP:0x43fe[fd].

//   census: FUN_1000_3082 @ 1000:3082 — File: get size
//   Large function (~25 lines). Returns the size of an open file.

// Borland RTL — DOS write primitive (write hook) @ 1000:30f0 (FUN_1000_30f0)
//   Roles: _write. Body main16_raw.c:3131 — device-driver hook
//   DAT_11c0_4884, isatty check via 1000:17f2, int 21h write, sets the
//   0x1000 flag; error 5 → __IOerror.

//   census: FUN_1000_30f0 @ 1000:30f0 — File: read block
//   Large function (~35 lines). Reads a block of data from file.

// Borland RTL — dos_ioctl @ 1000:3178 (FUN_1000_3178)
//   Port name dos_ioctl. Body main16_raw.c:3170 — AL=0/6/7/8/9/0xa/0xe/
//   0xf dispatch, int 21h, DX for AL=0.

//   census: FUN_1000_3178 @ 1000:3178 — File: write block
//   Large function (~35 lines). Writes a block of data to file.

// Borland RTL — __toupper (chartable) @ 1000:3212 (FUN_1000_3212)
//   Roles: toupper. Body main16_raw.c:3211 — chartable at 0x48c5 bit 8
//   → subtract 0x20 (the ticket's "chartable lookup" family).

//   census: FUN_1000_3212 @ 1000:3212 — File: seek
//   Large function (~15 lines). Seeks to a position in a file.

// Borland RTL — 16x16→32 multiply helper @ 1000:326c (FUN_1000_326c)
//   [NAMED 2026-10-19; body at main16_raw.c:3231] returns AX*BX.

//   census: FUN_1000_326c @ 1000:326c — File: get position
//   Returns the current file position.

// Borland RTL — ldiv thunk (variant 1) @ 1000:3283 (FUN_1000_3283)
//   [NAMED 2026-10-19; body at main16_raw.c:3245] tail-calls the
//   divide engine.

//   census: FUN_1000_3283 @ 1000:3283 — File: flush (variant 1)
//   Delegates to FUN_1000_32a0 for file flush.

// Borland RTL — ldiv thunk (variant 2, stdcall) @ 1000:328d (FUN_1000_328d)
//   [NAMED 2026-10-19; body at main16_raw.c:3257] tail-calls the
//   divide engine.

//   census: FUN_1000_328d @ 1000:328d — File: flush (variant 2)
//   Delegates to FUN_1000_32a0 for file flush.

// Borland RTL — ldiv thunk (variant 3) @ 1000:3292 (FUN_1000_3292)
//   [NAMED 2026-10-19; body at main16_raw.c:3269] tail-calls the
//   divide engine.

//   census: FUN_1000_3292 @ 1000:3292 — File: flush (variant 3)
//   Delegates to FUN_1000_32a0 for file flush.

// Borland RTL — 32/32 divide-modulo engine @ 1000:32a0 (FUN_1000_32a0)
//   [NAMED 2026-10-19; body at main16_raw.c:3281] 32-bit restoring
//   divide, CX bit 0 = signed, CX bit 2 = negate, CX bit 1 = return
//   remainder (quotient/remainder select). Census "file flush
//   implementation" and port name atol_scanner_and_strtol_stream were
//   both wrong.

//   census: FUN_1000_32a0 @ 1000:32a0 — File: flush (implementation)
//   Large function (~70 lines). The actual file flush implementation.
//   Writes buffered data to disk.

// Borland RTL — long multiply (accumulating) @ 1000:3331 (FUN_1000_3331)
//   [NAMED 2026-10-19; body at main16_raw.c:3353] full AX*BX + CX*AX +
//   DX*BX long multiply. Port test name mul_1ad2 refers to its callers.

//   census: FUN_1000_3331 @ 1000:3331 — Get file system info
//   Large function (~20 lines). Returns file system information.

// Borland RTL — __longtoa @ 1000:3348 (FUN_1000_3348)
//   Roles: __longtoa, ltoa. Body main16_raw.c:3376 — radix 2..0x24,
//   sign, digit translate ('a'/'A' selector), NUL terminate. Port name
//   to_radix.

//   census: FUN_1000_3348 @ 1000:3348 — Format file path
//   Very large function (~65 lines). Formats a file path string,
//   handling drive letters, directories, and extensions.

// Borland RTL — _ltoa @ 1000:33c8 (FUN_1000_33c8)
//   Roles: ltoa. Body main16_raw.c:3442 — __longtoa(0x61 'a', signed=0,
//   radix 10). Census "build path wrapper" was wrong.

//   census: FUN_1000_33c8 @ 1000:33c8 — Build path (wrapper)
//   Wrapper for FUN_1000_3348 with default parameters.

// Borland RTL — scanner no-op helper @ 1000:33e8 (FUN_1000_33e8)
//   [NAMED 2026-10-19; body at main16_raw.c:3454] near no-op called
//   repeatedly from the __scanbynum scanner.

//   census: FUN_1000_33e8 @ 1000:33e8 — Get current directory
//   Returns the current working directory.

// Borland RTL — __scanbynum (scanner core) @ 1000:3417 (FUN_1000_3417)
//   Roles: __scanbynum. Body main16_raw.c:3465 (186 lines) — scanf
//   integer scanner: getc/ungetc function pointers, width limit,
//   +/-, base 0 auto-detect (0x/0 prefixes), 2..0x24 explicit bases,
//   overflow → 0x7fff class 2.

//   census: FUN_1000_3417 @ 1000:3417 — Parse file specification
//   Very large function (~180 lines). Parses a complex file specification
//   string into components (drive, path, name, extension).

// Borland RTL — atoi @ 1000:35be (FUN_1000_35be)
//   Roles hinted atol; body main16_raw.c:3651 shows a 16-bit result →
//   atoi. Skips chartable whitespace, +/-, wraps on overflow.

//   census: FUN_1000_35be @ 1000:35be — Extract filename from path
//   Large function (~45 lines). Extracts the filename component from
//   a full path string.

// Borland RTL — __realfmt dispatch thunk @ 1000:36d4 (thunk_FUN_1000_0276)
//   Jumps through DAT_11c0_4ea2 (patchable realfmt entry for the math
//   library). Body main16_raw.c:3701.

// Borland RTL — far-heap alloc kinds core @ 1000:3cc8 (FUN_1000_3cc8)
//   [NAMED 2026-10-19; body at main16_raw.c:3715] GlobalAlloc-backed
//   allocation with flag word (0x1 zero-fill, 0x10 header stamp,
//   0x40/0x80 growth, 0x200 heapptr restore), 16-entry kind dispatch
//   table at 11c0:3f48, mismatch → heap-corrupt abort 1000:48a6.
//   Port names fill_1000_3cc8/heap_fill_3cc8.

//   census: FUN_1000_3cc8 @ 1000:3cc8 — Allocate memory block
//   Large function (~100 lines). Allocates a memory block from the
//   global heap with the specified size and attributes.

// Borland RTL — farfree wrapper @ 1000:3f8a (FUN_1000_3f8a)
//   Port names far_free_3f8a/free_3f8a/far_free. Body main16_raw.c:3832
//   tail-calls the free core entry.

//   census: FUN_1000_3f8a @ 1000:3f8a — Free memory block
//   Large function (~10 lines). Frees a previously allocated memory block.

// Borland RTL — farfree wrapper (alt) @ 1000:3fa4 (FUN_1000_3fa4)
//   Port names free_1000_3fa4/far_free_3fa4. Body main16_raw.c:3844
//   chains through the other wrapper.

//   census: FUN_1000_3fa4 @ 1000:3fa4 — Lock memory block
//   Locks a global memory block and returns a pointer.

// Borland RTL — _set_new_handler @ 1000:3fbe (FUN_1000_3fbe)
//   [NAMED 2026-10-19; body at main16_raw.c:3856] swaps the
//   out-of-memory handler pair DAT_11c0_50b8/50ba, returns the old one.

//   census: FUN_1000_3fbe @ 1000:3fbe — Unlock memory block
//   Unlocks a previously locked global memory block.

// Borland RTL — new-handler block release @ 1000:4000 (FUN_1000_4000)
//   [NAMED 2026-10-19; body at main16_raw.c:3872] frees the previous
//   allocation via the free core entry before the handler retry.

//   census: FUN_1000_4000 @ 1000:4000 — Get memory block size
//   Returns the size of a global memory block.

// Borland RTL — malloc (new-handler retry loop) @ 1000:402a (FUN_1000_402a)
//   [NAMED 2026-10-19; body at main16_raw.c:3888] allocation entry with
//   the OOM-handler retry loop (release block, call handler). Port
//   names alloc_402a/alloc_1000_402a/far_alloc. Census "GlobalAlloc
//   wrapper" was imprecise: allocation is the RTL far heap.

//   census: FUN_1000_402a @ 1000:402a — Allocate global memory
//   Large function (~15 lines). Allocates memory via GlobalAlloc.

// Borland RTL — malloc wrapper @ 1000:4080 (FUN_1000_4080)
//   Port names alloc_4080/alloc_1000_4080. Body main16_raw.c:3912.

//   census: FUN_1000_4080 @ 1000:4080 — Allocate global memory (large)
//   Allocates a larger global memory block.

// Borland RTL — realloc (new-handler retry loop) @ 1000:4094 (FUN_1000_4094)
//   [NAMED 2026-10-19; body at main16_raw.c:3924] two-argument
//   (ptr, size) realloc through the flags entry with OOM retry.

//   census: FUN_1000_4094 @ 1000:4094 — Free global memory
//   Frees a global memory block allocated by FUN_1000_402a.

// Borland RTL — realloc wrapper @ 1000:40ea (FUN_1000_40ea)
//   [NAMED 2026-10-19; body at main16_raw.c:3950].

//   census: FUN_1000_40ea @ 1000:40ea — Reallocate global memory
//   Large function (~10 lines). Reallocates a global memory block.

// Borland RTL — __stkchk @ 1000:4106 (FUN_1000_4106)
//   Roles: __stkchk. Body main16_raw.c:3962 — probes SP against the
//   stack limit and aborts via 1000:5030 with
//   "Runtime Error: Stack Overflow". Referenced by every app-band
//   prologue (lcall FUN_1000_4106) and by the api relay band.

//   census: FUN_1000_4106 @ 1000:4106 — Debug trace entry
//   Logs function entry for debugging purposes.

// Borland RTL — stack-low watermark get @ 1000:412e (FUN_1000_412e)
//   [NAMED 2026-10-19; body at main16_raw.c:3989] returns 0x50c0.

//   census: FUN_1000_412e @ 1000:412e — Get debug level
//   Returns the current debug trace level.

// Borland RTL — stack limit get (DX:AX) @ 1000:4138 (FUN_1000_4138)
//   [NAMED 2026-10-19; body at main16_raw.c:4000] passthrough after
//   the watermark fetch.

//   census: FUN_1000_4138 @ 1000:4138 — Set debug level
//   Sets the debug trace level.

// Borland RTL — heap alloc engine (block carve/grow) @ 1000:419d (FUN_1000_419d)
//   [NAMED 2026-10-19; body at main16_raw.c:4015 (119 lines)] rounds the
//   size (+7 & ~3), walks the free list at [DI], splits via the
//   free-block split helper, grows a new paragraph block
//   (GLOBALALLOC+GLOBALLOCK) with 0xff1/0x1000 size classes when no fit.
//   Census "assert + error dialog" was wrong.

//   census: FUN_1000_419d @ 1000:419d — Debug assert
//   Large function (~80 lines). Asserts a condition and displays
//   an error dialog if the assertion fails.

// Borland RTL — heap free-block split @ 1000:432f (FUN_1000_432f)
//   [NAMED 2026-10-19; body at main16_raw.c:4134] carves AX bytes off
//   the first free block that fits, relinking remainder/owner words.

//   census: FUN_1000_432f @ 1000:432f — String: tokenize
//   Large function (~45 lines). Tokenizes a string by delimiters.

// Borland RTL — heap block size (msize) @ 1000:4397 (FUN_1000_4397)
//   [NAMED 2026-10-19; body at main16_raw.c:4182] returns *(ptr-4)-4,
//   falling back to the GlobalSize path.

//   census: FUN_1000_4397 @ 1000:4397 — String: to uppercase
//   Large function (~15 lines). Converts a string to uppercase.

// Borland RTL — heap free engine (coalesce) @ 1000:43ad (FUN_1000_43ad)
//   [NAMED 2026-10-19; body at main16_raw.c:4201] adjusts the owner
//   block count, merges into the free list, releases empty paragraph
//   blocks (GlobalUnlock/Free). Census "to lowercase" was wrong.

//   census: FUN_1000_43ad @ 1000:43ad — String: to lowercase
//   Large function (~60 lines). Converts a string to lowercase.

// Borland RTL — heap grow block (GlobalAlloc) @ 1000:446d (FUN_1000_446d)
//   [NAMED 2026-10-19; body at main16_raw.c:4266] GLOBALALLOC(2 or
//   size)+GLOBALLOCK for a fresh paragraph block.

//   census: FUN_1000_446d @ 1000:446d — String: trim whitespace
//   Removes leading and trailing whitespace from a string.

// Borland RTL — heap release block @ 1000:44a7 (FUN_1000_44a7)
//   [NAMED 2026-10-19; body at main16_raw.c:4292] GLOBALHANDLE →
//   GLOBALUNLOCK → GLOBALFREE.

//   census: FUN_1000_44a7 @ 1000:44a7 — String: find character
//   Finds the first occurrence of a character in a string.

// Borland RTL — heap block size (GlobalSize) @ 1000:44be (FUN_1000_44be)
//   [NAMED 2026-10-19; body at main16_raw.c:4310] GLOBALHANDLE →
//   GLOBALSIZE.

//   census: FUN_1000_44be @ 1000:44be — String: reverse find character
//   Finds the last occurrence of a character in a string.

// Borland RTL — farrealloc entry (2-arg) @ 1000:44d2 (FUN_1000_44d2)
//   [NAMED 2026-10-19; body at main16_raw.c:4328] forwards to the
//   flags core with DAT_11c0_003d.

//   census: FUN_1000_44d2 @ 1000:44d2 — String: compare (no case)
//   Case-insensitive string comparison.

// Borland RTL — malloc entry @ 1000:4552 (FUN_1000_4552)
//   Port names alloc_1000_4552/alloc_4552. Body main16_raw.c:4340
//   forwards to the flags core with size and default flags.

//   census: FUN_1000_4552 @ 1000:4552 — Allocate near memory
//   Allocates memory from the near heap.

// Borland RTL — farrealloc entry thunk @ 1000:456e (FUN_1000_456e)
//   Port name realloc_1000_456e. Body main16_raw.c:4352.

//   census: FUN_1000_456e @ 1000:456e — Reallocate near memory
//   Reallocates memory on the near heap.

// Borland RTL — farfree entry @ 1000:45b1 (FUN_1000_45b1)
//   Port name free_1000_45b1. Body main16_raw.c:4364.

//   census: FUN_1000_45b1 @ 1000:45b1 — Free near memory
//   Frees memory allocated from the near heap.

// Borland RTL — alloc core entry (flags) @ 1000:45ce (FUN_1000_45ce)
//   [NAMED 2026-10-19; body at main16_raw.c:4376] installs the caller
//   flags into DAT_11c0_003d, runs the heap alloc engine, restores.

//   census: FUN_1000_45ce @ 1000:45ce — Allocate far memory
//   Large function (~20 lines). Allocates memory from the far heap.

// Borland RTL — free core entry (flags) @ 1000:469a (FUN_1000_469a)
//   [NAMED 2026-10-19; body at main16_raw.c:4399].

//   census: FUN_1000_469a @ 1000:469a — Register window class
//   Large function (~20 lines). Registers a window class for the DLL.

// Borland RTL — farrealloc core (GlobalReAlloc path) @ 1000:46cc (FUN_1000_46cc)
//   [NAMED 2026-10-19; body at main16_raw.c:4418] GLOBALREALLOC for
//   moveable blocks, else alloc + movmem + free; NULL new → malloc,
//   NULL size → free.

//   census: FUN_1000_46cc @ 1000:46cc — Create window
//   Large function (~50 lines). Creates a window using a registered class.

// Borland RTL — hmemcpy @ 1000:47c9 (FUN_1000_47c9)
//   Port names far_copy_47c9/far_copy/memcpy_1000_47c9. Body
//   main16_raw.c:4472 — stdcall far copy, count in CX (the KERNEL
//   hmemcpy shape).

//   census: FUN_1000_47c9 @ 1000:47c9 — String copy (far)
//   Large function (~30 lines). Copies a string between far pointers.

// Borland RTL — block copy (stack-arg) @ 1000:47eb (FUN_1000_47eb)
//   [NAMED 2026-10-19; body at main16_raw.c:4510] shuffles AX/CX/DX
//   through the stack frame, then word copy + odd tail from [AX].
//   Port names block_push_1000_47eb/struct_push_47eb.

//   census: FUN_1000_47eb @ 1000:47eb — String concatenate (far)
//   Large function (~40 lines). Concatenates two far strings.

// Borland RTL — _fmemcpy (CX count) @ 1000:480c (FUN_1000_480c)
//   [NAMED 2026-10-19; body at main16_raw.c:4557] cdecl far copy with
//   count in CX (model-generic memcpy). Census "string length" wrong.

//   census: FUN_1000_480c @ 1000:480c — String length (far)
//   Returns the length of a far string.

// Borland RTL — error print thunk @ 1000:4828 (FUN_1000_4828)
//   [NAMED 2026-10-19; body at main16_raw.c:4595] tail-calls the
//   runtime error printer. Port test name stderr_write.

//   census: FUN_1000_4828 @ 1000:4828 — String compare (far)
//   Compares two far strings.

// Borland RTL — heap-corrupt raise+abort @ 1000:48a6 (FUN_1000_48a6)
//   [NAMED 2026-10-19; body at main16_raw.c:4607] raise(0x16 = SIGABRT)
//   then the abort path; reached from the far-heap kind-dispatch
//   mismatch. Census "Get window text" was wrong.

//   census: FUN_1000_48a6 @ 1000:48a6 — Get window text
//   Retrieves the text content of a window/control.

// Borland RTL — no-op return @ 1000:48ea (FUN_1000_48ea)
//   [NAMED 2026-10-19; body at main16_raw.c:4620].

//   census: FUN_1000_48ea @ 1000:48ea — Get dialog item text
//   Retrieves text from a dialog control.

// Borland RTL — exit core (module teardown) @ 1000:48ef (FUN_1000_48ef)
//   [NAMED 2026-10-19; body at main16_raw.c:4631] GetModuleUsage guard,
//   atexit-table walk (DAT_11c0_4a6c/0x50c6), exit-table walk
//   (1000:00b3), final callbacks (DAT_11c0_4a72/4a76), DOS exit
//   (1000:00c7). Roles: call 0x2325. Port names walk_2325/call_atexit.

//   census: FUN_1000_48ef @ 1000:48ef — Set dialog item text
//   Large function (~40 lines). Sets the text of a dialog control.

// Borland RTL — exit without teardown (abort path) @ 1000:4985 (FUN_1000_4985)
//   [NAMED 2026-10-19; body at main16_raw.c:4673] 48ef(code, 0, 1) —
//   skips module teardown (used by abort with code 3).

//   census: FUN_1000_4985 @ 1000:4985 — Enable dialog item
//   Enables or disables a dialog control.

// Borland RTL — exit with teardown (WEP path) @ 1000:499a (FUN_1000_499a)
//   [NAMED 2026-10-19; body at main16_raw.c:4685] 48ef(0, 1, 0) — the
//   path the real WEP @ 1000:00d1 calls. Port test name WEP belongs to
//   1000:00d1, not this id.

//   census: FUN_1000_499a @ 1000:499a — Show dialog item
//   Shows or hides a dialog control.

// Borland RTL — abort ("Abnormal program termination") @ 1000:49b6 (FUN_1000_49b6)
//   [NAMED 2026-10-19; body at main16_raw.c:4697] prints the message
//   via the error printer, then exits with code 3.

//   census: FUN_1000_49b6 @ 1000:49b6 — Set dialog item focus
//   Sets the input focus to a dialog control.

// Borland RTL — getenv @ 1000:49d0 (FUN_1000_49d0)
//   Roles: getenv. Body main16_raw.c:4711 — walks the environment
//   block (DAT_11c0_4ac2), matches "NAME=", returns the value.
//   Port name bcd_converter_1_5_and_overflow_fill was misattributed.

//   census: FUN_1000_49d0 @ 1000:49d0 — Dialog message loop
//   Large function (~60 lines). Runs the dialog message loop,
//   dispatching messages to the dialog procedure.

// Borland RTL — signal index lookup @ 1000:4be6 (FUN_1000_4be6)
//   [NAMED 2026-10-19; body at main16_raw.c:4775] maps a signal number
//   to its slot in the 6-entry table at DAT_11c0_4ade. Port test name
//   wep_teardown_walk_and_release refers to its callers.

//   census: FUN_1000_4be6 @ 1000:4be6 — List box: add string
//   Large function (~15 lines). Adds a string to a list box control.

// Borland RTL — x87 exception print+abort @ 1000:4c64 (FUN_1000_4c64)
//   [NAMED 2026-10-19; body at main16_raw.c:4795] "Floating Point:"
//   message for 0x81..0x8c codes (Invalid/DeNormal/Divide by Zero/
//   Overflow/Underflow/Inexact/Unemulated/Stack Overflow/Stack
//   Underflow/Exception Raised), then fatal exit 3.

//   census: FUN_1000_4c64 @ 1000:4c64 — List box: get selection
//   Large function (~50 lines). Gets the currently selected item
//   from a list box control.

// Borland RTL — signal dispatch table walk @ 1000:4cee (FUN_1000_4cee)
//   Port name signal_lookup_table. Body main16_raw.c:4847 — 6-entry
//   table at DGROUP:0x4d55, handler call at +0xc; unknown signal →
//   "Abnormal Program Termination".

//   census: FUN_1000_4cee @ 1000:4cee — Combo box: add string
//   Large function (~25 lines). Adds a string to a combo box.

// Borland RTL — raise (signal dispatch) @ 1000:4d6d (FUN_1000_4d6d)
//   Roles: raise. Body main16_raw.c:4875 — slot lookup (1000:4be6),
//   SIG_IGN/SIG_DFL handling, one-shot handler reset + call, default →
//   the dispatch table walk (x87 → 1000:4c64). Port name
//   call_signal_handler.

//   census: FUN_1000_4d6d @ 1000:4d6d — Combo box: get selection
//   Large function (~40 lines). Gets the selected item from a combo box.

// Borland RTL — date-stamp sprintf (mm-dd-yy) @ 1000:4e48 (FUN_1000_4e48)
//   [NAMED 2026-10-19; body at main16_raw.c:4918] _dosdate + _dostime
//   → sprintf "%02d-%02d-%02d" into the 11c0:514a scratch buffer.

//   census: FUN_1000_4e48 @ 1000:4e48 — Combo box: find string
//   Large function (~25 lines). Finds a string in a combo box.

// Borland RTL — error log append @ 1000:4eaa (FUN_1000_4eaa)
//   [NAMED 2026-10-19; body at main16_raw.c:4946] opens the log path
//   (flags 0x4944/0x180), writes the date stamp + message + CRLF, closes.

//   census: FUN_1000_4eaa @ 1000:4eaa — Combo box: set selection
//   Large function (~25 lines). Sets the selected item in a combo box.

// Borland RTL — task window owner lookup @ 1000:4f60 (FUN_1000_4f60)
//   [NAMED 2026-10-19; body at main16_raw.c:4974] GetCurrentTask +
//   EnumTaskWindows → 0x1000/0x2000 MessageBox owner selection.

//   census: FUN_1000_4f60 @ 1000:4f60 — Combo box: delete item
//   Large function (~25 lines). Removes an item from a combo box.

// Borland RTL — runtime error message (MessageBox/log) @ 1000:4f97 (FUN_1000_4f97)
//   Port name rtl_error_print. Body main16_raw.c:5002 — strips the
//   program path ('\\' via fstrrchr), MessageBox with MB_ICONERROR and
//   the task-window owner, or appends to the error log when configured
//   (DAT_11c0_4c0a/4c0c).

//   census: FUN_1000_4f97 @ 1000:4f97 — Combo box: get count
//   Returns the number of items in a combo box.

// Borland RTL — fatal error print + exit @ 1000:5030 (FUN_1000_5030)
//   Roles: "No update was requested" / "Abnormal Program Termination"
//   literals nearby; port names cstr_2a66/rtl_fatal. Body
//   main16_raw.c:5038 — error printer + exit(param_3).

//   census: FUN_1000_5030 @ 1000:5030 — String: split by delimiter
//   Large function (~15 lines). Splits a string into parts.

// Borland RTL — exit no-op return @ 1000:5052 (FUN_1000_5052)
//   [NAMED 2026-10-19; body at main16_raw.c:5051] far no-op called at
//   the top of the exit core.

//   census: FUN_1000_5052 @ 1000:5052 — String: format integer
//   Formats an integer as a string.

// Borland RTL — return-zero stub @ 1000:5058 (FUN_1000_5058)
//   [NAMED 2026-10-19; body at main16_raw.c:5062] returns 0. Port
//   metadata marks it "entry".

//   census: FUN_1000_5058 @ 1000:5058 — String: parse integer
//   Parses a string as an integer.

// Borland RTL — _dosdate @ 1000:53ea (FUN_1000_53ea)
//   Port name dos_get_date. Body main16_raw.c:5073 — int 21h date into
//   the caller's CX/DX words.

//   census: FUN_1000_53ea @ 1000:53ea — Load string resource
//   Large function (~15 lines). Loads a string from the resource table.

// Borland RTL — _dostime @ 1000:5403 (FUN_1000_5403)
//   Port name dos_get_time. Body main16_raw.c:5092.

//   census: FUN_1000_5403 @ 1000:5403 — Load dialog resource
//   Large function (~15 lines). Loads a dialog template resource.

// Borland RTL — today (date+time fetch) @ 1000:5462 (FUN_1000_5462)
//   Port names today_0af2/date_fetch_5462. Body main16_raw.c:5111 —
//   _dosdate + _dostime + day conversion (1000:59ca).

//   census: FUN_1000_5462 @ 1000:5462 — Load bitmap resource
//   Large function (~25 lines). Loads a bitmap from resources.

// Borland RTL — localtime core @ 1000:54f0 (FUN_1000_54f0)
//   Roles: localtime. Body main16_raw.c:5137 — seconds→h:m:s via the
//   divide engine, days→year/month/day with the leap adjustment and
//   month table at DAT_11c0_4d3a, DST correction via 1000:5f1b;
//   returns the tm-style block at 11c0:517c.

//   census: FUN_1000_54f0 @ 1000:54f0 — Load icon resource
//   Large function (~80 lines). Loads an icon from resources.

// Borland RTL — gmtime (tz offset apply) @ 1000:573f (FUN_1000_573f)
//   [NAMED 2026-10-19; body at main16_raw.c:5221] tzset then localtime
//   of (time - tz offset DAT_11c0_4e8c/4e8e). Port test name
//   date_fetch_5462 refers to its callers.

//   census: FUN_1000_573f @ 1000:573f — Get resource size
//   Returns the size of a resource in bytes.

// Borland RTL — mktime @ 1000:57ca (FUN_1000_57ca)
//   Roles: mktime. Body main16_raw.c:5235 — validates year 70..138,
//   normalizes month/day (leap), accumulates with the long multiply,
//   applies the tz epoch offsets and DST subtraction; -1 on underflow.

//   census: FUN_1000_57ca @ 1000:57ca — Lock resource
//   Large function (~50 lines). Locks a resource in memory.

// Borland RTL — day-conversion wrapper @ 1000:59ca (FUN_1000_59ca)
//   [NAMED 2026-10-19; body at main16_raw.c:5287] tail-calls the
//   days-since-epoch conversion.

//   census: FUN_1000_59ca @ 1000:59ca — Free resource
//   Frees a previously loaded resource.

// Borland RTL — days-since-epoch conversion (leap) @ 1000:5a0e (FUN_1000_5a0e)
//   [NAMED 2026-10-19; body at main16_raw.c:5300] tzset, year-1970
//   day accumulation with the long multiply and leap fixups, weekday
//   base; DST check via 1000:5f1b.

//   census: FUN_1000_5a0e @ 1000:5a0e — Load cursor resource
//   Large function (~40 lines). Loads a cursor from resources.

// Borland RTL — tzset (TZ parse) @ 1000:5d1c (FUN_1000_5d1c)
//   Roles: tzset. Body main16_raw.c:5346 — getenv("TZ") (name via
//   1000:49d0), parses std/DST names + offset, defaults EST5EDT
//   (18000) when absent/short; stores into DAT_11c0_4e84..4e90.

//   census: FUN_1000_5d1c @ 1000:5d1c — Load menu resource
//   Large function (~110 lines). Loads a menu from resources.

// Borland RTL — DST rule check @ 1000:5f1b (FUN_1000_5f1b)
//   Port name dst_check_35c7. Body main16_raw.c:5412 — US DST window
//   from the month-boundary table at 0x4e6a (first/last Sunday rules,
//   April 2 a.m. law), leap-aware.

//   census: FUN_1000_5f1b @ 1000:5f1b — Load accelerator table
//   Large function (~60 lines). Loads keyboard accelerator table.


// ========================================================================
// SEGMENT 1008: Engine API relay band (27 functions)
//
// Wave-64 audit: these are MAIN16's own relays into the engine api
// table (DAT_11c0_4f0c/4f10 — the ~353-entry table decoded in
// PROGRESS row 1078:036d, e.g. +0x34 SetImage, +0x74 SetThingSync).
// Each small function stamps its record and calls ONE api slot; the
// census "Script: ..." labels below are pre-decode guesses. Ledger
// rows (w23/w24) pin 0ef8/100d/103c/1165.
// ========================================================================

// OpMoveApply @ 1008:01c9 (FUN_1008_01c9)
//   [NAMED 2026-10-19; body at main16_raw.c:5476] builds a
//   "%ld%ld%hd%hd" op record (0x1ec alloc via 1000:402a), calls api
//   4f10 +0x24a/+0x265/+0x270 and the mover 1008:059c. Census
//   "script dispatch (main)" was wrong.

//   census: FUN_1008_01c9 @ 1008:01c9 — Script dispatch (main)
//   Very large function (~280 lines). The main script command dispatcher.
//   Handles initialization, command parsing, and delegation.

// MaskCtor @ 1008:0284 (FUN_1008_0284)
//   Port name mask_ctor_1008_0284 (own address). Body main16_raw.c:5567
//   — record ctor allocating via 1000:402a with stack-check 1000:4106.

//   census: FUN_1008_0284 @ 1008:0284 — Script: process scene command
//   Large function (~75 lines). Processes scene-related script commands.

// ApiCallCtor @ 1008:03c3 (FUN_1008_03c3)
//   [NAMED 2026-10-19; body at main16_raw.c:5646] record ctor: char**
//   in, alloc via 1000:402a, stamps + returns the api-call object.

//   census: FUN_1008_03c3 @ 1008:03c3 — Script: process actor command
//   Large function (~40 lines). Processes actor-related commands.

// ApiDispatch @ 1008:0548 (FUN_1008_0548)
//   [NAMED 2026-10-19; body at main16_raw.c:5689] dispatches the record
//   to 1008:059c when param is -1, else 1008:0823 (port descriptor
//   dispatch_0548_minus_one_selects_059c_else_0823; its rust[0]
//   unlock_wrapper_1daa... belongs to 1008:1daa).

//   census: FUN_1008_0548 @ 1008:0548 — Script: get actor property
//   Returns a property value from the current actor.

// Mover059c @ 1008:059c (FUN_1008_059c)
//   Port name mover_059c. Body main16_raw.c:5715 (272 lines): the
//   "mover" record walker.

//   census: FUN_1008_059c @ 1008:059c — Script: set actor property
//   Large function (~270 lines). Sets a property on the current actor.

// Mover0823 @ 1008:0823 (FUN_1008_0823)
//   Port name mover_0823. Body main16_raw.c:5987 (240 lines): mover
//   variant.

//   census: FUN_1008_0823 @ 1008:0823 — Script: process dialog command
//   Very large function (~230 lines). Handles dialog box creation,
//   text display, and user interaction commands.

// Fn0a43 @ 1008:0a43 (FUN_1008_0a43)
//   Port placeholder name fn_0a43. [body at main16_raw.c:6227] api
//   4f0c +0x34 (SetImage) with fields
//   +4/+6/+8 (skip when -1) and optional +0x10/+0x12 via slot +0x20c.

//   census: FUN_1008_0a43 @ 1008:0a43 — Script: get system property
//   Large function (~30 lines). Returns a system-level property.

// Fn0ab9 @ 1008:0ab9 (FUN_1008_0ab9)
//   Port placeholder name fn_0ab9. [body at main16_raw.c:6259] SetImage
//   variant always passing 1 and
//   using slot +0x210 (the text-sprite branch of the 0a43 pair).

//   census: FUN_1008_0ab9 @ 1008:0ab9 — Script: set system property
//   Large function (~25 lines). Sets a system-level property.

// EngineReset @ 1008:0b88 (FUN_1008_0b88)
//   Port name engine_reset_1008_0b88 (own address). Body
//   main16_raw.c:6290 — api 4f10 +0x1c with record +a/+c.

//   census: FUN_1008_0b88 @ 1008:0b88 — Script: create scene object
//   Large function (~15 lines). Creates a new scene object.

// ListCtl @ 1008:0bde (FUN_1008_0bde)
//   Port names list_ctl_0bde/copy_1008_0bde. Body main16_raw.c:6309 —
//   api 4f10 +0x24, 12 forwarded args.

//   census: FUN_1008_0bde @ 1008:0bde — Script: destroy scene object
//   Large function (~15 lines). Destroys a scene object.

// Apply @ 1008:0d71 (FUN_1008_0d71)
//   Port names apply_1008_0d71/range_write_1008_0d71. Body
//   main16_raw.c:6332 — api 4f10 +0x38 (ledger w24: the "event gate"
//   slot used by the 1018 wrapper band).

//   census: FUN_1008_0d71 @ 1008:0d71 — Script: get scene property
//   Large function (~20 lines). Returns a scene property value.

// Renderer @ 1008:0dba (FUN_1008_0dba)
//   Port name renderer_1008_0dba. Body main16_raw.c:6355 — api
//   4f10 +0x3c.

//   census: FUN_1008_0dba @ 1008:0dba — Script: set scene property
//   Large function (~15 lines). Sets a scene property value.

// RectApply @ 1008:0e2f (FUN_1008_0e2f)
//   Port name rect_apply_1008_0e2f. Body main16_raw.c:6377 — api
//   4f10 +0x44.

//   census: FUN_1008_0e2f @ 1008:0e2f — Script: load resource
//   Large function (~15 lines). Loads a resource from disk.

// Api58Positions @ 1008:0ec1 (FUN_1008_0ec1)
//   Port name api_58_positions (api slot +0x58). Body
//   main16_raw.c:6399.

//   census: FUN_1008_0ec1 @ 1008:0ec1 — Script: free resource
//   Large function (~15 lines). Frees a loaded resource.

// SoundPlay @ 1008:0ef8 (FUN_1008_0ef8)
//   Port name sound_play; body main16_raw.c:6421 — api 4f10 +0x5c
//   forwarder. DISAGREEMENT: ledger w23 proves the target handler
//   (1020:0a75) sets thing+0x34 = -2 (the walk spread flag), "not a
//   sound" — port name kept for crosswalk per contract priority (b).

//   census: FUN_1008_0ef8 @ 1008:0ef8 — Script: play sound
//   Large function (~15 lines). Starts playing a sound effect.

// ApiSetThingSync @ 1008:100d (FUN_1008_100d)
//   Ledger w24 law: "api forwarder → 1020:0bf6 sets thing+0x32 = word
//   (SetThingSync, run-enable gate)" — and the api table row +0x74 is
//   SetThingSync (body main16_raw.c:6441 calls +0x74). The map's
//   forwarder_103c_uses_slot_0x78 was cross-attributed.

//   census: FUN_1008_100d @ 1008:100d — Script: stop sound
//   Large function (~15 lines). Stops a playing sound effect.

// ApiForwarder @ 1008:103c (FUN_1008_103c)
//   Port descriptor forwarder_103c_uses_slot_0x78; body
//   main16_raw.c:6461 — api 4f10 +0x78 with record +a/+c + word.
//   Ledger w24: pure getter *(u16*)*(far*)(thing+0x14) via 1020:1dec.

//   census: FUN_1008_103c @ 1008:103c — Script: set volume
//   Large function (~15 lines). Sets the audio volume level.

// ApiCall88 @ 1008:10f9 (FUN_1008_10f9)
//   [NAMED 2026-10-19; body at main16_raw.c:6481] unnamed api relay,
//   slot 4f10 +0x88, 4 args.

//   census: FUN_1008_10f9 @ 1008:10f9 — Script: get mouse position
//   Large function (~15 lines). Returns the mouse cursor position.

// ApiCall8C @ 1008:112f (FUN_1008_112f)
//   [NAMED 2026-10-19; body at main16_raw.c:6502] unnamed api relay,
//   slot 4f10 +0x8c, 4 args.

//   census: FUN_1008_112f @ 1008:112f — Script: set cursor shape
//   Large function (~15 lines). Changes the mouse cursor appearance.

// Find @ 1008:1165 (FUN_1008_1165)
//   Port names find_1008_1165/api_90_fetch. Body main16_raw.c:6523 —
//   api 4f10 +0x90 (ledger row 1078:036d: "+0x90 record fetch";
//   w24/w61: the per-instruction vtable runner uses it).

//   census: FUN_1008_1165 @ 1008:1165 — Script: set cursor position
//   Large function (~15 lines). Moves the mouse cursor.

// IterOpen @ 1008:119e (FUN_1008_119e)
//   Port names iter_open_119e/engine_cmd_1008_119e/engine_open_1008_119e.
//   Body main16_raw.c:6545 — api 4f10 +0x94.

//   census: FUN_1008_119e @ 1008:119e — Script: get key state
//   Large function (~15 lines). Returns the state of a keyboard key.

// FontSet @ 1008:11d5 (FUN_1008_11d5)
//   Port names font_set_1008_11d5/pos_write_1008_11d5. Body
//   main16_raw.c:6567 — api 4f10 +0x98.

//   census: FUN_1008_11d5 @ 1008:11d5 — Script: wait for input
//   Large function (~15 lines). Pauses script until user input.

// RefArrayBaseInit @ 1008:1509 (FUN_1008_1509)
//   Binary string: "Bad index for RefArrayBase" — the 0x18-byte
//   RefArrayBase record ctor/init (body main16_raw.c:6587). Port name
//   stream_init_1509.

//   census: FUN_1008_1509 @ 1008:1509 — Script: process text command
//   Large function (~30 lines). Handles text rendering commands.

// Ctor @ 1008:1ba7 (FUN_1008_1ba7)
//   Port names ctor_1008_1ba7/attach_1008_1ba7. Body main16_raw.c:6621
//   — 4-byte object alloc ("Out of memory" stamp + DGROUP anchor).

//   census: FUN_1008_1ba7 @ 1008:1ba7 — Script: timer management
//   Large function (~20 lines). Manages script timers.

// UnlockWrapper @ 1008:1daa (FUN_1008_1daa)
//   Body main16_raw.c:6645 — export-shaped stdcall: UNLOCKSEGMENT
//   (0x1000, 0xffff) when param != 0, returns 1 (the port descriptor
//   unlock_wrapper_1daa_gates_on_param_and_returns_one). Census
//   "_SCRIPTMAIN entry point" belongs to the UNMAIN16 DLL, not here.

//   census: FUN_1008_1daa @ 1008:1daa — _SCRIPTMAIN entry point
//   Large function (~15 lines). The main entry point called by
//   HH16.EXE. Registers the script dispatch table.

// StubReturnsOne @ 1008:1dd1 (FUN_1008_1dd1)
//   Port name stub_1dd1_returns_one (own address). Body
//   main16_raw.c:6662 — stdcall stub returning 1; called by the real
//   WEP @ 1000:00d1.

//   census: FUN_1008_1dd1 @ 1008:1dd1 — _SCRIPTMAIN cleanup
//   Large function (~40 lines). Cleanup called when the DLL is unloaded.


// ========================================================================
// SEGMENT 1010: Data Segment Stub (1 function)
// ========================================================================

// PopupWindowPulse @ 1010:0073 (FUN_1010_0073)
//   [NAMED 2026-10-19; body at main16_raw.c:6704] popup lifecycle tick:
//   api 4f0c +0x558(0xf1) when no window, else +0x5b0 teardown,
//   MESSAGEBOX, +0x5a8 window re-create (0x800/0xd8/0x40/0xea), window
//   handle cached in DAT_11c0_4f14. Census "data segment reference
//   (index 0x39)" was wrong.

//   census: FUN_1010_0073 @ 1010:0073 — Data segment reference
//   Returns a pointer to data in the auto data segment (index 0x39).
//   Used to access initialized data from the DLL's data segment.


// ========================================================================
// SEGMENT 1018: Menu/Pose/Narrator Wrapper Band (19 functions)
//
// Wave-64 audit: per-event relays and menu/pose/narrator helpers over
// the 10d0 pose-list family and the 1138 narrator band (ledger rows
// "1018 wrapper band", w24 capstones). Census "Engine API Wrappers"
// labels below are pre-decode guesses.
// ========================================================================

// Relay0ded @ 1018:0ded (FUN_1018_0ded)
//   Port name relay_0ded. Ledger w24: "pose/verb pop-up MENU builder
//   (player shell)" — calls 10d0 menu family (18b2/1968/1ae2/1c36) and
//   1008:0d71 event gate. Body main16_raw.c:6738 (114 lines).

//   census: FUN_1018_0ded @ 1018:0ded — Engine: render scene objects
//   Large function (~110 lines). Walks the scene object list and
//   renders each visible object to the screen.

// ArtIdSelect @ 1018:0edc (FUN_1018_0edc)
//   Port name art_id_select_0edc. Body main16_raw.c:6852 — art-id
//   selector used by the narrator/pose stage paths.

//   census: FUN_1018_0edc @ 1018:0edc — Engine: update display
//   Large function (~25 lines). Refreshes the display after rendering.

// Relay0f2b @ 1018:0f2b (FUN_1018_0f2b)
//   Port name relay_0f2b. Ledger w24 law: "per-actor enter/exit
//   maintenance (SetImage swaps, latches) — NOT the main loop" (port
//   token_enter_exit_0f2b); calls 1018:130d/1427/16b2/17bc/2857/28b9
//   and the 1008:0d71 gate. Body main16_raw.c:6881 (356 lines).

//   census: FUN_1018_0f2b @ 1018:0f2b — Engine: main game loop
//   Very large function (~310 lines). The main game loop. Handles
//   timer events, animation updates, input processing, and rendering.

// MenuSelect @ 1018:130d (FUN_1018_130d)
//   Port names menu_select_130d/fn_130d. Body main16_raw.c:7237 —
//   small relay into 10d0:1c99 (menu item select).

//   census: FUN_1018_130d @ 1018:130d — Engine: get window handle
//   Returns the main application window handle.

// PoseSlotRefresh @ 1018:1340 (FUN_1018_1340)
//   [NAMED 2026-10-19; body at main16_raw.c:7252] refreshes the four
//   pose slots (+0xa0 stride 4, flags +0xfa): narrator fetch
//   (1138:0cad), 1058:07a4, api +0x34 SetImage per slot, stores the
//   selected index at +0xfc. Census "get instance handle" was wrong.

//   census: FUN_1018_1340 @ 1018:1340 — Engine: get instance handle
//   Returns the application instance handle.

// Fn1427 @ 1018:1427 (FUN_1018_1427)
//   Port placeholder name fn_1427. [body at main16_raw.c:7303]
//   pose-menu item build chain: 1018:1340,
//   1058:0784/1176/11df, 10d0:12da. Census "register callback" was
//   wrong.

//   census: FUN_1018_1427 @ 1018:1427 — Engine: register callback
//   Large function (~90 lines). Registers a callback function with
//   the engine for event notification.

// Popup2Caption @ 1018:16b2 (FUN_1018_16b2)
//   Port name popup2_caption_16b2. Body main16_raw.c:7394 (102 lines)
//   — caption setter for the second popup (fstrlen + chartable +
//   farfree + api +0x34/+1108:1595).

//   census: FUN_1018_16b2 @ 1018:16b2 — Engine: unregister callback
//   Large function (~100 lines). Removes a previously registered callback.

// Popup1Caption @ 1018:17bc (FUN_1018_17bc)
//   Port name popup1_caption_17bc. Body main16_raw.c:7496 (98 lines) —
//   first popup's caption twin of 16b2.

//   census: FUN_1018_17bc @ 1018:17bc — Engine: post message
//   Large function (~90 lines). Posts a message to the engine's message queue.

// TokenShow @ 1018:1c8c (FUN_1018_1c8c)
//   Port name token_show_1c8c. Body main16_raw.c:7594 — small relay
//   into the 1cb1 stage apply.

//   census: FUN_1018_1c8c @ 1018:1c8c — Engine: get system metrics
//   Returns system metric values (screen size, color depth, etc.).

// NarratorStageApply @ 1018:1cb1 (FUN_1018_1cb1)
//   [NAMED 2026-10-19; body at main16_raw.c:7609] narrator-face stage
//   setup: stamps art 0x386 at +0x36 (ledger w24: Im08 narrator-face
//   chrome), narrator fetch 1138:0cad, art select 1018:0edc, api +0x34
//   SetImage for the face and the four pose slots, +0x36c clears, then
//   latches +0xfa = 1. Ledger w24 lists it as a 196a latch target.

//   census: FUN_1018_1cb1 @ 1018:1cb1 — Engine: get display info
//   Large function (~80 lines). Returns display device information.

// NarratorStageReset @ 1018:1eb6 (FUN_1018_1eb6)
//   [NAMED 2026-10-19; body at main16_raw.c:7690] the un-latch twin of
//   1cb1: narrator fetch + art select, SetImage family, text-variant
//   1008:0a43/0ab9 switch on DAT_11c0_4f4c+0x14, +0x36c clears, clears
//   the +0xfa latch.

//   census: FUN_1018_1eb6 @ 1018:1eb6 — Engine: create offscreen buffer
//   Large function (~60 lines). Creates an offscreen drawing buffer.

// SpeakStop @ 1018:2150 (FUN_1018_2150)
//   Port name speak_stop. Body main16_raw.c:7754 — speech stop relay
//   (10b8:0ec1, 1148:22ee, 1158:2a1c, 1170:18f9).

//   census: FUN_1018_2150 @ 1018:2150 — Engine: destroy offscreen buffer
//   Large function (~30 lines). Destroys an offscreen buffer.

// MatchPayload @ 1018:2259 (FUN_1018_2259)
//   Port name match_payload. Body main16_raw.c:7789 — payload matcher
//   over fstrcmp with the editor-record family (1148:24cb) and script
//   error raises (10e0:1963).

//   census: FUN_1018_2259 @ 1018:2259 — Engine: bit block transfer
//   Large function (~60 lines). Performs a BitBlt operation between buffers.

// PoseMenuSetup @ 1018:23d0 (FUN_1018_23d0)
//   Port name pose_menu_setup_23d0. Ledger law (row 1403 relabel):
//   "pose-list setup — NOT a text draw"; folds into the pose-list
//   family (10d0 18b2/1968/1ae2, 10e8 pair). Body main16_raw.c:7851.

//   census: FUN_1018_23d0 @ 1018:23d0 — Engine: draw text
//   Large function (~25 lines). Renders text to a drawing surface.

// AnimRecordRelay @ 1018:2502 (FUN_1018_2502)
//   [NAMED 2026-10-19; body at main16_raw.c:7879] relay into the
//   editor/animation record path: narrator fetch, 1148:2b64 (editor
//   recorder op 4), 1150:04ed, 1158:2a1c. Census "draw line" was wrong.

//   census: FUN_1018_2502 @ 1018:2502 — Engine: draw line
//   Large function (~25 lines). Draws a line on the drawing surface.

// SlotTextShow @ 1018:2790 (FUN_1018_2790)
//   Port name slot_text_show_2790. Body main16_raw.c:7909 — relay into
//   TokenShow (1018:1c8c) with slot text params.

//   census: FUN_1018_2790 @ 1018:2790 — Engine: fill rectangle
//   Fills a rectangle with a solid color.

// NarratorArtRelay @ 1018:27c0 (FUN_1018_27c0)
//   [NAMED 2026-10-19; body at main16_raw.c:7926] narrator art relay:
//   1008:0a43/0ab9 image variants, NarratorStageReset (1018:1eb6),
//   10d0:1a68, 1178:1d80. Census "set drawing color" was wrong.

//   census: FUN_1018_27c0 @ 1018:27c0 — Engine: set drawing color
//   Sets the current foreground drawing color.

// TokenExitArt @ 1018:2857 (FUN_1018_2857)
//   Port names token_exit_art_2857/fn_2857. Body main16_raw.c:7953 —
//   art select (1018:0edc) + narrator fetch on token exit.

//   census: FUN_1018_2857 @ 1018:2857 — Engine: set background color
//   Sets the current background drawing color.

// TokenEnterArt @ 1018:28b9 (FUN_1018_28b9)
//   Port names token_enter_art_28b9/fn_28b9. Body main16_raw.c:7982 —
//   enter twin of 2857.

//   census: FUN_1018_28b9 @ 1018:28b9 — Engine: set drawing mode
//   Sets the raster operation mode for drawing.


// ========================================================================
// SEGMENT 1058 / 1070 / 10b0 / 10c8 (app objects)
// ========================================================================

// ToggleDrop @ 1058:1b29 (FUN_1058_1b29)
//   Port names toggle_drop_1b29/toggle_drop_1058_1b29/drop_1058_1b29.
//   Body main16_raw.c:11651 — the popup drop/toggle the SceneRenderer
//   cleanup path (10e0:0951) delegates to.

//   census: FUN_1058_1b29 @ 1058:1b29 — SceneRenderer: cleanup character sprites
//   (census label from the 10e0 note; body is the popup drop/toggle.)

// MovieCtor @ 1070:10f6 (FUN_1070_10f6)
//   Port names movie_ctor_1070_10f6/op_list_ctor_10f6_shapes. Body
//   main16_raw.c:12374 — op-list/object ctor (1030:025c shape source).

//   census: FUN_1070_10f6 @ 1070:10f6 — Unknown: single utility function
//   Single function in this segment. Purpose unclear from decompilation.

// ErrorTableInit @ 10b0:16d5 (FUN_10b0_16d5)
//   [NAMED 2026-10-19; body at main16_raw.c:16484] stamps the error-id
//   → message-pointer table (+0xc..+0x7a: ids 0x69a, 0x34b, 0x872, ...
//   with DGROUP text pointers incl. "Uncaught exception when opening",
//   "The file is not a Hollywood", "Hollywood High has encountered",
//   "Header___hd__ld__ld"). Census "single utility function" was wrong.

//   census: FUN_10b0_16d5 @ 10b0:16d5 — Unknown: single utility function
//   Single function in this segment. Purpose unclear from decompilation.

// Parse @ 10c8:1ab7 (FUN_10c8_1ab7)
//   Port name parse_1ab7. Body main16_raw.c:17360 — relay into
//   1108:0fa8 / 11b0:0000 (file-parse band).

//   census: FUN_10c8_1ab7 @ 10c8:1ab7 — Unknown: single utility function
//   Single function in this segment. Purpose unclear from decompilation.


// ========================================================================
// SEGMENT 10e0: Script error reporters + display modes (6 functions)
// ========================================================================

// SpriteSlotsCleanup @ 10e0:0951 (FUN_10e0_0951)
//   Census role kept (d): cleans character sprite slots by mode
//   (mode==3 clears all), delegating to ToggleDrop (1058:1b29). Body
//   main16_raw.c:18114.

//   census: FUN_10e0_0951 @ 10e0:0951 — SceneRenderer: cleanup character sprites
//   Large function (~25 lines). Cleans up character sprite data based
//   on mode (param_3). If mode==3, cleans all sprite slots.
//   Delegates to FUN_1058_1b29 for actor cleanup.

// CharacterDisplayInit @ 10e0:0a51 (FUN_10e0_0a51)
//   Census role kept (d): sets up character display properties by
//   scene mode (1058:1a58/1a8e, 1118:0788 ShowControl, 1178:1d80).
//   Body main16_raw.c:18145.

//   census: FUN_10e0_0a51 @ 10e0:0a51 — SceneRenderer: initialize character display
//   Very large function (~90 lines). Sets up character display properties
//   based on the scene mode. Enables/disables sprite visibility based on
//   character type and state.

// Init @ 10e0:18d0 (FUN_10e0_18d0)
//   Port names init_10e0_18d0/init_18d0. Body main16_raw.c:18207 —
//   small record init (alloc via 1000:402a). Roles: push 4.

//   census: FUN_10e0_18d0 @ 10e0:18d0 — SceneRenderer: initialize base
//   Large function (~20 lines). Base initialization for scene rendering.

// SubDtor @ 10e0:191a (FUN_10e0_191a)
//   Port names sub_dtor_10e0_191a/sub_dtor_183e/destroy_191a. Body
//   main16_raw.c:18233 — sub-object dtor (farfree via 1000:3f8a).

//   census: FUN_10e0_191a @ 10e0:191a — SceneRenderer: error handler
//   Displays an error message for scene rendering failures.

// ShowMsg @ 10e0:1963 (FUN_10e0_1963)
//   Port name show_msg_1963. Roles: MSG_TABLE — the script error
//   reporter (message-table lookup + abort path) used across the
//   parser/vars bands (e.g. 1128:1821).

//   census: FUN_10e0_1963 @ 10e0:1963 — SceneRenderer: fatal error
//   Displays a fatal error and aborts scene rendering.

// Raise @ 10e0:1a6d (FUN_10e0_1a6d)
//   Port names raise_10e0_1a6d/fatal_1a6d (rust[0] index_10f8_1aab was
//   cross-attributed). Roles: "Unterminated string" — the script fatal
//   raise (offstage pose/mood, range checks via 1128:1821). Body
//   main16_raw.c:18276.

//   census: FUN_10e0_1a6d @ 10e0:1a6d — SceneRenderer: assertion failure
//   Large function (~30 lines). Reports an assertion failure with
//   file and message text.


// ========================================================================
// SEGMENT 1110: Cast property setters + playback state (6 functions)
//
// Wave-64 audit: census "Timer and Animation" labels were wrong —
// 0a91/0b3e set POSE/MOOD on cast members (their off-stage fatal
// strings pin the semantics).
// ========================================================================

// Import @ 1110:0280 (FUN_1110_0280)
//   Port names import_1110_0280/init_1110_0280. Body main16_raw.c:20504
//   — record import/init over the 1020/1058/1068 token family.

//   census: FUN_1110_0280 @ 1110:0280 — Timer: create animation timer
//   Large function (~75 lines). Creates a timer for animation frame
//   advancement with specified interval and callback.

// Orient @ 1110:09e4 (FUN_1110_09e4)
//   Port name orient_1110_09e4. Body main16_raw.c:20581 — cast-member
//   orientation set (1020:0b5b member find, fatal via 10e0:1a6d when
//   off-stage, 1088:00dd, 10b8:0ec1).

//   census: FUN_1110_09e4 @ 1110:09e4 — Timer: stop animation
//   Large function (~25 lines). Stops a running animation timer.

// PoseSet @ 1110:0a91 (FUN_1110_0a91)
//   [NAMED 2026-10-19; body at main16_raw.c:20610] binary string:
//   "Trying to set the pose of an off..." — member find (1020:0b5b),
//   off-stage fatal (10e0:1a6d), result record +6 = pose. Census
//   "pause animation" was wrong.

//   census: FUN_1110_0a91 @ 1110:0a91 — Timer: pause animation
//   Large function (~25 lines). Pauses a running animation.

// MoodSet @ 1110:0b3e (FUN_1110_0b3e)
//   [NAMED 2026-10-19; body at main16_raw.c:20639] binary string:
//   "Trying to set the mood of an off..." — the mood twin of PoseSet
//   (result record +8). Census "resume animation" was wrong.

//   census: FUN_1110_0b3e @ 1110:0b3e — Timer: resume animation
//   Large function (~25 lines). Resumes a paused animation.

// Onstage @ 1110:0beb (FUN_1110_0beb)
//   Port name onstage_1110_0beb. Body main16_raw.c:20668 — token/stage
//   assembly over the 1020/1058 family.

//   census: FUN_1110_0beb @ 1110:0beb — Timer: set frame rate
//   Large function (~50 lines). Sets the animation frame rate.

// Offstage @ 1110:0d1b (FUN_1110_0d1b)
//   Port name offstage_1110_0d1b. Body main16_raw.c:20718 — teardown
//   twin (1020:0aa1 RemoveAt, farfree).

//   census: FUN_1110_0d1b @ 1110:0d1b — Timer: get current frame
//   Returns the current animation frame number.


// ========================================================================
// SEGMENT 1118: Cast display accessors (4 functions)
// ========================================================================

// SpeechTextGet @ 1118:0279 (FUN_1118_0279)
//   Census role kept (d): returns the current speech text (1020:06cc
//   field fetch). Body main16_raw.c:20748.

//   census: FUN_1118_0279 @ 1118:0279 — CharacterProperty: get speech text
//   Large function (~25 lines). Returns the current speech text.

// AnimStateGet @ 1118:0638 (FUN_1118_0638)
//   Census role kept (d): returns the current animation state. Port
//   name show_control_0788 was cross-attributed to 1118:0788.

//   census: FUN_1118_0638 @ 1118:0638 — CharacterProperty: get animation state
//   Large function (~25 lines). Returns the current animation state.

// ScaledDraw @ 1118:0691 (FUN_1118_0691)
//   Port name scaled_draw_0691. Body main16_raw.c:20803 — scaled draw
//   relay.

//   census: FUN_1118_0691 @ 1118:0691 — CharacterProperty: set animation state
//   Large function (~25 lines). Sets the animation state.

// ShowControl @ 1118:0788 (FUN_1118_0788)
//   Port name show_control_0788 (own address). Body main16_raw.c:20835
//   — control show/hide via 1118:0638.

//   census: FUN_1118_0788 @ 1118:0788 — CharacterProperty: reset display
//   Large function (~25 lines). Resets a character's display properties.


// ========================================================================
// SEGMENT 1120: Script token objects (9 functions)
//
// Census ScriptToken roles kept (d) — consistent with the ledger rows
// that use 1472/152a as the staged→pin delta calculators (w24 row:
// "the stored Δ is staged→pin (FUN_1120_152a/1472 calculators)").
// ========================================================================

// TokenCtor @ 1120:0ac8 (FUN_1120_0ac8)
//   Census role (d): token ctor (1050/1058/10a0 subobjects). Body
//   main16_raw.c:20857. Port placeholder fun_1120_0ac8.

//   census: FUN_1120_0ac8 @ 1120:0ac8 — ScriptToken: constructor
//   Large function (~30 lines). Creates a new script token.

// TokenDtor @ 1120:0b79 (FUN_1120_0b79)
//   Census role (d): token dtor. Body main16_raw.c:20891.

//   census: FUN_1120_0b79 @ 1120:0b79 — ScriptToken: destructor
//   Large function (~25 lines). Destroys a script token.

// TokenEval @ 1120:0bec (FUN_1120_0bec)
//   Census role (d): evaluate token (10a0:049a). Body
//   main16_raw.c:20920.

//   census: FUN_1120_0bec @ 1120:0bec — ScriptToken: evaluate
//   Large function (~15 lines). Evaluates the token's value.

// TokenAssign @ 1120:0c34 (FUN_1120_0c34)
//   Census role (d): assign value (1050 assign band + ScaledDraw).
//   Body main16_raw.c:20939.

//   census: FUN_1120_0c34 @ 1120:0c34 — ScriptToken: assign value
//   Large function (~25 lines). Assigns a value to the token.

// SaveLen @ 1120:1472 (FUN_1120_1472)
//   Port name save_len_1120_1472. Ledger w24: the staged-length side of
//   the Δ calculators (store path). Body main16_raw.c:20966.

//   census: FUN_1120_1472 @ 1120:1472 — ScriptToken: get type
//   Returns the token's data type.

// DiscardLen @ 1120:152a (FUN_1120_152a)
//   Port name discard_len_1120_152a. Ledger w24: the discard side of
//   the Δ calculators. Body main16_raw.c:20988.

//   census: FUN_1120_152a @ 1120:152a — ScriptToken: set type
//   Large function (~15 lines). Sets the token's data type.

// TokenToString @ 1120:1814 (FUN_1120_1814)
//   Census role kept (d): converts the token value to a string
//   (10b8:0f0e). Body main16_raw.c:21010.

//   census: FUN_1120_1814 @ 1120:1814 — ScriptToken: convert to string
//   Large function (~30 lines). Converts the token value to a string.

// TokenParse @ 1120:1c81 (FUN_1120_1c81)
//   Census role kept (d): parses a string into the token (relays the
//   ctor). Body main16_raw.c:21045.

//   census: FUN_1120_1c81 @ 1120:1c81 — ScriptToken: convert from string
//   Large function (~10 lines). Parses a string value into the token.

// TokenCompare @ 1120:1ccc (FUN_1120_1ccc)
//   Census role kept (d): compares two token values (eval + assign
//   subops, 1050:1fa7). Body main16_raw.c:21062.

//   census: FUN_1120_1ccc @ 1120:1ccc — ScriptToken: compare values
//   Large function (~30 lines). Compares two token values.


// ========================================================================
// SEGMENT 1128: Script variable objects (12 functions)
//
// The a1128_* rust descriptors confirm the object model (namer class,
// exact-field getters, doubled-capacity array); several rust[0] names
// were cross-attributed (they describe a sibling id) and fall through
// to census roles / body evidence.
// ========================================================================

// ScriptCtor @ 1128:0772 (FUN_1128_0772)
//   Port name script_ctor_1128_0772. Body main16_raw.c:21097 — script
//   object ctor (402a + 1020:095b + 10e0:18d0 + var family).

//   census: FUN_1128_0772 @ 1128:0772 — Variable: create scope
//   Large function (~55 lines). Creates a new variable scope.

// ListHead @ 1128:0914 (FUN_1128_0914)
//   Port name list_head_1128_0914. Body main16_raw.c:21154 — small
//   list-head writer (10b8:0ec1 stamp).

//   census: FUN_1128_0914 @ 1128:0914 — Variable: destroy scope
//   Large function (~10 lines). Destroys a variable scope.

// VarLookup @ 1128:094c (FUN_1128_094c)
//   Census role kept (d): find variable by name (rust[0] described
//   1128:0da1). Body main16_raw.c:21169 — 14-line accessor.

//   census: FUN_1128_094c @ 1128:094c — Variable: lookup by name
//   Large function (~10 lines). Finds a variable by name in the scope.

// VarElemCtor @ 1128:0da1 (FUN_1128_0da1)
//   [NAMED 2026-10-19; body at main16_raw.c:21183] variable element
//   ctor: 1000:402a alloc + namer-class stamp (1020:06cc) — the rust
//   descriptor a1128_0da1_stamps_namer_class_and_tallies belongs here.

//   census: FUN_1128_0da1 @ 1128:0da1 — Variable: get value
//   Large function (~25 lines). Returns a variable's current value.

// VarElemBuild @ 1128:120c (FUN_1128_120c)
//   [NAMED 2026-10-19; body at main16_raw.c:21210] builds the element
//   with subobjects (1030:0ca8 + 10d8:02e2 + 1128:170e capacity
//   array), per the rust descriptor a1128_120c_builds_elem_with_
//   subobjects.

//   census: FUN_1128_120c @ 1128:120c — Variable: set value
//   Large function (~25 lines). Sets a variable's value.

// VarNameGet @ 1128:1552 (FUN_1128_1552)
//   Census role kept (d): returns the variable's name string
//   (10b8:0727 fetch). Body main16_raw.c:21239.

//   census: FUN_1128_1552 @ 1128:1552 — Variable: get name
//   Large function (~30 lines). Returns a variable's name string.

// ListItem @ 1128:1586 (FUN_1128_1586)
//   Port name list_item_1128_1586 (own address). Census role (d):
//   returns the variable's data type (exact-field getter family).

//   census: FUN_1128_1586 @ 1128:1586 — Variable: get type
//   Returns a variable's data type.

// VarTypeSet @ 1128:15be (FUN_1128_15be)
//   Census role kept (d): sets the variable's data type (rust[0]
//   described 1128:0da1). Body main16_raw.c:21295.

//   census: FUN_1128_15be @ 1128:15be — Variable: set type
//   Large function (~10 lines). Sets a variable's data type.

// ListCount @ 1128:15dc (FUN_1128_15dc)
//   Port name list_count_1128_15dc (own address). Census role (d):
//   scope nesting depth getter. Body main16_raw.c:21309.

//   census: FUN_1128_15dc @ 1128:15dc — Variable: get scope depth
//   Returns the variable's scope nesting depth.

// ListWord @ 1128:15f8 (FUN_1128_15f8)
//   Port name list_word_1128_15f8 (own address). Census role (d):
//   enumerates variables (relays 1128:1821). Body main16_raw.c:21323.

//   census: FUN_1128_15f8 @ 1128:15f8 — Variable: enumerate
//   Large function (~15 lines). Enumerates all variables in a scope.

// ListCapacityGrow @ 1128:170e (FUN_1128_170e)
//   [NAMED 2026-10-19; body at main16_raw.c:21340] mallocs the doubled
//   capacity array (402a/4080 + 1078:0059) per the rust descriptor
//   a1128_170e_mallocs_doubled_capacity.

//   census: FUN_1128_170e @ 1128:170e — Variable: count in scope
//   Large function (~65 lines). Returns the count of variables in a scope.

// ListBoundsCheck @ 1128:1821 (FUN_1128_1821)
//   [NAMED 2026-10-19; body at main16_raw.c:21411] bounds-checked
//   accessor that raises the script fatal (10e0:1a6d) on violation.
//   Census "clear scope" was wrong.

//   census: FUN_1128_1821 @ 1128:1821 — Variable: clear scope
//   Large function (~15 lines). Removes all variables from a scope.


// ========================================================================
// SEGMENT 1130: Expression objects (3 functions)
// ========================================================================

// ApiRegister @ 1130:025c (FUN_1130_025c)
//   Port name api_0x2bc_register_025c — registers against api slot
//   0x2bc. Body main16_raw.c:21431.

//   census: FUN_1130_025c @ 1130:025c — Expression: evaluate
//   Large function (~20 lines). Evaluates a script expression.

// ExpressionOptimize @ 1130:05a8 (FUN_1130_05a8)
//   Census role kept (d): expression-tree simplify pass (149 lines;
//   1030/1108 + var getters). Body main16_raw.c:21453.

//   census: FUN_1130_05a8 @ 1130:05a8 — Expression: optimize
//   Very large function (~150 lines). Optimizes an expression tree
//   by constant folding and simplification.

// ExpressionCompile @ 1130:0703 (FUN_1130_0703)
//   Census role kept (d): compiles the expression (1030:06ab, list
//   head/word). Body main16_raw.c:21602.

//   census: FUN_1130_0703 @ 1130:0703 — Expression: compile
//   Large function (~35 lines). Compiles an expression into bytecode.


// ========================================================================
// SEGMENT 1138: Narrator / text-object band (14 functions)
//
// Ledger row 270: runtime TextEngine ink (TitleToken /
// TokenMainTitleInstruction / HoboLiteDialog RTTI). Census TextEngine
// roles kept where the body agrees; 0cad's map name is retained per
// the first-port-name law even though it is low-information.
// ========================================================================

// TextEngineCtor @ 1138:02d2 (FUN_1138_02d2)
//   Census role kept (d): text-engine ctor (397 lines; 1008 mask/
//   renderer/rect/font_set/1ba7 + 1088:0039). Body main16_raw.c:21643.

//   census: FUN_1138_02d2 @ 1138:02d2 — TextEngine: constructor
//   Large function (~390 lines). Initializes the text rendering engine
//   with font, size, color, and layout parameters.

// TextEngineDtor @ 1138:0bf1 (FUN_1138_0bf1)
//   Census role kept (d). Body main16_raw.c:22040.

//   census: FUN_1138_0bf1 @ 1138:0bf1 — TextEngine: destructor
//   Large function (~10 lines). Cleans up text rendering resources.

// TextEngineSetFont @ 1138:0c1b (FUN_1138_0c1b)
//   Census role kept (d): changes the current font. Body
//   main16_raw.c:22058.

//   census: FUN_1138_0c1b @ 1138:0c1b — TextEngine: set font
//   Large function (~10 lines). Changes the current text font.

// FindThing @ 1138:0c72 (FUN_1138_0c72)
//   Port names find_thing_0c72/rec_1138_0c72. Body main16_raw.c:22072
//   — thing lookup via 1148:1db5.

//   census: FUN_1138_0c72 @ 1138:0c72 — TextEngine: set text color
//   Large function (~40 lines). Sets the text rendering color.

// Cad @ 1138:0cad (FUN_1138_0cad)
//   Port name cad_0cad (first candidate; further names narr_fetch_1138_
//   0cad/fetch_1138_0cad). Body main16_raw.c:22114 — narrator-record
//   fetch, raising ShowMsg (10e0:1963) on failure; the fetch used by
//   the whole 1018 wrapper band.

//   census: FUN_1138_0cad @ 1138:0cad — TextEngine: set background mode
//   Large function (~25 lines). Sets the background rendering mode
//   (transparent or opaque).

// SndQuery @ 1138:0cff (FUN_1138_0cff)
//   Port name snd_query_1138_0cff. Body main16_raw.c:22138.

//   census: FUN_1138_0cff @ 1138:0cff — TextEngine: set text alignment
//   Large function (~10 lines). Sets the text alignment (left, center, right).

// TextEngineMeasure @ 1138:0db2 (FUN_1138_0db2)
//   Census role kept (d): measures text width incl. wrap calc (356
//   lines; 1038/1058 family). Body main16_raw.c:22158.

//   census: FUN_1138_0db2 @ 1138:0db2 — TextEngine: measure text width
//   Very large function (~350 lines). Measures the width of a text string
//   in the current font. Handles word wrapping calculations.

// TextEngineDraw @ 1138:111d (FUN_1138_111d)
//   Census role kept (d): renders text at a position. Body
//   main16_raw.c:22514.

//   census: FUN_1138_111d @ 1138:111d — TextEngine: draw text
//   Large function (~30 lines). Renders text at the specified position.

// TextDrawRect @ 1138:1213 (FUN_1138_1213)
//   Census role kept (d): draws text within a clipping rect (86 lines;
//   the "_faces" string ref lives here per the actor_manager census
//   header). Body main16_raw.c:22550.

//   census: FUN_1138_1213 @ 1138:1213 — TextEngine: draw text in rect
//   Large function (~80 lines). Draws text within a clipping rectangle,
//   handling word wrap and ellipsis.

// TextWordWrap @ 1138:1395 (FUN_1138_1395)
//   Census role kept (d): word-wrap pass (261 lines; 1058:0b95,
//   TextRunToggle). Body main16_raw.c:22636.

//   census: FUN_1138_1395 @ 1138:1395 — TextEngine: word wrap
//   Very large function (~260 lines). Performs word wrapping on a text
//   string, breaking it into lines that fit within the specified width.

// TextRunToggle @ 1138:1b6c (FUN_1138_1b6c)
//   [NAMED 2026-10-19; body at main16_raw.c:22897] run-flag toggle over
//   1058:0b95 (char selector) — the rust descriptor
//   fn_1138_25e6_260d_toggle_the_run_flag groups it with the
//   TheaterOn/Off pair below. Census "get line count" was wrong.

//   census: FUN_1138_1b6c @ 1138:1b6c — TextEngine: get line count
//   Large function (~15 lines). Returns the number of wrapped lines.

// TextLineFetch @ 1138:1f09 (FUN_1138_1f09)
//   Census role kept (d): returns a wrapped line's text; body
//   main16_raw.c:22920 also drives the playback pump (1158:2daa) and
//   the api runner (1008:0b88) — refresh-then-read shape.

//   census: FUN_1138_1f09 @ 1138:1f09 — TextEngine: get line text
//   Large function (~35 lines). Returns the text of a specific wrapped line.

// TheaterOn @ 1138:25e6 (FUN_1138_25e6)
//   Port name theater_on_1138_25e6. Body main16_raw.c:22963.

//   census: FUN_1138_25e6 @ 1138:25e6 — TextEngine: get line height
//   Returns the height of a text line in pixels.

// TheaterOff @ 1138:260d (FUN_1138_260d)
//   Port name theater_off_1138_260d. Body main16_raw.c:22981.

//   census: FUN_1138_260d @ 1138:260d — TextEngine: get total height
//   Returns the total height of all wrapped lines.


// ========================================================================
// SEGMENT 1140: Small object ctors/dtors (4 functions)
//
// Wave-64 audit: census "Drawing: fill/border/background/invert"
// labels were wrong — the bodies are ctor/dtor family members over
// 1020:06cc/07e8 (same shape as FontCtor).
// ========================================================================

// FontCtor @ 1140:0348 (FUN_1140_0348)
//   Port name font_ctor_1140_0348. Body main16_raw.c:22999.

//   census: FUN_1140_0348 @ 1140:0348 — Drawing: fill rectangle
//   Large function (~25 lines). Fills a rectangle with a solid color.

// DrawObjCtor @ 1140:086d (FUN_1140_086d)
//   [NAMED 2026-10-19; body at main16_raw.c:23026] ctor family member
//   (1000:402a + 1020:06cc). Census "draw border" was wrong.

//   census: FUN_1140_086d @ 1140:086d — Drawing: draw border
//   Large function (~25 lines). Draws a border around a rectangle.

// DrawObjDtor @ 1140:0ab5 (FUN_1140_0ab5)
//   [NAMED 2026-10-19; body at main16_raw.c:23053] dtor family member
//   (1000:3f8a farfree + 1020:07e8). Census "draw text background"
//   was wrong.

//   census: FUN_1140_0ab5 @ 1140:0ab5 — Drawing: draw text background
//   Large function (~25 lines). Draws a colored background behind text.

// DrawObjCtorAlt @ 1140:0dc4 (FUN_1140_0dc4)
//   [NAMED 2026-10-19; body at main16_raw.c:23081] third ctor-family
//   member. Census "invert rectangle" was wrong.

//   census: FUN_1140_0dc4 @ 1140:0dc4 — Drawing: invert rectangle
//   Large function (~25 lines). Inverts the colors in a rectangular area.


// ========================================================================
// SEGMENT 11c8: Win16 API Import Thunks (35 functions)
//
// Win16 API import thunks — linker-generated trampolines (NE loader
// fixups into USER.EXE / GDI.EXE / KERNEL.EXE), NOT decompiled
// functions. Census naming retained as the NewName; offsets from the
// FUN_ ids (no @ lines existed in the census).
// ========================================================================

// Thunk KERNEL.GlobalAlloc @ 11c8:0000 (FUN_11c8_0000)
// Thunk KERNEL.GlobalFree @ 11c8:0010 (FUN_11c8_0010)
// Thunk KERNEL.GlobalLock @ 11c8:0020 (FUN_11c8_0020)
// Thunk KERNEL.GlobalUnlock @ 11c8:0030 (FUN_11c8_0030)
// Thunk KERNEL.GlobalHandle @ 11c8:0040 (FUN_11c8_0040)
// Thunk KERNEL.GlobalReAlloc @ 11c8:0050 (FUN_11c8_0050)
// Thunk KERNEL.GlobalSize @ 11c8:0060 (FUN_11c8_0060)
// Thunk KERNEL.GetCurrentTask @ 11c8:0070 (FUN_11c8_0070)
// Thunk KERNEL.GetModuleHandle @ 11c8:0080 (FUN_11c8_0080)
// Thunk KERNEL.GetProcAddress @ 11c8:0090 (FUN_11c8_0090)
// Thunk KERNEL.LoadLibrary @ 11c8:00a0 (FUN_11c8_00a0)
// Thunk KERNEL.FreeLibrary @ 11c8:00b0 (FUN_11c8_00b0)
// Thunk USER.GetFocus @ 11c8:00c0 (FUN_11c8_00c0)
// Thunk USER.SetFocus @ 11c8:00d0 (FUN_11c8_00d0)
// Thunk USER.GetActiveWindow @ 11c8:00e0 (FUN_11c8_00e0)
// Thunk USER.SetActiveWindow @ 11c8:00f0 (FUN_11c8_00f0)
// Thunk USER.MessageBox @ 11c8:0100 (FUN_11c8_0100)
// Thunk USER.GetWindowText @ 11c8:0110 (FUN_11c8_0110)
// Thunk USER.SetWindowText @ 11c8:0120 (FUN_11c8_0120)
// Thunk USER.GetDlgItemText @ 11c8:0130 (FUN_11c8_0130)
// Thunk USER.SetDlgItemText @ 11c8:0140 (FUN_11c8_0140)
// Thunk USER.EnableWindow @ 11c8:0150 (FUN_11c8_0150)
// Thunk USER.ShowWindow @ 11c8:0160 (FUN_11c8_0160)
// Thunk USER.IsWindowVisible @ 11c8:0170 (FUN_11c8_0170)
// Thunk USER.GetDC @ 11c8:0180 (FUN_11c8_0180)
// Thunk USER.ReleaseDC @ 11c8:0190 (FUN_11c8_0190)
// Thunk USER.BeginPaint @ 11c8:01a0 (FUN_11c8_01a0)
// Thunk USER.EndPaint @ 11c8:01b0 (FUN_11c8_01b0)
// Thunk GDI.CreateSolidBrush @ 11c8:01c0 (FUN_11c8_01c0)
// Thunk GDI.SelectObject @ 11c8:01d0 (FUN_11c8_01d0)
// Thunk GDI.DeleteObject @ 11c8:01e0 (FUN_11c8_01e0)
// Thunk GDI.Rectangle @ 11c8:01f0 (FUN_11c8_01f0)
// Thunk GDI.SetBkColor @ 11c8:0200 (FUN_11c8_0200)
// Thunk GDI.SetTextColor @ 11c8:0210 (FUN_11c8_0210)
// Thunk GDI.TextOut @ 11c8:0220 (FUN_11c8_0220)
