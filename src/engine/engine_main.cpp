/*
 * HH16.EXE — Engine Entry Point, Startup & C Runtime
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segment: 1000 (151 functions)
 *
 * This is the main executable module of Hollywood High. Segment 1000
 * contains the Win16 NE entry point, task initialization, the Borland
 * C++ 4.x runtime (init/exit tables, printf/scan engines, string/memory,
 * x87 float, DOS wrappers, heap, exit/signal) and the app-side rope
 * record table the editor text paths ride on.
 *
 * The entry point follows the standard Win16 pattern:
 *   1. INITTASK() — register with the Windows kernel
 *   2. WAITEVENT() — synchronize with any pending events
 *   3. INITAPP() — initialize the application instance
 *   4. Register window classes, create main window
 *   5. Enter the message loop
 *
 * Binary metadata:
 *   CRC:              00000000
 *   CS:IP:            0001:0000
 *   SS:SP:            002b:0000
 *   Auto Data Seg:    002b
 *   Heap Size:        0x1000 (4096 bytes)
 *   Stack Size:       0x2000 (8192 bytes)
 *   Linker Version:   7.1
 *   Target OS:        Windows 3.10
 *   Flags:            Multi Data, Protected Mode, Windows P.M. API
 *
 * String references:
 *   "Runtime Error: Stack Overflow"
 *   "Attempted to remove current directory"
 *   "No such device"
 *   "String reference out of range"
 *   "%02d/%02d/%04d-%02d:%02d:%02d"  (timestamp formatting)
 *
 * Raw Ghidra output: decomp/hh16_raw.c (segment 1000, lines 1-5700)
 *
 * NAMING PASS 2026-10-19 (wave 64, lane C): every entry below carries the
 * contract evidence line `// <Name> @ <seg>:<off> (FUN_<seg>_<off>)`. The
 * names follow the wave-30/34/58 1:1 asm-verified Rust ports
 * (recomp/crates/hwh-host/src/hh16_1000.rs, hh16_tails.rs, seg1000_scan.rs)
 * and the recomp/PROGRESS.md ledger. Where the old census label was a
 * Ghidra CRT-guess (e.g. "fopen", "fprintf", "_fgetpos"), the decoded law
 * wins and the old label is noted under the entry. Functions the binary
 * links from the Borland RTL are marked `Borland RTL — ...; linked, not
 * authored`.
 */

#include <stdint.h>

// ========================================================================
// Win16 API Type Aliases
// ========================================================================

typedef uint16_t    WORD;
typedef uint32_t    DWORD;
typedef int16_t     SHORT;
typedef uint16_t    USHORT;
typedef uint32_t    LONG;
typedef char*       LPSTR;
typedef const char* LPCSTR;
typedef void*       HANDLE;
typedef WORD        HWND;
typedef WORD        HINSTANCE;
typedef uint16_t    FARPROC;

// ========================================================================
// Global State — Segment 1150 (DGROUP / auto data segment)
// ========================================================================
// Decodes cross-checked against the DGROUP map in
// recomp/crates/hwh-host/src/hh16_1000.rs (byte-verified). The
// (DAT_1150_xxxx) aliases are the permanent Ghidra crosswalk.

// errno (DAT_1150_0030) — last runtime error code (RTL errno cell;
//   the float band stores 0x21 EDOM / 0x22 ERANGE here)
// WinFlagColorBits (DAT_1150_0032) — GetWinFlags latch: color depth
//   flag (8 if VGA)
// WinFlagProcessor (DAT_1150_0034) — GetWinFlags latch: display type
//   / processor index
// WinFlagEnhanced (DAT_1150_0036) — GetWinFlags latch: enhanced mode
//   flag (1 if 386 enhanced)
// TaskEntryEs (DAT_1150_0038) — startup latch: ES register (instance
//   data segment)
// TaskEntryDi (DAT_1150_003a) — startup latch: DI register
// TaskEntrySi (DAT_1150_003c) — startup latch: SI register
// TaskEntryBx (DAT_1150_003e) — startup latch: BX register (cmdShow)
// TaskEntryDx (DAT_1150_0040) — startup latch: DX register. (The old
//   "hInstance" gloss here is unverified — the ported entry latches
//   ES/DI/SI/BX/DX, see hh16_1000.rs `entry`.)
// DosVersion (DAT_1150_0042) — Windows version word (from INT 0x21, AH=30h)
// HeapOwnerFlag (DAT_1150_0045) — memory allocator flags (consumer-heap
//   owner flag)
// ExitGate (DAT_1150_0049) — module registration flag (0 = first
//   instance); the rust DGROUP map calls this the "exit gate"
// InitAppErrorFlag (DAT_1150_00b8) — INITAPP error flag

// AnimateIdleSentinel (DAT_1150_114b) — Base string: "AnimateIdle
//   a >things " (used as DS:0000 offset sentinel)
// AppEventMessageName (DAT_1150_11da) — String: "AppEventMessage"
//   (application message identifier)
// GetSaveFileNameStr (DAT_1150_3bc5) — String: "GetSaveFileName"
//   (common dialog reference)
// DblMaxConst (DAT_1150_3ea6) — DBL_MAX exponent-bound constant used by
//   the %e/%E double store check (old "format string" gloss was wrong —
//   the ported range check reads DBL_MAX/FLT_MAX temp-real exponents
//   0x43fe/0x407e, see hh16_1000.rs FUN_1000_01a4)
// FltMaxConst (DAT_1150_3f1a) — FLT_MAX exponent-bound constant used by
//   the %f float store check
// DecimalPointChar (DAT_1150_4a36) — Decimal separator character for printf
// StackOverflowMsg (DAT_1150_4bc6) — String: "Runtime Error: Stack Overflow"
// ExitVectors (DAT_1150_4c30/4c32/4c36/4c3a/4c3c) — Borland exit vectors
//   (DLL registration count/callback, pre-exit and post-exit callbacks;
//   the atexit table hangs off 0x4c3c in descending pairs)
// ExitReentryLatch (DAT_1150_4c3e) — DLL final cleanup flag (exit
//   re-entry latch)
// ProgramPathFar (DAT_1150_4c60/4c62) — Current module path (far pointer)
// SignalHandlers (DAT_1150_4c80/4c82/4c84/4c86/4c88/4c8a) — the six
//   signal handler words set by signal (FUN_1000_4b6f). (The old "open
//   file handle table" gloss was wrong — the ported signal setter scans
//   these words; see hh16_1000.rs.)
// SignalNumbers (DAT_1150_4c98) — the six signal-number bytes
//   (2,4,8,0xb,0xf,0x16 = SIGINT/SIGILL/SIGFPE/SIGSEGV/SIGTERM/SIGABRT);
//   scanned by SignalIndex (FUN_1000_4b48)
// ErrorLogPathFar (DAT_1150_4dc4/4dc6) — Error log file path (far pointer)
// ThunkVectorSlots (DAT_1150_4e58/4e5c/4e5e/4e60) — Thunk jump table
//   entries the 3e26-3e35 thunks jump through

// StrtokSavePtr (DAT_1150_8e04) — strtok() internal state pointer
// NewHandlerFar (DAT_1150_8e2c/8e2e) — the _new_handler far pointer
//   malloc (FUN_1000_415e) calls on allocation failure. (The old "Yield
//   callback" gloss was wrong — law: hh16_1000.rs new-handler far.)
// SavedHandlerBlock (DAT_1150_8e30/8e32) — saved-handler block; freed by
//   NewHandlerBlockFree (FUN_1000_4134). (The old "Lock counter /
//   semaphore" gloss was wrong.)


// ========================================================================
// SECTION 1: Entry Point & Application Startup
// ========================================================================

// Entry @ 1000:0000 (FUN_1000_0000) — NE entry / Borland c0w startup
//   Standard Win16 application startup. Called by the Windows kernel
//   after loading the NE executable. (The old "WinMain" label here was
//   wrong — WinMain is FUN_1110_05be; see the wave-9 ledger.)
//
//   Flow:
//     1. EhRegistryInit (FUN_1138_0363) — BC++ exception/typeinfo
//        registry init (pre-INITTASK; wave-9 law)
//     2. INITTASK() — Register task with Windows kernel
//     3. Store startup registers (ES, DI, SI, BX, DX)
//     4. Zero-initialize BSS segment (0x401C bytes at 0x4EB6)
//     5. WAITEVENT() — Wait for any pending events
//     6. INITAPP() — Initialize application instance
//     7. Check Windows flags (GETWINFLAGS) for:
//        - Bit 0: VGA color mode → set color_depth = 8
//        - Bit 10: 386 enhanced mode → set enhanced_flag = 1
//        - Bits 1-3: processor type → display_type
//     8. RunInitTable (FUN_1000_011e) — Execute priority initialization
//        table (ascending order)
//     9. WinMain (FUN_1110_05be) — engine init: DLL paths, window
//        classes, message loop
//    10. exit (FUN_1000_4a0c) or ExitFlushOnly (FUN_1000_4a21) — Exit
//        with INITTASK result
//    11. RunExitTable (FUN_1000_0162) — Execute priority termination
//        table (descending order)

// EntryTwin @ 1000:000c (FUN_1000_000c) — Duplicate entry point (same
//   body as Entry)
//   This is a second entry point at offset 0x000c. The body is identical
//   to the main entry — likely a Borland C++ linker artifact or
//   the C startup preamble that jumps to WinMain proper.

// ExitFarTramp @ 1000:00f2 (FUN_1000_00f2) — far trampoline into the
//   termination table (`push cs; call 0x162; retf 2`)
//   Calls RunExitTable (FUN_1000_0162) which executes the termination
//   priority table in descending priority order. Used for clean
//   application shutdown.

// DllPreExitStub @ 1000:0104 (FUN_1000_0104) — no-op `retf` stub (DLL
//   pre-termination placeholder)

// DllPostExitStub @ 1000:0105 (FUN_1000_0105) — no-op `retf` stub (DLL
//   post-termination placeholder)

// FatalExit @ 1000:0106 (FUN_1000_0106) — the fatal-exit
//   Calls INT 0x21 (DOS), then exit (FUN_1000_4a0c) to exit, then INT 0x21
//   again. This is the "terminate and stay resident" / DOS exit sequence.
//   The double INT 0x21 call ensures the application fully terminates
//   in both Windows and real mode.

// NopRetfStub @ 1000:011b (FUN_1000_011b) — no-op `retf` stub. Possibly
//   a breakpoint or debugger placeholder.


// ========================================================================
// SECTION 2: Priority Initialization/Termination Tables
// ========================================================================

// RunInitTable @ 1000:011e (FUN_1000_011e) — Execute priority init table
//   (ascending order)
//   Iterates through an array of {flag, priority, callback} entries.
//   Scans for the entry with the lowest priority byte, executes its
//   callback, marks it as used (-1), and repeats until all entries
//   are exhausted. Passes CS=0x1000 to callbacks with flag==1.
//
//   This implements Borland C++'s #pragma startup mechanism —
//   functions registered with lower priority numbers run first.
//
//   Entry format (6 bytes each):
//     [0]  char flag    — 0 = near call, 1 = far call with CS
//     [1]  byte priority — lower = runs earlier
//     [2:4] far pointer — callback function address
//
//   Wave-9 law: init table DGROUP:0x4e68..0x4e98 (8×6B) + exit table
//   ..0x4eb6; all 13 targets Borland CRT (stdio, WIN87EM, _setargv0, EH
//   pair, stack probes) + 2 app static writes. Every engine init runs
//   inside WinMain (FUN_1110_05be) → native init is byte-equivalent; the
//   walk is not ported.

// RunExitTable @ 1000:0162 (FUN_1000_0162) — Execute priority termination
//   table (descending order)
//   Same as RunInitTable (FUN_1000_011e) but selects the HIGHEST priority
//   entry each iteration. This implements #pragma exit — functions with
//   higher priority numbers run first during shutdown.


// ========================================================================
// SECTION 3: C Runtime — printf float internals
// ========================================================================

// Borland RTL — RealStoreRangeCheck @ 1000:01a4 (FUN_1000_01a4);
//   linked, not authored
//   Validates the tbyte value against DBL_MAX/FLT_MAX temp-real exponent
//   bounds before a float/double store. Sets errno (DAT_1150_0030) = 0x22
//   on overflow or underflow-to-zero.
//   Parameters:
//     param_3 = 0 for %f format (float bounds)
//     param_3 != 0 for %e/%E format (double bounds)

// Borland RTL — GfmtTrimZeros @ 1000:025a (FUN_1000_025a); linked, not
//   authored
//   Removes trailing '0' characters from the formatted float output.
//   Only strips if the character before the digit region is 'G' or 'g'
//   (i.e., %g format specifier). Walks backward from BX until a non-'0'
//   character or CX boundary is reached.

// Borland RTL — __realfmt @ 1000:027e (FUN_1000_027e); linked, not
//   authored
//   Large function (~200 lines). The core floating-point to string
//   conversion engine for printf. Handles:
//     - %e/%E: scientific notation (1.23e+04)
//     - %f: fixed-point notation (12345.678)
//     - %g/%G: shortest representation
//   Parameters:
//     param_1 = source format string (or value via callback)
//     param_2 = alternate form flag (#)
//     param_3 = format specifier character (e/E/f/F/g/G)
//     param_4 = output buffer (far pointer)
//     param_5 = field width

// Borland RTL — PrintfIntStub @ 1000:0427 (FUN_1000_0427); linked, not
//   authored
//   `ret` stub. Placeholder in the integer formatting path.

// Borland RTL — __scan_real @ 1000:042c (FUN_1000_042c); linked, not
//   authored
//   Large function (~200 lines). The main printf format string parser.
//   Scans the format string character by character, handling:
//     - Width specifiers
//     - Precision specifiers
//     - Flag characters (+/-/space/#/0)
//     - Length modifiers
//     - Special handling for 'INF'/'NAN' strings
//   Parameters:
//     param_1 = get-character callback
//     param_2 = put-character callback
//     param_3/param_4 = callback context
//     param_5 = max characters
//     param_6 = character count accumulator
//     param_7 = output flags

// Borland RTL — X87Pop @ 1000:0747 (FUN_1000_0747); linked, not authored
//   NOT a `ret` stub: asm `push bp; mov bp,sp; fstp st(0); pop bp; ret` —
//   the x87 stack POP (drops ST(0)). The decomp body lost the `fstp`;
//   asm wins (hh16_1000.rs correction).

// Borland RTL — X87Store @ 1000:074f (FUN_1000_074f); linked, not authored
//   Stores a formatted floating-point value based on format flags:
//     - bit 2 set: double precision → calls RealStoreRangeCheck with the
//       %e buffer
//     - bit 3 set: store raw 10-byte extended (Borland float format)
//     - otherwise: single precision → calls RealStoreRangeCheck with the
//       %f buffer

// Borland RTL — RealDigitsConvert @ 1000:07ce (FUN_1000_07ce); linked,
//   not authored
//   The decimal digit-string converter: tbyte value + kind + precision →
//   up to 44 digits. (The census WARNING about the 0x7FE jump table was a
//   Ghidra mis-attribution — the cs:0x2426 table belongs to the scan band.)


// ========================================================================
// SECTION 4: C Runtime — Floating Point Math
// ========================================================================

// Borland RTL — BcdPairPack @ 1000:09ec (FUN_1000_09ec); linked, not
//   authored
//   Converts a binary value (in DX) to packed BCD format. Used by
//   the extended precision float conversion routines.
//   Returns packed BCD in ES:DI and unpacked digits in AX.

// Borland RTL — TbyteToBcd @ 1000:0a0a (FUN_1000_0a0a); linked, not
//   authored
//   Converts a 10-byte Borland extended float to 18 packed BCD digits
//   plus a sign byte. Handles special cases:
//     - NaN / Infinity → fills with 0x99
//     - Zero → fills with 0
//   Uses BcdPairPack (FUN_1000_09ec) repeatedly to pack each digit pair.

// Borland RTL — ExpCore @ 1000:0cff (FUN_1000_0cff); linked, not authored
//   Computes 2^x (or e^x with the cl flag) using x87 FPU instructions:
//     1. Multiply by log2(e) (fldl2e) if base is e
//     2. Separate into integer and fraction parts via FSCALE
//     3. Compute 2^fraction via F2XM1 (x87 instruction for 2^x-1)
//     4. Recombine: result = 2^fraction * 2^integer
//   The constant 1.442695040888963 is 1/ln(2) = log2(e); fxam specials
//   short-circuit (Zero→1, indefinite, |scaled|<0.5 fast path).

// Borland RTL — RealModeValidate @ 1000:0dd8 (FUN_1000_0dd8); linked,
//   not authored
//   Returns 1 if param_1 is 4 (float) or 5 (double), 0 otherwise.
//   Used by the store band to determine float argument size. (Wave-34:
//   the zero slot is rec+0x16, not +0x2c — the decomp render was a
//   4-byte-element artifact; asm `fstp qword es:[bx+0x16]` wins.)

// Borland RTL — Pow10Fetch @ 1000:0e08 (FUN_1000_0e08); linked, not
//   authored
//   Power-of-ten fetch wrapper. Delegates to ExpRound (FUN_1000_1112).

// Borland RTL — MatherrRaise @ 1000:0e18 (FUN_1000_0e18); linked, not
//   authored
//   The float format/errno/report engine (the matherr map): si ∈
//   {2,3,4} (OVERFLOW/UNDERFLOW/TLOSS) → errno 0x22 (ERANGE), else 0x21
//   (EDOM). Calls SprintfForward (FUN_1000_32f7) and RtlErrorReport
//   (FUN_1000_4ef9) to display the error.

// Borland RTL — RealOverflowDecide @ 1000:0ed4 (FUN_1000_0ed4); linked,
//   not authored
//   Checks if a float value is NaN or Infinity (exponent range
//   0x4007-0x4008). If so, raises a float exception via MatherrRaise
//   (FUN_1000_0e18) with type 3 or 4. Otherwise, falls through to
//   ExpCore (FUN_1000_0cff) for normal computation.

// Borland RTL — ExpRound @ 1000:1112 (FUN_1000_1112); linked, not authored
//   Rounds a printf exponent value:
//     - Values outside [-0x1345, +0x1345] are clamped to 0
//     - Within range: rounds to nearest multiple of 4096 (>> 13)
//   This implements the "round to 4 digits" behavior for %e format.

// Borland RTL — Ftol @ 1000:11dd (FUN_1000_11dd); linked, not authored
//   Rounds the x87 ST0 register to a 16-bit integer (the ftol hook).
//   Returns the rounded value as WORD. This is the (int) cast for
//   Borland's extended precision float format.


// ========================================================================
// SECTION 5: C Runtime — Memory & String Functions
// ========================================================================

// Borland RTL — memcpy @ 1000:120a (FUN_1000_120a); linked, not authored
//   Far memcpy, word-first. Copies param_3 bytes from param_2 to param_1.
//   Handles odd alignment (copies odd byte first, then word-aligned).
//   Returns param_1. Standard C memcpy semantics.

// Borland RTL — memset @ 1000:1230 (FUN_1000_1230); linked, not authored
//   Far memset with odd-start byte fill. Fills param_2 bytes at param_1
//   with byte param_3. Standard C memset semantics.

// Borland RTL — MemsetForwarder @ 1000:1258 (FUN_1000_1258); linked, not
//   authored
//   Forwarder around memset (FUN_1000_1230) with Borland parameter
//   ordering. (The old "_fmemset" label; the port shows a plain forwarder.)

// Borland RTL — fstrrchr @ 1000:127e (FUN_1000_127e); linked, not authored
//   Searches backward from end of string for character param_3.
//   Returns far pointer to last occurrence, or NULL.
//   Uses strlen (FUN_1000_15dc) to determine string length.

// Borland RTL — strtok @ 1000:12cc (FUN_1000_12cc); linked, not authored
//   Tokenizes string param_1 using delimiter set param_3.
//   Stores internal state in StrtokSavePtr (DAT_1150_8e04).
//   Standard C strtok semantics: NULL return on no more tokens.

// Borland RTL — fstrncmp @ 1000:1398 (FUN_1000_1398); linked, not authored
//   Compares param_3 bytes of param_1 and param_2.
//   Returns difference of first non-matching bytes.
//   (The old "memcmp" label was wrong — the port identifies fstrncmp.)

// Borland RTL — MemcpyAlt @ 1000:13c2 (FUN_1000_13c2); linked, not
//   authored
//   Second memcpy entry — the +1-byte smart-prologue twin of memcpy
//   (FUN_1000_120a); same bytes, anchored at start+1.

// Borland RTL — MemsetAlt @ 1000:13e8 (FUN_1000_13e8); linked, not
//   authored
//   Second memset entry — twin of memset (FUN_1000_1230). Borland C++
//   generates both __cdecl and __fastcall variants.

// Borland RTL — MemsetFwdAlt @ 1000:1410 (FUN_1000_1410); linked, not
//   authored
//   Twin of MemsetForwarder (FUN_1000_1258).

// Borland RTL — memmove @ 1000:1436 (FUN_1000_1436); linked, not authored
//   Copies param_5 bytes from param_1 to param_3, handling overlap.
//   Detects overlap direction and copies forward or backward as needed.
//   Standard C memmove semantics. This is the overlap-safe copy.

// Borland RTL — MemmoveAlt @ 1000:148f (FUN_1000_148f); linked, not
//   authored
//   Twin of memmove (FUN_1000_1436) with Borland parameter ordering.
//   (The old "_fmemmove" label.)

// Borland RTL — strcat @ 1000:14b6 (FUN_1000_14b6); linked, not authored
//   Appends string param_2 to the end of param_1.
//   Scans param_1 for null terminator, then copies param_2.
//   Returns param_1. Standard C strcat semantics.

// Borland RTL — fstrchr @ 1000:14f8 (FUN_1000_14f8); linked, not authored
//   Searches string param_1 for character param_2.
//   Returns far pointer to first occurrence, or NULL.
//   Standard C strchr semantics.

// Borland RTL — fstrcmp @ 1000:153a (FUN_1000_153a); linked, not authored
//   Compares two far strings character by character.
//   Returns <0, 0, or >0. Standard C strcmp semantics.

// Borland RTL — strcpy @ 1000:156c (FUN_1000_156c); linked, not authored
//   Copies string param_2 to param_1 including null terminator.
//   Returns param_1. Standard C strcpy semantics.

// Borland RTL — stricmp @ 1000:1598 (FUN_1000_1598); linked, not authored
//   Case-insensitive far string compare. (The old "strcspn" label was
//   wrong — the landed port and the FUN_1008_0f82 name walk both call it
//   as stricmp.)

// Borland RTL — strlen @ 1000:15dc (FUN_1000_15dc); linked, not authored
//   Returns the length of the far string param_1.
//   Standard C strlen semantics.

// Borland RTL — strncpy @ 1000:1600 (FUN_1000_1600); linked, not authored
//   Copies at most param_3 characters from param_2 to param_1.
//   (The old "strncat" label was wrong — the landed port names strncpy.)

// Borland RTL — strstr @ 1000:1634 (FUN_1000_1634); linked, not authored
//   Finds first occurrence of param_2 (substring) in param_1.
//   (The old "strncmp" label was wrong — the landed port names strstr.)

// GlobalAllocBind @ 1000:16a2 (FUN_1000_16a2) — the GlobalAlloc-family
//   binder: GetModuleHandle("KERNEL") then GetProcAddress ×5 into the
//   DGROUP 0x8e16..0x8e28 far slots (GlobalAlloc/GlobalFree/GlobalLock/
//   GlobalUnlock/GlobalHandle); any failure → "Failure to find
//   GlobalAlloc…%i" fatal via FatalPrintExit (FUN_1000_4f92). (The old
//   "strncpy" label was wrong — law: hh16_1000.rs. This is the lazy-bind
//   head the 1767-17e9 thunks call when their slots are empty.)

// GlobalAllocThunk @ 1000:1767 (FUN_1000_1767) — KERNEL GlobalAlloc
//   lazy-bound import thunk. (The old "_fstrdup" label was wrong — the
//   band 1767-17e9 is the GlobalAlloc-family lazy thunk set filling the
//   DGROUP 0x8e16..0x8e28 far slots.)

// GlobalFreeThunk @ 1000:178c (FUN_1000_178c) — KERNEL GlobalFree
//   lazy-bound import thunk. (Old label "_fstricmp" wrong.)

// GlobalLockThunk @ 1000:17ab (FUN_1000_17ab) — KERNEL GlobalLock
//   lazy-bound import thunk. (Old label "_fstrlwr" wrong.)

// GlobalUnlockThunk @ 1000:17ca (FUN_1000_17ca) — KERNEL GlobalUnlock
//   lazy-bound import thunk. (Old label "_fstrupr" wrong.)

// GlobalHandleThunk @ 1000:17e9 (FUN_1000_17e9) — KERNEL GlobalHandle
//   lazy-bound import thunk. (Old label "_fstrnset" wrong.)

// AllocLock @ 1000:1808 (FUN_1000_1808) — alloc+lock helper (old label
//   "_fstrrev" wrong).

// RopeTableAlloc @ 1000:1827 (FUN_1000_1827) — the rope-table block
//   alloc (old label "_fstrset" wrong).

// RectSlotBlockCtor @ 1000:185a (FUN_1000_185a) — the 0x128 rect-slot
//   block constructor (old label "_fstrspn" wrong).

// AllocLockUnlock @ 1000:189a (FUN_1000_189a) — alloc+lock+unlock chain
//   (old label "strstr" wrong).

// RopeRecordCtor @ 1000:18cd (FUN_1000_18cd) — the rope-record
//   constructor (old label "_fstrtol" wrong).


// ========================================================================
// SECTION 6: Rope Record Table & DOS Wrappers
// (the old census labeled this band fopen/fprintf/fscanf/printf — those
//  were Ghidra CRT guesses; the wave-30 port decoded the real bodies)
// ========================================================================

// RopeTableGrow @ 1000:1994 (FUN_1000_1994) — the rope-table grow
//   (old label "fopen" wrong).

// RopeRecInsert @ 1000:1a11 (FUN_1000_1a11) — rope record
//   insert-or-reuse (old label "fprintf" wrong).

// RopeRecFetch @ 1000:1b2b (FUN_1000_1b2b) — rope record
//   fetch-or-create (old label "fscanf" wrong).

// Borland RTL — StdStreamOpen @ 1000:1c22 (FUN_1000_1c22); linked, not
//   authored
//   The RTL std-stream opener (stdin/stdout/stderr setup). (Old label
//   "printf" wrong.)

// Borland RTL — DiskChangeProbe @ 1000:1c76 (FUN_1000_1c76); linked, not
//   authored
//   Disk-change probe (old label "sprintf" wrong).

// Borland RTL — DosGetCurrentDisk @ 1000:1cce (FUN_1000_1cce); linked,
//   not authored
//   DOS AH=19h: current disk + 1 (old label "vprintf" wrong).

// Borland RTL — DosSelectDisk @ 1000:1ce6 (FUN_1000_1ce6); linked, not
//   authored
//   DOS AH=0Eh: select disk, dl = drive−1 (old label "vsprintf" wrong).

// Borland RTL — DosChdir @ 1000:1e7c (FUN_1000_1e7c); linked, not
//   authored
//   DOS AH=3Bh chdir (old label "_dos_getdiskfree" wrong).

// Borland RTL — DosErrorMap @ 1000:1e9a (FUN_1000_1e9a); linked, not
//   authored
//   The DOS error mapper (old label "_dos_getdrive" wrong).

// Borland RTL — ErrnoSet @ 1000:1ed8 (FUN_1000_1ed8); linked, not
//   authored
//   errno setter wrapper (old label "_dos_setdrive" wrong).

// Borland RTL — DosDevInfo @ 1000:1eec (FUN_1000_1eec); linked, not
//   authored
//   DOS AH=44h AL=00h device info → dx & 0x80 (old label
//   "_dos_getfileattr" wrong).

// Borland RTL — DosLseek @ 1000:1f04 (FUN_1000_1f04); linked, not
//   authored
//   DOS AH=42h lseek + the EOF-flag clear (old label "open" wrong).

// ScanEngine @ 1000:1f52 (FUN_1000_1f52) — the `%`-family scanf engine
//   (0x518 bytes, the wave-58 seam). (The old "_fstrerror" label was
//   wrong — the decomp mangled the body into the printf core; the asm
//   truth is the scan engine driving the shared format walker, see
//   seg1000_scan.rs.)

// VarargAdjust @ 1000:1f66 (FUN_1000_1f66) — the vararg return-address
//   adjuster (`test byte [bp-1],0x20 → +4 : +2`). (The old "sopen" label
//   was wrong — wave-34 law.)

// ScanFormatWalk @ 1000:1f81 (FUN_1000_1f81) — the shared format walker
//   (scanf and printf entries both drive it). Format-char class table is
//   DGROUP:0x4670 with dispatch through the cs:0x2426 22-entry jump
//   table. (The old "sprintf, ~340 lines" label was wrong.)


// ========================================================================
// SECTION 7: printf/scanf emit band (the old census labeled these DOS
// _close/_commit/_eof/... — Ghidra guesses; wave-34 decoded the real
// bodies)
// ========================================================================

// Borland RTL — HexOutWord @ 1000:2452 (FUN_1000_2452); linked, not
//   authored
//   DX:AX as FOUR hex chars (via HexOutByte twice). DAA hex-digit
//   emitters: `add al,0x90; daa; adc al,0x40; daa`. (Old label "_close"
//   wrong.)

// Borland RTL — HexOutByte @ 1000:2459 (FUN_1000_2459); linked, not
//   authored
//   AL as TWO hex chars (`aam 0x10` splits nibbles). (Old label "_commit"
//   wrong.)

// Borland RTL — HexOutNibble @ 1000:2462 (FUN_1000_2462); linked, not
//   authored
//   Nibble → hex ASCII. (Old label "_eof" wrong.)

// Borland RTL — SprintfFrame @ 1000:246a (FUN_1000_246a); linked, not
//   authored
//   The sprintf core frame (0x96 locals) feeding PrintfCore
//   (FUN_1000_24ce). (Old label "_filelength" wrong.)

// Borland RTL — StrlenEsdi @ 1000:2484 (FUN_1000_2484); linked, not
//   authored
//   `repne scasb` strlen of ES:DI (`mov cx,0xffff; not cx; dec cx`).
//   (Old label "_getftime" wrong.)

// Borland RTL — PutcBlock @ 1000:2491 (FUN_1000_2491); linked, not
//   authored
//   The 0x50-byte putc block writer + flush through [bp+0xe]. (Old label
//   "_lseek" wrong.)

// Borland RTL — BlockFlush @ 1000:249a (FUN_1000_249a); linked, not
//   authored
//   The block flush (len computed, then the emit). (Old label "_read"
//   wrong.)

// Borland RTL — PrintfCore @ 1000:24ce (FUN_1000_24ce); linked, not
//   authored
//   The `__printf` conversion core (~400 decomp lines): width/precision,
//   c/s/d,i/o/x/p/e/f/g conversions, via __longtoa (FUN_1000_3a9a),
//   HexOutWord (FUN_1000_2452), PutcBlock/BlockFlush. Returns the byte
//   count. (Old label "_write" wrong.)


// ========================================================================
// SECTION 8: Stream emit & scan-support band (the old census labeled
// these scanf/sscanf/sprintf/float-helpers — Ghidra guesses)
// ========================================================================

// Borland RTL — FileFlushSeek @ 1000:292c (FUN_1000_292c); linked, not
//   authored
//   The FILE flush/seek reconciler: rec[9] != rec → 0xffff; level < 0 →
//   FilePoolFlush (FUN_1000_2a5a) (flush all). (Old label "full printf
//   engine" wrong.)

// Borland RTL — FilePoolFlush @ 1000:2a5a (FUN_1000_2a5a); linked, not
//   authored
//   Flush the open-FILE pool: per record level<0 → the FileFlushSeek
//   flush (old label "scanf format parser" wrong).

// Borland RTL — NewlineCount @ 1000:2b38 (FUN_1000_2b38); linked, not
//   authored
//   Newline count over a buffer (old label "sscanf" wrong).

// Borland RTL — PutcEntry @ 1000:2db4 (FUN_1000_2db4); linked, not
//   authored
//   putc entry (old label "_fstrnicmp" wrong).

// Borland RTL — PutcCore @ 1000:2dd8 (FUN_1000_2dd8); linked, not
//   authored
//   The putc core (old label "scanf" wrong).

// Borland RTL — fwrite @ 1000:2f82 (FUN_1000_2f82); linked, not authored
//   fwrite: block write, text mode stops at error (old label "long
//   double to string" wrong).

// Borland RTL — SprintfForward @ 1000:32f7 (FUN_1000_32f7); linked, not
//   authored
//   The sprintf forwarder (minimal internal sprintf).

// Borland RTL — ScanGetc @ 1000:3344 (FUN_1000_3344); linked, not
//   authored
//   The scanner's getc helper (`les bx,[bp+4]` + `inc word es:[bx]` on
//   the caller's cursor variable). (Old label "float normalization"
//   wrong.)

// Borland RTL — ScanUngetc @ 1000:336e (FUN_1000_336e); linked, not
//   authored
//   The scanner's ungetc helper (old label "float multiply" wrong).

// Borland RTL — WriteCRLF @ 1000:33cc (FUN_1000_33cc); linked, not
//   authored
//   The CRLF-aware write: expands CR→CRLF in blocks (old label "float
//   division" wrong).

// Borland RTL — DosFileAttrs @ 1000:357a (FUN_1000_357a); linked, not
//   authored
//   DOS AH=43h file attributes (old label "_chmod" — close, kept role).

// Borland RTL — DosClose @ 1000:359e (FUN_1000_359e); linked, not
//   authored
//   DOS AH=3Eh close (old label "_close" — close, kept role).

// Borland RTL — DosCreat @ 1000:35d6 (FUN_1000_35d6); linked, not
//   authored
//   DOS AH=3Ch creat (old label "_creat" — close, kept role).

// Borland RTL — DosCommit @ 1000:35f5 (FUN_1000_35f5); linked, not
//   authored
//   DOS AH=40h flush-write 0 bytes (commit) (old label "_dup" wrong).

// Borland RTL — open @ 1000:360b (FUN_1000_360b); linked, not authored
//   `open`: full low-level open (~90 lines) — file creation, sharing
//   modes, handle table management.

// Borland RTL — DosOpenCore @ 1000:379a (FUN_1000_379a); linked, not
//   authored
//   DOS AH=3Dh open core (old label "sscanf (va_list)" wrong).

// Borland RTL — WriteDispatch @ 1000:3808 (FUN_1000_3808); linked, not
//   authored
//   The write dispatcher (old label "fputs" wrong).

// Borland RTL — DosIoctl @ 1000:3890 (FUN_1000_3890); linked, not
//   authored
//   DOS AH=44h ioctl (old label "fgets" wrong).

// Borland RTL — tolower @ 1000:392a (FUN_1000_392a); linked, not authored
//   tolower via the CHAR_CLASS table at ds:0x4a73 (old label "puts"
//   wrong).

// Borland RTL — Imul32 @ 1000:395c (FUN_1000_395c); linked, not authored
//   IMUL32 (`imul bx` form) (old label "freopen" wrong).

// Borland RTL — Div32 @ 1000:397d (FUN_1000_397d); linked, not authored
//   The 32÷32 divide engine (old label "setvbuf" wrong).

// Borland RTL — Shl32 @ 1000:3a24 (FUN_1000_3a24); linked, not authored
//   SHL (old label "fclose" wrong).

// Borland RTL — Imul16x16 @ 1000:3a42 (FUN_1000_3a42); linked, not
//   authored
//   The 16×16→32 IMUL engine (old label "fflush" wrong).

// Borland RTL — __longtoa @ 1000:3a9a (FUN_1000_3a9a); linked, not
//   authored
//   `__longtoa`: radix and sign conversion for the printf/scanf engines.

// Borland RTL — LtoaDec @ 1000:3b1a (FUN_1000_3b1a); linked, not
//   authored
//   Decimal `__ltoa` wrapper (old label "_creat (simplified)" wrong).

// Borland RTL — RetStub @ 1000:3b3a (FUN_1000_3b3a); linked, not authored
//   `ret` stub (old label "_tempnam" wrong).

// Borland RTL — PrintfEmit @ 1000:3b69 (FUN_1000_3b69); linked, not
//   authored
//   The printf emit engine (old label "fwrite" wrong).

// Borland RTL — atoi @ 1000:3d10 (FUN_1000_3d10); linked, not authored
//   Converts a string to an integer. Skips whitespace,
//   handles sign, reads decimal digits.


// ========================================================================
// SECTION 9: Thunk Jump Table & Indirect Calls
// ========================================================================

// thunk_FUN_1000_027e @ 1000:3e26 (FUN_1000_3e26) — Thunk: printf float
//   format. Indirect jump through ThunkVectorSlots (DAT_1150_4e58).
//   Borland uses these thunks for runtime-linkable format handler
//   dispatch.

// thunk_FUN_1000_042c @ 1000:3e2a (FUN_1000_3e2a) — Thunk: printf scan
//   engine. Indirect jump through DAT_1150_4e5c.

// thunk_FUN_1000_074f @ 1000:3e2e (FUN_1000_3e2e) — Thunk: float store.
//   Indirect jump through DAT_1150_4e5e.

// thunk_FUN_1000_0747 @ 1000:3e32 (FUN_1000_3e32) — Thunk: float round.
//   Indirect jump through DAT_1150_4e60.


// ========================================================================
// SECTION 10: Dynamic Memory Allocation (Borland Heap)
// ========================================================================

// Borland RTL — FreeForwarder @ 1000:40be (FUN_1000_40be); linked, not
//   authored
//   Free forwarder: calls FreeEntry (FUN_1000_45f7). (The old
//   "heap_check / heap walk" label was wrong — 40be/40d8/45f7 are the
//   free chain, not heap validation.)

// Borland RTL — FreeForwarderAlt @ 1000:40d8 (FUN_1000_40d8); linked,
//   not authored
//   Free forwarder twin (`call` form).

// Borland RTL — NewHandlerBlockFree @ 1000:4134 (FUN_1000_4134); linked,
//   not authored
//   The new-handler block free: frees the SavedHandlerBlock
//   (DAT_1150_8e30/8e32) via FreeEntry (FUN_1000_45f7) and clears the
//   pointer.

// Borland RTL — malloc @ 1000:415e (FUN_1000_415e); linked, not authored
//   Allocates param_1 bytes from the Borland heap. If the initial
//   allocation fails, calls NewHandlerFar (DAT_1150_8e2c) and retries.
//   If param_1 is 0, adjusts to 1 (minimum allocation).

// Borland RTL — NewForwarder @ 1000:41b4 (FUN_1000_41b4); linked, not
//   authored
//   `operator new` forwarder around malloc (FUN_1000_415e).

// Borland RTL — __stkchk @ 1000:41cb (FUN_1000_41cb); linked, not
//   authored (census-only in the port)
//   Checks if the stack has overflowed. Compares current stack pointer
//   against the stack limit. If overflow detected, raises
//   FatalPrintExit (FUN_1000_4f92) with StackOverflowMsg
//   (DAT_1150_4bc6).
//   This function is called at the entry of nearly every function in
//   segments 1018+ (visible as the "s_AnimateIdle" sentinel check).

// Borland RTL — HeapCursorSync @ 1000:41fe (FUN_1000_41fe); linked, not
//   authored
//   The heap-cursor sync (old label "__getstacklimit" wrong).

// Borland RTL — __Alloc @ 1000:4263 (FUN_1000_4263); linked, not authored
//   Large function (~120 lines). The core heap allocation engine.
//   Implements a best-fit allocator with free block coalescing:
//     1. Aligns requested size to 4-byte boundary
//     2. Walks free block lists looking for a suitable block
//     3. If exact fit: removes block from free list
//     4. If larger: splits block into allocated + remainder
//     5. If no suitable block: calls LOCALALLOC (Win16 API)
//     6. If that fails: returns NULL (out of memory)
//   Block header format (16 bytes):
//     [0:4]  far pointer to previous block
//     [4:8]  far pointer to next block
//     [8:12] far pointer to free list (prev)
//     [12:16] far pointer to free list (next)
//     [16:20] block size
//     [20:24] free space offset
//     [24:28] free space limit

// Borland RTL — FreeListCarve @ 1000:43f5 (FUN_1000_43f5); linked, not
//   authored
//   Large function (~40 lines). The free-list carve: returns a block to
//   the free list, handling block coalescing (merging adjacent free
//   blocks) and updating the free list linked list pointers.

// Borland RTL — Msize @ 1000:445d (FUN_1000_445d); linked, not authored
//   Block size query: returns the size of an allocated heap block. Reads
//   from the block header at offset -4.

// Borland RTL — free @ 1000:4473 (FUN_1000_4473); linked, not authored
//   The free core. Returns a block to the heap.

// Borland RTL — GlobalAllocLock @ 1000:4533 (FUN_1000_4533); linked, not
//   authored
//   GLOBALALLOC+GLOBALLOCK (old label "LOCALALLOC wrapper" wrong).

// Borland RTL — GlobalUnlockFree @ 1000:456d (FUN_1000_456d); linked,
//   not authored
//   GLOBALHANDLE+unlock+free (old label "LOCALFREE wrapper" wrong).

// Borland RTL — GlobalHandleSize @ 1000:4584 (FUN_1000_4584); linked,
//   not authored
//   GLOBALHANDLE+GLOBALSIZE (old label "_memavl" wrong).

// Borland RTL — MallocEntry @ 1000:4598 (FUN_1000_4598); linked, not
//   authored
//   malloc entry (old label "LOCALALLOC kernel call" wrong).

// Borland RTL — ReallocEntry @ 1000:45b4 (FUN_1000_45b4); linked, not
//   authored
//   realloc entry (old label "GLOBALALLOC kernel call" wrong).

// Borland RTL — CallocEntry @ 1000:45d6 (FUN_1000_45d6); linked, not
//   authored
//   calloc entry (old label "GLOBALFREE kernel call" wrong).

// Borland RTL — FreeEntry @ 1000:45f7 (FUN_1000_45f7); linked, not
//   authored
//   free entry (old label "__heap_walk" wrong).

// Borland RTL — AllocCoreWrap @ 1000:4614 (FUN_1000_4614); linked, not
//   authored
//   Alloc core wrapper (old label "_expand" wrong).

// Borland RTL — CallocCore @ 1000:465b (FUN_1000_465b); linked, not
//   authored
//   calloc core (old label "_freect" wrong).

// Borland RTL — FreeCoreWrap @ 1000:46e0 (FUN_1000_46e0); linked, not
//   authored
//   Free core wrapper (old label "_heapadd" wrong).

// Borland RTL — ReallocCore @ 1000:4712 (FUN_1000_4712); linked, not
//   authored
//   Realloc core (~50 lines): allocates new block, copies data, frees
//   old block if necessary (old label "_heapset" wrong).

// Borland RTL — FarWordCopy @ 1000:480f (FUN_1000_480f); linked, not
//   authored
//   The far word copy (old label "_heapmin" wrong).

// Borland RTL — PushByValue @ 1000:4831 (FUN_1000_4831); linked, not
//   authored
//   The push-by-value helper for struct arguments (old label "realloc"
//   wrong).


// ========================================================================
// SECTION 11: Exit, EH Hooks & Module Registration
// ========================================================================

// Borland RTL — ExitVecStub @ 1000:4986 (FUN_1000_4986); linked, not
//   authored
//   The empty exit-vector stub (old label "__GETDS" wrong).

// Borland RTL — ExitCore @ 1000:498b (FUN_1000_498b); linked, not
//   authored
//   Large function (~40 lines). Full application exit sequence:
//     1. Calls all registered DLL cleanup callbacks
//     2. Flushes and closes all open file handles
//     3. Calls RunExitTable (FUN_1000_0162) — the termination priority
//        table
//     4. Calls registered DLL post-exit callbacks
//     5. Calls FatalExit (FUN_1000_0106) — final DOS exit

// Borland RTL — exit @ 1000:4a0c (FUN_1000_4a0c); linked, not authored
//   `exit(code)`: calls ExitCore (FUN_1000_498b) with flag=0 (no DLL
//   cleanup). (Old label "_exit".)

// Borland RTL — ExitFlushOnly @ 1000:4a21 (FUN_1000_4a21); linked, not
//   authored
//   Flush-only exit: calls ExitCore (FUN_1000_498b) with flag=1 (DLL
//   cleanup). (Old label "_cexit".)

// Borland RTL — EhFrameInstall @ 1000:4a6b (FUN_1000_4a6b); linked, not
//   authored
//   The EH try-frame setup:
//     - Saves current exception handler chain
//     - Sets new handler from FrameHandler3 (FUN_1138_35cc)
//     - Initializes exception state to 0
//     - Uses CATCH() to establish the catch block

// Borland RTL — EhFrameUnwind @ 1000:4a8f (FUN_1000_4a8f); linked, not
//   authored
//   The EH rethrow/teardown:
//     - Checks if handler chain has changed
//     - If so, restores previous handler
//     - Calls FrameHandlerRestore (FUN_1138_273b) for stack unwinding
//     - Uses THROW() to propagate the exception
//   (The 4aa2 interior is the rethrow re-entry: its `lcall` resolves to
//   EhUnwindStack 1138:1a93, with FrameHandler3/FrameHandlerRestore
//   around it — wave-34 law.)


// ========================================================================
// SECTION 12: Runtime Error Handling & Utility
// ========================================================================

// Borland RTL — SignalIndex @ 1000:4b48 (FUN_1000_4b48); linked, not
//   authored
//   The signal-number index: scans SignalNumbers (DAT_1150_4c98) for the
//   given signal number. Returns index (0-5) or -1 if not found.
//   (The old "_fdevindex (find device handle)" label was wrong — the
//   scanned table is the signal table, not a device table.)

// Borland RTL — signal @ 1000:4b6f (FUN_1000_4b6f); linked, not authored
//   The signal handler setter (the Borland `signal()`): installs a
//   handler into SignalHandlers (DAT_1150_4c80+2*i). WinMain installs
//   the FPE handler here at startup. (The old "_fgetpos" label was
//   wrong — see the wave-9/30 law and the WinMain init step.)

// Borland RTL — DateStamp @ 1000:4daa (FUN_1000_4daa); linked, not
//   authored
//   Creates a timestamp string using format "%02d/%02d/%04d-%02d:%02d:%02d".
//   Uses DosGetDate (FUN_1000_5344) and DosGetTime (FUN_1000_535d).
//   Returns far pointer to the formatted timestamp at 0x8EBA.

// Borland RTL — ErrorLogAppend @ 1000:4e0c (FUN_1000_4e0c); linked, not
//   authored
//   The error-log appender. Creates or opens the error log file, writes
//   a timestamp and error message, then closes the file.

// Borland RTL — MultiTaskProbe @ 1000:4ec2 (FUN_1000_4ec2); linked, not
//   authored
//   The multi-task probe. Uses ENUMTASKWINDOWS to check if any windows
//   exist for the current task. Returns 0x1000 if no windows, 0x2000 if
//   windows exist. This determines whether to use MessageBox or log-file
//   for errors.

// Borland RTL — RtlErrorReport @ 1000:4ef9 (FUN_1000_4ef9); linked, not
//   authored
//   The RTL error reporter. Displays a runtime error message. Either:
//     - Shows a MessageBox with the error (if no log file configured)
//     - Writes to the error log file (if ErrorLogPathFar is set)
//   Extracts the module path for display in the message title.

// Borland RTL — FatalPrintExit @ 1000:4f92 (FUN_1000_4f92); linked, not
//   authored
//   Print + flush-exit: displays a runtime error via RtlErrorReport
//   (FUN_1000_4ef9), then calls ExitFlushOnly (FUN_1000_4a21) to
//   terminate the application.

// Borland RTL — FlushStub @ 1000:4fb4 (FUN_1000_4fb4); linked, not
//   authored
//   The empty flush stub. (The old "DLL init stub" gloss; the port shows
//   an empty flush hook.)

// Borland RTL — DosGetDate @ 1000:5344 (FUN_1000_5344); linked, not
//   authored
//   DOS AH=2Ah get date. (The old annotation had this id labeled
//   _dos_gettime — the port shows 5344 = get date, 535d = get time.)

// Borland RTL — DosGetTime @ 1000:535d (FUN_1000_535d); linked, not
//   authored
//   DOS AH=2Ch get time.
