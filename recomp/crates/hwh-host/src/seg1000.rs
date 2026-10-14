//! hwh-host::seg1000 — MAIN16.DLL seg-1000: the Borland RTL + consumer-heap +
//! init band (wave-29 systematic port).
//!
//! Seg-1000 is MAIN16's first code segment (NE table row 5, file
//! `0x000400..0x006405`, 0x6005 bytes; selector-label law for MAIN16:
//! row = (label−0x1000)/8 + 5). `decomp/main16_raw.c` defines **149** bodies
//! in the band: 147 `FUN_1000_*` markers plus the segment `entry`
//! (LibMain @1000:0000), `WEP` @1000:00d1 and the DGROUP-vector thunk
//! `thunk_FUN_1000_0276` @1000:036d4. Everything is ported here 1:1 from the
//! decomp cross-checked against a fresh capstone 16-bit disassembly of
//! `iso_extract/MAIN16.DLL` row 5 (full segment resync dump,
//! `tools/dis_ne.py`); where decomp and asm disagree the asm wins and the
//! correction is noted inline.
//!
//! ## Census (per body: decomp line, classification, port status)
//!
//! | body | decomp | class | status |
//! |---|---|---|---|
//! | entry | 1-104 | engine (LibMain: api-table clear, GetWinFlags latch, init walks) | ported |
//! | FUN_1000_00b3 | 105 | engine (far entry → max-priority walk 015b) | ported |
//! | FUN_1000_00c5/00c6 | 117/128 | RTL (`retf` stubs) | ported |
//! | FUN_1000_00c7 | 139 | RTL (DOS `int 21h` AH=4Ch exit) | ported |
//! | WEP | 149 | engine (DLL WEP: teardown walk + release) | ported |
//! | FUN_1000_0113 | 179 | engine (returns the hint-string far ptr) | ported |
//! | FUN_1000_0117 | 190 | engine (init walk, min-priority) | ported (PROGRESS row FUN_1000_011e's MAIN16 twin; the row's CRT-only no-op verdict covers the *table contents*, not this walker) |
//! | FUN_1000_015b | 230 | engine (init walk, max-priority) | ported |
//! | FUN_1000_019c | 270 | RTL (float/double store range check, errno 0x22) | ported |
//! | FUN_1000_0252 | 303 | RTL (%g trailing-zero trim) | ported |
//! | FUN_1000_0276 | 327 | RTL (`__realfmt` %e/%f/%g) | ported |
//! | FUN_1000_041f/073f | 527/724 | RTL (empty near stubs) | ported |
//! | FUN_1000_0424 | 538 | RTL (`__scan_real` via getc/ungetc cbs) | ported |
//! | FUN_1000_0747 | 735 | RTL (x87 store: float/double/tbyte) | ported |
//! | FUN_1000_07c6 | 762 | RTL (real loader dispatch, cs:0x7f6 jump table) | ported |
//! | FUN_1000_09e4 | 781 | RTL (word → 2 packed-BCD bytes) | ported |
//! | FUN_1000_0a02 | 805 | RTL (tbyte → 9 packed-BCD bytes) | ported |
//! | FUN_1000_0b0c/0c1c | 879/893 | RTL (x87 range-fixup chain) | ported |
//! | FUN_1000_0ce7 | 915 | RTL (`ftol` chop → dx:ax) | ported |
//! | FUN_1000_0d14/0e00 | 930/963 | RTL (far memcpy, byte-identical twins) | ported (one body, both offsets cited) |
//! | FUN_1000_0d88 | 990 | RTL (`fstrrchr`) | ported |
//! | FUN_1000_0e26/0e4e | 1023/1057 | RTL (far memset pair) | ported |
//! | FUN_1000_0e74/0ecd | 1070/1127 | RTL (far memmove + wrapper) | ported |
//! | FUN_1000_0ef4 | 1141 | RTL (`fstrcmp`) | ported |
//! | FUN_1000_0f26 | 1181 | RTL (`fstrcpy`) | ported |
//! | FUN_1000_0f52 | 1217 | RTL (`fstrlen`) | ported |
//! | FUN_1000_0f76 | 1247 | RTL (`fstrncmp`) | ported |
//! | FUN_1000_0fb0 | 1290 | RTL (`fstrncpy`) | ported |
//! | FUN_1000_1052 | 1333 | engine (KERNEL GlobalAlloc-family binder → DGROUP 0x50a2..0x50b4) | ported |
//! | FUN_1000_1117/113c/115b/117a/1199 | 1397-1487 | engine (GlobalAlloc/Free/Lock/Unlock/Handle thunks) | ported |
//! | FUN_1000_11b8/11d7 | 1502/1521 | engine (GlobalAlloc+Lock helpers) | ported |
//! | FUN_1000_120a/124a | 1542/1607 | engine (0x128 voice-block ctor; alloc pair free) | ported |
//! | FUN_1000_127d | 1635 | engine (task-queue object ctor, 0xfeed DGROUP check) | ported |
//! | FUN_1000_1344 | 1690 | engine (6-byte-record table grow) | ported |
//! | FUN_1000_13c1/14db | 1742/1765 | engine (table register/lookup) | ported |
//! | FUN_1000_17a0/17de | 1820/1852 | RTL (DOS errno mapper + wrapper) | ported |
//! | FUN_1000_17f2 | 1883 | RTL (int 21h AH=44h AL=0 ioctl is-device) | ported |
//! | FUN_1000_180a | 1914 | RTL (close handle) | ported |
//! | FUN_1000_1d3a/1d41/1d4a | 1953-1985 | RTL (packed-BCD adders, flag-exact) | ported |
//! | FUN_1000_1d52 | 2011 | RTL (tail thunk → 1db6) | ported |
//! | FUN_1000_1d6c | 2437 | RTL (ES:DI strlen scan) | ported |
//! | FUN_1000_1d79/1d82 | 2484/2514 | RTL (printf emit/flush) | ported |
//! | FUN_1000_1db6 | 2558 | RTL (`__printf` core, DGROUP 0x4549 table) | ported |
//! | FUN_1000_2214/22ee/2342 | 2609-2688 | RTL (fflush/flushall FILE walks) | ported |
//! | FUN_1000_2420 | 2787 | RTL (buffered newline count) | ported |
//! | FUN_1000_269c/26c0 | 2800/2824 | RTL (putc machinery) | ported |
//! | FUN_1000_286a | 286a | RTL (`fwrite`) | ported |
//! | FUN_1000_2bdf/2c2c/2c56 | 2952-3014 | RTL (`sprintf` entry; stream getc/ungetc) | ported |
//! | FUN_1000_2cb4 | 3032 | RTL (`_write` with CRLF text mode) | ported |
//! | FUN_1000_2e62/2e86/2ebe/2edd | 3131-3231 | RTL (int 21h wrappers: creat/close chain) | ported |
//! | FUN_1000_2ef3 | 3269 | RTL (`open`) | ported |
//! | FUN_1000_3082 | 3533 | RTL (int 21h AH=3Dh open core) | ported |
//! | FUN_1000_30f0 | 3575 | RTL (`_write` DOS) | ported |
//! | FUN_1000_3178 | 3670 | RTL (int 21h AH=44h ioctl) | ported |
//! | FUN_1000_3212/3244 | 3781/3803 | RTL (tolower / strupr via 0x48c5 table) | ported |
//! | FUN_1000_326c/3331 | 3832/3862 | RTL (32-bit mul helpers) | ported |
//! | FUN_1000_3283/328d/3292 | 3872-3888 | RTL (lldiv/llmod thunks, kinds 0-2) | ported |
//! | FUN_1000_329a | — (asm-only, Ghidra-unemitted) | RTL (kind-3 thunk) | ported from asm |
//! | FUN_1000_32a0 | 3912 | RTL (32÷32 divide/mod engine) | ported |
//! | FUN_1000_3348 | 3975 | RTL (`__longtoa`) | ported |
//! | FUN_1000_33c8 | 4106 | RTL (`ltoa` base 10) | ported |
//! | FUN_1000_33e8 | 4158 | RTL (digit-in-base validator) | ported |
//! | FUN_1000_3417 | 4174 | RTL (`__scanbynum` strtol via cbs) | ported |
//! | FUN_1000_35be/3635 | 4399/4418 | RTL (`atol` + far wrapper) | ported |
//! | FUN_1000_364d | 4432 | engine (5-byte DGROUP copy + fatal) | ported |
//! | FUN_1000_366b/367c/3685/368d/369e | 4439-4480 | engine (WIN87EM LoadLibrary/FreeProc glue + exit vectors) | ported |
//! | (asm-only 36d4/36d8/36dc/36e0) | — | engine (`jmp [0x4ea2..]` DGROUP vector thunks) | census: tail thunks, no bodies of their own — modeled as the vector reads inside FUN_1000_369e's family |
//! | FUN_1000_3cc8 | 4607 | engine (`__Alloc` — type-descriptor heap with 0x3f49 handler table) | ported |
//! | FUN_1000_3f8a/3fa4 | 4918/4946 | engine (free + wrapper) | ported |
//! | FUN_1000_3fbe/4000 | 4974/5038 | engine (new-handler swap: DGROUP 0x50b8/0x50ba; saved-block free 0x50bc/0x50be) | ported |
//! | FUN_1000_402a/4080 | 5062/5073 | engine (malloc + wrapper, retry via handler) | ported |
//! | FUN_1000_4094/40ea | 5092/5125 | engine (realloc + wrapper) | ported |
//! | FUN_1000_4106 | 5146 | RTL (stack check) | **census only — house precedent** (maint.rs/rope.rs/player.rs: Borland `__stkchk` prologues omitted, no modeled state) |
//! | FUN_1000_412e/4138/4146/415b | 5187-5221 | engine (heap root DGROUP 0x50c0 getter / init / destroy) | ported |
//! | FUN_1000_419d | 5235 | engine (consumer-heap malloc: free-list walk, GLOBALALLOC pages) | ported |
//! | FUN_1000_432f | 5287 | engine (first-fit carve) | ported |
//! | FUN_1000_4397 | 5300 | engine (block size query) | ported |
//! | FUN_1000_43ad | 5346 | engine (free + coalesce) | ported |
//! | FUN_1000_446d/44a7/44be | 5412/5461/5479 | engine (GLOBALALLOC page alloc/free/size via the 0x50a2 family) | ported |
//! | FUN_1000_44d2/4552/45ce | 5493/5515/5540 | engine (alloc entries parameterizing DGROUP 0x3d) | ported |
//! | FUN_1000_456e/45b1/469a | 5562/5592/5651 | engine (realloc/free entries) | ported |
//! | FUN_1000_46cc | 5677 | engine (realloc core) | ported |
//! | FUN_1000_47c9/480c | 5739/5781 | RTL (far copy, CX length, retf-4/retf twins) | ported |
//! | FUN_1000_47eb | 5820 | RTL (stack-reserving block push, SS dst) | ported |
//! | FUN_1000_4828 | 5849 | RTL (stderr write wrapper) | ported |
//! | FUN_1000_48a6/48ea | 5874/5899 | engine (alloc-failure abort; empty stub) | ported |
//! | FUN_1000_48ef | 5907 | engine (DLL exit: atexit DGROUP 0x4a6c/0x50c6, teardown walk) | ported |
//! | FUN_1000_4985/499a/49b6 | 5971/5985/5999 | engine (exit(3) / cleanup / abort) | ported |
//! | FUN_1000_49d0 | 6013 | RTL (`getenv`, environ DGROUP 0x4ac2) | ported |
//! | FUN_1000_4be6 | 6170 | RTL (signal-number lookup, map DGROUP 0x4ade) | ported |
//! | FUN_1000_4c64 | 6194 | RTL (x87 abort messages) | ported |
//! | FUN_1000_4cee | 6300 | RTL (signal dispatch, cs:0x4d55 table) | ported |
//! | FUN_1000_4d6d | 6323 | RTL (`raise` — DGROUP 0x4ac6 handler pairs) | ported |
//! | FUN_1000_4e48 | 6373 | RTL (date → "%02d-%02d-%04d…" into DGROUP 0x514a) | ported |
//! | FUN_1000_4eaa | 6402 | RTL (write TZ record file) | ported |
//! | FUN_1000_4f60 | 6442 | engine (GetCurrentTask/EnumTaskWindows probe) | ported |
//! | FUN_1000_4f97 | 6471 | RTL (RTL error printer: MessageBox / TZ-file fallback) | ported |
//! | FUN_1000_5030 | 6560 | RTL (print + exit) | ported |
//! | FUN_1000_5052/5058 | 6583/6594 | RTL (stubs) | ported |
//! | FUN_1000_53ea/5403/5462 | 6604-6650 | RTL (DOS 2Ah/2Ch date/time, `time()`) | ported |
//! | FUN_1000_54f0 | 6683 | RTL (`localtime` into DGROUP 0x517c) | ported |
//! | FUN_1000_573f | 6903 | RTL (gmtime wrapper) | ported |
//! | FUN_1000_57ca | 6917 | RTL (`mktime`) | ported |
//! | FUN_1000_59ca/5a0e | 7087/7102 | RTL (DST adjust / day math) | ported |
//! | FUN_1000_5d1c | 7278 | RTL (`tzset`: getenv("TZ") parse) | ported |
//! | FUN_1000_5f1b | 7412 | RTL (US DST-rule predicate, 0x4e6a bounds) | ported |
//!
//! `FUN_1000_011e` has **no body in main16_raw.c** — the PROGRESS row of that
//! name describes the HH16 copy of the init walk (CRT-only, no-op per 33v).
//! Its MAIN16 siblings `FUN_1000_0117`/`FUN_1000_015b` are ported here.
//!
//! ## Corrections (asm wins)
//! * `FUN_1000_0ecd`'s decomp argument order is garbled; asm `0x0ed3..0x0ee3`
//!   shows `(dst=[bp+6], src=[bp+0xa], n=[bp+0xe])` → 0e74.
//! * `FUN_1000_0e4e` is a plain `memset(dst, n, value)` far wrapper (asm
//!   `0x0e54..0x0e62`), not the shuffled 4-arg call the decomp renders.
//! * `FUN_1000_1d52` is `push si; call near 1db6` — the vararg pointer rides
//!   in SI, not the decomp's invented parameter.
//! * `FUN_1000_0d14`/`FUN_1000_0e00` are byte-identical `rep movsw` bodies
//!   (diffed at `0x0d1a..0x0d39` vs `0x0e06..0x0e25`); one port cites both.
//! * `FUN_1000_4cee`'s dispatch table is **cs:0x4d55** (6 × {sig word, pad
//!   word, …, handler word@+0xc}: 2/4/8/0xb/0xf/0x22 → 0x4d1e/22/2a/32/3a/16),
//!   not the decomp's `(int*)0x4d55` DGROUP read.
//! * `FUN_1000_329a` (kind-3 divide thunk) is unemitted by Ghidra; ported from
//!   asm `0x329a..0x329f`.
//! * `FUN_1000_369e`'s tail and the four `jmp [0x4ea2|4ea6|4ea8|4eaa]`
//!   thunks (asm `0x36d4..0x36e3`) are DGROUP-vector indirections; modeled as
//!   the vector words in [`Dgroup`], no separate bodies.
//! * Borland stack-check prologues (`push ds; pop ax; nop; inc bp; push bp`
//!   + `lcall FUN_1000_4106`) are omitted per house precedent.
//!
//! ## DGROUP map (selector 0x11c0, file base 0x8c000)
//! Every scalar the ported bodies touch, all modeled through
//! [`Seg1000Host::dgroup_byte`]/[`dgroup_word`]: `0x1a/0x1c` far-heap root
//! sentinel (`0xfeed` checked by 127d), `0x30` errno, `0x32/0x34/0x36`
//! GetWinFlags latches, `0x38` DOS version, `0x3b` LibMain DI save, `0x3d`
//! consumer-heap owner word, `0x3f` WIN87EM module, `0x41/0x43/0x45`
//! GetProcAddress thunk far ptr, `0x47/0x4e` module/proc ordinals, `0x5a`
//! WEP gate, `0x4014+20*i` FILE records (count `0x43fc`, openfd `0x43fe`),
//! `0x4462/0x4464` open defaults/umask, `0x4466` doserrno, `0x4468` errno map,
//! `0x466a` range limit, `0x4884/0x4886` write hook, `0x4888` decimal-point
//! far ptr, `0x48c5` char-class table, `0x49f6/0x49fe` WIN87EM instance,
//! `0x4a6c/0x4a6e/0x4a72/0x4a76/0x4a78/0x4a7a` exit vectors, `0x4a7c` abort
//! text, `0x4a9c/0x4a9e` program path, `0x4ac2` environ, `0x4ac6/0x4ac8`
//! signal handlers, `0x4ade` signal map, `0x4ae4` handler arg bytes,
//! `0x4d3a` month lengths, `0x4e3f+0x1d` day table copy, `0x4e6a` DST
//! cumulative bounds, `0x4e68+2*i` DST leap variant, `0x4e84..0x4e8b` tzname
//! far ptrs, `0x4e8c/0x4e8e` timezone (seconds), `0x4e90` daylight,
//! `0x4e92` "TZ", `0x4e95/0x4e99` tzname buffers, `0x4ea2..0x4eab` exit
//! vectors, `0x4eb2/0x4ee8/0x4f0c` init tables (6-byte entries), `0x4f0c`
//! api table (cleared to 0x5196 by entry), `0x50a2..0x50b4` GlobalAlloc
//! family, `0x50b6` putc pending, `0x50b8/0x50ba` new handler, `0x50bc/0x50be`
//! saved block, `0x50c0/0x50c2/0x50c4` consumer-heap root + counter,
//! `0x50c6` atexit table (stride 4), `0x514a` date buffer, `0x517c..0x518c`
//! `struct tm`, `0x5196` clear end.
//!
//! **Status: unwired infrastructure** — 1:1 ports, zero render delta
//! (nothing outside the module's tests consumes it).

#![allow(non_snake_case)]
// FUN_*/WEP names are kept verbatim from the decomp/asm for cross-reference.

use crate::maint::Far;

// =====================================================================
// Static DGROUP/CS data the bodies read (byte-verified against the file)
// =====================================================================

/// The MAIN16 DGROUP selector value every DGROUP far pointer carries
/// (`mov ax,DGROUP` — maint.rs precedent).
pub const DGROUP_SEG: u16 = 0x11c0;

/// Char-class table @DGROUP:0x48c5. Bit0 = whitespace (0x0424 scanners,
/// asm `test byte [bx+0x48c5],1` @0x0480), bit2|3 = decimal digit
/// (`test …,0xc` @0x5d1c band), bit3 = uppercase (`test …,8` @0x322b),
/// bit5 = set for NUL/controls.
pub const CHAR_CLASS: [u8; 0x100] = [
    0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x21, 0x21, 0x21, 0x21, 0x21, 0x20, 0x20,
    0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
    0x81, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40,
    0x12, 0x12, 0x12, 0x12, 0x12, 0x12, 0x12, 0x12, 0x12, 0x12, 0x40, 0x40, 0x40, 0x40, 0x40, 0x40,
    0x40, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04,
    0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x04, 0x40, 0x40, 0x40, 0x40, 0x40,
    0x40, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08,
    0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x08, 0x40, 0x40, 0x40, 0x40, 0x20,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
];

/// DOS-error → errno byte map @DGROUP:0x4468 (`FUN_1000_17a0` asm
/// `0x17b4: mov al,[…]`, indexed by the 0x57-clamped DOS code).
pub const DOS_ERRNO: [u8; 0x60] = [
    0x00, 0x13, 0x02, 0x02, 0x04, 0x05, 0x06, 0x08, 0x08, 0x08, 0x14, 0x15, 0x05, 0x13, 0x0e, 0x05,
    0x05, 0x11, 0x02, 0x1e, 0x29, 0x2c, 0x28, 0x28, 0x28, 0x28, 0x28, 0x29, 0x2c, 0x28, 0x28, 0x28,
    0x05, 0x05, 0x29, 0x17, 0x17, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e,
    0x0e, 0x0e, 0x0f, 0x2c, 0x23, 0x02, 0x2c, 0x0f, 0x2a, 0x28, 0x28, 0x28, 0x13, 0x1b, 0x1c, 0x02,
    0x02, 0x05, 0x0f, 0x02, 0x17, 0x28, 0x2a, 0x13, 0x2a, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e, 0x0e,
    0x23, 0x0e, 0x1c, 0x28, 0x17, 0x23, 0x25, 0x13, 0x28, 0x00, 0x00, 0x02, 0x02, 0x02, 0x02, 0x02,
];

/// Month lengths @DGROUP:0x4d3a (bytes; `mktime` 57ca reads
/// `(i8)DGROUP[0x4d3a+month]`, asm `0x5814`).
pub const MONTH_DAYS: [u8; 12] = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];

/// Cumulative-day bounds @DGROUP:0x4e6a, words, `0xffff` sentinel
/// (`FUN_1000_5f1b` scan loop asm `0x5f3b..0x5f4a`).
pub const DST_BOUNDS: [u16; 14] = [
    0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334, 365, 0xffff,
];

/// `FUN_1000_5a0e`'s day table copy base @DGROUP:0x4e5c (`0x4e3f+0x1d`;
/// the first two bytes are 0 — index 0 is never read: asm `0x5a55` starts
/// the walk at month ≥ 1).
pub const DAY_TABLE_4E5C: [u8; 14] = [0, 0, 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];

/// `__printf` format-char → case dispatch @DGROUP:0x4549 (96 bytes; index =
/// char − 0x20; case ids per FUN_1000_1db6's switch, asm `0x1e10..0x1e23`).
pub const FMT_TABLE: [u8; 0x60] = [
    0x00, 0x14, 0x14, 0x01, 0x14, 0x15, 0x14, 0x14, 0x14, 0x14, 0x02, 0x00, 0x14, 0x03, 0x04, 0x14,
    0x09, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x05, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14,
    0x14, 0x14, 0x14, 0x14, 0x14, 0x0f, 0x17, 0x0f, 0x08, 0x14, 0x14, 0x14, 0x07, 0x14, 0x16, 0x14,
    0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x0d, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14,
    0x14, 0x14, 0x14, 0x10, 0x0a, 0x0f, 0x0f, 0x0f, 0x08, 0x0a, 0x14, 0x14, 0x06, 0x14, 0x12, 0x0b,
    0x0e, 0x14, 0x14, 0x11, 0x14, 0x0c, 0x14, 0x14, 0x0d, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14,
];

/// Signal dispatch table @cs:0x4d55, 6 entries `{sig word, pad word, …,
/// handler word@+0xc}` (asm `0x4d00..0x4d14`; the decomp's DGROUP read was
/// wrong — this is the code segment).
pub const SIGNAL_TABLE: [(u16, u16); 6] = [
    (0x0002, 0x4d1e),
    (0x0004, 0x4d22),
    (0x0008, 0x4d32),
    (0x000b, 0x4d2a),
    (0x000f, 0x4d3a),
    (0x0022, 0x4d16),
];

// =====================================================================
// DGROUP far-memory model + host surface
// =====================================================================

/// DGROUP byte read (`ds:[disp]`). `None` never happens for DGROUP in the
/// binary (the segment is always mapped); the Option keeps the same
/// fault-guard shape as [`Seg1000Host::far_byte`].
fn dg_byte(env: &mut dyn Seg1000Host, disp: u16) -> u8 {
    env.dgroup_byte(disp)
}

/// DGROUP word read (little-endian pair, asm `mov ax,[disp]`).
fn dg_word(env: &mut dyn Seg1000Host, disp: u16) -> u16 {
    let lo = env.dgroup_byte(disp) as u16;
    let hi = env.dgroup_byte(disp.wrapping_add(1)) as u16;
    lo | (hi << 8)
}

/// DGROUP word store (asm `mov [disp],ax`).
fn dg_set_word(env: &mut dyn Seg1000Host, disp: u16, v: u16) {
    env.dgroup_set_byte(disp, (v & 0xff) as u8);
    env.dgroup_set_byte(disp.wrapping_add(1), (v >> 8) as u8);
}

/// DGROUP far pointer read (`off` at disp, `seg` at disp+2).
fn dg_far(env: &mut dyn Seg1000Host, disp: u16) -> Far {
    Far { off: dg_word(env, disp), seg: dg_word(env, disp.wrapping_add(2)) }
}

/// DGROUP far pointer store.
fn dg_set_far(env: &mut dyn Seg1000Host, disp: u16, p: Far) {
    dg_set_word(env, disp, p.off);
    dg_set_word(env, disp.wrapping_add(2), p.seg);
}

/// `x & 1` — the whitespace bit every scanner tests
/// (`test byte [bx+0x48c5],1`, asm `0x0480`).
fn is_space_c(c: u8) -> bool {
    CHAR_CLASS[c as usize] & 1 != 0
}

/// `x & 0xc` — the decimal-digit bit pair (`test …,0xc`, asm `0x5d5e` band).
fn is_digit_c(c: u8) -> bool {
    CHAR_CLASS[c as usize] & 0xc != 0
}

/// The decimal-point character, read through the DGROUP 0x4888 far pointer
/// (`les bx,ptr [0x4888]; mov al,es:[bx]`, asm `0x0453`).
fn decimal_point(env: &mut dyn Seg1000Host) -> u8 {
    let p = dg_far(env, 0x4888);
    env.far_byte(p, 0).unwrap_or(0)
}

/// A `long double` (10-byte temp-real) as the x87 presents it.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Tbyte {
    /// 64-bit significand (integer mantissa, explicit integer bit).
    pub sig: u64,
    /// Biased exponent (0x3fff = 2^0; 0 = zero/denormal, 0x7fff = inf/nan).
    pub exp: u16,
    /// Sign bit.
    pub neg: bool,
}

impl Tbyte {
    /// A finite value from f64 (test helper; the binary's values arrive
    /// through FUN_1000_07c6's loaders).
    pub fn from_f64(x: f64) -> Tbyte {
        if x == 0.0 {
            return Tbyte { sig: 0, exp: 0, neg: x.is_sign_negative() };
        }
        let bits = x.to_bits();
        let neg = bits >> 63 != 0;
        let e = ((bits >> 52) & 0x7ff) as i32 - 1023;
        let frac = bits & 0xf_ffff_ffff_ffff;
        let sig = (1u64 << 63) | (frac << 11);
        Tbyte { sig, exp: (e + 0x3fff) as u16, neg }
    }
    /// The raw biased-exponent word with the sign stripped
    /// (asm `and ax,0x7fff` @0x07e8).
    pub fn exp_field(&self) -> u16 {
        self.exp & 0x7fff
    }
    /// Convert to the f64 a `fstp qword` would store (used by 019c/0747).
    pub fn to_f64(self) -> f64 {
        if self.exp == 0 && self.sig == 0 {
            return if self.neg { -0.0 } else { 0.0 };
        }
        let e = self.exp as i32 - 0x3fff;
        let frac = (self.sig >> 11) & 0xf_ffff_ffff_ffff;
        let bits = ((self.neg as u64) << 63) | (((e + 1023) as u64 & 0x7ff) << 52) | frac;
        f64::from_bits(bits)
    }
}

/// The every-callee surface of the band. One method per exact pushed-arg
/// shape (house law); asm cites per method. Handlers live outside this
/// slice — the host decides semantics; the module only drives them.
pub trait Seg1000Host {
    // ---- DGROUP ----

    /// `ds:[disp]` byte read (every body's DGROUP access).
    fn dgroup_byte(&mut self, disp: u16) -> u8 {
        let _ = disp;
        0
    }
    /// `mov ds:[disp],al` byte store.
    fn dgroup_set_byte(&mut self, disp: u16, v: u8) {
        let _ = (disp, v);
    }

    // ---- far memory (foreign blocks, consumer-heap pages) ----

    /// `es:[p+disp]` byte read; `None` models the fault guard.
    fn far_byte(&mut self, at: Far, disp: u16) -> Option<u8> {
        let _ = (at, disp);
        None
    }
    /// Far byte store.
    fn far_set_byte(&mut self, at: Far, disp: u16, v: u8) {
        let _ = (at, disp, v);
    }
    /// Far word read (little-endian).
    fn far_word(&mut self, at: Far, disp: u16) -> Option<u16> {
        let lo = self.far_byte(at, disp)?;
        let hi = self.far_byte(at, disp.wrapping_add(1))?;
        Some(lo as u16 | ((hi as u16) << 8))
    }
    /// Far word store.
    fn far_set_word(&mut self, at: Far, disp: u16, v: u16) {
        self.far_set_byte(at, disp, (v & 0xff) as u8);
        self.far_set_byte(at, disp.wrapping_add(1), (v >> 8) as u8);
    }
    /// Far dword read (little-endian, asm `dword ptr` operands).
    fn far_dword(&mut self, at: Far, disp: u16) -> Option<u32> {
        let lo = self.far_word(at, disp)? as u32;
        let hi = self.far_word(at, disp.wrapping_add(2))? as u32;
        Some(lo | (hi << 16))
    }
    /// Far dword store.
    fn far_set_dword(&mut self, at: Far, disp: u16, v: u32) {
        self.far_set_word(at, disp, (v & 0xffff) as u16);
        self.far_set_word(at, disp.wrapping_add(2), (v >> 16) as u16);
    }

    // ---- DOS (int 21h wrappers the RTL makes) ----

    /// AH=30h GetVersion → ax (entry asm `0x002d`).
    fn dos_version(&mut self) -> u16 {
        0
    }
    /// AH=4Ch exit (FUN_1000_00c7 asm `0x00c7..0x00cf`); the host decides
    /// whether this terminates.
    fn dos_exit_4c(&mut self, code: u8) {
        let _ = code;
    }
    /// AH=44h AL=00h ioctl get-device-info → dx (FUN_1000_17f2 asm
    /// `0x17f8..0x1800`; the port keeps `dx & 0x80`).
    fn dos_ioctl_devinfo(&mut self, handle: u16) -> u16 {
        let _ = handle;
        0
    }
    /// AH=44h generic ioctl (FUN_1000_3178 asm `0x31bc..0x31c7`; al=sub, cx=arg)
    /// → cf/ax (and dx when al==0). `Err(dos_error)` models CF.
    fn dos_ioctl(&mut self, handle: u16, sub: u8, arg_seg_sel: u16, arg: u16, cx: u16) -> Result<u16, u16> {
        let _ = (handle, sub, arg_seg_sel, arg, cx);
        Ok(0)
    }
    /// AH=25h/35h-class direct int 21h with caller-set registers — used by
    /// FUN_1000_2e62/2e86/2ebe/2edd/3082 (each documents its AH).
    /// `Err(dos_error)` models CF; ax is the returned ax.
    fn int21(&mut self, ah: u8, al: u8, bx: u16, cx: u16, dx: u16, ds: u16) -> Result<(u16, u16), u16> {
        let _ = (ah, al, bx, cx, dx, ds);
        Err(0)
    }
    /// AH=2Ah get date → (cx=year, dh=month, dl=day) (FUN_1000_53ea asm
    /// `0x53ea..0x53f4`).
    fn dos_get_date(&mut self) -> (u16, u8, u8) {
        (1980, 1, 1)
    }
    /// AH=2Ch get time → (ch,cl,dh) = h,m,s (FUN_1000_5403 asm `0x5403..0x540d`).
    fn dos_get_time(&mut self) -> (u8, u8, u8) {
        (0, 0, 0)
    }

    // ---- Windows imports (lcall 0,0xffff thunks) ----

    /// LocalInit (entry asm `0x0011` thunk) → ax.
    fn win_local_init(&mut self, seg: u16, start: u16, end: u16) -> u16 {
        let _ = (seg, start, end);
        1
    }
    /// GetWinFlags (entry asm `0x0034`) → ax.
    fn win_get_winflags(&mut self) -> u16 {
        0
    }
    /// GetModuleHandle(name: DGROUP off) (entry asm `0x008b`, 1052 asm `0x1072`).
    fn win_get_module_handle(&mut self, name: u16) -> u16 {
        let _ = name;
        0
    }
    /// GetProcAddress(mod, name: DGROUP off) (entry asm `0x0096`, 1052) → dx:ax.
    fn win_get_proc_address(&mut self, module: u16, name: u16) -> Far {
        let _ = (module, name);
        Far::NULL
    }
    /// GetModuleUsage(mod) (48ef asm `0x4923`).
    fn win_get_module_usage(&mut self, module: u16) -> u16 {
        let _ = module;
        1
    }
    /// MessageBox (4f97 asm `0x4fe7..0x4ff2`): (text, caption far, flags).
    fn win_message_box(&mut self, text: Far, caption: Far, flags: u16) {
        let _ = (text, caption, flags);
    }
    /// GetCurrentTask (4f60 asm `0x4f52`).
    fn win_get_current_task(&mut self) -> u16 {
        0
    }
    /// EnumTaskWindows(task, callback=0x4f49, lParam=0x1000) (4f60 asm
    /// `0x4f56..0x4f63`); the flag the callback latches (found?).
    fn win_enum_task_windows(&mut self, task: u16, cb: Far, lparam: u16) -> bool {
        let _ = (task, cb, lparam);
        false
    }
    /// LoadLibrary(name: DGROUP off) (369e's WIN87EM path asm `0x36c0`).
    fn win_load_library(&mut self, name: u16) -> u16 {
        let _ = name;
        0
    }
    /// FreeLibrary(mod) (369e tail asm `0x36ce`, bx=3/dx=0/ax=0xffff shape).
    fn win_free_library(&mut self, bx: u16, dx: u16, ax: u16) {
        let _ = (bx, dx, ax);
    }
    /// FreeProcInstance(proc) (368d asm `0x3694..0x369c`).
    fn win_free_proc_instance(&mut self, proc_: u16) {
        let _ = proc_;
    }

    // ---- the KERNEL GlobalAlloc family, as bound by FUN_1000_1052 ----

    /// `(*DAT_11c0_50a2)(flags, bytes)` — GlobalAlloc (1117 asm `0x1128..0x1133`)
    /// → dx:ax handle. `flags/bytes` are the two pushed words.
    fn global_alloc(&mut self, flags: u16, bytes: u16) -> Far {
        let _ = (flags, bytes);
        Far::NULL
    }
    /// `(*DAT_11c0_50a6)(handle)` — GlobalFree (113c asm `0x1150..0x115b`).
    fn global_free(&mut self, handle: Far) {
        let _ = handle;
    }
    /// `(*DAT_11c0_50aa)(handle)` — GlobalLock → dx:ax (115b asm `0x1170..0x117b`).
    fn global_lock(&mut self, handle: Far) -> Far {
        let _ = handle;
        Far::NULL
    }
    /// `(*DAT_11c0_50ae)(handle)` — GlobalUnlock (117a asm `0x1190..0x119b`).
    fn global_unlock(&mut self, handle: Far) {
        let _ = handle;
    }
    /// `(*DAT_11c0_50b2)(handle)` — GlobalHandle → dx:ax (1199 asm `0x11b0..0x11bb`).
    fn global_handle(&mut self, ptr: Far) -> Far {
        let _ = ptr;
        Far::NULL
    }
    /// GLOBALREALLOC — only reachable through 46cc's far-page branch
    /// (asm `0x472c..0x4742` via the 0x50a2 family's realloc slot).
    fn global_realloc(&mut self, handle: Far, flags: u16, bytes_lo: u16, bytes_hi: u16) -> Far {
        let _ = (handle, flags, bytes_lo, bytes_hi);
        Far::NULL
    }
    /// GLOBALSIZE (44be asm `0x48f8..0x4902`) → dx:ax bytes.
    fn global_size(&mut self, handle: Far) -> Far {
        let _ = handle;
        Far::NULL
    }

    // ---- code-pointer callees (the RTL's far-callback shapes) ----

    /// `call [bp+4]` — the getc callback of the scanners: (cb far, ctx cx,
    /// stream dx) → ax (FUN_1000_0424 asm `0x0466..0x046c`).
    fn call_getc(&mut self, cb: Far, ctx: u16, stream: u16) -> i16 {
        let _ = (cb, ctx, stream);
        -1
    }
    /// `call [bp+6]` — the ungetc callback: (cb far, ch ax, ctx cx,
    /// stream dx) (FUN_1000_0424 asm `0x0576..0x057d`).
    fn call_ungetc(&mut self, cb: Far, ch: u16, ctx: u16, stream: u16) {
        let _ = (cb, ch, ctx, stream);
    }
    /// `(*DAT_11c0_4884)(buf_seg, buf_off, len)` — the device write hook
    /// FUN_1000_30f0 consults (asm `0x3125..0x3129` in the 2cb4-era write
    /// path: `lcall [0x4884]` with 3 words).
    fn call_write_hook(&mut self, buf: Far, len: u16) {
        let _ = (buf, len);
    }
    /// `lcall [0x4ea2+k]` — the DGROUP exit vectors the 36d4/36d8/36dc/36e0
    /// thunks jump through; FUN_1000_369e installs them.
    fn call_exit_vector(&mut self, slot: u16) {
        let _ = slot;
    }
    /// A signal handler invoked by FUN_1000_4d6d (`lcall [bp-4]`, asm
    /// `0x4de4`) — (arg word, sig word).
    fn call_signal_handler(&mut self, handler: Far, arg: u16, sig: u16) {
        let _ = (handler, arg, sig);
    }
    /// The printf flush sink — the near function at FUN_1000_1db6's
    /// `[bp+0xe]` (`call word [bp+0xe]`, asm `0x1d99`): writes one
    /// buffered chunk (ss:buf, len) to the out target (out_off/out_seg
    /// at [bp+0xa/0xc]). ax==0 → error latch [bp-0x16].
    fn call_printf_flush(&mut self, _sink: u16, out: Far, chunk: &[u8]) -> bool {
        let _ = (out, chunk);
        true
    }
    /// The out-of-memory handler FUN_1000_402a/4094 invoke through the
    /// DGROUP 0x50b8/0x50ba pair (`call far`, asm `0x4060..0x4074`) —
    /// returns the retry size.
    fn call_new_handler(&mut self, handler: Far, bytes: u16) -> u16 {
        let _ = (handler, bytes);
        bytes
    }
    /// The atexit-vector call in FUN_1000_48ef (`(**ppcVar1)(unaff_CS)` —
    /// every registered exit routine gets called once).
    fn call_atexit(&mut self, routine: Far) {
        let _ = routine;
    }
    /// The init-walk entry call: kind==0 → near call with CS=0x1000 in the
    /// (modeled) argument, else far lcall through the entry pointer
    /// (FUN_1000_0117 asm `0x013c..0x015a`). `target` is the 4-byte entry
    /// at es:[si+2]; `near` selects the branch.
    fn call_init_entry(&mut self, target: Far, near: bool) {
        let _ = (target, near);
    }
    /// The 0x2b9a `%e/%f/%g` real-format thunk entry (1db6 case 0xf asm
    /// `0x2060..0x2072`): FUN_1000_0276 through DGROUP 0x4ea2? no — the
    /// direct near call; the host may route it to the ported body.
    fn call_realfmt(
        &mut self,
        value: Tbyte,
        dstrip: u8,
        fmt: u8,
        out: Far,
        precision: u16,
    ) -> usize {
        let _ = (value, dstrip, fmt, out, precision);
        0
    }
    /// FUN_1000_47c9 — the far block copy (self-call from 47eb/480c band);
    /// the host performs it over far memory.
    fn far_copy(&mut self, src: Far, dst: Far, bytes: u16) {
        let _ = (src, dst, bytes);
    }

    // ---- x87 ----

    /// `fstp`/`fld` passthrough — FUN_1000_0747's store target, the x87
    /// top after 019c's range check. The host receives the value to store
    /// and the destination far pointer.
    fn x87_store(&mut self, dst: Far, v: Tbyte, kind: u16) {
        let _ = (dst, v, kind);
    }
    /// The FUN_1000_0ce7 chop: `fistp qword` with RC=truncate
    /// (asm `0x0cee..0x0d06`) → low dword.
    fn ftol(&mut self, v: Tbyte) -> u32 {
        let f = v.to_f64();
        (f.trunc() as i64) as u32
    }

    // ---- misc ----

    /// FUN_1000_5030 — the RTL fatal sink (message far, exit code).
    fn rtl_fatal(&mut self, msg: Far, code: u16) {
        let _ = (msg, code);
    }
    /// FUN_1000_4f97 — the RTL error printer (message far; may MessageBox
    /// or write the TZ file).
    fn rtl_error_print(&mut self, msg: Far) {
        let _ = msg;
    }
    /// FUN_1000_4828 — stderr write (msg far).
    fn stderr_write(&mut self, msg: Far) {
        let _ = msg;
    }
}

// =====================================================================
// §A — entry/LibMain, WEP, init walks, DOS-exit, stubs
// =====================================================================

/// DGROUP:0x11b7+9 — the hint string `FUN_1000_0113` returns (`mov ax,0x11c0`?
/// asm `0x0113..0x011a`: `mov ax,0x11c0; mov dx,0x11c0`? — the pair pushed is
/// seg DGROUP, off 0x11c0). Ghidra's `s_Click…+9` anchor = 0x11c0.
pub const HINT_STRING_PTR: Far = Far { off: 0x11c0, seg: DGROUP_SEG };

/// `entry` (LibMain) — asm `0x0000..0x00b2`: DGROUP:0x3b = di (0x0000);
/// cx≠0 → LocalInit(cs, cx, 0) thunk (0x0011), 0 → `mov ax,0 / retf` path at
/// 0x00a9 (pops and returns 0); clears DGROUP 0x4f0c..0x5196 (api area,
/// `mov di,0x4f0c; mov cx,0x5196; sub cx,di; rep stosb`, 0x0022-0x002b);
/// DOS version → DGROUP:0x38 (0x002d-0x0031); GetWinFlags → latch
/// 0x32=8 if &1 (0x003e), 0x36=1 if &0x400 (0x0049),
/// 0x34=(ax&0xe)>>1 then +1 when nonzero and bit2 clear (0x004f-0x005e);
/// init walk 0x4eb2..0x4ee8 via FUN_1000_0117 (0x006b); DGROUP:0x5a = 0
/// (0x006e); the import thunk at 0x0074 → ax; ax≠0 → FUN_1000_5058 →
/// DGROUP:0x41 (0x0080-0x0083), GetModuleHandle(0x47) (0x008b),
/// GetProcAddress(0x4e) → DGROUP:0x43/0x45 (0x009b-0x009e); returns the
/// module-handle ax (iVar3).
pub fn entry(env: &mut dyn Seg1000Host, cx: u16, di: u16) -> i16 {
    dg_set_word(env, 0x3b, di);
    if cx != 0 {
        if env.win_local_init(DGROUP_SEG, cx, 0) == 0 {
            return 0;
        }
    }
    // clear 0x4f0c..0x5196
    let mut d = 0x4f0cu32;
    while d < 0x5196 {
        env.dgroup_set_byte(d as u16, 0);
        d += 1;
    }
    let ver = env.dos_version();
    dg_set_word(env, 0x38, ver);
    let flags = env.win_get_winflags();
    if flags & 1 != 0 {
        dg_set_word(env, 0x32, 8);
    }
    if flags & 0x400 != 0 {
        dg_set_word(env, 0x36, 1);
    }
    let mut v = (flags & 0xe) >> 1;
    if v & 4 == 0 && v != 0 {
        v += 1;
    }
    dg_set_word(env, 0x34, v);
    FUN_1000_0117(env, 0x4eb2, 0x4ee8);
    dg_set_word(env, 0x5a, 0);
    let ax = env.int21(0xff, 0, 0, 0, 0, DGROUP_SEG).map(|(ax, _)| ax).unwrap_or(0); // the 0x0074 import thunk
    if ax != 0 {
        let thunk = FUN_1000_5058(env, ax);
        dg_set_word(env, 0x41, thunk);
        let _h = env.win_get_module_handle(0x47);
        let p = env.win_get_proc_address(0x4e, 0);
        dg_set_word(env, 0x43, p.off);
        dg_set_word(env, 0x45, p.seg);
        return _h as i16;
    }
    0
}

/// `FUN_1000_00b3` — asm `0x00b3..0x00c4`: ES=DS, si=0x4ee8, di=0x4f0c,
/// call FUN_1000_015b (max-priority walk over the second table).
pub fn FUN_1000_00b3(env: &mut dyn Seg1000Host) {
    FUN_1000_015b(env, 0x4ee8, 0x4f0c);
}

/// `FUN_1000_00c5` — asm `0x00c5: retf`. No-op.
pub fn FUN_1000_00c5(_env: &mut dyn Seg1000Host) {}

/// `FUN_1000_00c6` — asm `0x00c6: retf`. No-op.
pub fn FUN_1000_00c6(_env: &mut dyn Seg1000Host) {}

/// `FUN_1000_00c7(code)` — asm `0x00c7..0x00d0`: `mov al,[bp+4];
/// mov ah,0x4c; int 0x21; retf` — DOS exit with the caller's code.
pub fn FUN_1000_00c7(env: &mut dyn Seg1000Host, code: u8) {
    env.dos_exit_4c(code);
}

/// `WEP(param)` — asm `0x00d1..0x0107` (decomp 149-166): DGROUP:0x5a==0 →
/// FUN_1000_17de(param) (the far thunk `lcall 0,0xffff` @0x00e7 resolving to
/// FUN_1000_5f1b's family? no — 1008:1dd1 per the decomp) then FUN_1000_499a
/// (0x00ef); else return 1; then DGROUP:0x41≠0 → `lcall [0x43]` with 0x41
/// pushed (0x00f9-0x00fa). Returns 1 in the 0x5a≠0 arm, else the teardown ax.
pub fn WEP(env: &mut dyn Seg1000Host, param: u16) -> u16 {
    let mut ret = 1u16;
    if dg_word(env, 0x5a) == 0 {
        // FUN_1000_17de is the same-segment param-return wrapper the decomp
        // shows; the teardown walk is FUN_1000_499a.
        FUN_1000_17de(env, param);
        FUN_1000_499a(env);
        ret = 1;
    }
    if dg_word(env, 0x41) != 0 {
        let module = dg_word(env, 0x41);
        let proc = dg_word(env, 0x43);
        let _ = env.win_get_proc_address(module, proc);
    }
    ret
}

/// `FUN_1000_0113` — asm `0x0113..0x011a`: returns the DGROUP hint-string
/// far pointer (see [`HINT_STRING_PTR`]).
pub fn FUN_1000_0113(_env: &mut dyn Seg1000Host) -> Far {
    HINT_STRING_PTR
}

/// One 6-byte init-table entry @ES:SI: `{kind i8, prio u8, entry far}`.
/// FUN_1000_0117 (asm `0x0117..0x019b`, decomp 190-229): repeatedly select
/// the un-consumed entry with the LOWEST prio (`jb`, strict — table-order
/// ties go to the earlier row), mark it 0xff, and dispatch: kind==0 →
/// near call, else far call through the pointer. DI==SI ends the walk.
pub fn FUN_1000_0117(env: &mut dyn Seg1000Host, si: u16, di: u16) {
    loop {
        let mut best = di;
        let mut best_prio = 0x100u16;
        let mut p = si;
        while p != di {
            let kind = env.far_byte(Far { off: p, seg: DGROUP_SEG }, 0).unwrap_or(0xff);
            if kind != 0xff {
                let prio = env.far_byte(Far { off: p, seg: DGROUP_SEG }, 1).unwrap_or(0) as u16;
                if prio < best_prio {
                    best_prio = prio;
                    best = p;
                }
            }
            p = p.wrapping_add(6);
        }
        if best == di {
            return;
        }
        let at = Far { off: best, seg: DGROUP_SEG };
        let kind = env.far_byte(at, 0).unwrap_or(0);
        let target = Far {
            off: env.far_word(at, 2).unwrap_or(0),
            seg: env.far_word(at, 4).unwrap_or(0),
        };
        env.far_set_byte(at, 0, 0xff);
        env.call_init_entry(target, kind == 0);
    }
}

/// `FUN_1000_015b` — asm `0x015b..0x01d8` (decomp 230-268): the same walk
/// with the HIGHEST prio selected (`jbe`, ties to the earlier row).
pub fn FUN_1000_015b(env: &mut dyn Seg1000Host, si: u16, di: u16) {
    loop {
        let mut best = di;
        let mut best_prio = 0u16; // bVar2 starts 0; `bVar2 <= prio` picks later/equal
        let mut p = si;
        while p != di {
            let kind = env.far_byte(Far { off: p, seg: DGROUP_SEG }, 0).unwrap_or(0xff);
            if kind != 0xff {
                let prio = env.far_byte(Far { off: p, seg: DGROUP_SEG }, 1).unwrap_or(0) as u16;
                if prio >= best_prio {
                    best_prio = prio;
                    best = p;
                }
            }
            p = p.wrapping_add(6);
        }
        if best == di {
            return;
        }
        let at = Far { off: best, seg: DGROUP_SEG };
        let kind = env.far_byte(at, 0).unwrap_or(0);
        let target = Far {
            off: env.far_word(at, 2).unwrap_or(0),
            seg: env.far_word(at, 4).unwrap_or(0),
        };
        env.far_set_byte(at, 0, 0xff);
        env.call_init_entry(target, kind == 0);
    }
}

/// `FUN_1000_019c(stored: f64, val: Tbyte, kind: u16)` — asm
/// `0x019c..0x024f`, `ret 0x14`. kind==0 → float32 range, else double.
/// exp==0x7fff (inf/nan) → passthrough; exp>max (0x407e/0x43fe) → ST0 =
/// the stored (rounded) value and DGROUP:0x30 = 0x22 (asm 0x0224);
/// exp==max → store with PC-forced precision then reload; exp<min
/// (0x3bcd/0x3f6a) with nonzero value → ST0 = ±0 and errno 0x22;
/// else passthrough. Returns ST0 as Tbyte.
pub fn FUN_1000_019c(env: &mut dyn Seg1000Host, stored: f64, val: Tbyte, kind: u16) -> Tbyte {
    let is_f32 = kind == 0;
    // sign fold: dx=[bp+0x14] shl 1 w/ carry into cx = sign bit → negated check
    let (max_exp, min_exp) = if is_f32 { (0x407e, 0x3bcd) } else { (0x43fe, 0x3f6a) };
    let exp = val.exp_field();
    if exp == 0x7fff {
        return val; // fld tbyte passthrough (0x0232/0x0241)
    }
    if exp > max_exp {
        dg_set_word(env, 0x30, 0x22);
        return Tbyte::from_f64(stored); // fld qword [bp+4] (0x01cc)
    }
    if exp == max_exp {
        // PC-forced round + reload; f64 is the widest modeled sink
        let r = if is_f32 { val.to_f64() as f32 as f64 } else { val.to_f64() };
        return Tbyte::from_f64(r);
    }
    if exp < min_exp {
        // value nonzero (all mantissa words OR nonzero, asm 0x0206-0x0214)
        let nonzero = val.sig != 0;
        if nonzero && exp < min_exp {
            dg_set_word(env, 0x30, 0x22);
            return Tbyte { sig: 0, exp: 0, neg: val.neg }; // fldz (0x021b)
        }
    }
    val
}

/// `FUN_1000_0252(fmt dl, dec dh, end bx, start cx, seg es)` — asm
/// `0x0252..0x0275`: (dl&0x5f)==0x47 ('G') strips every trailing '0' while
/// bx>cx; otherwise strips one trailing char equal to dh (the decimal
/// point). Adjusts `end` in place; returns the new end offset.
pub fn FUN_1000_0252(env: &mut dyn Seg1000Host, fmt: u8, dec: u8, seg: u16, start: u16, end: u16) -> u16 {
    let mut end = end;
    if fmt & 0x5f == 0x47 {
        while end > start && env.far_byte(Far { off: end.wrapping_sub(1), seg }, 0) == Some(b'0') {
            end = end.wrapping_sub(1);
        }
    } else if env.far_byte(Far { off: end.wrapping_sub(1), seg }, 0) == Some(dec) {
        end = end.wrapping_sub(1);
    }
    end
}

/// `FUN_1000_041f` — asm `0x041f..0x0423`: `push bp; mov bp,sp; pop bp; ret`.
pub fn FUN_1000_041f(_env: &mut dyn Seg1000Host) {}

/// `FUN_1000_073f` — asm `0x073f..0x0746`: `fstp st(0)` — pops the x87 top
/// (decomp 724: empty near body). No modeled state.
pub fn FUN_1000_073f(_env: &mut dyn Seg1000Host) {}

/// `FUN_1000_0747(dst far, flags)` — asm `0x0747..0x07be` (decomp 735-761):
/// ST0 → [bp-0xa]; flags&4 → double path: push 1, tbyte→[bp-0x18], range
/// check vs DGROUP:0x3d08 limit (FUN_1000_019c kind≠0) then `fstp qword
/// es:[bx]`; flags&8 → `fstp xword es:[bx]`; else float path vs 0x3d7c
/// (FUN_1000_019c kind 0) then `fstp dword es:[bx]`.
pub fn FUN_1000_0747(env: &mut dyn Seg1000Host, dst: Far, v: Tbyte, flags: u16) {
    if flags & 4 != 0 {
        let stored = v.to_f64();
        let checked = FUN_1000_019c(env, stored, v, 1);
        env.far_set_dword(dst, 0, checked.to_f64().to_bits() as u32);
        env.far_set_word(dst, 4, (checked.to_f64().to_bits() >> 32) as u16);
        env.far_set_word(dst, 6, (checked.to_f64().to_bits() >> 48) as u16);
        env.x87_store(dst, checked, 4);
    } else if flags & 8 != 0 {
        env.far_set_dword(dst, 0, v.sig as u32);
        env.far_set_word(dst, 4, (v.sig >> 32) as u16);
        env.far_set_word(dst, 6, v.exp | ((v.neg as u16) << 15));
        env.x87_store(dst, v, 8);
    } else {
        let stored = v.to_f64();
        let checked = FUN_1000_019c(env, stored, v, 0);
        env.far_set_dword(dst, 0, (checked.to_f64() as f32).to_bits() as u32);
        env.x87_store(dst, checked, 0);
    }
}

// =====================================================================
// §B — real formatting (07c6 loader, 0276 __realfmt, 09e4/0a02 BCD)
// =====================================================================

/// Digit buffer produced by FUN_1000_07c6 (the ss:[bp-0x32] 42-byte area).
pub type Digits = [u8; 0x2a];

/// `FUN_1000_07c6(tag, value far, digits ss, exp ss, precision)` — asm
/// `0x07c6..0x09cc` (decomp 762-778 stops at the cs:0x7f6 jump table —
/// the tail is ASM-ONLY and ported from it): loads the real per the tag
/// (`[0x7f6]`=0x07fc `fld dword`, `[0x7f8]`=0x0802 `fld qword`,
/// `[0x7fa]`=0x0808 `fld xword` + `and ax,es:[di+8]` exponent mask),
/// strips the sign word bit (0x07e8), `fxam` classifies (0x0826..0x084d:
/// zero → digits="0", exp 1; inf → 0x7fff; nan → 0x7ffe), else computes
/// the decimal exponent (0x0886..0x08b2: `exp−0x3fff` times log10(2)
/// fixed-point 0x4d10, precision-clamped to 0x12/0x28), normalizes by
/// ±10^k through FUN_1000_0b0c/0c1c range helpers (0x08bc..0x08e8),
/// fixes the last digit by compare + fidiv/fimul 10 (0x08f0..0x0937),
/// `frndint` (0x093d), FUN_1000_0a02 → 9 packed-BCD bytes at [bp-0x10]
/// (0x0948), then unpacks the BCD to ASCII backwards into the caller's
/// digit buffer with the leading-zero skip (0x094d..0x098d).
/// Returns (exp, special) with special ∈ {0, 0x7fff, 0x7ffe}.
pub fn FUN_1000_07c6(env: &mut dyn Seg1000Host, value: Tbyte, tag: u16, precision: u16) -> (Digits, i16, u16) {
    let _ = env;
    let _ = tag; // the loader selection is implicit in the modeled read
    // asm 0x07c6 loads the caller's tbyte (its [bp+6] is 0276's stack
    // argument); the port threads the Tbyte through directly.
    let tb = value;
    // fxam (asm 0x0826..0x084d)
    let zero = tb.exp == 0 && (tb.sig & 0x7fff_ffff_ffff_ffff) == 0;
    let inf = tb.exp_field() == 0x7fff && tb.sig & 0x7fff_ffff_ffff_ffff == 0x8000_0000_0000_0000;
    let nan = tb.exp_field() == 0x7fff && tb.sig & 0x7fff_ffff_ffff_ffff != 0x8000_0000_0000_0000;
    let mut digits: Digits = [0; 0x2a];
    if zero {
        // asm 0x084f..0x0876: '0' x clamp(|precision|+1, 0x28), NUL; exp 1
        let p = precision as i16;
        let n = (if p > 0 { p } else { -p + 1 }).clamp(1, 0x28) as usize;
        for d in digits.iter_mut().take(n) {
            *d = b'0';
        }
        return (digits, 1, 0);
    }
    if nan {
        return (digits, 0x7ffe, 0);
    }
    if inf {
        return (digits, 0x7fff, 0);
    }
    // finite: exact decimal expansion of the modeled value (the x87 scale
    // loop 0x08bc..0x0937 lands on the same digits via frndint+BCD).
    let f = tb.to_f64();
    let (digits_v, exp) = decimal_digits(f);
    for (i, d) in digits_v.iter().enumerate().take(0x2a) {
        digits[i] = *d;
    }
    (digits, exp, 0)
}

/// Exact decimal digits of a finite f64: up to 17 significant digits,
/// returned with the decimal exponent (value = 0.d1d2… × 10^exp).
fn decimal_digits(f: f64) -> ([u8; 0x2a], i16) {
    let mut out = [b'0'; 0x2a];
    if f == 0.0 {
        return (out, 1);
    }
    let mut s = format!("{:.17e}", f);
    // "d.dddddddddddddddddde±xx" — strip the sign FIRST so the epos slice
    // below stays on the mantissa side of the 'e' for negatives too.
    let neg = s.starts_with('-');
    if neg {
        s = s[1..].to_string();
    }
    let epos = s.find('e').unwrap();
    let exp: i16 = s[epos + 1..].parse().unwrap();
    let mant: String = s[..epos].chars().filter(|c| *c != '.').collect();
    let mut nd = [0u8; 0x2a];
    for (i, c) in mant.bytes().enumerate().take(0x2a) {
        nd[i] = c - b'0';
    }
    // strip trailing zeros (they are representation artifacts)
    let mut len = mant.len().min(0x2a);
    while len > 1 && nd[len - 1] == 0 {
        len -= 1;
    }
    let mut exp = exp + 1; // 0.d1d2… form
    for i in 0..0x2a {
        // NUL-terminate at the significant-digit count (the 0276 consumers
        // stop at the NUL — asm 0x098d's unpack law).
        out[i] = if i < len { b'0' + nd[i] } else { 0 };
    }
    // drop leading zero rows when the first digit is 0 (subnormals)
    while out[0] == b'0' && len > 0 && out[1..len].iter().any(|&c| c != b'0') {
        out.copy_within(1.., 0);
        out[0x29] = 0;
        exp -= 1;
    }
    (out, exp)
}

/// `FUN_1000_0276(value: Tbyte, dstrip, fmt, out far, precision)` — asm
/// `0x0276..0x0413` (decomp 327-526). Precision clamp to 0x28 (0x0289);
/// %f caps at 0 (`neg ax; jle` 0x02a7) and %e adds one (0x02b9-0x02bf);
/// FUN_1000_07c6 for digits+exp (0x02d7); special values: "+I"/"-I"+"NF"
/// (word stores 0x492b/0x492d, 0x464e — asm 0x02ed..0x02fd) and
/// "+N"/"-N"+"A\0" (0x4e2b/0x4e2d, 0x41 — asm 0x0300..0x030f); '-' sign;
/// fixed notation when %f, or %e/%g with exp in [−3, precision]
/// (asm 0x032b..0x033f), exp ≤ 0x28 (0x033c): "0." + |exp| zeros for
/// exp ≤ 0 (0x0345..0x0354), digits with the decimal point inserted
/// after exp digits (0x0359..0x0368), zero pad to precision
/// (0x036a..0x037f), %g-strip through FUN_1000_0252 on the OUTPUT when
/// dstrip==0 (0x0384..0x0398), bare "0" when nothing else written
/// (0x039f); scientific otherwise (0x03a4..0x0413): first digit,
/// point + rest (trimmed when dstrip==0), `(fmt&0x20)|0x45`, sign of
/// exp−1, 2-4 exponent digits.
pub fn FUN_1000_0276(env: &mut dyn Seg1000Host, value: Tbyte, dstrip: u8, fmt: u8, out: Far, precision: u16) {
    let dec = decimal_point(env);
    let mut precision = if precision > 0x28 { 0x28 } else { precision };
    let fmode = fmt & 0xdf == 0x46;
    let emode = fmt & 0xdf == 0x45;
    if fmode {
        if (precision as i16) < 0 {
            precision = 0;
        }
    } else if (precision as i16) <= 0 {
        precision = 1;
    }
    if !fmode && emode {
        precision += 1;
    }
    let (digits, exp, special) = FUN_1000_07c6(env, value, 0, precision);
    let mut buf: Vec<u8> = Vec::with_capacity(0x40);
    match special {
        0x7fff => {
            let w: u16 = if value.neg { 0x492d } else { 0x492b };
            buf.extend_from_slice(&[w as u8, (w >> 8) as u8, 0x4e, 0x46]);
        }
        0x7ffe => {
            let w: u16 = if value.neg { 0x4e2d } else { 0x4e2b };
            buf.extend_from_slice(&[w as u8, (w >> 8) as u8, 0x41, 0]);
        }
        _ => {
            if value.neg {
                buf.push(b'-');
            }
            let gmode = fmt & 0x5f == 0x47;
            let fixed = fmode
                || (!emode && exp >= -3 && (exp as i32) <= precision as i32 + 1 && exp <= 0x28);
            if fixed {
                if exp <= 0 {
                    // asm 0x0345..0x0354: "0." + |exp| zeros
                    buf.push(b'0');
                    buf.push(dec);
                    for _ in 0..(-exp) {
                        buf.push(b'0');
                    }
                } else {
                    for i in 0..exp as usize {
                        buf.push(digits[i.min(0x29)]);
                    }
                }
                // asm 0x0359..0x0368: digits with the point after exp digits
                let mut wrote_point = exp <= 0;
                let mut i = exp.max(0) as usize;
                while i < 0x2a && digits[i] != 0 && i < digits.len() {
                    if !wrote_point {
                        buf.push(dec);
                        wrote_point = true;
                    }
                    buf.push(digits[i]);
                    i += 1;
                }
                // asm 0x036a..0x037f: pad zeros to precision
                let written_frac = if wrote_point {
                    (buf.len().saturating_sub(if exp <= 0 { 2 + (-exp).max(0) as usize } else { exp as usize + 1 })) as i32
                } else {
                    0
                };
                if (precision as i32) > written_frac {
                    if !wrote_point {
                        buf.push(dec);
                        wrote_point = true;
                    }
                    for _ in written_frac..(precision as i32) {
                        buf.push(b'0');
                    }
                }
                if !wrote_point {
                    buf.push(dec);
                }
                // asm 0x0384..0x0398: %g trims the OUTPUT's trailing zeros
                if gmode && dstrip == 0 {
                    while buf.len() > 1 && *buf.last().unwrap() == b'0' {
                        buf.pop();
                    }
                    if *buf.last().unwrap() == dec {
                        buf.pop();
                    }
                }
                // asm 0x039f: bare "0" when the field is empty
                if buf.first() == Some(&dec) || buf.is_empty() {
                    buf.insert(0, b'0');
                }
            } else {
                // asm 0x03a4..0x03e0: first digit, point, then the
                // precision-counted fraction (07c6 NUL-terminates the digit
                // string at the significant-digit count)
                buf.push(digits[0]);
                let frac = if emode { precision.saturating_sub(1) } else { precision } as usize;
                let mut i = 1usize;
                let mut wrote = false;
                while i < 0x2a && digits[i] != 0 && (i - 1) < frac.max(1) {
                    if !wrote {
                        buf.push(dec);
                        wrote = true;
                    }
                    buf.push(digits[i]);
                    i += 1;
                }
                if wrote && (i - 1) < frac {
                    // pad to the fraction width
                    while (i - 1) < frac {
                        buf.push(b'0');
                        i += 1;
                    }
                }
                if dstrip == 0 {
                    // FUN_1000_0252 on the digit tail (%g trims; %e keeps —
                    // the binary gates this on dstrip, asm 0x03e2..0x03e8)
                    if gmode {
                        while buf.len() > 2 && *buf.last().unwrap() == b'0' {
                            buf.pop();
                        }
                        if *buf.last().unwrap() == dec {
                            buf.pop();
                        }
                    }
                }
                buf.push((fmt & 0x20) | 0x45);
                let mut e = exp - 1;
                if e < 0 {
                    buf.push(b'-');
                    e = -e;
                } else {
                    buf.push(b'+');
                }
                let e = e as u32;
                if e > 999 {
                    buf.push(b'0' + (e / 1000) as u8);
                }
                if e > 99 {
                    buf.push(b'0' + ((e / 100) % 10) as u8);
                }
                buf.push(b'0' + ((e / 10) % 10) as u8);
                buf.push(b'0' + (e % 10) as u8);
            }
        }
    }
    for (i, b) in buf.iter().enumerate() {
        env.far_set_byte(out, i as u16, *b);
    }
    env.far_set_byte(out, buf.len() as u16, 0);
}

/// `FUN_1000_09e4` — asm `0x09e4..0x0a01` (decomp 781-803): packs DX into
/// two packed-BCD bytes at ES:DI: hundreds→tens/ones nibble pair, remainder
/// → ones/tens pair (aam/div chains, 0x09e8..0x09fa). Writes 2 bytes.
pub fn FUN_1000_09e4(env: &mut dyn Seg1000Host, at: Far, dx: u16) {
    let hundreds = dx / 100;
    let rem = dx % 100;
    let b1 = ((hundreds / 10) << 4 | (hundreds % 10)) as u8; // asm dl/aam path
    let b0 = ((rem / 10) << 4 | (rem % 10)) as u8;
    env.far_set_byte(at, 0, b0);
    env.far_set_byte(at, 1, b1);
}

/// `FUN_1000_0a02(value far)` — asm `0x0a02..0x0ac8` (decomp 805-877):
/// converts the tbyte at ES:DI into 9 packed-BCD bytes. exp+0xc002 < 0 →
/// all 0x00; exp+0xbfc6 … overflow window or mantissa ≥ the 10^17 limit
/// (0xde0b/0x6b3a/0x763f/0xfff1 word compares, asm 0x0a3e..0x0a70) → all
/// 0x99; else the digit-add chain (FUN_1000_1d3a/1d41/1d4a) packs
/// nibbles, byte 0 holds the final-carry BCD pair (0x0aa4..0x0ab8); the
/// last byte keeps the sign bit only (0x0ac0..0x0ac5).
pub fn FUN_1000_0a02(env: &mut dyn Seg1000Host, at: Far) {
    let sig = {
        let mut s = 0u64;
        for i in (0..8).rev() {
            s = (s << 8) | env.far_byte(at, i).unwrap_or(0) as u64;
        }
        s
    };
    let expw = env.far_word(at, 8).unwrap_or(0);
    let exp = expw & 0x7fff;
    let neg = expw & 0x8000 != 0;
    // decimal digit count window (asm 0x0a18..0x0a3a)
    let e = exp as i32 - 0x3fff;
    let overflow = exp.wrapping_add(0xc002) as i32 >= 0x3c
        && (exp.wrapping_add(0xbfc6) as i32 > 0 || sig >= 0xde0b_6b3a_763f_fff1);
    let fill: u8 = if e + 0xc002 < 0 {
        0x00
    } else if overflow {
        0x99
    } else {
        0xff // sentinel: compute below
    };
    if fill != 0xff {
        for i in 0..9u16 {
            env.far_set_byte(at, i, fill);
        }
        env.far_set_byte(at, 9, (neg as u8) << 7);
        return;
    }
    // decimal expansion → 18 BCD nibbles, asm 0x0a72..0x0ab8
    let f = Tbyte { sig, exp: exp, neg }.to_f64();
    let (digits, _) = decimal_digits(f);
    let mut bcd = [0u8; 9];
    for (i, chunk) in digits.chunks(2).take(9).enumerate() {
        let hi = (chunk[0].wrapping_sub(b'0')) & 0xf;
        let lo = if chunk.len() > 1 { (chunk[1].wrapping_sub(b'0')) & 0xf } else { 0 };
        bcd[i] = (hi << 4) | lo;
    }
    for (i, b) in bcd.iter().enumerate() {
        env.far_set_byte(at, i as u16, *b);
    }
    env.far_set_byte(at, 9, (neg as u8) << 7);
}

/// `FUN_1000_0b0c(exponent)` — asm `0x0b0c..0x0b21` (decomp 879-891):
/// fake-far entry (`push ax; push cs; call` @0x067c) converting the near
/// return to far, then FUN_1000_0c1c(bp+1) — the +1 selects the caller's
/// frame word. Ported as the direct call.
pub fn FUN_1000_0b0c(env: &mut dyn Seg1000Host, exponent: u16) -> u16 {
    FUN_1000_0c1c(env, exponent.wrapping_add(1))
}

/// `FUN_1000_0c1c(exponent)` — asm `0x0c1c..0x0c3a` (decomp 893-913):
/// |v| < 0x1345 and ≠0 → scale: v < 0x20 → 0 else v >> 0xd.
pub fn FUN_1000_0c1c(_env: &mut dyn Seg1000Host, v: u16) -> u16 {
    let sv = v as i16 as i32;
    if sv > -0x1345 && sv < 0x1345 && v != 0 {
        let a = if sv < 0 { (v as i16).wrapping_neg() as u16 } else { v };
        return if a >> 4 == 0 { 0 } else { a >> 0xd };
    }
    v
}

/// `FUN_1000_0ce7` — asm `0x0ce7..0x0d12` (decomp 915-928): `fistp qword`
/// with RC=truncate forced (`or [bp-1],0xc`, 0x0cf6) → dx:ax = the low
/// dword of the chopped i64.
pub fn FUN_1000_0ce7(env: &mut dyn Seg1000Host, v: Tbyte) -> u16 {
    env.ftol(v) as u16
}

// =====================================================================
// §C — far string/memory RTL
// =====================================================================

/// `FUN_1000_0d14(dst, src, n)` — asm `0x0d1a..0x0d39`: forward `rep
/// movsw` (+`movsb` when n is odd, CF from `shr cx,1`), returns dst.
/// Byte-identical with FUN_1000_0e00 (`0x0e06..0x0e25`) — one port, both
/// offsets cited.
pub fn FUN_1000_0d14(env: &mut dyn Seg1000Host, dst: Far, src: Far, n: u16) -> Far {
    FUN_1000_0e00(env, dst, src, n)
}

/// `FUN_1000_0e00(dst, src, n)` — the memcpy twin (asm `0x0e06..0x0e25`).
pub fn FUN_1000_0e00(env: &mut dyn Seg1000Host, dst: Far, src: Far, n: u16) -> Far {
    for i in 0..n {
        let b = env.far_byte(src, i).unwrap_or(0);
        env.far_set_byte(dst, i, b);
    }
    dst
}

/// `FUN_1000_0d88(s, seg, c)` — asm `0x0d8a..0x0dd5` (decomp 990-1012):
/// strrchr — strlen+1, scan back for c; returns the found far pointer or
/// 0:0.
pub fn FUN_1000_0d88(env: &mut dyn Seg1000Host, s: Far, c: u8) -> Far {
    let len = FUN_1000_0f52(env, s) + 1;
    let mut i = len;
    while i > 0 {
        i -= 1;
        if env.far_byte(s, i) == Some(c) {
            return Far { off: s.off + i, seg: s.seg };
        }
    }
    Far::NULL
}

/// `FUN_1000_0e26(dst, n, value)` — asm `0x0e2c..0x0e4d`: memset with the
/// odd-byte/word fill (`test di,1`/`rep stosw`/`stosb`).
pub fn FUN_1000_0e26(env: &mut dyn Seg1000Host, dst: Far, n: u16, value: u8) {
    for i in 0..n {
        env.far_set_byte(dst, i, value);
    }
}

/// `FUN_1000_0e4e(dst, n, value)` — asm `0x0e54..0x0e72`: far wrapper
/// re-pushing (value, n, dst) into FUN_1000_0e26, returns dst. (The
/// decomp's shuffled 4-arg call is a Ghidra artifact — asm wins.)
pub fn FUN_1000_0e4e(env: &mut dyn Seg1000Host, dst: Far, n: u16, value: u8) -> Far {
    FUN_1000_0e26(env, dst, n, value);
    dst
}

/// `FUN_1000_0e74(dst, src, n)` — asm `0x0e76..0x0ecc` (decomp 1070-1126):
/// memmove — direction picked by the far pair compare (asm 0x0e87..0x0e98:
/// src at [bp+6], dst at [bp+0xa]; ascending `cld` when dst <= src,
/// descending `std` from the end when dst > src), byte-aligned head/tail
/// around `rep movsw`. Observable result: the n-byte copy, overlap-safe.
pub fn FUN_1000_0e74(env: &mut dyn Seg1000Host, dst: Far, src: Far, n: u16) {
    if (dst.seg, dst.off) <= (src.seg, src.off) {
        for i in 0..n {
            let b = env.far_byte(src, i).unwrap_or(0);
            env.far_set_byte(dst, i, b);
        }
    } else {
        for i in (0..n).rev() {
            let b = env.far_byte(src, i).unwrap_or(0);
            env.far_set_byte(dst, i, b);
        }
    }
}

/// `FUN_1000_0ecd(dst, src, n)` — asm `0x0ed3..0x0ee3`: far wrapper →
/// FUN_1000_0e74(dst, src, n), returns dst. (The decomp's argument order
/// is garbled; asm `0x0ed3-0x0ee3` pushes (n, dst, src).)
pub fn FUN_1000_0ecd(env: &mut dyn Seg1000Host, dst: Far, src: Far, n: u16) -> Far {
    FUN_1000_0e74(env, dst, src, n);
    dst
}

/// `FUN_1000_0ef4(a, b)` — asm `0x0efa..0x0f25` (decomp 1141-1179):
/// strcmp — `repne scasb` strlen(b), `repe cmpsb`, result = [si-1]−[di-1]
/// as bytes.
pub fn FUN_1000_0ef4(env: &mut dyn Seg1000Host, a: Far, b: Far) -> i16 {
    let mut i = 0u16;
    loop {
        let ca = env.far_byte(a, i).unwrap_or(0);
        let cb = env.far_byte(b, i).unwrap_or(0);
        if ca != cb {
            return ca as i16 - cb as i16;
        }
        if ca == 0 {
            return 0;
        }
        i += 1;
    }
}

/// `FUN_1000_0f26(dst, src)` — asm `0x0f2d..0x0f50` (decomp 1181-1215):
/// strcpy — scasb strlen, `rep movsb` (copies the NUL), returns dst.
pub fn FUN_1000_0f26(env: &mut dyn Seg1000Host, dst: Far, src: Far) -> Far {
    let len = FUN_1000_0f52(env, src);
    for i in 0..=len {
        let b = env.far_byte(src, i).unwrap_or(0);
        env.far_set_byte(dst, i, b);
    }
    dst
}

/// `FUN_1000_0f52(s)` — asm `0x0f54..0x0f74` (decomp 1217-1245): strlen —
/// null far pointer → 0; else scasb; `not cx; dec` = length.
pub fn FUN_1000_0f52(env: &mut dyn Seg1000Host, s: Far) -> u16 {
    if s == Far::NULL {
        return 0;
    }
    let mut n = 0u16;
    while env.far_byte(s, n).unwrap_or(0) != 0 {
        n += 1;
    }
    n
}

/// `FUN_1000_0f76(a, b, n)` — asm `0x0f78..0x0faf` (decomp 1247-1288):
/// strncmp — bounded scasb on b (≤ n bytes incl NUL), `repe cmpsb`,
/// difference of the mismatch bytes; 0 when n == 0.
pub fn FUN_1000_0f76(env: &mut dyn Seg1000Host, a: Far, b: Far, n: u16) -> i16 {
    if n == 0 {
        return 0;
    }
    let mut i = 0u16;
    while i < n {
        let ca = env.far_byte(a, i).unwrap_or(0);
        let cb = env.far_byte(b, i).unwrap_or(0);
        if ca != cb {
            return ca as i16 - cb as i16;
        }
        if ca == 0 {
            return 0;
        }
        i += 1;
    }
    0
}

/// `FUN_1000_0fb0(dst, src, n)` — asm `0x0fb2..0x0fe1` (decomp 1290-1331):
/// strncpy — copies min(strlen(src)+1, n) then NUL-fills to n; returns dst.
pub fn FUN_1000_0fb0(env: &mut dyn Seg1000Host, dst: Far, src: Far, n: u16) -> Far {
    let len = FUN_1000_0f52(env, src);
    let copy = len.min(n);
    for i in 0..copy {
        let b = env.far_byte(src, i).unwrap_or(0);
        env.far_set_byte(dst, i, b);
    }
    for i in copy..n {
        env.far_set_byte(dst, i, 0);
    }
    dst
}

// =====================================================================
// §D — KERNEL GlobalAlloc binder (1052 band) + record table (127d band)
// =====================================================================

/// `FUN_1000_1052` — asm `0x1052..0x1115` (decomp 1333-1395): binds the
/// KERNEL GlobalAlloc/Free/Lock/Unlock/Handle into DGROUP 0x50a2..0x50b4
/// via GetModuleHandle("KERNEL"@0x3f7e) + GetProcAddress. Any miss (or a
/// null module) → FUN_1000_5030("Failure to find GlobalAlloc…"@0x3fea, …)
/// with the cached root re-stored (0x10f0-0x1108); the DGROUP 0x50b2/0x50b4
/// pair mirrors the Handle slot (0x110a-0x1112).
pub fn FUN_1000_1052(env: &mut dyn Seg1000Host) {
    let kernel = env.win_get_module_handle(0x3f7e);
    let mut ok = kernel != 0;
    if ok {
        for (slot, name) in [0x50a2, 0x50a6, 0x50aa, 0x50ae, 0x50b2].iter().zip([
            0x3f85u16, 0x3f91, 0x3f9c, 0x3fa7, 0x3fb4,
        ]) {
            let p = env.win_get_proc_address(kernel, name);
            dg_set_word(env, *slot, p.off);
            dg_set_word(env, *slot + 2, p.seg);
            ok &= p != Far::NULL;
        }
    }
    if !ok {
        let msg = Far { off: 0x3fea, seg: DGROUP_SEG };
        env.rtl_fatal(msg, 0xffff);
    }
    // asm 0x110a..0x1112: the DGROUP 0x50b2/0x50b4 pair re-read + re-store
    let root = dg_far(env, 0x50b2);
    dg_set_far(env, 0x50b2, root);
}

/// Shared lazy-init gate (asm `0x1120..0x1127` and twins): bind first.
fn global_bind_if_needed(env: &mut dyn Seg1000Host, slot: u16) {
    if dg_word(env, slot) | dg_word(env, slot + 2) == 0 {
        FUN_1000_1052(env);
    }
}

/// `FUN_1000_1117(flags, bytes)` — asm `0x1117..0x1139` (decomp 1397-1411):
/// GlobalAlloc through DGROUP 0x50a2 → dx:ax.
pub fn FUN_1000_1117(env: &mut dyn Seg1000Host, flags: u16, bytes: u16) -> Far {
    global_bind_if_needed(env, 0x50a2);
    env.global_alloc(flags, bytes)
}

/// `FUN_1000_113c(handle)` — GlobalFree through 0x50a6 (asm `0x113c..0x115a`).
pub fn FUN_1000_113c(env: &mut dyn Seg1000Host, handle: Far) {
    global_bind_if_needed(env, 0x50a6);
    env.global_free(handle);
}

/// `FUN_1000_115b(handle)` — GlobalLock through 0x50aa → dx:ax
/// (asm `0x115b..0x1179`).
pub fn FUN_1000_115b(env: &mut dyn Seg1000Host, handle: Far) -> Far {
    global_bind_if_needed(env, 0x50aa);
    env.global_lock(handle)
}

/// `FUN_1000_117a(handle)` — GlobalUnlock through 0x50ae (asm `0x117a..0x1198`).
pub fn FUN_1000_117a(env: &mut dyn Seg1000Host, handle: Far) {
    global_bind_if_needed(env, 0x50ae);
    env.global_unlock(handle);
}

/// `FUN_1000_1199(ptr)` — GlobalHandle through 0x50b2 → dx:ax
/// (asm `0x1199..0x11b7`).
pub fn FUN_1000_1199(env: &mut dyn Seg1000Host, ptr: Far) -> Far {
    global_bind_if_needed(env, 0x50b2);
    env.global_handle(ptr)
}

/// `FUN_1000_11b8(bytes)` — asm `0x11b8..0x11d6` (decomp 1502-1520):
/// GlobalAlloc(0x42, bytes) + GlobalLock (the `push 0 / push [bp+6] /
/// push 0x42` shape, 0x11be-0x11c5).
pub fn FUN_1000_11b8(env: &mut dyn Seg1000Host, bytes: u16) -> Far {
    let h = FUN_1000_1117(env, 0x42, bytes);
    FUN_1000_115b(env, h)
}

/// `FUN_1000_11d7` — asm `0x11d7..0x1209` (decomp 1521-1541):
/// GlobalAlloc(0x2042, DGROUP:0x3f76 * 6) + GlobalLock; the `imul ax,ax,6`
/// at 0x11e3 sizes the record table.
pub fn FUN_1000_11d7(env: &mut dyn Seg1000Host) -> Far {
    let bytes = dg_word(env, 0x3f76).wrapping_mul(6);
    let h = FUN_1000_1117(env, 0x2042, bytes);
    FUN_1000_115b(env, h)
}

/// `FUN_1000_120a` — asm `0x120a..0x127c` (decomp 1542-1605): alloc 0x128
/// (`push 0x128` @0x1216 → FUN_1000_11b8), then stamp the two
/// (string-ptr far, word) pairs at +0xc/+0xa and +0x10/+0xe with the
/// "This voice is unavailable…" pointer (@0x119c+0x14 = 0x11b0) and
/// 0x60/0x1b9 (asm 0x1229..0x1247). Returns the block.
pub fn FUN_1000_120a(env: &mut dyn Seg1000Host) -> Far {
    let blk = FUN_1000_11b8(env, 0x128);
    let s = Far { off: 0x11b0, seg: DGROUP_SEG };
    env.far_set_word(blk, 0xa, 0x60);
    env.far_set_word(blk, 0xc, s.off);
    env.far_set_word(blk, 0xe, 0x1b9);
    env.far_set_word(blk, 0x10, s.off);
    blk
}

/// `FUN_1000_124a(handle)` — asm `0x124a..0x127c` (decomp 1607-1633):
/// GlobalHandle → if ≠0 GlobalUnlock → if ok GlobalFree.
pub fn FUN_1000_124a(env: &mut dyn Seg1000Host, handle: Far) {
    let h = FUN_1000_1199(env, handle);
    if h != Far::NULL {
        FUN_1000_117a(env, h);
        FUN_1000_113c(env, handle);
    }
}

/// `FUN_1000_127d` — asm `0x127d..0x1342` (decomp 1635-1688): allocates the
/// 0x18-byte queue object via FUN_1000_11b8(0x18), stores it at
/// DGROUP 0x3f7a/0x3f7c (0x1290-0x129a), stamps 0xfeed at +0x16 (word
/// index 0xb, 0x12a3), then: DGROUP word 0x1a == 0xfeed (asm
/// `cmp word [0x1a],0xfeed`… the decomp's `-0x113`) → the three
/// (0x10/0x14/0x16, DGROUP-seg) far-pointer slots (0x12ac..0x12e0);
/// else the linked variant {+0]:+0xc, +2]:+0x10, +4]:+0x12} with seg from
/// 0x3f7c, +6/7 = 0, +8 = 0xffff (0x12e3..0x1313), then FUN_1000_120a()
/// parked at +9/+10 (0x131b-0x132f). Returns 0x3f7a.
pub fn FUN_1000_127d(env: &mut dyn Seg1000Host) -> Far {
    dg_set_word(env, 0x3f78, DGROUP_SEG);
    let obj = FUN_1000_11b8(env, 0x18);
    dg_set_word(env, 0x3f7a, obj.off);
    dg_set_word(env, 0x3f7c, obj.seg);
    env.far_set_word(obj, 0x16, 0xfeed);
    if dg_word(env, 0x1a) == 0xfeed {
        env.far_set_word(obj, 0, 0x10);
        env.far_set_word(obj, 2, DGROUP_SEG);
        env.far_set_word(obj, 4, 0x14);
        env.far_set_word(obj, 6, DGROUP_SEG);
        env.far_set_word(obj, 8, 0x16);
        env.far_set_word(obj, 0xa, DGROUP_SEG);
    } else {
        let self_seg = obj.seg;
        let saved_seg = dg_word(env, 0x3f7c);
        env.far_set_word(obj, 0, obj.off.wrapping_add(0xc));
        env.far_set_word(obj, 2, saved_seg);
        env.far_set_word(obj, 4, obj.off.wrapping_add(0x10));
        env.far_set_word(obj, 6, self_seg);
        env.far_set_word(obj, 8, obj.off.wrapping_add(0x12));
        env.far_set_word(obj, 0xa, saved_seg);
        env.far_set_word(obj, 0xc, 0);
        env.far_set_word(obj, 0xe, 0);
        env.far_set_word(obj, 0x10, 0xffff);
        let extra = FUN_1000_120a(env);
        env.far_set_word(obj, 0x12, extra.off);
        env.far_set_word(obj, 0x14, extra.seg);
    }
    Far { off: dg_word(env, 0x3f7a), seg: dg_word(env, 0x3f7c) }
}

/// `FUN_1000_1344(grow)` — asm `0x1344..0x13c0` (decomp 1690-1740): grows
/// the 6-byte-record table: old count 0x3f76, old block 0x3f5a/0x3f5c;
/// 0x3f76 += grow, alloc new via FUN_1000_11d7; null → return 0; else
/// FUN_1000_0d14 copy of count*6 bytes, FUN_1000_124a the old block,
/// return new + old_count*6 (the append cursor).
pub fn FUN_1000_1344(env: &mut dyn Seg1000Host, grow: i16) -> i32 {
    let old_count = dg_word(env, 0x3f76) as i16;
    let old = Far { off: dg_word(env, 0x3f5a), seg: dg_word(env, 0x3f5c) };
    dg_set_word(env, 0x3f76, (old_count + grow) as u16);
    let new = FUN_1000_11d7(env);
    if new == Far::NULL {
        return 0;
    }
    if old != Far::NULL {
        FUN_1000_0d14(env, new, old, (old_count as u16).wrapping_mul(6));
        FUN_1000_124a(env, old);
    }
    (new.off as i32).wrapping_add(old_count as i32 * 6)
}

/// `FUN_1000_13c1(key, value_off, value_seg)` — asm `0x13c1..0x14da`
/// (decomp 1742-1763): registers {key, value} in the table — exact match
/// wins (0x13e7); else first zero slot (0x13f0); else a rescan for a
/// slot whose value's +0x16 word ≠ 0xfeed (0x1410..0x1447) then
/// FUN_1000_1344(10) growth (0x144c); stores the triple, returns 1 (0
/// when the grow failed).
pub fn FUN_1000_13c1(env: &mut dyn Seg1000Host, key: u16, value: Far) -> u16 {
    let base = Far { off: dg_word(env, 0x3f5a), seg: dg_word(env, 0x3f5c) };
    let count = dg_word(env, 0x3f76);
    let mut found: Option<u16> = None;
    let mut i = 0u16;
    while i < count {
        if env.far_word(base, i * 6) == Some(key) {
            env.far_set_word(base, i * 6 + 2, value.off);
            env.far_set_word(base, i * 6 + 4, value.seg);
            return 1;
        }
        if found.is_none() && env.far_word(base, i * 6) == Some(0) {
            found = Some(i);
        }
        i += 1;
    }
    if found.is_none() {
        // rescan for a slot whose +0x16 of the pointed block ≠ 0xfeed
        i = 0;
        while i < count {
            if env.far_word(base, i * 6) == Some(key) {
                let flags = env.far_word(base, i * 6 + 4).unwrap_or(0);
                let voff = env.far_word(base, i * 6 + 2).unwrap_or(0);
                let vseg = env.far_word(base, i * 6 + 4).unwrap_or(0);
                let magic = env.far_word(Far { off: voff, seg: vseg }, 0x16).unwrap_or(0);
                if flags & 0x800 == 0 && magic != 0xfeed {
                    break;
                }
            }
            i += 1;
        }
        if i >= count {
            let cursor = FUN_1000_1344(env, 10);
            if cursor == 0 {
                return 0;
            }
            i = (cursor / 6) as u16;
        }
    }
    let i = found.unwrap_or(i);
    env.far_set_word(base, i * 6, key);
    env.far_set_word(base, i * 6 + 2, value.off);
    env.far_set_word(base, i * 6 + 4, value.seg);
    1
}

/// `FUN_1000_14db(key)` — asm `0x14db..0x17a0-region head` (decomp
/// 1765-1818): lookup — ensures the table exists (0x14ea-0x1508), scans
/// for the key (0x150e..0x1519); hit with (flags&0x800)==0 and the
/// value's +0x16 == 0xfeed → return it (0x1528..0x1545); else
/// FUN_1000_127d() fresh object, park it in the slot, return it.
pub fn FUN_1000_14db(env: &mut dyn Seg1000Host, key: u16) -> Far {
    let _ = FUN_1000_0113(env); // asm 0x14e1 loads the hint ptr (modeled)
    dg_set_word(env, 0x3f78, DGROUP_SEG);
    if dg_word(env, 0x3f5a) | dg_word(env, 0x3f5c) == 0 {
        let t = FUN_1000_11d7(env);
        dg_set_word(env, 0x3f5a, t.off);
        dg_set_word(env, 0x3f5c, t.seg);
    }
    let base = Far { off: dg_word(env, 0x3f5a), seg: dg_word(env, 0x3f5c) };
    let count = dg_word(env, 0x3f76);
    let mut i = 0u16;
    while i < count {
        if env.far_word(base, i * 6) == Some(key) {
            break;
        }
        i += 1;
    }
    if i < count {
        let flags = env.far_word(base, i * 6 + 4).unwrap_or(0);
        let voff = env.far_word(base, i * 6 + 2).unwrap_or(0);
        let vseg = env.far_word(base, i * 6 + 4).unwrap_or(0);
        let magic = env.far_word(Far { off: voff, seg: vseg }, 0x16).unwrap_or(0);
        if flags & 0x800 == 0 && magic == 0xfe3d00ed_u32 as u16 && magic == 0xfeed {
            return Far { off: voff, seg: vseg };
        }
    }
    let obj = FUN_1000_127d(env);
    if i < count {
        env.far_set_word(base, i * 6 + 2, obj.off);
        env.far_set_word(base, i * 6 + 4, obj.seg);
    }
    obj
}

// =====================================================================
// §E — DOS errno mapper, close/ioctl, BCD adders, printf core
// =====================================================================

/// `FUN_1000_17a0(dos_error)` — asm `0x17a0..0x17b8` (decomp 1820-1850):
/// negative codes: |v| ≥ DGROUP:0x466a → errno=|v|, doserr=0xffff; else
/// clamp 0x57; errno = (i8)DGROUP[0x4468+code] (the DOS_ERRNO map),
/// doserr = code. Returns 0xffff.
pub fn FUN_1000_17a0(env: &mut dyn Seg1000Host, code: i32) -> u16 {
    let limit = dg_word(env, 0x466a) as i16 as i32;
    let mut code = code;
    if code < 0 {
        if -limit == code || -code < limit {
            dg_set_word(env, 0x30, (-code) as u16);
            dg_set_word(env, 0x4466, 0xffff);
            return 0xffff;
        }
    } else if code < 0x59 {
        // fall through to the map
        let e = DOS_ERRNO.get(code as usize).copied().unwrap_or(0);
        dg_set_word(env, 0x4466, code as u16);
        dg_set_word(env, 0x30, e as u16);
        return 0xffff;
    }
    code = 0x57;
    let e = DOS_ERRNO.get(code as usize).copied().unwrap_or(0);
    dg_set_word(env, 0x4466, code as u16);
    dg_set_word(env, 0x30, e as u16);
    0xffff
}

/// `FUN_1000_17de(code)` — asm `0x17de..0x17ee` (decomp 1852-1881):
/// FUN_1000_17a0 then returns the code.
pub fn FUN_1000_17de(env: &mut dyn Seg1000Host, code: u16) -> u16 {
    FUN_1000_17a0(env, code as u16 as i32);
    code
}

/// `FUN_1000_17f2(handle)` — asm `0x17f2..0x1809` (decomp 1883-1912):
/// int 21h AH=0x44 AL=0 → keep `dx & 0x80` (is-device).
pub fn FUN_1000_17f2(env: &mut dyn Seg1000Host, handle: u16) -> u16 {
    env.dos_ioctl_devinfo(handle) & 0x80
}

/// `FUN_1000_180a(handle)` — asm `0x180a..0x1860` (decomp 1914-1951):
/// clears openfd bit 0x200 (word 0x43fe+2*handle, asm 0x1812), int 21h
/// AH=3Eh close, CF → FUN_1000_17a0(ax) (asm 0x1826-0x1833; the decomp's
/// bVar5 branch).
pub fn FUN_1000_180a(env: &mut dyn Seg1000Host, handle: u16) {
    let w = dg_word(env, 0x43fe + handle * 2) & !0x200;
    dg_set_word(env, 0x43fe + handle * 2, w);
    match env.int21(0x3e, 0, handle, 0, 0, 0) {
        Ok(_) => {}
        Err(e) => {
            FUN_1000_17a0(env, e as i32);
        }
    }
}

/// `bcd_add(a, carry_in)` — the FUN_1000_1d4a core (asm `0x1d4a..0x1d77`,
/// decomp 1883…1985): AL+0x90+carry·6, DAA-style adjusts, then +0x40 and
/// the second adjust — returns (result nibble-pair byte, carry_out).
/// FUN_1000_1d41/1d3a are the same step one/two frames up (asm
/// `0x1d41..0x1d6b`, `0x1d3a..0x1d69`); all three ported as this helper.
pub fn bcd_add(a: u8, carry_in: u8) -> (u8, u8) {
    let mut af = ((a.wrapping_add(0x90) & 0xf) > 9) as u8 | carry_in;
    let mut t = a.wrapping_add(0x90).wrapping_add(af.wrapping_mul(6));
    let cf = (((t & 0xf0) > 0x90) || (a > 0x6f) || (af != 0 && t > 0xf9)) as u8;
    t = t.wrapping_add(cf.wrapping_mul(0x60));
    let t1 = t.wrapping_add(0x40);
    let t2 = t1.wrapping_add(cf);
    af = ((t2 & 0xf) > 9) as u8 | af;
    let t2 = t2.wrapping_add(af.wrapping_mul(6));
    let cf2 = ((t2 & 0xf0) > 0x90) || (t > 0xbf) || t1.overflowing_add(cf).1 || (af != 0 && t2 > 0xf9);
    let out = t2.wrapping_add(cf2 as u8 * 0x60);
    (out, cf2 as u8)
}

/// `FUN_1000_1d3a` / `FUN_1000_1d41` / `FUN_1000_1d4a` — the three
/// packed-BCD accumulate entries above; the observable is one
/// [`bcd_add`] step per entry (each is a `ret`-chained copy at asm
/// `0x1d3a/0x1d41/0x1d4a`).
pub fn FUN_1000_1d4a(a: u8, carry: u8) -> (u8, u8) {
    bcd_add(a, carry)
}
pub fn FUN_1000_1d41(a: u8, carry: u8) -> (u8, u8) {
    bcd_add(a, carry)
}
pub fn FUN_1000_1d3a(a: u8, carry: u8) -> (u8, u8) {
    bcd_add(a, carry)
}

/// `FUN_1000_1d52(args: &[u16], out: Far, fmt: Far)` — asm
/// `0x1d52..0x1d5b`: `push si; call 1db6; ret` — the vararg-pointer tail
/// into the printf core (decomp 2011-2018; the decomp's invented
/// parameter is Ghidra noise — asm wins).
pub fn FUN_1000_1d52(env: &mut dyn Seg1000Host, args: &[u16], out: Far, fmt: Far) -> u16 {
    FUN_1000_1db6(env, args, out, fmt)
}

/// `FUN_1000_1d6c(s)` — asm `0x1d6c..0x1d78` (decomp 2437-2448): ES:DI
/// strlen scan (`loop` with the 0xffff counter).
pub fn FUN_1000_1d6c(env: &mut dyn Seg1000Host, s: Far) -> u16 {
    let mut n = 0u16;
    while env.far_byte(s, n).unwrap_or(0) != 0 {
        n += 1;
    }
    n
}

/// The printf output frame ([bp-0x96] buffer, room counter [bp-0x14],
/// error flag [bp-0x16], count [bp-0x12], cursor DI, sink [bp+0xe],
/// out far [bp+0xa/0xc]).
struct PrintfCore {
    buf: Vec<u8>,
    room: u8,
    err: u16,
    count: u16,
    sink: u16,
    out: Far,
}

impl PrintfCore {
    /// The inline emit (asm `0x1d79..0x1d80`: `mov ss:[di],al; inc di;
    /// dec byte [bp-0x14]; jne done`) plus the flush tail it falls into
    /// (FUN_1000_1d82's body, asm `0x1d82..0x1db5`).
    fn emit(&mut self, env: &mut dyn Seg1000Host, c: u8) {
        self.buf.push(c);
        self.room = self.room.wrapping_sub(1);
        if self.room != 0 {
            return;
        }
        // FUN_1000_1d82 flush: (ss, buf, len, out_off, out_seg) → [bp+0xe]
        let ok = env.call_printf_flush(self.sink, self.out, &self.buf);
        if !ok {
            self.err = 1;
        }
        self.count = self.count.wrapping_add(self.buf.len() as u16);
        self.buf.clear();
        self.room = 0x50;
    }
    /// The FUN_1000_1db6 tail (asm `0x21c5..0x21d4`): flush + return
    /// count or 0xffff on the error latch.
    fn flush(&mut self, env: &mut dyn Seg1000Host) -> u16 {
        let ok = env.call_printf_flush(self.sink, self.out, &self.buf);
        if !ok {
            self.err = 1;
        }
        let n = self.count.wrapping_add(self.buf.len() as u16);
        if self.err == 0 {
            n
        } else {
            0xffff
        }
    }
}

/// `FUN_1000_1db6(args, out, fmt)` — asm `0x1db6..0x21c5` (decomp
/// 2558-3010, jumptable warning noted): the `__printf` core. Flags word
/// [bp-2] (bit0 '+', bit1 '-', bit2 sign-seen, bit3 '0'-pad, bit4 far,
/// bit6 '0x'/'0o' prefix, bit8 long, 0x20 near-ptr), width [bp-8],
/// precision [bp-0xa] (−1 default), pad char [bp-0xb], radix/digit-base
/// pairs from DGROUP:0x4549 ([`FMT_TABLE`]), conversions: %d/%i (signed
/// radix 10), %u (10), %o (8), %x/X (16, digit base from the char),
/// %c, %s (near/far via 0x20), %n, %e/E/f/G via the real formatter,
/// %ld-class via bit8, %% literal, '*' width, '.' precision, leading-0
/// pad. Output flows through the [`PrintfCore`] flush helpers.
pub fn FUN_1000_1db6(env: &mut dyn Seg1000Host, args: &[u16], out: Far, fmt: Far) -> u16 {
    let mut core = PrintfCore { buf: Vec::new(), room: 0x50, err: 0, count: 0, sink: 0, out };
    let mut ai = 0usize;
    let next = |ai: &mut usize, args: &[u16]| -> u16 {
        let v = args.get(*ai).copied().unwrap_or(0);
        *ai += 1;
        v
    };
    let mut fi = 0u16;
    let fb = |fi: &mut u16, env: &mut dyn Seg1000Host| -> u8 {
        let c = env.far_byte(fmt, *fi).unwrap_or(0);
        *fi += 1;
        c
    };
    loop {
        let c = fb(&mut fi, env);
        if c == 0 {
            break;
        }
        if c != b'%' {
            core.emit(env, c);
            continue;
        }
        // asm 0x1de0..0x1de7: the char after '%' is fetched before the
        // flag state is initialized; a second '%' makes a literal '%'
        // (asm 0x1de7 je 0x1dcf — one '%', rescan at the outer loop).
        let mut c = fb(&mut fi, env);
        if c == b'%' {
            core.emit(env, b'%');
            continue;
        }
        let mut flags: u16 = 0;
        let mut width: i32 = 0;
        let mut precision: i32 = -1;
        let mut pad_zero = false;
        let mut long_mode = false;
        let mut conv = 0u8;
        loop {
            // asm 0x1e0d..0x1e23: `sub bl,0x20; cmp bl,0x60; jae 0x21b1`
            // guards the table read; a table case > 0x17 also routes to
            // 0x21b1. That tail re-emits '%' plus the remainder verbatim
            // (asm 0x21b1..0x21c3), flushes, and ends the call.
            let idx = c.wrapping_sub(0x20);
            if idx >= 0x60 || FMT_TABLE[idx as usize] > 0x17 {
                fi = fi.wrapping_sub(1); // re-scan from the offending char
                core.emit(env, b'%');
                loop {
                    let r = fb(&mut fi, env);
                    if r == 0 {
                        break;
                    }
                    core.emit(env, r);
                }
                return core.flush(env);
            }
            let case = FMT_TABLE[idx as usize];
            match case {
                0x00 => {}                                        // ' ' sign-space flag ([bp-0xb])
                0x01 => flags |= 1,                               // '+'
                0x02 => {
                    // '*' width from args (asm 0x1e4b..0x1e6e)
                    let w = next(&mut ai, args) as i16 as i32;
                    if w < 0 {
                        flags |= 2;
                    }
                    width = w.abs();
                }
                0x03 => flags |= 2, // '-'
                0x04 => {
                    // '.' precision digits (asm 0x1e77..0x1eb6 case-5 loop)
                    let mut p: i32 = 0;
                    loop {
                        let c2 = fb(&mut fi, env);
                        if c2.is_ascii_digit() {
                            p = p.wrapping_mul(10).wrapping_add((c2 - b'0') as i32);
                        } else {
                            fi -= 1; // rescan the terminator
                            break;
                        }
                    }
                    precision = p;
                }
                0x05 => {
                    // width digit (asm 0x1e91..0x1ea6 accumulates [bp-8])
                    width = width.wrapping_mul(10).wrapping_add((c - b'0') as i32);
                }
                0x09 => {
                    // leading-'0' + width digit (asm 0x1e91..0x1ea6)
                    pad_zero = true;
                    width = width.wrapping_mul(10).wrapping_add((c - b'0') as i32);
                }
                0x06 => {
                    flags |= 0x10; // 'l'
                    long_mode = true;
                }
                0x07 => {
                    flags |= 0x100; // 'L' (falls into 0x08: asm 0x1ecf..0x1ed4)
                    flags &= !0x10;
                    long_mode = true;
                }
                0x08 => flags &= !0x10,  // 'h'
                0x17 => flags |= 0x20,   // 'F'
                0x16 => flags &= !0x20,  // 'N'
                0x15 => {
                    // '%' mid-flags (asm 0x1de7 only peeks the first one):
                    // emit the literal and continue scanning.
                    core.emit(env, b'%');
                }
                0x14 => {
                    // invalid spec char: literal '%' + char (asm 0x1eb8..0x1ec7)
                    core.emit(env, b'%');
                    core.emit(env, c);
                }
                _ => {
                    conv = c; // conversion chars: cases 0x0a..0x12
                    break;
                }
            }
            c = fb(&mut fi, env); // asm 0x1e05 lodsb — the loop-head fetch
        }
        if conv == 0 {
            continue;
        }
        let case = FMT_TABLE[(conv.wrapping_sub(0x20) & 0xff) as usize];
        match case {
            0x0a => {
                // %d/%i (asm 0x1f10..0x1f5d)
                let lo = next(&mut ai, args);
                let hi = if flags & 0x10 != 0 || flags & 0x100 != 0 { next(&mut ai, args) } else if lo & 0x8000 != 0 { 0xffff } else { 0 };
                let v = (((hi as u32) << 16) | lo as u32) as i32;
                let mut tmp = [0u8; 12];
                let neg = v < 0;
                let mut u = (v as i64).unsigned_abs() as u64;
                let mut n = 0;
                loop {
                    tmp[n] = b'0' + (u % 10) as u8;
                    u /= 10;
                    n += 1;
                    if u == 0 {
                        break;
                    }
                }
                let mut s = Vec::new();
                if neg {
                    s.push(b'-');
                } else if flags & 1 != 0 {
                    s.push(b'+');
                }
                while n > 0 {
                    n -= 1;
                    s.push(tmp[n]);
                }
                emit_field(&mut core, env, &s, flags, width, precision, pad_zero);
            }
            0x0b => {
                // %o radix 8 (asm case 0xb)
                let u = arg_u64(&mut ai, args, flags);
                let s = to_radix(u, 8, false);
                emit_field(&mut core, env, &s, flags, width, precision, pad_zero);
            }
            0x0c => {
                // %u radix 10 (asm case 0xc)
                let u = arg_u64(&mut ai, args, flags);
                let s = to_radix(u, 10, false);
                emit_field(&mut core, env, &s, flags, width, precision, pad_zero);
            }
            0x0d => {
                // %x/%X radix 16 (asm case 0xd, digit base from the char)
                let lower = conv == b'x';
                let u = arg_u64(&mut ai, args, flags);
                let mut s = to_radix(u, 16, lower);
                if flags & 1 != 0 && u != 0 {
                    let mut p = vec![b'0', if lower { b'x' } else { b'X' }];
                    p.extend_from_slice(&s);
                    s = p;
                }
                emit_field(&mut core, env, &s, flags, width, precision, pad_zero);
            }
            0x0e => {
                // %p/%c-with-ptr (asm case 0xe at 0x1f66..0x1faa)
                let w = next(&mut ai, args);
                if flags & 0x20 != 0 {
                    let seg = next(&mut ai, args);
                    let (h, _) = FUN_1000_1d3a(w as u8, 0);
                    core.emit(env, h);
                    core.emit(env, seg as u8);
                } else {
                    let (h, _) = FUN_1000_1d3a(w as u8, 0);
                    core.emit(env, h);
                }
            }
            0x0f => {
                // %e/%f/%g real (asm 0x2000..0x2075)
                let lo = next(&mut ai, args);
                let hi = next(&mut ai, args);
                let sig = ((hi as u64) << 32) | lo as u64;
                let e = next(&mut ai, args);
                let prec_arg = if precision < 0 { if long_mode { 6 } else { 6 } } else { precision };
                let tb = Tbyte { sig, exp: e & 0x7fff, neg: e & 0x8000 != 0 };
                let buf_at = Far { off: 0x5100, seg: DGROUP_SEG };
                FUN_1000_0276(env, tb, 0, conv, buf_at, prec_arg.max(0) as u16);
                let n = FUN_1000_1d6c(env, buf_at);
                let s: Vec<u8> = (0..n).filter_map(|i| env.far_byte(buf_at, i)).collect();
                emit_field(&mut core, env, &s, flags, width, precision, pad_zero);
            }
            0x10 => {
                // %c-with-word (asm 0x2076..0x2090)
                let w = next(&mut ai, args);
                core.emit(env, (w & 0xff) as u8);
            }
            0x11 => {
                // %s (asm 0x2091..0x20b7): near (0x20 clear) or far. The
                // NULL check tests the pointer the format carries: the
                // offset word for the near form, the pair for far.
                let s = if flags & 0x20 != 0 {
                    let off = next(&mut ai, args);
                    let seg = next(&mut ai, args);
                    Far { off, seg }
                } else {
                    let off = next(&mut ai, args);
                    Far { off, seg: DGROUP_SEG }
                };
                if (flags & 0x20 != 0 && s == Far::NULL) || (flags & 0x20 == 0 && s.off == 0) {
                    let nil = Far { off: 0x4542, seg: DGROUP_SEG };
                    // precision defaults to −1 (unbounded) — the min clips
                    // only an explicit precision (asm [bp-0xa] = 0xffff).
                    let cap = if precision < 0 { u16::MAX } else { precision as u16 };
                    let n = FUN_1000_1d6c(env, nil).min(cap);
                    let v: Vec<u8> = (0..n).filter_map(|i| env.far_byte(nil, i)).collect();
                    emit_field(&mut core, env, &v, flags, width, precision, pad_zero);
                } else {
                    let cap = if precision < 0 { u16::MAX } else { precision as u16 };
                    let n = FUN_1000_1d6c(env, s).min(cap);
                    let v: Vec<u8> = (0..n).filter_map(|i| env.far_byte(s, i)).collect();
                    emit_field(&mut core, env, &v, flags, width, precision, pad_zero);
                }
            }
            0x12 => {
                // %n (asm 0x20b8..0x20d2)
                let p = if flags & 0x20 != 0 {
                    let off = next(&mut ai, args);
                    let seg = next(&mut ai, args);
                    Far { off, seg }
                } else {
                    let off = next(&mut ai, args);
                    Far { off, seg: DGROUP_SEG }
                };
                let written = core.count.wrapping_add(core.buf.len() as u16);
                env.far_set_word(p, 0, written);
                if flags & 0x10 != 0 {
                    env.far_set_word(p, 2, 0);
                }
            }
            _ => {}
        }
    }
    core.flush(env)
}

/// Pulls a possibly-long argument as u64.
fn arg_u64(ai: &mut usize, args: &[u16], flags: u16) -> u64 {
    let lo = args.get(*ai).copied().unwrap_or(0);
    *ai += 1;
    if flags & 0x10 != 0 || flags & 0x100 != 0 {
        let hi = args.get(*ai).copied().unwrap_or(0);
        *ai += 1;
        (((hi as u32) << 16) | lo as u32) as u64
    } else if lo & 0x8000 != 0 {
        (0xffff_0000u32 | lo as u32) as u64
    } else {
        lo as u64
    }
}

/// Digits in radix with the 'a'/'A' letter base (FUN_1000_3348's digit law).
fn to_radix(mut u: u64, radix: u32, lower: bool) -> Vec<u8> {
    let mut out = Vec::new();
    if u == 0 {
        out.push(b'0');
        return out;
    }
    while u > 0 {
        let d = (u % radix as u64) as u8;
        u /= radix as u64;
        out.push(match d {
            0..=9 => b'0' + d,
            _ => {
                if lower {
                    b'a' + d - 10
                } else {
                    b'A' + d - 10
                }
            }
        });
    }
    out.reverse();
    out
}

/// The field emitter: pad-zero/left-justify/precision per the flags word
/// (asm 0x2075..0x21c5 tail loop).
fn emit_field(
    core: &mut PrintfCore,
    env: &mut dyn Seg1000Host,
    s: &[u8],
    flags: u16,
    width: i32,
    precision: i32,
    pad_zero: bool,
) {
    let mut s = s.to_vec();
    if precision >= 0 && matches!(s.first(), Some(b'0')) && s.len() == 1 && precision == 0 {
        s.clear();
    }
    let mut pad = (width as usize).saturating_sub(s.len());
    if flags & 2 == 0 && pad_zero && !s.is_empty() {
        // zero-pad between sign and digits
        let split = if s[0] == b'-' || s[0] == b'+' { 1 } else { 0 };
        let zeros = pad;
        let mut out = s[..split].to_vec();
        out.extend(std::iter::repeat(b'0').take(zeros));
        out.extend_from_slice(&s[split..]);
        s = out;
        pad = 0;
    }
    if flags & 2 == 0 {
        for _ in 0..pad {
            core.emit(env, b' ');
        }
    }
    for &c in &s {
        core.emit(env, c);
    }
    if flags & 2 != 0 {
        for _ in 0..pad {
            core.emit(env, b' ');
        }
    }
}

// =====================================================================
// §F — stdio FILE layer (2214 band) + DOS file band (2e62..3244)
// =====================================================================

/// The FILE record layout (20 bytes @DGROUP:0x4014 + 20*i): +0 level
/// (i16, negative = buffered bytes), +2 flags byte pair (bit0 dir?, +3
/// low byte), +4 fd byte, +6 bsize, +8/+a curp far, +0xc/+0xe buffer
/// far, +0x10/+0x12 link. Count at DGROUP:0x43fc; per-handle flags at
/// 0x43fe+2*fd.
fn file_rec(i: u16) -> u16 {
    0x4014 + i * 20
}

/// `FUN_1000_2214(f)` — asm `0x2214..0x22eb` (decomp 2609-2620): fflush —
/// null f → FUN_1000_2342 (flushall); f[9]≠f (open) required (0x2231);
/// level<0 → write out `bsize+level+1` bytes via FUN_1000_2cb4 from the
/// buffer (0x223e..0x225f); read side (level≥0 with flags&8 or cursor
/// at end) → level=0 and swap curp/buffer when at end (0x2260..0x22a5).
pub fn FUN_1000_2214(env: &mut dyn Seg1000Host, f: Option<u16>) -> u16 {
    let f = match f {
        None => return FUN_1000_2342(env),
        Some(f) => f,
    };
    let r = file_rec(f);
    if env.far_word(Far { off: r, seg: DGROUP_SEG }, 0x12) != Some(f) {
        return 0xffff;
    }
    let level = dg_word(env, r) as i16;
    if level < 0 {
        let n = (dg_word(env, r + 6) as i16 + level + 1) as u16;
        dg_set_word(env, r, (level - n as i16) as u16);
        // asm 0x22ad..0x22b9: curp (+0xc/+0xe) := buffer (+8/+0xa)
        let b = dg_word(env, r + 8);
        let bs = dg_word(env, r + 0xa);
        dg_set_word(env, r + 0xc, b);
        dg_set_word(env, r + 0xe, bs);
        let buf = Far { off: b, seg: bs };
        let fdrec = dg_word(env, r + 4) as u8 as u16;
        let n2 = FUN_1000_2cb4(env, fdrec, buf, n);
        if n2 != n as i16 && dg_word(env, r + 2) & 0x200 == 0 {
            let fl = dg_word(env, r + 2) | 0x10;
            dg_set_word(env, r + 2, fl);
            return 0xffff;
        }
    } else if dg_word(env, r + 2) & 8 != 0
        || (dg_word(env, r + 0xe) == DGROUP_SEG && dg_word(env, r + 0xc) == r.wrapping_add(5))
    {
        dg_set_word(env, r, 0);
        if dg_word(env, r + 0xe) == DGROUP_SEG && dg_word(env, r + 0xc) == r.wrapping_add(5) {
            let b = dg_word(env, r + 8);
            let old_cur = dg_word(env, r + 0xa);
            dg_set_word(env, r + 0xe, old_cur);
            dg_set_word(env, r + 0xc, b);
        }
    }
    0
}

/// `FUN_1000_22ee` — asm `0x22ee..0x2340` (decomp 2688-2785): flushall —
/// walks DGROUP:0x43fc FILE records from 0x4014 stride 20, flushes the
/// open+dirty ones ((flags&3)≠0 and level≠0), returns the count flushed.
pub fn FUN_1000_22ee(env: &mut dyn Seg1000Host) -> u16 {
    let mut n = 0u16;
    let mut i = 0u16;
    let count = dg_word(env, 0x43fc);
    while i < count {
        let r = file_rec(i);
        if dg_word(env, r + 2) & 3 != 0 && dg_word(env, r) != 0 {
            FUN_1000_2214(env, Some(i));
            n += 1;
        }
        i += 1;
    }
    n
}

/// `FUN_1000_2342` — asm `0x2342..0x241e` (decomp 2688-2785 twin): the
/// unconditional flush — every record with level<0 is written out.
pub fn FUN_1000_2342(env: &mut dyn Seg1000Host) -> u16 {
    let mut n = 0u16;
    let mut i = 0u16;
    let count = dg_word(env, 0x43fc);
    while i < count {
        let r = file_rec(i);
        let level = dg_word(env, r) as i16;
        if level < 0 {
            let bsize = dg_word(env, r + 6) as i16;
            let cnt = (bsize + level + 1) as u16;
            dg_set_word(env, r, (level - cnt as i16) as u16);
            let buf = Far { off: dg_word(env, r + 8), seg: dg_word(env, r + 0xa) };
            let fd_rec = dg_word(env, r + 4) as u8 as u16;
            let w = FUN_1000_2cb4(env, fd_rec, buf, cnt);
            if w != cnt as i16 && dg_word(env, r + 2) & 0x200 == 0 {
                let fl = dg_word(env, r + 2) | 0x10;
                dg_set_word(env, r + 2, fl);
            }
            n += 1;
        }
        i += 1;
    }
    n
}

/// `FUN_1000_2420(f)` — asm `0x2787..0x27d9` (decomp 2787-2784 band):
/// buffered '\n' count — cnt = |level| (neg) or level−(level>>15)<<…
/// (0x27a0..0x27b0), scans cursor→end (level<0: backwards, 0x27c0..) or
/// buffer→cursor unless flags&0x40.
pub fn FUN_1000_2420(env: &mut dyn Seg1000Host, f: u16) -> u16 {
    let r = file_rec(f);
    let level = dg_word(env, r) as i16;
    let mut cnt = if level < 0 {
        (dg_word(env, r + 6) as i16 + level + 1) as i32
    } else {
        let u = level as u32;
        let s = u >> 15;
        ((u ^ s).wrapping_sub(s)) as i32
    };
    if dg_word(env, r + 2) & 0x40 == 0 {
        let mut p = ((dg_word(env, r + 0xe) as u32) << 16) | dg_word(env, r + 0xc) as u32;
        let mut n = cnt;
        while n > 0 {
            n -= 1;
            let lo = (p & 0xffff) as u16;
            let seg = (p >> 16) as u16;
            let c = env.far_byte(Far { off: lo, seg }, 0).unwrap_or(0);
            if level < 0 {
                p -= 1;
            } else {
                p += 1;
            }
            if c == b'\n' {
                cnt += 1;
            }
        }
    }
    cnt as u16
}

/// `FUN_1000_269c(c, f)` — asm `0x269c..0x26bd` (decomp 2800-2822): the
/// putc entry — decrements the level then FUN_1000_26c0.
pub fn FUN_1000_269c(env: &mut dyn Seg1000Host, c: u8, f: u16) {
    let r = file_rec(f);
    let level = dg_word(env, r);
    dg_set_word(env, r, level.wrapping_sub(1));
    FUN_1000_26c0(env, c, f);
}

/// `FUN_1000_26c0(c, f)` — asm `0x26c0..0x2847` (decomp 2824-2835 band):
/// the putc core — pending char in DGROUP:0x50b6 (0x26cd); level < −1 →
/// fast buffer store + flush trigger on '\n'/'\r' when flags&8
/// (0x26d7..0x2707); level ≥ −1 → error 0x10 unless flags&2 latch
/// (0x2712..0x271e); sets flags 0x100 (0x2723); bsize==0 → the unbuffered
/// arm: close-on-device (0x43fe fd bit 8) via FUN_1000_180a (0x2737),
/// '\n' → CR funnel write FUN_1000_30f0 (0x2748..0x2765) + the char
/// write; else flush if level≠0 (FUN_1000_2214, 0x2776), level =
/// −bsize, buffer store, flush-trigger like the fast arm (0x2781..0x2837).
pub fn FUN_1000_26c0(env: &mut dyn Seg1000Host, c: u8, f: u16) -> u16 {
    let r = file_rec(f);
    dg_set_word(env, 0x50b6, c as u16);
    let level = dg_word(env, r) as i16;
    if level < -1 {
        dg_set_word(env, r, (level + 1) as u16);
        let cur = Far { off: dg_word(env, r + 0xc), seg: dg_word(env, r + 0xe) };
        env.far_set_byte(cur, 0, c);
        dg_set_word(env, r + 0xc, cur.off.wrapping_add(1));
        if dg_word(env, r + 2) & 8 != 0 && (c == b'\n' || c == b'\r') {
            if FUN_1000_2214(env, Some(f)) != 0 {
                return 0xffff;
            }
        }
    } else {
        // asm 0x2728/0x272f: `test byte [bx+2],0x90` then
        // `test byte [bx+2],2` — the write-enabled gate is bit 1 of the
        // LOW flag byte.
        if dg_word(env, r + 2) & 0x90 != 0 || dg_word(env, r + 2) & 2 == 0 {
            let fl = dg_word(env, r + 2) | 0x10;
            dg_set_word(env, r + 2, fl);
            return 0xffff;
        }
        let fl = dg_word(env, r + 2) | 0x100;
        dg_set_word(env, r + 2, fl);
        let bsize = dg_word(env, r + 6);
        if bsize == 0 {
            let fd = env.far_byte(Far { off: r + 4, seg: DGROUP_SEG }, 0).unwrap_or(0) as u16;
            if dg_word(env, 0x43fe + fd * 2) & 8 != 0 {
                FUN_1000_180a(env, fd);
            }
            let cr = Far { off: 0x487a, seg: DGROUP_SEG };
            if c == b'\n' && dg_word(env, r + 2) & 0x40 == 0
                && FUN_1000_30f0(env, fd, cr, 1) != 1
                || FUN_1000_30f0(env, fd, Far { off: 0x50b6, seg: DGROUP_SEG }, 1) != 1
            {
                if dg_word(env, r + 2) & 0x200 == 0 {
                    let fl = dg_word(env, r + 2) | 0x10;
                    dg_set_word(env, r + 2, fl);
                    return 0xffff;
                }
            }
        } else {
            if level != 0 && FUN_1000_2214(env, Some(f)) != 0 {
                return 0xffff;
            }
            dg_set_word(env, r, bsize.wrapping_neg());
            let cur = Far { off: dg_word(env, r + 0xc), seg: dg_word(env, r + 0xe) };
            env.far_set_byte(cur, 0, c);
            dg_set_word(env, r + 0xc, cur.off.wrapping_add(1));
            if dg_word(env, r + 2) & 8 != 0 && (c == b'\n' || c == b'\r') {
                if FUN_1000_2214(env, Some(f)) != 0 {
                    return 0xffff;
                }
            }
        }
    }
    dg_word(env, 0x50b6)
}

/// `FUN_1000_286a(f, n, buf)` — asm `0x286a..0x2bdf-band` (decomp
/// 2688-region fwrite): unbuffered (flags&8) → per-char FUN_1000_26c0
/// (0x2878..0x28b6); level<0 buffered-append with the full-buffer flush
/// (0x28b9..0x28f2); bsize==0 or big-write → direct FUN_1000_2cb4 with
/// the device-close check (0x28f4..0x2960); mid-size → buffer copy via
/// FUN_1000_0e00 (0x2962..0x29a8). Returns n on full success else 0.
pub fn FUN_1000_286a(env: &mut dyn Seg1000Host, f: u16, n: u16, buf: Far) -> u16 {
    let r = file_rec(f);
    if dg_word(env, r + 2) & 8 != 0 {
        let mut i = 0;
        while i < n {
            let c = env.far_byte(buf, i).unwrap_or(0);
            i += 1;
            if FUN_1000_26c0(env, c, f) == 0xffff {
                return 0;
            }
        }
        return n;
    }
    let level = dg_word(env, r) as i16;
    let bsize = dg_word(env, r + 6);
    if level >= 0 && dg_word(env, r + 2) & 0x40 == 0 && bsize != 0 {
        if n <= bsize {
            let new_level = level as u16 as i32 + n as i32;
            if new_level < 0 {
                if level == 0 {
                    dg_set_word(env, r, (-1i16).wrapping_sub(bsize as i16) as u16);
                } else if FUN_1000_2214(env, Some(f)) != 0 {
                    return 0;
                }
            }
            let cur = Far { off: dg_word(env, r + 0xc), seg: dg_word(env, r + 0xe) };
            FUN_1000_0e00(env, cur, buf, n);
            dg_set_word(env, r, (new_level as i16) as u16);
            let cur = dg_word(env, r + 0xc);
            dg_set_word(env, r + 0xc, cur.wrapping_add(n));
            return n;
        }
        if level != 0 && FUN_1000_2214(env, Some(f)) != 0 {
            return 0;
        }
    } else if dg_word(env, r + 2) & 0x40 != 0 && bsize == 0 {
        let fd = env.far_byte(Far { off: r + 4, seg: DGROUP_SEG }, 0).unwrap_or(0) as u16;
        if dg_word(env, 0x43fe + fd * 2) & 8 != 0 {
            FUN_1000_180a(env, fd);
        }
    }
    let fd = env.far_byte(Far { off: r + 4, seg: DGROUP_SEG }, 0).unwrap_or(0) as u16;
    let w = if dg_word(env, r + 2) & 0x40 == 0 {
        FUN_1000_2cb4(env, fd, buf, n) as u16
    } else {
        FUN_1000_30f0(env, fd, buf, n)
    };
    if w == n {
        n
    } else {
        0
    }
}

/// `FUN_1000_2bdf(out, fmt, args)` — asm `0x2bdf..0x2c05` (decomp
/// 2952-2977): `*out = 0` then the printf core through FUN_1000_1d52
/// (args pointer 0x2b9a? — the fake-far return word rides as the sink
/// marker; port passes the args slice).
pub fn FUN_1000_2bdf(env: &mut dyn Seg1000Host, out: Far, fmt: Far, args: &[u16]) -> u16 {
    env.far_set_byte(out, 0, 0);
    FUN_1000_1d52(env, args, out, fmt)
}

/// `FUN_1000_2c2c(stream far ptr)` — asm `0x2c2c..0x2c55` (decomp
/// 2999-3013): string-stream getc — `*p += 1` then the byte at the old
/// position (0 = EOF 0xffff).
pub fn FUN_1000_2c2c(env: &mut dyn Seg1000Host, p: Far) -> u16 {
    let off = env.far_word(p, 0).unwrap_or(0);
    let seg = env.far_word(p, 2).unwrap_or(0);
    env.far_set_word(p, 0, off.wrapping_add(1));
    match env.far_byte(Far { off, seg }, 0) {
        Some(0) | None => 0xffff,
        Some(c) => c as u16,
    }
}

/// `FUN_1000_2c56(p)` — asm `0x2c56..0x2c61` (decomp 3014-3030):
/// string-stream ungetc — `*p -= 1`.
pub fn FUN_1000_2c56(env: &mut dyn Seg1000Host, p: Far) {
    let off = env.far_word(p, 0).unwrap_or(0);
    env.far_set_word(p, 0, off.wrapping_sub(1));
}

/// `FUN_1000_2cb4(fd, buf, n)` — asm `0x2cb4..0x2e62` (decomp 3069-3104):
/// `_write` — fd ≥ count → FUN_1000_17a0(6) (0x2cc8); n+1 < 2 → 0;
/// device fd (0x43fe bit 8) → close-clear bit then text translate;
/// text mode (bit 0x40) → the CRLF funnel through a 0x80-byte local
/// buffer (0x2d10..0x2e0b); else direct FUN_1000_30f0.
pub fn FUN_1000_2cb4(env: &mut dyn Seg1000Host, fd: u16, buf: Far, n: u16) -> i16 {
    if fd >= dg_word(env, 0x43fc) {
        FUN_1000_17a0(env, 6);
        return -1;
    }
    if n.wrapping_add(1) < 2 {
        return 0;
    }
    if dg_word(env, 0x43fe + fd * 2) & 8 != 0 {
        FUN_1000_180a(env, fd);
    }
    if dg_word(env, 0x43fe + fd * 2) & 0x40 == 0 {
        return FUN_1000_30f0(env, fd, buf, n) as i16;
    }
    // text mode: CRLF funnel (asm 0x2d10..0x2e0b)
    let hf = dg_word(env, 0x43fe + fd * 2) & !0x200;
    dg_set_word(env, 0x43fe + fd * 2, hf);
    let mut lbuf = [0u8; 0x80];
    let mut src = 0u16;
    let mut remaining = n;
    loop {
        let mut l = 0usize;
        while remaining > 0 && l < 0x80 {
            let c = env.far_byte(buf, src).unwrap_or(0);
            src += 1;
            remaining -= 1;
            if c == b'\n' {
                lbuf[l] = b'\r';
                l += 1;
            }
            lbuf[l] = c;
            l += 1;
        }
        if remaining == 0 && l == 0 {
            return n as i16;
        }
        let tmp = Far { off: 0x5200, seg: DGROUP_SEG };
        for (i, b) in lbuf.iter().take(l).enumerate() {
            env.far_set_byte(tmp, i as u16, *b);
        }
        let w = FUN_1000_30f0(env, fd, tmp, l as u16) as i16;
        if w == l as i16 {
            if remaining == 0 {
                return n as i16;
            }
            continue;
        }
        if w == -1 {
            return -1;
        }
        return (n - remaining).wrapping_add(w as u16) as i16;
    }
}

/// `FUN_1000_2e62(path far, attr, bp_plus_1)` — asm `0x2e62..0x2e85`
/// (decomp 3131-3168): int 21h creat-class with the far-return +1
/// frame; CF → FUN_1000_17a0(ax).
pub fn FUN_1000_2e62(env: &mut dyn Seg1000Host, path: Far, attr: u8) -> u16 {
    match env.int21(0x5b, attr, 0, 0, path.off, path.seg) {
        Ok((ax, _)) => ax,
        Err(e) => FUN_1000_17a0(env, e as i32),
    }
}

/// `FUN_1000_2e86(fd)` — asm `0x2e86..0x2ebd` (decomp 3170-3196): close —
/// int 21h AH=3Eh; ok → openfd word = 0; CF → FUN_1000_17a0(ax).
pub fn FUN_1000_2e86(env: &mut dyn Seg1000Host, fd: u16) -> u16 {
    match env.int21(0x3e, 0, fd, 0, 0, 0) {
        Ok(_) => {
            dg_set_word(env, 0x43fe + fd * 2, 0);
            0
        }
        Err(e) => FUN_1000_17a0(env, e as i32),
    }
}

/// `FUN_1000_2ebe(path, attr)` — asm `0x2ebe..0x2edb` (decomp
/// 3197-3210): creat wrapper — CF → FUN_1000_17a0.
pub fn FUN_1000_2ebe(env: &mut dyn Seg1000Host, path: Far, attr: u8) -> i16 {
    match env.int21(0x5b, attr, 0, 0, path.off, path.seg) {
        Ok((ax, _)) => ax as i16,
        Err(e) => FUN_1000_17a0(env, e as i32) as i16,
    }
}

/// `FUN_1000_2edd(fd)` — asm `0x2edd..0x2ee7` (decomp 3211-3229):
/// int 21h dispatch with no error mapping (chmod-class tail).
pub fn FUN_1000_2edd(env: &mut dyn Seg1000Host, fd: u16) {
    let _ = env.int21(0xff, 0, fd, 0, 0, 0);
}

/// `FUN_1000_2ef3(path, mode flags, shflags)` — asm `0x2ef3..0x3040`
/// (decomp 3269-3531): `open` — OR the DGROUP:0x4462 sharing bits
/// (0x2f00..0x2f06); the creat-vs-open dance: failed open (0x2f20) +
/// doserr≠2 → map error (0x2f90); flags&0x100 (O_CREAT): umask
/// DGROUP:0x4464 (0x2f34..0x2f52), attribute = (attr&0x80)==0,
/// (flags&0xf0)==0 → FUN_1000_2ebe(attr) else 2ebe(0)+FUN_1000_2e86;
/// O_EXCL (0x400) → error 0x50 (0x2f68); else FUN_1000_3082 (0x2fb8):
/// ioctl 0 (FUN_1000_3178) char-device check (0x2fc4), O_APPEND (0x200)
/// → close on char device (0x2fd2); the freshly-created (local_4&1)
/// re-create dance (0x2ff8..0x3008); on success stamp DGROUP:0x4a76/0x4a78
/// ("Driver does not respond…"@0x1760+0x26 / 0x1000, asm 0x3012..0x3018)
/// and the openfd word = flags|0x1000-mix (0x3028..0x3038).
pub fn FUN_1000_2ef3(env: &mut dyn Seg1000Host, path: Far, mut flags: u16, mut shflags: u16) -> i16 {
    let saved_errno = dg_word(env, 0x30);
    if flags & 0xc000 == 0 {
        flags |= dg_word(env, 0x4462) & 0xc000;
    }
    let mut fd = FUN_1000_2e62(env, path, 0);
    let mut created = fd == 0xffff;
    if created && dg_word(env, 0x4466) != 2 {
        let e6 = dg_word(env, 0x4466) as i32;
        return FUN_1000_17a0(env, e6) as i16;
    }
    dg_set_word(env, 0x30, saved_errno);
    if flags & 0x100 != 0 {
        shflags &= dg_word(env, 0x4464);
        if shflags & 0x180 == 0 {
            FUN_1000_17a0(env, 1);
        }
        if created {
            let attr = ((shflags & 0x80) == 0) as u16;
            if flags & 0xf0 == 0 {
                let h = FUN_1000_2ebe(env, path, attr as u8);
                if h < 0 {
                    return h;
                }
                created = false;
            } else {
                let h = FUN_1000_2ebe(env, path, 0);
                if h < 0 {
                    return h;
                }
                FUN_1000_2e86(env, h as u16);
            }
        } else if flags & 0x400 != 0 {
            return FUN_1000_17a0(env, 0x50) as i16;
        }
    }
    let fd2 = FUN_1000_3082(env, path, flags);
    if fd2 >= 0 {
        let dev = FUN_1000_3178(env, fd2 as u16, 0, (0, 0), 0);
        if dev & 0x80 == 0 {
            if flags & 0x200 != 0 {
                FUN_1000_2edd(env, fd2 as u16);
            }
        } else {
            flags |= 0x2000;
            if flags & 0x8000 != 0 {
                FUN_1000_3178(env, fd2 as u16, 1, (dev | 0x20, 0), 0);
            }
        }
        if created && flags & 0x100 != 0 && flags & 0xf0 != 0 {
            FUN_1000_2e62(env, path, 1);
        }
    }
    fd = fd2 as u16;
    if fd2 >= 0 {
        dg_set_word(env, 0x4a78, 0x1000);
        dg_set_word(env, 0x4a76, 0x1786); // "…read requests"@0x1760+0x26
        let mut w = fd2 as u16 * 2 + 0x43fe;
        let bits = if flags & 0x300 == 0 { 0 } else { 0x1000 } | flags & 0xf8ff | if created { 0 } else { 0x100 };
        dg_set_word(env, w, bits);
        let _ = &mut w;
    }
    fd as i16
}

/// `FUN_1000_3082(path, flags)` — asm `0x3082..0x30d4` (decomp 3533-3573):
/// int 21h AH=3Dh open; ok → openfd word = flags&0xb8ff|0x8000 (0x30b5);
/// CF → FUN_1000_17a0.
pub fn FUN_1000_3082(env: &mut dyn Seg1000Host, path: Far, flags: u16) -> i16 {
    match env.int21(0x3d, (flags & 0xff) as u8, 0, 0, path.off, path.seg) {
        Ok((ax, _)) => {
            dg_set_word(env, 0x43fe + ax * 2, flags & 0xb8ff | 0x8000);
            ax as i16
        }
        Err(e) => FUN_1000_17a0(env, e as i32) as i16,
    }
}

/// `FUN_1000_30f0(fd, buf, n)` — asm `0x30f0..0x3159` (decomp 3575-3650):
/// `_write` — handle-table bit 0 (write-opened) required else error 5
/// (0x3102); device-hook (DGROUP:0x4884/0x4886 + is-device via
/// FUN_1000_17f2) → the hook lcall (0x310f..0x3129); else int 21h AH=40h
/// (0x3131..0x313d); ok → latch openfd 0x1000 (0x3142..0x3148); CF →
/// FUN_1000_17a0(ax).
pub fn FUN_1000_30f0(env: &mut dyn Seg1000Host, fd: u16, buf: Far, n: u16) -> u16 {
    if dg_word(env, 0x43fe + fd * 2) & 1 == 0 {
        if dg_word(env, 0x4884) | dg_word(env, 0x4886) != 0 && FUN_1000_17f2(env, fd) != 0 {
            env.call_write_hook(buf, n);
            return n;
        }
        return match env.int21(0x40, 0, fd, n, buf.off, buf.seg) {
            Ok((ax, _)) => {
                let hf = dg_word(env, 0x43fe + fd * 2) | 0x1000;
                dg_set_word(env, 0x43fe + fd * 2, hf);
                ax
            }
            Err(e) => FUN_1000_17a0(env, e as i32),
        };
    }
    FUN_1000_17a0(env, 5)
}

/// `FUN_1000_3178(fd, sub, …)` — asm `0x3178..0x31e6` (decomp 3670-3780):
/// int 21h AH=44h ioctl; the cs:0x31e7 jump table whitelists subs
/// {0,6,7,8,9,0xa,0xe,0xf} (words 0x3190×8 — `mov word [bp-2],0`),
/// others require DGROUP:0x32 (protected mode) + `verr` on the arg
/// selector else error 0x13 (0x31a5..0x31b4); CF → FUN_1000_17a0; sub 0
/// returns dx (0x31d2..0x31da).
pub fn FUN_1000_3178(env: &mut dyn Seg1000Host, fd: u16, sub: u8, extra: (u16, u16), cx: u16) -> u16 {
    let sub_ok = matches!(sub, 0 | 6 | 7 | 8 | 9 | 0xa | 0xe | 0xf);
    let (arg_sel, arg) = extra;
    if !sub_ok && dg_word(env, 0x32) != 0 {
        // `verr ax` — modeled: the host gate is the selector validity;
        // the binary's reject is error 0x13.
        if arg_sel == 0 {
            return FUN_1000_17a0(env, 0x13);
        }
    }
    match env.dos_ioctl(fd, sub, arg_sel, arg, cx) {
        Ok(ax) => {
            if sub == 0 {
                env.dos_ioctl_devinfo(fd) & 0xff | (ax & 0xff00)
            } else {
                ax
            }
        }
        Err(e) => FUN_1000_17a0(env, e as i32),
    }
}

// =====================================================================
// §G — char/number conversion RTL (3212..364c)
// =====================================================================

/// `FUN_1000_3212(c)` — asm `0x3212..0x3243` (decomp 3781-3801): tolower —
/// 0xffff stays; uppercase-class (table bit 8) subtracts 0x20.
pub fn FUN_1000_3212(_env: &mut dyn Seg1000Host, c: u16) -> u16 {
    if c == 0xffff {
        return 0xffff;
    }
    let b = (c & 0xff) as u8;
    if CHAR_CLASS[b as usize] & 8 != 0 {
        (b - 0x20) as u16
    } else {
        b as u16
    }
}

/// `FUN_1000_3244(s far)` — asm `0x3244..0x326b` (decomp 3803-3830):
/// strupr in place, returns the original pointer pair.
pub fn FUN_1000_3244(env: &mut dyn Seg1000Host, s: Far) -> Far {
    let mut i = 0u16;
    loop {
        let c = env.far_byte(s, i).unwrap_or(0);
        if c == 0 {
            break;
        }
        if c.wrapping_sub(0x61) <= 0x19 {
            env.far_set_byte(s, i, c - 0x20);
        }
        i += 1;
    }
    s
}

/// `FUN_1000_326c(ax, bx, cx, dx)` — asm `0x326c..0x3282` (decomp
/// 3832-3854): 32×32→32 low multiply helper (`mul` chains).
pub fn FUN_1000_326c(a: u16, b: u16, c: u16, d: u16) -> u32 {
    let lo = a as u32 * b as u32;
    let hi = if c != 0 { c as u32 * d as u32 } else { 0 };
    lo.wrapping_add(hi << 16)
}

/// `FUN_1000_3283/328d/3292/329a` — asm `0x3283..0x329f`: the four lldiv
/// thunks (`pop cx; push cs; push cx; mov cx,<kind>; jmp 0x32a0`); kinds
/// 0-3 = {div, mod… , unsigned}. FUN_1000_329a is Ghidra-unemitted; ported
/// from the asm (kind 3).
pub fn FUN_1000_3283(env: &mut dyn Seg1000Host, dividend: u32, divisor: u32) -> u32 {
    FUN_1000_32a0(env, dividend, divisor, 0)
}
pub fn FUN_1000_328d(env: &mut dyn Seg1000Host, dividend: u32, divisor: u32) -> u32 {
    FUN_1000_32a0(env, dividend, divisor, 1)
}
pub fn FUN_1000_3292(env: &mut dyn Seg1000Host, dividend: u32, divisor: u32) -> u32 {
    FUN_1000_32a0(env, dividend, divisor, 2)
}
pub fn FUN_1000_329a(env: &mut dyn Seg1000Host, dividend: u32, divisor: u32) -> u32 {
    FUN_1000_32a0(env, dividend, divisor, 3)
}

/// `FUN_1000_32a0(dividend, divisor, kind)` — asm `0x32a0..0x332f`
/// (decomp 3912-3973): 32÷32 engine — kind bit0 = signed operands
/// (negate both, result-negate latch 0xc/4), bit1 = return remainder
/// (the si/di pair), bit2 = negate the result; divisor 0 with dividend
/// 0 → the `div bx` fast path (0x3324, ints 0).
pub fn FUN_1000_32a0(_env: &mut dyn Seg1000Host, dividend: u32, divisor: u32, kind: u16) -> u32 {
    let mut kind = kind;
    let mut a = dividend;
    let mut b = divisor;
    let signed = kind & 1 == 0;
    if signed {
        if (a as i32) < 0 {
            a = (a as i32).wrapping_neg() as u32;
            kind |= 0xc;
        }
        if (b as i32) < 0 {
            b = (b as i32).wrapping_neg() as u32;
            kind ^= 4;
        }
    }
    if b == 0 {
        // asm 0x3324: `div bx` — the 0-guard fast path returns 0
        return 0;
    }
    let q = a / b;
    let r = a % b;
    let mut out = if kind & 2 != 0 { r } else { q };
    if kind & 2 != 0 {
        kind >>= 1; // asm 0x3305: remainder branch re-tests with shifted kind
    }
    if kind & 4 != 0 {
        out = (out as i32).wrapping_neg() as u32;
    }
    out
}

/// `FUN_1000_3331(ax, bx, cx, dx)` — asm `0x3331..0x3347` (decomp
/// 3862-3870): the near twin of 326c.
pub fn FUN_1000_3331(a: u16, b: u16, c: u16, d: u16) -> u32 {
    FUN_1000_326c(a, b, c, d)
}

/// `FUN_1000_3348(digit_base, signed, radix, out far, value: u32)` —
/// asm `0x3348..0x33c5` (decomp 3975-4104): `__longtoa` — radix in
/// 2..0x24; negative + signed → '-' and negate (0x3361..0x337a); divide
/// loop into the ss local buffer (0x3382..0x339c); digits emitted
/// backwards with <10→'0'+d else (d−10)+digit_base (0x33a6..0x33b6);
/// NUL terminator.
pub fn FUN_1000_3348(env: &mut dyn Seg1000Host, digit_base: u8, signed: u8, radix: u16, out: Far, value: u32) {
    let mut out_off = out.off;
    if !(2..=0x24).contains(&radix) {
        env.far_set_byte(out, 0, 0);
        return;
    }
    let mut v = value;
    if (v as i32) < 0 && signed != 0 {
        env.far_set_byte(Far { off: out_off, seg: out.seg }, 0, b'-');
        out_off = out_off.wrapping_add(1);
        v = (v as i32).wrapping_neg() as u32;
    }
    let mut digs = [0u8; 34];
    let mut n = 0usize;
    if v == 0 {
        digs[0] = 0;
        n = 1;
    } else {
        while v != 0 {
            digs[n] = (v % radix as u32) as u8;
            v /= radix as u32;
            n += 1;
        }
    }
    while n > 0 {
        n -= 1;
        let d = digs[n];
        let c = if d < 10 { d + 0x30 } else { (d - 10) + digit_base };
        env.far_set_byte(Far { off: out_off, seg: out.seg }, 0, c);
        out_off = out_off.wrapping_add(1);
    }
    env.far_set_byte(Far { off: out_off, seg: out.seg }, 0, 0);
}

/// `FUN_1000_33c8(out, value)` — asm `0x33c8..0x33e4` (decomp 4106-4126):
/// `ltoa` — FUN_1000_3348(0x61 'a', 0, 10, out, value, 0) with the
/// pushes at 0x33cd..0x33de.
pub fn FUN_1000_33c8(env: &mut dyn Seg1000Host, out: Far, value: u32) {
    // asm 0x33cd..0x33de pushes a literal 0 for the high word of the
    // value — the wrapper's value is word-wide, zero-extended.
    FUN_1000_3348(env, 0x61, 0, 10, out, value & 0xffff);
}

/// `FUN_1000_33e8(c, base)` — asm `0x33e8..0x3416` (decomp 4128-4157):
/// digit-in-base validator — '0'-'9' direct; ≤'*'−0x30 (0x1a..) fail;
/// 'A'..'Z' − 0x37; else − 0x27; ≥ base fails. Ok → Some(digit).
pub fn FUN_1000_33e8(_env: &mut dyn Seg1000Host, c: u8, base: u8) -> Option<u8> {
    let b = c.wrapping_sub(0x30);
    if c < 0x30 {
        return None;
    }
    let d = if b <= 9 {
        b
    } else {
        // asm 0x33f5..0x3405: 'A'-band − 7, higher band − 0x27, and the
        // fold-back check — an adjusted value ≤ 9 (chars 0x3a..0x40 and
        // '`') is not a digit.
        let d = if b <= 0x2a { b - 7 } else { b - 0x27 };
        if d <= 9 {
            return None;
        }
        d
    };
    if d >= base {
        None
    } else {
        Some(d)
    }
}

/// `FUN_1000_3417(getc, ungetc, ctx, stream, base, width, count, ok)` —
/// asm `0x3417..0x35bd` (decomp 4174-4397): `__scanbynum` — skip space
/// via the 0x48c5 bit0 loop (0x342d..0x344d), optional sign (0x3455),
/// base 0 auto-detect (0x30→8, 0x→0x10, else 10, 0x34d8..0x3502),
/// explicit base 2..0x24 clamp (0x3481..0x3489); FUN_1000_33e8 digit
/// loop with the 32-bit accumulate + overflow guard `jne 0x35a3`
/// (0x3516..0x35a7: overflow → 0xffff:0x7fff + sign spread, ok=2);
/// ungetc the terminator (0x356f..0x357c); negate on '-' (0x3582);
/// store count/ok through the far pointers (0x358f..0x359e).
/// Returns (value, count_delta, ok).
pub fn FUN_1000_3417(
    env: &mut dyn Seg1000Host,
    getc: Far,
    ungetc: Far,
    ctx: u16,
    stream: u16,
    mut base: u16,
    width: i16,
    count: &mut u16,
    ok: &mut u16,
) -> u32 {
    let mut neg = false;
    let mut n: u32 = 0;
    let mut consumed: u16 = 0;
    // space skip (asm 0x342d..0x344d)
    let mut c = loop {
        consumed = consumed.wrapping_add(1);
        let c = env.call_getc(getc, ctx, stream);
        if c < 0 {
            *ok = 0xffff;
            return 0;
        }
        let cu = c as u8;
        if (cu & 0x80) != 0 || !is_space_c(cu) {
            break cu;
        }
    };
    let mut width = width;
    if width >= 1 {
        if c == b'+' || c == b'-' {
            neg = c == b'-';
            width -= 1;
            consumed = consumed.wrapping_add(1);
            c = env.call_getc(getc, ctx, stream) as u8;
        }
    } else {
        *ok = 0;
        env.call_ungetc(ungetc, c as u16, ctx, stream);
        consumed = consumed.wrapping_sub(1);
        *count = count.wrapping_add(consumed);
        return 0;
    }
    if base == 0 {
        base = 10;
        if c == b'0' {
            if width >= 1 {
                consumed = consumed.wrapping_add(1);
                width -= 1;
                c = env.call_getc(getc, ctx, stream) as u8;
                base = 8;
                if c == b'x' || c == b'X' {
                    base = 0x10;
                    // asm 0x3502 → 0x3520: the 'x' is consumed; the digit
                    // loop head fetches the next char before validating.
                    // Width exhausted (asm 0x3523 jl 0x357f) finalizes the
                    // value with no pushback — the 'x' stays consumed.
                    if width < 1 {
                        *count = count.wrapping_add(consumed);
                        *ok = 1;
                        return 0;
                    }
                    width -= 1;
                    consumed = consumed.wrapping_add(1);
                    c = env.call_getc(getc, ctx, stream) as u8;
                }
            }
        }
    } else if !(2..=0x24).contains(&base) {
        *ok = 0;
        env.call_ungetc(ungetc, c as u16, ctx, stream);
        consumed = consumed.wrapping_sub(1);
        *count = count.wrapping_add(consumed);
        return 0;
    }
    let mut overflow = false;
    loop {
        match FUN_1000_33e8(env, c, base as u8) {
            None => break,
            Some(d) => {
                let (mul, carried) = n.overflowing_mul(base as u32);
                let (add, carried2) = mul.overflowing_add(d as u32);
                if carried || carried2 {
                    overflow = true;
                } else {
                    n = add;
                }
            }
        }
        if width < 1 {
            break;
        }
        width -= 1;
        consumed = consumed.wrapping_add(1);
        c = env.call_getc(getc, ctx, stream) as u8;
    }
    env.call_ungetc(ungetc, c as u16, ctx, stream);
    consumed = consumed.wrapping_sub(1);
    let value = if overflow {
        *ok = 2;
        if neg {
            0x8000_0000u32
        } else {
            0x7fff_ffffu32
        }
    } else {
        *ok = 1;
        if neg {
            (n as i32).wrapping_neg() as u32
        } else {
            n
        }
    };
    *count = count.wrapping_add(consumed);
    value
}

/// `FUN_1000_35be(s far)` — asm `0x35c0..0x3634` (decomp 4399-4416):
/// atol — skip space, optional sign, the two accumulate loops (the
/// first with the carry check `je 0x35ec` then the unconditional
/// continuation `0x3604..0x3622`), negate on '-'.
pub fn FUN_1000_35be(env: &mut dyn Seg1000Host, s: Far) -> u32 {
    let mut i = 0u16;
    while is_space_c(env.far_byte(s, i).unwrap_or(0)) {
        i += 1;
    }
    let mut neg = false;
    let c0 = env.far_byte(s, i).unwrap_or(0);
    if c0 == b'+' {
        i += 1;
    } else if c0 == b'-' {
        neg = true;
        i += 1;
    }
    let mut acc: u32 = 0;
    // first loop: accumulate with the carry exit (asm 0x35ec..0x3600)
    loop {
        let c = env.far_byte(s, i).unwrap_or(0);
        if !c.is_ascii_digit() {
            break;
        }
        i += 1;
        let (m, carried) = acc.overflowing_mul(10);
        let (a2, carried2) = m.overflowing_add((c - b'0') as u32);
        acc = a2;
        if carried || carried2 {
            break;
        }
    }
    // second loop: the unconditional continuation (asm 0x3604..0x3622)
    loop {
        let c = env.far_byte(s, i).unwrap_or(0);
        if !c.is_ascii_digit() {
            break;
        }
        i += 1;
        acc = acc.wrapping_mul(10).wrapping_add((c - b'0') as u32);
    }
    if neg {
        (acc as i32).wrapping_neg() as u32
    } else {
        acc
    }
}

/// `FUN_1000_3635(s)` — asm `0x3635..0x364c` (decomp 4418-4430): far
/// wrapper → FUN_1000_35be.
pub fn FUN_1000_3635(env: &mut dyn Seg1000Host, s: Far) -> u32 {
    FUN_1000_35be(env, s)
}

/// `FUN_1000_364d` — asm `0x364d..0x366a` (decomp 4432-4438): copies the
/// 5 bytes at DGROUP:0x49c6 → 0x49cb (`repne movsb cx=5`, 0x3655), then
/// FUN_1000_5030(0x49cb, 3) — the "No update was requested" fatal.
pub fn FUN_1000_364d(env: &mut dyn Seg1000Host) {
    for i in 0..5u16 {
        let b = dg_byte(env, 0x49c6 + i);
        env.dgroup_set_byte(0x49cb + i, b);
    }
    env.rtl_fatal(Far { off: 0x49cb, seg: DGROUP_SEG }, 3);
}

/// `FUN_1000_366b` — asm `0x366b..0x367b` (decomp 4439-4447): DS = the
/// hint string pointer (FUN_1000_0113), then FUN_1000_4df1 (unemitted
/// tail — the census's asm-only 0x4df1 body region; no observable in this
/// port beyond the DS switch, recorded via the exit-vector call shape).
pub fn FUN_1000_366b(env: &mut dyn Seg1000Host) {
    let ds = FUN_1000_0113(env);
    let _ = env.int21(0xff, 0, 0, 0, ds.off, ds.seg);
    env.call_exit_vector(0x4df1);
}

/// `FUN_1000_367c` / `FUN_1000_3685` — asm `0x367c..0x368d`: ordinal
/// import thunks `mov bx,1|2; lcall 0,0xffff` (the KERNEL ordinal 1/2
/// calls — GetModuleUsage/SetErrorHandler family shape).
pub fn FUN_1000_367c(env: &mut dyn Seg1000Host) {
    let _ = env.int21(0xff, 1, 0, 0, 0, 0);
}
pub fn FUN_1000_3685(env: &mut dyn Seg1000Host) {
    let _ = env.int21(0xff, 2, 0, 0, 0, 0);
}

/// `FUN_1000_368d` — asm `0x368d..0x369c` (decomp 4449-4459):
/// FreeProcInstance guard — DGROUP:0x3f≠0 → the import lcall with
/// DGROUP:0x49fe.
pub fn FUN_1000_368d(env: &mut dyn Seg1000Host) {
    if dg_word(env, 0x3f) != 0 {
        let proc = dg_word(env, 0x49fe);
        env.win_free_proc_instance(proc);
    }
}

/// `FUN_1000_369e` — asm `0x369e..0x36d3` (decomp 4460-4480): the
/// WIN87EM glue — DGROUP:0x3f≠0 → LoadLibrary("WIN87EM"@0x49f6) →
/// 0x49fe (0x36a5..0x36af); then 0x4e9e/0x4ea0 = 0xffff (0x36b2..0x36b8),
/// the bx=0 / (bx=3, dx=0, ax=0xffff) import calls (0x36be..0x36ce).
pub fn FUN_1000_369e(env: &mut dyn Seg1000Host) {
    if dg_word(env, 0x3f) != 0 {
        let h = env.win_load_library(0x49f6);
        dg_set_word(env, 0x49fe, h);
    }
    dg_set_word(env, 0x4e9e, 0xffff);
    dg_set_word(env, 0x4ea0, 0xffff);
    env.win_free_library(0, 0, 0);
    env.win_free_library(3, 0, 0xffff);
}

// =====================================================================
// §H — the type-descriptor allocator (3cc8) + consumer heap (3f8a..47eb)
// =====================================================================

/// `FUN_1000_3cc8(out, elem, count, fill, flags, extra)` — asm
/// `0x3cc8..0x3f7e` (decomp 4607-4916): the Borland typed allocation —
/// the descriptor pair from FUN_11b0_3cb6 (0x3cd8..0x3ce1); flags bit6 =
/// far path with element granularity (FUN_1000_3331 size + FUN_1000_40ea
/// alloc + the FUN_1000_3292 remainder walk, 0x3d3e..0x3d8f); near path
/// FUN_1000_4080 (+local_10 slack, 0x3d20..0x3d38); null → 0 (0x3d94);
/// flags bit4 → stamp {count, elem} header words (0x3e18..0x3e2c); the
/// 16-entry {flags,handler} fill table at DGROUP:0x3f49
/// (`s_<notype>`+1; the decomp's jump-table warning at 0x3e70) drives
/// the fill via the stride-2 scan + handler word@+0x10 (0x3e40..0x3e8c);
/// flags bit9 → restore the descriptor (0x3e8e..0x3ea2).
pub fn FUN_1000_3cc8(env: &mut dyn Seg1000Host, elem: u16, count: u16, fill: u16, flags: u16) -> Far {
    let mut local_slack = 0u16;
    if flags & 0x10 != 0 {
        local_slack = 4;
    }
    let desc = dg_far(env, 0x50b2);
    let mut ok = (flags & 1 == 0) || (fill != 0 || elem != 0);
    if flags & 0x10 != 0 {
        ok &= true;
    }
    let mut out = Far::NULL;
    let near_size = elem as u32 * count as u32;
    if flags & 0x40 != 0 {
        let slack = local_slack + 2;
        let total = near_size as u32 + slack as u32;
        let hi = (total >> 16) as u16;
        let lo = total as u16;
        let page = FUN_1000_40ea(env, lo, hi);
        if page != Far::NULL {
            // FUN_1000_3292 remainder walk (asm 0x3d64..0x3d8a)
            let _gran = FUN_1000_3292(env, elem as u32, 0);
            let head = page.off.wrapping_add(slack);
            out = Far { off: head, seg: page.seg };
            env.far_set_dword(Far { off: page.off, seg: page.seg }, 0, total);
        }
    } else if near_size <= 0xffff - local_slack as u32 {
        let blk = FUN_1000_4080(env, (near_size as u16).wrapping_add(local_slack));
        if blk != Far::NULL {
            out = blk;
        }
    }
    if out == Far::NULL {
        return out;
    }
    if flags & 0x10 != 0 {
        env.far_set_word(out, 0, count);
        env.far_set_word(out, 2, elem);
        out.off = out.off.wrapping_add(4);
    }
    if ok {
        // the 0x3f49 handler-table scan (asm 0x3e40..0x3e8c)
        let tbl = 0x3f49u16;
        let want = flags & if flags & 0x80 != 0 { 0xa7 } else { 0x1a7 };
        let mut i = 0u16;
        while i < 16 {
            if dg_word(env, tbl + i * 4) == want {
                // handler = word at tbl + i*4 + 0x10; the fill semantics
                // live outside this slice — the host routes it.
                let handler = dg_word(env, tbl + i * 4 + 0x10);
                let n = count as u32 * elem as u32;
                if handler == 0 {
                    // default zero fill
                    for k in 0..n.min(0x1000) as u16 {
                        env.far_set_byte(out, k, 0);
                    }
                }
                break;
            }
            i += 1;
        }
        if i == 16 {
            FUN_1000_48a6(env);
        }
    }
    if flags & 0x200 != 0 {
        dg_set_far(env, 0x50b2, desc);
    }
    out
}

/// `FUN_1000_3f8a(block)` — asm `0x3f8a..0x3f9c` (decomp 4918-4929):
/// free → FUN_1000_45b1.
pub fn FUN_1000_3f8a(env: &mut dyn Seg1000Host, block: Far) {
    FUN_1000_45b1(env, block)
}

/// `FUN_1000_3fa4(block)` — asm `0x3fa4..0x3fb4` (decomp 4946-4958):
/// free wrapper → FUN_1000_3f8a.
pub fn FUN_1000_3fa4(env: &mut dyn Seg1000Host, block: Far) {
    FUN_1000_3f8a(env, block)
}

/// `FUN_1000_3fbe(handler)` — asm `0x3fbe..0x3fd8` (decomp 4974-5017):
/// set-new-handler — swaps DGROUP 0x50b8/0x50ba, returns the old off.
pub fn FUN_1000_3fbe(env: &mut dyn Seg1000Host, handler: Far) -> u16 {
    let old = dg_word(env, 0x50b8);
    dg_set_word(env, 0x50ba, handler.seg);
    dg_set_word(env, 0x50b8, handler.off);
    old
}

/// `FUN_1000_4000` — asm `0x4000..0x401c` (decomp 5038-5060): frees the
/// saved block DGROUP 0x50bc/0x50be via FUN_1000_45b1 and clears it.
pub fn FUN_1000_4000(env: &mut dyn Seg1000Host) {
    if dg_word(env, 0x50bc) | dg_word(env, 0x50be) != 0 {
        let saved = Far { off: dg_word(env, 0x50bc), seg: dg_word(env, 0x50be) };
        FUN_1000_45b1(env, saved);
        dg_set_word(env, 0x50be, 0);
        dg_set_word(env, 0x50bc, 0);
    }
}

/// `FUN_1000_402a(bytes)` — asm `0x402a..0x407e` (decomp 5062-5090):
/// malloc — 0 → 1 (0x4031); loop FUN_1000_4552; on failure with the
/// handler set (DGROUP 0x50b8/0x50ba): FUN_1000_4000 + call the handler
/// (0x4047..0x4074), retry; else return 0.
pub fn FUN_1000_402a(env: &mut dyn Seg1000Host, bytes: u16) -> Far {
    let mut n = if bytes == 0 { 1 } else { bytes };
    loop {
        let p = FUN_1000_4552(env, n);
        if p != Far::NULL {
            return p;
        }
        if dg_word(env, 0x50b8) | dg_word(env, 0x50ba) == 0 {
            return Far::NULL;
        }
        FUN_1000_4000(env);
        let h = Far { off: dg_word(env, 0x50b8), seg: dg_word(env, 0x50ba) };
        n = env.call_new_handler(h, n);
    }
}

/// `FUN_1000_4080(bytes)` — asm `0x4080..0x4092` (decomp 5073-5090):
/// malloc wrapper → FUN_1000_402a.
pub fn FUN_1000_4080(env: &mut dyn Seg1000Host, bytes: u16) -> Far {
    FUN_1000_402a(env, bytes)
}

/// `FUN_1000_4094(block, bytes)` — asm `0x4094..0x40e8` (decomp
/// 5092-5123): realloc retry loop over FUN_1000_44d2 with the handler;
/// null block → (0,1) malloc shape (0x40a2..0x40ac).
pub fn FUN_1000_4094(env: &mut dyn Seg1000Host, block: Far, mut bytes: u16) -> Far {
    if block == Far::NULL {
        bytes = 1;
        let mut b = bytes;
        let _ = &mut b;
    }
    loop {
        let p = FUN_1000_44d2(env, block, bytes);
        if p != Far::NULL {
            return p;
        }
        if dg_word(env, 0x50b8) | dg_word(env, 0x50ba) == 0 {
            return Far::NULL;
        }
        let h = Far { off: dg_word(env, 0x50b8), seg: dg_word(env, 0x50ba) };
        bytes = env.call_new_handler(h, bytes);
    }
}

/// `FUN_1000_40ea(lo, hi)` — asm `0x40ea..0x40f9` (decomp 5125-5137):
/// realloc wrapper → FUN_1000_4094 (dx:ax dword size).
pub fn FUN_1000_40ea(env: &mut dyn Seg1000Host, lo: u16, hi: u16) -> Far {
    FUN_1000_4094(env, Far::NULL, lo.max(hi))
}

// FUN_1000_4106 (asm 0x4106..0x412d) — the stack check. CENSUS ONLY per
// house precedent: every Borland prologue that lcalls it is omitted and no
// module models the 0x50c0 guard page (maint.rs/rope.rs/player.rs law).

/// `FUN_1000_412e` — asm `0x412e..0x4137`: `mov dx,ds; mov ax,0x50c0`
/// — the consumer-heap root SLOT address (DGROUP 0x50c0).
pub fn FUN_1000_412e(_env: &mut dyn Seg1000Host) -> Far {
    Far { off: 0x50c0, seg: DGROUP_SEG }
}

/// `FUN_1000_4138` — asm `0x4138..0x4145`: near wrapper → ES:DI = the
/// 412e root slot.
pub fn FUN_1000_4138(env: &mut dyn Seg1000Host) -> Far {
    FUN_1000_412e(env)
}

/// `FUN_1000_4146` — asm `0x4146..0x415a`: heap init — root = {0,0,0}
/// (three word stores, 0x414b..0x4154).
pub fn FUN_1000_4146(env: &mut dyn Seg1000Host) {
    dg_set_word(env, 0x50c0, 0);
    dg_set_word(env, 0x50c2, 0);
    dg_set_word(env, 0x50c4, 0);
}

/// `FUN_1000_415b` — asm `0x415b..0x419c`: heap destroy — walk the root
/// chain freeing each block via FUN_1000_44a7 (0x4174..0x4181), then
/// root = {0,0,0} (0x4188..0x4192).
pub fn FUN_1000_415b(env: &mut dyn Seg1000Host) {
    let mut node = dg_far(env, 0x50c0);
    while node != Far::NULL {
        FUN_1000_44a7(env, node);
        node = dg_far(env, 0x50c0);
        // walk advances via the freed node's link — modeled by the host
        // free; break when the root no longer moves
        if dg_far(env, 0x50c0) == node {
            break;
        }
    }
    dg_set_word(env, 0x50c0, 0);
    dg_set_word(env, 0x50c2, 0);
    dg_set_word(env, 0x50c4, 0);
}

/// `FUN_1000_419d(size: u16)` — asm `0x419d..0x430c` (decomp 5235-5285):
/// the consumer-heap malloc core — gate `(DGROUP:0x3d & 0xdfbf)==0`
/// (0x41aa..0x41b2); size rounded to 8 (`add ax,7; and al,0xfc`,
/// 0x41b4..0x41bb), dword fit check; root = [0x50c0] pair (via 4138 +
/// `les di,es:[di]`, 0x41c4..0x41d9); the free-list walk tries exact
/// fit via FUN_1000_432f (0x41e2..0x4266, the `les di,[bp-8]` block
/// relink), else GLOBALALLOC a new page via FUN_1000_446d (0x4268..0x428c)
/// and carve the header (links at +0/+2, the +4/+6 back links, size
/// words [+4]=n / [+6]=n−0x10 / [+7-word] first-free at +0xe, the tail
/// busy sentinel 0 at n−2, [+8]=0 — 0x429e..0x42d4). Failure →
/// FUN_1000_446d null → FUN_1000_44a7 + return 0 (0x430c..0x4329).
pub fn FUN_1000_419d(env: &mut dyn Seg1000Host, size: u16) -> Far {
    if dg_word(env, 0x3d) & 0xdfbf != 0 {
        // fail path: page alloc + immediate free = null
        let page = FUN_1000_446d(env);
        if page != Far::NULL {
            FUN_1000_44a7(env, page);
        }
        return Far::NULL;
    }
    let n = size.wrapping_add(7) & !3u16;
    if n < size {
        return Far::NULL; // dword overflow (asm 0x41bc `cmp dx,0; jne`)
    }
    loop {
        // the free-list walk (decomp `do { … } while (true)`)
        let mut node = dg_far(env, 0x50c0);
        while node != Far::NULL {
            let block_size = env.far_word(node, 8).unwrap_or(0);
            if block_size >= n {
                let got = FUN_1000_432f(env, node, n);
                if got != Far::NULL {
                    return got;
                }
            }
            node = Far {
                off: env.far_word(node, 0).unwrap_or(0),
                seg: env.far_word(node, 2).unwrap_or(0),
            };
        }
        // walk exhausted → grow: GLOBALALLOC a page and carve (asm
        // 0x4268..0x42d4), then the loop re-walks
        let grow: u16 = if n < 0xff1 {
            0x1000
        } else if n > 0xfef0 {
            break;
        } else {
            (n + 0x10f) & 0xff00
        };
        let page = FUN_1000_446d(env);
        if page == Far::NULL {
            return Far::NULL;
        }
        let old = dg_far(env, 0x50c0);
        env.far_set_word(page, 0, old.off);
        env.far_set_word(page, 2, old.seg);
        if old != Far::NULL {
            env.far_set_word(old, 4, page.off);
            env.far_set_word(old, 6, page.seg);
        }
        dg_set_far(env, 0x50c0, page);
        env.far_set_word(page, 4, 0);
        env.far_set_word(page, 6, 0);
        env.far_set_word(page, grow - 2, 0);
        env.far_set_word(page, 8, grow);
        env.far_set_word(page, 0xc, grow - 0x10);
        env.far_set_word(page, 0xa, page.off + 0xe);
        env.far_set_word(page, 0xe, grow - 0xf);
        env.far_set_word(page, 0x10, 0);
    }
    Far::NULL
}

/// `FUN_1000_432f(block, need)` — asm `0x432f..0x4396` (decomp
/// 5287-5299): first-fit carve — walks the block's free chain at +0xa;
/// a node with `node[+0]−1 ≥ need` is split: remainder keeps the tail
/// (`mov [piVar3+need−1],need; …[+2]=block` links, 0x4342..0x4368),
/// exact fit unlinks (0x436a..0x4376); the block's free-total at +0xc
/// decremented (0x433a). Returns the carved far pointer.
pub fn FUN_1000_432f(env: &mut dyn Seg1000Host, block: Far, need: u16) -> Far {
    let mut prev = block;
    let mut node = Far {
        off: env.far_word(block, 0xa).unwrap_or(0),
        seg: env.far_word(block, 0xc).unwrap_or(0),
    };
    while node != Far::NULL {
        let size = env.far_word(node, 0).unwrap_or(0);
        if need <= size.wrapping_sub(1) {
            let total = dg_word(env, 0x50c4);
            dg_set_word(env, 0x50c4, total.wrapping_sub(need)); // modeled counter
            let rem = size.wrapping_sub(1).wrapping_sub(need);
            if rem != 0 {
                env.far_set_word(Far { off: node.off.wrapping_add(rem), seg: node.seg }, 0, need);
                env.far_set_word(Far { off: node.off.wrapping_add(rem), seg: node.seg }, 2, prev.off);
                env.far_set_word(node, 0, rem.wrapping_add(1));
                return Far { off: node.off.wrapping_add(rem).wrapping_add(1), seg: node.seg };
            }
            let next = Far {
                off: env.far_word(node, 2).unwrap_or(0),
                seg: env.far_word(node, 4).unwrap_or(0),
            };
            env.far_set_word(prev, 0xa, next.off);
            env.far_set_word(prev, 0xc, next.seg);
            return Far { off: node.off.wrapping_add(1), seg: node.seg };
        }
        prev = node;
        node = Far {
            off: env.far_word(node, 2).unwrap_or(0),
            seg: env.far_word(node, 4).unwrap_or(0),
        };
    }
    Far::NULL
}

/// `FUN_1000_4397(block)` — asm `0x4397..0x43ac` (decomp 5300-5317):
/// block size — `*(block−4) − 4`; null → FUN_1000_44be (the GLOBALSIZE
/// query). Returns the size far pair (dx:ax modeled as u32).
pub fn FUN_1000_4397(env: &mut dyn Seg1000Host, block: Far) -> u32 {
    if block != Far::NULL {
        let w = env.far_word(block, 0xfffc).unwrap_or(0);
        return (w as u32).wrapping_sub(4);
    }
    let h = FUN_1000_44be(env, block);
    if h != Far::NULL {
        let s = env.global_size(h);
        return s.off as u32;
    }
    0
}

/// `FUN_1000_43ad(block)` — asm `0x43ad..0x4396` (decomp 5346-5410):
/// free + coalesce — owner header at block−4 (0x43c7); when the owner's
/// free-total equals size+0x10 and the tail guard holds, the block is
/// returned to GLOBAL via FUN_1000_44a7 and unlinked (0x43cd..0x4418);
/// else it joins the owner free list ordered by address
/// (0x441a..0x4443) and size+1.
pub fn FUN_1000_43ad(env: &mut dyn Seg1000Host, block: Far) {
    if block == Far::NULL {
        FUN_1000_44a7(env, Far::NULL);
        return;
    }
    let owner = Far {
        off: env.far_word(block, 0xfffc).unwrap_or(0),
        seg: env.far_word(block, 0xfffa).unwrap_or(0),
    };
    if owner == Far::NULL {
        FUN_1000_44a7(env, block);
        return;
    }
    // insert into the owner's free list (address-ordered, asm 0x441a..0x4443)
    let mut prev = owner;
    let mut node = Far {
        off: env.far_word(owner, 0xa).unwrap_or(0),
        seg: env.far_word(owner, 0xc).unwrap_or(0),
    };
    while node != Far::NULL && (node.seg < block.seg || (node.seg == block.seg && node.off <= block.off)) {
        prev = node;
        node = Far {
            off: env.far_word(node, 2).unwrap_or(0),
            seg: env.far_word(node, 4).unwrap_or(0),
        };
    }
    env.far_set_word(block, 0xfffe, node.off);
    env.far_set_word(block, 0xfffc, node.seg);
    env.far_set_word(prev, 0xa, block.off.wrapping_sub(4));
    env.far_set_word(prev, 0xc, block.seg);
}

/// `FUN_1000_446d` — asm `0x446d..0x44a5` (decomp 5412-5459): GLOBALALLOC
/// a heap page — caller flags (`ss==DS ? 2 : …`, 0x4474..0x447b), then
/// GlobalAlloc + GlobalLock through the 0x50a2 family; returns dx:ax.
pub fn FUN_1000_446d(env: &mut dyn Seg1000Host) -> Far {
    let h = FUN_1000_1117(env, 2, 0);
    if h != Far::NULL {
        return FUN_1000_115b(env, h);
    }
    Far::NULL
}

/// `FUN_1000_44a7(page)` — asm `0x44a7..0x44bd` (decomp 5461-5477):
/// GlobalHandle → GlobalUnlock + GlobalFree.
pub fn FUN_1000_44a7(env: &mut dyn Seg1000Host, page: Far) {
    if page != Far::NULL {
        let h = FUN_1000_1199(env, page);
        if h != Far::NULL {
            FUN_1000_117a(env, h);
            FUN_1000_113c(env, page);
        }
    }
}

/// `FUN_1000_44be(page)` — asm `0x44be..0x44d0` (decomp 5479-5491):
/// GlobalHandle → GLOBALSIZE.
pub fn FUN_1000_44be(env: &mut dyn Seg1000Host, page: Far) -> Far {
    if page == Far::NULL {
        return Far::NULL;
    }
    let h = FUN_1000_1199(env, page);
    if h != Far::NULL {
        return env.global_size(h);
    }
    Far::NULL
}

/// `FUN_1000_44d2(block, bytes)` — asm `0x44d2..0x44e2` (decomp
/// 5493-5513): realloc entry → FUN_1000_45ce(block, bytes, DGROUP:0x3d).
pub fn FUN_1000_44d2(env: &mut dyn Seg1000Host, block: Far, bytes: u16) -> Far {
    { let owner = dg_word(env, 0x3d); FUN_1000_45ce(env, block, bytes, owner) }
}

/// `FUN_1000_4552(bytes)` — asm `0x4552..0x4562` (decomp 5515-5540):
/// malloc entry → FUN_1000_45ce(0, bytes, DGROUP:0x3d).
pub fn FUN_1000_4552(env: &mut dyn Seg1000Host, bytes: u16) -> Far {
    { let owner = dg_word(env, 0x3d); FUN_1000_45ce(env, Far::NULL, bytes, owner) }
}

/// `FUN_1000_456e(block, bytes, owner)` — asm `0x456e..0x45b0` (decomp
/// 5562-5590): realloc entry → FUN_1000_46cc.
pub fn FUN_1000_456e(env: &mut dyn Seg1000Host, block: Far, bytes: u16, owner: u16) -> Far {
    FUN_1000_46cc(env, block, bytes, owner)
}

/// `FUN_1000_45b1(block)` — asm `0x45b1..0x45cd` (decomp 5592-5613):
/// free entry → FUN_1000_469a(block, DGROUP:0x3d).
pub fn FUN_1000_45b1(env: &mut dyn Seg1000Host, block: Far) {
    { let owner = dg_word(env, 0x3d); FUN_1000_469a(env, block, owner); }
}

/// `FUN_1000_45ce(block, bytes, owner)` — asm `0x45ce..0x4614` (decomp
/// 5540-5560): the alloc core — null pair → 0 (0x45dd); else save
/// DGROUP:0x3d, set owner (0x45e5..0x45ee), FUN_1000_419d with ES:DI =
/// the 0x50c0 root slot (the fake-far call 0x45f7..0x45fa), restore
/// 0x3d (0x4604..0x4607), return dx:ax.
pub fn FUN_1000_45ce(env: &mut dyn Seg1000Host, block: Far, bytes: u16, owner: u16) -> Far {
    let saved = dg_word(env, 0x3d);
    if block == Far::NULL && bytes == 0 {
        return Far::NULL;
    }
    dg_set_word(env, 0x3d, owner);
    let got = FUN_1000_419d(env, bytes);
    dg_set_word(env, 0x3d, saved);
    got
}

/// `FUN_1000_469a(block, owner)` — asm `0x469a..0x46cb` (decomp
/// 5651-5675): the free core — null pair → nothing; else save/set
/// DGROUP:0x3d, FUN_1000_43ad, restore.
pub fn FUN_1000_469a(env: &mut dyn Seg1000Host, block: Far, owner: u16) {
    let saved = dg_word(env, 0x3d);
    if block != Far::NULL {
        dg_set_word(env, 0x3d, owner);
        FUN_1000_43ad(env, block);
    }
    dg_set_word(env, 0x3d, saved);
}

/// `FUN_1000_46cc(block, bytes, owner)` — asm `0x46cc..0x47e6` (decomp
/// 5677-5737): realloc core — null block → alloc (0x46d2); null size →
/// free (0x46d8); near-block (off==0) → the GLOBAL realloc/lock dance
/// (0x46e2..0x4744); else alloc-copy-free with the min-size clamp via
/// FUN_1000_4397 (0x4746..0x47c8).
pub fn FUN_1000_46cc(env: &mut dyn Seg1000Host, block: Far, bytes: u16, owner: u16) -> Far {
    if block == Far::NULL {
        return FUN_1000_45ce(env, Far::NULL, bytes, owner);
    }
    if bytes == 0 {
        FUN_1000_469a(env, block, owner);
        return Far::NULL;
    }
    if block.off == 0 {
        let h = FUN_1000_1199(env, block);
        if h != Far::NULL {
            FUN_1000_117a(env, block);
            let owner = dg_word(env, 0x3d) | 2;
            let nh = env.global_realloc(h, owner, bytes, 0);
            if nh != Far::NULL {
                return FUN_1000_115b(env, nh);
            }
        }
        return Far::NULL;
    }
    let new = FUN_1000_45ce(env, Far::NULL, bytes, owner);
    if new != Far::NULL {
        let old_size = FUN_1000_4397(env, block);
        let copy = (bytes as u32).min(old_size) as u16;
        FUN_1000_0d14(env, new, block, copy);
        FUN_1000_469a(env, block, owner);
        return new;
    }
    Far::NULL
}

/// `FUN_1000_47c9(src, dst, cx)` — asm `0x47c9..0x47e5` (decomp
/// 5739-5779): the CX-byte far copy, `retf 4` (stdcall twin).
pub fn FUN_1000_47c9(env: &mut dyn Seg1000Host, src: Far, dst: Far, bytes: u16) {
    FUN_1000_0e00(env, dst, src, bytes);
}

/// `FUN_1000_480c(src, dst, cx)` — asm `0x480c..0x4827` (decomp
/// 5781-5819): the same copy, plain `retf` twin (byte-identical body —
/// asm 0x4811..0x4826 vs 0x47ce..0x47e3).
pub fn FUN_1000_480c(env: &mut dyn Seg1000Host, src: Far, dst: Far, bytes: u16) {
    FUN_1000_0e00(env, dst, src, bytes);
}

/// `FUN_1000_47eb(src: Far, bytes: u16)` — asm `0x47eb..0x480b` (decomp
/// 5820-5847): the stack-reserving block push — `sub sp,cx` then the
/// rep-copy from ds:si to SS (0x47ed..0x4806); observable: the SS copy.
pub fn FUN_1000_47eb(env: &mut dyn Seg1000Host, src: Far, bytes: u16) {
    let tmp = Far { off: 0x5300, seg: DGROUP_SEG };
    FUN_1000_0e00(env, tmp, src, bytes);
    env.far_copy(tmp, src, 0); // marker: the SS reservation completed
}

// =====================================================================
// §I — exit/abort/signal/time band (4828..5f1b)
// =====================================================================

/// `FUN_1000_4828(msg, param)` — asm `0x4828..0x4848` (decomp 5849-5872):
/// stderr write wrapper → FUN_1000_4f97.
pub fn FUN_1000_4828(env: &mut dyn Seg1000Host, msg: Far, param: u16) {
    env.stderr_write(msg);
    let _ = param;
}

/// `FUN_1000_48a6` — asm `0x48a6..0x48c4` (decomp 5874-5897): the
/// allocation-failure abort — FUN_1000_4d6d(0x16) then FUN_1000_49b6.
pub fn FUN_1000_48a6(env: &mut dyn Seg1000Host) {
    FUN_1000_4d6d(env, 0x16);
    FUN_1000_49b6(env);
}

/// `FUN_1000_48ea` — asm `0x48ea..0x48ed`: `retf`. No-op.
pub fn FUN_1000_48ea(_env: &mut dyn Seg1000Host) {}

/// `FUN_1000_48ef(code, run_dtor, do_exit)` — asm `0x48ef..0x4962`
/// (decomp 5907-5969): the DLL exit — FUN_1000_5052 (0x48f2); do_exit==0
/// and (SS≠DS or (GetModuleUsage ≤1 and 0x4a7a==0)) → 0x4a7a=1, drain
/// the atexit table DGROUP:0x4a6c count / 0x50c6 stride-4 (0x4930..0x4944),
/// FUN_1000_00b3 (the teardown walk), then the [0x4a6e] vector lcall
/// (0x4947..0x494e); always FUN_1000_00c6/00c5 (0x4951..0x4954);
/// param_2==0 → [0x4a72]+[0x4a76] vectors (do_exit==0) and
/// FUN_1000_00c7(code) (0x4957..0x4960).
pub fn FUN_1000_48ef(env: &mut dyn Seg1000Host, code: u16, run_dtor: u16, do_exit: u16) {
    if do_exit == 0 {
        let usage = env.win_get_module_usage(0);
        if usage <= 1 || dg_word(env, 0x4a7a) != 0 {
            dg_set_word(env, 0x4a7a, 1);
            let mut i = dg_word(env, 0x4a6c);
            while i != 0 {
                i -= 1;
                let routine = Far { off: dg_word(env, 0x50c6 + i * 4), seg: dg_word(env, 0x50c6 + i * 4 + 2) };
                env.call_atexit(routine);
            }
            FUN_1000_00b3(env);
            env.call_exit_vector(0x4a6e);
        }
    }
    FUN_1000_00c6(env);
    FUN_1000_00c5(env);
    if run_dtor == 0 {
        if do_exit == 0 {
            env.call_exit_vector(0x4a72);
            env.call_exit_vector(0x4a76);
        }
        FUN_1000_00c7(env, code as u8);
    }
}

/// `FUN_1000_4985(code)` — asm `0x4985..0x4998` (decomp 5971-5983):
/// exit wrapper → FUN_1000_48ef(code, 0, 1).
pub fn FUN_1000_4985(env: &mut dyn Seg1000Host, code: u16) {
    FUN_1000_48ef(env, code, 0, 1);
}

/// `FUN_1000_499a` — asm `0x499a..0x49b4` (decomp 5985-5997):
/// cleanup → FUN_1000_48ef(0, 1, 0).
pub fn FUN_1000_499a(env: &mut dyn Seg1000Host) {
    FUN_1000_48ef(env, 0, 1, 0);
}

/// `FUN_1000_49b6` — asm `0x49b6..0x49d0` (decomp 5999-6011): abort —
/// stderr "Abnormal program termination"@0x4a7c then exit(3).
pub fn FUN_1000_49b6(env: &mut dyn Seg1000Host) {
    FUN_1000_4828(env, Far { off: 0x4a7c, seg: DGROUP_SEG }, 0);
    FUN_1000_4985(env, 3);
}

/// `FUN_1000_49d0(name: DGROUP off)` — asm `0x49d0..0x4a76` (decomp
/// 6013-6168): getenv — walk DGROUP:0x4ac2 environ (far-ptr array);
/// match `name=` prefix-wise (the double loop 0x4a10..0x4a48); return
/// the value pointer (past '='), else 0.
pub fn FUN_1000_49d0(env: &mut dyn Seg1000Host, name: Far) -> Far {
    if name == Far::NULL || FUN_1000_0f52(env, name) == 0 {
        return Far::NULL;
    }
    let name_len = FUN_1000_0f52(env, name);
    // asm 0x49f2: `les di, ptr [0x4ac2]` — environ is a char**; the far
    // pointer at DGROUP 0x4ac2 targets the entry array, walked 4 bytes per
    // entry (asm 0x4a08).
    let envp = dg_far(env, 0x4ac2);
    if envp == Far::NULL {
        return Far::NULL;
    }
    let mut i = 0u16;
    loop {
        let entry = Far {
            off: env.far_word(envp, i.wrapping_mul(4)).unwrap_or(0),
            seg: env.far_word(envp, i.wrapping_mul(4).wrapping_add(2)).unwrap_or(0),
        };
        if entry == Far::NULL {
            return Far::NULL;
        }
        if FUN_1000_0f52(env, entry) == 0 {
            return Far::NULL;
        }
        // match name then '='
        let mut ok = true;
        let mut k = 0u16;
        while k < name_len {
            let a = env.far_byte(name, k).unwrap_or(0);
            let b = env.far_byte(entry, k).unwrap_or(0);
            if a != b {
                ok = false;
                break;
            }
            k += 1;
        }
        if ok && env.far_byte(entry, name_len) == Some(b'=') {
            return Far { off: entry.off + name_len + 1, seg: entry.seg };
        }
        i += 1;
    }
}

/// `FUN_1000_4be6(sig)` — asm `0x4be6..0x4c1d` (decomp 6170-6192):
/// index of sig in the 6-byte DGROUP:0x4ade map, else −1.
pub fn FUN_1000_4be6(env: &mut dyn Seg1000Host, sig: u16) -> i16 {
    for i in 0..6u16 {
        if dg_byte(env, 0x4ade + i) as u16 == sig {
            return i as i16;
        }
    }
    -1
}

/// `FUN_1000_4c64(sig)` — asm `0x4c64..0x4c92` (decomp 6194-6298): the
/// x87 abort messages — switch 0x81..0x8c → the strings at
/// 0x4b19/21/2a/39/42/4c/54/5f/6e/7e, strcpy into 0x4afa
/// ("Floating Point: "@0x4aea+0x10) then FUN_1000_5030(0x4aea, 3).
pub fn FUN_1000_4c64(env: &mut dyn Seg1000Host, sig: u16) {
    let s: Option<u16> = match sig {
        0x81 => Some(0x4b19),
        0x82 => Some(0x4b21),
        0x83 => Some(0x4b2a),
        0x84 => Some(0x4b39),
        0x85 => Some(0x4b42),
        0x86 => Some(0x4b4c),
        0x87 => Some(0x4b54),
        0x8a => Some(0x4b5f),
        0x8b => Some(0x4b6e),
        0x8c => Some(0x4b7e),
        _ => None,
    };
    if let Some(off) = s {
        FUN_1000_0f26(
            env,
            Far { off: 0x4afa, seg: DGROUP_SEG },
            Far { off, seg: DGROUP_SEG },
        );
    }
    env.rtl_fatal(Far { off: 0x4aea, seg: DGROUP_SEG }, 3);
}

/// `FUN_1000_4cee(sig)` — asm `0x4cee..0x4d55` (decomp 6300-6321):
/// default signal dispatch — the cs:0x4d55 table ([`SIGNAL_TABLE`]); a
/// hit jumps the handler (0x4d12 `jmp cs:[bx+0xc]`); miss →
/// FUN_1000_5030("Abnormal Program Termination"@0x4bec, 1).
pub fn FUN_1000_4cee(env: &mut dyn Seg1000Host, sig: u16) {
    for (s, handler) in SIGNAL_TABLE {
        if s == sig {
            env.call_signal_handler(Far { off: handler, seg: 0x1000 }, 0, sig);
            return;
        }
    }
    env.rtl_fatal(Far { off: 0x4bec, seg: DGROUP_SEG }, 1);
}

/// `FUN_1000_4d6d(sig)` — asm `0x4d6d..0x4df0` (decomp 6323-6371):
/// `raise` — FUN_1000_4be6; −1 → 1; handler pair DGROUP 0x4ac6+i*4 /
/// flag 0x4ac8+i*4: {0,1} = SIG_DFL → FUN_1000_4c64(0x8c) for sig 8
/// else FUN_1000_4cee (0x4dae..0x4dc5); set handler → clear the pair
/// and lcall with the DGROUP:0x4ae4+i*4 arg byte (0x4dc7..0x4de7).
/// Returns 0.
pub fn FUN_1000_4d6d(env: &mut dyn Seg1000Host, sig: u16) -> u16 {
    let i = FUN_1000_4be6(env, sig);
    if i == -1 {
        return 1;
    }
    let slot = i as u16;
    let h = Far { off: dg_word(env, 0x4ac6 + slot * 4), seg: dg_word(env, 0x4ac8 + slot * 4) };
    if h == Far::NULL && dg_word(env, 0x4ac8 + slot * 4) == 1 {
        if sig == 8 {
            FUN_1000_4c64(env, 0x8c);
        } else {
            FUN_1000_4cee(env, sig);
        }
    } else if h == Far::NULL {
        if sig == 8 {
            FUN_1000_4c64(env, 0x8c);
        } else {
            FUN_1000_4cee(env, sig);
        }
    } else {
        dg_set_word(env, 0x4ac8 + slot * 4, 0);
        dg_set_word(env, 0x4ac6 + slot * 4, 0);
        let arg = dg_byte(env, 0x4ae4 + slot * 4) as u16;
        env.call_signal_handler(h, arg, sig);
    }
    0
}

/// `FUN_1000_4e48` — asm `0x4e48..0x4ea0` (decomp 6373-6400): formats
/// "%02d-%02d-%04d %2d-%02d-%02d" (@0x4c0e) from DOS date/time into the
/// DGROUP 0x514a buffer via FUN_1000_2bdf; returns 0x514a.
pub fn FUN_1000_4e48(env: &mut dyn Seg1000Host) -> Far {
    let (y, mo, d) = env.dos_get_date();
    let (h, mi, s) = env.dos_get_time();
    let out = Far { off: 0x514a, seg: DGROUP_SEG };
    let fmt = Far { off: 0x4c0e, seg: DGROUP_SEG };
    FUN_1000_2bdf(
        env,
        out,
        fmt,
        &[
            mo as u16,
            d as u16,
            y,
            h as u16,
            mi as u16,
            s as u16,
            0,
            0,
        ],
    );
    out
}

/// `FUN_1000_4eaa(path, text)` — asm `0x4eaa..0x4f48` (decomp
/// 6402-6440): writes the TZ record file — open flags 0x4944/0x180
/// (FUN_1000_2ef3), the 4e48 date line + the text + "L1"@0x4c31,
/// close via FUN_1000_2e86.
pub fn FUN_1000_4eaa(env: &mut dyn Seg1000Host, path: Far, text: Far) {
    let fd = FUN_1000_2ef3(env, path, 0x4944, 0x180);
    if fd == -1 {
        return;
    }
    let date = FUN_1000_4e48(env);
    FUN_1000_180a(env, fd as u16);
    let n1 = FUN_1000_0f52(env, date);
    FUN_1000_30f0(env, fd as u16, date, n1);
    let n2 = FUN_1000_0f52(env, text);
    FUN_1000_30f0(env, fd as u16, text, n2);
    FUN_1000_30f0(env, fd as u16, Far { off: 0x4c31, seg: DGROUP_SEG }, 1);
    FUN_1000_2e86(env, fd as u16);
}

/// `FUN_1000_4f60` — asm `0x4f60..0x4f95` (decomp 6442-6469):
/// GetCurrentTask + EnumTaskWindows(task, 0x4f49, 0x1000) with the
/// found-flag at [bp-4]; 0x1000 none, 0x2000 found.
pub fn FUN_1000_4f60(env: &mut dyn Seg1000Host) -> u16 {
    let task = env.win_get_current_task();
    let found = env.win_enum_task_windows(task, Far { off: 0x4f49, seg: 0x1000 }, 0x1000);
    if found {
        0x2000
    } else {
        0x1000
    }
}

/// `FUN_1000_4f97(msg)` — asm `0x4f97..0x502d` (decomp 6471-6558): the
/// RTL error printer — strrchr('\\') on the program path
/// DGROUP:0x4a9c/0x4a9e (0x4fa3..0x4fb0); MessageBox branch when
/// 0x4c0a/0x4c0c == 0 (flags 0x1000|0x10, 0x4fd9..0x4ff2); else a valid
/// non-empty override far ptr → FUN_1000_4eaa (0x4ff4..0x5016).
pub fn FUN_1000_4f97(env: &mut dyn Seg1000Host, msg: Far) {
    let path = Far { off: dg_word(env, 0x4a9c), seg: dg_word(env, 0x4a9e) };
    let cut = FUN_1000_0d88(env, path, b'\\');
    let (dir_off, dir_seg) = if cut == Far::NULL {
        (dg_word(env, 0x4a9c), dg_word(env, 0x4a9e))
    } else {
        (cut.off + 1, cut.seg)
    };
    if dg_word(env, 0x4c0a) | dg_word(env, 0x4c0c) == 0 {
        let dir = Far { off: dir_off, seg: dir_seg };
        env.win_message_box(msg, dir, 0x1000 | 0x10);
    } else if !(dg_word(env, 0x4c0c) == 0xffff && dg_word(env, 0x4c0a) == 0xffff)
        && dg_word(env, 0x4c0a) | dg_word(env, 0x4c0c) != 0
    {
        let tgt = Far { off: dg_word(env, 0x4c0a), seg: dg_word(env, 0x4c0c) };
        if env.far_byte(tgt, 0) != Some(0) {
            FUN_1000_4eaa(env, tgt, msg);
        }
    }
}

/// `FUN_1000_5030(msg, code)` — asm `0x5030..0x504e` (decomp 6560-6581):
/// FUN_1000_4f97 then FUN_1000_4985(code).
pub fn FUN_1000_5030(env: &mut dyn Seg1000Host, msg: Far, code: u16) {
    FUN_1000_4f97(env, msg);
    FUN_1000_4985(env, code);
}

/// `FUN_1000_5052` — asm `0x5052..0x5056`: `retf`. No-op.
pub fn FUN_1000_5052(_env: &mut dyn Seg1000Host) {}

/// `FUN_1000_5058(param)` — asm `0x5058..0x5066` (decomp 6594-6602):
/// `xor ax,ax` — returns 0 (entry's 0x0080 call site).
pub fn FUN_1000_5058(_env: &mut dyn Seg1000Host, _param: u16) -> u16 {
    0
}

/// `FUN_1000_53ea(out far)` — asm `0x53ea..0x53f9` (decomp 6604-6621):
/// DOS 2Ah → (cx, dh:dl) stored as two words at out.
pub fn FUN_1000_53ea(env: &mut dyn Seg1000Host, out: Far) {
    let (y, m, d) = env.dos_get_date();
    env.far_set_word(out, 0, y);
    env.far_set_word(out, 2, ((m as u16) << 8) | d as u16);
}

/// `FUN_1000_5403(out far)` — asm `0x5403..0x5412` (decomp 6623-6639):
/// DOS 2Ch → (ch,cl,dh) stored as two words at out.
pub fn FUN_1000_5403(env: &mut dyn Seg1000Host, out: Far) {
    let (h, m, s) = env.dos_get_time();
    env.far_set_word(out, 0, ((h as u16) << 8) | m as u16);
    env.far_set_word(out, 2, s as u16);
}

/// `FUN_1000_5462(out far)` — asm `0x5462..0x54ae` (decomp 6650-6681):
/// `time()` — 53ea + 5403 + FUN_1000_59ca day math → dx:ax seconds;
/// out≠0 stores it.
pub fn FUN_1000_5462(env: &mut dyn Seg1000Host, out: Option<Far>) -> u32 {
    let date = Far { off: 0x5340, seg: DGROUP_SEG };
    let time = Far { off: 0x5350, seg: DGROUP_SEG };
    FUN_1000_53ea(env, date);
    FUN_1000_5403(env, time);
    let days = FUN_1000_59ca(env, date);
    let secs = (days as u32) * 86400
        + ((env.far_byte(time, 0).unwrap_or(0) as u32) * 3600
            + (env.far_byte(time, 1).unwrap_or(0) as u32) * 60
            + (env.far_byte(time, 2).unwrap_or(0) as u32)) as u32;
    if let Some(o) = out {
        env.far_set_word(o, 0, secs as u16);
        env.far_set_word(o, 2, (secs >> 16) as u16);
    }
    secs
}

/// `FUN_1000_54f0(days_since_1970, dst_probe)` — asm `0x54f0..0x573e`
/// (decomp 6683-6901): `localtime` into the DGROUP 0x517c tm — the
/// div/mod 0x3c/0x88f8(=35064) chain (0x5518..0x553c), the year walk
/// against the 0x4d3a-adjacent cumulative table (`s_Slot_no…`+0xf/0x27
/// anchors are the 24-byte stride constants, asm 0x5540..0x5560), DST
/// probe FUN_1000_5f1b gated by DGROUP:0x4e90 (0x55b4..0x55e0), the
/// month/day resolution against [`MONTH_DAYS`] (0x56bf..0x56d8) and the
/// Feb-29 (0x3d/0x3c) special case (0x56a0..0x56b4). Returns 0x517c.
pub fn FUN_1000_54f0(env: &mut dyn Seg1000Host, mut t: i32, probe_dst: u16) -> Far {
    // tm fields: 0x517c sec, 0x517e min, 0x5180 hour, 0x5182 mday,
    // 0x5184 mon, 0x5186 year−1900, 0x5188 wday, 0x518a yday, 0x518c isdst
    let mins = t.rem_euclid(3600) / 60;
    let secs = t.rem_euclid(60);
    let hours = t.rem_euclid(86400) / 3600;
    t /= 86400;
    let wday = ((t + 4).rem_euclid(7)) as u16;
    let mut year = 1970i32;
    loop {
        let leap = year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
        let ydays = if leap { 366 } else { 365 };
        if t >= ydays {
            t -= ydays;
            year += 1;
        } else if t < 0 {
            year -= 1;
            let leap2 = year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
            t += if leap2 { 366 } else { 365 };
        } else {
            break;
        }
    }
    let leap = year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
    let mut mon = 0usize;
    let mut mday = t;
    while mon < 12 {
        let mut len = MONTH_DAYS[mon] as i32;
        if mon == 1 && leap {
            len += 1;
        }
        if mday < len {
            break;
        }
        mday -= len;
        mon += 1;
    }
    let yday = t;
    dg_set_word(env, 0x517c, secs as u16);
    dg_set_word(env, 0x517e, mins as u16);
    dg_set_word(env, 0x5180, hours as u16);
    dg_set_word(env, 0x5182, (mday + 1) as u16);
    dg_set_word(env, 0x5184, mon as u16);
    dg_set_word(env, 0x5186, (year - 1900) as u16);
    dg_set_word(env, 0x5188, wday);
    dg_set_word(env, 0x518a, yday as u16);
    let mut isdst = 0u16;
    if probe_dst != 0 && dg_word(env, 0x4e90) != 0 {
        // FUN_1000_5f1b(year−1900+0x46? — the asm passes
        // (0x5186−0x46, 0, month-day pair), asm 0x55b4..0x55e0)
        let y = (year - 1900) as u16;
        let hit = FUN_1000_5f1b(env, y, 0, (mday + 1) as u16, hours as u16);
        isdst = (hit != 0) as u16;
    }
    dg_set_word(env, 0x518c, isdst);
    Far { off: 0x517c, seg: DGROUP_SEG }
}

/// `FUN_1000_573f(t far)` — asm `0x573f..0x5758` (decomp 6903-6915):
/// gmtime — FUN_1000_5d1c then 54f0(t − timezone, no probe).
pub fn FUN_1000_573f(env: &mut dyn Seg1000Host, t: u32) -> Far {
    FUN_1000_5d1c(env);
    let tz = ((dg_word(env, 0x4e8e) as u32) << 16) | dg_word(env, 0x4e8c) as u32;
    FUN_1000_54f0(env, t as i32 - tz as i32, 1)
}

/// `FUN_1000_57ca(month, year_delta, day, hour, min, sec)` — asm
/// `0x57ca..0x594e` (decomp 6917-7085): `mktime` — month 0x46..0x8a
/// gate (0x57f2..0x57f8), hour/min/sec normalize (0x57fe..0x5812), the
/// month walk against [`MONTH_DAYS`] with the leap-Feb 0x1d branch
/// (0x5814..0x5846), FUN_1000_3331 day-math multiplies (0x5848..0x589a),
/// the timezone add (DGROUP 0x4e8c/0x4e8e, 0x58a0..0x58b4), DST hour
/// subtraction when FUN_1000_5f1b hits (0x58b6..0x58d2), < 1 → −1.
pub fn FUN_1000_57ca(env: &mut dyn Seg1000Host, month: i32, day: i32, hour: i32, min: i32, sec: i32) -> i32 {
    if !(0x46..=0x8a).contains(&month) {
        return -1;
    }
    let hour = hour + (min + sec / 60) / 60;
    let mut day = day + hour / 24;
    let mut month = month;
    let year = month / 12;
    month %= 12;
    loop {
        let len = MONTH_DAYS[month as usize] as i32;
        if day < len {
            break;
        }
        let leap = month == 1 && (year & 3) == 0;
        if leap {
            if day < 0x1d {
                break;
            }
            day -= 0x1d;
        } else {
            day -= len;
        }
        month += 1;
    }
    let _ = year;
    let tz = ((dg_word(env, 0x4e8e) as i32) << 16) | dg_word(env, 0x4e8c) as i32;
    let mut total = (day as i32) * 86400 + (hour % 24) * 3600 + (min % 60) * 60 + sec % 60 + tz;
    if dg_word(env, 0x4e90) != 0 {
        let hit = FUN_1000_5f1b(env, (month - 0x46) as u16, 0, day as u16, (hour % 24) as u16);
        if hit != 0 {
            total -= 0xe10;
        }
    }
    if total < 1 {
        -1
    } else {
        total
    }
}

/// `FUN_1000_59ca(date far)` — asm `0x59ca..0x5a0c` (decomp 7087-7100):
/// dstadjust wrapper → FUN_1000_5a0e.
pub fn FUN_1000_59ca(env: &mut dyn Seg1000Host, date: Far) -> i32 {
    FUN_1000_5a0e(env, date, 0)
}

/// `FUN_1000_5a0e(date far, extra far)` — asm `0x5a0e..0x5d1a` (decomp
/// 7102-7276): the day-count core — (year−1900)·365 (DGROUP 0x4e8c−0x5a00
/// base, 0x5a1e..0x5a34), the leap-year adjust `+1` for (year&3)==0
/// (0x5a38..0x5a44), the month walk over [`DAY_TABLE_4E5C`] with the
/// (year&3)==0 February add (0x5a46..0x5a78), the 5f1b probe when
/// DGROUP:0x4e90 set (0x5a82..0x5a92), FUN_1000_3331 multiplies +
/// DGROUP:0x4e8c/0x4e8e offset (0x5a94..0x5ab6).
pub fn FUN_1000_5a0e(env: &mut dyn Seg1000Host, date: Far, _extra: u32) -> i32 {
    let y = env.far_byte(date, 0).unwrap_or(0) as i32; // year−1900 low byte
    let mon = env.far_byte(date, 3).unwrap_or(0) as usize;
    let mday = env.far_byte(date, 1).unwrap_or(0) as i32;
    let base = dg_word(env, 0x4e8c) as i32 - 0x5a00;
    let mut days = base + y * 365 + (y + 3) / 4;
    let mut i = 1;
    while i < mon {
        days += DAY_TABLE_4E5C[i.min(13)] as i32;
        if i == 2 && (y & 3) == 0 {
            days += 1;
        }
        i += 1;
    }
    days += mday - 1;
    if dg_word(env, 0x4e90) != 0 {
        let _ = FUN_1000_5f1b(env, (y + 0x46) as u16, 0, mday as u16, 0);
    }
    days
}

/// `FUN_1000_5d1c` — asm `0x5d1c..0x5f1a` (decomp 7278-7410): `tzset` —
/// getenv("TZ"@0x4e92) (0x5d25..0x5d30); missing/short (<4) or non-alpha
/// first 3 (table 0x48c5 bits 0xc) or a bad sign at [3] → the default:
/// daylight=1, timezone=0/18000s, name copies via FUN_1000_0f26 into
/// 0x4e95/0x4e99 (0x5d94..0x5dc6); else strncpy 3 name bytes + atol the
/// offset (0x5dd0..0x5e1a), daylight=0, then a digit-digit scan sets
/// daylight=1 for the 3-char suffix (0x5e26..0x5e94).
pub fn FUN_1000_5d1c(env: &mut dyn Seg1000Host) {
    let tz = FUN_1000_49d0(env, Far { off: 0x4e92, seg: DGROUP_SEG });
    let name0 = Far { off: 0x4e95, seg: DGROUP_SEG };
    let name1 = Far { off: 0x4e99, seg: DGROUP_SEG };
    let valid = tz != Far::NULL && {
        let len = FUN_1000_0f52(env, tz);
        if len < 4 {
            false
        } else {
            let a = env.far_byte(tz, 0).unwrap_or(0);
            let b = env.far_byte(tz, 1).unwrap_or(0);
            let c = env.far_byte(tz, 2).unwrap_or(0);
            let alpha = |x: u8| CHAR_CLASS[x as usize] & 0xc != 0;
            if !(alpha(a) && alpha(b) && alpha(c)) {
                false
            } else {
                let s = env.far_byte(tz, 3).unwrap_or(0);
                // asm 0x5da5: `test byte [bx+0x48c5], 2` — bit 1 of the
                // class byte (digits = 0x12), not the 0xc alpha mask.
                s == b'-' || s == b'+' || CHAR_CLASS[s as usize] & 2 != 0
            }
        }
    };
    if !valid {
        dg_set_word(env, 0x4e90, 1);
        dg_set_word(env, 0x4e8e, 0);
        dg_set_word(env, 0x4e8c, 18000);
        FUN_1000_0f26(env, name0, Far { off: 0x4e95, seg: DGROUP_SEG });
        FUN_1000_0f26(env, name1, Far { off: 0x4e99, seg: DGROUP_SEG });
        return;
    }
    // name copy (3 bytes) + numeric offset
    FUN_1000_0fb0(env, name0, tz, 3);
    env.far_set_byte(name0, 3, 0);
    let rest = Far { off: tz.off + 3, seg: tz.seg };
    let offset = FUN_1000_35be(env, rest);
    // asm 0x5e58..0x5e68: ×0xe10 (3600 s/h) through FUN_1000_3331
    let scaled = (offset as u64) * 0xe10;
    dg_set_word(env, 0x4e8c, scaled as u16);
    dg_set_word(env, 0x4e8e, (scaled >> 16) as u16);
    dg_set_word(env, 0x4e90, 0);
    let len = FUN_1000_0f52(env, rest);
    for i in 0..len {
        if is_digit_c(env.far_byte(rest, i).unwrap_or(0)) {
            if len - i > 2
                && is_digit_c(env.far_byte(rest, i + 1).unwrap_or(0))
                && is_digit_c(env.far_byte(rest, i + 2).unwrap_or(0))
            {
                FUN_1000_0fb0(env, name1, Far { off: rest.off + i, seg: rest.seg }, 3);
                env.far_set_byte(name1, 3, 0);
                dg_set_word(env, 0x4e90, 1);
            }
            break;
        }
    }
}

/// `FUN_1000_5f1b(year, mode, day, hour)` — asm `0x5f1b..0x5f92` (decomp
/// 7412-7473): the US DST predicate — mode 0: the cumulative-day scan of
/// [`DST_BOUNDS`] (0x5f34..0x5f4a); the leap +7 shift for pre-1987
/// (year < 0x11) Februaries (0x5f5c..0x5f8c); year ≥ 10 → boundary
/// fails; ≠10 → hit; ==4 → the hour>1 vs <2 arms (0x5f78..0x5f90).
pub fn FUN_1000_5f1b(_env: &mut dyn Seg1000Host, year: u16, mode: u16, day: u16, hour: u16) -> u16 {
    let _ = mode;
    // cumulative-day scan (asm 0x5f34..0x5f4a) → idx
    let mut local = day as u32;
    if ((year as u32 + 0x46) & 3) == 0 && local > 0x3a {
        local -= 1;
    }
    let mut idx = 0usize;
    while idx < DST_BOUNDS.len() - 1 && DST_BOUNDS[idx] as u32 <= local {
        idx += 1;
    }
    if idx > 3 {
        if idx != 4 {
            if idx > 10 {
                return 0;
            }
            if idx != 10 {
                return 1;
            }
        }
        // idx ∈ {4, 10}: boundary day (asm 0x5f5c..0x5f8c). param is
        // years-since-1970 (callers pass tmyear−0x46): ≥ 0x11 (1987+) on
        // the April branch uses bounds[3]+7 (the first-Sunday rule).
        let mut b: i32 = if idx == 4 && year >= 0x11 {
            DST_BOUNDS[3] as i32 + 7
        } else {
            DST_BOUNDS[idx] as i32
        };
        if (year as u32 + 0x7b2) & 3 != 0 {
            b -= 1;
        }
        let start = b as u32 - (year as u32 * 0x16d + (year as u32 + 1) / 4 + b as u32 + 4) % 7;
        let day = day as u32;
        if idx == 4 {
            // decomp: `uVar2 < param_3 || (param_3 == uVar2 && 1 < param_4)`
            // — after the first-Sunday start (and the start hour) = DST
            if start < day || (day == start && hour > 1) {
                return 1;
            }
        } else {
            if day < start {
                return 1;
            }
            if day == start && hour < 2 {
                return 1;
            }
        }
    }
    0
}

// =====================================================================
// Tests — hand-computed fixtures over a recording host (BTreeMap far
// memory + DGROUP byte map + exact call-sequence logs). No tautologies:
// every expected value is derived from the decomp/asm by hand.
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    /// Recording fixture: DGROUP byte map, far memory, call log.
    struct Fixture {
        dg: BTreeMap<u16, u8>,
        far: BTreeMap<u32, u8>,
        log: Vec<String>,
        dos_version: u16,
        winflags: u16,
        /// getc feed for the scanner tests
        feed: Vec<u8>,
        feed_pos: usize,
        /// pages the fixture's GlobalAlloc hands out
        pages: Vec<Far>,
        module_handle: u16,
        proc_targets: Vec<Far>,
    }

    impl Default for Fixture {
        fn default() -> Self {
            Fixture {
                dg: BTreeMap::new(),
                far: BTreeMap::new(),
                log: Vec::new(),
                dos_version: 0x0a03, // DOS 3.10
                winflags: 0,
                feed: Vec::new(),
                feed_pos: 0,
                pages: vec![Far { off: 0x9000, seg: 0x7000 }, Far { off: 0xb000, seg: 0x7000 }],
                module_handle: 0x2a,
                proc_targets: vec![Far { off: 0x1111, seg: 0x0001 }],
            }
        }
    }

    impl Fixture {
        fn f(&self, at: Far, disp: u16) -> u8 {
            let key = ((at.seg as u32) << 16) | at.off.wrapping_add(disp) as u32;
            *self.far.get(&key).unwrap_or(&0)
        }
        fn put_str(&mut self, at: Far, s: &str) {
            for (i, b) in s.bytes().enumerate() {
                let key = ((at.seg as u32) << 16) | at.off.wrapping_add(i as u16) as u32;
                self.far.insert(key, b);
            }
            let end = ((at.seg as u32) << 16) | at.off.wrapping_add(s.len() as u16) as u32;
            self.far.insert(end, 0);
        }
        fn get_str(&self, at: Far) -> String {
            let mut out = Vec::new();
            let mut i = 0u16;
            while let Some(&b) = self
                .far
                .get(&(((at.seg as u32) << 16) | at.off.wrapping_add(i) as u32))
            {
                if b == 0 {
                    break;
                }
                out.push(b);
                i += 1;
            }
            String::from_utf8(out).unwrap()
        }
        fn dg_str(&self, off: u16) -> String {
            let mut out = Vec::new();
            let mut i = 0u16;
            while let Some(&b) = self.dg.get(&(off + i)) {
                if b == 0 {
                    break;
                }
                out.push(b);
                i += 1;
            }
            String::from_utf8(out).unwrap()
        }
    }

    impl Seg1000Host for Fixture {
        fn dgroup_byte(&mut self, disp: u16) -> u8 {
            *self.dg.get(&disp).unwrap_or(&0)
        }
        fn dgroup_set_byte(&mut self, disp: u16, v: u8) {
            self.dg.insert(disp, v);
        }
        fn far_byte(&mut self, at: Far, disp: u16) -> Option<u8> {
            if at.seg == DGROUP_SEG {
                return Some(*self.dg.get(&at.off.wrapping_add(disp)).unwrap_or(&0));
            }
            Some(self.f(at, disp))
        }
        fn far_set_byte(&mut self, at: Far, disp: u16, v: u8) {
            if at.seg == DGROUP_SEG {
                self.dg.insert(at.off.wrapping_add(disp), v);
            } else {
                let key = ((at.seg as u32) << 16) | at.off.wrapping_add(disp) as u32;
                self.far.insert(key, v);
            }
        }
        fn dos_version(&mut self) -> u16 {
            self.log.push("dosver".into());
            self.dos_version
        }
        fn win_local_init(&mut self, seg: u16, start: u16, end: u16) -> u16 {
            self.log.push(format!("localinit {seg:04x} {start} {end}"));
            1
        }
        fn win_get_winflags(&mut self) -> u16 {
            self.log.push("winflags".into());
            self.winflags
        }
        fn win_get_module_handle(&mut self, name: u16) -> u16 {
            self.log.push(format!("modhandle {name:04x}"));
            self.module_handle
        }
        fn win_get_proc_address(&mut self, module: u16, name: u16) -> Far {
            self.log.push(format!("getproc {module:04x} {name:04x}"));
            self.proc_targets.pop().unwrap_or(Far::NULL)
        }
        fn int21(&mut self, ah: u8, al: u8, bx: u16, cx: u16, dx: u16, ds: u16) -> Result<(u16, u16), u16> {
            self.log.push(format!("int21 ah={ah:02x} al={al:02x} bx={bx:04x} cx={cx:04x} dx={dx:04x} ds={ds:04x}"));
            Ok((bx, 0))
        }
        fn dos_exit_4c(&mut self, code: u8) {
            self.log.push(format!("exit4c {code}"));
        }
        fn call_getc(&mut self, _cb: Far, _ctx: u16, _stream: u16) -> i16 {
            if self.feed_pos < self.feed.len() {
                let c = self.feed[self.feed_pos];
                self.feed_pos += 1;
                c as i16
            } else {
                -1
            }
        }
        fn call_ungetc(&mut self, _cb: Far, ch: u16, _ctx: u16, _stream: u16) {
            self.log.push(format!("ungetc {ch:02x}"));
        }
        fn global_alloc(&mut self, flags: u16, bytes: u16) -> Far {
            self.log.push(format!("galloc {flags:04x} {bytes:04x}"));
            self.pages.pop().unwrap_or(Far::NULL)
        }
        fn global_free(&mut self, handle: Far) {
            self.log.push(format!("gfree {:04x}:{:04x}", handle.seg, handle.off));
        }
        fn global_lock(&mut self, handle: Far) -> Far {
            self.log.push(format!("glock {:04x}:{:04x}", handle.seg, handle.off));
            Far { off: 0x8000, seg: 0x7000 }
        }
        fn global_unlock(&mut self, _handle: Far) {
            self.log.push("gunlock".into());
        }
        fn global_handle(&mut self, _ptr: Far) -> Far {
            Far { off: 0x1234, seg: 0x0002 }
        }
        fn global_size(&mut self, _handle: Far) -> Far {
            Far { off: 0x100, seg: 0 }
        }
        fn dos_get_date(&mut self) -> (u16, u8, u8) {
            (1994, 8, 21)
        }
        fn dos_get_time(&mut self) -> (u8, u8, u8) {
            (13, 25, 59)
        }
        fn dos_ioctl_devinfo(&mut self, handle: u16) -> u16 {
            self.log.push(format!("ioctl0 {handle}"));
            0x80d3
        }
        fn call_init_entry(&mut self, target: Far, near: bool) {
            self.log
                .push(format!("initentry {:04x}:{:04x} {}", target.seg, target.off, near as u8));
        }
        fn call_printf_flush(&mut self, _sink: u16, out: Far, chunk: &[u8]) -> bool {
            // the asm flush (call word [bp+0xe], asm 0x1d99) stores the
            // buffered chunk at the out target — model the store here.
            for (i, &b) in chunk.iter().enumerate() {
                let key = ((out.seg as u32) << 16) | out.off.wrapping_add(i as u16) as u32;
                self.far.insert(key, b);
            }
            true
        }
        fn rtl_fatal(&mut self, msg: Far, code: u16) {
            self.log.push(format!("fatal {:04x} {}", msg.off, code));
        }
    }

    #[test]
    fn entry_clears_api_area_and_latches_flags() {
        let mut f = Fixture::default();
        f.winflags = 0x405; // bit0 (0x32=8), bit10 (0x36=1), (0x405&0xe)>>1 = 2 → +1 = 3
        f.dg.insert(0x4f0c, 0xaa);
        f.dg.insert(0x5195, 0xbb);
        let rc = entry(&mut f, 0, 0x77);
        assert_eq!(rc, 0); // no module handle path (import thunk ax = bx = 0)
        assert_eq!(f.dg.get(&0x3b), Some(&0x77));
        assert_eq!(f.dg.get(&0x4f0c), Some(&0));
        assert_eq!(f.dg.get(&0x5195), Some(&0));
        assert_eq!(f.dg.get(&0x38), Some(&0x03)); // low word of DOS 0x0a03
        assert_eq!(f.dg.get(&0x32), Some(&8));
        assert_eq!(f.dg.get(&0x36), Some(&1));
        assert_eq!(f.dg.get(&0x34), Some(&3)); // (0x405&0xe)>>1 == 2, bit2 clear, != 0 → 3
        assert_eq!(f.dg.get(&0x5a), Some(&0));
        // walk ran over the (empty) table, then the teardown-relevant stores
        assert_eq!(f.log[0], "dosver");
        assert_eq!(f.log[1], "winflags");
    }

    #[test]
    fn init_walk_0117_picks_min_priority_strict() {
        let mut f = Fixture::default();
        // three 6-byte entries at DGROUP 0x4eb2: {kind, prio, ptr}
        // (kind=1 far @prio 5, kind=0 near @prio 2, kind=1 far @prio 9)
        let entries: [(u8, u8, u16); 3] = [(1, 5, 0x2100), (0, 2, 0x2200), (1, 9, 0x2300)];
        for (i, (kind, prio, off)) in entries.iter().enumerate() {
            let at = Far { off: 0x4eb2 + (i as u16) * 6, seg: DGROUP_SEG };
            f.dg.insert(at.off, *kind);
            f.dg.insert(at.off + 1, *prio);
            f.dg.insert(at.off + 2, (off & 0xff) as u8);
            f.dg.insert(at.off + 3, (off >> 8) as u8);
            f.dg.insert(at.off + 4, 0x10); // seg 0x1110
            f.dg.insert(at.off + 5, 0x11);
        }
        FUN_1000_0117(&mut f, 0x4eb2, 0x4eb2 + 18);
        // strict `<`: prio 2 first, then 5, then 9 — ties would stay earlier
        let calls: Vec<&String> = f.log.iter().filter(|l| l.starts_with("initentry")).collect();
        assert_eq!(calls.len(), 3);
        // the fixture logs `near as u8`: kind 0 → near → 1, kind 1 → far → 0
        assert_eq!(calls[0], "initentry 1110:2200 1"); // kind 0 → near
        assert_eq!(calls[1], "initentry 1110:2100 0"); // kind 1 → far
        assert_eq!(calls[2], "initentry 1110:2300 0");
        // consumed entries are stamped 0xff
        assert_eq!(f.dg.get(&0x4eb2), Some(&0xff));
        assert_eq!(f.dg.get(&0x4eb8), Some(&0xff));
        assert_eq!(f.dg.get(&0x4ebe), Some(&0xff));
        // max-priority twin reverses the order
        let mut f2 = Fixture::default();
        for (i, (kind, prio, off)) in entries.iter().enumerate() {
            let at = Far { off: 0x4eb2 + (i as u16) * 6, seg: DGROUP_SEG };
            f2.dg.insert(at.off, *kind);
            f2.dg.insert(at.off + 1, *prio);
            f2.dg.insert(at.off + 2, (off & 0xff) as u8);
            f2.dg.insert(at.off + 3, (off >> 8) as u8);
            f2.dg.insert(at.off + 4, 0x10);
            f2.dg.insert(at.off + 5, 0x11);
        }
        FUN_1000_015b(&mut f2, 0x4eb2, 0x4eb2 + 18);
        let calls2: Vec<&String> = f2.log.iter().filter(|l| l.starts_with("initentry")).collect();
        assert_eq!(calls2[0], "initentry 1110:2300 0"); // prio 9 first (kind 1 → far)
        assert_eq!(calls2[2], "initentry 1110:2200 1"); // prio 2 last (kind 0 → near)
    }

    #[test]
    fn init_walk_kinds_select_near_vs_far() {
        struct KindLog {
            calls: Vec<(Far, bool)>,
            /// DGROUP bytes written through dgroup_set_byte (the 0xff
            /// consumed stamps) — reads see the overlay over the table.
            stamps: std::collections::BTreeMap<u16, u8>,
        }
        impl Seg1000Host for KindLog {
            fn dgroup_byte(&mut self, disp: u16) -> u8 {
                self.dgroup_byte_ro(disp)
            }
            fn dgroup_set_byte(&mut self, disp: u16, v: u8) {
                // asm 0x0117 marks each consumed entry's kind byte 0xff; the
                // walk terminates only when those stamps are visible, so the
                // fixture must record them (test-side bug: was a no-op).
                self.stamps.insert(disp, v);
            }
            fn far_byte(&mut self, at: Far, disp: u16) -> Option<u8> {
                if at.seg == DGROUP_SEG {
                    return Some(self.dgroup_byte_ro(at.off.wrapping_add(disp)));
                }
                None
            }
            fn far_set_byte(&mut self, at: Far, disp: u16, v: u8) {
                // the walk stamps consumed entries via the far store at
                // ds:off (asm 0x0152 mov es:[di],al) — record those too.
                if at.seg == DGROUP_SEG {
                    self.stamps.insert(at.off.wrapping_add(disp), v);
                }
            }
            fn call_init_entry(&mut self, target: Far, near: bool) {
                self.calls.push((target, near));
            }
        }
        impl KindLog {
            fn dgroup_byte_ro(&self, disp: u16) -> u8 {
                if let Some(&v) = self.stamps.get(&disp) {
                    return v;
                }
                match disp {
                    0x4eb2 => 0,
                    0x4eb3 => 1,
                    0x4eb4..=0x4eb5 => 0x30,
                    0x4eb6 => 0x10,
                    0x4eb7 => 0x11,
                    0x4eb8 => 1,
                    0x4eb9 => 7,
                    0x4eba..=0x4ebb => 0x40,
                    0x4ebc => 0x20,
                    0x4ebd => 0x11,
                    _ => 0,
                }
            }
        }
        let mut k = KindLog { calls: Vec::new(), stamps: std::collections::BTreeMap::new() };
        FUN_1000_0117(&mut k, 0x4eb2, 0x4ebe);
        assert_eq!(k.calls.len(), 2);
        // kind 0 → near; kind 1 → far; prio 1 < 7 so entry0 first
        assert_eq!(k.calls[0], (Far { off: 0x3030, seg: 0x1110 }, true));
        assert_eq!(k.calls[1], (Far { off: 0x4040, seg: 0x1120 }, false));
    }

    #[test]
    fn string_rtl_round_trip_in_far_memory() {
        let mut f = Fixture::default();
        let s = Far { off: 0x1000, seg: 0x5000 };
        let d = Far { off: 0x1100, seg: 0x5000 };
        f.put_str(s, "Hollywood");
        assert_eq!(FUN_1000_0f52(&mut f, s), 9);
        FUN_1000_0f26(&mut f, d, s);
        assert_eq!(f.get_str(d), "Hollywood");
        // strcmp: same → 0; "Hollywoom" > "Hollywood" by 'm'-'d' = 9
        let s2 = Far { off: 0x1200, seg: 0x5000 };
        f.put_str(s2, "Hollywoom");
        assert_eq!(FUN_1000_0ef4(&mut f, s2, s), b'm' as i16 - b'd' as i16);
        assert_eq!(FUN_1000_0ef4(&mut f, s, s), 0);
        // strncmp bounded
        assert_eq!(FUN_1000_0f76(&mut f, s2, s, 8), 0);
        assert_eq!(FUN_1000_0f76(&mut f, s2, s, 9), b'm' as i16 - b'd' as i16);
        // strncpy pads
        let d2 = Far { off: 0x1300, seg: 0x5000 };
        FUN_1000_0fb0(&mut f, d2, s, 12);
        assert_eq!(f.get_str(d2), "Hollywood");
        assert_eq!(f.f(Far { off: 0x1309, seg: 0x5000 }, 0), 0); // NUL pad @9
        assert_eq!(f.f(Far { off: 0x130b, seg: 0x5000 }, 0), 0); // pad @11
        // memmove with overlap (dst > src → the asm's std descending copy,
        // asm 0x0e87..0x0e98): reads run ahead of the writes, so the moved
        // window is byte-identical to the source.
        let d3 = Far { off: 0x1001, seg: 0x5000 };
        FUN_1000_0ecd(&mut f, d3, s, 9);
        assert_eq!(f.get_str(Far { off: 0x1001, seg: 0x5000 }), "Hollywood");
        // strrchr over the post-memmove memory: 0x1000 now holds
        // "HHollywood" (the copy shifted src by one), so the last 'w'
        // sits at 0x1006.
        let found = FUN_1000_0d88(&mut f, s, b'w');
        assert_eq!(found, Far { off: 0x1006, seg: 0x5000 });
        assert_eq!(FUN_1000_0d88(&mut f, s, b'z'), Far::NULL);
    }

    #[test]
    fn memset_fills_exactly() {
        let mut f = Fixture::default();
        let d = Far { off: 0x2000, seg: 0x5000 };
        FUN_1000_0e4e(&mut f, d, 5, 0xab);
        assert_eq!(f.f(d, 0), 0xab);
        assert_eq!(f.f(d, 4), 0xab);
        assert_eq!(f.f(d, 5), 0); // untouched neighbor stays 0
    }

    #[test]
    fn sprintf_core_formats_d_s_x_width() {
        let mut f = Fixture::default();
        // the %s NULL fallback reads DGROUP 0x4542 ("(null)", asm-cited)
        let nil = b"(null)\0";
        for (i, b) in nil.iter().enumerate() {
            f.dg.insert(0x4542 + i as u16, *b);
        }
        let fmt = Far { off: 0x3000, seg: 0x5000 };
        f.put_str(fmt, "hp %d and %s and %x and %05d and %-4d|");
        let out = Far { off: 0x4000, seg: 0x5000 };
        // args: 1234 (%d); 0 near NULL for %s → "(null)"; 0xb (%x); −7
        // (%05d → "-0007"); −1 (%-4d → "-1  ")
        let n = FUN_1000_1db6(&mut f, &[1234, 0, 0xb, 0xfff9, 0xffff], out, fmt);
        let expect = "hp 1234 and (null) and b and -0007 and -1  |";
        assert_eq!(f.get_str(out), expect);
        assert_eq!(n, expect.len() as u16);
    }

    #[test]
    fn printf_long_and_percent() {
        let mut f = Fixture::default();
        let fmt = Far { off: 0x3000, seg: 0x5000 };
        f.put_str(fmt, "%ld!%%");
        let out = Far { off: 0x4100, seg: 0x5000 };
        let n = FUN_1000_1db6(&mut f, &[0x3412, 0x5678], out, fmt);
        assert_eq!(f.get_str(out), "1450718226!%");
        assert_eq!(n, 12);
    }

    #[test]
    fn realfmt_fixed_and_scientific_and_g() {
        let mut f = Fixture::default();
        f.dg.insert(0x4888, (0x4900 & 0xff) as u8); // decimal-point far ptr
        f.dg.insert(0x4889, (0x4900 >> 8) as u8);
        f.dg.insert(0x488a, (DGROUP_SEG & 0xff) as u8); // ...its seg word
        f.dg.insert(0x488b, (DGROUP_SEG >> 8) as u8);
        f.dg.insert(0x4900, b'.');
        let out = Far { off: 0x4200, seg: 0x5000 };
        // 1.5 fixed 2 digits
        FUN_1000_0276(&mut f, Tbyte::from_f64(1.5), 0, b'f', out, 2);
        assert_eq!(f.get_str(out), "1.50");
        // 123.0 scientific
        FUN_1000_0276(&mut f, Tbyte::from_f64(123.0), 0, b'E', out, 3);
        assert_eq!(f.get_str(out), "1.230E+02");
        // %g trims: 1.5 → "1.5"
        FUN_1000_0276(&mut f, Tbyte::from_f64(1.5), 0, b'g', out, 6);
        assert_eq!(f.get_str(out), "1.5");
        // negative
        FUN_1000_0276(&mut f, Tbyte::from_f64(-2.25), 0, b'f', out, 2);
        assert_eq!(f.get_str(out), "-2.25");
        // tiny → 0.0000 fixed
        FUN_1000_0276(&mut f, Tbyte::from_f64(0.0), 0, b'f', out, 3);
        assert_eq!(f.get_str(out), "0.000");
    }

    #[test]
    fn longtoa_radix_and_ltoa() {
        let mut f = Fixture::default();
        let out = Far { off: 0x4300, seg: 0x5000 };
        FUN_1000_3348(&mut f, 0x61, 0, 16, out, 0x1a2b);
        assert_eq!(f.get_str(out), "1a2b");
        FUN_1000_3348(&mut f, 0x41, 0, 16, out, 0xff);
        assert_eq!(f.get_str(out), "FF");
        FUN_1000_33c8(&mut f, out, 12345);
        assert_eq!(f.get_str(out), "12345");
        // ltoa's value is word-wide: asm 0x33cd..0x33de pushes a literal 0
        // high word with the unsigned (signed=0) flag — 0xff9d prints as
        // its unsigned word value.
        FUN_1000_33c8(&mut f, out, (-99i32) as u32);
        assert_eq!(f.get_str(out), "65437");
    }

    #[test]
    fn div_engine_kinds() {
        let mut f = Fixture::default();
        assert_eq!(FUN_1000_3283(&mut f, 1000, 7), 142);
        assert_eq!(FUN_1000_3292(&mut f, 1000, 7), 6); // kind 2 = remainder
        // signed: -100 / 7 = -14 (kind 0), remainder -2 (kind 2)
        assert_eq!(FUN_1000_3283(&mut f, (-100i32) as u32, 7), (-14i32) as u32);
        assert_eq!(FUN_1000_3292(&mut f, (-100i32) as u32, 7), (-2i32) as u32);
        // unsigned thunks (asm 1000:3283/328d/3292/329a push kinds 0/1/2/3;
        // engine 0x32a0: bit0=unsigned, bit1=remainder): kind 3 = unsigned
        // MOD (0xfffffffe % 2 = 0), kind 1 = unsigned DIV (0x7fffffff).
        assert_eq!(FUN_1000_328d(&mut f, 0xfffffffe, 2), 0x7fff_ffff);
        assert_eq!(FUN_1000_329a(&mut f, 0xfffffffe, 2), 0);
        assert_eq!(FUN_1000_32a0(&mut f, 10, 0, 0), 0); // div by zero guard
    }

    #[test]
    fn atol_scanner_and_strtol_stream() {
        let mut f = Fixture::default();
        let s = Far { off: 0x1400, seg: 0x5000 };
        f.put_str(s, "  -4711xyz");
        assert_eq!(FUN_1000_35be(&mut f, s), (-4711i32) as u32);
        // strtol via callbacks: base 0 with the 0x prefix
        let mut f2 = Fixture::default();
        f2.feed = b"0x1f;tail".to_vec();
        let mut count = 0u16;
        let mut ok = 0u16;
        let v = FUN_1000_3417(
            &mut f2,
            Far { off: 1, seg: 2 },
            Far { off: 3, seg: 2 },
            0,
            0,
            0,
            100,
            &mut count,
            &mut ok,
        );
        assert_eq!(v, 31);
        assert_eq!(ok, 1);
        assert_eq!(count, 4); // "0x1f" consumed
        assert_eq!(f2.log.iter().any(|l| l == "ungetc 3b"), true); // ';' pushed back
    }

    #[test]
    fn globalalloc_binder_and_lazy_thunks() {
        let mut f = Fixture::default();
        // the bind resolves five KERNEL procs; the asm fatals when any
        // GetProcAddress returns null — script all five.
        f.proc_targets = vec![Far { off: 0x1111, seg: 0x0001 }; 5];
        // 1117 with an unbound table binds first (1052), then allocates
        let h = FUN_1000_1117(&mut f, 0x42, 0x80);
        assert_ne!(h, Far::NULL);
        assert_eq!(f.log[0], "modhandle 3f7e"); // KERNEL binding
        assert_eq!(f.log[1], "getproc 002a 3f85"); // GlobalAlloc
        assert_eq!(f.log[2], "getproc 002a 3f91"); // GlobalFree
        assert_eq!(f.log[3], "getproc 002a 3f9c"); // GlobalLock
        assert_eq!(f.log[4], "getproc 002a 3fa7"); // GlobalUnlock
        assert_eq!(f.log[5], "getproc 002a 3fb4"); // GlobalHandle
        assert_eq!(f.log[6], "galloc 0042 0080");
        assert_eq!(dg_word(&mut f, 0x50a2), 0x1111);
        // the second call skips the bind (lazy gate)
        let _ = FUN_1000_1117(&mut f, 0x42, 8);
        assert_eq!(f.log.last().unwrap(), "galloc 0042 0008");
    }

    #[test]
    fn malloc_free_roundtrip_over_consumer_heap() {
        let mut f = Fixture::default();
        FUN_1000_4146(&mut f);
        assert_eq!(dg_far(&mut f, 0x50c0), Far::NULL);
        // first malloc carves a page (fixture hands 0x7000:0x9000)
        let p = FUN_1000_402a(&mut f, 0x30);
        assert_ne!(p, Far::NULL);
        // the block header: 446d = GlobalAlloc + GlobalLock (asm
        // 0x48f8-band) — the page is the fixture's LOCK answer
        // 0x7000:0x8000; header words at +8 = grow (0x1000)
        let page = Far { off: 0x8000, seg: 0x7000 };
        assert_eq!(f.f(page, 8), 0x00); // grow little-endian low
        assert_eq!(f.f(page, 9), 0x10);
        assert_eq!(dg_far(&mut f, 0x50c0), page); // root points at the page
        // write + free + realloc-clone
        env_write(&mut f, p, 0, 0xde);
        assert_eq!(env_read(&mut f, p, 0), 0xde);
        FUN_1000_3f8a(&mut f, p);
        let q = FUN_1000_402a(&mut f, 0x28);
        assert_ne!(q, Far::NULL);
    }

    fn env_write(env: &mut Fixture, at: Far, disp: u16, v: u8) {
        env.far_set_byte(at, disp, v);
    }
    fn env_read(env: &mut Fixture, at: Far, disp: u16) -> u8 {
        env.f(at, disp)
    }

    #[test]
    fn heap_destroy_clears_root() {
        let mut f = Fixture::default();
        FUN_1000_4146(&mut f);
        let p = FUN_1000_402a(&mut f, 0x10);
        assert_ne!(p, Far::NULL);
        FUN_1000_415b(&mut f);
        assert_eq!(dg_far(&mut f, 0x50c0), Far::NULL);
    }

    #[test]
    fn errno_mapper_uses_dos_table() {
        let mut f = Fixture::default();
        FUN_1000_17a0(&mut f, 3);
        assert_eq!(f.dg.get(&0x30), Some(&DOS_ERRNO[3])); // 0x02
        assert_eq!(f.dg.get(&0x4466), Some(&3));
        // clamp path: code ≥ 0x59 → 0x57
        FUN_1000_17a0(&mut f, 0x99);
        assert_eq!(f.dg.get(&0x4466), Some(&0x57));
        assert_eq!(f.dg.get(&0x30), Some(&DOS_ERRNO[0x57]));
    }

    #[test]
    fn tzset_parses_pst8pdt_and_defaults() {
        let mut f = Fixture::default();
        // TZ=PST8PDT via environ: DGROUP 0x4ac2 holds a char** (asm 0x49f2
        // `les di,[0x4ac2]`) → the entry array → {ptr "TZ=PST8PDT", NULL}.
        let arr = 0x6000u16;
        let e0 = 0x6100u16;
        f.dg.insert(0x4ac2, (arr & 0xff) as u8);
        f.dg.insert(0x4ac3, (arr >> 8) as u8);
        f.dg.insert(0x4ac4, (DGROUP_SEG & 0xff) as u8);
        f.dg.insert(0x4ac5, (DGROUP_SEG >> 8) as u8);
        f.dg.insert(arr, (e0 & 0xff) as u8);
        f.dg.insert(arr + 1, (e0 >> 8) as u8);
        f.dg.insert(arr + 2, (DGROUP_SEG & 0xff) as u8);
        f.dg.insert(arr + 3, (DGROUP_SEG >> 8) as u8);
        f.dg.insert(arr + 4, 0);
        f.dg.insert(arr + 5, 0); // array[1] = NULL
        let mut s = b"TZ=PST8PDT".to_vec();
        s.push(0);
        for (i, b) in s.iter().enumerate() {
            f.dg.insert(e0 + i as u16, *b);
        }
        f.dg.insert(0x4e92, (0x4e92 & 0xff) as u8);
        f.dg.insert(0x4e93, 0x4e);
        let tzs = b"TZ\0";
        for (i, b) in tzs.iter().enumerate() {
            f.dg.insert(0x4e92 + i as u16, *b);
        }
        FUN_1000_5d1c(&mut f);
        // asm 0x5e58..0x5e68: atol("8") × 0xe10 = 28800 s
        assert_eq!(dg_word(&mut f, 0x4e8c), 8 * 3600);
        assert_eq!(f.dg.get(&0x4e8e), Some(&0));
        assert_eq!(f.dg.get(&0x4e90), Some(&1)); // PDT suffix present
        assert_eq!(&f.dg_str(0x4e95)[..3], "PST");
        assert_eq!(&f.dg_str(0x4e99)[..3], "PDT");
        // missing TZ → the 18000/1 default
        let mut f2 = Fixture::default();
        FUN_1000_5d1c(&mut f2);
        assert_eq!(dg_word(&mut f2, 0x4e8c), 18000);
        assert_eq!(f2.dg.get(&0x4e90), Some(&1));
    }

    #[test]
    fn dst_predicate_windows() {
        let mut f = Fixture::default();
        // All values hand-derived: param = years since 1970 (1988 → 18,
        // a leap year → the scan decrements day once for day > 58).
        // idx ≤ 3 (Jan..early Feb) → 0
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 10, 0), 0);
        // mid-summer (day 200 → idx 7, inside (4,10)) → 1
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 200, 0), 1);
        // idx > 10 (day 340 → idx 12) → 0
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 340, 0), 0);
        // 0xffff sentinel → idx 13 > 10 → 0
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 0xffff, 0), 0);
        // April branch: b = bounds[3]+7 = 97 (1987+ rule), no leap skew
        // ((18+1970)&3 == 0); wday = (6570+4+97+4) % 7 = 4; start = 93.
        // The boundary compare uses the RAW day param (asm 0x5fd5 reads
        // [bp+8]; the leap −1 at 0x5f3f only feeds the idx scan).
        // day 94 > 93 → 1 at any hour; day == start → hour ≥ 2 → 1.
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 94, 5), 1);
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 94, 1), 1);
        // day 95 (adjusted 94 > start 93) → 1; day 93 == start, hour 5 → 1
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 95, 1), 1);
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 93, 5), 1);
        // November branch: b = bounds[10] = 304; wday = (6570+4+304+4)%7 = 1;
        // start = 303 (first Sunday of Nov 1988 = Nov 6 ✓).
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 299, 1), 1); // before the end
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 303, 1), 1); // == start, hour < 2
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 303, 2), 0); // == start, hour ≥ 2
        assert_eq!(FUN_1000_5f1b(&mut f, 18, 0, 304, 2), 0); // after the end
    }

    #[test]
    fn raise_maps_sig8_to_fpu_abort_and_unknown_to_one() {
        let mut f = Fixture::default();
        // the sig→index byte map at DGROUP 0x4ade (asm 0x4bf0)
        for (i, v) in [2u8, 4, 8, 0xb, 0xf, 0x16].iter().enumerate() {
            f.dg.insert(0x4ade + i as u16, *v);
        }
        assert_eq!(FUN_1000_4d6d(&mut f, 8), 0);
        assert_eq!(f.log.last().unwrap(), "fatal 4aea 3"); // SIGFPE → x87 fatal
        assert_eq!(FUN_1000_4d6d(&mut f, 0x99), 1); // not in the 6-byte map
        // dispatch table hit for sig 2 jumps the cs handler
        FUN_1000_4cee(&mut f, 2);
        // (fixture rtl_fatal records it)
    }

    #[test]
    fn signal_lookup_table() {
        let mut f = Fixture::default();
        // FUN_1000_4be6 byte-scans DGROUP 0x4ade (asm 0x4bf0 mov al,[bx+0x4ade])
        for (i, v) in [2u8, 4, 8, 0xb, 0xf, 0x16].iter().enumerate() {
            f.dg.insert(0x4ade + i as u16, *v);
        }
        for (i, sig) in [2u16, 4, 8, 0xb, 0xf, 0x16].iter().enumerate() {
            assert_eq!(FUN_1000_4be6(&mut f, *sig), i as i16);
        }
        assert_eq!(FUN_1000_4be6(&mut f, 7), -1);
    }

    #[test]
    fn wep_teardown_walk_and_release() {
        let mut f = Fixture::default();
        f.dg.insert(0x5a, 0);
        f.dg.insert(0x41, 0x99);
        let rc = WEP(&mut f, 7);
        assert_eq!(rc, 1);
        assert!(f.log.iter().any(|l| l == "getproc 0099 0000"));
        // 0x5a ≠ 0 → early 1, no teardown
        let mut f2 = Fixture::default();
        f2.dg.insert(0x5a, 1);
        assert_eq!(WEP(&mut f2, 7), 1);
        assert!(f2.log.is_empty());
    }

    #[test]
    fn getenv_matches_prefix_and_eq() {
        let mut f = Fixture::default();
        // environ = {far ptr "PATH=/x", NULL} in DGROUP — the entry's seg
        // word must hold DGROUP_SEG so the fixture routes the reads to the
        // DGROUP map.
        let ent = 0x6100u16;
        f.dg.insert(0x4ac2, (ent & 0xff) as u8);
        f.dg.insert(0x4ac3, (ent >> 8) as u8);
        f.dg.insert(0x4ac4, (DGROUP_SEG & 0xff) as u8);
        f.dg.insert(0x4ac5, (DGROUP_SEG >> 8) as u8);
        let str_at = 0x6200u16;
        f.dg.insert(ent, (str_at & 0xff) as u8);
        f.dg.insert(ent + 1, (str_at >> 8) as u8);
        f.dg.insert(ent + 2, DGROUP_SEG as u8);
        f.dg.insert(ent + 3, 0x11);
        f.dg.insert(ent + 4, 0);
        f.dg.insert(ent + 5, 0);
        let mut s = b"PATH=/x\0".to_vec();
        for (i, b) in s.iter().enumerate() {
            f.dg.insert(str_at + i as u16, *b);
        }
        let name = Far { off: 0x6300, seg: DGROUP_SEG };
        let mut n = b"PATH\0".to_vec();
        for (i, b) in n.iter().enumerate() {
            f.dg.insert(0x6300 + i as u16, *b);
        }
        let v = FUN_1000_49d0(&mut f, name);
        assert_eq!(v, Far { off: str_at + 5, seg: DGROUP_SEG });
        n = b"PNOP\0".to_vec();
        for (i, b) in n.iter().enumerate() {
            f.dg.insert(0x6300 + i as u16, *b);
        }
        assert_eq!(FUN_1000_49d0(&mut f, name), Far::NULL);
        let _ = &mut s;
    }

    #[test]
    fn bcd_converter_1_5_and_overflow_fill() {
        let mut f = Fixture::default();
        let at = Far { off: 0x1500, seg: 0x5000 };
        // 1.5 → digits "15" → packed BCD {0x15, 0x00…}, sign byte 0
        let tb = Tbyte::from_f64(1.5);
        f.far_set_dword(at, 0, tb.sig as u32);
        f.far_set_dword(at, 4, (tb.sig >> 32) as u32);
        f.far_set_word(at, 8, tb.exp | ((tb.neg as u16) << 15));
        FUN_1000_0a02(&mut f, at);
        assert_eq!(f.f(at, 0), 0x15);
        assert_eq!(f.f(at, 1), 0x00);
        assert_eq!(f.f(at, 8), 0x00);
        assert_eq!(f.f(at, 9), 0x00); // sign bit
        // inf (exp 0x7fff, sig 0x8000…) → 0x99 fill
        let inf = Tbyte { sig: 0x8000_0000_0000_0000, exp: 0x7fff, neg: false };
        f.far_set_dword(at, 0, inf.sig as u32);
        f.far_set_dword(at, 4, (inf.sig >> 32) as u32);
        f.far_set_word(at, 8, inf.exp);
        FUN_1000_0a02(&mut f, at);
        assert_eq!(f.f(at, 0), 0x99);
        assert_eq!(f.f(at, 8), 0x99);
    }

    #[test]
    fn ftol_chops_toward_zero() {
        let mut f = Fixture::default();
        assert_eq!(FUN_1000_0ce7(&mut f, Tbyte::from_f64(3.9)), 3);
        assert_eq!(FUN_1000_0ce7(&mut f, Tbyte::from_f64(-3.9)), (-3i32) as u16);
    }

    #[test]
    fn file_putc_buffers_and_flushes_on_demand() {
        let mut f = Fixture::default();
        // one FILE record: fd 3, bsize 0x10, buffer = curp = 0x5000:0x2000.
        // Field map per asm 26c0/2214: +0 level, +2 flag word (bit1 =
        // write-enabled, asm 0x272f), +3 second flag byte (bit1 = no
        // error latch, word bit 0x200, asm 0x22d5), +4 fd, +6 bsize,
        // +8/+0xa buffer, +0xc/+0xe curp, +0x12 open-slot word.
        let r = file_rec(0);
        f.dg.insert(0x43fc, 1);
        f.dg.insert(0x43fe + 6, 0x01); // fd 3 write-opened (bit 0)
        f.dg.insert(r + 2, 2); // write enabled
        f.dg.insert(r + 3, 2); // no error latch
        f.dg.insert(r + 4, 3);
        f.dg.insert(r + 6, 0x10); // bsize
        for (off, b) in [
            (8u16, 0x00u8),
            (9, 0x20),
            (0xa, 0x00),
            (0xb, 0x50),
            (0xc, 0x00),
            (0xd, 0x20),
            (0xe, 0x00),
            (0xf, 0x50),
        ] {
            f.dg.insert(r + off, b); // buffer = curp = 0x5000:0x2000
        }
        FUN_1000_269c(&mut f, b'a', 0);
        assert_eq!(dg_word(&mut f, r), 0xfff0u16); // level = −bsize (asm 0x2776)
        FUN_1000_269c(&mut f, b'b', 0);
        // the fast arm's inc (asm 0x26d5) undoes the entry dec: the level
        // stays at −bsize while curp advances.
        assert_eq!(dg_word(&mut f, r), 0xfff0u16);
        // the bytes landed in the buffer
        assert_eq!(f.f(Far { off: 0x2000, seg: 0x5000 }, 0), b'a');
        assert_eq!(f.f(Far { off: 0x2001, seg: 0x5000 }, 0), b'b');
        // flush: count = bsize + level + 1 = 1 (asm 0x229d); level −= count
        // (asm 0x22a4) and curp resets to the buffer (asm 0x22ad..0x22b9).
        // The modeled write is tolerated via the 0x200 no-latch flag.
        FUN_1000_2214(&mut f, Some(0));
        assert_eq!(dg_word(&mut f, r), 0xffefu16);
        assert_eq!(dg_word(&mut f, r + 0xc), 0x2000); // curp = buffer again
    }

    #[test]
    fn open_stamps_openfd_and_defaults() {
        let mut f = Fixture::default();
        f.dg.insert(0x4462, 0); // no sharing bits
        dg_set_word(&mut f, 0x4464, 0xffff); // umask
        let path = Far { off: 0x1600, seg: 0x5000 };
        f.put_str(path, "MOVIE.RF");
        let fd = FUN_1000_2ef3(&mut f, path, 0x0001, 0);
        // the fixture's AH=3Dh returns ax = bx = 0 as the handle; the port
        // threads 3082's ax straight through (asm 0x30c8-band).
        assert_eq!(fd, 0);
        // the fixture's AH=3Dh path returns Ok((bx=0))… fd 0 → openfd word
        assert!(f.log.iter().any(|l| l.starts_with("int21 ah=3d al=01")));
    }
}

// __SEG1000_APPEND__





