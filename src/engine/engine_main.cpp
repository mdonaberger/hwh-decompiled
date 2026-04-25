/*
 * HH16.EXE — Engine Entry Point, Startup & C Runtime
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segment: 1000 (151 functions)
 *
 * This is the main executable module of Hollywood High. Segment 1000
 * contains the Win16 NE entry point, task initialization, module
 * registration, C runtime support (string/memory/float), Borland C++
 * exception handling, dynamic memory allocation, and error reporting.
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

// DAT_1150_0030 — Last runtime error code
// DAT_1150_0032 — System metrics: color depth flag (8 if VGA)
// DAT_1150_0034 — System metrics: display type index
// DAT_1150_0036 — System metrics: enhanced mode flag (1 if 386 enhanced)
// DAT_1150_0038 — Startup: ES register (instance data segment)
// DAT_1150_003a — Startup: DI register
// DAT_1150_003c — Startup: SI register
// DAT_1150_003e — Startup: BX register (cmdShow)
// DAT_1150_0040 — Startup: hInstance (current instance handle)
// DAT_1150_0042 — Windows version word (from INT 0x21, AH=30h)
// DAT_1150_0045 — Memory allocator flags
// DAT_1150_0049 — Module registration flag (0 = first instance)
// DAT_1150_00b8 — INITAPP error flag

// DAT_1150_114b — Base string: "AnimateIdle  a >things " (used as DS:0000 offset sentinel)
// DAT_1150_11da — String: "AppEventMessage" (application message identifier)
// DAT_1150_3bc5 — String: "GetSaveFileName" (common dialog reference)
// DAT_1150_3ea6 — Floating-point format string (for %e/%E specifiers)
// DAT_1150_3f1a — Floating-point format string (for %f specifier)
// DAT_1150_4a36 — Decimal separator character for printf
// DAT_1150_4bc6 — String: "Runtime Error: Stack Overflow"
// DAT_1150_4c30 — DLL registration count
// DAT_1150_4c32 — DLL registration callback (inittable)
// DAT_1150_4c36 — DLL pre-exit callback
// DAT_1150_4c3a — DLL post-exit callback
// DAT_1150_4c3e — DLL final cleanup flag
// DAT_1150_4c60/4c62 — Current module path (far pointer)
// DAT_1150_4c80 — Open file handle table (6 entries × 4 bytes)
// DAT_1150_4c98 — File handle character identifiers (6 bytes)
// DAT_1150_4dc4/4dc6 — Error log file path (far pointer)
// DAT_1150_4e58/4e5c/4e5e/4e60 — Thunk jump table entries
// DAT_1150_8e04 — strtok() internal state pointer
// DAT_1150_8e2c/8e2e — Yield callback (idle-time processing)
// DAT_1150_8e30/8e32 — Lock counter / semaphore


// ========================================================================
// SECTION 1: Entry Point & Application Startup
// ========================================================================

// entry @ 1000:0000 — WinMain / program entry point
//   Standard Win16 application startup. Called by the Windows kernel
//   after loading the NE executable.
//
//   Flow:
//     1. FUN_1138_0363(0) — Initialize Borland C++ runtime (heap, streams)
//     2. INITTASK() — Register task with Windows kernel
//     3. Store startup registers (ES, DI, SI, BX, hInstance)
//     4. Zero-initialize BSS segment (0x401C bytes at 0x4EB6)
//     5. WAITEVENT() — Wait for any pending events
//     6. INITAPP() — Initialize application instance
//     7. Check Windows flags (GETWINFLAGS) for:
//        - Bit 0: VGA color mode → set color_depth = 8
//        - Bit 10: 386 enhanced mode → set enhanced_flag = 1
//        - Bits 1-3: processor type → display_type
//     8. FUN_1000_011e() — Execute priority initialization table (ascending order)
//     9. FUN_1110_05be() — Register DLL modules / window classes
//    10. FUN_1000_4a0c() or FUN_1000_4a21() — Exit with INITTASK result
//    11. FUN_1000_0162() — Execute priority termination table (descending order)

// FUN_1000_000c @ 1000:000c — Duplicate entry point (same body as entry)
//   This is a second entry point at offset 0x000c. The body is identical
//   to the main entry — likely a Borland C++ linker artifact or
//   the C startup preamble that jumps to WinMain proper.

// FUN_1000_00f2 @ 1000:00f2 — Exit: run termination table
//   Calls FUN_1000_0162() which executes the termination priority table
//   in descending priority order. Used for clean application shutdown.

// FUN_1000_0104 @ 1000:0104 — No-op callback (DLL pre-termination stub)
//   Empty function. Registered as a DLL pre-exit callback placeholder.

// FUN_1000_0105 @ 1000:0105 — No-op callback (DLL post-termination stub)
//   Empty function. Registered as a DLL post-exit callback placeholder.

// FUN_1000_0106 @ 1000:0106 — Final application exit
//   Calls INT 0x21 (DOS), then FUN_1000_4a0c() to exit, then INT 0x21
//   again. This is the "terminate and stay resident" / DOS exit sequence.
//   The double INT 0x21 call ensures the application fully terminates
//   in both Windows and real mode.

// FUN_1000_011b @ 1000:011b — No-op near call
//   Empty function. Possibly a breakpoint or debugger placeholder.


// ========================================================================
// SECTION 2: Priority Initialization/Termination Tables
// ========================================================================

// FUN_1000_011e @ 1000:011e — Execute priority init table (ascending order)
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

// FUN_1000_0162 @ 1000:0162 — Execute priority termination table (descending order)
//   Same as FUN_1000_011e but selects the HIGHEST priority entry each
//   iteration. This implements #pragma exit — functions with higher
//   priority numbers run first during shutdown.


// ========================================================================
// SECTION 3: C Runtime — Formatted I/O (printf internals)
// ========================================================================

// FUN_1000_01a4 @ 1000:01a4 — Float-to-string bounds check
//   Validates the output buffer for printf float formatting. Sets
//   error code DAT_1150_0030 = 0x22 if the output would overflow
//   the buffer boundaries.
//   Parameters:
//     param_3 = 0 for %f format (uses buffer at 0x407e)
//     param_3 != 0 for %e/%E format (uses GetSaveFileName buffer)

// FUN_1000_025a @ 1000:025a — Strip trailing zeros (printf float)
//   Removes trailing '0' characters from the formatted float output.
//   Only strips if the character before the digit region is 'G' or 'g'
//   (i.e., %g format specifier). Walks backward from BX until a non-'0'
//   character or CX boundary is reached.

// FUN_1000_027e @ 1000:027e — printf float format engine (%e/%E/%f/%g/%G)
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

// FUN_1000_0427 @ 1000:0427 — No-op (printf integer stub)
//   Empty function. Placeholder for integer formatting path.

// FUN_1000_042c @ 1000:042c — printf scan/parse engine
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

// FUN_1000_0747 @ 1000:0747 — No-op (float round stub)
//   Empty function. Placeholder in the float formatting pipeline.

// FUN_1000_074f @ 1000:074f — Store formatted float result
//   Stores a formatted floating-point value based on format flags:
//     - bit 2 set: double precision → calls FUN_1000_01a4 with %e buffer
//     - bit 3 set: store raw 10-byte extended (Borland float format)
//     - otherwise: single precision → calls FUN_1000_01a4 with %f buffer

// FUN_1000_07ce @ 1000:07ce — printf format dispatch (jump table)
//   Dispatches to the appropriate format handler based on a jump table
//   at offset 0x7FE. The WARNING about unrecoverable jumptable
//   indicates Ghidra couldn't fully resolve the switch statement.
//   This is the main format specifier router (%d, %s, %f, %x, etc.)


// ========================================================================
// SECTION 4: C Runtime — Floating Point Math
// ========================================================================

// FUN_1000_09ec @ 1000:09ec — BCD (Binary Coded Decimal) digit packer
//   Converts a binary value (in DX) to packed BCD format. Used by
//   the extended precision float conversion routines.
//   Returns packed BCD in ES:DI and unpacked digits in AX.

// FUN_1000_0a0a @ 1000:0a0a — Extended precision float-to-BCD conversion
//   Converts a 10-byte Borland extended float to packed BCD digits.
//   Handles special cases:
//     - NaN / Infinity → fills with 0x99
//     - Zero → fills with 0
//   Uses FUN_1000_09ec repeatedly to pack each digit pair.
//   The result is stored as 9 bytes of BCD data with sign bit.

// FUN_1000_0cff @ 1000:0cff — pow2x / exp2 (2^x implementation)
//   Computes 2^x using x87 FPU instructions:
//     1. Multiply by log2(e) if base is e
//     2. Separate into integer and fraction parts via FSCALE
//     3. Compute 2^fraction via F2XM1 (x87 instruction for 2^x-1)
//     4. Recombine: result = 2^fraction * 2^integer
//   The constant 1.442695040888963 is 1/ln(2) = log2(e).

// FUN_1000_0dd8 @ 1000:0dd8 — Check float format type
//   Returns 1 if param_1 is 4 (float) or 5 (double), 0 otherwise.
//   Used by the printf engine to determine float argument size.

// FUN_1000_0e08 @ 1000:0e08 — printf rounding helper
//   Delegates to FUN_1000_1112 (exponent rounding).

// FUN_1000_0e18 @ 1000:0e18 — Raise floating-point exception
//   Triggers a runtime error for invalid float operations.
//   Sets error code DAT_1150_0030 = 0x21 (non-float) or 0x22 (float)
//   depending on the error type (param_1 values 2,3,4 = float).
//   Calls FUN_1000_32f7 (sprintf) and FUN_1000_4ef9 (error display).

// FUN_1000_0ed4 @ 1000:0ed4 — Extended float NaN/Inf handler
//   Checks if a float value is NaN or Infinity (exponent range 0x4007-0x4008).
//   If so, raises a float exception via FUN_1000_0e18 with type 3 or 4.
//   Otherwise, falls through to FUN_1000_0cff (pow2x) for normal computation.

// FUN_1000_1112 @ 1000:1112 — Exponent rounding for printf
//   Rounds a printf exponent value:
//     - Values outside [-0x1345, +0x1345] are clamped to 0
//     - Within range: rounds to nearest multiple of 4096 (>> 13)
//   This implements the "round to 4 digits" behavior for %e format.

// FUN_1000_11dd @ 1000:11dd — Float-to-int rounding
//   Rounds the x87 ST0 register to a 16-bit integer using ROUND().
//   Returns the rounded value as WORD. This is the (int) cast for
//   Borland's extended precision float format.


// ========================================================================
// SECTION 5: C Runtime — Memory & String Functions
// ========================================================================

// FUN_1000_120a @ 1000:120a — memcpy (far pointer variant)
//   Copies param_3 bytes from param_2 to param_1.
//   Handles odd alignment (copies odd byte first, then word-aligned).
//   Returns param_1. Standard C memcpy semantics.

// FUN_1000_1230 @ 1000:1230 — memset (far pointer variant)
//   Fills param_2 bytes at param_1 with byte param_3.
//   Handles odd alignment. Standard C memset semantics.

// FUN_1000_1258 @ 1000:1258 — _fmemset (far memset with swapped params)
//   Wrapper around FUN_1000_1230 (memset) with Borland parameter ordering.

// FUN_1000_127e @ 1000:127e — strrchr (far pointer variant)
//   Searches backward from end of string for character param_3.
//   Returns far pointer to last occurrence, or NULL.
//   Uses FUN_1000_15dc (strlen) to determine string length.

// FUN_1000_12cc @ 1000:12cc — strtok (far pointer variant)
//   Tokenizes string param_1 using delimiter set param_3.
//   Stores internal state in DAT_1150_8e04.
//   Standard C strtok semantics: NULL return on no more tokens.

// FUN_1000_1398 @ 1000:1398 — memcmp (far pointer variant)
//   Compares param_3 bytes of param_1 and param_2.
//   Returns difference of first non-matching bytes.
//   Standard C memcmp semantics.

// FUN_1000_13c2 @ 1000:13c2 — memcpy (alternate entry)
//   Second memcpy implementation — identical to FUN_1000_120a.
//   Possibly a compiler-generated duplicate for different calling conventions.

// FUN_1000_13e8 @ 1000:13e8 — memset (alternate entry)
//   Second memset implementation — identical to FUN_1000_1230.
//   Borland C++ generates both __cdecl and __fastcall variants.

// FUN_1000_1410 @ 1000:1410 — _fmemset (alternate entry)
//   Wrapper around FUN_1000_13e8 (second memset) with swapped params.

// FUN_1000_1436 @ 1000:1436 — memmove (far pointer variant)
//   Copies param_5 bytes from param_1 to param_3, handling overlap.
//   Detects overlap direction and copies forward or backward as needed.
//   Standard C memmove semantics. This is the overlap-safe copy.

// FUN_1000_148f @ 1000:148f — _fmemmove (far memmove with swapped params)
//   Wrapper around FUN_1000_1436 (memmove) with Borland parameter ordering.

// FUN_1000_14b6 @ 1000:14b6 — strcat (far pointer variant)
//   Appends string param_2 to the end of param_1.
//   Scans param_1 for null terminator, then copies param_2.
//   Returns param_1. Standard C strcat semantics.

// FUN_1000_14f8 @ 1000:14f8 — strchr (far pointer variant)
//   Searches string param_1 for character param_2.
//   Returns far pointer to first occurrence, or NULL.
//   Standard C strchr semantics.

// FUN_1000_153a @ 1000:153a — strcmp (far pointer variant)
//   Compares two far strings character by character.
//   Returns <0, 0, or >0. Standard C strcmp semantics.

// FUN_1000_156c @ 1000:156c — strcpy (far pointer variant)
//   Copies string param_2 to param_1 including null terminator.
//   Returns param_1. Standard C strcpy semantics.

// FUN_1000_1598 @ 1000:1598 — strcspn (far pointer variant)
//   Returns the length of the initial segment of param_1 that does
//   NOT contain any characters from param_2.
//   Standard C strcspn semantics.

// FUN_1000_15dc @ 1000:15dc — strlen (far pointer variant)
//   Returns the length of the far string param_1.
//   Standard C strlen semantics.

// FUN_1000_1600 @ 1000:1600 — strncat (far pointer variant)
//   Appends at most param_3 characters from param_2 to param_1.
//   Standard C strncat semantics.

// FUN_1000_1634 @ 1000:1634 — strncmp (far pointer variant)
//   Compares at most param_3 characters of two far strings.
//   Standard C strncmp semantics.

// FUN_1000_16a2 @ 1000:16a2 — strncpy (far pointer variant)
//   Copies at most param_3 characters from param_2 to param_1.
//   Pads with nulls if source is shorter than param_3.
//   Standard C strncpy semantics.

// FUN_1000_1767 @ 1000:1767 — _fstrdup (far string duplicate)
//   Duplicates a far string by allocating memory and copying.

// FUN_1000_178c @ 1000:178c — _fstricmp (far case-insensitive compare)
//   Case-insensitive string comparison. toupper/tolower conversion.

// FUN_1000_17ab @ 1000:17ab — _fstrlwr (far string to lowercase)
//   Converts all characters in string to lowercase in-place.

// FUN_1000_17ca @ 1000:17ca — _fstrupr (far string to uppercase)
//   Converts all characters in string to uppercase in-place.

// FUN_1000_17e9 @ 1000:17e9 — _fstrnset (far string set N chars)
//   Sets first param_3 characters of param_1 to param_2.

// FUN_1000_1808 @ 1000:1808 — _fstrrev (far string reverse)
//   Reverses the characters in a string in-place.

// FUN_1000_1827 @ 1000:1827 — _fstrset (far string set all chars)
//   Sets all characters of param_1 to param_2.

// FUN_1000_185a @ 1000:185a — _fstrspn (far string span)
//   Returns length of initial segment of param_1 consisting entirely
//   of characters from param_2. Standard C strspn semantics.

// FUN_1000_189a @ 1000:189a — strstr (far pointer variant)
//   Finds first occurrence of param_2 (substring) in param_1.
//   Standard C strstr semantics.

// FUN_1000_18cd @ 1000:18cd — _fstrtol (far string to long)
//   Large function (~65 lines). Converts string to long integer.
//   Handles sign, base detection (0x for hex, 0 for octal), and
//   overflow detection. Standard C strtol semantics.


// ========================================================================
// SECTION 6: C Runtime — File I/O
// ========================================================================

// FUN_1000_1994 @ 1000:1994 — fopen / open file
//   Opens a file using Win16 API. Sets up file handle in the
//   internal table at DAT_1150_4c80.

// FUN_1000_1a11 @ 1000:1a11 — fprintf / formatted file write
//   Large function (~55 lines). Writes formatted output to a file
//   using FUN_1000_042c (printf engine) with a file-write callback.

// FUN_1000_1b2b @ 1000:1b2b — fscanf / formatted file read
//   Large function (~50 lines). Reads formatted input from a file.

// FUN_1000_1c22 @ 1000:1c22 — printf / formatted console output
//   Writes formatted output to standard output using the printf engine.

// FUN_1000_1c76 @ 1000:1c76 — sprintf / formatted string write
//   Writes formatted output to a string buffer.

// FUN_1000_1cce @ 1000:1cce — vprintf / va_list console output
//   Variable-argument version of printf.

// FUN_1000_1ce6 @ 1000:1ce6 — vsprintf / va_list string write
//   Variable-argument version of sprintf.

// FUN_1000_1e7c @ 1000:1e7c — _dos_getdiskfree (disk space query)
//   Wraps Win16 GetDiskFreeSpace to get disk geometry information.

// FUN_1000_1e9a @ 1000:1e9a — _dos_getdrive (current drive)
//   Returns the current DOS drive number.

// FUN_1000_1ed8 @ 1000:1ed8 — _dos_setdrive (set current drive)
//   Sets the current DOS drive and returns total number of drives.

// FUN_1000_1eec @ 1000:1eec — _dos_getfileattr (get file attributes)
//   Returns DOS file attributes for the specified path.

// FUN_1000_1f04 @ 1000:1f04 — open (low-level file open)
//   Large function (~20 lines). Opens a file with DOS INT 0x21/AH=3Dh.
//   Handles mode flags (read, write, read-write, create, truncate).

// FUN_1000_1f52 @ 1000:1f52 — _fstrerror (string error message)
//   Returns a string describing the given error number.

// FUN_1000_1f66 @ 1000:1f66 — sopen (shared file open)
//   Opens a file with sharing flags. Wraps FUN_1000_1f04 (open)
//   with additional share/access mode handling.

// FUN_1000_1f81 @ 1000:1f81 — sprintf (string formatted write, full)
//   Large function (~340 lines). Full implementation of sprintf
//   that handles all format specifiers. Uses FUN_1000_042c for
//   format parsing and FUN_1000_027e for float formatting.


// ========================================================================
// SECTION 7: C Runtime — File Handle Table Management
// ========================================================================

// FUN_1000_2452 @ 1000:2452 — _close (close file handle)
//   Closes a file handle and clears its entry in the handle table.

// FUN_1000_2459 @ 1000:2459 — _commit (flush file to disk)
//   Flushes file buffers using DOS INT 0x21/AH=68h.

// FUN_1000_2462 @ 1000:2462 — _eof (test end-of-file)
//   Returns 1 if the file position is at EOF, 0 otherwise.

// FUN_1000_246a @ 1000:246a — _filelength (get file size)
//   Returns the size of the file in bytes using DOS INT 0x21/AH=42h.

// FUN_1000_2484 @ 1000:2484 — _getftime (get file timestamp)
//   Returns the file's last-modified date and time.

// FUN_1000_2491 @ 1000:2491 — _lseek (seek in file)
//   Moves file read/write pointer. Uses DOS INT 0x21/AH=42h.

// FUN_1000_249a @ 1000:249a — _read (read from file)
//   Reads bytes from file into buffer. Uses DOS INT 0x21/AH=3Fh.

// FUN_1000_24ce @ 1000:24ce — _write (write to file)
//   Large function (~400 lines!). Writes bytes to file using DOS
//   INT 0x21/AH=40h. The large size suggests it handles text-mode
//   translation (CR→CRLF expansion) and buffered I/O.


// ========================================================================
// SECTION 8: C Runtime — Misc Internal Helpers
// ========================================================================

// FUN_1000_292c @ 1000:292c — Full printf engine (with file I/O)
//   Large function (~50 lines). Complete printf implementation that
//   handles all format specifiers and writes to a file.

// FUN_1000_2a5a @ 1000:2a5a — scanf format parser
//   Parses scanf-style format strings for input conversion.

// FUN_1000_2b38 @ 1000:2b38 — sscanf (string scanf)
//   Reads formatted input from a string buffer.

// FUN_1000_2db4 @ 1000:2db4 — _fstrnicmp (far case-insensitive compare N)
//   Case-insensitive comparison of first N characters.

// FUN_1000_2dd8 @ 1000:2dd8 — scanf (console formatted input)
//   Large function (~65 lines). Reads formatted input from stdin.

// FUN_1000_2f82 @ 1000:2f82 — long double to string conversion
//   Large function (~100 lines). Converts a Borland 10-byte extended
//   float to a decimal string representation. Handles normalization,
//   digit extraction, and exponent calculation.

// FUN_1000_32f7 @ 1000:32f7 — sprintf (minimal, inline)
//   Minimal sprintf for internal runtime use. Writes formatted
//   output to a stack buffer.

// FUN_1000_3344 @ 1000:3344 — Float normalization helper
//   Normalizes a floating-point value for printf output.

// FUN_1000_336e @ 1000:336e — Float multiply helper
//   Multiplies two float values during printf conversion.

// FUN_1000_33cc @ 1000:33cc — Float division helper
//   Large function (~90 lines). Divides float values for decimal
//   digit extraction during printf %f conversion.

// FUN_1000_357a @ 1000:357a — _chmod (change file mode)
//   Changes DOS file attributes using INT 0x21/AH=43h.

// FUN_1000_359e @ 1000:359e — _close (close file, handle cleanup)
//   Closes file and removes handle from internal table.

// FUN_1000_35d6 @ 1000:35d6 — _creat (create file)
//   Creates a new file with specified attributes.

// FUN_1000_35f5 @ 1000:35f5 — _dup (duplicate file handle)
//   Duplicates a file handle using DOS INT 0x21/AH=45h.

// FUN_1000_360b @ 1000:360b — _open (low-level file open)
//   Large function (~90 lines). Full implementation of the low-level
//   open() function. Handles file creation, sharing modes, and
//   handle table management.

// FUN_1000_379a @ 1000:379a — sscanf (variable-argument version)
//   Reads formatted input from string with va_list.

// FUN_1000_3808 @ 1000:3808 — fputs (write string to file)
//   Writes a string to the specified file handle.

// FUN_1000_3890 @ 1000:3890 — fgets (read string from file)
//   Reads a line from the specified file handle.

// FUN_1000_392a @ 1000:392a — puts (write string to stdout)
//   Writes a string followed by newline to stdout.

// FUN_1000_395c @ 1000:395c — freopen (reopen file with new stream)
//   Closes and reopens a file stream with a new path/mode.

// FUN_1000_397d @ 1000:397d — setvbuf (set stream buffering)
//   Large function (~50 lines). Controls buffering mode for a stream.

// FUN_1000_3a24 @ 1000:3a24 — fclose (close stream)
//   Flushes and closes a file stream.

// FUN_1000_3a42 @ 1000:3a42 — fflush (flush stream buffers)
//   Flushes pending output to disk for the specified stream.

// FUN_1000_3a9a @ 1000:3a9a — fread (read from stream)
//   Large function (~70 lines). Reads blocks of data from stream
//   into buffer. Handles text-mode CR stripping.

// FUN_1000_3b1a @ 1000:3b1a — _creat (create file, simplified)
//   Creates a file using DOS services.

// FUN_1000_3b3a @ 1000:3b3a — _tempnam (generate temp filename)
//   Generates a unique temporary filename using the DOS temp path.

// FUN_1000_3b69 @ 1000:3b69 — fwrite (write to stream)
//   Large function (~210 lines). Writes blocks of data from buffer
//   to stream. Handles text-mode CRLF expansion. Very large because
//   Borland's implementation includes buffered write optimization.

// FUN_1000_3d10 @ 1000:3d10 — atol (string to long)
//   Converts a string to a long integer. Skips whitespace,
//   handles sign, reads decimal digits.


// ========================================================================
// SECTION 9: Thunk Jump Table & Indirect Calls
// ========================================================================

// thunk_FUN_1000_027e @ 1000:3e26 — Thunk: printf float format
//   Indirect jump through DAT_1150_4e58. Borland uses these thunks
//   for runtime-linkable format handler dispatch.

// thunk_FUN_1000_042c @ 1000:3e2a — Thunk: printf scan engine
//   Indirect jump through DAT_1150_4e5c.

// thunk_FUN_1000_074f @ 1000:3e2e — Thunk: float store
//   Indirect jump through DAT_1150_4e5e.

// thunk_FUN_1000_0747 @ 1000:3e32 — Thunk: float round
//   Indirect jump through DAT_1150_4e60.


// ========================================================================
// SECTION 10: Dynamic Memory Allocation (Borland Heap)
// ========================================================================

// FUN_1000_40be @ 1000:40be — heap_check (verify heap integrity)
//   Delegates to FUN_1000_45f7 (heap walk) to validate the heap.

// FUN_1000_40d8 @ 1000:40d8 — heap_check_node (verify single node)
//   Wrapper around FUN_1000_40be (heap_check).

// FUN_1000_4134 @ 1000:4134 — __heap_del (heap delete/release)
//   Calls FUN_1000_45f7 (heap walk) on DAT_1150_8e30/8e32 if non-zero,
//   then clears the pointer. Releases a heap block back to the system.

// FUN_1000_415e @ 1000:415e — malloc (memory allocate)
//   Allocates param_1 bytes from the Borland heap. If the initial
//   allocation fails, calls the _new_handler (DAT_1150_8e2c) and retries.
//   If param_1 is 0, adjusts to 1 (minimum allocation).

// FUN_1000_41b4 @ 1000:41b4 — _new (C++ operator new)
//   Wrapper around FUN_1000_415e (malloc). C++ new operator.

// FUN_1000_41cb @ 1000:41cb — __stackcheck (stack overflow detection)
//   Checks if the stack has overflowed. Compares current stack pointer
//   against the stack limit. If overflow detected, calls FUN_1000_4f92
//   with "Runtime Error: Stack Overflow" message.
//   This function is called at the entry of nearly every function in
//   segments 1018+ (visible as the "s_AnimateIdle" sentinel check).

// FUN_1000_41fe @ 1000:41fe — __getstacklimit (get stack base)
//   Returns the current stack limit via func_0x100041f4().
//   Used by __stackcheck to determine if stack space is sufficient.

// FUN_1000_4263 @ 1000:4263 — __malloc_helper (heap block allocator)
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

// FUN_1000_43f5 @ 1000:43f5 — __heap_free (release heap block)
//   Large function (~40 lines). Returns a block to the free list.
//   Handles block coalescing (merging adjacent free blocks).
//   Updates the free list linked list pointers.

// FUN_1000_445d @ 1000:445d — _msize (get allocation size)
//   Returns the size of an allocated heap block. Reads from the
//   block header at offset -4.

// FUN_1000_4473 @ 1000:4473 — free (memory deallocate)
//   Returns a block to the heap. Calls __heap_free.

// FUN_1000_4533 @ 1000:4533 — LOCALALLOC wrapper (Win16 local heap alloc)
//   Allocates from the local heap using the Win16 LOCALALLOC API.

// FUN_1000_456d @ 1000:456d — LOCALFREE wrapper (Win16 local heap free)
//   Frees a block from the Win16 local heap.

// FUN_1000_4584 @ 1000:4584 — _memavl (get available memory)
//   Returns the amount of available heap memory.

// FUN_1000_4598 @ 1000:4598 — LOCALALLOC (Win16 kernel call)
//   Direct call to Win16 LOCALALLOC for small allocations (< 0xFFF0).

// FUN_1000_45b4 @ 1000:45b4 — GLOBALALLOC (Win16 kernel call)
//   Direct call to Win16 GLOBALALLOC for large allocations.

// FUN_1000_45d6 @ 1000:45d6 — GLOBALFREE (Win16 kernel call)
//   Frees a global memory block.

// FUN_1000_45f7 @ 1000:45f7 — __heap_walk (heap traversal)
//   Walks the heap block list for integrity checking.

// FUN_1000_4614 @ 1000:4614 — _expand (resize in-place)
//   Attempts to resize a heap block without moving it.

// FUN_1000_465b @ 1000:465b — _freect (free count for size)
//   Returns how many blocks of the given size can be allocated.

// FUN_1000_46e0 @ 1000:46e0 — _heapadd (add memory to heap)
//   Adds a block of memory to the runtime heap.

// FUN_1000_4712 @ 1000:4712 — _heapset (fill free blocks)
//   Fills free heap blocks with a sentinel value for debugging.

// FUN_1000_480f @ 1000:480f — _heapmin (minimize heap)
//   Returns unused heap memory to the operating system.

// FUN_1000_4831 @ 1000:4831 — realloc (resize allocation)
//   Large function (~50 lines). Resizes a heap allocation. Allocates
//   new block, copies data, frees old block if necessary.


// ========================================================================
// SECTION 11: Module Registration & DLL Management
// ========================================================================

// FUN_1000_4986 @ 1000:4986 — __GETDS (get data segment)
//   Returns the current data segment register value.
//   Used in far functions to set up DS for data access.

// FUN_1000_498b @ 1000:498b — __exit (exit with cleanup)
//   Large function (~40 lines). Full application exit sequence:
//     1. Calls all registered DLL cleanup callbacks
//     2. Flushes and closes all open file handles
//     3. Calls the termination priority table
//     4. Calls registered DLL post-exit callbacks
//     5. Calls FUN_1000_0106 (final DOS exit)

// FUN_1000_4a0c @ 1000:4a0c — _exit (exit without cleanup)
//   Calls FUN_1000_498b (full exit) with flag=0 (no DLL cleanup).

// FUN_1000_4a21 @ 1000:4a21 — _cexit (exit with DLL cleanup)
//   Calls FUN_1000_498b (full exit) with flag=1 (DLL cleanup).

// FUN_1000_4a6b @ 1000:4a6b — __CXXExceptionHandlerSetup
//   Sets up C++ exception handling for a function:
//     - Saves current exception handler chain
//     - Sets new handler from FUN_1138_35cc
//     - Initializes exception state to 0
//     - Uses CATCH() to establish the catch block

// FUN_1000_4a8f @ 1000:4a8f — __CXXExceptionUnwind
//   C++ exception unwinding:
//     - Checks if handler chain has changed
//     - If so, restores previous handler
//     - Calls FUN_1138_273b for stack unwinding
//     - Uses THROW() to propagate the exception


// ========================================================================
// SECTION 12: Runtime Error Handling & Utility
// ========================================================================

// FUN_1000_4b48 @ 1000:4b48 — _fdevindex (find device handle)
//   Searches the 6-entry file handle table (DAT_1150_4c98) for the
//   given device character. Returns index (0-5) or -1 if not found.

// FUN_1000_4b6f @ 1000:4b6f — _fgetpos (get file position)
//   Gets the current position in a file stream. Returns -1 and sets
//   error code 0x13 if the handle is not found in the device table.

// FUN_1000_4daa @ 1000:4daa — __timestamp (generate date/time string)
//   Creates a timestamp string using format "%02d/%02d/%04d-%02d:%02d:%02d".
//   Uses FUN_1000_5344 (get time) and FUN_1000_535d (get date).
//   Returns far pointer to the formatted timestamp at 0x8EBA.

// FUN_1000_4e0c @ 1000:4e0c — __logerror (write error to log file)
//   Creates or opens the error log file, writes a timestamp and
//   error message, then closes the file.

// FUN_1000_4ec2 @ 1000:4ec2 — __getexedialog (check for EXE dialogs)
//   Uses ENUMTASKWINDOWS to check if any windows exist for the
//   current task. Returns 0x1000 if no windows, 0x2000 if windows exist.
//   This determines whether to use MessageBox or log-file for errors.

// FUN_1000_4ef9 @ 1000:4ef9 — __runtimeerror (display runtime error)
//   Displays a runtime error message. Either:
//     - Shows a MessageBox with the error (if no log file configured)
//     - Writes to the error log file (if DAT_1150_4dc4 is set)
//   Extracts the module path for display in the message title.

// FUN_1000_4f92 @ 1000:4f92 — __fatalerror (fatal error + exit)
//   Displays a runtime error via FUN_1000_4ef9, then calls
//   FUN_1000_4a21 (_cexit) to terminate the application.

// FUN_1000_4fb4 @ 1000:4fb4 — No-op (DLL init stub)
//   Empty function. Registered as a DLL initialization callback.

// FUN_1000_5344 @ 1000:5344 — _dos_gettime (get DOS time)
//   Returns the current time via DOS INT 0x21/AH=2Ch.

// FUN_1000_535d @ 1000:535d — _dos_getdate (get DOS date)
//   Returns the current date via DOS INT 0x21/AH=2Ah.
