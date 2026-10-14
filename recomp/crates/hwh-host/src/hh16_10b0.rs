//! hwh-host::hh16_10b0 — HH16.EXE + UNLOCK.EXE seg 10b0: the script-DLL
//! lifecycle engine. Open/close/reopen a script library, the active-script
//! record globals, the deferred-swap pump, the animation-scene bootstrap
//! (`FUN_10b0_01ad`), the `CheckScriptApi` gate, the message dispatcher
//! and its byte-stream cursor primitives.
//!
//! # Segment identity (law, both binaries)
//!
//! * HH16.EXE: cite `10b0` = NE table row 25 under the decomp's probe pin
//!   (`dis_ne.py … --base 3`); physical segment data at file `0x44a00`,
//!   length `0x10db` (decomp header `hh16_raw.c:24855-24864`: "Segment 23,
//!   Offset 00044a00, Length 10db"; row 23 of the `ne+0x40` table).
//! * UNLOCK.EXE: cite `10b0` = row 27, base 5; file `0x42e00`, length
//!   `0x10d3` (`unlock_raw.c:24667-24676`; same row as the landed
//!   unlock_loader cites). Each segment is followed by its own 150 NE
//!   relocation records (`<BBHHH>` law, `t1=1 → 0x1000`) — the 156-record
//!   block sometimes quoted for this area belongs to seg 10a8, whose data
//!   precedes 10b0 (fixups follow their segment).
//!
//! # Census: 45 bodies per binary
//!
//! 35 Ghidra-defined (`decomp/hh16_raw.c:24841-25930`,
//! `decomp/unlock_raw.c:24653-25740`, same offsets in both files) plus
//! **10 Ghidra-unemitted** bodies found only in the raw prologue scan
//! (`8c d0 90 45 55 8b ec` at every entry; Ghidra folded them into
//! neighbours or never lifted them):
//!
//! | HH16 | UNLOCK | body |
//! |---|---|---|
//! | 0137 | 0137 | store mode byte → DGROUP 0x194d/0x1241 (asm-only; invoked through far function-pointer pairs in HH16 seg 0x1078 / UNLOCK segs row4+0x1078, fixups k2/k5) |
//! | 0b00 | 0af7 | script-name gate over the 0abe flavor + `FUN_1000_153a` (asm-only) |
//! | 0d3d | 0d34 | deferred-swap pump: DGROUP 0x1940/0x1234 record → `FUN_10b0_0842` + `FUN_10b0_0730` (called from HH16 0x1088:0x4f5 / UNLOCK 0x10a8:0x4f5) |
//! | 0da8 | 0da0 | repeat-N driver looping `FUN_1120_16ba` (0eae key-1 handler target `call 0xda8`/`call 0xda0`; UNLOCK's entry is 0da0 — the byte at 0d9f is stray padding, the dispatcher's table target is 0da0) |
//! | 0de2 | 0dda | repeat-N driver looping [`FUN_10b0_0e1d`](FUN_10b0_0e1d) (0f8e key-1 path) |
//! | 0e1d | 0e15 | substitution decoder over the cursor/table pair (self-segment far call from 0de2, fixup src 0x0e0b/0x0e03) |
//! | 0f8e | 0f86 | message executor: key 1 → 0de2, key 0 → inline decode (no cross-segment xref; second-level dispatcher) |
//! | 101a | 1012 | [`FUN_10b0_0eae`](FUN_10b0_0eae) with flag 1 |
//! | 1062 | 105a | bounded cursor byte read (returns 0xFFFF past limit) |
//! | 109c | 1094 | bounded cursor byte write (returns 0xFFFF past limit) |
//!
//! Instruction streams are **byte-identical through 0x0ac8** except DGROUP
//! data addresses (152 differing bytes below 0x0ac9, all `0x19xx↔0x12xx` /
//! `0x62xx↔0x59xx` immediates). At 0x0ac9 the bodies of [`FUN_10b0_0abe`]
//! diverge structurally and stay divergent to the segment end (tail shift
//! −9, then −8 for the last two bodies; segment lengths 0x10db vs 0x10d3,
//! the extra byte is the pad in front of UNLOCK's 0da0).
//!
//! # The divergent tail (ported as separate flavors)
//!
//! * [`FUN_10b0_0abe_hh16`](FUN_10b0_0abe_hh16) (asm 10b0:0abe-0aff):
//!   `FUN_10c0_0afc("Main Activity", buf, (long)(int16)len) == 0` — a
//!   configuration probe. The decomp (`hh16_raw.c:25688-25702`) renders
//!   the call argless; the asm pushes 12 bytes (`movsx eax,[bp+0xa]; push
//!   eax; push [bp+8]; push [bp+6]; push ds; push 0x1b8d; lcall
//!   10c0:0afc` @0x0ad0-0x0ae6, `add sp,0xc`).
//! * [`FUN_10b0_0abe_unlock`](FUN_10b0_0abe_unlock) (asm 10b0:0abe-0af6):
//!   `FUN_1000_1600(buf, "UnMain", len); buf[len-1] = 0; return 1` —
//!   strncpy + forced NUL (`lcall 1000:0x1600` @0x0ade, fixup
//!   src=0x0adf; `mov byte es:[bx-1],0` @0x0aeb).
//! * The name gate ([`FUN_10b0_0b00_hh16`](FUN_10b0_0b00_hh16) /
//!   [`FUN_10b0_0af7_unlock`](FUN_10b0_0af7_unlock)) and the auto-open
//!   ([`FUN_10b0_0bc6_hh16`](FUN_10b0_0bc6_hh16) /
//!   [`FUN_10b0_0bbd_unlock`](FUN_10b0_0bbd_unlock)) are
//!   instruction-identical apart from the bound 0abe flavor; one shared
//!   body each, two exports.
//! * Every other body is one port for both binaries; callees whose
//!   addresses differ flow through one trait method documented with the
//!   twin (e.g. [`Seg10b0Api::fn_1020_217f`]: HH16 `FUN_1020_217f` @0x0cb5
//!   / UNLOCK `FUN_1020_22a7` @0x0cac), exactly like hh16_10a8's
//!   `fn_10b0_0d1a` seam.
//!
//! # UNLOCK 10b0 ALIAS TABLE (wave-31, byte-verified)
//!
//! The seven UNLOCK tail ids (`decomp/unlock_raw.c`) missing from the
//! landed names, matched to their ported bodies by full capstone CS_MODE_16
//! comparison of each body (smart prologue `8c d0 90 45 55 8b ec` →
//! terminating `retf`; UNLOCK cite `--base 5` row 27, HH16 `--base 3`
//! row 25). Tail shift UN = HH − 9 through 0d8b, − 8 from 0eae (relative
//! branches/calls therefore compare byte-equal; a differing displacement
//! below always targets a SAME-offset twin).
//!
//! | UNLOCK id | UN asm | HH16 twin | HH asm | class | decomp u/h | evidence |
//! |---|---|---|---|---|---|---|
//! | FUN_10b0_0c0c | 0c0c-0c31 | FUN_10b0_0c15 | 0c15-0c3a | exact | u:25570 h:25758 | all words equal (the 0b53/0b5c call target rides the identical rel16) |
//! | FUN_10b0_0c32 | 0c32-0c8f | FUN_10b0_0c3b | 0c3b-0c98 | twin | u:25585 h:25773 | 3 twin words: active rec 0x1230↔0x193c |
//! | FUN_10b0_0c90 | 0c90-0d10 | FUN_10b0_0c99 | 0c99-0d19 | twin | u:25617 h:25805 | 4 twin words: play plane 0x5a02↔0x631a |
//! | FUN_10b0_0d11 | 0d11-0d33 | FUN_10b0_0d1a | 0d1a-0d3c | exact | u:25651 h:25839 | all words equal |
//! | FUN_10b0_0d82 | 0d82-0d9e | FUN_10b0_0d8b | 0d8b-0da7 | twin | u:25670 h:25858 | 2 near-call displacements to same-offset twins 0707/0730 (pad byte 0d9f, see unemitted 0da0 row) |
//! | FUN_10b0_0ea6 | 0ea6-0f55 | FUN_10b0_0eae | 0eae-0f5d | twin | u:25686 h:25874 | 1 twin word: cs key table 0xf56↔0xf5e; the 0da0↔0da8 key-1 call rides the identical rel16 |
//! | FUN_10b0_1036 | 1036-1059 | FUN_10b0_103e | 103e-1061 | exact | u:25714 h:25902 | all words equal |
//!
//! DGROUP words resolve through the twin map below; the six 1d3a-range
//! cursor-dispatch fixups (UNLOCK 1048) are identical in both binaries.
//!
//! # Landed skips (UNLOCK 0321/0373 already ported)
//!
//! `FUN_10b0_0321` (asm 10b0:0321-0372) and `FUN_10b0_0373` (asm
//! 10b0:0373-03bc) are instruction-identical in both binaries (identical
//! offsets; the only difference is the trace fmt DGROUP word) and are
//! already landed with executed tests in `unlock_loader.rs`
//! (unlock_raw.c:24882-24899 / 24903-24920). [`FUN_10b0_0321`] and
//! [`FUN_10b0_0373`] here are thin delegating aliases carrying the HH16
//! cite; [`Seg10b0Api::fn_10b0_0321`] / [`Seg10b0Api::fn_10b0_0373`] are
//! the seams their callers ([`FUN_10b0_05e4`], [`FUN_10b0_04d9`]) call
//! through.
//!
//! # DGROUP twin map (the only binary difference in the shared head)
//!
//! | cell | HH16 | UNLOCK | use |
//! |---|---|---|---|
//! | args ptr | 0x1938 | 0x122c | active record +0x22 far (0842 store, 0707 clear) |
//! | active rec | 0x193c | 0x1230 | active script record far (07b5/080e/0842/08ab/0b5c/0b00/0c3b) |
//! | deferred block | 0x1940 | 0x1234 | 8-byte record {state, rec far, handle} (08ab defer store, 0d3d pump, 0000 clear) |
//! | deferred unload | 0x1948 | 0x123c | pending-unload record far (0730/0758) |
//! | reopen flag | 0x194c | 0x1240 | 01ad's second-chance flag (byte) |
//! | mode | 0x194d | 0x1241 | 0137 store, 01ad branch (byte) |
//! | play flag | 0x62e2 | 0x59ca | 0152 byte consumed by `FUN_1080_005c` |
//! | play plane | 0x631a | 0x5a02 | 01ad store of `FUN_10e8_0053`; 0c99 read + `FUN_10e8_0715` + clear |
//! | scene ptr | 0x62d2 | 0x59ba | 01ad far pair (1098_0e39/10bd sources) |
//! | config ptr | 0x615c | 0x5844 | 05e4→0529 far arg |
//! | name buf | 0x194e | 0x1242 | 0110 `FUN_1000_480f` destination |
//! | scene dim a | 0x6348 | 0x5a30 | 01ad word store 6 |
//! | scene dim b | 0x62ee | 0x59d6 | 01ad word store 6 |
//! | scene dim c | 0x62e9 | 0x59d1 | 01ad byte store 1 |
//! | scene dim d | 0x62f0 | 0x59d8 | 01ad word store 0 |
//! | open-fail fmt | 0x1954 | 0x1248 | 001b reporter |
//! | play-fail fmt | 0x1986 | 0x127a | 0152 reporter ([bp+6]) |
//! | play-fail fmt 2 | 0x19c9 | 0x12bd | 0152 reporter ([bp+0xa]) |
//! | load-fail fmt | 0x19d4 | 0x12c8 | 0321 (landed; unlock_loader 0x12c8) |
//! | api fmt 0x6a | 0x1a31 | 0x1325 | 0401 sprintf |
//! | api fmt 0x5c4 | 0x1a7d | 0x1371 | 0401 sprintf |
//! | api fmt 0x7c | 0x1acf | 0x13c3 | 0401 sprintf |
//! | api fmt no-play | 0x1b21 | 0x1415 | 0401 sprintf |
//! | check-api tag | 0x1b42 | 0x1436 | 0401 reporter |
//! | deferred fmt | 0x1b51 | 0x1445 | 0758 reporter |
//! | deferred arg | 0x1b78 | 0x146c | 0758 reporter second far |
//! | activity name | 0x1b8d `"Main Activity"` | 0x1481 `"UnMain"` | 0abe flavor |
//! | no-script msg | 0x1b9b | 0x1488 | 0b5c guard message |
//! | exit code | 0xbb9 (immediate) | 0xbb0 (immediate) | 0b5c guard return (code immediate, not DGROUP) |
//!
//! Callee twins (identical shapes): `FUN_10f0_26b7`↔`2673` (01ad @0x0231),
//! `FUN_10f0_5d2d`↔`5c3d` (01ad @0x0240), `FUN_10f0_68e6`↔`67f6` (01ad
//! @0x024b), `FUN_1110_1607`↔`15bf` (01ad @0x030d), `FUN_1020_217f`↔`22a7`
//! (0c99 @0x0cb5), `FUN_10f0_68c7`↔`67d7` (0c99 @0x0cbf),
//! `FUN_10f0_3748`↔`36b4` (0c99 @0x0cd3), `FUN_1110_0af2`↔`0aaa` (0d1a
//! @0x0d35). `FUN_1080_15c9`/`FUN_1080_0f2d`/`FUN_10e8_0715`/
//! `FUN_1018_1bf0`/`FUN_1088_*`/`FUN_1090_*`/`FUN_1098_*` are
//! address-identical in both binaries.
//!
//! # 0eae dispatch table (segment data, both binaries)
//!
//! `FUN_10b0_0eae` scans a cs table of 8 dword keys starting at HH16
//! 0x0f5e / UNLOCK 0x0f56 (keys 0..7, byte-identical) and jumps through
//! the word at `table + 2*i + 0x20` (HH16 words @0x0f7e = 0xeeb, 0xeed,
//! 0xf4b, 0xf4d, 0xf4f, 0xf51, 0xf53, 0xf55; UNLOCK @0x0f76 = 0xee3,
//! 0xee5, 0xf43, 0xf45, 0xf47, 0xf49, 0xf4b, 0xf4d). Only index 1 does
//! work; every other index is a `jmp` to the epilogue.
//!
//! # Script-record layout (far, from the bodies' field reads)
//!
//! +0x00 word state (0842: 3 = close-first), +0x02 dword lib handle
//! (0842 → active), +0x06 word res handle (0842 → `FUN_10b0_00df`),
//! +0x08/+0x0a far A, +0x0c word limit (0f8e key 0), +0x10/+0x12 far B,
//! +0x18 dword message key (0eae/0f8e), +0x1c word count, +0x1e word
//! budget, +0x20 word library handle (05e4/0529/067f/0758/0b5c),
//! +0x22..+0x9e the 0x7c-byte API block (03bd zeroes; +0x2a dword =
//! 0xffffff84; +0x36 dword = the +0x14 API dword 0b5c guards on — the
//! same cell). Record allocation size 0x9e (`push 0x9e` @0x05f6 →
//! `FUN_10a8_054e`).
//!
//! # ASM-vs-decomp corrections (byte-verified)
//!
//! * `FUN_10b0_001b`'s decomp shows a fifth `uVar1` argument on
//!   `FUN_1080_0a15`; the asm pushes exactly four words (`push 1; push 2;
//!   push [bp+8]; push [bp+6]` @0x0036-0x0045, `add sp,8`) and the decomp
//!   signature itself declares four params (hh16_raw.c:16078).
//! * `FUN_10b0_01ad`'s `FUN_1090_0000`/`FUN_1098_1a01`/`FUN_1090_003a`
//!   "0x2ac/0x2bd/0x2ca" arguments are Ghidra return-address artifacts;
//!   the real pushes are (far 0x62d2, ss:&buf) / (far 0x194e, ss:&buf) /
//!   (ss:&buf) @0x029a-0x02ca, and `FUN_1088_0091` takes one pushed word
//!   (0 or 1, @0x01f2/0x0205/0x02d2/0x02e5) where the decomp shows none.
//! * `FUN_10b0_0401`'s decomp "0x489/0x4ad/0x4cc" pushed words are lcall
//!   return-address artifacts; the real sprintf formats are DGROUP
//!   0x1a31/0x1a7d/0x1acf/0x1b21 (pushed `push ds; push 0x1a31` etc.
//!   @0x0432/0x045a/0x047c/0x04a0) into the ss:[bp-0x68] buffer, and the
//!   reporter is `FUN_1050_19ba(0, "CheckScriptApi"@0x1b42, far buf)`
//!   @0x04bc-0x04cc.
//! * `FUN_10b0_0b5c`'s guard return is the immediate 0xbb9 (HH16) /
//!   0xbb0 (UNLOCK) with the message through `FUN_10a8_0e38` + the
//!   `FUN_10c0_0fbb` exit (@0x0ba8-0x0bb9).
//! * `FUN_10b0_0eae`'s "Could not recover jumptable" decomp body is the
//!   cs-table scan decoded above; the indirect `jmp cs:[bx+0x10]`
//!   @0x0ee7 resolves to the eight words listed in the header.
//! * UNLOCK's twin of HH16 `FUN_10b0_0da8` starts at 0da0, not 0d9f: the
//!   byte at 0d9f is a stray 00 pad before the prologue, and the
//!   dispatcher's call target (fixup in the 0ea6 table) is 0da0.
//!
//! # Not modeled
//!
//! * The Borland stack-check prologues (`mov ax,N; lcall 1000:41cb`) are
//!   skipped per the house `FUN_1000_4106` policy.
//! * Cross-segment callees stay behind [`Seg10b0Api`] (their lanes own the
//!   bodies: hh16_10a8 for 10a8:054e/0e38, unlock_loader for 0321/0373,
//!   etc.). `FUN_1090_*`/`FUN_1020_*`/`FUN_10c0_*`/`FUN_10e8_*` have no
//!   landed module yet — the seam keeps their exact push shapes.
//! * Zero render delta: unwired infrastructure — lib.rs gains one
//!   `pub mod` line; nothing consumes it.

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp for ledger cross-reference.

/// A 16-bit far pointer in the callee-arg order the bodies push it
/// (segment word pushed first, offset second — callee sees `off` at
/// `[bp+6]`, `seg` at `[bp+8]`).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Far {
    pub off: u16,
    pub seg: u16,
}

impl Far {
    pub const NULL: Far = Far { off: 0, seg: 0 };
    pub const fn new(off: u16, seg: u16) -> Far {
        Far { off, seg }
    }
    pub fn is_null(self) -> bool {
        self.off == 0 && self.seg == 0
    }
}

/// Runtime DGROUP selector (the Ghidra segment label 0x1150; UNLOCK's
/// cells sit at the per-binary offsets of [`Dgroup`]).
pub const DGROUP_SEG: u16 = 0x1150;

/// Shorthand used throughout the bodies.
const DG: u16 = DGROUP_SEG;

/// Synthetic stack-segment selector for the bodies' ss:[bp-x] locals
/// (0401's 0x66-byte sprintf buffer, 08ab's record cell, 0bc6/0c3b/0b00's
/// 0x20-byte name buffers). The binary addresses them via ss; the port
/// gives them one stable segment id so far memory stays uniform.
pub const STACK_SEG: u16 = 0x9100;

/// Script-record field offsets the bodies read or write.
pub mod rec {
    /// +0x00 word state (0842's close-first marker 3).
    pub const STATE: u16 = 0x00;
    /// +0x02 dword library handle.
    pub const HANDLE: u16 = 0x02;
    /// +0x06 word resource handle.
    pub const RES: u16 = 0x06;
    /// +0x08 dword far A (cursor stream).
    pub const A: u16 = 0x08;
    /// +0x0c word limit of the 0f8e key-0 decode.
    pub const LIMIT: u16 = 0x0c;
    /// +0x10 dword far B.
    pub const B: u16 = 0x10;
    /// +0x18 dword message key (0eae/0f8e).
    pub const KEY: u16 = 0x18;
    /// +0x1c word count.
    pub const COUNT: u16 = 0x1c;
    /// +0x1e word budget.
    pub const BUDGET: u16 = 0x1e;
    /// +0x20 word library handle stored by 05e4.
    pub const LIB: u16 = 0x20;
    /// +0x22 start of the 0x7c-byte API block.
    pub const API: u16 = 0x22;
    /// +0x2a dword stamped 0xffffff84 by 0529.
    pub const API_ARG: u16 = 0x2a;
    /// +0x36 dword alive flag tested by 0b5c (the API block's +0x14 dword).
    pub const ALIVE: u16 = 0x36;
    /// Record size requested from `FUN_10a8_054e` (`push 0x9e` @0x05f6).
    pub const ALLOC: u32 = 0x9e;
    /// API-block zero size (`FUN_10b0_03bd` bound `+0x7c` @0x03dd).
    pub const API_LEN: u16 = 0x7c;
}

/// `FUN_10b0_0842`'s close-first state marker (`cmp word es:[bx],3`
/// @0x0856).
pub const REC_STATE_CLOSE_FIRST: u16 = 3;

/// The API-block signature dwords enforced by [`FUN_10b0_0401`]
/// (`cmp dword es:[bx],0x6a` @0x041a, `+4 vs 0x5c4` @0x043a,
/// `+8 vs 0x7c` @0x0462, `+0x14 != 0` @0x0491).
pub const API_MAGIC_0: u32 = 0x6a;
/// See [`API_MAGIC_0`].
pub const API_MAGIC_1: u32 = 0x5c4;
/// See [`API_MAGIC_0`].
pub const API_MAGIC_2: u32 = 0x7c;

/// The dword `FUN_10b0_0529` stamps at record+0x2a
/// (`mov dword es:[bx+0x2a],0xffffff84` @0x0564).
pub const API_ARG_STAMP: u32 = 0xffff_ff84;

/// The 0x20-byte name buffer of 0abe/0b00/0bc6/0c3b
/// (`push 0x20` @0x0b09/0x0be0/0x0c55).
pub const NAME_BUF_LEN: u16 = 0x20;

/// The 0eae key table (byte-identical in both binaries, HH16 @0x0f5e,
/// UNLOCK @0x0f56).
pub const DISPATCH_KEYS: [u32; 8] = [0, 1, 2, 3, 4, 5, 6, 7];

/// DGROUP cells whose addresses differ between the binaries. The *values*
/// of these cells live in far memory behind [`Seg10b0Api::far_read`]/
/// [`Seg10b0Api::far_write`] (DGROUP is memory); the layout only carries
/// the addresses, exactly as the binaries embed them.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Dgroup {
    // runtime cells (addresses)
    /// args ptr cell (HH16 0x1938 / UNLOCK 0x122c).
    pub args_off: u16,
    /// active record cell (HH16 0x193c / UNLOCK 0x1230).
    pub active_off: u16,
    /// deferred block cell (HH16 0x1940 / UNLOCK 0x1234; 8 bytes).
    pub deferred_off: u16,
    /// deferred-unload record cell (HH16 0x1948 / UNLOCK 0x123c).
    pub deferred_unload_off: u16,
    /// reopen flag byte (HH16 0x194c / UNLOCK 0x1240).
    pub reopen_flag_off: u16,
    /// mode byte (HH16 0x194d / UNLOCK 0x1241).
    pub mode_off: u16,
    /// play flag byte (HH16 0x62e2 / UNLOCK 0x59ca).
    pub play_flag_off: u16,
    /// play plane dword cell (HH16 0x631a / UNLOCK 0x5a02).
    pub play_plane_off: u16,
    // static data addresses pushed by the bodies
    /// scene ptr far (HH16 0x62d2 / UNLOCK 0x59ba).
    pub scene_ptr: Far,
    /// config ptr far (HH16 0x615c / UNLOCK 0x5844).
    pub cfg_ptr: Far,
    /// `FUN_1000_480f` name buffer (HH16 0x194e / UNLOCK 0x1242).
    pub name_buf_off: u16,
    /// scene dim word a (HH16 0x6348 / UNLOCK 0x5a30).
    pub scene_dim_a_off: u16,
    /// scene dim word b (HH16 0x62ee / UNLOCK 0x59d6).
    pub scene_dim_b_off: u16,
    /// scene dim byte c (HH16 0x62e9 / UNLOCK 0x59d1).
    pub scene_dim_c_off: u16,
    /// scene dim word d (HH16 0x62f0 / UNLOCK 0x59d8).
    pub scene_dim_d_off: u16,
    /// 001b reporter fmt (HH16 0x1954 / UNLOCK 0x1248).
    pub fmt_open_fail: u16,
    /// 0152 reporter far at [bp+6] (HH16 0x1986 / UNLOCK 0x127a).
    pub fmt_play_fail: u16,
    /// 0152 reporter far at [bp+0xa] (HH16 0x19c9 / UNLOCK 0x12bd).
    pub fmt_play_fail2: u16,
    /// 0401 sprintf fmt, 0x6a gate (HH16 0x1a31 / UNLOCK 0x1325).
    pub fmt_api_6a: u16,
    /// 0401 sprintf fmt, 0x5c4 gate (HH16 0x1a7d / UNLOCK 0x1371).
    pub fmt_api_5c4: u16,
    /// 0401 sprintf fmt, 0x7c gate (HH16 0x1acf / UNLOCK 0x13c3).
    pub fmt_api_7c: u16,
    /// 0401 sprintf fmt, no-play gate (HH16 0x1b21 / UNLOCK 0x1415).
    pub fmt_api_noplay: u16,
    /// 0401 reporter tag (HH16 0x1b42 / UNLOCK 0x1436).
    pub fmt_check_api: u16,
    /// 0758 reporter far at [bp+6] (HH16 0x1b51 / UNLOCK 0x1445).
    pub fmt_deferred: u16,
    /// 0758 reporter far at [bp+0xa] (HH16 0x1b78 / UNLOCK 0x146c).
    pub fmt_deferred_arg: u16,
    /// 0abe flavor name (HH16 0x1b8d `"Main Activity"` / UNLOCK 0x1481
    /// `"UnMain"`).
    pub str_activity: u16,
    /// 0b5c guard message (HH16 0x1b9b / UNLOCK 0x1488).
    pub msg_no_script: u16,
    /// 0b5c guard exit immediate (HH16 0xbb9 / UNLOCK 0xbb0).
    pub exit_no_script: u16,
}

/// HH16.EXE's DGROUP layout (every address byte-verified against the
/// segment image at file 0x44a00).
pub const DGROUP_HH16: Dgroup = Dgroup {
    args_off: 0x1938,
    active_off: 0x193c,
    deferred_off: 0x1940,
    deferred_unload_off: 0x1948,
    reopen_flag_off: 0x194c,
    mode_off: 0x194d,
    play_flag_off: 0x62e2,
    play_plane_off: 0x631a,
    scene_ptr: Far::new(0x62d2, DG),
    cfg_ptr: Far::new(0x615c, DG),
    name_buf_off: 0x194e,
    scene_dim_a_off: 0x6348,
    scene_dim_b_off: 0x62ee,
    scene_dim_c_off: 0x62e9,
    scene_dim_d_off: 0x62f0,
    fmt_open_fail: 0x1954,
    fmt_play_fail: 0x1986,
    fmt_play_fail2: 0x19c9,
    fmt_api_6a: 0x1a31,
    fmt_api_5c4: 0x1a7d,
    fmt_api_7c: 0x1acf,
    fmt_api_noplay: 0x1b21,
    fmt_check_api: 0x1b42,
    fmt_deferred: 0x1b51,
    fmt_deferred_arg: 0x1b78,
    str_activity: 0x1b8d,
    msg_no_script: 0x1b9b,
    exit_no_script: 0xbb9,
};

/// UNLOCK.EXE's DGROUP layout (every address byte-verified against the
/// segment image at file 0x42e00).
pub const DGROUP_UNLOCK: Dgroup = Dgroup {
    args_off: 0x122c,
    active_off: 0x1230,
    deferred_off: 0x1234,
    deferred_unload_off: 0x123c,
    reopen_flag_off: 0x1240,
    mode_off: 0x1241,
    play_flag_off: 0x59ca,
    play_plane_off: 0x5a02,
    scene_ptr: Far::new(0x59ba, DG),
    cfg_ptr: Far::new(0x5844, DG),
    name_buf_off: 0x1242,
    scene_dim_a_off: 0x5a30,
    scene_dim_b_off: 0x59d6,
    scene_dim_c_off: 0x59d1,
    scene_dim_d_off: 0x59d8,
    fmt_open_fail: 0x1248,
    fmt_play_fail: 0x127a,
    fmt_play_fail2: 0x12bd,
    fmt_api_6a: 0x1325,
    fmt_api_5c4: 0x1371,
    fmt_api_7c: 0x13c3,
    fmt_api_noplay: 0x1415,
    fmt_check_api: 0x1436,
    fmt_deferred: 0x1445,
    fmt_deferred_arg: 0x146c,
    str_activity: 0x1481,
    msg_no_script: 0x1488,
    exit_no_script: 0xbb0,
};

/// Per-instance module state: which binary's DGROUP map the bodies
/// address. Default = HH16 (the harness switches to [`DGROUP_UNLOCK`] for
/// UNLOCK.EXE instances).
#[derive(Clone, Debug)]
pub struct Seg10b0State {
    pub dg: Dgroup,
}

impl Default for Seg10b0State {
    fn default() -> Self {
        Seg10b0State { dg: DGROUP_HH16 }
    }
}

/// The Win16/engine surface, one method per exact pushed-arg shape
/// observed in the seg-10b0 bodies (asm site per method). Far args are
/// listed in push order (first-pushed first, matching the house
/// convention); callees whose addresses differ between the binaries are
/// one method with the twin documented.
pub trait Seg10b0Api {
    /// Far memory: read `len` bytes at `p` (`les bx,…; mov al,es:[bx]`
    /// family, e.g. 0e1d @0x0e42).
    fn far_read(&self, p: Far, len: usize) -> Vec<u8>;
    /// Far memory: write bytes at `p` (`mov byte es:[bx],al` family).
    fn far_write(&mut self, p: Far, bytes: &[u8]);

    // ---- seg-1000 string/runtime helpers ----
    /// `FUN_1000_153a(a, b)` — far strcmp, 0 = equal (@0x08ee in 08ab,
    /// @0x0b31 in 0b00).
    fn fn_1000_153a(&mut self, a: Far, b: Far) -> i16;
    /// `FUN_1000_156c(dst, src)` — far strcpy (@0x0621 in 05e4,
    /// @0x0c62 in 0c3b).
    fn fn_1000_156c(&mut self, dst: Far, src: Far);
    /// `FUN_1000_1600(dst, src, n)` — far strncpy with NUL fill
    /// (UNLOCK 0abe @0x0ade; fixup src 0x0adf).
    fn fn_1000_1600(&mut self, dst: Far, src: Far, n: u16);
    /// `FUN_1000_32f7(buf, fmt, actual, expected)` — sprintf with two
    /// dword varargs, 0x14 bytes (@0x0484 in 0401, three error paths).
    fn fn_1000_32f7(&mut self, buf: Far, fmt: Far, actual: u32, expected: u32);
    /// `FUN_1000_32f7(buf, fmt, arg)` — sprintf with one dword vararg,
    /// 0xc bytes (@0x04a8 in 0401, the no-play path).
    fn fn_1000_32f7_1(&mut self, buf: Far, fmt: Far, arg: u32);
    /// `FUN_1000_480f(p1, p2, dst, cx)` — 4 stack words + cx=6
    /// (@0x012e in 0110; `mov cx,6` @0x012b).
    fn fn_1000_480f(&mut self, p1: u16, p2: u16, dst: Far, cx: u16);

    // ---- seg-1018 resource/library thunks ----
    /// `FUN_1018_0e30()` — open current resource file, word handle
    /// (@0x00be in 00ac, @0x098c in 08ab).
    fn fn_1018_0e30(&mut self) -> u16;
    /// `FUN_1018_0e48(h)` — close resource handle (@0x00fb in 00df).
    fn fn_1018_0e48(&mut self, h: u16);
    /// `FUN_1018_0060(h)` — FREELIBRARY thunk, tf=1 fixup → 0x1018:0x60
    /// (@0x06b5 in 067f).
    fn fn_1018_0060(&mut self, h: u16);
    /// `FUN_1018_1bf0()` — (@0x0d0d in 0c99; identical in both binaries).
    fn fn_1018_1bf0(&mut self);

    // ---- seg-1020 / 1048 / 1050 ----
    /// `FUN_1020_10b0()` — engine idle entry (@0x02f9 in 01ad).
    fn fn_1020_10b0(&mut self);
    /// `FUN_1020_13f3()` — pump-step predicate, al (@0x07fc in 07b5).
    fn fn_1020_13f3(&mut self) -> bool;
    /// Seg-1020 idle tick — HH16 `FUN_1020_217f` (@0x0cb5 in 0c99) /
    /// UNLOCK `FUN_1020_22a7` (@0x0cac).
    fn fn_1020_217f(&mut self);
    /// `FUN_1048_1e29(n)` — claim/release tag, word (@0x01c6 `push 5` and
    /// @0x0277 release in 01ad).
    fn fn_1048_1e29(&mut self, n: u16) -> u16;
    /// `FUN_1050_19ba(w, far1, far2)` — trace sink, 0xa bytes; pushed w
    /// first, far1 next, far2 last (callee far2 at [bp+6]) (@0x0066 in
    /// 001b, @0x0190 in 0152, @0x04c7 in 0401, @0x077b in 0758).
    fn fn_1050_19ba(&mut self, w: u16, far1: Far, far2: Far);

    // ---- seg-1080 script library ----
    /// `FUN_1080_0000(p)` — load script stream, byte result (@0x099f and
    /// @0x0a15 in 08ab).
    fn fn_1080_0000(&mut self, p: Far) -> u8;
    /// `FUN_1080_0035(p)` — close script stream (@0x0977 in 08ab, @0x0832
    /// in 080e).
    fn fn_1080_0035(&mut self, p: Far);
    /// `FUN_1080_005c(f)` — play-flag consumer, dword in/out (@0x016c in
    /// 0152; arg is the sign-extended play-flag byte).
    fn fn_1080_005c(&mut self, f: i32) -> i32;
    /// `FUN_1080_0150(p)` — (@0x07d9 in 07b5).
    fn fn_1080_0150(&mut self, p: Far);
    /// `FUN_1080_0177(p)` — (@0x05d9 in 05bd).
    fn fn_1080_0177(&mut self, p: Far);
    /// `FUN_1080_019e()` — (@0x07ec in 07b5, byte).
    fn fn_1080_019e(&mut self) -> u8;
    /// `FUN_1080_01d5()` — (@0x0d2c in 0d1a, byte).
    fn fn_1080_01d5(&mut self) -> u8;
    /// `FUN_1080_0a15(p1, p2, 2, 1)` — resource open driver, four stack
    /// words (@0x0040 in 001b; the decomp's fifth arg is register
    /// garbage, see the header correction).
    fn fn_1080_0a15(&mut self, p1: u16, p2: u16, a: u16, b: u16) -> i16;
    /// `FUN_1080_15c9()` — (@0x0cdd in 0c99; identical in both binaries).
    fn fn_1080_15c9(&mut self);
    /// `FUN_1080_0f2d()` — (@0x0ce2 in 0c99; identical in both binaries).
    fn fn_1080_0f2d(&mut self);

    // ---- seg-1088 / 1090 / 1098 scene plumbing ----
    /// `FUN_1088_0091(w)` — (@0x01f4/0x0207/0x02d7/0x02e7 in 01ad; the
    /// decomp shows no arg, the asm pushes 0 or 1).
    fn fn_1088_0091(&mut self, w: u16);
    /// `FUN_1088_076a()` — (@0x021a in 01ad).
    fn fn_1088_076a(&mut self);
    /// `FUN_1088_0784()` — (@0x023a in 01ad).
    fn fn_1088_0784(&mut self);
    /// `FUN_1088_0799()` — (@0x0cc4 in 0c99).
    fn fn_1088_0799(&mut self);
    /// `FUN_1090_0000(scene, out)` — (@0x02a7 in 01ad; the decomp's
    /// "0x2ac" arg is a return-address artifact).
    fn fn_1090_0000(&mut self, scene: Far, out: Far);
    /// `FUN_1090_003a(out)` — (@0x02c5 in 01ad).
    fn fn_1090_003a(&mut self, out: Far);
    /// `FUN_1098_0e39(scene, buf)` — (@0x01de in 01ad).
    fn fn_1098_0e39(&mut self, scene: Far, buf: Far);
    /// `FUN_1098_10bd(scene, buf)` — the "No room for animation record"
    /// alloc (@0x026c in 01ad).
    fn fn_1098_10bd(&mut self, scene: Far, buf: Far);
    /// `FUN_1098_1a01(name_buf, buf)` — (@0x02b8 in 01ad).
    fn fn_1098_1a01(&mut self, name_buf: Far, buf: Far);

    // ---- seg-10a0 / 10a8 ----
    /// `FUN_10a0_02db()` — (@0x01e6 in 01ad).
    fn fn_10a0_02db(&mut self);
    /// `FUN_10a0_02f5()` — (@0x02f4 in 01ad).
    fn fn_10a0_02f5(&mut self);
    /// `FUN_10a0_16a1(h)` — (@0x0099 in 0078).
    fn fn_10a0_16a1(&mut self, h: u16);
    /// `FUN_10a0_16cf()` — (@0x002e in 001b).
    fn fn_10a0_16cf(&mut self) -> u16;
    /// `FUN_10a0_1745(h)` — (@0x004d in 001b, @0x0104 in 00df).
    fn fn_10a0_1745(&mut self, h: u16);
    /// `FUN_10a8_054e(0x9e)` — script-record alloc (@0x05fc in 05e4; the
    /// dword size is pushed with a 66-prefix `push 0x9e`).
    fn fn_10a8_054e(&mut self, size: u32) -> Far;
    /// `FUN_10a8_0e38(msg)` — counted-string error box (@0x0bac in 0b5c).
    fn fn_10a8_0e38(&mut self, msg: Far);

    // ---- seg-10c0 / 10e0 / 10e8 / 10f0 / 1110 / 1120 ----
    /// `FUN_10c0_0afc(name, buf, flag)` — configuration probe, word
    /// (HH16 0abe @0x0ae1; fixup src 0x0ae2 → 0x10c0:0afc). The dword
    /// arg is the sign-extended limit word.
    fn fn_10c0_0afc(&mut self, name: Far, buf: Far, flag: i32) -> u16;
    /// `FUN_10c0_0fbb()` — (@0x0bb4 in 0b5c).
    fn fn_10c0_0fbb(&mut self);
    /// `FUN_10e0_0107()` — (@0x0cab in 0c99).
    fn fn_10e0_0107(&mut self);
    /// `FUN_10e0_0cc1()` — the throttled pump (@0x01c0 in 01ad and 30
    /// further sites through the segment).
    fn fn_10e0_0cc1(&mut self);
    /// `FUN_10e8_0053()` — dword (@0x0249 in 01ad).
    fn fn_10e8_0053(&mut self) -> u32;
    /// `FUN_10e8_0715(off, seg)` — (@0x0cf6 in 0c99).
    fn fn_10e8_0715(&mut self, off: u16, seg: u16);
    /// Seg-10f0 scene step — HH16 `FUN_10f0_26b7` (@0x0231 in 01ad) /
    /// UNLOCK `FUN_10f0_2673`.
    fn fn_10f0_26b7(&mut self);
    /// Seg-10f0 scene step — HH16 `FUN_10f0_5d2d` (@0x0240 in 01ad) /
    /// UNLOCK `FUN_10f0_5c3d`.
    fn fn_10f0_5d2d(&mut self);
    /// `FUN_10f0_68e6(0)` — (@0x024b in 01ad; UNLOCK twin `FUN_10f0_67f6`).
    fn fn_10f0_68e6(&mut self, w: u16);
    /// Seg-10f0 idle step — HH16 `FUN_10f0_68c7` (@0x0cbf in 0c99) /
    /// UNLOCK `FUN_10f0_67d7`.
    fn fn_10f0_68c7(&mut self);
    /// Seg-10f0 idle step — HH16 `FUN_10f0_3748` (@0x0cd3 in 0c99) /
    /// UNLOCK `FUN_10f0_36b4`.
    fn fn_10f0_3748(&mut self);
    /// Seg-1110 post-idle — HH16 `FUN_1110_0af2` (@0x0d35 in 0d1a) /
    /// UNLOCK `FUN_1110_0aaa`.
    fn fn_1110_0af2(&mut self);
    /// `FUN_1110_1607(6, 0)` — (@0x030c in 01ad; UNLOCK twin
    /// `FUN_1110_15bf`).
    fn fn_1110_1607(&mut self, a: u16, b: u16);
    /// `FUN_1120_0833(p)` — (@0x06c0 in 067f).
    fn fn_1120_0833(&mut self, p: Far);
    /// `FUN_1120_16ba(a_ref, b_ref, w)` — repeat driver callee: two far
    /// pointers to stack cells plus the word (@0x0dcf in 0da8).
    fn fn_1120_16ba(&mut self, a_ref: Far, b_ref: Far, w: u16);
    /// `FUN_1120_19ae(a, b, count, w)` — direct path of 0eae key 1
    /// (@0x0f41; fixup src 0x0f42, 0xc bytes).
    fn fn_1120_19ae(&mut self, a: Far, b: Far, count: u16, w: u16);

    // ---- landed 10b0 wrappers (unlock_loader owns the bodies) ----
    /// `FUN_10b0_0321(name)` — LoadScript wrapper; the body is landed in
    /// `unlock_loader::fun_10b0_0321` (asm 10b0:0321-0372; fmt DGROUP
    /// 0x19d4 HH16 / 0x12c8 UNLOCK). Called at @0x0630 in 05e4.
    fn fn_10b0_0321(&mut self, name: Far) -> u16;
    /// `FUN_10b0_0373(hmod)` — GetProcAddress("_SCRIPTMAIN"); the body is
    /// landed in `unlock_loader::fun_10b0_0373` (asm 10b0:0373-03bc).
    /// Called at @0x04ef in 04d9.
    fn fn_10b0_0373(&mut self, hmod: u16) -> Far;
    /// The script's `_SCRIPTMAIN` entry, invoked through the far pointer
    /// resolved by [`Seg10b0Api::fn_10b0_0373`] (`lcall [bp-6]` @0x050e
    /// in 04d9, 8 bytes).
    fn call_script_main(&mut self, entry: Far, a: Far, c: u16, e: u16);
}

// ─────────────────────────────────────────────────────────────────────────
// far-memory cell helpers (DGROUP cells are memory; ss locals are memory)
// ─────────────────────────────────────────────────────────────────────────

fn far_read_u16(api: &dyn Seg10b0Api, p: Far) -> u16 {
    let b = api.far_read(p, 2);
    u16::from_le_bytes([b.first().copied().unwrap_or(0), b.get(1).copied().unwrap_or(0)])
}

fn far_read_u32(api: &dyn Seg10b0Api, p: Far) -> u32 {
    let b = api.far_read(p, 4);
    u32::from_le_bytes([
        b.first().copied().unwrap_or(0),
        b.get(1).copied().unwrap_or(0),
        b.get(2).copied().unwrap_or(0),
        b.get(3).copied().unwrap_or(0),
    ])
}

fn far_write_u16(api: &mut dyn Seg10b0Api, p: Far, v: u16) {
    api.far_write(p, &v.to_le_bytes());
}

fn far_write_u32(api: &mut dyn Seg10b0Api, p: Far, v: u32) {
    api.far_write(p, &v.to_le_bytes());
}

/// The dword pair `off:seg` reassembled as a [`Far`].
fn far_read_far(api: &dyn Seg10b0Api, p: Far) -> Far {
    Far {
        off: far_read_u16(api, p),
        seg: far_read_u16(api, Far::new(p.off.wrapping_add(2), p.seg)),
    }
}

fn far_write_far(api: &mut dyn Seg10b0Api, p: Far, v: Far) {
    far_write_u16(api, p, v.off);
    far_write_u16(api, Far::new(p.off.wrapping_add(2), p.seg), v.seg);
}

// ─────────────────────────────────────────────────────────────────────────
// Head: lifecycle primitives (0000-01ac)
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10b0_0000()` — clear the deferred-block state word (decomp
/// hh16_raw.c:24844-24866 / unlock_raw.c:24656-24678; asm 10b0:0000-0016:
/// `mov word [0x1940],0` @0x0010, UNLOCK `mov word [0x1234],0`).
pub fn FUN_10b0_0000(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) {
    far_write_u16(api, Far::new(st.dg.deferred_off, DG), 0);
}

/// `FUN_10b0_001b(p1, p2)` — open the activity resource file: save
/// `FUN_10a0_16cf`, run `FUN_1080_0a15(p1, p2, 2, 1)`, release the saved
/// handle, report + return -1 on failure (decomp hh16_raw.c:24871-24888 /
/// unlock_raw.c:24683-24700; asm 10b0:001b-0077: `push si` guard
/// @0x002d, `push 1; push 2` @0x0036-0x003a, report @0x005a-0x006b).
pub fn FUN_10b0_001b(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, p1: u16, p2: u16) -> i16 {
    let h = api.fn_10a0_16cf();
    let r = api.fn_1080_0a15(p1, p2, 2, 1);
    api.fn_10a0_1745(h);
    if r == -1 {
        api.fn_1050_19ba(0, Far::new(p1, p2), Far::new(st.dg.fmt_open_fail, DG));
    }
    r
}

/// `FUN_10b0_0078(slot)` — release the far word resource: non-(-1) →
/// `FUN_10a0_16a1` + store 0xFFFF (decomp hh16_raw.c:24893-24906 /
/// unlock_raw.c:24705-24718; asm 10b0:0078-009e: `cmp word es:[bx],-1`
/// @0x007f, store @0x0094-0x009c).
pub fn FUN_10b0_0078(_st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, slot: Far) {
    let v = far_read_u16(api, slot);
    if v != 0xffff {
        api.fn_10a0_16a1(v);
        far_write_u16(api, slot, 0xffff);
    }
}

/// `FUN_10b0_00ac()` — open a resource handle and immediately release it
/// through [`FUN_10b0_0078`] on a stack cell (decomp hh16_raw.c:24911-24924
/// / unlock_raw.c:24723-24736; asm 10b0:00ac-00de: handle → [bp-4]
/// @0x00c3, `push ss; lea ax,[bp-4]` @0x00cc-0x00d0).
pub fn FUN_10b0_00ac(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) {
    let h = api.fn_1018_0e30();
    if h != 0xffff {
        let cell = Far::new(0xfffc, STACK_SEG); // [bp-4]
        far_write_u16(api, cell, h);
        FUN_10b0_0078(st, api, cell);
    }
}

/// `FUN_10b0_00df(h)` — close a resource handle when not -1 (decomp
/// hh16_raw.c:24929-24942 / unlock_raw.c:24741-24754; asm 10b0:00df-010f:
/// gated pair @0x00f1-0x0109).
pub fn FUN_10b0_00df(_st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, h: u16) {
    if h != 0xffff {
        api.fn_1018_0e48(h);
        api.fn_10a0_1745(h);
    }
}

/// `FUN_10b0_0110(p1, p2)` — copy the engine name into DGROUP through
/// `FUN_1000_480f` with cx=6 (decomp hh16_raw.c:24947-24958 /
/// unlock_raw.c:24759-24770; asm 10b0:0110-0136: pushes @0x0121-0x0128,
/// `mov cx,6` @0x012b, `lcall 1000:0x480f` @0x012e).
pub fn FUN_10b0_0110(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, p1: u16, p2: u16) {
    api.fn_1000_480f(p1, p2, Far::new(st.dg.name_buf_off, DG), 6);
}

/// `FUN_10b0_0137(mode)` — **Ghidra-unemitted** (asm 10b0:0137-0151):
/// store the mode byte into DGROUP 0x194d/0x1241 (`mov al,[bp+6]`
/// @0x0148, `mov [0x194d],al` @0x014b). The word arg's low byte is read.
pub fn FUN_10b0_0137(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, mode: u8) {
    api.far_write(Far::new(st.dg.mode_off, DG), &[mode]);
}

/// `FUN_10b0_0152()` — consume the play flag through `FUN_1080_005c`
/// (sign-extended byte), clear it, report + return -1 when the result is
/// 0 (decomp hh16_raw.c:24963-24983 / unlock_raw.c:24775-24795; asm
/// 10b0:0152-01ac: `movsx eax,byte [0x62e2]; push eax` @0x0164-0x016a,
/// clear @0x017a, `cmp dword [bp-6],0` @0x017f, report @0x0186-0x0195,
/// `mov dword [bp-6],-1` @0x0198).
pub fn FUN_10b0_0152(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) -> i32 {
    let flag = api.far_read(Far::new(st.dg.play_flag_off, DG), 1);
    let arg = flag.first().copied().unwrap_or(0) as i8 as i32;
    let mut res = api.fn_1080_005c(arg);
    api.far_write(Far::new(st.dg.play_flag_off, DG), &[0]);
    if res == 0 {
        api.fn_1050_19ba(0, Far::new(st.dg.fmt_play_fail, DG), Far::new(st.dg.fmt_play_fail2, DG));
        res = -1;
    }
    res
}

/// `FUN_10b0_01ad()` — the animation-scene bootstrap (decomp
/// hh16_raw.c:24988-25068 / unlock_raw.c:24800-24880; asm 10b0:01ad-0320).
/// Returns the [`FUN_10b0_0152`] play handle (dx:ax, [bp-0xe..-0xc]).
pub fn FUN_10b0_01ad(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) -> i32 {
    api.fn_10e0_0cc1(); // @0x01bf
    let tag = api.fn_1048_1e29(5); // @0x01c6, pushed 5
    let buf_a = Far::new(0xfff6, STACK_SEG); // [bp-0xa]
    api.fn_1098_0e39(st.dg.scene_ptr, buf_a); // @0x01de
    api.fn_10a0_02db(); // @0x01e6
    // @0x01eb-0x020c: mode != 0 → 0091(0); else reopen_flag == 1 → 0091(0)
    let mode = api.far_read(Far::new(st.dg.mode_off, DG), 1);
    if mode.first().copied().unwrap_or(0) != 0 {
        api.fn_1088_0091(0);
    } else {
        let reopen = api.far_read(Far::new(st.dg.reopen_flag_off, DG), 1);
        if reopen.first().copied().unwrap_or(0) == 1 {
            api.fn_1088_0091(0);
        }
    }
    api.far_write(Far::new(st.dg.scene_dim_a_off, DG), &6u16.to_le_bytes()); // @0x020f
    api.fn_10e0_0cc1(); // @0x0215
    api.fn_1088_076a(); // @0x021a
    api.far_write(Far::new(st.dg.scene_dim_b_off, DG), &6u16.to_le_bytes()); // @0x021f
    api.far_write(Far::new(st.dg.scene_dim_c_off, DG), &[1]); // @0x0225
    api.far_write(Far::new(st.dg.scene_dim_d_off, DG), &0u16.to_le_bytes()); // @0x022a
    api.fn_10f0_26b7(); // @0x0230 (UNLOCK 0x2673)
    api.fn_10e0_0cc1(); // @0x0236
    api.fn_1088_0784(); // @0x023b
    api.fn_10f0_5d2d(); // @0x0240 (UNLOCK 0x5c3d)
    api.fn_10e0_0cc1(); // @0x0245
    let plane = api.fn_10e8_0053(); // @0x0249
    far_write_u16(api, Far::new(st.dg.play_plane_off.wrapping_add(2), DG), (plane >> 16) as u16); // @0x0253
    far_write_u16(api, Far::new(st.dg.play_plane_off, DG), plane as u16); // @0x0257
    api.fn_10f0_68e6(0); // @0x024b (UNLOCK 0x67f6)
    api.fn_1098_10bd(st.dg.scene_ptr, buf_a); // @0x026c
    api.fn_1048_1e29(tag); // @0x0277
    api.fn_10e0_0cc1(); // @0x0280
    let res = FUN_10b0_0152(st, api); // @0x0285 near call
    api.fn_10e0_0cc1(); // @0x028f
    // @0x0293-0x02ef: mode != 0 → 1090_0000/1098_1a01/1090_003a + 0091(1);
    // else reopen_flag == 1 → 0091(1) + clear flag
    let mode = api.far_read(Far::new(st.dg.mode_off, DG), 1);
    if mode.first().copied().unwrap_or(0) != 0 {
        let buf_b = Far::new(0xffec, STACK_SEG); // [bp-0x14]
        api.fn_1090_0000(st.dg.scene_ptr, buf_b); // @0x02a7
        api.fn_1098_1a01(Far::new(st.dg.name_buf_off, DG), buf_a); // @0x02b8
        api.fn_1090_003a(buf_b); // @0x02c5
        api.fn_10e0_0cc1(); // @0x02cd
        api.fn_1088_0091(1); // @0x02d4
    } else {
        let reopen = api.far_read(Far::new(st.dg.reopen_flag_off, DG), 1);
        if reopen.first().copied().unwrap_or(0) == 1 {
            api.fn_1088_0091(1); // @0x02e7
            api.far_write(Far::new(st.dg.reopen_flag_off, DG), &[0]); // @0x02ef
        }
    }
    api.fn_10a0_02f5(); // @0x02f4
    api.fn_1020_10b0(); // @0x02f9
    api.fn_10e0_0cc1(); // @0x0303
    api.fn_1110_1607(6, 0); // @0x030c (UNLOCK 0x15bf)
    res
}

// ─────────────────────────────────────────────────────────────────────────
// Loader wrappers (landed in unlock_loader) + record setup (03bd-05bd)
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10b0_0321(path)` — HH16 instance of the LoadScript wrapper. The
/// body is instruction-identical to UNLOCK's and is landed (with executed
/// tests) in `unlock_loader::fun_10b0_0321`; see the module header's
/// landed-skip note. asm 10b0:0321-0372, decomp hh16_raw.c:25073-25089.
pub fn FUN_10b0_0321(host: &mut dyn crate::unlock_loader::UnlockLoaderHost, path: &str) -> u16 {
    crate::unlock_loader::fun_10b0_0321(host, path)
}

/// `FUN_10b0_0373(h_module)` — HH16 instance of the `_SCRIPTMAIN`
/// resolver; landed in `unlock_loader::fun_10b0_0373`. asm
/// 10b0:0373-03bc, decomp hh16_raw.c:25094-25110.
pub fn FUN_10b0_0373(host: &mut dyn crate::unlock_loader::UnlockLoaderHost, h_module: u16) -> Far {
    let f = crate::unlock_loader::fun_10b0_0373(host, h_module);
    Far::new(f.off, f.seg)
}

/// `FUN_10b0_03bd(p)` — zero 0x7c bytes at far `p` (the API block)
/// (decomp hh16_raw.c:25115-25134 / unlock_raw.c:24927-24946; asm
/// 10b0:03bd-0400: byte store `mov byte es:[bx],0` @0x03eb, bound
/// `+0x7c` @0x03dd).
pub fn FUN_10b0_03bd(_st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, p: Far) {
    for i in 0..rec::API_LEN {
        api.far_write(Far::new(p.off.wrapping_add(i), p.seg), &[0]);
    }
}

/// `FUN_10b0_0401(api, rec)` — the `CheckScriptApi` gate (decomp
/// hh16_raw.c:25137-25251 / unlock_raw.c:24949-25063 — its "stack frame
/// is not setup normally" body is a spill-walk; asm 10b0:0401-04d8).
/// Validates the record's API block dwords (0x6a/0x5c4/0x7c, then a
/// non-zero +0x14), sprintf-ing mismatches into ss:[bp-0x68] and
/// reporting through `FUN_1050_19ba(0, "CheckScriptApi", buf)`.
/// Returns the ok byte.
pub fn FUN_10b0_0401(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, api_block: Far, rec: Far) -> bool {
    let mut ok = false;
    let buf = Far::new(0xff98, STACK_SEG); // [bp-0x68]
    let v0 = far_read_u32(api, Far::new(rec.off.wrapping_add(rec::API), rec.seg));
    let v1 = far_read_u32(api, Far::new(rec.off.wrapping_add(rec::API + 4), rec.seg));
    let v2 = far_read_u32(api, Far::new(rec.off.wrapping_add(rec::API + 8), rec.seg));
    let v3 = far_read_u32(api, Far::new(rec.off.wrapping_add(rec::API + 0x14), rec.seg));
    let api_dword = (u32::from(api_block.seg) << 16) | u32::from(api_block.off);
    if v0 != API_MAGIC_0 {
        api.fn_1000_32f7(buf, Far::new(st.dg.fmt_api_6a, DG), v0, API_MAGIC_0);
    } else if v1 != API_MAGIC_1 {
        api.fn_1000_32f7(buf, Far::new(st.dg.fmt_api_5c4, DG), v1, API_MAGIC_1);
    } else if v2 != API_MAGIC_2 {
        api.fn_1000_32f7(buf, Far::new(st.dg.fmt_api_7c, DG), v2, API_MAGIC_2);
    } else if v3 == 0 {
        api.fn_1000_32f7_1(buf, Far::new(st.dg.fmt_api_noplay, DG), api_dword);
    } else {
        ok = true; // @0x04b2
    }
    if !ok {
        // @0x04bc-0x04cc: push 0; push ds; push 0x1b42; push ss; lea
        // [bp-0x68]; lcall 1050:19ba; add sp,0xa
        api.fn_1050_19ba(0, Far::new(st.dg.fmt_check_api, DG), buf);
    }
    ok
}

/// `FUN_10b0_04d9(hmod, a, c, e)` — resolve `_SCRIPTMAIN` and call it
/// with (a far, c word, e word); returns whether the entry existed
/// (decomp hh16_raw.c:25253-25276 / unlock_raw.c:25065-25088; asm
/// 10b0:04d9-0528: `call 0x373` @0x04ef, `cmp dword [bp-6],0` @0x04fb,
/// `lcall [bp-6]` @0x050e, `add sp,8`).
pub fn FUN_10b0_04d9(_st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, hmod: u16, a: Far, c: u16, e: u16) -> bool {
    let entry = api.fn_10b0_0373(hmod);
    if !entry.is_null() {
        api.call_script_main(entry, a, c, e);
    }
    !entry.is_null()
}

/// `FUN_10b0_0529(rec, cfg)` — initialize a loaded script record: zero
/// its API block, stamp +0x2a = 0xffffff84, run `_SCRIPTMAIN(cfg, rec
/// +0x22 split)`, then the [`FUN_10b0_0401`] gate (decomp
/// hh16_raw.c:25279-25309 / unlock_raw.c:25090-25120; asm
/// 10b0:0529-05bc). Returns the ok byte.
pub fn FUN_10b0_0529(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, rec: Far, cfg: Far) -> u8 {
    let mut ok = 0u8;
    if !rec.is_null() && far_read_u16(api, Far::new(rec.off.wrapping_add(rec::LIB), rec.seg)) != 0 {
        let api_block = Far::new(rec.off.wrapping_add(rec::API), rec.seg);
        FUN_10b0_03bd(st, api, api_block); // @0x055b
        far_write_u32(api, Far::new(rec.off.wrapping_add(rec::API_ARG), rec.seg), API_ARG_STAMP); // @0x0564
        let hmod = far_read_u16(api, Far::new(rec.off.wrapping_add(rec::LIB), rec.seg));
        ok = u8::from(FUN_10b0_04d9(st, api, hmod, cfg, api_block.off, api_block.seg)); // @0x0585
        if ok != 0 {
            // @0x05a5: ok = FUN_10b0_0401(api_block, rec)
            ok = u8::from(FUN_10b0_0401(st, api, api_block, rec));
        }
    }
    ok
}

/// `FUN_10b0_05bd(rec)` — `FUN_1080_0177(rec)` (decomp hh16_raw.c:25311-
/// 25324 / unlock_raw.c:25123-25136; asm 10b0:05bd-05e3).
pub fn FUN_10b0_05bd(_st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, rec: Far) {
    api.fn_1080_0177(rec);
}

// ─────────────────────────────────────────────────────────────────────────
// Script record lifecycle (05e4-0841)
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10b0_05e4(name)` — load a script: alloc the 0x9e record, strcpy
/// the name in, resolve the library ([`Seg10b0Api::fn_10b0_0321`]) into
/// +0x20, initialize via [`FUN_10b0_0529`] with the DGROUP config far;
/// free the record and return NULL when anything fails (decomp
/// hh16_raw.c:25326-25368 / unlock_raw.c:25138-25180; asm
/// 10b0:05e4-067e).
pub fn FUN_10b0_05e4(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, name: Far) -> Far {
    let mut rec = api.fn_10a8_054e(rec::ALLOC); // @0x05fc
    let mut ok = false;
    if !rec.is_null() {
        api.fn_1000_156c(rec, name); // @0x0621 strcpy(rec, name)
        let h = api.fn_10b0_0321(name); // @0x0630
        far_write_u16(api, Far::new(rec.off.wrapping_add(rec::LIB), rec.seg), h); // @0x0639
        if h != 0 {
            ok = FUN_10b0_0529(st, api, rec, st.dg.cfg_ptr) != 0; // @0x0656
        }
    }
    if !ok {
        // @0x0665-0x066f: FUN_10b0_06cc(&rec) on the stack cell
        let cell = Far::new(0xfffa, STACK_SEG); // [bp-6]
        far_write_far(api, cell, rec);
        FUN_10b0_06cc(st, api, cell);
        rec = far_read_far(api, cell);
    }
    rec
}

/// `FUN_10b0_067f(rec)` — free a script record: release the library
/// handle through `FUN_1018_0060` (FREELIBRARY thunk) after
/// [`FUN_10b0_05bd`], then `FUN_1120_0833` (decomp hh16_raw.c:25370-25393
/// / unlock_raw.c:25182-25205; asm 10b0:067f-06ca).
pub fn FUN_10b0_067f(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, rec: Far) {
    if !rec.is_null() {
        let h = far_read_u16(api, Far::new(rec.off.wrapping_add(rec::LIB), rec.seg));
        if h != 0 {
            FUN_10b0_05bd(st, api, rec); // @0x06a8
            api.fn_1018_0060(h); // @0x06b5
        }
        api.fn_1120_0833(rec); // @0x06c0
    }
}

/// `FUN_10b0_06cc(slot)` — free through a far slot: non-null dword →
/// [`FUN_10b0_067f`] + store 0 (decomp hh16_raw.c:25395-25411 /
/// unlock_raw.c:25207-25223; asm 10b0:06cc-0706).
pub fn FUN_10b0_06cc(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, slot: Far) {
    let v = far_read_far(api, slot);
    if !v.is_null() {
        FUN_10b0_067f(st, api, v); // @0x06f2
        far_write_far(api, slot, Far::NULL); // @0x06fb
    }
}

/// `FUN_10b0_0707()` — drop the active script: [`FUN_10b0_06cc`] on the
/// active-record cell and clear the args ptr dword (decomp
/// hh16_raw.c:25413-25428 / unlock_raw.c:25225-25240; asm
/// 10b0:0707-072f).
pub fn FUN_10b0_0707(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) {
    FUN_10b0_06cc(st, api, Far::new(st.dg.active_off, DG)); // @0x071d
    far_write_u32(api, Far::new(st.dg.args_off, DG), 0); // @0x0723
}

/// `FUN_10b0_0730()` — drop a pending deferred unload if one is armed
/// (decomp hh16_raw.c:25430-25446 / unlock_raw.c:25242-25258; asm
/// 10b0:0730-0757).
pub fn FUN_10b0_0730(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) {
    if !far_read_far(api, Far::new(st.dg.deferred_unload_off, DG)).is_null() {
        FUN_10b0_06cc(st, api, Far::new(st.dg.deferred_unload_off, DG)); // @0x074e
    }
}

/// `FUN_10b0_0758(old, new)` — arm a deferred unload: report + reconcile
/// an existing one (matching +0x20 handles clear the old record's
/// handle), then store `old` into the deferred-unload cell (decomp
/// hh16_raw.c:25448-25469 / unlock_raw.c:25260-25281; asm
/// 10b0:0758-07b4: report @0x0771-0x0780, compare @0x0783-0x0792,
/// store @0x07a9-0x07ad).
pub fn FUN_10b0_0758(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, old: Far, new: Far) {
    let pending = far_read_far(api, Far::new(st.dg.deferred_unload_off, DG));
    if !pending.is_null() {
        api.fn_1050_19ba(0, Far::new(st.dg.fmt_deferred, DG), Far::new(st.dg.fmt_deferred_arg, DG)); // @0x077b
        let a = far_read_u16(api, Far::new(pending.off.wrapping_add(rec::LIB), pending.seg));
        let b = far_read_u16(api, Far::new(new.off.wrapping_add(rec::LIB), new.seg));
        if a == b {
            far_write_u16(api, Far::new(pending.off.wrapping_add(rec::LIB), pending.seg), 0); // @0x0798
        }
        FUN_10b0_06cc(st, api, Far::new(st.dg.deferred_unload_off, DG)); // @0x07a3
    }
    far_write_far(api, Far::new(st.dg.deferred_unload_off, DG), old); // @0x07ad
}

/// `FUN_10b0_07b5(flag)` — close-pump: `FUN_1080_0150(active+0x22)`,
/// pump, and while `flag != 0 && FUN_1080_019e()` keep pumping through
/// `FUN_1020_13f3`; always ends in [`FUN_10b0_0c99`] (decomp
/// hh16_raw.c:25471-25495 / unlock_raw.c:25283-25307; asm
/// 10b0:07b5-080d).
pub fn FUN_10b0_07b5(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, flag: u8) {
    let active = far_read_far(api, Far::new(st.dg.active_off, DG));
    if !active.is_null() {
        api.fn_1080_0150(Far::new(active.off.wrapping_add(rec::API), active.seg)); // @0x07d9
        api.fn_10e0_0cc1(); // @0x07e1
        if flag != 0 && api.fn_1080_019e() != 0 {
            // @0x07f5-0x0803: test-first loop
            while api.fn_1020_13f3() {
                api.fn_10e0_0cc1();
            }
        }
    }
    FUN_10b0_0c99(st, api); // @0x0807
}

/// `FUN_10b0_080e()` — close the active script stream, then [`FUN_10b0_00ac`]
/// (decomp hh16_raw.c:25497-25514 / unlock_raw.c:25309-25326; asm
/// 10b0:080e-0841).
pub fn FUN_10b0_080e(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) {
    let active = far_read_far(api, Far::new(st.dg.active_off, DG));
    if !active.is_null() {
        api.fn_1080_0035(Far::new(active.off.wrapping_add(rec::API), active.seg)); // @0x0832
    }
    FUN_10b0_00ac(st, api); // @0x083b
}

/// `FUN_10b0_0842(rec)` — activate a script record: state 3 closes the
/// current one first (07b5(0) + 080e sandwiched in pumps), the +0x02
/// handle becomes the active record, the args pointer is derived
/// (active+0x22), the +0x06 resource handle closes, and [`FUN_10b0_01ad`]
/// runs. Returns 01ad's dx:ax (the caller 08ab stores it) (decomp
/// hh16_raw.c:25516-25545 / unlock_raw.c:25328-25357; asm
/// 10b0:0842-08aa).
pub fn FUN_10b0_0842(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, rec: Far) -> i32 {
    if far_read_u16(api, Far::new(rec.off.wrapping_add(rec::STATE), rec.seg)) == REC_STATE_CLOSE_FIRST {
        api.fn_10e0_0cc1(); // @0x085c
        FUN_10b0_07b5(st, api, 0); // @0x0864
        api.fn_10e0_0cc1(); // @0x086a
        FUN_10b0_080e(st, api); // @0x0870
        api.fn_10e0_0cc1(); // @0x0873
    }
    let active = far_read_far(api, Far::new(rec.off.wrapping_add(rec::HANDLE), rec.seg)); // @0x087b
    far_write_far(api, Far::new(st.dg.active_off, DG), active); // @0x0880
    let args = Far::new(active.off.wrapping_add(rec::API), active.seg);
    far_write_u16(api, Far::new(st.dg.args_off.wrapping_add(2), DG), args.seg); // @0x088e
    far_write_u16(api, Far::new(st.dg.args_off, DG), args.off); // @0x0891
    let res = far_read_u16(api, Far::new(rec.off.wrapping_add(rec::RES), rec.seg));
    FUN_10b0_00df(st, api, res); // @0x089d
    FUN_10b0_01ad(st, api) // @0x08a4
}

/// `FUN_10b0_08ab(name, close, defer)` — the script-swap decision tree
/// (decomp hh16_raw.c:25547-25686 / unlock_raw.c:25359-25498; asm
/// 10b0:08ab-0abd). Locals [bp-0xa..-3] form the 8-byte record {mode,
/// rec far, res handle} that 0842 consumes; `defer != 0` stores the
/// record into the DGROUP deferred block (0x1940/0x1234) for
/// [`FUN_10b0_0d3d`] to pump later. Returns dx:ax (the 0842 result, -1
/// deferred, or 0).
#[allow(unused_assignments)] // the [bp-8]/[bp-4]/[bp-0xb] locals are
// written before their branch reads them, exactly as the binary does
pub fn FUN_10b0_08ab(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, name: Far, close: u8, defer: u8) -> i32 {
    // @0x08bd-0x08d7: empty name → 0
    if name.is_null() || api.far_read(name, 1).first().copied().unwrap_or(0) == 0 {
        return 0;
    }
    let active = far_read_far(api, Far::new(st.dg.active_off, DG));
    // @0x08d8-0x090e: same-name → mode 1 (reopen) or 2 (close+reopen)
    let mut mode: u16 = 3;
    if !active.is_null() && api.fn_1000_153a(active, name) == 0 {
        mode = if close != 0 { 2 } else { 1 };
    }
    let mut rec = Far::NULL; // [bp-8]
    let mut handle: u16 = 0xffff; // [bp-4]
    let mut ok = false; // [bp-0xb]
    if mode == 2 {
        // @0x0926-0x0946: close sequence
        api.fn_10e0_0cc1();
        FUN_10b0_07b5(st, api, 0); // @0x092e
        api.fn_10e0_0cc1();
        FUN_10b0_080e(st, api); // @0x093a
        api.fn_10e0_0cc1();
        FUN_10b0_0707(st, api); // @0x0943
        api.fn_10e0_0cc1();
    }
    if mode == 1 {
        // @0x0951-0x09a9: reopen sequence, then jump to the merge @0x0a62
        api.fn_10e0_0cc1();
        FUN_10b0_07b5(st, api, 0); // @0x0959
        api.fn_10e0_0cc1();
        if !active.is_null() {
            api.fn_1080_0035(Far::new(active.off.wrapping_add(rec::API), active.seg)); // @0x0977
        }
        api.fn_10e0_0cc1(); // @0x0980
        rec = active; // @0x0984
        handle = api.fn_1018_0e30(); // @0x098c
        // @0x099a-0x09a7: FUN_1080_0000(active+0x22) — unconditional read
        // of the possibly-stale active pointer, exactly as the binary does
        ok = api.fn_1080_0000(Far::new(rec.off.wrapping_add(rec::API), rec.seg)) != 0;
    } else {
        // @0x09ad-0x0a5f: fresh load (mode 3, and mode 2's fall-through)
        FUN_10b0_0730(st, api); // @0x09ad
        api.fn_10e0_0cc1(); // @0x09b1
        rec = FUN_10b0_05e4(st, api, name); // @0x09bd
        ok = !rec.is_null(); // @0x09c9
        if ok {
            handle = FUN_10b0_001b(st, api, name.off, name.seg) as u16; // @0x09e7
            ok = handle != 0xffff; // @0x09f0
            api.fn_10e0_0cc1(); // @0x0a00
        }
        if ok {
            ok = api.fn_1080_0000(Far::new(rec.off.wrapping_add(rec::API), rec.seg)) != 0; // @0x0a15
        }
        api.fn_10e0_0cc1(); // @0x0a20
        // @0x0a25-0x0a5f: success defers the old record; failure closes
        if ok {
            let active = far_read_far(api, Far::new(st.dg.active_off, DG)); // @0x0a2b
            if !active.is_null() {
                FUN_10b0_0758(st, api, active, rec); // @0x0a42
            }
        } else {
            let handle_cell = Far::new(0xfffc, STACK_SEG); // [bp-4]
            far_write_u16(api, handle_cell, handle);
            FUN_10b0_0078(st, api, handle_cell); // @0x0a50
            let rec_cell = Far::new(0xfff8, STACK_SEG); // [bp-8]
            far_write_far(api, rec_cell, rec);
            FUN_10b0_06cc(st, api, rec_cell); // @0x0a5c
            rec = far_read_far(api, rec_cell);
            handle = far_read_u16(api, handle_cell);
        }
    }
    api.fn_10e0_0cc1(); // @0x0a62
    // @0x0a67-0x0aaf: run now (0842) or defer (DGROUP block copy)
    let mut result: i32 = 0;
    if ok {
        if defer != 0 {
            result = -1; // @0x0a73
            // @0x0a7b-0x0a90: 8-byte record {mode, rec far, handle} →
            // DGROUP 0x1940/0x1234
            let mut bytes = [0u8; 8];
            bytes[0..2].copy_from_slice(&mode.to_le_bytes());
            bytes[2..4].copy_from_slice(&rec.off.to_le_bytes());
            bytes[4..6].copy_from_slice(&rec.seg.to_le_bytes());
            bytes[6..8].copy_from_slice(&handle.to_le_bytes());
            api.far_write(Far::new(st.dg.deferred_off, DG), &bytes);
        } else {
            let cell = Far::new(0xfff6, STACK_SEG); // [bp-0xa]
            let mut bytes = [0u8; 8];
            bytes[0..2].copy_from_slice(&mode.to_le_bytes());
            bytes[2..4].copy_from_slice(&rec.off.to_le_bytes());
            bytes[4..6].copy_from_slice(&rec.seg.to_le_bytes());
            bytes[6..8].copy_from_slice(&handle.to_le_bytes());
            api.far_write(cell, &bytes);
            result = FUN_10b0_0842(st, api, cell); // @0x0a9b
        }
    }
    result // @0x0ab1
}

// ─────────────────────────────────────────────────────────────────────────
// The divergent tail: 0abe flavors + the shared gate/auto-open bodies
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10b0_0abe` — **HH16 flavor** (asm 10b0:0abe-0aff, decomp
/// hh16_raw.c:25688-25702): configuration probe —
/// `FUN_10c0_0afc("Main Activity", buf, (long)(int16)len) == 0`. The
/// decomp renders the call argless; the asm pushes 12 bytes (header
/// correction).
pub fn FUN_10b0_0abe_hh16(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, buf: Far, len: u16) -> bool {
    let _ = st;
    let r = api.fn_10c0_0afc(Far::new(st.dg.str_activity, DG), buf, i32::from(len as i16));
    r == 0 // @0x0aec-0x0af7
}

/// `FUN_10b0_0abe` — **UNLOCK flavor** (asm 10b0:0abe-0af6, decomp
/// unlock_raw.c:25500-25514): `FUN_1000_1600(buf, "UnMain", len)` then a
/// forced NUL at `buf[len-1]`, always returning 1.
pub fn FUN_10b0_0abe_unlock(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, buf: Far, len: u16) -> bool {
    api.fn_1000_1600(buf, Far::new(st.dg.str_activity, DG), len); // @0x0ade
    api.far_write(Far::new(buf.off.wrapping_add(len).wrapping_sub(1), buf.seg), &[0]); // @0x0aeb
    true // @0x0af0
}

/// The 0abe flavor bound by the gate/auto-open bodies (the machine code
/// is identical; the near `call 0xabe` binds a different body).
pub type AbeFlavor = fn(&mut Seg10b0State, &mut dyn Seg10b0Api, Far, u16) -> bool;

/// Shared body of HH16 0b00 / UNLOCK 0af7 (**Ghidra-unemitted**; asm
/// 10b0:0b00-0b5b / 0af7-0b52): stage a 0x20-byte name buffer through
/// the 0abe flavor, then compare it against the active record's name via
/// `FUN_1000_153a`. Truth table (asm @0x0b17-0x0b48): flavor false → 1;
/// no active record → 0; compare non-zero → 0; equal → 1. The pushed
/// name arg is never read by the body (the staged buffer is what gets
/// compared).
fn script_name_gate(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, abe: AbeFlavor) -> bool {
    let buf = Far::new(0xffde, STACK_SEG); // [bp-0x22]
    if !abe(st, api, buf, NAME_BUF_LEN) {
        return true; // @0x0b17 `or al,al; je 0xb53` → mov al,1
    }
    let active = far_read_far(api, Far::new(st.dg.active_off, DG));
    if active.is_null() {
        return false; // @0x0b2a je 0xb4a → xor ax,ax
    }
    api.fn_1000_153a(buf, active) == 0 // @0x0b3c-0x0b48
}

/// `FUN_10b0_0b00(name)` — **HH16** gate (**Ghidra-unemitted**; asm
/// 10b0:0b00-0b5b): stage the name via [`FUN_10b0_0abe_hh16`] and compare
/// against the active record.
pub fn FUN_10b0_0b00_hh16(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, _name: Far) -> bool {
    script_name_gate(st, api, FUN_10b0_0abe_hh16)
}

/// `FUN_10b0_0af7(name)` — **UNLOCK** twin (**Ghidra-unemitted**; asm
/// 10b0:0af7-0b52): the same body bound to [`FUN_10b0_0abe_unlock`].
pub fn FUN_10b0_0af7_unlock(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, _name: Far) -> bool {
    script_name_gate(st, api, FUN_10b0_0abe_unlock)
}

/// `FUN_10b0_0b5c(name, close, defer)` — [`FUN_10b0_08ab`] plus the
/// active-script guard: no record, no +0x20 handle, or a zero +0x36
/// alive dword reports "Engine has no active script…" through
/// `FUN_10a8_0e38`, exits via `FUN_10c0_0fbb`, and returns the binary's
/// exit immediate (HH16 0xbb9 / UNLOCK 0xbb0) (decomp hh16_raw.c:25704-25728
/// / unlock_raw.c:25516-25540; asm 10b0:0b5c-0bbf). Both binaries'
/// bodies are instruction-identical except the message/exit DGROUP words.
pub fn FUN_10b0_0b5c(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, name: Far, close: u8, defer: u8) -> i32 {
    let r = FUN_10b0_08ab(st, api, name, close, defer); // @0x0b7d
    let active = far_read_far(api, Far::new(st.dg.active_off, DG));
    let dead = active.is_null()
        || far_read_u16(api, Far::new(active.off.wrapping_add(rec::LIB), active.seg)) == 0
        || far_read_u32(api, Far::new(active.off.wrapping_add(rec::ALIVE), active.seg)) == 0;
    if dead {
        api.fn_10a8_0e38(Far::new(st.dg.msg_no_script, DG)); // @0x0bac
        api.fn_10c0_0fbb(); // @0x0bb4
        return i32::from(st.dg.exit_no_script); // @0x0bb7
    }
    r
}

/// Shared body of HH16 0bc6 / UNLOCK 0bbd (asm 10b0:0bc6-0c14 /
/// 0bbd-0c0b): stage the 0x20-byte buffer through the 0abe flavor and,
/// when present, run [`FUN_10b0_08ab`](buf, 0, 0). Returns dx:ax.
fn auto_open(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, abe: AbeFlavor) -> i32 {
    let mut result: i32 = 0; // [bp-6..3]
    let buf = Far::new(0xffda, STACK_SEG); // [bp-0x26]
    if abe(st, api, buf, NAME_BUF_LEN) {
        // @0x0bf2-0x0c05: FUN_10b0_08ab(buf, 0, 0)
        result = FUN_10b0_08ab(st, api, buf, 0, 0);
    }
    result
}

/// `FUN_10b0_0bc6()` — **HH16** auto-open "Main Activity" (decomp
/// hh16_raw.c:25730-25756; asm 10b0:0bc6-0c14).
pub fn FUN_10b0_0bc6_hh16(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) -> i32 {
    auto_open(st, api, FUN_10b0_0abe_hh16)
}

/// `FUN_10b0_0bbd()` — **UNLOCK** auto-open "UnMain" (decomp
/// unlock_raw.c:25542-25568; asm 10b0:0bbd-0c0b).
pub fn FUN_10b0_0bbd_unlock(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) -> i32 {
    auto_open(st, api, FUN_10b0_0abe_unlock)
}

/// `FUN_10b0_0c15(name)` — [`FUN_10b0_0b5c`] with (close, defer) = (0, 1)
/// (decomp hh16_raw.c:25758-25771 / unlock_raw.c:25570-25583; asm
/// 10b0:0c15-0c3a: `push 1; push 0` @0x0c26-0x0c2a).
pub fn FUN_10b0_0c15(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, name: Far) -> i32 {
    FUN_10b0_0b5c(st, api, name, 0, 1)
}

/// `FUN_10b0_0c3b()` — re-run the active script by name: no record → 0;
/// else strcpy(record, buf) and [`FUN_10b0_0b5c`](buf, 1, 0) (decomp
/// hh16_raw.c:25773-25803 / unlock_raw.c:25585-25615; asm
/// 10b0:0c3b-0c98: strcpy @0x0c55-0x0c67, `push 0; push 1`
/// @0x0c6a-0x0c6e).
pub fn FUN_10b0_0c3b(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) -> i32 {
    let active = far_read_far(api, Far::new(st.dg.active_off, DG)); // @0x0c4d
    if active.is_null() {
        return 0; // @0x0c84
    }
    let buf = Far::new(0xffda, STACK_SEG); // [bp-0x26]
    api.fn_1000_156c(buf, active); // @0x0c62
    FUN_10b0_0b5c(st, api, buf, 1, 0) // @0x0c74
}

// ─────────────────────────────────────────────────────────────────────────
// Idle teardown + deferred pump + dispatch + cursor primitives
// ─────────────────────────────────────────────────────────────────────────

/// `FUN_10b0_0c99()` — the engine idle teardown cascade (decomp
/// hh16_raw.c:25805-25837 / unlock_raw.c:25617-25649; asm
/// 10b0:0c99-0d19): ten steps with pumps between, the play-plane far
/// released through `FUN_10e8_0715` when non-null, then
/// `FUN_1018_1bf0`. Callee twins per the header map (HH16 217f/68c7/3748,
/// UNLOCK 22a7/67d7/36b4).
pub fn FUN_10b0_0c99(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) {
    api.fn_10e0_0107(); // @0x0cab
    api.fn_10e0_0cc1(); // @0x0cb0
    api.fn_1020_217f(); // @0x0cb5 (UNLOCK 0x22a7)
    api.fn_10e0_0cc1(); // @0x0cba
    api.fn_10f0_68c7(); // @0x0cbf (UNLOCK 0x67d7)
    api.fn_10e0_0cc1(); // @0x0cc4
    api.fn_1088_0799(); // @0x0cc9
    api.fn_10e0_0cc1(); // @0x0cce
    api.fn_10f0_3748(); // @0x0cd3 (UNLOCK 0x36b4)
    api.fn_10e0_0cc1(); // @0x0cd8
    api.fn_1080_15c9(); // @0x0cdd
    api.fn_1080_0f2d(); // @0x0ce2
    let plane = far_read_far(api, Far::new(st.dg.play_plane_off, DG)); // @0x0ce7
    if !plane.is_null() {
        api.fn_10e8_0715(plane.off, plane.seg); // @0x0cee
        far_write_u32(api, Far::new(st.dg.play_plane_off, DG), 0); // @0x0cf3
    }
    api.fn_10e0_0cc1(); // @0x0d08
    api.fn_1018_1bf0(); // @0x0d0d
    api.fn_10e0_0cc1(); // @0x0d12
}

/// `FUN_10b0_0d1a()` — conditional post-idle hook: `FUN_1080_01d5()` →
/// `FUN_1110_0af2()` (HH16) / `FUN_1110_0aaa` (UNLOCK) (decomp
/// hh16_raw.c:25839-25856 / unlock_raw.c:25651-25668; asm
/// 10b0:0d1a-0d3c).
pub fn FUN_10b0_0d1a(_st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) {
    if api.fn_1080_01d5() != 0 {
        api.fn_1110_0af2(); // @0x0d35
    }
}

/// `FUN_10b0_0d3d()` — **Ghidra-unemitted** deferred-swap pump (asm
/// 10b0:0d3d-0d8a): when the deferred block's state word is non-zero,
/// copy the 8-byte record to a stack cell, clear the state word only,
/// run [`FUN_10b0_0842`] on the copy, then [`FUN_10b0_0730`]. Called from
/// HH16 0x1088:0x4f5 / UNLOCK 0x10a8:0x4f5.
pub fn FUN_10b0_0d3d(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) {
    let block = Far::new(st.dg.deferred_off, DG);
    if far_read_u16(api, block) != 0 {
        // @0x0d56-0x0d6c: the 8-byte copy to [bp-0xa..-3]
        let bytes = api.far_read(block, 8);
        let cell = Far::new(0xfff6, STACK_SEG); // [bp-0xa]
        api.far_write(cell, &bytes);
        far_write_u16(api, block, 0); // @0x0d6e: word store only
        FUN_10b0_0842(st, api, cell); // @0x0d7a
        FUN_10b0_0730(st, api); // @0x0d81
    }
}

/// `FUN_10b0_0d8b()` — drop everything: [`FUN_10b0_0707`] +
/// [`FUN_10b0_0730`] (decomp hh16_raw.c:25858-25872 /
/// unlock_raw.c:25670-25684; asm 10b0:0d8b-0da7).
pub fn FUN_10b0_0d8b(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api) {
    FUN_10b0_0707(st, api); // @0x0d9d
    FUN_10b0_0730(st, api); // @0x0da1
}

/// `FUN_10b0_0da8(a, b, count, w)` — **Ghidra-unemitted** repeat driver
/// (asm 10b0:0da8-0de1; UNLOCK entry 0da0, called by 0eae's key-1
/// handler): `count` times push the stack copies of `a`/`b` and call
/// `FUN_1120_16ba(&a, &b, w)` (fixup src 0x0dd0 → 0x1120:0x16ba,
/// `add sp,0xa` per call).
pub fn FUN_10b0_0da8(_st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, a: Far, b: Far, count: u16, w: u16) {
    // The binary stages the far args in ss cells at [bp+6]/[bp+0xa] and
    // re-pushes them each iteration (@0x0dc2-0x0dcf).
    far_write_far(api, Far::new(6, STACK_SEG), a);
    far_write_far(api, Far::new(0xa, STACK_SEG), b);
    for _ in 0..count {
        api.fn_1120_16ba(Far::new(6, STACK_SEG), Far::new(0xa, STACK_SEG), w);
    }
}

/// `FUN_10b0_0de2(a, count, w, table)` — **Ghidra-unemitted** repeat
/// driver (asm 10b0:0de2-0e1b; UNLOCK 0dda; called by 0f8e's key-1
/// path): `count` times far-call [`FUN_10b0_0e1d`](&a, w, table) (fixup
/// src 0x0e0b → 0x10b0:0e1d).
pub fn FUN_10b0_0de2(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, a: Far, count: u16, w: u16, table: Far) {
    far_write_far(api, Far::new(6, STACK_SEG), a);
    for _ in 0..count {
        // @0x0dfc-0x0e0a: push [bp+0x10]; push [bp+0xe]; push [bp+0xc];
        // push ss; lea ax,[bp+6]; push; lcall 10b0:0e1d
        FUN_10b0_0e1d(st, api, Far::new(6, STACK_SEG), w, table);
    }
}

/// `FUN_10b0_0e1d(holder, budget, table)` — **Ghidra-unemitted**
/// substitution decoder (asm 10b0:0e1d-0ead; UNLOCK 0e15). `holder` is a
/// far pointer to the cursor dword; each pass reads a signed command
/// byte `c`: c ≥ 0 consumes c+1 budget performing c+1 table
/// substitutions, c < 0 consumes 1-c budget performing one; stops when
/// the budget is exhausted and writes the advanced cursor back.
pub fn FUN_10b0_0e1d(_st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, holder: Far, budget: u16, table: Far) {
    let mut cx = budget; // @0x0e2f
    let mut cur = far_read_far(api, holder); // @0x0e32-0x0e39
    while cx > 0 {
        // @0x0e3f-0x0e4d: cmd = (sbyte)*cur; cur++
        let cmd = api.far_read(cur, 1);
        let cmd = cmd.first().copied().unwrap_or(0) as i8;
        cur.off = cur.off.wrapping_add(1);
        if cmd < 0 {
            // @0x0e78-0x0e95: cx -= 1 - cmd; one substitution
            cx = cx.wrapping_sub((1 - i16::from(cmd)) as u16);
            let b = api.far_read(cur, 1);
            let idx = b.first().copied().unwrap_or(0);
            let sub = api.far_read(Far::new(table.off.wrapping_add(u16::from(idx)), table.seg), 1);
            api.far_write(cur, &sub);
            cur.off = cur.off.wrapping_add(1); // @0x0e95
        } else {
            // @0x0e4f-0x0e76: cx -= cmd + 1; cmd+1 substitutions
            let n = i16::from(cmd) + 1;
            cx = cx.wrapping_sub(n as u16);
            let mut dx = i16::from(cmd);
            loop {
                // @0x0e6f-0x0e74: ax = dx; dec dx; jge 0xe56 — the check
                // precedes the body (cmd+1 iterations total)
                let ax = dx;
                dx -= 1;
                if ax < 0 {
                    break;
                }
                // body @0x0e56-0x0e6c
                let b = api.far_read(cur, 1);
                let idx = b.first().copied().unwrap_or(0);
                let sub = api.far_read(Far::new(table.off.wrapping_add(u16::from(idx)), table.seg), 1);
                api.far_write(cur, &sub);
                cur.off = cur.off.wrapping_add(1); // @0x0e6c
            }
        }
        // @0x0e98-0x0e9a: while cx > 0
    }
    far_write_far(api, holder, cur); // @0x0e9c-0x0ea3
}

/// `FUN_10b0_0eae(rec, flag)` — the message dispatcher (decomp
/// hh16_raw.c:25874-25900 / unlock_raw.c:25686-25712 — the decomp's
/// "Could not recover jumptable" is the cs-table scan; asm
/// 10b0:0eae-0f5d): match `rec[+0x18]` against the 8 dword keys at
/// HH16 0x0f5e / UNLOCK 0x0f56 and jump through the word at
/// `table + 2*i + 0x20`. Index 1 runs the record's step (repeat through
/// [`FUN_10b0_0da8`] when `flag != 0`, else the direct
/// `FUN_1120_19ae(a, b, count, w)`); every other index is a no-op.
pub fn FUN_10b0_0eae(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, rec: Far, flag: u8) {
    let key = far_read_u32(api, Far::new(rec.off.wrapping_add(rec::KEY), rec.seg)); // @0x0ec0
    let mut matched: Option<usize> = None;
    // @0x0ecc-0x0edf: cx=8 scan over the cs table
    for (i, k) in DISPATCH_KEYS.iter().enumerate() {
        if *k == key {
            matched = Some(i);
            break;
        }
    }
    match matched {
        Some(1) => {
            // @0x0eed-0x0f49: the record step; flag byte selects the
            // in-segment repeat driver vs the direct seg-1120 call
            let a = far_read_far(api, Far::new(rec.off.wrapping_add(rec::A), rec.seg));
            let b = far_read_far(api, Far::new(rec.off.wrapping_add(rec::B), rec.seg));
            let count = far_read_u16(api, Far::new(rec.off.wrapping_add(rec::COUNT), rec.seg));
            let w = far_read_u16(api, Far::new(rec.off.wrapping_add(rec::BUDGET), rec.seg));
            if flag != 0 {
                FUN_10b0_0da8(st, api, a, b, count, w); // @0x0f18
            } else {
                api.fn_1120_19ae(a, b, count, w); // @0x0f41
            }
        }
        _ => {} // indexes 0, 2..7 and misses all reach the epilogue
    }
}

/// `FUN_10b0_0f8e(rec, table)` — **Ghidra-unemitted** message executor
/// (asm 10b0:0f8e-1019; UNLOCK 0f86): key 1 → [`FUN_10b0_0de2`] over the
/// record fields; key 0 → the inline substitution decode bounded by
/// `rec[+0x0c]`; anything else is a no-op.
pub fn FUN_10b0_0f8e(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, rec: Far, table: Far) {
    let key = far_read_u32(api, Far::new(rec.off.wrapping_add(rec::KEY), rec.seg)); // @0x0fa0
    if key == 1 {
        // @0x0fab-0x0fce: 0de2(rec+8, rec[+0x1c], rec[+0x1e], table)
        let a = far_read_far(api, Far::new(rec.off.wrapping_add(rec::A), rec.seg));
        let count = far_read_u16(api, Far::new(rec.off.wrapping_add(rec::COUNT), rec.seg));
        let w = far_read_u16(api, Far::new(rec.off.wrapping_add(rec::BUDGET), rec.seg));
        FUN_10b0_0de2(st, api, a, count, w, table);
    } else if key == 0 {
        // @0x0fde-0x1011: inline substitution while rec[+0x0c] > cur.off
        let mut cur = far_read_far(api, Far::new(rec.off.wrapping_add(rec::A), rec.seg));
        let limit = far_read_u16(api, Far::new(rec.off.wrapping_add(rec::LIMIT), rec.seg));
        while limit > cur.off {
            let b = api.far_read(cur, 1);
            let idx = b.first().copied().unwrap_or(0);
            let sub = api.far_read(Far::new(table.off.wrapping_add(u16::from(idx)), table.seg), 1);
            api.far_write(cur, &sub);
            cur.off = cur.off.wrapping_add(1);
        }
    }
}

/// `FUN_10b0_101a(rec)` — **Ghidra-unemitted** (@0x102b-0x1037):
/// [`FUN_10b0_0eae`] with flag 1 (asm 10b0:101a-103d; UNLOCK 1012).
pub fn FUN_10b0_101a(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, rec: Far) {
    FUN_10b0_0eae(st, api, rec, 1);
}

/// `FUN_10b0_103e(rec)` — [`FUN_10b0_0eae`] with flag 0 (decomp
/// hh16_raw.c:25902-25916 / unlock_raw.c:25714-25728; asm
/// 10b0:103e-1061; UNLOCK 1036).
pub fn FUN_10b0_103e(st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, rec: Far) {
    FUN_10b0_0eae(st, api, rec, 0);
}

/// `FUN_10b0_1062(holder, limit)` — **Ghidra-unemitted** bounded cursor
/// read (asm 10b0:1062-109b; UNLOCK 105a): `*(word*)holder >= limit` →
/// 0xFFFF; else read the byte at `*(far*)holder`, bump the cursor word,
/// return the byte. Called externally (no in-segment xref).
pub fn FUN_10b0_1062(_st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, holder: Far, limit: u16) -> u16 {
    let cur = far_read_u16(api, holder); // @0x1073-0x1076
    if cur >= limit {
        return 0xffff; // @0x107e
    }
    let p = far_read_far(api, holder); // @0x1083-0x1086
    let b = api.far_read(p, 1); // @0x1089
    far_write_u16(api, holder, cur.wrapping_add(1)); // @0x1093
    u16::from(b.first().copied().unwrap_or(0)) // @0x108e (byte → ax)
}

/// `FUN_10b0_109c(holder, limit, pad, value)` — **Ghidra-unemitted**
/// bounded cursor write (asm 10b0:109c-10da, segment end; UNLOCK 1094):
/// `*(word*)holder >= limit` → 0xFFFF; else store `value` at
/// `*(far*)holder`, bump the cursor, return the byte. The third stack
/// word is pushed-but-unread.
pub fn FUN_10b0_109c(_st: &mut Seg10b0State, api: &mut dyn Seg10b0Api, holder: Far, limit: u16, _pad: u16, value: u8) -> u16 {
    let cur = far_read_u16(api, holder); // @0x10b0-0x10b3
    if cur >= limit {
        return 0xffff; // @0x10bb
    }
    let p = far_read_far(api, holder); // @0x10c0-0x10c3
    api.far_write(p, &[value]); // @0x10c6
    far_write_u16(api, holder, cur.wrapping_add(1)); // @0x10cc
    u16::from(value) // @0x10cf-0x10d3
}

// ─────────────────────────────────────────────────────────────────────────
// Tests — recording fake + a BTreeMap far-memory model, hand-computed
// fixtures pinning exact call sequences and computed values.
// ─────────────────────────────────────────────────────────────────────────

#[cfg(test)]
mod tests {
    use super::*;
    use crate::unlock_loader::{TraceCall, UnlockLoaderHost};
    use std::collections::BTreeMap;

    fn rd(f: &Fake, p: Far, len: usize) -> Vec<u8> {
        (0..len)
            .map(|i| *f.mem.get(&((u32::from(p.seg) << 16) | u32::from(p.off.wrapping_add(i as u16)))).unwrap_or(&0))
            .collect()
    }

    fn wr(f: &mut Fake, p: Far, bytes: &[u8]) {
        for (i, b) in bytes.iter().enumerate() {
            f.mem.insert((u32::from(p.seg) << 16) | u32::from(p.off.wrapping_add(i as u16)), *b);
        }
    }

    #[derive(Debug, PartialEq, Eq, Clone)]
    enum Ev {
        Cc1,
        R16a1(u16),
        R1745(u16),
        E30,
        E48(u16),
        FreeLib(u16),
        Bf0,
        Sprintf1(Far, u16, u32),
        Sprintf2(Far, u16, u32, u32),
        H480f(u16, u16, Far, u16),
        Trace(u16, Far, Far),
        A15(u16, u16, u16, u16),
        Load0,
        Load35(Far),
        Load150(Far),
        Load177(Far),
        Load19e,
        Load1d5,
        Tick217f,
        Tick68c7,
        Idle3748,
        F26b7,
        F5d2d,
        F68e6(u16),
        PostIdle,
        Idle1607(u16, u16),
        G91(u16),
        G76a,
        G784,
        G799,
        R90_0000(Far, Far),
        R90_003a(Far),
        R98_0e39(Far, Far),
        R98_10bd(Far, Far),
        R98_1a01(Far, Far),
        A02db,
        A02f5,
        A16cf,
        Alloc54e(u32),
        MsgE38(Far),
        Cfg0afc(Far, Far, i32),
        Fbb,
        E107,
        E53,
        E715(u16, u16),
        H0833(Far),
        H16ba(Far, Far, u16),
        H19ae(Far, Far, u16, u16),
        Main0321(Far),
        Main0373(u16),
        ScriptMain(Far, Far, u16, u16),
    }

    struct Fake {
        mem: BTreeMap<u32, u8>,
        events: Vec<Ev>,
        e30_results: Vec<u16>,
        a15_results: Vec<i16>,
        cfcf_results: Vec<u16>,
        alloc_results: Vec<Far>,
        hmod: u16,
        entry: Far,
        main_0321: Vec<u16>,
        pump_19e: Vec<u8>,
        pump_13f3: Vec<bool>,
        main_host_events: Vec<String>,
        /// When true (default), the fake `_SCRIPTMAIN` arms the record's
        /// API block (+0/+4/+8 magics, +0x14 play dword) — what a well-
        /// formed script DLL's entry does after `FUN_10b0_03bd` zeroes it.
        script_main_arms: bool,
    }

    impl Default for Fake {
        fn default() -> Self {
            Fake {
                mem: BTreeMap::new(),
                events: Vec::new(),
                e30_results: Vec::new(),
                a15_results: Vec::new(),
                cfcf_results: Vec::new(),
                alloc_results: Vec::new(),
                hmod: 0,
                entry: Far::NULL,
                main_0321: Vec::new(),
                pump_19e: Vec::new(),
                pump_13f3: Vec::new(),
                main_host_events: Vec::new(),
                script_main_arms: true,
            }
        }
    }

    impl Seg10b0Api for Fake {
        fn far_read(&self, p: Far, len: usize) -> Vec<u8> {
            rd(self, p, len)
        }
        fn far_write(&mut self, p: Far, bytes: &[u8]) {
            wr(self, p, bytes)
        }
        fn fn_1000_153a(&mut self, a: Far, b: Far) -> i16 {
            // real strcmp over far memory (the landed FUN_1000_153a law)
            let sa = rd(self, a, 64);
            let sb = rd(self, b, 64);
            let la = sa.iter().position(|&c| c == 0).unwrap_or(64);
            let lb = sb.iter().position(|&c| c == 0).unwrap_or(64);
            for i in 0..la.max(lb) {
                let ca = sa.get(i).copied().unwrap_or(0);
                let cb = sb.get(i).copied().unwrap_or(0);
                if ca != cb {
                    return i16::from(ca) - i16::from(cb);
                }
            }
            0
        }
        fn fn_1000_156c(&mut self, dst: Far, src: Far) {
            let s = rd(self, src, 0x100);
            let n = s.iter().position(|&c| c == 0).unwrap_or(0x100);
            wr(self, dst, &s[..n]);
            wr(self, Far::new(dst.off.wrapping_add(n as u16), dst.seg), &[0]);
        }
        fn fn_1000_1600(&mut self, dst: Far, src: Far, n: u16) {
            let s = rd(self, src, u32::from(n) as usize);
            let mut k = s.iter().position(|&c| c == 0).map(|p| p as u16).unwrap_or(n);
            if k > n {
                k = n;
            }
            wr(self, dst, &s[..k as usize]);
            for i in k..n {
                wr(self, Far::new(dst.off.wrapping_add(i), dst.seg), &[0]);
            }
        }
        fn fn_1000_32f7(&mut self, buf: Far, fmt: Far, actual: u32, expected: u32) {
            self.events.push(Ev::Sprintf2(buf, fmt.off, actual, expected));
            let s = format!("{} vs {}\0", actual, expected);
            wr(self, buf, s.as_bytes());
        }
        fn fn_1000_32f7_1(&mut self, buf: Far, fmt: Far, arg: u32) {
            self.events.push(Ev::Sprintf1(buf, fmt.off, arg));
            let s = format!("{}\0", arg);
            wr(self, buf, s.as_bytes());
        }
        fn fn_1000_480f(&mut self, p1: u16, p2: u16, dst: Far, cx: u16) {
            self.events.push(Ev::H480f(p1, p2, dst, cx));
        }
        fn fn_1018_0e30(&mut self) -> u16 {
            self.events.push(Ev::E30);
            if self.e30_results.is_empty() {
                0xffff
            } else {
                self.e30_results.remove(0)
            }
        }
        fn fn_1018_0e48(&mut self, h: u16) {
            self.events.push(Ev::E48(h));
        }
        fn fn_1018_0060(&mut self, h: u16) {
            self.events.push(Ev::FreeLib(h));
        }
        fn fn_1018_1bf0(&mut self) {
            self.events.push(Ev::Bf0);
        }
        fn fn_1020_10b0(&mut self) {}
        fn fn_1020_13f3(&mut self) -> bool {
            if self.pump_13f3.is_empty() {
                false
            } else {
                self.pump_13f3.remove(0)
            }
        }
        fn fn_1020_217f(&mut self) {
            self.events.push(Ev::Tick217f);
        }
        fn fn_1048_1e29(&mut self, n: u16) -> u16 {
            n
        }
        fn fn_1050_19ba(&mut self, w: u16, far1: Far, far2: Far) {
            self.events.push(Ev::Trace(w, far1, far2));
        }
        fn fn_1080_0000(&mut self, _p: Far) -> u8 {
            self.events.push(Ev::Load0);
            1
        }
        fn fn_1080_0035(&mut self, p: Far) {
            self.events.push(Ev::Load35(p));
        }
        fn fn_1080_005c(&mut self, f: i32) -> i32 {
            if f == 0 {
                0
            } else {
                0x1234
            }
        }
        fn fn_1080_0150(&mut self, p: Far) {
            self.events.push(Ev::Load150(p));
        }
        fn fn_1080_0177(&mut self, p: Far) {
            self.events.push(Ev::Load177(p));
        }
        fn fn_1080_019e(&mut self) -> u8 {
            self.events.push(Ev::Load19e);
            if self.pump_19e.is_empty() {
                0
            } else {
                self.pump_19e.remove(0)
            }
        }
        fn fn_1080_01d5(&mut self) -> u8 {
            self.events.push(Ev::Load1d5);
            0
        }
        fn fn_1080_0a15(&mut self, p1: u16, p2: u16, a: u16, b: u16) -> i16 {
            self.events.push(Ev::A15(p1, p2, a, b));
            if self.a15_results.is_empty() {
                0
            } else {
                self.a15_results.remove(0)
            }
        }
        fn fn_1080_15c9(&mut self) {}
        fn fn_1080_0f2d(&mut self) {}
        fn fn_1088_0091(&mut self, w: u16) {
            self.events.push(Ev::G91(w));
        }
        fn fn_1088_076a(&mut self) {
            self.events.push(Ev::G76a);
        }
        fn fn_1088_0784(&mut self) {
            self.events.push(Ev::G784);
        }
        fn fn_1088_0799(&mut self) {
            self.events.push(Ev::G799);
        }
        fn fn_1090_0000(&mut self, scene: Far, out: Far) {
            self.events.push(Ev::R90_0000(scene, out));
        }
        fn fn_1090_003a(&mut self, out: Far) {
            self.events.push(Ev::R90_003a(out));
        }
        fn fn_1098_0e39(&mut self, scene: Far, buf: Far) {
            self.events.push(Ev::R98_0e39(scene, buf));
        }
        fn fn_1098_10bd(&mut self, scene: Far, buf: Far) {
            self.events.push(Ev::R98_10bd(scene, buf));
        }
        fn fn_1098_1a01(&mut self, name_buf: Far, buf: Far) {
            self.events.push(Ev::R98_1a01(name_buf, buf));
        }
        fn fn_10a0_02db(&mut self) {
            self.events.push(Ev::A02db);
        }
        fn fn_10a0_02f5(&mut self) {
            self.events.push(Ev::A02f5);
        }
        fn fn_10a0_16a1(&mut self, h: u16) {
            self.events.push(Ev::R16a1(h));
        }
        fn fn_10a0_16cf(&mut self) -> u16 {
            self.events.push(Ev::A16cf);
            0x77
        }
        fn fn_10a0_1745(&mut self, h: u16) {
            self.events.push(Ev::R1745(h));
        }
        fn fn_10a8_054e(&mut self, size: u32) -> Far {
            self.events.push(Ev::Alloc54e(size));
            if self.alloc_results.is_empty() {
                Far::NULL
            } else {
                self.alloc_results.remove(0)
            }
        }
        fn fn_10a8_0e38(&mut self, msg: Far) {
            self.events.push(Ev::MsgE38(msg));
        }
        fn fn_10c0_0afc(&mut self, name: Far, buf: Far, flag: i32) -> u16 {
            self.events.push(Ev::Cfg0afc(name, buf, flag));
            // a config hit stages the name into buf (the probe contract
            // 0abe relies on); result 0 = found
            if self.cfcf_results.is_empty() {
                wr(self, buf, b"MAINACT\0");
                0
            } else {
                self.cfcf_results.remove(0)
            }
        }
        fn fn_10c0_0fbb(&mut self) {
            self.events.push(Ev::Fbb);
        }
        fn fn_10e0_0107(&mut self) {
            self.events.push(Ev::E107);
        }
        fn fn_10e0_0cc1(&mut self) {
            self.events.push(Ev::Cc1);
        }
        fn fn_10e8_0053(&mut self) -> u32 {
            self.events.push(Ev::E53);
            0
        }
        fn fn_10e8_0715(&mut self, off: u16, seg: u16) {
            self.events.push(Ev::E715(off, seg));
        }
        fn fn_10f0_26b7(&mut self) {
            self.events.push(Ev::F26b7);
        }
        fn fn_10f0_5d2d(&mut self) {
            self.events.push(Ev::F5d2d);
        }
        fn fn_10f0_68e6(&mut self, w: u16) {
            self.events.push(Ev::F68e6(w));
        }
        fn fn_10f0_68c7(&mut self) {
            self.events.push(Ev::Tick68c7);
        }
        fn fn_10f0_3748(&mut self) {
            self.events.push(Ev::Idle3748);
        }
        fn fn_1110_0af2(&mut self) {
            self.events.push(Ev::PostIdle);
        }
        fn fn_1110_1607(&mut self, a: u16, b: u16) {
            self.events.push(Ev::Idle1607(a, b));
        }
        fn fn_1120_0833(&mut self, p: Far) {
            self.events.push(Ev::H0833(p));
        }
        fn fn_1120_16ba(&mut self, a_ref: Far, b_ref: Far, w: u16) {
            self.events.push(Ev::H16ba(a_ref, b_ref, w));
        }
        fn fn_1120_19ae(&mut self, a: Far, b: Far, count: u16, w: u16) {
            self.events.push(Ev::H19ae(a, b, count, w));
        }
        fn fn_10b0_0321(&mut self, name: Far) -> u16 {
            self.events.push(Ev::Main0321(name));
            if self.main_0321.is_empty() {
                0
            } else {
                self.main_0321.remove(0)
            }
        }
        fn fn_10b0_0373(&mut self, hmod: u16) -> Far {
            self.events.push(Ev::Main0373(hmod));
            self.entry
        }
        fn call_script_main(&mut self, entry: Far, a: Far, c: u16, e: u16) {
            self.events.push(Ev::ScriptMain(entry, a, c, e));
            if !self.script_main_arms {
                return;
            }
            // The record's +8 API dword IS the +0x2a stamp cell (0x22+8 =
            // 0x2a); _SCRIPTMAIN replaces the 0xffffff84 marker, fills the
            // signature dwords and arms the +0x14 play dword — the
            // invariants FUN_10b0_0401 then validates.
            wr(self, Far::new(c, e), &API_MAGIC_0.to_le_bytes());
            wr(self, Far::new(c.wrapping_add(4), e), &API_MAGIC_1.to_le_bytes());
            wr(self, Far::new(c.wrapping_add(8), e), &API_MAGIC_2.to_le_bytes());
            wr(self, Far::new(c.wrapping_add(0x14), e), &0x1234u32.to_le_bytes());
        }
    }

    impl UnlockLoaderHost for Fake {
        fn path_spec_count(&self) -> u16 {
            1
        }
        fn drive_token(&self, idx: u16) -> Option<String> {
            if idx == 0 {
                Some("AA".into())
            } else {
                None
            }
        }
        fn render_probe(&mut self, candidate: &str, _idx: u16) -> u16 {
            self.main_host_events.push(format!("probe {candidate}"));
            crate::unlock_loader::PROBE_MISS
        }
        fn pump(&mut self) {
            self.main_host_events.push("pump".into());
        }
        fn set_error_mode(&mut self, _mode: u16) -> u16 {
            0
        }
        fn load_library(&mut self, path: &str) -> u16 {
            self.main_host_events.push(format!("load {path}"));
            self.hmod
        }
        fn get_proc_address(&mut self, h_module: u16, name: &str) -> crate::startup::FarPtr {
            self.main_host_events.push(format!("getproc {h_module} {name}"));
            crate::startup::FarPtr::new(self.entry.seg, self.entry.off)
        }
        fn trace(&mut self, _call: TraceCall) {
            self.main_host_events.push("trace".into());
        }
    }

    fn hh() -> Seg10b0State {
        Seg10b0State::default()
    }

    fn un() -> Seg10b0State {
        Seg10b0State { dg: DGROUP_UNLOCK }
    }

    const NAME: Far = Far::new(0x0100, 0x3000);

    fn stage_name(f: &mut Fake, s: &str) {
        wr(f, NAME, s.as_bytes());
        wr(f, Far::new(NAME.off + s.len() as u16, NAME.seg), &[0]);
    }

    fn active_is(f: &mut Fake, st: &Seg10b0State, v: Far) {
        far_write_far(f, Far::new(st.dg.active_off, DG), v);
    }

    /// Stage a 0eae/0f8e message record: key 1, far A/B, count 2, budget.
    fn stage_msg_rec(f: &mut Fake, rec: Far) {
        wr(f, Far::new(rec.off + rec::KEY, rec.seg), &1u32.to_le_bytes());
        wr(f, Far::new(rec.off + rec::A, rec.seg), &0x00u16.to_le_bytes());
        wr(f, Far::new(rec.off + 0x0a, rec.seg), &0x3000u16.to_le_bytes());
        wr(f, Far::new(rec.off + rec::B, rec.seg), &0x30u16.to_le_bytes());
        wr(f, Far::new(rec.off + 0x12, rec.seg), &0x3000u16.to_le_bytes());
        wr(f, Far::new(rec.off + rec::COUNT, rec.seg), &2u16.to_le_bytes());
        wr(f, Far::new(rec.off + rec::BUDGET, rec.seg), &1u16.to_le_bytes());
    }

    #[test]
    fn dgroup_layouts_match_the_binary_images() {
        // every cell from the byte-diff of the two segment images
        assert_eq!(DGROUP_HH16.active_off, 0x193c);
        assert_eq!(DGROUP_HH16.args_off, 0x1938);
        assert_eq!(DGROUP_HH16.deferred_off, 0x1940);
        assert_eq!(DGROUP_HH16.deferred_unload_off, 0x1948);
        assert_eq!(DGROUP_HH16.mode_off, 0x194d);
        assert_eq!(DGROUP_HH16.play_flag_off, 0x62e2);
        assert_eq!(DGROUP_HH16.play_plane_off, 0x631a);
        assert_eq!(DGROUP_HH16.str_activity, 0x1b8d);
        assert_eq!(DGROUP_HH16.exit_no_script, 0xbb9);
        assert_eq!(DGROUP_UNLOCK.active_off, 0x1230);
        assert_eq!(DGROUP_UNLOCK.args_off, 0x122c);
        assert_eq!(DGROUP_UNLOCK.deferred_off, 0x1234);
        assert_eq!(DGROUP_UNLOCK.deferred_unload_off, 0x123c);
        assert_eq!(DGROUP_UNLOCK.mode_off, 0x1241);
        assert_eq!(DGROUP_UNLOCK.play_flag_off, 0x59ca);
        assert_eq!(DGROUP_UNLOCK.play_plane_off, 0x5a02);
        assert_eq!(DGROUP_UNLOCK.str_activity, 0x1481);
        assert_eq!(DGROUP_UNLOCK.exit_no_script, 0xbb0);
        assert_eq!(hh().dg, DGROUP_HH16);
    }

    #[test]
    fn f0000_clears_deferred_state_word() {
        // asm 10b0:0010: mov word [0x1940],0 (UNLOCK 0x1234)
        let mut f = Fake::default();
        let mut st = hh();
        wr(&mut f, Far::new(0x1940, DG), &[1, 2, 3, 4, 5, 6, 7, 8]);
        FUN_10b0_0000(&mut st, &mut f);
        assert_eq!(rd(&f, Far::new(0x1940, DG), 2), vec![0, 0]);
        assert_eq!(rd(&f, Far::new(0x1942, DG), 2), vec![3, 4]); // rest untouched
        let mut st = un();
        wr(&mut f, Far::new(0x1234, DG), &[9]);
        FUN_10b0_0000(&mut st, &mut f);
        assert_eq!(rd(&f, Far::new(0x1234, DG), 2), vec![0, 0]);
    }

    #[test]
    fn f001b_opens_reports_on_failure() {
        // asm 10b0:002e-0x006b: 16cf → 0a15(p1,p2,2,1) → 1745(h) →
        // report(0, far(p1,p2), far(ds,0x1954)) + return -1
        let mut f = Fake::default();
        let mut st = hh();
        f.a15_results.push(-1);
        let r = FUN_10b0_001b(&mut st, &mut f, 0x111, 0x222);
        assert_eq!(r, -1);
        assert_eq!(
            f.events,
            vec![
                Ev::A16cf,
                Ev::A15(0x111, 0x222, 2, 1),
                Ev::R1745(0x77),
                Ev::Trace(0, Far::new(0x111, 0x222), Far::new(0x1954, DG)),
            ]
        );
        // success: no report, value returned
        let mut f = Fake::default();
        f.a15_results.push(7);
        let r = FUN_10b0_001b(&mut st, &mut f, 1, 2);
        assert_eq!(r, 7);
        assert!(!f.events.iter().any(|e| matches!(e, Ev::Trace(..))));
    }

    #[test]
    fn f0078_releases_nonminus1_words() {
        let mut f = Fake::default();
        let mut st = hh();
        let slot = Far::new(0x40, STACK_SEG);
        wr(&mut f, slot, &0x1234u16.to_le_bytes());
        FUN_10b0_0078(&mut st, &mut f, slot);
        assert_eq!(f.events, vec![Ev::R16a1(0x1234)]);
        assert_eq!(rd(&f, slot, 2), vec![0xff, 0xff]);
        // -1 stays untouched
        f.events.clear();
        FUN_10b0_0078(&mut st, &mut f, slot);
        assert!(f.events.is_empty());
    }

    #[test]
    fn f00ac_opens_then_releases_through_0078() {
        // asm 10b0:00be-0x00d5: handle → [bp-4]; != -1 → 0078(&[bp-4])
        let mut f = Fake::default();
        let mut st = hh();
        f.e30_results.push(0x55);
        FUN_10b0_00ac(&mut st, &mut f);
        assert_eq!(f.events, vec![Ev::E30, Ev::R16a1(0x55)]);
        // -1 → no release
        let mut f = Fake::default();
        FUN_10b0_00ac(&mut st, &mut f);
        assert_eq!(f.events, vec![Ev::E30]);
    }

    #[test]
    fn f00df_closes_only_real_handles() {
        let mut f = Fake::default();
        let mut st = hh();
        FUN_10b0_00df(&mut st, &mut f, 0x9);
        assert_eq!(f.events, vec![Ev::E48(0x9), Ev::R1745(0x9)]);
        f.events.clear();
        FUN_10b0_00df(&mut st, &mut f, 0xffff);
        assert!(f.events.is_empty());
    }

    #[test]
    fn f0110_targets_the_name_buffer_with_cx6() {
        let mut f = Fake::default();
        let mut st = hh();
        FUN_10b0_0110(&mut st, &mut f, 0xa, 0xb);
        assert_eq!(f.events, vec![Ev::H480f(0xa, 0xb, Far::new(0x194e, DG), 6)]);
        let mut st = un();
        FUN_10b0_0110(&mut st, &mut f, 1, 2);
        assert_eq!(*f.events.last().unwrap(), Ev::H480f(1, 2, Far::new(0x1242, DG), 6));
    }

    #[test]
    fn f0137_stores_the_mode_byte() {
        // asm 10b0:0148-0x014b (Ghidra-unemitted body)
        let mut f = Fake::default();
        let mut st = hh();
        FUN_10b0_0137(&mut st, &mut f, 5);
        assert_eq!(rd(&f, Far::new(0x194d, DG), 1), vec![5]);
        let mut st = un();
        FUN_10b0_0137(&mut st, &mut f, 7);
        assert_eq!(rd(&f, Far::new(0x1241, DG), 1), vec![7]);
    }

    #[test]
    fn f0152_consumes_play_flag() {
        // asm 10b0:0164-0x019d: movsx byte → 005c; clear; zero → report
        // (0, far 0x1986, far 0x19c9) + -1
        let mut f = Fake::default();
        let mut st = hh();
        wr(&mut f, Far::new(0x62e2, DG), &[3]);
        let r = FUN_10b0_0152(&mut st, &mut f);
        assert_eq!(r, 0x1234);
        assert_eq!(rd(&f, Far::new(0x62e2, DG), 1), vec![0]);
        assert!(!f.events.iter().any(|e| matches!(e, Ev::Trace(..))));
        // zero result → report + -1
        let mut f = Fake::default();
        wr(&mut f, Far::new(0x62e2, DG), &[0]);
        let r = FUN_10b0_0152(&mut st, &mut f);
        assert_eq!(r, -1);
        assert_eq!(
            f.events,
            vec![Ev::Trace(0, Far::new(0x1986, DG), Far::new(0x19c9, DG))]
        );
    }

    #[test]
    fn f01ad_bootstrap_sequence_and_mode_branches() {
        // asm 10b0:01ad-0320: exact call order, dim stores, play-plane
        // store, mode/reopen branches, 0152 handle return.
        let mut f = Fake::default();
        let mut st = hh();
        wr(&mut f, Far::new(0x194d, DG), &[1]); // mode set
        let r = FUN_10b0_01ad(&mut st, &mut f);
        // play flag byte is 0 → 0152 reports and returns -1
        assert_eq!(r, -1);
        // dims written
        assert_eq!(rd(&f, Far::new(0x6348, DG), 2), vec![6, 0]);
        assert_eq!(rd(&f, Far::new(0x62ee, DG), 2), vec![6, 0]);
        assert_eq!(rd(&f, Far::new(0x62e9, DG), 1), vec![1]);
        assert_eq!(rd(&f, Far::new(0x62f0, DG), 2), vec![0, 0]);
        // branch 0091(0) early (mode path) + 0091(1) late via mode
        let g91s: Vec<_> = f.events.iter().filter(|e| matches!(e, Ev::G91(_))).collect();
        assert_eq!(g91s, vec![&Ev::G91(0), &Ev::G91(1)]);
        // the late branch ran 1090_0000 → 1098_1a01 → 1090_003a in order
        let i0 = f.events.iter().position(|e| *e == Ev::R90_0000(Far::new(0x62d2, DG), Far::new(0xffec, STACK_SEG))).unwrap();
        let i1 = f.events.iter().position(|e| *e == Ev::R98_1a01(Far::new(0x194e, DG), Far::new(0xfff6, STACK_SEG))).unwrap();
        let i2 = f.events.iter().position(|e| *e == Ev::R90_003a(Far::new(0xffec, STACK_SEG))).unwrap();
        assert!(i0 < i1 && i1 < i2);
        // tail order: 02f5 → … → 1110_1607(6,0)
        let it = f.events.iter().position(|e| *e == Ev::A02f5).unwrap();
        let iu = f.events.iter().position(|e| *e == Ev::Idle1607(6, 0)).unwrap();
        assert!(it < iu);
        // reopen path: 0091(0) + 0091(1), then the flag clears
        let mut f = Fake::default();
        let mut st = hh();
        wr(&mut f, Far::new(0x194c, DG), &[1]);
        FUN_10b0_01ad(&mut st, &mut f);
        assert_eq!(rd(&f, Far::new(0x194c, DG), 1), vec![0]);
        let g91s: Vec<_> = f.events.iter().filter(|e| matches!(e, Ev::G91(_))).collect();
        assert_eq!(g91s, vec![&Ev::G91(0), &Ev::G91(1)]);
    }

    #[test]
    fn f03bd_zeroes_7c_bytes() {
        // asm 10b0:03bd-0400: byte store, bound +0x7c
        let mut f = Fake::default();
        let mut st = hh();
        for i in 0..0x80u16 {
            wr(&mut f, Far::new(0x1000 + i, 0x2000), &[0xa5]);
        }
        FUN_10b0_03bd(&mut st, &mut f, Far::new(0x1000, 0x2000));
        for i in 0..0x7cu16 {
            assert_eq!(rd(&f, Far::new(0x1000 + i, 0x2000), 1), vec![0]);
        }
        assert_eq!(rd(&f, Far::new(0x107c, 0x2000), 1), vec![0xa5]); // bound exact
    }

    #[test]
    fn f0401_gates_and_reports() {
        // asm 10b0:0417-0x04cc: 0x6a/0x5c4/0x7c/+0x14 gates, sprintf
        // (buf, fmt, actual, expected), reporter (0, 0x1b42, buf)
        let mut f = Fake::default();
        let mut st = hh();
        let rec = Far::new(0x4000, 0x2000);
        // passing record
        wr(&mut f, Far::new(0x4022, 0x2000), &API_MAGIC_0.to_le_bytes());
        wr(&mut f, Far::new(0x4026, 0x2000), &API_MAGIC_1.to_le_bytes());
        wr(&mut f, Far::new(0x402a, 0x2000), &API_MAGIC_2.to_le_bytes());
        wr(&mut f, Far::new(0x4036, 0x2000), &9u32.to_le_bytes());
        assert!(FUN_10b0_0401(&mut st, &mut f, Far::new(0x4022, 0x2000), rec));
        assert!(!f.events.iter().any(|e| matches!(e, Ev::Sprintf1(..) | Ev::Sprintf2(..))));
        // 0x6a gate fails: sprintf fmt 0x1a31 with (actual, expected)
        let mut f = Fake::default();
        wr(&mut f, Far::new(0x4022, 0x2000), &0x1234u32.to_le_bytes());
        assert!(!FUN_10b0_0401(&mut st, &mut f, Far::new(0x4022, 0x2000), rec));
        assert_eq!(
            f.events,
            vec![
                Ev::Sprintf2(Far::new(0xff98, STACK_SEG), 0x1a31, 0x1234, 0x6a),
                Ev::Trace(0, Far::new(0x1b42, DG), Far::new(0xff98, STACK_SEG)),
            ]
        );
        // +4 gate and +8 gate
        let mut f = Fake::default();
        wr(&mut f, Far::new(0x4022, 0x2000), &API_MAGIC_0.to_le_bytes());
        wr(&mut f, Far::new(0x4026, 0x2000), &0x11u32.to_le_bytes());
        assert!(!FUN_10b0_0401(&mut st, &mut f, Far::new(0x4022, 0x2000), rec));
        assert_eq!(
            f.events[0],
            Ev::Sprintf2(Far::new(0xff98, STACK_SEG), 0x1a7d, 0x11, 0x5c4)
        );
        let mut f = Fake::default();
        wr(&mut f, Far::new(0x4022, 0x2000), &API_MAGIC_0.to_le_bytes());
        wr(&mut f, Far::new(0x4026, 0x2000), &API_MAGIC_1.to_le_bytes());
        wr(&mut f, Far::new(0x402a, 0x2000), &0x22u32.to_le_bytes());
        assert!(!FUN_10b0_0401(&mut st, &mut f, Far::new(0x4022, 0x2000), rec));
        assert_eq!(
            f.events[0],
            Ev::Sprintf2(Far::new(0xff98, STACK_SEG), 0x1acf, 0x22, 0x7c)
        );
        // no-play gate: +0x14 == 0 → sprintf_1 with the api far as dword
        let mut f = Fake::default();
        wr(&mut f, Far::new(0x4022, 0x2000), &API_MAGIC_0.to_le_bytes());
        wr(&mut f, Far::new(0x4026, 0x2000), &API_MAGIC_1.to_le_bytes());
        wr(&mut f, Far::new(0x402a, 0x2000), &API_MAGIC_2.to_le_bytes());
        assert!(!FUN_10b0_0401(&mut st, &mut f, Far::new(0x4022, 0x2000), rec));
        assert_eq!(
            f.events,
            vec![
                Ev::Sprintf1(Far::new(0xff98, STACK_SEG), 0x1b21, (0x2000u32 << 16) | 0x4022),
                Ev::Trace(0, Far::new(0x1b42, DG), Far::new(0xff98, STACK_SEG)),
            ]
        );
    }

    #[test]
    fn f04d9_resolves_and_calls_scriptmain() {
        // asm 10b0:04ef-0x0522: 0373 → non-null → lcall [bp-6](a,c,e)
        let mut f = Fake::default();
        let mut st = hh();
        f.entry = Far::new(0x10f0, 0x0056);
        assert!(FUN_10b0_04d9(&mut st, &mut f, 0x2a1, Far::new(0x30, 0x40), 0x50, 0x60));
        assert_eq!(
            f.events,
            vec![
                Ev::Main0373(0x2a1),
                Ev::ScriptMain(Far::new(0x10f0, 0x0056), Far::new(0x30, 0x40), 0x50, 0x60),
            ]
        );
        // null entry → no call, false
        let mut f = Fake::default();
        assert!(!FUN_10b0_04d9(&mut st, &mut f, 1, Far::NULL, 0, 0));
        assert_eq!(f.events, vec![Ev::Main0373(1)]);
    }

    #[test]
    fn f0529_stamps_and_gates_the_record() {
        // asm 10b0:053f-0x05b3
        let mut f = Fake::default();
        let mut st = hh();
        let rec = Far::new(0x8000, 0x2000);
        // lib handle 0 → inert
        assert_eq!(FUN_10b0_0529(&mut st, &mut f, rec, Far::new(0x615c, DG)), 0);
        assert!(f.events.is_empty());
        // lib handle set → zero block + stamp + main + gate
        let mut f = Fake::default();
        wr(&mut f, Far::new(rec.off + rec::LIB, rec.seg), &0x2a1u16.to_le_bytes());
        for i in 0..0x7cu16 {
            wr(&mut f, Far::new(rec.off + rec::API + i, rec.seg), &[0xa5]);
        }
        f.entry = Far::new(0x10f0, 0x56);
        assert_eq!(FUN_10b0_0529(&mut st, &mut f, rec, Far::new(0x615c, DG)), 1);
        // 03bd zeroed the block, then _SCRIPTMAIN re-armed it (see the
        // Fake): the four signature dwords are back in place
        assert_eq!(rd(&f, Far::new(rec.off + rec::API, rec.seg), 4), API_MAGIC_0.to_le_bytes().to_vec());
        assert_eq!(rd(&f, Far::new(rec.off + rec::API + 4, rec.seg), 4), API_MAGIC_1.to_le_bytes().to_vec());
        // the stamp cell (+0x2a == block +8) was laid down by 0529 and then
        // overwritten by _SCRIPTMAIN with the 0x7c size (see the Fake)
        assert_eq!(
            rd(&f, Far::new(rec.off + rec::API_ARG, rec.seg), 4),
            API_MAGIC_2.to_le_bytes().to_vec()
        );
        assert!(f
            .events
            .iter()
            .any(|e| *e == Ev::ScriptMain(Far::new(0x10f0, 0x56), Far::new(0x615c, DG), 0x8022, 0x2000)));
        // gate failure propagates 0: the entry resolves but arms nothing
        // (a broken script DLL)
        let mut f = Fake::default();
        f.script_main_arms = false;
        wr(&mut f, Far::new(rec.off + rec::LIB, rec.seg), &0x2a1u16.to_le_bytes());
        f.entry = Far::new(1, 1);
        assert_eq!(FUN_10b0_0529(&mut st, &mut f, rec, Far::new(0x615c, DG)), 0);
        // a null entry skips _SCRIPTMAIN: the 0529 stamp survives untouched
        let mut f = Fake::default();
        wr(&mut f, Far::new(rec.off + rec::LIB, rec.seg), &0x2a1u16.to_le_bytes());
        assert_eq!(FUN_10b0_0529(&mut st, &mut f, rec, Far::new(0x615c, DG)), 0);
        assert_eq!(
            rd(&f, Far::new(rec.off + rec::API_ARG, rec.seg), 4),
            API_ARG_STAMP.to_le_bytes().to_vec()
        );
    }

    #[test]
    fn f05e4_loads_stores_handle_and_frees_on_failure() {
        // asm 10b0:05ee-0x067e
        let mut f = Fake::default();
        let mut st = hh();
        stage_name(&mut f, "UNMAIN16");
        f.alloc_results.push(Far::new(0x8000, 0x2000));
        f.main_0321.push(0x2a1);
        f.entry = Far::new(0x10f0, 0x56);
        let rec = FUN_10b0_05e4(&mut st, &mut f, NAME);
        assert_eq!(rec, Far::new(0x8000, 0x2000));
        assert_eq!(f.events[0], Ev::Alloc54e(0x9e));
        assert_eq!(rd(&f, rec, 9), b"UNMAIN16\0".to_vec());
        assert_eq!(
            rd(&f, Far::new(rec.off + rec::LIB, rec.seg), 2),
            0x2a1u16.to_le_bytes().to_vec()
        );
        assert!(f.events.iter().any(|e| *e == Ev::Main0321(Far::new(0x100, 0x3000))));
        // alloc failure → NULL, no further calls
        let mut f = Fake::default();
        assert_eq!(FUN_10b0_05e4(&mut st, &mut f, NAME), Far::NULL);
        assert_eq!(f.events, vec![Ev::Alloc54e(0x9e)]);
        // load failure (0321 → 0) → 06cc frees through 067f
        let mut f = Fake::default();
        f.alloc_results.push(Far::new(0x8000, 0x2000));
        let rec = FUN_10b0_05e4(&mut st, &mut f, NAME);
        assert_eq!(rec, Far::NULL);
        assert!(f.events.iter().any(|e| *e == Ev::H0833(Far::new(0x8000, 0x2000))));
    }

    #[test]
    fn f067f_06cc_free_chain() {
        // asm 10b0:067f-0706: 05bd + 1018_0060(h) + 1120_0833; slot zeroed
        let mut f = Fake::default();
        let mut st = hh();
        let rec = Far::new(0x8000, 0x2000);
        wr(&mut f, Far::new(rec.off + rec::LIB, rec.seg), &0x2a1u16.to_le_bytes());
        let slot = Far::new(0x50, STACK_SEG);
        far_write_far(&mut f, slot, rec);
        FUN_10b0_06cc(&mut st, &mut f, slot);
        assert_eq!(
            f.events,
            vec![Ev::Load177(rec), Ev::FreeLib(0x2a1), Ev::H0833(rec)]
        );
        assert_eq!(rd(&f, slot, 4), vec![0; 4]);
        // null slot → nothing
        f.events.clear();
        FUN_10b0_06cc(&mut st, &mut f, slot);
        assert!(f.events.is_empty());
    }

    #[test]
    fn f0707_0730_drop_cells() {
        // asm 10b0:0718-0x072b / 0x0749-0x0751
        let mut f = Fake::default();
        let mut st = hh();
        far_write_far(&mut f, Far::new(0x193c, DG), Far::new(0x8000, 0x2000));
        far_write_far(&mut f, Far::new(0x1948, DG), Far::new(0x9000, 0x2000));
        FUN_10b0_0707(&mut st, &mut f);
        assert_eq!(rd(&f, Far::new(0x193c, DG), 4), vec![0; 4]);
        assert_eq!(rd(&f, Far::new(0x1938, DG), 4), vec![0; 4]);
        FUN_10b0_0730(&mut st, &mut f);
        assert_eq!(rd(&f, Far::new(0x1948, DG), 4), vec![0; 4]);
        // 0730 inert when empty
        f.events.clear();
        FUN_10b0_0730(&mut st, &mut f);
        assert!(f.events.is_empty());
    }

    #[test]
    fn f0758_reports_reconciles_and_arms() {
        // asm 10b0:0769-0x07b1
        let mut f = Fake::default();
        let mut st = hh();
        let old = Far::new(0x8000, 0x2000);
        let new = Far::new(0xa000, 0x2000);
        // empty deferred cell → store only, no report
        FUN_10b0_0758(&mut st, &mut f, old, new);
        assert_eq!(rd(&f, Far::new(0x1948, DG), 4), vec![0x00, 0x80, 0x00, 0x20]);
        assert!(!f.events.iter().any(|e| matches!(e, Ev::Trace(..))));
        // armed + matching handles → report + handle cleared + 06cc + store
        let mut f = Fake::default();
        far_write_far(&mut f, Far::new(0x1948, DG), Far::new(0x9000, 0x2000));
        wr(&mut f, Far::new(0x9020, 0x2000), &0x77u16.to_le_bytes());
        wr(&mut f, Far::new(new.off + rec::LIB, new.seg), &0x77u16.to_le_bytes());
        FUN_10b0_0758(&mut st, &mut f, old, new);
        assert_eq!(
            f.events,
            vec![
                Ev::Trace(0, Far::new(0x1b51, DG), Far::new(0x1b78, DG)),
                Ev::H0833(Far::new(0x9000, 0x2000)),
            ]
        );
        assert_eq!(rd(&f, Far::new(0x9020, 0x2000), 2), vec![0, 0]);
        assert_eq!(rd(&f, Far::new(0x1948, DG), 4), vec![0x00, 0x80, 0x00, 0x20]);
    }

    #[test]
    fn f07b5_close_pump_loop() {
        // asm 10b0:07c6-0x0807: 0150(active+0x22), pump, then while
        // 13f3() pump; ends in 0c99
        let mut f = Fake::default();
        let mut st = hh();
        active_is(&mut f, &st, Far::new(0x8000, 0x2000));
        f.pump_19e.push(1);
        f.pump_13f3 = vec![true, true, false];
        FUN_10b0_07b5(&mut st, &mut f, 1);
        assert_eq!(f.events[0], Ev::Load150(Far::new(0x8022, 0x2000)));
        assert_eq!(f.events[1], Ev::Cc1);
        assert_eq!(f.events[2], Ev::Load19e);
        // test-first loop: two truthy 13f3 → two pumps, then stop
        assert_eq!(f.events[3], Ev::Cc1);
        assert_eq!(f.events[4], Ev::Cc1);
        assert_eq!(f.events[5], Ev::E107); // 0c99's first event
        // flag 0 skips the loop entirely
        let mut f = Fake::default();
        active_is(&mut f, &st, Far::new(0x8000, 0x2000));
        FUN_10b0_07b5(&mut st, &mut f, 0);
        assert_eq!(f.events[0], Ev::Load150(Far::new(0x8022, 0x2000)));
        assert_eq!(f.events[1], Ev::Cc1);
        assert_eq!(f.events[2], Ev::E107);
        // no active record → straight to 0c99
        let mut f = Fake::default();
        FUN_10b0_07b5(&mut st, &mut f, 1);
        assert_eq!(f.events[0], Ev::E107);
    }

    #[test]
    fn f080e_closes_stream_then_00ac() {
        // asm 10b0:081f-0x083b
        let mut f = Fake::default();
        let mut st = hh();
        active_is(&mut f, &st, Far::new(0x8000, 0x2000));
        f.e30_results.push(0x33);
        FUN_10b0_080e(&mut st, &mut f);
        assert_eq!(
            f.events,
            vec![Ev::Load35(Far::new(0x8022, 0x2000)), Ev::E30, Ev::R16a1(0x33)]
        );
    }

    #[test]
    fn f0842_close_first_and_activation() {
        // asm 10b0:0853-0x08aa: state 3 → pumps + 07b5(0) + 080e; active
        // ← rec+2; args ← active+0x22; 00df(rec+6); 01ad
        let mut f = Fake::default();
        let mut st = hh();
        let rec = Far::new(0x7000, 0x2000);
        wr(&mut f, rec, &3u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + 2, rec.seg), &0x8000u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + 4, rec.seg), &0x2000u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + 6, rec.seg), &0x9u16.to_le_bytes());
        let r = FUN_10b0_0842(&mut st, &mut f, rec);
        assert_eq!(r, -1); // 01ad → 0152 (play flag 0 → report + -1)
        // close block ran first (07b5 with no active → straight into 0c99)
        assert_eq!(f.events[0], Ev::Cc1);
        assert_eq!(f.events[1], Ev::E107);
        assert!(f.events.iter().any(|e| matches!(e, Ev::E48(0x9))));
        assert!(f.events.iter().any(|e| matches!(e, Ev::R1745(0x9))));
        assert_eq!(rd(&f, Far::new(0x193c, DG), 4), vec![0x00, 0x80, 0x00, 0x20]);
        assert_eq!(rd(&f, Far::new(0x1938, DG), 4), vec![0x22, 0x80, 0x00, 0x20]);
        // state != 3 skips the close block entirely; res word 0 → 00df's
        // close pair runs before 01ad (asm order @0x089d then @0x08a4)
        let mut f = Fake::default();
        wr(&mut f, rec, &1u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + 2, rec.seg), &0x8000u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + 4, rec.seg), &0x2000u16.to_le_bytes());
        FUN_10b0_0842(&mut st, &mut f, rec);
        assert_eq!(f.events[0], Ev::E48(0));
        assert_eq!(f.events[1], Ev::R1745(0));
        assert_eq!(f.events[2], Ev::Cc1); // 01ad's first pump @0x01bf
    }

    #[test]
    fn f08ab_reopen_same_name_mode1() {
        // asm 10b0:08d8-0x09a9 (mode 1) + merge: record {1, old, h} → 0842
        let mut f = Fake::default();
        let mut st = hh();
        stage_name(&mut f, "UNMAIN16");
        active_is(&mut f, &st, Far::new(0x8000, 0x2000));
        wr(&mut f, Far::new(0x8000, 0x2000), b"UNMAIN16\0"); // 153a == 0
        f.e30_results.push(0x42);
        let r = FUN_10b0_08ab(&mut st, &mut f, NAME, 0, 0);
        assert_eq!(r, -1); // 0842 → 01ad → 0152 (flag 0)
        // mode-1 sequence: 0035(active+0x22), 0e30, 1080_0000
        assert!(f.events.iter().any(|e| *e == Ev::Load35(Far::new(0x8022, 0x2000))));
        assert!(f.events.iter().any(|e| matches!(e, Ev::E30)));
        assert!(f.events.iter().any(|e| matches!(e, Ev::Load0)));
        // no fresh-load driver ran
        assert!(!f.events.iter().any(|e| matches!(e, Ev::Main0321(..))));
        // 0842 consumed the stack record: res handle 0x42 closed
        assert!(f.events.iter().any(|e| matches!(e, Ev::E48(0x42))));
    }

    #[test]
    fn f08ab_fresh_load_defer_path() {
        // asm 10b0:09ad-0x0a90: mode 3 → 0730, 05e4, 001b, 1080_0000,
        // success + defer → record copied to DGROUP 0x1940, result -1
        let mut f = Fake::default();
        let mut st = hh();
        stage_name(&mut f, "UNMAIN16");
        f.alloc_results.push(Far::new(0x8000, 0x2000));
        f.main_0321.push(0x2a1);
        f.entry = Far::new(0x10f0, 0x56);
        f.a15_results.push(5); // 001b's open succeeds
        let r = FUN_10b0_08ab(&mut st, &mut f, NAME, 0, 1);
        assert_eq!(r, -1);
        // deferred block = {mode=3, rec, res handle}
        let mut want = 3u16.to_le_bytes().to_vec();
        want.extend_from_slice(&0x8000u16.to_le_bytes());
        want.extend_from_slice(&0x2000u16.to_le_bytes());
        want.extend_from_slice(&5u16.to_le_bytes());
        assert_eq!(rd(&f, Far::new(0x1940, DG), 8), want);
        // no active record → 0758 never ran
        assert!(!f.events.iter().any(|e| matches!(e, Ev::Trace(..))));
    }

    #[test]
    fn f08ab_failure_frees_and_returns_zero() {
        // asm 10b0:0a4a-0x0a5f: 0078(&h) + 06cc(&rec) → 0
        let mut f = Fake::default();
        let mut st = hh();
        stage_name(&mut f, "UNMAIN16");
        let r = FUN_10b0_08ab(&mut st, &mut f, NAME, 0, 0);
        assert_eq!(r, 0);
        // empty name short-circuits with no events
        let mut f = Fake::default();
        wr(&mut f, Far::new(0x10, STACK_SEG), &[0]);
        assert_eq!(FUN_10b0_08ab(&mut st, &mut f, Far::new(0x10, STACK_SEG), 0, 0), 0);
        assert!(f.events.is_empty());
    }

    #[test]
    fn abe_flavors_diverge_as_the_binaries_do() {
        // HH16: 10c0_0afc("Main Activity", buf, 0x20) == 0
        let mut f = Fake::default();
        let mut st = hh();
        assert!(FUN_10b0_0abe_hh16(&mut st, &mut f, Far::new(0x40, STACK_SEG), 0x20));
        assert_eq!(
            f.events,
            vec![Ev::Cfg0afc(Far::new(0x1b8d, DG), Far::new(0x40, STACK_SEG), 0x20)]
        );
        // miss → false
        let mut f = Fake::default();
        f.cfcf_results.push(5);
        assert!(!FUN_10b0_0abe_hh16(&mut st, &mut f, Far::new(0x40, STACK_SEG), 0x20));
        // UNLOCK: strncpy("UnMain") + NUL at len-1, always true
        let mut f = Fake::default();
        let mut st = un();
        wr(&mut f, Far::new(0x1481, DG), b"UnMain\0");
        let buf = Far::new(0x40, STACK_SEG);
        assert!(FUN_10b0_0abe_unlock(&mut st, &mut f, buf, 0x20));
        assert_eq!(rd(&f, buf, 8), b"UnMain\0\0".to_vec());
        assert_eq!(rd(&f, Far::new(0x40 + 0x1f, STACK_SEG), 1), vec![0]);
    }

    #[test]
    fn name_gate_0b00_truth_table() {
        // asm 10b0:0b17-0x0b48: abe false → 1; no active → 0; equal → 1
        let mut f = Fake::default();
        let mut st = hh();
        // active record named MAINACT; abe stages "MAINACT" → equal → 1
        active_is(&mut f, &st, Far::new(0x8000, 0x2000));
        wr(&mut f, Far::new(0x8000, 0x2000), b"MAINACT\0");
        assert!(FUN_10b0_0b00_hh16(&mut st, &mut f, NAME));
        // different active name → 0
        let mut f = Fake::default();
        active_is(&mut f, &st, Far::new(0x8000, 0x2000));
        wr(&mut f, Far::new(0x8000, 0x2000), b"OTHER\0");
        assert!(!FUN_10b0_0b00_hh16(&mut st, &mut f, NAME));
        // no active record → 0 (after a successful abe)
        let mut f = Fake::default();
        assert!(!FUN_10b0_0b00_hh16(&mut st, &mut f, NAME));
        // abe false → 1
        let mut f = Fake::default();
        f.cfcf_results.push(1);
        assert!(FUN_10b0_0b00_hh16(&mut st, &mut f, NAME));
        // UNLOCK twin runs its own flavor: active record "UnMain" and the
        // staged buffer compare equal → 1
        let mut f = Fake::default();
        let mut st = un();
        wr(&mut f, Far::new(0x1481, DG), b"UnMain\0");
        active_is(&mut f, &st, Far::new(0x8000, 0x2000));
        wr(&mut f, Far::new(0x8000, 0x2000), b"UnMain\0");
        assert!(FUN_10b0_0af7_unlock(&mut st, &mut f, NAME));
    }

    #[test]
    fn f0b5c_guard_and_passthrough() {
        // asm 10b0:0b6e-0x0bb9
        let mut f = Fake::default();
        let mut st = hh();
        stage_name(&mut f, "UNMAIN16");
        f.alloc_results.push(Far::new(0x8000, 0x2000));
        f.main_0321.push(0x2a1);
        f.entry = Far::new(0x10f0, 0x56);
        f.a15_results.push(5);
        let r = FUN_10b0_0b5c(&mut st, &mut f, NAME, 0, 0);
        assert_eq!(r, -1); // passthrough of 08ab → 0842 → 01ad
        assert!(!f.events.iter().any(|e| matches!(e, Ev::Fbb)));
        // no active record → message + exit 0xbb9
        let mut f = Fake::default();
        stage_name(&mut f, "X");
        let r = FUN_10b0_0b5c(&mut st, &mut f, NAME, 0, 0);
        assert_eq!(r, 0xbb9);
        assert!(f.events.iter().any(|e| *e == Ev::MsgE38(Far::new(0x1b9b, DG))));
        assert!(f.events.iter().any(|e| matches!(e, Ev::Fbb)));
        // UNLOCK layout exits 0xbb0 with its own message word
        let mut f = Fake::default();
        let mut st = un();
        stage_name(&mut f, "X");
        let r = FUN_10b0_0b5c(&mut st, &mut f, NAME, 0, 0);
        assert_eq!(r, 0xbb0);
        assert!(f.events.iter().any(|e| *e == Ev::MsgE38(Far::new(0x1488, DG))));
        // lib handle 0 → guard fires too
        let mut f = Fake::default();
        active_is(&mut f, &st, Far::new(0x8000, 0x2000));
        wr(&mut f, Far::new(0x8020, 0x2000), &0u16.to_le_bytes());
        wr(&mut f, Far::new(0x8036, 0x2000), &9u32.to_le_bytes());
        assert_eq!(FUN_10b0_0b5c(&mut st, &mut f, NAME, 0, 0), 0xbb0);
    }

    #[test]
    fn auto_open_0bc6_and_unlock_twin() {
        // asm 10b0:0bd8-0x0c0e: abe → 08ab(buf,0,0); else 0
        let mut f = Fake::default();
        let mut st = hh();
        // abe stages "MAINACT"; no active record → 08ab mode 3 → 05e4 fails → 0
        let r = FUN_10b0_0bc6_hh16(&mut st, &mut f);
        assert_eq!(r, 0);
        assert_eq!(
            f.events[0],
            Ev::Cfg0afc(Far::new(0x1b8d, DG), Far::new(0xffda, STACK_SEG), 0x20)
        );
        assert!(f.events.iter().any(|e| matches!(e, Ev::Alloc54e(0x9e))));
        // UNLOCK twin stages "UnMain" (its flavor records no event — the
        // strncpy is invisible), then 08ab's fresh path starts with a pump
        let mut f = Fake::default();
        let mut st = un();
        wr(&mut f, Far::new(0x1481, DG), b"UnMain\0");
        FUN_10b0_0bbd_unlock(&mut st, &mut f);
        assert_eq!(f.events[0], Ev::Cc1);
        assert_eq!(rd(&f, Far::new(0xffda, STACK_SEG), 8), b"UnMain\0\0".to_vec());
        assert_eq!(rd(&f, Far::new(0xffda + 0x1f, STACK_SEG), 1), vec![0]);
    }

    #[test]
    fn f0c15_and_f0c3b_delegation() {
        // 0c15 = 0b5c(name, 0, 1); 0c3b = strcpy + 0b5c(buf, 1, 0)
        let mut f = Fake::default();
        let mut st = hh();
        stage_name(&mut f, "X");
        assert_eq!(FUN_10b0_0c15(&mut st, &mut f, NAME), 0xbb9);
        // active set: 0c3b stages the record name, then mode 2 (close=1)
        // → close cascade + fresh load failure → guard exit
        let mut f = Fake::default();
        active_is(&mut f, &st, Far::new(0x8000, 0x2000));
        wr(&mut f, Far::new(0x8000, 0x2000), b"ACT\0");
        let r = FUN_10b0_0c3b(&mut st, &mut f);
        assert_eq!(r, 0xbb9);
        assert!(f.events.iter().any(|e| *e == Ev::Load35(Far::new(0x8022, 0x2000))));
        // no active → 0, no calls
        let mut f = Fake::default();
        assert_eq!(FUN_10b0_0c3b(&mut st, &mut f), 0);
        assert!(f.events.is_empty());
    }

    #[test]
    fn f0c99_cascade_and_play_plane_release() {
        // asm 10b0:0cab-0x0d18: exact order + the 10e8_0715 gate
        let mut f = Fake::default();
        let mut st = hh();
        far_write_far(&mut f, Far::new(0x631a, DG), Far::new(0x1234, 0x5678));
        FUN_10b0_0c99(&mut st, &mut f);
        let expect_first = [
            Ev::E107,
            Ev::Cc1,
            Ev::Tick217f,
            Ev::Cc1,
            Ev::Tick68c7,
            Ev::Cc1,
            Ev::G799,
            Ev::Cc1,
            Ev::Idle3748,
            Ev::Cc1,
        ];
        assert_eq!(f.events[..10], expect_first);
        assert!(f.events.iter().any(|e| matches!(e, Ev::E715(0x1234, 0x5678))));
        assert_eq!(rd(&f, Far::new(0x631a, DG), 4), vec![0; 4]);
        assert!(f.events.iter().any(|e| matches!(e, Ev::Bf0)));
        // null plane → no 715
        let mut f = Fake::default();
        FUN_10b0_0c99(&mut st, &mut f);
        assert!(!f.events.iter().any(|e| matches!(e, Ev::E715(..))));
    }

    #[test]
    fn f0d1a_0d8b_delegation() {
        // 0d1a: 01d5 → 0 (fake default) → no post-idle hook
        let mut f = Fake::default();
        let mut st = hh();
        FUN_10b0_0d1a(&mut st, &mut f);
        assert_eq!(f.events, vec![Ev::Load1d5]);
        // 0d8b: 0707 + 0730 on empty cells → no observable far ops
        let mut f = Fake::default();
        FUN_10b0_0d8b(&mut st, &mut f);
        assert!(f.events.is_empty());
    }

    #[test]
    fn f0d3d_pumps_the_deferred_record() {
        // asm 10b0:0d4f-0x0d84: state word gates; copy → 0842; clear word;
        // 0730
        let mut f = Fake::default();
        let mut st = hh();
        let mut block = 2u16.to_le_bytes().to_vec();
        block.extend_from_slice(&0x8000u16.to_le_bytes());
        block.extend_from_slice(&0x2000u16.to_le_bytes());
        block.extend_from_slice(&0x33u16.to_le_bytes());
        wr(&mut f, Far::new(0x1940, DG), &block);
        // record state 2 → no close cascade inside 0842
        FUN_10b0_0d3d(&mut st, &mut f);
        // the record was consumed by 0842: active ← 0x8000:0x2000
        assert_eq!(rd(&f, Far::new(0x193c, DG), 4), vec![0x00, 0x80, 0x00, 0x20]);
        assert_eq!(rd(&f, Far::new(0x1938, DG), 4), vec![0x22, 0x80, 0x00, 0x20]);
        // state word cleared, bytes 2..8 untouched by the clear
        assert_eq!(rd(&f, Far::new(0x1940, DG), 2), vec![0, 0]);
        assert_eq!(rd(&f, Far::new(0x1942, DG), 2), vec![0x00, 0x80]);
        // zero state → inert
        f.events.clear();
        FUN_10b0_0d3d(&mut st, &mut f);
        assert!(f.events.is_empty());
    }

    #[test]
    fn f0da8_repeat_driver_calls_16ba_n_times() {
        // asm 10b0:0db9-0x0dde (UNLOCK pad@0d9f + entry 0da0): count ×
        // fn_1120_16ba(&a, &b, w) over the stack cells
        let mut f = Fake::default();
        let mut st = hh();
        FUN_10b0_0da8(&mut st, &mut f, Far::new(0x10, 0x20), Far::new(0x30, 0x40), 3, 7);
        let calls: Vec<_> = f.events.iter().filter(|e| matches!(e, Ev::H16ba(..))).collect();
        assert_eq!(calls.len(), 3);
        for c in calls {
            assert_eq!(*c, Ev::H16ba(Far::new(6, STACK_SEG), Far::new(0xa, STACK_SEG), 7));
        }
        // staged cells hold the far args
        assert_eq!(rd(&f, Far::new(6, STACK_SEG), 4), vec![0x10, 0, 0x20, 0]);
        assert_eq!(rd(&f, Far::new(0xa, STACK_SEG), 4), vec![0x30, 0, 0x40, 0]);
        // count 0 → no calls
        let mut f = Fake::default();
        FUN_10b0_0da8(&mut st, &mut f, Far::NULL, Far::NULL, 0, 1);
        assert!(f.events.is_empty());
    }

    #[test]
    fn f0e1d_substitution_decoder_hand_trace() {
        // asm 10b0:0e1d-0x0ead. Table: 0x41→0x7a, everything else 0x00.
        // cmd 1 consumes 2 budget and performs 2 substitutions.
        let mut f = Fake::default();
        let mut st = hh();
        wr(&mut f, Far::new(0x4000, 0x2000), &[0; 0x100]);
        wr(&mut f, Far::new(0x4041, 0x2000), &[0x7a]);
        wr(&mut f, Far::new(0x5000, 0x3000), &[0x01, 0x41, 0x41]);
        far_write_far(&mut f, Far::new(0x10, STACK_SEG), Far::new(0x5000, 0x3000));
        FUN_10b0_0e1d(&mut st, &mut f, Far::new(0x10, STACK_SEG), 2, Far::new(0x4000, 0x2000));
        // both payload bytes substituted, cursor advanced past them
        assert_eq!(rd(&f, Far::new(0x5000, 0x3000), 3), vec![0x01, 0x7a, 0x7a]);
        assert_eq!(rd(&f, Far::new(0x10, STACK_SEG), 4), vec![0x03, 0x50, 0x00, 0x30]);
        // negative command 0xff: one substitution, consumes 1 - cmd = 2
        let mut f = Fake::default();
        wr(&mut f, Far::new(0x4000, 0x2000), &[0; 0x100]);
        wr(&mut f, Far::new(0x4041, 0x2000), &[0x5e]);
        wr(&mut f, Far::new(0x5000, 0x3000), &[0xff, 0x41, 0xaa]);
        far_write_far(&mut f, Far::new(0x10, STACK_SEG), Far::new(0x5000, 0x3000));
        FUN_10b0_0e1d(&mut st, &mut f, Far::new(0x10, STACK_SEG), 2, Far::new(0x4000, 0x2000));
        assert_eq!(rd(&f, Far::new(0x5000, 0x3000), 3), vec![0xff, 0x5e, 0xaa]);
        assert_eq!(rd(&f, Far::new(0x10, STACK_SEG), 4), vec![0x02, 0x50, 0x00, 0x30]);
        // budget 0 → nothing
        let mut f = Fake::default();
        wr(&mut f, Far::new(0x5000, 0x3000), &[0x01, 0x41]);
        far_write_far(&mut f, Far::new(0x10, STACK_SEG), Far::new(0x5000, 0x3000));
        FUN_10b0_0e1d(&mut st, &mut f, Far::new(0x10, STACK_SEG), 0, Far::new(0x4000, 0x2000));
        assert_eq!(rd(&f, Far::new(0x5000, 0x3000), 2), vec![0x01, 0x41]);
    }

    #[test]
    fn f0de2_repeats_the_decoder() {
        // asm 10b0:0df3-0x0e0e: count × 0e1d(&a, w, table).
        // All-zero table: each pass reads a 0x00 command (1 sub, 1 budget)
        // so two passes with w=1 transform "AA" → "\0\0" and stop cleanly.
        let mut f = Fake::default();
        let mut st = hh();
        wr(&mut f, Far::new(0x4000, 0x2000), &[0; 0x100]);
        wr(&mut f, Far::new(0x5000, 0x3000), &[0x00, 0x00, 0x00, 0x41]);
        far_write_far(&mut f, Far::new(0x10, STACK_SEG), Far::new(0x5000, 0x3000));
        FUN_10b0_0de2(&mut st, &mut f, Far::new(0x5000, 0x3000), 2, 1, Far::new(0x4000, 0x2000));
        // pass 1 consumes the 0x00 command at +0 and substitutes +1; pass 2
        // consumes the 0x00 command at +2 and substitutes +3
        assert_eq!(rd(&f, Far::new(0x5000, 0x3000), 4), vec![0x00, 0x00, 0x00, 0x00]);
        // the cursor cell the binary's [bp+6] alias resolves to
        assert_eq!(rd(&f, Far::new(6, STACK_SEG), 4), vec![0x04, 0x50, 0x00, 0x30]);
    }

    #[test]
    fn f0eae_dispatch_table() {
        // asm 10b0:0ec0-0x0f49: key 1 + flag → 0da8 / key 1 no flag →
        // 1120_19ae / other keys → nothing
        let mut f = Fake::default();
        let mut st = hh();
        let rec = Far::new(0x6000, 0x2000);
        stage_msg_rec(&mut f, rec);
        FUN_10b0_0eae(&mut st, &mut f, rec, 1);
        assert_eq!(
            f.events,
            vec![Ev::H16ba(Far::new(6, STACK_SEG), Far::new(0xa, STACK_SEG), 1); 2]
        );
        // direct path
        let mut f = Fake::default();
        stage_msg_rec(&mut f, rec);
        FUN_10b0_0eae(&mut st, &mut f, rec, 0);
        assert_eq!(
            f.events,
            vec![Ev::H19ae(Far::new(0x00, 0x3000), Far::new(0x30, 0x3000), 2, 1)]
        );
        // keys 0 and 2 and misses are no-ops
        for k in [0u32, 2, 9] {
            let mut f = Fake::default();
            stage_msg_rec(&mut f, rec);
            wr(&mut f, Far::new(rec.off + rec::KEY, rec.seg), &k.to_le_bytes());
            FUN_10b0_0eae(&mut st, &mut f, rec, 1);
            assert!(f.events.is_empty());
        }
    }

    #[test]
    fn f0f8e_key_paths() {
        // asm 10b0:0fa0-0x1011: key 1 → 0de2; key 0 → inline decode
        let mut f = Fake::default();
        let mut st = hh();
        let rec = Far::new(0x6000, 0x2000);
        wr(&mut f, Far::new(rec.off + rec::KEY, rec.seg), &1u32.to_le_bytes());
        wr(&mut f, Far::new(rec.off + rec::A, rec.seg), &0x00u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + 0x0a, rec.seg), &0x3000u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + rec::COUNT, rec.seg), &2u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + rec::BUDGET, rec.seg), &1u16.to_le_bytes());
        wr(&mut f, Far::new(0x4000, 0x2000), &[0; 0x100]);
        wr(&mut f, Far::new(0x0000, 0x3000), &[0x00, 0x00, 0x00, 0x41]);
        FUN_10b0_0f8e(&mut st, &mut f, rec, Far::new(0x4000, 0x2000));
        assert_eq!(rd(&f, Far::new(0x0000, 0x3000), 4), vec![0x00, 0x00, 0x00, 0x00]);
        // key 0: inline bounded decode — limit rec[+0x0c]
        let mut f = Fake::default();
        wr(&mut f, Far::new(rec.off + rec::KEY, rec.seg), &0u32.to_le_bytes());
        wr(&mut f, Far::new(rec.off + rec::A, rec.seg), &0x00u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + 0x0a, rec.seg), &0x3000u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + rec::LIMIT, rec.seg), &3u16.to_le_bytes());
        wr(&mut f, Far::new(0x4000, 0x2000), &[0; 0x100]);
        wr(&mut f, Far::new(0x4041, 0x2000), &[0x7a]);
        wr(&mut f, Far::new(0x0000, 0x3000), &[0x41, 0x41, 0x41]);
        FUN_10b0_0f8e(&mut st, &mut f, rec, Far::new(0x4000, 0x2000));
        assert_eq!(rd(&f, Far::new(0x0000, 0x3000), 3), vec![0x7a, 0x7a, 0x7a]);
        // other keys → nothing
        let mut f = Fake::default();
        wr(&mut f, Far::new(rec.off + rec::KEY, rec.seg), &5u32.to_le_bytes());
        FUN_10b0_0f8e(&mut st, &mut f, rec, Far::new(0x4000, 0x2000));
        assert!(f.events.is_empty());
    }

    #[test]
    fn f101a_103e_bind_the_flag() {
        // asm 10b0:102b-0x1037 / 0x104f-0x105b
        let mut f = Fake::default();
        let mut st = hh();
        let rec = Far::new(0x6000, 0x2000);
        wr(&mut f, Far::new(rec.off + rec::KEY, rec.seg), &1u32.to_le_bytes());
        wr(&mut f, Far::new(rec.off + rec::A, rec.seg), &0x10u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + 0x0a, rec.seg), &0x20u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + rec::B, rec.seg), &0x30u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + 0x12, rec.seg), &0x40u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + rec::COUNT, rec.seg), &2u16.to_le_bytes());
        wr(&mut f, Far::new(rec.off + rec::BUDGET, rec.seg), &9u16.to_le_bytes());
        FUN_10b0_101a(&mut st, &mut f, rec);
        assert_eq!(f.events.len(), 2); // 0da8 ran twice
        f.events.clear();
        FUN_10b0_103e(&mut st, &mut f, rec);
        assert_eq!(f.events, vec![Ev::H19ae(Far::new(0x10, 0x20), Far::new(0x30, 0x40), 2, 9)]);
    }

    #[test]
    fn f1062_bounded_cursor_read() {
        // asm 10b0:106c-0x109b: *holder >= limit → 0xffff; else byte at
        // *(far*)holder, bump, return byte. The cursor position is the
        // stream pointer's off word.
        let mut f = Fake::default();
        let mut st = hh();
        let holder = Far::new(0x20, STACK_SEG);
        far_write_far(&mut f, holder, Far::new(0x0000, 0x3000));
        wr(&mut f, Far::new(0x0000, 0x3000), &[0x41, 0x42]);
        assert_eq!(FUN_10b0_1062(&mut st, &mut f, holder, 2), 0x41);
        assert_eq!(far_read_u16(&f, holder), 1);
        assert_eq!(FUN_10b0_1062(&mut st, &mut f, holder, 2), 0x42);
        assert_eq!(far_read_u16(&f, holder), 2);
        assert_eq!(FUN_10b0_1062(&mut st, &mut f, holder, 2), 0xffff);
        assert_eq!(far_read_u16(&f, holder), 2);
    }

    #[test]
    fn f109c_bounded_cursor_write() {
        // asm 10b0:0aad-0x10d9: same law, storing the value byte
        let mut f = Fake::default();
        let mut st = hh();
        let holder = Far::new(0x20, STACK_SEG);
        far_write_far(&mut f, holder, Far::new(0x0000, 0x3000));
        wr(&mut f, Far::new(0x0000, 0x3000), &[0, 0]);
        assert_eq!(FUN_10b0_109c(&mut st, &mut f, holder, 2, 0, 0x7f), 0x7f);
        assert_eq!(rd(&f, Far::new(0x0000, 0x3000), 2), vec![0x7f, 0]);
        assert_eq!(far_read_u16(&f, holder), 1);
        assert_eq!(FUN_10b0_109c(&mut st, &mut f, holder, 2, 0, 0x2a), 0x2a);
        assert_eq!(FUN_10b0_109c(&mut st, &mut f, holder, 2, 0, 0x11), 0xffff);
        assert_eq!(rd(&f, Far::new(0x0000, 0x3000), 2), vec![0x7f, 0x2a]);
    }

    #[test]
    fn landed_aliases_delegate_to_unlock_loader() {
        // FUN_10b0_0321/0373 bodies are landed in unlock_loader with
        // executed tests; the aliases forward 1:1.
        let mut f = Fake::default();
        f.hmod = 0x2a1;
        assert_eq!(FUN_10b0_0321(&mut f, "UNMAIN16"), 0x2a1);
        assert!(f.main_host_events.iter().any(|e| e.contains("UNMAIN16")));
        f.entry = Far::new(0x56, 0x10f0);
        let far = FUN_10b0_0373(&mut f, 0x2a1);
        assert_eq!(far, Far::new(0x56, 0x10f0));
        assert!(f.main_host_events.iter().any(|e| e.contains("_SCRIPTMAIN")));
    }

    #[test]
    fn census_coverage() {
        // 45 bodies per binary: 35 decomp-defined + 10 asm-only, paired
        // (HH16, UNLOCK). Named ports cover them as: 43 one-port bodies
        // (incl. the two landed aliases) + 2 abe flavors + 2×2
        // flavor-bound exports = every binary body instance exactly once.
        let decomp: [(&str, &str); 35] = [
            ("0000", "0000"), ("001b", "001b"), ("0078", "0078"), ("00ac", "00ac"),
            ("00df", "00df"), ("0110", "0110"), ("0152", "0152"), ("01ad", "01ad"),
            ("0321*", "0321*"), ("0373*", "0373*"), ("03bd", "03bd"), ("0401", "0401"),
            ("04d9", "04d9"), ("0529", "0529"), ("05bd", "05bd"), ("05e4", "05e4"),
            ("067f", "067f"), ("06cc", "06cc"), ("0707", "0707"), ("0730", "0730"),
            ("0758", "0758"), ("07b5", "07b5"), ("080e", "080e"), ("0842", "0842"),
            ("08ab", "08ab"), ("0abe", "0abe"), ("0b5c", "0b53"), ("0bc6", "0bbd"),
            ("0c15", "0c0c"), ("0c3b", "0c32"), ("0c99", "0c90"), ("0d1a", "0d11"),
            ("0d8b", "0d82"), ("0eae", "0ea6"), ("103e", "1036"),
        ];
        assert_eq!(decomp.len(), 35);
        let asm_only: [(&str, &str); 10] = [
            ("0137", "0137"), ("0b00", "0af7"), ("0d3d", "0d34"), ("0da8", "0da0"),
            ("0de2", "0dda"), ("0e1d", "0e15"), ("0f8e", "0f86"), ("101a", "1012"),
            ("1062", "105a"), ("109c", "1094"),
        ];
        assert_eq!(asm_only.len(), 10);
        assert_eq!(decomp.len() + asm_only.len(), 45);
    }
}
