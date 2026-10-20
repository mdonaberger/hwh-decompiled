//! hwh-host::hh16_1020_1018 — HH16.EXE + UNLOCK.EXE seg 1020 (the uncovered
//! remainder: idle-pump wrapper, per-thing invalidate sweep, script switch,
//! the ring-list dispose family, and the qwave block-done helpers) and
//! seg 1018 (the cursor save/set/restore family plus small accessors),
//! ported 1:1 from `decomp/hh16_raw.c` and `decomp/unlock_raw.c`.
//!
//! HH16 and UNLOCK carry instruction-identical code for both segments: the
//! streams align offset-for-offset (seg 1020 tails shift by exactly +0x128
//! in UNLOCK; seg 1018 offsets are identical), and the offset-normalized
//! diff of the full ported ranges (671 aligned offsets) differs ONLY in
//! DGROUP-immediate operands and near-call displacement encodings. Every
//! body below is therefore ported ONCE citing both decomp files; DGROUP
//! cells are named by their HH16 offset with the UNLOCK twin in the doc.
//!
//! # Segment mapping (this lane's asm ground truth)
//!
//! `tools/dis_ne.py`'s pinned table key is `"HH16.exe"`, which does not
//! match the on-disk `HH16.EXE` basename, so HH16 runs resolve the table
//! through the fallback probe: table rel **0x30**, runtime base **3**
//! (cite = `0x1000 + 8*(row − 3)`). UNLOCK pins exactly (rel **0x20**,
//! base **5**). Verified pins for this lane:
//!
//! * HH16 cite 1020 → NE row 7 (file 0xea00, len 0x3d49): the landed
//!   thing-VM jump table `54 16 6b 16 09 17 b3 16 73 17 8f 16 91 17 7f 17
//!   13 18 ad 17 01 18` sits at 1020:0x1944 exactly where `anim.rs`
//!   recorded it (bytes re-read from file 0xea00+0x1944 this wave).
//! * HH16 cite 1018 → NE row 6 (file 0xc200, len 0x1f3e); UNLOCK cite
//!   1018 → row 8 (file 0xa600, **same** len 0x1f3e); UNLOCK cite 1020 →
//!   row 9 (file 0xce00, len 0x3e71 = HH16's 0x3d49 + **0x128** — the
//!   tail shift, visible in the segment table itself).
//! * Fixups follow each segment's data: count word, then count × 8-byte
//!   records `<BBHHH>` = {kind, tf, src, t1, t2}; target cite =
//!   `0x1000 + 8*(t1 − 1)`. Every `lcall 0,0xffff` below is resolved
//!   through the record at `src = operand+2` (e.g. 1020:0x12d2 →
//!   1118:0de0; 1018:0x13b5 → 10a0:16cf); the stkchk target is always
//!   1000:0x41cb.
//!
//! # Census — seg 1020 (29 emitted FUN_1020_* bodies in each decomp)
//!
//! | body | hh16 | unlock | asm (HH16) | disposition |
//! |---|---|---|---|---|
//! | FUN_1020_0000 | :6384 | :6159 | 0000-01af | SKIP — landed seam `Seg10f0Api::script_0000` (hh16_10f0.rs:502) |
//! | FUN_1020_01b0 | :6411 | :6186 | 01b0-020d | SKIP — 01b0-family (player.rs:62-74 documents the record law; anim.rs damage-mark port) |
//! | FUN_1020_020e | :6434 | :6209 | 020e-03d9 | SKIP — 01b0-family |
//! | FUN_1020_03da | :6456 | :6231 | 03da-0778 | SKIP — 01b0-family (true extent 03da-0612; the decomp extent swallowed the two unemitted bodies below — see the wave-42 note) |
//! | FUN_1020_0613 | (unemitted) | (unemitted) | 0613-0629 | SKIP — unemitted tiny body (`mov al,1` after the stkchk probe, asm 0624-0625; no modeled state) |
//! | FUN_1020_062a | (unemitted) | (unemitted) | 062a-0778 | **PORTED** (`FUN_1020_062a`, wave-42 NewAnimation ctor) |
//! | FUN_1020_0779 | :6485 | :6260 | 0779-07bb | SKIP — anim.rs:88 (damage-mark VM half) |
//! | FUN_1020_07bc | :6509 | :6284 | 07bc-083b | SKIP — anim.rs:386 (op1 SETCEL) |
//! | FUN_1020_083c | :6528 | :6303 | 083c-08ad | SKIP — anim.rs:477 |
//! | FUN_1020_08ae | :6557 | :6332 | 08ae-08e3 | SKIP — anim.rs:391 (op2) |
//! | FUN_1020_08e4 | :6574 | :6349 | 08e4-0c14 | SKIP — anim.rs:428 (op6) |
//! | FUN_1020_0a11 | (unemitted) | (unemitted) | 0a11-0a31 | **PORTED** (`FUN_1020_0a11`, wave-42 SetThingTime) |
//! | FUN_1020_0c15 | :6592 | :6367 | 0c15-0c85 | SKIP — 01b0-family (seam `paint_0c15`, hh16_10f0.rs:508) |
//! | FUN_1020_0c86 | :6621 | :6396 | 0c86-0ca2 | SKIP — 01b0-family |
//! | FUN_1020_0ca3 | :6636 | :6411 | 0ca3-0eb6 | SKIP — 01b0-family |
//! | FUN_1020_0eb7 | :6715 | :6490 | 0eb7-10af | SKIP (director list; layers.rs:170 idle pump) |
//! | FUN_1020_10b0 | :6936 | :6711 | 10b0-10c8 | **PORTED** (`FUN_1020_10b0`) |
//! | FUN_1020_10c9 | :6951 | :6726 | 10c9-128b | SKIP (director list; layers.rs:170 root sync) |
//! | FUN_1020_128c | :7043 | :6818 | 128c-1320 | **PORTED** (`FUN_1020_128c`) |
//! | FUN_1020_1321 | :7072 | :6847 | 1321-13c2 | **PORTED** (`FUN_1020_1321`) |
//! | FUN_1020_13c3 | :7153 | :6929 | 13c3-13f2 | **PORTED** (`FUN_1020_13c3`) |
//! | FUN_1020_13f3 | :7172 | :6948 | 13f3-1411 | **PORTED** (`FUN_1020_13f3`) |
//! | FUN_1020_1412 | :7187 | :6963 | 1412-1f0f | SKIP — anim.rs VM drain (wave 33o) |
//! | FUN_1020_1f10 | :7600 | (2038) :7445 | 1f10-201d | **PORTED** (`FUN_1020_1f10`) |
//! | FUN_1020_201e | :7676 | (2146) :7520 | 201e-206b | **PORTED** (`FUN_1020_201e`) |
//! | FUN_1020_206c | :7698 | (2194) :7542 | 206c-20b9 | **PORTED** (`FUN_1020_206c`) |
//! | FUN_1020_211d | :7720 | (2245) :7564 | 211d-217e | **PORTED** (`FUN_1020_211d`) |
//! | FUN_1020_217f | :7748 | (22a7) :7592 | 217f-21e8 | **PORTED** (`FUN_1020_217f`) |
//! | FUN_1020_21e9 | :7775 | (2311) :7619 | 21e9-2270 | **PORTED** (`FUN_1020_21e9`) |
//! | FUN_1020_2271 | :7813 | (2399) :7657 | 2271-22a9 | **PORTED** (`FUN_1020_2271`) |
//! | FUN_1020_22aa | :7835 | (23d2) :7679 | 22aa-22e6 | **PORTED** (`FUN_1020_22aa`) |
//! | FUN_1020_22e7 | :7861 | (240f) :7705 | 22e7-2541 | **PORTED** (`FUN_1020_22e7`) |
//!
//! (unlock asm twins = HH16 range + 0x128 for every tail body 1f10..22e7.)
//!
//! # UNLOCK 1020 ALIAS TABLE (wave-31, byte-verified)
//!
//! The six UNLOCK tail ids whose `FUN_1020_*` tokens were absent from the
//! rust tree, identity-proofed against the ported bodies by full capstone
//! CS_MODE_16 comparison (smart prologue → terminating `retf`; UNLOCK cite
//! row 9 base 5 file 0xce00, HH16 row 7 base 3 file 0xea00). The +0x128
//! tail shift makes relative branches compare byte-equal; every differing
//! displacement below targets the SAME offset (1020:0x1b0). DGROUP words
//! ride the −0x918 band (0x5648/0x62d2-0x6320 → 0x4d30/0x59ba-0x5a08) and
//! the −0x70c band (0x1498/0x149a → 0xd8c/0xd8e).
//!
//! | UNLOCK id | UN asm | HH16 twin | HH asm | class | decomp u/h | evidence |
//! |---|---|---|---|---|---|---|
//! | FUN_1020_2146 | 2146-2193 | FUN_1020_201e | 201e-206b | exact | u:7520 h:7676 | all words equal |
//! | FUN_1020_2194 | 2194-21e1 | FUN_1020_206c | 206c-20b9 | twin | u:7542 h:7698 | 4 twin words (0x5648↔0x4d30) |
//! | FUN_1020_2245 | 2245-22a6 | FUN_1020_211d | 211d-217e | twin | u:7564 h:7720 | 3 twin words (0x5648↔0x4d30) |
//! | FUN_1020_2311 | 2311-2398 | FUN_1020_21e9 | 21e9-2270 | exact | u:7619 h:7775 | all words equal |
//! | FUN_1020_2399 | 2399-23cb | FUN_1020_2271 | 2271-22a3 | exact | u:7657 h:7813 | all words equal |
//! | FUN_1020_240f | 240f-2669 | FUN_1020_22e7 | 22e7-2541 | twin | u:7705 h:7861 | 19 twin words + 2 shift-compensated `call 0x1b0` |
//!
//! ## Ghidra-unemitted → PORTED (wave-34, asm-only law)
//!
//! * HH16 1020: **0x20ba-0x211c** — full-thing disposer ([bp+6] ==
//!   dword ds:[0xfe2] → `call 0x2855`; == [0x5652] → `FUN_1020_1321(0)`;
//!   then `FUN_1020_0b71(this)`, `FUN_1020_07bc(this, 1)`, `this->[0x2d]
//!   = 1`) → [`dispose_thing_20ba`]. **0x2542-0x2585** — 22e7 wrapper →
//!   [`redraw_thing_2542`]. **0x2586-0x260e** — visibility-filtered
//!   invalidate (`10f0:4eed` gate → 1651/1090/10e0 family) →
//!   [`invalidate_thing_2586`]. The remaining prologue-bearing bodies at
//!   0x260f, 0x2653, 0x275b, 0x279c, 0x27df, 0x2818, 0x2855, 0x28ad,
//!   0x28cb, 0x291d, 0x2939, 0x2987, 0x29c1, 0x29f5, 0x2a27, 0x2a5d,
//!   0x2acd, 0x346c, 0x3561, 0x35d6, 0x364c, 0x373d, 0x382d, 0x391d,
//!   0x3a0e, 0x3a96, 0x3b1f, 0x3ba7, 0x3c30 (scan `8c d0 90 45 55`;
//!   segment ends 0x3d49) are the pan/drag gate family, the scroll
//!   ripple (2acd), the random dissolve (346c), the ten-step wipe
//!   family (3561..3ba7) and the 13-way effect dispatcher (3c30, jump
//!   table at cs:0x3d2f = data, classified) — all ported below named
//!   offset + family, one body per scan prologue, retf-bounded.
//! * UNLOCK 1020 gap **0x1f10-0x2037** (the segment's extra 0x128): the
//!   eight UNLOCK-only record getters at 0x1f14, 0x1f39, 0x1f5b, 0x1f7d,
//!   0x1fbb, 0x1fe3, 0x2005, 0x201d (`les bx,[bp+6]; …word es:[bx+0x14 /
//!   0x1e / 0x34 …]` with `xor ax,ax` fallback arms) →
//!   [`unlock_getter_1f14`] etc. below. The fallback arms are dead code
//!   (no conditional encodes them); the null case uses the fault-guard
//!   law returning the dead arm's zeros.
//!
//! ## Ghidra-unemitted → PORTED (wave-42, asm-only law: NewAnimation + SetThingTime)
//!
//! Both bodies are Ghidra-unemitted in BOTH binaries (hh16_raw.c/unlock_raw.c
//! seg 1020 jumps 03da → 0779 across the gap; prologue scan `8c d0 90 45 55`).
//! Every `lcall 0,0xffff` resolved through the entry-7 reloc records
//! (`src = operand`): 0620/0638/0786 → 1000:41cb (stkchk), 0640 → 10a8:060b
//! (alloc, landed [`crate::hh16_10a8::FUN_10a8_060b`]), 0655 → 1120:029c
//! (heap error word, landed `get_error_029c`), 0663 → 1050:19ba (the
//! two-string reporter, landed seam `fn_1050_19ba`), 0690 → 10f0:2a0f
//! (GetSpritePtr(id,1,1), landed [`crate::hh16_10f0::sprite_load_2a0f`]),
//! 06b2 → 10a8:03dd (streamable alloc, landed
//! [`crate::hh16_10a8::FUN_10a8_03dd`]). The segment-boundary law this
//! corrects: 03da's TRUE extent is 03da-0612, an unemitted 0613-0629
//! stub follows (`mov al,1` between the probe and the epilogue), and the
//! NewAnimation ctor owns 062a-0778 — the decomp's "03da-0778" extent had
//! swallowed all three.
//!
//! * **`FUN_1020_062a`** (asm 062a-0778) — **NewAnimation**: allocate the
//!   0x44-byte animation record, init it, link it into the ds:[0x5648]
//!   ring before the head, return it (dx:ax). Alloc failure reports
//!   `(heap_error_029c(), "NewAnimation.1"@ds:0x1109, "No room for
//!   animation record"@ds:0x10ec)` (strings byte-read at DGROUP file
//!   0x71509/0x714ec) and returns 0:0. This is engine api slot **+0x4**
//!   (`recomp/target/seg1088/api_table.json`), the slot the MAIN16 popup
//!   wrapper calls "the popup show" (popup.rs / target/w60-popup/FINDINGS.md §2.2):
//!   the callee view there is `(1, param_4, param_5)` = `(id, pos_1a,
//!   pos_18)`. UNLOCK twin: same offsets, instruction-identical, strings
//!   ride −0x712 (0x9f7/0x9da).
//! * **`FUN_1020_0a11`** (asm 0a11-0a31) — **SetThingTime**:
//!   `thing+0x40 = (long)[bp+0xa]` (the end-time dword of the WALK
//!   stepper thing layout). Engine api slot **+0x60**. UNLOCK twin
//!   0a11-0a31 byte-identical.
//! * DGROUP cells added: byte **0xfee** ↔ UNLOCK 0x8dc (−0x712, ctor's
//!   dirty stamp) and word **0x6348** ↔ UNLOCK 0x5a30 (−0x918, the
//!   timescale the ctor sign-extends into rec+0x36) — the second pair
//!   CORRECTS the old "no HH16 twin" claim on [`DgroupState::un_cell_5a30`].
//!
//! # Census — seg 1018 (19 emitted FUN_1018_* bodies in each decomp)
//!
//! | body | hh16 | unlock | asm | disposition |
//! |---|---|---|---|---|
//! | FUN_1018_06ff | :5891 | :5666 | 06ff-0716 | **PORTED** (`FUN_1018_06ff`) |
//! | FUN_1018_0e30 | :5906 | :5681 | 0e30-0e47 | **PORTED** (`FUN_1018_0e30`) |
//! | FUN_1018_0e48 | :5921 | :5696 | 0e48-0e62 | **PORTED** (`FUN_1018_0e48`) |
//! | FUN_1018_11a4 | :5937 | :5712 | 11a4-11f6 | **PORTED** (`FUN_1018_11a4`) |
//! | FUN_1018_11f7 | :5961 | :5736 | 11f7-13a2 | SKIP — seam `hot_iter_11f7` (hh16_10f0.rs:490) |
//! | FUN_1018_13a3 | :6006 | :5781 | 13a3-1405 | **PORTED** (`FUN_1018_13a3`) |
//! | FUN_1018_1406 | :6037 | :5812 | 1406-1428 | **PORTED** (`FUN_1018_1406`) |
//! | FUN_1018_1429 | :6052 | :5827 | 1429-14d7 | SKIP (director list; remap law in hwh-assets db.rs:179) |
//! | FUN_1018_14d8 | :6148 | :5923 | 14d8-152a | SKIP — seam `find_14d8` family (hh16_10e0.rs:851) |
//! | FUN_1018_152b | :6204 | :5979 | 152b-159f | **PORTED** (`FUN_1018_152b`) |
//! | FUN_1018_15a1 | :6219 | :5994 | 15a1-15f8 | SKIP — seam `hot_at_15a1` (hh16_10f0.rs:487) |
//! | FUN_1018_15f9 | :6236 | :6011 | 15f9-1647 | SKIP — seam `hot_count_15f9` (hh16_10f0.rs:484) |
//! | FUN_1018_1648 | :6258 | :6033 | 1648-165c | SKIP — seam `init_1018_1648` (seg10a0.rs:1458) |
//! | FUN_1018_165d | :6272 | :6047 | 165d-1779 | SKIP — seam `fini_1018_165d` (seg10a0.rs:1510) |
//! | FUN_1018_177a | :6286 | :6061 | 177a-1b5c | SKIP — seam `cleanup_1018_177a` (hh16_1110.rs:547) |
//! | FUN_1018_1b5d | :6300 | :6075 | 1b5d-1b98 | SKIP — seam `init_1018_1b5d` (seg10a0.rs:1494) |
//! | FUN_1018_1b99 | :6324 | :6099 | 1b99-1bef | SKIP — seam `fini_1018_1b99` (seg10a0.rs:1504) |
//! | FUN_1018_1bf0 | :6347 | :6122 | 1bf0-1c24 | **PORTED** (`FUN_1018_1bf0`) |
//! | FUN_1018_1c51 | :6364 | :6139 | 1c51-1c83 | **PORTED** (`FUN_1018_1c51`) |
//!
//! (1018 has no tail shift: UNLOCK offsets are identical, only DGROUP
//! immediates differ — `FUN_1018_11a4`/`FUN_1018_152b` are byte-identical
//! in both binaries, verified by full-range capstone diff.)
//!
//! ## Ghidra-unemitted, census-only (NOT ported)
//!
//! * Both binaries, 1018 **0x1c25-0x1c50** — `10f8:00f1([0x55ec], far
//!   [bp+6]); inc ax` wrapper. **0x1c84-0x1f3e** — seven more
//!   prologue-bearing bodies at 0x1c84, 0x1cb6, 0x1ceb, 0x1d2a, 0x1d5a,
//!   0x1d99, 0x1e2d (the 0x1c95 one pushes dword ds:[0x631a] family).
//!
//! # DGROUP twin map (HH16 ↔ UNLOCK, positional correlation)
//!
//! Uniform **−0x918** shift: 0x1498/49a↔0d8c/8e · 0x508a↔0x4772 ·
//! 0x55ec/ee↔0x4cd4/d6 · 0x55f0/f2↔0x4cd8/da · 0x5648↔0x4d30 ·
//! 0x5652↔0x4d3a · 0x5656↔0x4d3e · 0x5658/5a/5c/60 (thing table)↔
//! 0x4d40/42/44/48 · 0x56f8↔0x4de0 · 0x62d2/d4↔0x59ba/bc ·
//! 0x6312/14↔0x59fa/fc · 0x6316/18↔0x59fe/0x5a00 · 0x631e↔0x5a06 ·
//! 0x6320↔0x5a08 · 0xfe2↔0x8d0. Strays (different DGROUP sections):
//! 0x1498↔0x0d8c (**−0x70c** — agrees with hh16_1110's twin table) and
//! 0x0f74↔0x0862 (**−0x712**). The 0x1150 DGROUP selector is shared.
//!
//! # Corrections (asm wins over the decomp renders)
//!
//! * Ghidra's string+addend renders are artifacts: 217f's
//!   `*(u32*)(s_SetIdle…+0xb) = 0` is the raw `mov dword [0xfe2],0`
//!   (UNLOCK `[0x8d0]`); 1f10/2038's differing "string" locals are the
//!   same `FUN_1098_0e39`/`FUN_1118_0de0` calls with DGROUP-immediate
//!   args.
//! * 128c's sweep-call pushes `push dword 0` (`66 6a 00`, capstone
//!   renders the 66-prefix push without a size hint) — 1321's replay
//!   passes param_3 = 0 exactly (decomp agrees; the `add sp,8` proves 4
//!   words).
//! * 152b's `FUN_1018_1406(&out)` call pushes FOUR words but 1406 reads
//!   only param_1 (asm 1581-1590, `add sp,8`): the extra (p4, p3.lo)
//!   words are caller residue (seg1198 residue law) and are dropped in
//!   the port with an inline note.
//! * 152b's decomp render drops the si-based scroll math entirely; the
//!   asm computes `ax = si − rec->[0x10] + rec->[0x14]` (rec = param_3)
//!   before `10c0:134c(win, ax)` (asm 1553-1578).
//! * 22e7's hdr!=0 path stores `0xfe20` at hdr+0x18 and `0xfd80` at
//!   hdr+0x1a (asm 233a-234b) — decomp agrees.
//! * 1f10's decomp mixes up which local is copied to *param_5 in each
//!   arm; asm 1f96-1fbd copies the FIRST clip rect (cVar1 arm), 1fc5-1fec
//!   the SECOND (cVar2 arm).
//!
//! **Status: unwired infrastructure** — zero render delta (nothing
//! outside this module's tests consumes it; lib.rs gains one `pub mod`
//! line), exactly like [`crate::seg1198`].

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp for cross-reference.

use crate::maint::Far;

/// DGROUP selector for both binaries (the `_1150_` decomp label suffixes).
pub const DGROUP: u16 = 0x1150;

/// Scratch selector mirroring `ss:[bp-N]` locals (hh16_1110 law).
pub const LOCAL_SEG: u16 = 0x7f00;

/// `ss:[bp+off]` frame mirror.
pub fn lp(off: i16) -> Far {
    Far { seg: LOCAL_SEG, off: off as u16 }
}

/// `ds:DGROUP + off`.
pub fn dg(off: u16) -> Far {
    Far { seg: DGROUP, off }
}

/// Pack a far pointer the way the binary pushes it: low word = offset,
/// high word = segment (`push off; push seg` → callee dword arg).
pub fn pack(f: Far) -> u32 {
    (f.seg as u32) << 16 | f.off as u32
}

/// Unpack a pushed dword back into a far pointer.
pub fn far32(v: u32) -> Far {
    Far { off: v as u16, seg: (v >> 16) as u16 }
}

/// `far + byte delta` on the OFFSET only (the binary's 16-bit `add bx,ax`
/// never carries into the segment register).
fn far_add(f: Far, d: u16) -> Far {
    Far { off: f.off.wrapping_add(d), seg: f.seg }
}

// =====================================================================
// DGROUP state
// =====================================================================

/// One 16-byte entry of the thing table at DGROUP:0x5658 (UNLOCK 0x4d40):
/// word @+0 (0x5658), word @+2 (0x565a), dword @+4 (0x565c), 8-byte rect
/// @+8 (0x5660 — the bytes `FUN_1000_480f` copies into the frame local,
/// asm 12a3-12b8).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct TableEnt {
    pub w0: u16,
    pub w2: u16,
    pub dw4: u32,
    pub rect: [u16; 4],
}

impl TableEnt {
    fn rect_bytes(&self) -> [u8; 8] {
        let mut out = [0u8; 8];
        for (i, w) in self.rect.iter().enumerate() {
            out[i * 2..i * 2 + 2].copy_from_slice(&w.to_le_bytes());
        }
        out
    }
}

/// Every DGROUP cell the ported bodies read or write; field names carry
/// the HH16 offset, each doc the UNLOCK twin.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct DgroupState {
    /// dword 0x5652 ↔ 0x4d3a — active script/queue handle (1321's switch
    /// cell; the far ADDRESS ds:0x5652 is what `layers_sync_10c9` gets).
    pub script_5652: u32,
    /// word 0x5656 ↔ 0x4d3e — thing-table entry count (jl loop bound,
    /// asm 1313).
    pub table_count_5656: u16,
    /// The 16-byte thing table at 0x5658 ↔ 0x4d40 (entries of
    /// [`TableEnt`]; the raw bytes also live at ds:0x5660+i*0x10 for the
    /// `copy_480f` hop).
    pub thing_table_5658: Vec<TableEnt>,
    /// dword 0xfe2 ↔ 0x8d0 — idle flag, cleared FIRST by 217f (asm 2191).
    pub idle_flag_fe2: u32,
    /// dword 0x62d2/0x62d4 ↔ 0x59ba/0x59bc — the view object handle the
    /// binary passes by value to `sprite_query_0e39`, the 128c replay and
    /// `mark_01b0`.
    pub view_a_62d2: u32,
    /// dword 0x6312/0x6314 ↔ 0x59fa/0x59fc — second view dword
    /// (`blit_1eca`'s 4th arg, asm 23c0).
    pub view_b_6312: u32,
    /// dword 0x6316/0x6318 ↔ 0x59fe/0x5a00 — third view dword (batch
    /// ctx: 1090:0000/1080:0fff/1098:1eca/10f0:1651 arg).
    pub view_c_6316: u32,
    /// word 0x631e ↔ 0x5a06 — count for 22e7's closing redraw loop
    /// (si = count−1, signed jge, asm 24d4-252b).
    pub loop_count_631e: u16,
    /// dword 0x1498/0x149a ↔ 0x0d8c/0x0d8e — the rect dword
    /// `window_invalidate_1060` gets (asm 2514-251c). −0x70c twin.
    pub thing_rect_1498: u32,
    /// dword 0x5648 ↔ 0x4d30 — the thing-ring head cell (`dword
    /// ds:[0x5648]`; nodes live in far memory). [`RING_HEAD`] is the
    /// cell's far ADDRESS, which 206c pushes into 21e9.
    pub ring_head_cell: Far,
    /// byte 0x508a ↔ 0x4772 — the flag byte `FUN_1018_06ff` returns.
    pub flag_508a: u8,
    /// word 0x0f74 ↔ 0x0862 — the cursor-shape cache (`0e30`/`0e48`
    /// get/set it; 13a3's default `cursor_set_1745` arg). −0x712 twin.
    pub cursor_f74: u16,
    /// dword 0x55ec/0x55ee ↔ 0x4cd4/0x4cd6 — far pointer to the
    /// dword-array whose `[idx]` `FUN_1018_1c51` forwards to
    /// `gport_op_065d` (and whose two dwords `FUN_1018_1bf0` frees).
    pub arr_ptr_55ec: Far,
    /// dword 0x55f0/0x55f2 ↔ 0x4cd8/0x4cda — second array pointer
    /// (`FUN_1018_1bf0`'s second free).
    pub arr_ptr_55f0: Far,
    /// word 0x564c ↔ 0x4d34 — pan state cell (28cb writes [bp+0xe] here;
    /// 2855 passes it as 1d8d's first arg).
    pub pan_cell_564c: u16,
    /// dword 0x564e/0x5650 ↔ 0x4d36/0x4d38 — pan state dword (28cb writes
    /// [bp+0xa]; 2855 passes it as 1d8d's second arg).
    pub pan_cell_564e: u32,
    /// The transition-effect rect bank ds:[0xffc..0x10ec] (words, x86
    /// order): 2a5d reads 0xffc, 2acd 0x1004, 346c 0x100c, the wipe
    /// family 0x1014..0x10e2, and 3c30's closing frame 0x10e4. All
    /// consumers read-only. UNLOCK twins ride the −0x712 band:
    /// 0xffc↔0x8ea, 0x1004↔0x8f2 (asm 2b85/2bf5), 0x10e4↔0x9d2
    /// (asm 3e17).
    pub fx_bank_0ffc: Vec<u16>,
    /// word 0x5a30 — UNLOCK twin of HH16 word 0x6348 (−0x918 band, asm
    /// UNLOCK 0744 `movsx eax,[0x5a30]` ↔ HH16 ctor `movsx
    /// eax,[0x6348]`): the animation timescale the NewAnimation ctor
    /// sign-extends into thing+0x36 (see [`FUN_1020_062a`]). The
    /// UNLOCK-side getters 2005/201d also read/write it; the earlier
    /// "no HH16 twin exists" reading named only those getters and is
    /// corrected by the wave-42 ctor port.
    pub un_cell_5a30: u16,
    /// byte 0xfee ↔ 0x8dc (−0x712 band) — the ctor's dirty stamp
    /// (`mov byte [0xfee],1`, asm 0726; UNLOCK 0726 `mov byte
    /// [0x8dc],1`).
    pub dirty_fee: u8,
    /// word 0x6348 ↔ 0x5a30 (−0x918 band) — the animation timescale;
    /// [`FUN_1020_062a`] sign-extends it into thing+0x36.
    pub timescale_6348: i16,
}

impl DgroupState {
    /// The 8-byte rect at bank offset `off` (0xffc ≤ off, word aligned);
    /// absent cells read 0.
    pub fn fx_rect_0ffc(&self, off: u16) -> [u16; 4] {
        let i = ((off - 0xffc) / 2) as usize;
        let g = |k: usize| self.fx_bank_0ffc.get(i + k).copied().unwrap_or(0);
        [g(0), g(1), g(2), g(3)]
    }
}

impl Default for DgroupState {
    fn default() -> Self {
        Self {
            script_5652: 0,
            table_count_5656: 0,
            thing_table_5658: Vec::new(),
            idle_flag_fe2: 0,
            view_a_62d2: 0,
            view_b_6312: 0,
            view_c_6316: 0,
            loop_count_631e: 0,
            thing_rect_1498: 0,
            ring_head_cell: Far::NULL,
            flag_508a: 0,
            cursor_f74: 0,
            arr_ptr_55ec: Far::NULL,
            arr_ptr_55f0: Far::NULL,
            pan_cell_564c: 0,
            pan_cell_564e: 0,
            fx_bank_0ffc: Vec::new(),
            un_cell_5a30: 0,
            dirty_fee: 0,
            timescale_6348: 0,
        }
    }
}

/// The far-value head cell of the thing ring. The binary addresses it as
/// `dword ds:[0x5648]` (UNLOCK 0x4d30); keeping it in host MEMORY at
/// [`dg`]`(0x5648)` lets [`FUN_1020_21e9`] take the pushed `ds:0x5648`
/// far pointer faithfully.
pub const RING_HEAD: Far = Far { seg: DGROUP, off: 0x5648 };

// =====================================================================
// Host seam
// =====================================================================

/// One method per exact pushed-arg shape the ported bodies issue; every
/// doc cites the asm range(s) and the resolved fixup target.
pub trait Seg1020Host {
    // ---- far memory (ring nodes, thing records, array tables) ----
    /// Read `len` bytes at `at` (absent cells read 0).
    fn mem_read(&mut self, at: Far, len: u16) -> Vec<u8>;
    /// Write `data` at `at`.
    fn mem_write(&mut self, at: Far, data: &[u8]);

    // ---- seg 1000 helpers ----
    /// `FUN_1000_480f(dst far, src far, cx)` — block copy, count in cx
    /// (128c asm 12a3-12b8 cx=8; 22e7 error path asm 237c-238e cx=8).
    fn copy_480f(&mut self, dst: Far, src: Far, cx: u16);
    /// `FUN_1000_153a(a far, b far) -> ax` — far strcmp, 0 = equal
    /// (11a4 asm 11d3-11e4, `add sp,8`).
    fn far_strcmp_153a(&mut self, a: u32, b: u32) -> u16;

    // ---- seg 1118 rect ops (raw pushed dwords; three observed shapes) ----
    /// `FUN_1118_0de0(a, b, c) -> al` — rect clip/intersect. Shapes:
    /// (ss:&out, ss:&base, id dword) at 1f37/1f52; (ss:&out, id dword,
    /// ss:&in) at 128c 12c1-12d6; (ss:&out, ss:&in, far clip) at 22e7
    /// 242d-2441 and 24e4-24f9. Args are the raw pushed dwords.
    fn rect_op_0de0(&mut self, a: u32, b: u32, c: u32) -> u8;
    /// `FUN_1118_0c32(0, 0, 0, 0, out far)` — zero-rect report
    /// (1f10 asm 1fee-2001: four literal zero word pushes + param_5).
    fn rect_zero_0c32(&mut self, out: u32);
    /// `FUN_1100_0073(a, b, out)` — dirty-rect intersect-merge
    /// (1f10 asm 1f79-1f8e; 22e7 asm 231e-2337).
    fn rect_store_0073(&mut self, a: u32, b: u32, out: u32);

    // ---- seg 10f0 / 1098 / 1090 / 1080 / 10e0 / 1120 / 10a0 / 10c0 ----
    /// `FUN_10f0_1651(rect far, a dword, b dword, c word, d word)` —
    /// GPort copy-bits draw (landed `hh16_10f0` 1651; 128c asm 12e8-1310,
    /// 22e7 asm 2448-246d).
    fn sprite_draw_1651(&mut self, rect: Far, a: u32, b: u32, c: u16, d: u16);
    /// `FUN_10f0_4eed(rec far) -> al` — stage visibility test (landed
    /// `stage_visible_4eed`; 2271 asm 2298; the UNLOCK twin body calls
    /// 10f0:0x4dfd — the same landed function's UNLOCK address).
    fn stage_visible_4eed(&mut self, rec: u32) -> u8;
    /// `FUN_1098_0e39(obj dword, out far)` — build the dest/base rect
    /// (landed `FUN_1098_0e39`; 1f10 asm 1f22-1f34, obj = ds:[0x62d2]).
    fn sprite_query_0e39(&mut self, obj: u32, out: Far);
    /// `FUN_1098_1eca(dst far, spt far, r1 dword, r2 dword)` — equal-
    /// extents BitBlt (landed; 22e7 flush arm asm 23aa-23c9).
    fn blit_1eca(&mut self, dst: Far, spt: Far, r1: u32, r2: u32);
    /// `FUN_1098_1060(obj far, rect dword)` — window invalidate
    /// (landed; 22e7 loop asm 2500-2521).
    fn window_invalidate_1060(&mut self, obj: Far, rect: u32);
    /// `FUN_1090_0000(out far, ctx dword)` — begin update batch
    /// (22e7 asm 238f-23a1 and 24bf-24d1).
    fn batch_begin_1090_0000(&mut self, out: Far, ctx: u32);
    /// `FUN_1090_003a(out far)` — end update batch (22e7 asm 24a0-24aa
    /// and 252d-2537).
    fn batch_end_1090_003a(&mut self, out: Far);
    /// `FUN_1080_065d(arg dword)` — GPort op (landed 1080:065d;
    /// 1c51 asm 1c71-1c7d).
    fn gport_op_065d(&mut self, arg: u32);
    /// `FUN_1080_0fff(rect far, ctx dword)` — begin/end-batch draw
    /// (landed 1080:0fff; 22e7 asm 248b-249d).
    fn draw_gport_0fff(&mut self, rect: Far, ctx: u32);
    /// `FUN_10e0_0cc1()` — audio lock (landed; 22e7 asm 23cc, 2470, 24ad).
    fn audio_lock_0cc1(&mut self);
    /// `FUN_1120_0ddd(h dword)` — dispose streamable handle (landed;
    /// 201e asm 202f-203f with the dword at this+0x20).
    fn dispose_handle_0ddd(&mut self, h: u32);
    /// `FUN_1120_0833(this far)` — release (landed; 201e asm 205a-2065).
    fn release_0833(&mut self, this: Far);
    /// `FUN_10a0_0225(frame far) -> al` — begin when enabled
    /// (landed; 1321 asm 1342-1351).
    fn script_begin_0225(&mut self, frame: Far) -> u8;
    /// `FUN_10a0_01c9(arg far)` — layer reset (landed; 1321 asm 1376-137f
    /// with ds:0x56f8; 22e7 asm 24b2-24bc with ss:&local).
    fn layers_reset_01c9(&mut self, arg: Far);
    /// `FUN_10a0_0270(frame far)` — script end (landed; 1321 asm 13af-13b9).
    fn script_end_0270(&mut self, frame: Far);
    /// `FUN_10a0_0000(arg far)` — redraw entry (landed; 22e7 loop asm
    /// 2500-250b with ds:entry).
    fn redraw_10a0_0000(&mut self, arg: Far);
    /// `FUN_10a0_0378()` — ui-begin trace arm (landed; 22e7 asm 22fa-2302).
    fn ui_begin_0378(&mut self);
    /// `FUN_10a0_16cf() -> ax` — current cursor shape (landed;
    /// 13a3 asm 13b4, no stack cleanup).
    fn cursor_get_16cf(&mut self) -> u16;
    /// `FUN_10a0_1745(shape word)` — set cursor shape (landed; 13a3 asm
    /// 13ec-13ff, 1406 asm 1417-1422).
    fn cursor_set_1745(&mut self, shape: u16);
    /// `FUN_10c0_134c(win far, v word) -> dx:ax` — scroll position set
    /// (landed seam; 152b asm 156e-1578, `add sp,6`).
    fn scroll_set_134c(&mut self, win: Far, v: u16) -> (u16, u16);
    /// `FUN_10f8_02b6(ptr far)` — roster/array free (fixup 10f8:0x2b6;
    /// 1bf0 asm 1c01-1c1e, one far arg each call).
    fn roster_02b6(&mut self, ptr: Far);

    // ---- seg-1020 siblings landed elsewhere (director skip list) ----
    /// `FUN_1020_0eb7()` — the idle pump (landed-cited: layers.rs:170;
    /// 10b0 asm 10c1-10c4 `push cs; call 0xeb7`).
    fn idle_pump_0eb7(&mut self);
    /// `FUN_1020_10c9(head far)` — layer root sync (landed-cited:
    /// layers.rs:170; 1321 asm 1392-139a with ds:0x5652).
    fn layers_sync_10c9(&mut self, head: Far);
    /// `FUN_1020_1412(arg word)` — the thing-VM drain (landed anim.rs
    /// wave 33o; 13f3 asm 1404-140b, literal word 0).
    fn vm_drain_1412(&mut self, arg: u16);
    /// `FUN_1020_01b0(thing dword, rect far)` — damage-mark append
    /// (01b0-family; 22aa asm 22bc-22cb, 22e7 asm 230c-231b and 241b-242a).
    fn mark_01b0(&mut self, thing: u32, rect: Far);
    /// `FUN_1020_03da(thing dword, rect far) -> al` — rect append; the
    /// binary's callers test the ax residue (`or al,al`, asm 2405), so
    /// this returns the callee's al (residue passthrough law).
    fn add_rect_03da(&mut self, thing: u32, rect: Far) -> u8;

    // ---- wave-34 seams (unemitted band 20ba..3d49 + UNLOCK getters) ----
    // Every doc cites the asm call site and the resolved NE fixup / cs-near
    // target. Args keep the exact PUSHED order (first push = first arg).

    // ---- seg 10f0 pan/reveal family (fixup-resolved; unlanded callees) ----
    /// `FUN_10f0_1688(ctx dword, obj dword, rec dword)` — reveal-band op
    /// (2586 asm 25bd-25d8: view_c dword, this->[0x18], this->[0x14]).
    fn fx_reveal_1688(&mut self, ctx: u32, obj: u32, rec: u32);
    /// `FUN_10f0_4978(flag word, rec dword)` — gate setter (260f asm
    /// 262b-263f: zero-extended [bp+0xa] word pushed first, then rec).
    fn gate_set_4978(&mut self, flag: u16, rec: u32);
    /// `FUN_10f0_4b58(p4 dword, p3 dword, obj dword, rec dword) -> dx:ax`
    /// — drag begin / position report (2653 asm 2672-2698).
    fn drag_begin_4b58(&mut self, p4: u32, p3: u32, obj: u32, rec: u32) -> u32;
    /// `FUN_10f0_4c1d(flag far, cur dword, pos dword, obj dword, rec
    /// dword) -> al` — drag step (2653 asm 26ef-2714; flag = ss:[bp-0xc]
    /// by reference, cur = the live ss:[bp+0xa] slot, pos = the 4b58
    /// result dword).
    fn drag_track_4c1d(&mut self, flag: Far, cur: u32, pos: u32, obj: u32, rec: u32) -> u8;
    /// `FUN_10f0_4cdf(obj dword, rec dword)` — drag end (2653 asm
    /// 2739-2751).
    fn drag_end_4cdf(&mut self, obj: u32, rec: u32);
    /// `FUN_10f0_4d6f(a dword, obj dword, rec dword)` — band pan (275b
    /// asm 2777-2795).
    fn pan_band_4d6f(&mut self, a: u32, obj: u32, rec: u32);
    /// `FUN_10f0_4e11(view dword, obj dword, rec dword)` — view pan
    /// (279c asm 27b8-27d8: view_a dword ds:[0x62d2] first).
    fn pan_view_4e11(&mut self, view: u32, obj: u32, rec: u32);
    /// `FUN_10f0_4f76(a dword, rec dword)` — pan arg (27df asm 27fb-2811,
    /// `add sp,8` = two dwords, no object dword).
    fn pan_arg_4f76(&mut self, a: u32, rec: u32);
    /// `FUN_10f0_4fc5(a dword, rec dword) -> al` — pan arg returning al
    /// (2818 asm 2834-2848; the invisible arm returns al=0, asm 284f).
    fn pan_ret_4fc5(&mut self, a: u32, rec: u32) -> u8;

    // ---- seg 10a0 / 1110 / 10a8 effect plumbing ----
    /// `FUN_10a0_00e9(a far, b far, view dword)` — effect invalidate;
    /// the single-rect sites pass (ss:&r, ss:&r, view_c), the pair sites
    /// (ss:&n, ss:&r, view_a) / (ss:&p, ss:&m, view_c) (2a5d asm 2a9a-2ab1;
    /// 364c asm 36d7-36ee and 36f1-3708).
    fn invalidate_e9(&mut self, a: Far, b: Far, view: u32);
    /// `FUN_10a0_02f5()` — post-effect settle (3c30 asm 3d21).
    fn post_fx_2f5(&mut self);
    /// `FUN_1110_1784(pt far)` — sample the hardware cursor into *pt
    /// (2653 asm 26bc-26c6; mutates the caller's pushed dword slot).
    fn track_point_1784(&mut self, pt: Far);
    /// `FUN_1110_17cb() -> al` — drag pump (2653 asm 2730-2737; the
    /// do-while continues while al != 0).
    fn pump_17cb(&mut self) -> u8;
    /// `FUN_1110_1800() -> al` — effect tick/abort probe (2a5d asm
    /// 2ab4-2abb; 346c asm 352e-3535; wipe family per loop).
    fn tick_1800(&mut self) -> u8;
    /// `FUN_10a8_112c(n word) -> ax` — bounded random (346c asm 34bf and
    /// 34d2; n = the idiv step quotient).
    fn rand_mod_112c(&mut self, n: u16) -> u16;

    // ---- seg-1020 VM-band siblings (anim.rs land; event-only seams) ----
    /// `FUN_1020_0b71(this dword)` — ring dispose (anim.rs VM family;
    /// 20ba asm 20f5-20ff).
    fn ring_dispose_0b71(&mut self, this: u32);
    /// `FUN_1020_07bc(this dword, v word)` — VM op1 SETCEL (anim.rs:386;
    /// 20ba asm 2102-210e).
    fn setcel_07bc(&mut self, this: u32, v: u16);
    /// `FUN_1020_0c15(arg dword)` — paint flush (landed seam
    /// hh16_10f0.rs:508; 346c asm 354a-3551, the `66 6a 00` dword-zero
    /// push).
    fn paint_0c15(&mut self, arg: u32);
    /// `FUN_1020_1d8d(w564c word, dw564e dword, idle dword, flag word)`
    /// — VM-band pan helper (anim.rs band 1412-1f0f; 2855 asm
    /// 2885-289d, `add sp,0xa`).
    fn vm_helper_1d8d(&mut self, cell_564c: u16, cell_564e: u32, idle: u32, flag: u16);

    // ---- wave-42 NewAnimation ctor seams (landed callees, event-only) ----
    /// `FUN_10a8_060b(size dword) -> dx:ax` — the record alloc
    /// (`FUN_1120_0606` + `FUN_1038_022a`; landed
    /// [`crate::hh16_10a8::FUN_10a8_060b`]; ctor asm 063c-0643, `push
    /// 0x44` dword, `add sp,4`). Raw dword return, 0:0 = exhausted.
    fn newanim_alloc_060b(&mut self, size: u32) -> u32;
    /// `FUN_10f0_2a0f(id word) -> dx:ax` — GetSpritePtr(id, 1, 1)
    /// (landed [`crate::hh16_10f0::sprite_load_2a0f`]; ctor asm
    /// 068c-0694, `push [bp+6]`, `add sp,2`).
    fn sprite_load_2a0f(&mut self, id: u16) -> u32;
    /// `FUN_10a8_03dd(size dword) -> dx:ax` — streamable block open
    /// (landed [`crate::hh16_10a8::FUN_10a8_03dd`]; ctor asm 06ae-06b6,
    /// `push 0` dword).
    fn stream_open_03dd(&mut self, size: u32) -> u32;
    /// `FUN_1120_029c() -> ax` — the far-heap error word ds:[0x3be6]
    /// (landed `crate::hh16_1120` `get_error_029c`; ctor asm 0654).
    fn heap_error_029c(&mut self) -> u16;
    /// `FUN_1050_19ba(w word, msg far, who far)` — the two-string
    /// report (landed seam `fn_1050_19ba` in hh16_10a8/10b0/1098; ctor
    /// asm 0659-0668, `add sp,0xa`).
    fn report_19ba(&mut self, w: u16, msg: Far, who: Far);
}

// =====================================================================
// seg 1020 — ported bodies
// =====================================================================

/// `FUN_1020_10b0` (hh16_raw.c:6936-6949 | unlock_raw.c:6711-6724; asm
/// 1020:10b0-10c8, byte-identical in both binaries) — the idle-pump
/// wrapper: Borland frame, stkchk probe (`xor ax,ax; lcall 1000:41cb`,
/// skipped event-only), `push cs; call 0xeb7`.
pub fn FUN_1020_10b0(h: &mut dyn Seg1020Host) {
    h.idle_pump_0eb7();
}

/// `FUN_1020_128c` (hh16_raw.c:7043-7071 | unlock_raw.c:6818-6845; asm
/// 1020:128c-1320) — sweep the thing table and redraw every entry whose
/// rect survives the clip. `a` = param_1 dword ([bp+6], forwarded to
/// `sprite_draw_1651`), `b` = param_3 dword ([bp+0xa]; 0 skips the clip).
pub fn FUN_1020_128c(h: &mut dyn Seg1020Host, st: &DgroupState, a: u32, b: u32) {
    let l = lp(-0xa);
    let mut si: u16 = 0;
    // 12a1 jmp 1313; 1313 cmp si,[0x5656]; jl 12a3 (signed bound)
    while (si as i16) < st.table_count_5656 as i16 {
        let ent = st.thing_table_5658[si as usize].clone();
        // 12a3-12b8: copy_480f(ss:&l, ds:0x5660+si*0x10, cx=8) — mirror
        // the entry's rect bytes into the frame so rect ops see them.
        h.copy_480f(l, dg(0x5660 + si * 0x10), 8);
        h.mem_write(l, &ent.rect_bytes());
        // 12ba-12e0: b == 0 → keep = 1, else rect_op_0de0(&l, b, &l)
        let keep = if b == 0 { 1u8 } else { h.rect_op_0de0(pack(l), b, pack(l)) };
        if keep != 0 {
            // 12e8-1310: sprite_draw_1651(ss:&l, param_1, [bx+0x565c],
            // [bx+0x565a], [bx+0x5658]) with bx = si*0x10
            h.sprite_draw_1651(l, a, ent.dw4, ent.w2, ent.w0);
        }
        si += 1; // 1312
    }
    // 1319 pop si … 1320 retf
}

/// `FUN_1020_1321` (hh16_raw.c:7072-7152 | unlock_raw.c:6847-6927; asm
/// 1020:1321-13c2) — the script/queue switch: gate, begin, swap the
/// ds:[0x5652] handle (resetting layers + replaying the sweep), end.
pub fn FUN_1020_1321(h: &mut dyn Seg1020Host, st: &mut DgroupState, param: u32) {
    let frame = lp(-0x16);
    // 1333-1341: param == 0 && [0x5652] == 0 → exit
    if param == 0 && st.script_5652 == 0 {
        return;
    }
    // 1342-1352: script_begin_0225(ss:&frame) → al; 0 → exit
    if h.script_begin_0225(frame) == 0 {
        return;
    }
    // 1353-135d: param == [0x5652] → skip to the end call
    if param != st.script_5652 {
        // 135e-1381: old script live → clear it, reset layers if counted
        if st.script_5652 != 0 {
            st.script_5652 = 0;
            if st.table_count_5656 != 0 {
                h.layers_reset_01c9(dg(0x56f8));
            }
        }
        // 1382-1389: install the new handle
        st.script_5652 = param;
        if st.script_5652 != 0 {
            // 1392-139a: layers_sync_10c9(ds:0x5652)
            h.layers_sync_10c9(dg(0x5652));
            // 139d-13ac: FUN_1020_128c(dword ds:[0x62d2], 0) — the `66 6a
            // 00` dword-zero push makes param_3 exactly 0.
            let va = st.view_a_62d2;
            FUN_1020_128c(h, st, va, 0);
        }
    }
    // 13af-13b9: script_end_0270(ss:&frame)
    h.script_end_0270(frame);
}

/// `FUN_1020_13c3` (hh16_raw.c:7153-7171 | unlock_raw.c:6929-6946; asm
/// 1020:13c3-13f2) — forward (a, b) to the sweep only while a script is
/// installed (dword ds:[0x5652] != 0, asm 13d4-13da).
pub fn FUN_1020_13c3(h: &mut dyn Seg1020Host, st: &DgroupState, a: u32, b: u32) {
    if st.script_5652 != 0 {
        FUN_1020_128c(h, st, a, b);
    }
}

/// `FUN_1020_13f3` (hh16_raw.c:7172-7186 | unlock_raw.c:6948-6962; asm
/// 1020:13f3-1411) — drain the thing VM with the literal word 0
/// (`6a00 push 0; push cs; call 0x1412; add sp,2`).
pub fn FUN_1020_13f3(h: &mut dyn Seg1020Host) {
    h.vm_drain_1412(0);
}

// =====================================================================
// wave-42 — Ghidra-unemitted, asm-only (api slots +0x4 / +0x60)
// =====================================================================

/// `FUN_1020_062a` (unemitted; asm 1020:062a-0778, UNLOCK twin
/// instruction-identical at the same offsets) — **NewAnimation**, the
/// engine api **+0x4** target (`recomp/target/seg1088/api_table.json`):
/// allocate the 0x44-byte animation record, initialize it, link it into
/// the ds:[0x5648] ring BEFORE the head, return it (dx:ax). This is the
/// slot the MAIN16 popup wrapper (popup.rs, callee view
/// `(1, param_4, param_5)`) treats as "the popup show".
///
/// Args (callee view): `id` = [bp+6] (word → GetSpritePtr), `pos_1a` =
/// [bp+8], `pos_18` = [bp+0xa] — named by their store targets, the asm
/// cross-store (`+0x1a ← [bp+8]`, `+0x18 ← [bp+0xa]`, asm 0678-0689).
///
/// Body 1:1 (locals [bp-6]/[bp-4] = the record far; stkchk probe `mov
/// ax,4` skipped event-only):
/// * 063c-0651: `newanim_alloc_060b(0x44)` → rec; `cmp dword
///   [bp-6],0` — 0:0 falls to the failure arm.
/// * 0654-0669: `heap_error_029c()` → ax, then
///   `report_19ba(ax, ds:0x1109 "NewAnimation.1", ds:0x10ec "No room
///   for animation record")`, `jmp 076c` → return the still-zero
///   [bp-4]:[bp-6] = 0:0. Nothing else runs (no ring touch, no 0xfee).
/// * 066d-06c3 (success): zero rec+0, store the two position words,
///   `sprite_load_2a0f(id)` dx:ax → rec+0x14/0x16, stamp `'ANIM'`
///   (0x4d494e41, bytes 41 4e 49 4d) at rec+8, `stream_open_03dd(0)`
///   dx:ax → rec+0x20/0x22.
/// * 06c4-071e: ring insert at ds:[0x5648] — empty ring → rec self-ring
///   (rec+4 = rec+0 = rec, head = rec); else rec+0 = head, rec+4 =
///   head+4 (the old last), (head+4)->0 = rec, head+4 = rec.
/// * 071e-076b: byte rec+0x2e = 1; byte ds:[0xfee] = 1 ([`DgroupState::
///   dirty_fee`]); byte rec+0x2f = 0; byte rec+0x31 = 1; word rec+0x32
///   = 0; dword rec+0x36 = sign-extended word ds:[0x6348]
///   ([`DgroupState::timescale_6348`]); word rec+0x34 = 0xffff; word
///   rec+0x3e = 0; byte rec+0x30 = 0.
/// * 076c-0778: return dx:ax = rec.
pub fn FUN_1020_062a(
    h: &mut dyn Seg1020Host,
    st: &mut DgroupState,
    id: u16,
    pos_1a: u16,
    pos_18: u16,
) -> Far {
    let rec = far32(h.newanim_alloc_060b(0x44)); // 063c-064b
    if rec == Far::NULL {
        // 0654-066a: report + fall through to the zero return
        let err = h.heap_error_029c();
        h.report_19ba(err, dg(0x1109), dg(0x10ec));
        return Far::NULL; // 066a jmp 076c with [bp-6]/[bp-4] still zero
    }
    // 066d-0677: dword rec+0 = 0 (ring insert overwrites it below)
    h.mem_write(rec, &0u32.to_le_bytes());
    // 0678-068b: word rec+0x1a = [bp+8]; word rec+0x18 = [bp+0xa]
    h.mem_write(far_add(rec, 0x1a), &pos_1a.to_le_bytes());
    h.mem_write(far_add(rec, 0x18), &pos_18.to_le_bytes());
    // 068c-06a1: sprite header dword → rec+0x14 (ax) / +0x16 (dx)
    let hdr = h.sprite_load_2a0f(id);
    h.mem_write(far_add(rec, 0x14), &hdr.to_le_bytes());
    // 06a2-06ad: dword rec+8 = 'ANIM'
    h.mem_write(far_add(rec, 8), &0x4d494e41u32.to_le_bytes());
    // 06ae-06c3: streamable handle dword → rec+0x20 (ax) / +0x22 (dx)
    let sh = h.stream_open_03dd(0);
    h.mem_write(far_add(rec, 0x20), &sh.to_le_bytes());
    // 06c4-071e: the ring insert (inverse of FUN_1020_21e9's unlink)
    let head = st.ring_head_cell;
    if head == Far::NULL {
        // 06cc-06e3: rec+4 = rec; rec+0 = rec; ds:[0x5648] = rec
        h.mem_write(far_add(rec, 4), &pack(rec).to_le_bytes());
        h.mem_write(rec, &pack(rec).to_le_bytes());
        st.ring_head_cell = rec;
    } else {
        // 06e5-06ee: rec+0 = head
        h.mem_write(rec, &pack(head).to_le_bytes());
        // 06f0-0700: rec+4 = head+4 (the old last)
        let head_prev = read_u32(h, far_add(head, 4));
        h.mem_write(far_add(rec, 4), &head_prev.to_le_bytes());
        // 0701-0710: (head+4)->0 = rec  (es:bx = head+4 deref)
        h.mem_write(far32(head_prev), &pack(rec).to_le_bytes());
        // 0711-071d: head+4 = rec
        h.mem_write(far_add(head, 4), &pack(rec).to_le_bytes());
    }
    // 071e-0725 / 0726-072a / 072b-0732 / 0733-073a / 073b-0743
    h.mem_write(far_add(rec, 0x2e), &[1]);
    st.dirty_fee = 1;
    h.mem_write(far_add(rec, 0x2f), &[0]);
    h.mem_write(far_add(rec, 0x31), &[1]);
    h.mem_write(far_add(rec, 0x32), &0u16.to_le_bytes());
    // 0744-0751: dword rec+0x36 = (long)(int16)ds:[0x6348]
    h.mem_write(far_add(rec, 0x36), &(st.timescale_6348 as i32).to_le_bytes());
    // 0752-076b: word rec+0x34 = 0xffff; word rec+0x3e = 0; byte rec+0x30 = 0
    h.mem_write(far_add(rec, 0x34), &0xffffu16.to_le_bytes());
    h.mem_write(far_add(rec, 0x3e), &0u16.to_le_bytes());
    h.mem_write(far_add(rec, 0x30), &[0]);
    rec // 076c-0778: mov dx,[bp-4]; mov ax,[bp-6]; retf
}

/// `FUN_1020_0a11` (unemitted; asm 1020:0a11-0a31, UNLOCK twin
/// byte-identical) — **SetThingTime**, the engine api **+0x60** target:
/// `thing+0x40 = t` (the end-time dword of the WALK-stepper thing
/// layout). Callee view: thing far at [bp+6]/[bp+8], the long at
/// [bp+0xa]. The stkchk probe (`xor ax,ax`) is the event-only precedent;
/// no locals (`lea sp,[bp-2]`).
pub fn FUN_1020_0a11(h: &mut dyn Seg1020Host, thing: Far, t: u32) {
    if thing == Far::NULL {
        return; // fault-guard: the binary would fault on the es:[bx+0x40] deref
    }
    h.mem_write(far_add(thing, 0x40), &t.to_le_bytes()); // 0a22-0a2d
}

/// `FUN_1020_1f10` (hh16_raw.c:7600-7675; asm 1020:1f10-201d) /
/// `FUN_1020_2038` (unlock_raw.c:7445-7519; asm 2038-2145 = +0x128) —
/// clip two candidate rects against the view's base rect and merge the
/// survivors into *p5. Returns 1 iff either clip survived.
pub fn FUN_1020_1f10(h: &mut dyn Seg1020Host, st: &DgroupState, p1: u32, p2: u32, p5: u32) -> u16 {
    let base = lp(-0xa);
    let r1 = lp(-0x12);
    let r2 = lp(-0x1a);
    // 1f22-1f34: sprite_query_0e39(dword ds:[0x62d2], ss:&base)
    h.sprite_query_0e39(st.view_a_62d2, base);
    // 1f37-1f4f: rect_op_0de0(ss:&r1, ss:&base, p1) → [bp-0x1b]
    let c1 = h.rect_op_0de0(pack(r1), pack(base), p1);
    // 1f52-1f6a: rect_op_0de0(ss:&r2, ss:&base, p2) → [bp-0x1c]
    let c2 = h.rect_op_0de0(pack(r2), pack(base), p2);
    let out = far32(p5);
    if c1 != 0 && c2 != 0 {
        // 1f79-1f8e: rect_store_0073(ss:&r1, ss:&r2, p5)
        h.rect_store_0073(pack(r1), pack(r2), p5);
    } else if c1 != 0 {
        // 1f96-1fbd: *p5 (8 bytes) = r1
        let bytes = h.mem_read(r1, 8);
        h.mem_write(out, &bytes);
    } else if c2 != 0 {
        // 1fc5-1fec: *p5 (8 bytes) = r2
        let bytes = h.mem_read(r2, 8);
        h.mem_write(out, &bytes);
    } else {
        // 1fee-2001: rect_zero_0c32(0,0,0,0, p5)
        h.rect_zero_0c32(p5);
    }
    // 2004-2015: return c1 || c2
    if c1 != 0 || c2 != 0 { 1 } else { 0 }
}

/// `FUN_1020_201e` (hh16_raw.c:7676-7697 | unlock_raw.c:7520-7541; asm
/// 1020:201e-206b) — dispose one thing record: free the streamable handle
/// at +0x20, zero it, stamp `'anim'` (0x6d696e61) at +8, release.
pub fn FUN_1020_201e(h: &mut dyn Seg1020Host, this: Far) {
    if this == Far::NULL {
        return; // fault-guard: the binary would fault on es:bx derefs
    }
    // 202f-203f: dispose_handle_0ddd(dword es:[bx+0x20])
    let hw = h.mem_read(far_add(this, 0x20), 4);
    let handle = u32::from_le_bytes([hw[0], hw[1], hw[2], hw[3]]);
    h.dispose_handle_0ddd(handle);
    // 2042-204d: dword this+0x20 = 0
    h.mem_write(far_add(this, 0x20), &[0; 4]);
    // 204e-2059: dword this+8 = 0x6d696e61 ('anim', LE)
    h.mem_write(far_add(this, 8), &0x6d696e61u32.to_le_bytes());
    // 205a-2065: release_0833(this)
    h.release_0833(this);
}

/// `FUN_1020_206c` (hh16_raw.c:7698-7719 | unlock_raw.c:7542-7563; asm
/// 1020:206c-20b9) — unlink `this` from the ds:[0x5648] ring (emptying a
/// self-ring head) and dispose it.
pub fn FUN_1020_206c(h: &mut dyn Seg1020Host, st: &mut DgroupState, this: Far) {
    // 207d-2095: head == NULL or *head == head → head = 0 … (with a NULL
    // head the binary's unconditional `les bx,[0x5648]; mov eax,es:[bx]`
    // would fault; the fault-guard skips the read, the dispose still runs)
    let head = st.ring_head_cell;
    if head != Far::NULL {
        let first = far32(read_u32(h, head));
        if first == head {
            st.ring_head_cell = Far::NULL;
        } else {
            // 2097-20a6: FUN_1020_21e9(this, ds:0x5648)
            FUN_1020_21e9(h, st, this, RING_HEAD);
        }
    }
    // 20a9-20b3: FUN_1020_201e(this)
    FUN_1020_201e(h, this);
}

/// `FUN_1020_211d` (hh16_raw.c:7720-7747 | unlock_raw.c:7564-7591; asm
/// 1020:211d-217e) — walk the ring once, disposing every node whose
/// +0x2d byte is set (next latched before each dispose).
pub fn FUN_1020_211d(h: &mut dyn Seg1020Host, st: &mut DgroupState) {
    let head = st.ring_head_cell;
    if head == Far::NULL {
        return;
    }
    let mut cur = head;
    loop {
        // 213f-2149: next = cur->[0] (latched BEFORE the dispose)
        let next = far32(read_u32(h, cur));
        // 214a-2160: cur->[0x2d] != 0 → FUN_1020_206c(cur)
        if h.mem_read(far_add(cur, 0x2d), 1)[0] != 0 {
            FUN_1020_206c(h, st, cur);
        }
        cur = next; // 2161-2168
        if cur == st.ring_head_cell {
            break; // 216d-2177 (do-while on the post-dispose head)
        }
    }
}

/// `FUN_1020_217f` (hh16_raw.c:7748-7774 | unlock_raw.c:7592-7618; asm
/// 1020:217f-21e8) — clear the idle flag dword ds:[0xfe2], dispose every
/// ring node, empty the ring.
pub fn FUN_1020_217f(h: &mut dyn Seg1020Host, st: &mut DgroupState) {
    st.idle_flag_fe2 = 0; // 2191: mov dword [0xfe2],0 (UNLOCK [0x8d0])
    let head = st.ring_head_cell;
    if head != Far::NULL {
        let mut cur = head;
        loop {
            let next = far32(read_u32(h, cur)); // 21aa-21b4 (latched first)
            FUN_1020_201e(h, cur); // 21b5-21c1
            cur = next; // 21c2-21c9
            if cur == st.ring_head_cell {
                break; // 21ce-21d8
            }
        }
    }
    st.ring_head_cell = Far::NULL; // 21d9-21e1
}

/// `FUN_1020_21e9` (hh16_raw.c:7775-7812 | unlock_raw.c:7619-7656; asm
/// 1020:21e9-2270) — unlink `this` from the ring whose head cell the
/// caller pushed (`head_cell` = `ds:0x5648` from 206c's `push ds;
/// push 0x5648`). Head case also advances the head to `this->[0]`.
pub fn FUN_1020_21e9(h: &mut dyn Seg1020Host, st: &mut DgroupState, this: Far, head_cell: Far) {
    let _ = head_cell; // the pushed shape; the head VALUE lives in state
    let head = st.ring_head_cell;
    let next = far32(read_u32(h, this)); // this->[0]
    let prev = far32(read_u32(h, far_add(this, 4))); // this->[4]
    // shared body (2207-221f / 2242-225a): next->[+4..8) = prev dword
    let pv = read_u32(h, far_add(this, 4));
    h.mem_write(far_add(next, 4), &pv.to_le_bytes());
    // (2220-222f / 225b-226a): prev->[0] = next
    let nx = read_u32(h, this);
    h.mem_write(prev, &nx.to_le_bytes());
    if head == this {
        // 2232-223f: *head_cell = this->[0]
        st.ring_head_cell = next;
    }
}

/// `FUN_1020_2271` (hh16_raw.c:7813-7834 | unlock_raw.c:7657-7678; asm
/// 1020:2271-22a9) — stage visibility of `this`'s streamable header
/// (dword at +0x14; 0 → al=0). The UNLOCK twin (2399) is the same body
/// calling 10f0:0x4dfd, the landed visibility test's UNLOCK address.
pub fn FUN_1020_2271(h: &mut dyn Seg1020Host, this: Far) -> u8 {
    if this == Far::NULL {
        return 0; // fault-guard
    }
    let hdr = read_u32(h, far_add(this, 0x14));
    if hdr == 0 {
        0 // 228b-22a6: mov al,0
    } else {
        h.stage_visible_4eed(hdr) // 228d-22a3
    }
}

/// `FUN_1020_22aa` (hh16_raw.c:7835-7860 | unlock_raw.c:7679-7704; asm
/// 1020:22aa-22e6) — qwave stop: damage-mark `p1`, then rect-append
/// `p2`, both against the same ss:[bp-0xa] local. Returns 03da's al.
pub fn FUN_1020_22aa(h: &mut dyn Seg1020Host, p1: u32, p2: u32) -> u8 {
    let l = lp(-0xa);
    h.mark_01b0(p1, l); // 22bc-22cb
    h.add_rect_03da(p2, l) // 22ce-22dd; ax residue is the return
}

/// `FUN_1020_22e7` (hh16_raw.c:7861-8021 | unlock_raw.c:7705-7862; asm
/// 1020:22e7-2541; UNLOCK twin 240f-2669) — qwave block-done: optional
/// ui-begin trace, stamp the block header (or copy the caller rect when
/// hdr == 0), write the out rect, run the batched blit flush, sweep the
/// thing ring (preferring `sel` when it is visible and stops), then the
/// closing gport draw + redraw loop over the ds:[0x6320] array.
pub fn FUN_1020_22e7(
    h: &mut dyn Seg1020Host,
    st: &mut DgroupState,
    trace: u8,  // [bp+6]
    hdr: u32,   // [bp+8] — block header far ptr (raw dword)
    out: Far,   // [bp+0xc] — caller rect out/in
    flush: u8,  // [bp+0x10]
    sel: u32,   // [bp+0x12] — preferred ring node far ptr (raw dword)
) {
    let l = lp(-0x10);
    let l8 = lp(-8);
    let l18 = lp(-0x18);
    let r24 = lp(-0x24);
    if trace != 0 {
        h.ui_begin_0378(); // 22fa-2302: lcall 10a0:0378
    }
    if hdr == 0 {
        // 237c-238e: copy_480f(ss:&l, out far, cx=8) — the OUT param is
        // the COPY SOURCE on the error path.
        h.copy_480f(l, out, 8);
    } else {
        let hf = far32(hdr);
        // 230c-231b: mark_01b0(hdr, ss:&l)
        h.mark_01b0(hdr, l);
        // 231e-2337: rect_store_0073(ss:&l, ss:&l, far hdr+0xc)
        h.rect_store_0073(pack(l), pack(l), pack(far_add(hf, 0xc)));
        // 233a-2342: word hdr+0x1a = 0xfd80
        h.mem_write(far_add(hf, 0x1a), &0xfd80u16.to_le_bytes());
        // 2343-234b: word hdr+0x18 = 0xfe20
        h.mem_write(far_add(hf, 0x18), &0xfe20u16.to_le_bytes());
        // 234c-237a: *out (8 bytes) = l
        if out != Far::NULL {
            let bytes = h.mem_read(l, 8);
            h.mem_write(out, &bytes);
        }
    }
    // 238f-23a1: batch_begin_1090_0000(ss:&l8, dword ds:[0x6316])
    h.batch_begin_1090_0000(l8, st.view_c_6316);
    if flush != 0 {
        // 23aa-23c9: blit_1eca(ss:&l, ss:&l, ds:[0x6316], ds:[0x6312])
        h.blit_1eca(l, l, st.view_c_6316, st.view_b_6312);
        // 23cc: audio_lock_0cc1()
        h.audio_lock_0cc1();
    }
    // 23d1-2419: pick the walk start — sel if it is a visible, stopping
    // thing, else the ring head
    let head = st.ring_head_cell;
    let mut start = head;
    if head != Far::NULL {
        if sel != 0 {
            let self_ = far32(sel);
            // 23e2-23f2: FUN_1020_2271(sel) → al
            if FUN_1020_2271(h, self_) != 0 {
                // 23f3-2407: FUN_1020_22aa(sel, pack(ss:&l)) → al
                if FUN_1020_22aa(h, sel, pack(l)) != 0 {
                    start = self_; // 2409-2411
                }
            }
        }
        // 241b-2489: the ring walk
        let mut cur = start;
        loop {
            // 241b-242a: mark_01b0(cur dword, ss:&r24)
            h.mark_01b0(pack(cur), r24);
            // 242d-2446: rect_op_0de0(ss:&r24, ss:&r24, ss:&l) → al
            if h.rect_op_0de0(pack(r24), pack(r24), pack(l)) != 0 {
                // 2448-246d: sprite_draw_1651(ss:&r24, ds:[0x6316],
                // cur->[0x18] dword, cur->[0x16] word, cur->[0x14] word)
                let a = st.view_c_6316;
                let bw = h.mem_read(far_add(cur, 0x18), 4);
                let b = u32::from_le_bytes([bw[0], bw[1], bw[2], bw[3]]);
                let cw = h.mem_read(far_add(cur, 0x16), 2);
                let c = u16::from_le_bytes([cw[0], cw[1]]);
                let dw = h.mem_read(far_add(cur, 0x14), 2);
                let d = u16::from_le_bytes([dw[0], dw[1]]);
                h.sprite_draw_1651(r24, a, b, c, d);
                // 2470-2474: audio_lock_0cc1()
                h.audio_lock_0cc1();
            }
            // 2475-247c: cur = cur->[0]
            let nx = far32(read_u32(h, cur));
            cur = nx;
            // 2480-2489: until cur == dword ds:[0x5648]
            if pack(cur) == pack(st.ring_head_cell) {
                break;
            }
        }
    }
    // 248b-249d: draw_gport_0fff(ss:&l, dword ds:[0x6316])
    h.draw_gport_0fff(l, st.view_c_6316);
    // 24a0-24aa: batch_end_1090_003a(ss:&l8)
    h.batch_end_1090_003a(l8);
    // 24ad: audio_lock_0cc1()
    h.audio_lock_0cc1();
    // 24b2-24bc: layers_reset_01c9(ss:&l)
    h.layers_reset_01c9(l);
    // 24bf-24d1: batch_begin_1090_0000(ss:&l8, ds:[0x6316])
    h.batch_begin_1090_0000(l8, st.view_c_6316);
    // 24d4-252b: for si = [0x631e]-1 downto 0 over the ds:0x6320 entries
    let mut si = st.loop_count_631e.wrapping_sub(1) as i16;
    let mut off: u16 = 0;
    while si >= 0 {
        let entry = dg(0x6320 + off);
        // 24e4-24f9: rect_op_0de0(ss:&l18, ss:&l, ds:entry) → al
        if h.rect_op_0de0(pack(l18), pack(l), pack(entry)) != 0 {
            // 2500-250b: redraw_10a0_0000(ds:entry)
            h.redraw_10a0_0000(entry);
            // 250e-2521: window_invalidate_1060(ds:entry, ds:[0x1498])
            h.window_invalidate_1060(entry, st.thing_rect_1498);
        }
        off = off.wrapping_add(8); // 2525
        si -= 1; // 2524
    }
    // 252d-2537: batch_end_1090_003a(ss:&l8)
    h.batch_end_1090_003a(l8);
}

// =====================================================================
// seg 1020 — wave-34 asm-only band (Ghidra-unemitted; the disassembly IS
// the spec). 32 HH16 bodies at 20ba, 2542, 2586, 260f, 2653, 275b, 279c,
// 27df, 2818, 2855, 28ad, 28cb, 291d, 2939, 2987, 29c1, 29f5, 2a27, 2a5d,
// 2acd, 346c, 3561, 35d6, 364c, 373d, 382d, 391d, 3a0e, 3a96, 3b1f, 3ba7,
// 3c30 (smart-scan `8c d0 90 45 55` prologues, retf-terminated; UNLOCK
// twins are every offset +0x128, one port serves both), then the 8
// UNLOCK-only record getters 1f14..201d. Every `lcall 0,0xffff` below was
// resolved through HH16 row-7's 274-record NE fixup table (src = call+1);
// the stkchk target is 1000:0x41cb everywhere (skipped event-only).
// =====================================================================

/// Frame-rect helpers: the band keeps its working rects in ss:[bp-N]
/// slots exactly like the binary (8 bytes = 4 words).
fn rd_rect(h: &mut dyn Seg1020Host, at: Far) -> [u16; 4] {
    let b = h.mem_read(at, 8);
    [
        u16::from_le_bytes([b[0], b[1]]),
        u16::from_le_bytes([b[2], b[3]]),
        u16::from_le_bytes([b[4], b[5]]),
        u16::from_le_bytes([b[6], b[7]]),
    ]
}

fn wr_rect(h: &mut dyn Seg1020Host, at: Far, r: [u16; 4]) {
    let mut b = [0u8; 8];
    for (i, w) in r.iter().enumerate() {
        b[i * 2..i * 2 + 2].copy_from_slice(&w.to_le_bytes());
    }
    h.mem_write(at, &b);
}

/// `dispose_thing_20ba` (asm 1020:20ba-211c; UNLOCK twin 0x21e2) — the
/// full-thing disposer: stkchk; this == idle ds:[0xfe2] → redraw_all
/// (call 0x2855, word-0 arg); this == script ds:[0x5652] →
/// `FUN_1020_1321(0)` (dword-zero push `66 6a 00`); then the ring
/// dispose (0b71), VM op1 (07bc this, 1), and `this->[0x2d] = 1`.
pub fn dispose_thing_20ba(h: &mut dyn Seg1020Host, st: &mut DgroupState, this: u32) {
    // 20c4-20cb: stkchk lcall (ax=0) — skipped event-only
    if this == st.idle_flag_fe2 {
        redraw_all_2855(h, st, 0); // 20d4-20dd
    }
    if this == st.script_5652 {
        FUN_1020_1321(h, st, 0); // 20e0-20f2
    }
    h.ring_dispose_0b71(this); // 20f5-20ff
    h.setcel_07bc(this, 1); // 2102-210e
    // 2111-2118: byte es:[bx+0x2d] = 1
    h.mem_write(far_add(far32(this), 0x2d), &[1]);
}

/// `redraw_thing_2542` (asm 2542-2585; twin 0x266a) — the 22e7 wrapper:
/// damage-mark `this` against ss:[bp-0xa], then
/// `FUN_1020_22e7(1, 0, &st, 1, this)`.
pub fn redraw_thing_2542(h: &mut dyn Seg1020Host, st: &mut DgroupState, this: u32) {
    let l = lp(-0xa);
    h.mark_01b0(this, l); // 2554-2563
    FUN_1020_22e7(h, st, 1, 0, l, 1, this); // 2566-257c (add sp,0x10)
}

/// `invalidate_thing_2586` (asm 2586-260e; twin 0x26ae) —
/// visibility-filtered invalidate: rec = this->[0x14]; when rec is live
/// AND `stage_visible_4eed(rec)`: reveal band (10f0:1688), damage-mark,
/// layer reset. Otherwise fall back to the 22e7 wrapper (call 0x2542).
pub fn invalidate_thing_2586(h: &mut dyn Seg1020Host, st: &mut DgroupState, this: u32) {
    let thisf = far32(this);
    // 2598-25a4: rec = dword this+0x14
    let rec = read_u32(h, far_add(thisf, 0x14));
    let visible = rec != 0 && h.stage_visible_4eed(rec) != 0; // 25a4-25bb
    if visible {
        // 25bd-25d8: fx_reveal_1688(view_c, this->[0x18], rec)
        let obj = read_u32(h, far_add(thisf, 0x18));
        h.fx_reveal_1688(st.view_c_6316, obj, rec);
        // 25db-25ea: mark_01b0(this, ss:&[bp-0xe]); layers_reset_01c9(&it)
        let l = lp(-0xe);
        h.mark_01b0(this, l);
        h.layers_reset_01c9(l);
    } else {
        redraw_thing_2542(h, st, this); // 25fb-2602
    }
}

/// `gate_set_260f` (asm 260f-2652; twin 0x2737) — when this->[0x14] is
/// live: `gate_set_4978([bp+0xa] flag, rec)` then `invalidate_thing`.
pub fn gate_set_260f(h: &mut dyn Seg1020Host, st: &mut DgroupState, this: u32, flag: u16) {
    let rec = read_u32(h, far_add(far32(this), 0x14)); // 2620-2628
    if rec != 0 {
        h.gate_set_4978(flag, rec); // 262b-263f (add sp,6)
        invalidate_thing_2586(h, st, this); // 2642-264c
    }
}

/// `drag_track_2653` (asm 2653-275a; twin 0x277b) — mouse-drag tracker.
/// `p3` doubles as the live cursor slot: its value is re-materialized at
/// ss:[bp+0xa] and `FUN_1110_1784` mutates it in place each pump. While
/// the pump lives: sample; on movement or a set flag run
/// `drag_track_4c1d(flag&, slot, pos, obj, rec)` and (al != 0) re-
/// invalidate via 2586; latch the slot into [bp-6]. Afterwards
/// `drag_end_4cdf(obj, rec)`. rec == 0 → straight exit (asm 266e).
pub fn drag_track_2653(h: &mut dyn Seg1020Host, st: &mut DgroupState, this: u32, p3: u32, p4: u32) {
    let thisf = far32(this);
    let rec = read_u32(h, far_add(thisf, 0x14)); // 2665-266d
    if rec == 0 {
        return; // 266e → 2754
    }
    let obj = read_u32(h, far_add(thisf, 0x18));
    // 2672-269a: drag_begin_4b58(p4, p3, obj, rec) → dx:ax
    let pos = h.drag_begin_4b58(p4, p3, obj, rec);
    invalidate_thing_2586(h, st, this); // 26a1-26ab
    let slot = lp(0xa); // the pushed p3 dword IS ss:[bp+0xa]
    h.mem_write(slot, &p3.to_le_bytes());
    let mut last = p3; // 26ae-26b5: [bp-6] = [bp+0xa]
    h.mem_write(lp(-0xc), &[0u8]); // 26b6-26b9: byte flag = 0
    loop {
        if h.pump_17cb() == 0 {
            break; // 2730-2737 (do-while while al != 0)
        }
        h.track_point_1784(slot); // 26bc-26c6
        let r = read_u32(h, slot);
        let moved = r != last; // 26c9-26e2
        let flag = h.mem_read(lp(-0xc), 1)[0]; // 26e3-26ed
        if moved || flag != 0 {
            // 26ef-2714: drag_track_4c1d(&flag, slot dword, pos, obj, rec)
            let al = h.drag_track_4c1d(lp(-0xc), pack(slot), pos, obj, rec);
            if al != 0 {
                invalidate_thing_2586(h, st, this); // 271b-2725
            }
        }
        last = r; // 2728-272f
    }
    h.drag_end_4cdf(obj, rec); // 2739-2751
}

/// `pan_band_275b` (asm 275b-279b; twin 0x2883) — band pan when
/// this->[0x14] is live: `pan_band_4d6f(a, obj, rec)`. No DGROUP reads.
pub fn pan_band_275b(h: &mut dyn Seg1020Host, this: u32, a: u32) {
    let thisf = far32(this);
    let rec = read_u32(h, far_add(thisf, 0x14));
    if rec != 0 {
        let obj = read_u32(h, far_add(thisf, 0x18));
        h.pan_band_4d6f(a, obj, rec); // 2777-2795 (add sp,0xc)
    }
}

/// `pan_view_279c` (asm 279c-27de; twin 0x28c4) — view pan when live:
/// `pan_view_4e11(view_a, obj, rec)`.
pub fn pan_view_279c(h: &mut dyn Seg1020Host, st: &DgroupState, this: u32) {
    let thisf = far32(this);
    let rec = read_u32(h, far_add(thisf, 0x14));
    if rec != 0 {
        let obj = read_u32(h, far_add(thisf, 0x18));
        h.pan_view_4e11(st.view_a_62d2, obj, rec); // 27b8-27d8
    }
}

/// `pan_arg_27df` (asm 27df-2817; twin 0x2907) — pan when live:
/// `pan_arg_4f76(a, rec)`. No DGROUP reads.
pub fn pan_arg_27df(h: &mut dyn Seg1020Host, this: u32, a: u32) {
    let thisf = far32(this);
    let rec = read_u32(h, far_add(thisf, 0x14));
    if rec != 0 {
        h.pan_arg_4f76(a, rec); // 27fb-2811 (add sp,8)
    }
}

/// `pan_ret_2818` (asm 2818-2854; twin 0x2940) — pan when live, the al
/// residue passes through (`pan_ret_4fc5`); the invisible arm returns
/// al = 0 (asm 284f). No DGROUP reads.
pub fn pan_ret_2818(h: &mut dyn Seg1020Host, this: u32, a: u32) -> u8 {
    let thisf = far32(this);
    let rec = read_u32(h, far_add(thisf, 0x14));
    if rec == 0 {
        return 0; // 284f: mov al,0
    }
    h.pan_ret_4fc5(a, rec) // 2834-2848
}

/// `redraw_all_2855` (asm 2855-28ac; twin 0x297d) — fullscreen redraw:
/// while the idle thing ds:[0xfe2] is live: `gate_set_260f(idle, 0)`;
/// when the `flag` byte is set also `vm_helper_1d8d(w564c, dw564e, idle,
/// flag)`; then idle = 0.
pub fn redraw_all_2855(h: &mut dyn Seg1020Host, st: &mut DgroupState, flag: u16) {
    if st.idle_flag_fe2 != 0 {
        // 286e-287c: gate_set_260f(dword ds:[0xfe2], 0)
        let idle = st.idle_flag_fe2;
        gate_set_260f(h, st, idle, 0);
        if flag != 0 {
            // 2885-289d: vm_helper_1d8d([0x564c], [0x564e], [0xfe2], flag)
            let (c, d) = (st.pan_cell_564c, st.pan_cell_564e);
            h.vm_helper_1d8d(c, d, idle, flag);
        }
        st.idle_flag_fe2 = 0; // 28a0-28a8
    }
}

/// `redraw_all_now_28ad` (asm 28ad-28ca; twin 0x29d5) —
/// `redraw_all_2855(1)`.
pub fn redraw_all_now_28ad(h: &mut dyn Seg1020Host, st: &mut DgroupState) {
    redraw_all_2855(h, st, 1); // 28be-28c4
}

/// `pan_start_28cb` (asm 28cb-291c; twin 0x29f3) — install the pan
/// state: a different thing (or 0) first forces `redraw_all_now`; then
/// idle = this, ds:[0x564e] = `a`, ds:[0x564c] = `b`, and
/// `gate_set_260f(this, 1)`.
pub fn pan_start_28cb(h: &mut dyn Seg1020Host, st: &mut DgroupState, this: u32, a: u32, b: u16) {
    if this != st.idle_flag_fe2 {
        redraw_all_now_28ad(h, st); // 28e7-28ea
    }
    if this != 0 {
        st.idle_flag_fe2 = this; // 28f2-28f6
        st.pan_cell_564e = a; // 28fa-28fe
        st.pan_cell_564c = b; // 2902-2905
        gate_set_260f(h, st, this, 1); // 2908-2916
    }
}

/// `idle_get_291d` (asm 291d-2938; twin 0x2a45) — return the idle thing
/// dword (`mov dx,[0xfe4]; mov ax,[0xfe2]`).
pub fn idle_get_291d(st: &DgroupState) -> u32 {
    st.idle_flag_fe2
}

/// `drag_gate_2939` (asm 2939-2986; twin 0x2a61) — only the idle thing
/// may drag: idle == 0 → 0; idle == this → `drag_track_2653(this, p3,
/// p4)` then 1; otherwise `redraw_all_now` and 0.
pub fn drag_gate_2939(
    h: &mut dyn Seg1020Host,
    st: &mut DgroupState,
    this: u32,
    p3: u32,
    p4: u32,
) -> u8 {
    let idle = st.idle_flag_fe2;
    if idle == 0 {
        return 0; // 2950-2952
    }
    if idle == this {
        // 295c-2974: drag_track_2653(this, [bp+0xa], [bp+0xe])
        drag_track_2653(h, st, this, p3, p4);
        1 // 2977
    } else {
        redraw_all_now_28ad(h, st); // 297d-297e
        0 // 2981
    }
}

/// `pan_band_gate_2987` (asm 2987-29c0; twin 0x2aaf) — idle only:
/// `pan_band_275b(idle, a)` then 1, else 0.
pub fn pan_band_gate_2987(h: &mut dyn Seg1020Host, st: &mut DgroupState, a: u32) -> u8 {
    let idle = st.idle_flag_fe2;
    if idle == 0 {
        return 0; // 29bb
    }
    pan_band_275b(h, idle, a); // 29a0-29b2
    1 // 29b5
}

/// `pan_view_gate_29c1` (asm 29c1-29f4; twin 0x2ae9) — idle only:
/// `pan_view_279c(idle)` then 1, else 0.
pub fn pan_view_gate_29c1(h: &mut dyn Seg1020Host, st: &mut DgroupState) -> u8 {
    let idle = st.idle_flag_fe2;
    if idle == 0 {
        return 0; // 29ef
    }
    pan_view_279c(h, st, idle); // 29da-29e6
    1 // 29e9
}

/// `pan_arg_gate_29f5` (asm 29f5-2a26; twin 0x2b1d) — idle only:
/// `pan_arg_27df(idle, a)`; no return modeled (al = callee residue).
pub fn pan_arg_gate_29f5(h: &mut dyn Seg1020Host, st: &mut DgroupState, a: u32) {
    let idle = st.idle_flag_fe2;
    if idle != 0 {
        pan_arg_27df(h, idle, a); // 2a0e-2a20
    }
}

/// `pan_ret_gate_2a27` (asm 2a27-2a5c; twin 0x2b4f) — idle only: the
/// `pan_ret_2818(idle, a)` al; else 0 (asm 2a57).
pub fn pan_ret_gate_2a27(h: &mut dyn Seg1020Host, st: &mut DgroupState, a: u32) -> u8 {
    let idle = st.idle_flag_fe2;
    if idle == 0 {
        return 0; // 2a57: mov al,0
    }
    pan_ret_2818(h, idle, a) // 2a40-2a50
}

/// `scroll_up_2a5d` (asm 2a5d-2acc; twin 0x2b85) — effect 0: slide a
/// `step`-tall band up the ds:[0xffc] rect (step ≤ 0 → 10, signed)
/// until word1 goes non-positive, invalidating through view_c; abort on
/// the tick probe.
pub fn scroll_up_2a5d(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 2a8b-2a91
    let slot = lp(-0xa);
    wr_rect(h, slot, st.fx_rect_0ffc(0xffc)); // 2a73-2a88
    let view = st.view_c_6316;
    while (rd_rect(h, slot)[1] as i16) > 0 {
        // 2a94-2a97: word1 -= si; word3 += si
        let r = rd_rect(h, slot);
        wr_rect(h, slot, [r[0], r[1].wrapping_sub(si), r[2], r[3].wrapping_add(si)]);
        h.invalidate_e9(slot, slot, view); // 2a9a-2ab1
        if h.tick_1800() != 0 {
            break; // 2ab4-2abd
        }
    }
}

/// `ripple_2acd` (asm 2acd-346b; twin 0x2bf5) — effect 12: widen the
/// ds:[0x1004] rect by (vstep on word1/3, hstep on word0/2 — defaults
/// 10/10, signed), clamp to the 0x1e0/0x280 screen, invalidate it, then
/// ripple four equal strips (A..D at ss:[bp-0x12/-0x1a/-0x22/-0x2a])
/// outward one step per iteration until the tick probe fires or the
/// strips cover the screen.
pub fn ripple_2acd(h: &mut dyn Seg1020Host, st: &DgroupState, vstep: u16, hstep: u16) {
    let si = if (vstep as i16) > 0 { vstep } else { 0xa }; // 2aff-2b05
    let di = if (hstep as i16) > 0 { hstep } else { 0xa }; // 2b06-2b0c
    let view = st.view_c_6316;
    let r_at = lp(-0xa);
    let mut r = st.fx_rect_0ffc(0x1004); // 2ae7-2afd
    r[1] = r[1].wrapping_sub(si); // 2b0d
    r[3] = r[3].wrapping_add(si); // 2b1b
    if (r[3] as i16 as i32) > 0x280 {
        r[3] = 0x280; // 2b1e-2b29
    }
    r[0] = r[0].wrapping_sub(di); // 2b2a
    if (r[0] as i16) < 0 {
        r[0] = 0; // 2b2d-2b37
    }
    r[2] = r[2].wrapping_add(di); // 2b38
    if (r[2] as i16 as i32) > 0x1e0 {
        r[2] = 0x1e0; // 2b3b-2b46
    }
    wr_rect(h, r_at, r);
    h.invalidate_e9(r_at, r_at, view); // 2b47-2b5e
    // 2b61-3359: the compiler's unrolled `A = B = C = D = r` (each slot
    // 8 bytes, copies chained word-by-word).
    let a_at = lp(-0x12);
    let b_at = lp(-0x1a);
    let c_at = lp(-0x22);
    let d_at = lp(-0x2a);
    wr_rect(h, a_at, r);
    wr_rect(h, b_at, r);
    wr_rect(h, c_at, r);
    wr_rect(h, d_at, r);
    loop {
        // 335c-33ce: A.x0 -= di (clamp ≥ 0), A.x1 = A.x0 + di,
        // A.y0 -= si, A.y1 += si
        let a = rd_rect(h, a_at);
        let a0 = (a[0].wrapping_sub(di) as i16).max(0) as u16;
        wr_rect(h, a_at, [a0, a[1].wrapping_sub(si), a0.wrapping_add(di), a[3].wrapping_add(si)]);
        // 3378-3393: B.y0 -= si (clamp ≥ 0), B.y1 = B.y0 + si,
        // B.x0 -= di, B.x1 += di
        let b = rd_rect(h, b_at);
        let b1 = (b[1].wrapping_sub(si) as i16).max(0) as u16;
        wr_rect(
            h,
            b_at,
            [b[0].wrapping_sub(di), b1, b[2].wrapping_add(di), b1.wrapping_add(si)],
        );
        // 3394-33c7: C.x1 += di (clamp ≤ 0x1e0), C.x0 = C.x1 - di,
        // C.y0 -= si, C.y1 += si
        let c = rd_rect(h, c_at);
        let c2 = (c[2].wrapping_add(di) as i16 as i32).min(0x1e0) as u16;
        wr_rect(
            h,
            c_at,
            [c2.wrapping_sub(di), c[1].wrapping_sub(si), c2, c[3].wrapping_add(si)],
        );
        // 33b1-33cd: D.y1 += si (clamp ≤ 0x280), D.y0 = D.y1 - si,
        // D.x0 -= di, D.x1 += di
        let d = rd_rect(h, d_at);
        let d3 = (d[3].wrapping_add(si) as i16 as i32).min(0x280) as u16;
        wr_rect(
            h,
            d_at,
            [d[0].wrapping_sub(di), d3.wrapping_sub(si), d[2].wrapping_add(di), d3],
        );
        // 33ce-3435: invalidate A, B, C, D
        h.invalidate_e9(a_at, a_at, view);
        h.invalidate_e9(b_at, b_at, view);
        h.invalidate_e9(c_at, c_at, view);
        h.invalidate_e9(d_at, d_at, view);
        if h.tick_1800() != 0 {
            break; // 3436-343f
        }
        // 3441-3461: continue while strips remain inside the screen
        let b1v = rd_rect(h, b_at)[1] as i16;
        let a0v = rd_rect(h, a_at)[0] as i16;
        let c2v = rd_rect(h, c_at)[2] as i16 as i32;
        let d3v = rd_rect(h, d_at)[3] as i16 as i32;
        if !(b1v > 0 || a0v > 0 || c2v < 0x1e0 || d3v < 0x280) {
            break;
        }
    }
}

/// `dissolve_346c` (asm 346c-3560; twin 0x3594) — effect 1: random cell
/// dissolve over the ds:[0x100c] rect. `count` iterations (≤ 0 → 5000,
/// signed) of one `step`-square band (≤ 0 → 16) at
/// `(rand((w2/step))*step, rand((w3/step))*step)`, clamped to the
/// screen; abort on the tick probe. Tail: `paint_0c15(0)` +
/// `FUN_1020_10b0` (asm 354a-3557).
pub fn dissolve_346c(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16, count: u16) {
    let si = if (step as i16) > 0 { step } else { 0x10 }; // 349b-34a1
    let count = if (count as i16) > 0 { count } else { 0x1388 }; // 34a2-34ac
    let view = st.view_c_6316;
    let base = st.fx_rect_0ffc(0x100c); // 3480-349a
    let band_at = lp(-0x12);
    let mut counter: i32 = 0; // 34ad-34b4 (dword [bp-0x18])
    // 353d-3546: while (i32)count > counter (movsx compare)
    while (count as i16 as i32) > counter {
        // 34b8-34c9: wy = (i16)((rand(w3/step) * step) & 0xffff)
        let q1 = ((base[3] as i16) / (si as i16)) as u16;
        let wy = (h.rand_mod_112c(q1) as i16).wrapping_mul(si as i16) as u16;
        // 34cb-34dc: wx likewise from w2
        let q2 = ((base[2] as i16) / (si as i16)) as u16;
        let wx = (h.rand_mod_112c(q2) as i16).wrapping_mul(si as i16) as u16;
        // 34df-3513: band = (wx, wy, wx+step, wy+step), upper-clamped
        let x1 = wx.wrapping_add(si);
        let y1 = wy.wrapping_add(si);
        wr_rect(
            h,
            band_at,
            [
                wx,
                wy,
                if (x1 as i16 as i32) >= 0x1e0 { 0x1e0 } else { x1 },
                if (y1 as i16 as i32) >= 0x280 { 0x280 } else { y1 },
            ],
        );
        h.invalidate_e9(band_at, band_at, view); // 3514-352b
        if h.tick_1800() != 0 {
            break; // 352e-3537
        }
        counter += 1; // 3539-353c
    }
    h.paint_0c15(0); // 354a-3551
    FUN_1020_10b0(h); // 3554-3557
}

/// `wipe_up_3561` (asm 3561-35d5; twin 0x3689) — effect 2: slide a
/// `step`-tall band up the ds:[0x1014] rect until word1 goes
/// non-positive; tick-abortable.
pub fn wipe_up_3561(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 358f-3595
    let slot = lp(-0xa);
    wr_rect(h, slot, st.fx_rect_0ffc(0x1014)); // 3577-358c
    let view = st.view_c_6316;
    while (rd_rect(h, slot)[1] as i16) > 0 {
        // 3598-35a2: word1 -= si; word3 = word1 + si
        let r = rd_rect(h, slot);
        let r1 = r[1].wrapping_sub(si);
        wr_rect(h, slot, [r[0], r1, r[2], r1.wrapping_add(si)]);
        h.invalidate_e9(slot, slot, view); // 35a3-35ba
        if h.tick_1800() != 0 {
            break; // 35bd-35c6
        }
    }
}

/// `wipe_down_35d6` (asm 35d6-364b; twin 0x36fe) — effect 3: slide a
/// `step`-tall band down the ds:[0x101c] rect until word3 reaches
/// 0x280 (signed); tick-abortable.
pub fn wipe_down_35d6(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 3604-360a
    let slot = lp(-0xa);
    wr_rect(h, slot, st.fx_rect_0ffc(0x101c)); // 35ec-3601
    let view = st.view_c_6316;
    while (rd_rect(h, slot)[3] as i16 as i32) < 0x280 {
        // 360d-3617: word3 += si; word1 = word3 - si
        let r = rd_rect(h, slot);
        let r3 = r[3].wrapping_add(si);
        wr_rect(h, slot, [r[0], r3.wrapping_sub(si), r[2], r3]);
        h.invalidate_e9(slot, slot, view); // 3618-362f
        if h.tick_1800() != 0 {
            break; // 3632-363b
        }
    }
}

/// `wipe_up_pair_364c` (asm 364c-373c; twin 0x3774) — effect 4: sprite
/// reveal (two invalidate shapes per step). From the ds:[0x1024/0x102c/
/// 0x1034/0x103c] rects: m.y0 -= si, m.y1 += si, r.w3 -= si, n.w3 += si;
/// `invalidate_e9(n, r, view_a)`; `invalidate_e9(p, m, view_c)`; r = n.
/// Loops while m.w3 < 0x280 (signed); tick-abortable.
pub fn wipe_up_pair_364c(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 36c2-36c8
    let (r_at, n_at, m_at, p_at) = (lp(-0xa), lp(-0x12), lp(-0x1a), lp(-0x22));
    wr_rect(h, r_at, st.fx_rect_0ffc(0x1024)); // 3662-3677
    wr_rect(h, n_at, st.fx_rect_0ffc(0x102c)); // 367a-368f
    wr_rect(h, m_at, st.fx_rect_0ffc(0x1034)); // 3692-36a7
    wr_rect(h, p_at, st.fx_rect_0ffc(0x103c)); // 36aa-36bf
    while (rd_rect(h, m_at)[3] as i16 as i32) < 0x280 {
        // 36cb-36d6: m.w1 -= si; m.w3 += si; r.w3 -= si; n.w3 += si
        let m = rd_rect(h, m_at);
        wr_rect(h, m_at, [m[0], m[1].wrapping_sub(si), m[2], m[3].wrapping_add(si)]);
        let r = rd_rect(h, r_at);
        wr_rect(h, r_at, [r[0], r[1], r[2], r[3].wrapping_sub(si)]);
        let n = rd_rect(h, n_at);
        wr_rect(h, n_at, [n[0], n[1], n[2], n[3].wrapping_add(si)]);
        h.invalidate_e9(n_at, r_at, st.view_a_62d2); // 36d7-36ee
        h.invalidate_e9(p_at, m_at, st.view_c_6316); // 36f1-3708
        // 370b-3722: r = n
        let n2 = rd_rect(h, n_at);
        wr_rect(h, r_at, n2);
        if h.tick_1800() != 0 {
            break; // 3723-372c
        }
    }
}

/// `wipe_down_pair_373d` (asm 373d-382c; twin 0x3865) — effect 5: like
/// 364c on the ds:[0x1044..0x1062] rects, mirrored: m.w3 += si,
/// m.w1 -= si, r.w1 += si, n.w3 -= si; loops while m.w1 > 0 (signed).
pub fn wipe_down_pair_373d(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 37b3-37b9
    let (r_at, n_at, m_at, p_at) = (lp(-0xa), lp(-0x12), lp(-0x1a), lp(-0x22));
    wr_rect(h, r_at, st.fx_rect_0ffc(0x1044)); // 3753-3768
    wr_rect(h, n_at, st.fx_rect_0ffc(0x104c)); // 376b-3780
    wr_rect(h, m_at, st.fx_rect_0ffc(0x1054)); // 3783-3798
    wr_rect(h, p_at, st.fx_rect_0ffc(0x105c)); // 379b-37b0
    while (rd_rect(h, m_at)[1] as i16) > 0 {
        // 37bc-37c7: m.w3 += si; m.w1 -= si; r.w1 += si; n.w3 -= si
        let m = rd_rect(h, m_at);
        wr_rect(h, m_at, [m[0], m[1].wrapping_sub(si), m[2], m[3].wrapping_add(si)]);
        let r = rd_rect(h, r_at);
        wr_rect(h, r_at, [r[0], r[1].wrapping_add(si), r[2], r[3]]);
        let n = rd_rect(h, n_at);
        wr_rect(h, n_at, [n[0], n[1], n[2], n[3].wrapping_sub(si)]);
        h.invalidate_e9(n_at, r_at, st.view_a_62d2); // 37c8-37df
        h.invalidate_e9(p_at, m_at, st.view_c_6316); // 37e2-37f9
        let n2 = rd_rect(h, n_at);
        wr_rect(h, r_at, n2); // 37fc-3811
        if h.tick_1800() != 0 {
            break; // 3814-381d
        }
    }
}

/// `wipe_right_pair_382d` (asm 382d-391c; twin 0x3955) — effect 6:
/// horizontal pair wipe on the ds:[0x1064..0x1082] rects: m.w2 += si,
/// m.w0 -= si, r.w0 += si, n.w2 -= si; loops while m.w0 > 0 (signed).
pub fn wipe_right_pair_382d(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 38a3-38a9
    let (r_at, n_at, m_at, p_at) = (lp(-0xa), lp(-0x12), lp(-0x1a), lp(-0x22));
    wr_rect(h, r_at, st.fx_rect_0ffc(0x1064)); // 3843-3858
    wr_rect(h, n_at, st.fx_rect_0ffc(0x106c)); // 385b-3870
    wr_rect(h, m_at, st.fx_rect_0ffc(0x1074)); // 3873-3888
    wr_rect(h, p_at, st.fx_rect_0ffc(0x107c)); // 388b-38a0
    while (rd_rect(h, m_at)[0] as i16) > 0 {
        // 38ac-38b7: m.w2 += si; m.w0 -= si; r.w0 += si; n.w2 -= si
        let m = rd_rect(h, m_at);
        wr_rect(h, m_at, [m[0].wrapping_sub(si), m[1], m[2].wrapping_add(si), m[3]]);
        let r = rd_rect(h, r_at);
        wr_rect(h, r_at, [r[0].wrapping_add(si), r[1], r[2], r[3]]);
        let n = rd_rect(h, n_at);
        wr_rect(h, n_at, [n[0], n[1], n[2].wrapping_sub(si), n[3]]);
        h.invalidate_e9(n_at, r_at, st.view_a_62d2); // 38b8-38cf
        h.invalidate_e9(p_at, m_at, st.view_c_6316); // 38d2-38e9
        let n2 = rd_rect(h, n_at);
        wr_rect(h, r_at, n2); // 38ec-3901
        if h.tick_1800() != 0 {
            break; // 3904-390d
        }
    }
}

/// `wipe_left_pair_391d` (asm 391d-3a0c; twin 0x3a45) — effect 7:
/// horizontal pair wipe on the ds:[0x1084..0x10a2] rects: m.w0 -= si,
/// m.w2 += si, r.w2 -= si, n.w0 += si; loops while m.w2 < 0x1e0.
pub fn wipe_left_pair_391d(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 3993-3999
    let (r_at, n_at, m_at, p_at) = (lp(-0xa), lp(-0x12), lp(-0x1a), lp(-0x22));
    wr_rect(h, r_at, st.fx_rect_0ffc(0x1084)); // 3933-3948
    wr_rect(h, n_at, st.fx_rect_0ffc(0x108c)); // 394b-3960
    wr_rect(h, m_at, st.fx_rect_0ffc(0x1094)); // 3963-3978
    wr_rect(h, p_at, st.fx_rect_0ffc(0x109c)); // 397b-3990
    while (rd_rect(h, m_at)[2] as i16 as i32) < 0x1e0 {
        // 399c-39a7: m.w0 -= si; m.w2 += si; r.w2 -= si; n.w0 += si
        let m = rd_rect(h, m_at);
        wr_rect(h, m_at, [m[0].wrapping_sub(si), m[1], m[2].wrapping_add(si), m[3]]);
        let r = rd_rect(h, r_at);
        wr_rect(h, r_at, [r[0], r[1], r[2].wrapping_sub(si), r[3]]);
        let n = rd_rect(h, n_at);
        wr_rect(h, n_at, [n[0].wrapping_add(si), n[1], n[2], n[3]]);
        h.invalidate_e9(n_at, r_at, st.view_a_62d2); // 39a8-39bf
        h.invalidate_e9(p_at, m_at, st.view_c_6316); // 39c2-39d9
        let n2 = rd_rect(h, n_at);
        wr_rect(h, r_at, n2); // 39dc-39f1
        if h.tick_1800() != 0 {
            break; // 39f4-39fd
        }
    }
}

/// `wipe_down_two_3a0e` (asm 3a0e-3a95; twin 0x3b36) — effect 8:
/// two-rect wipe on ds:[0x10a4] (r) / [0x10ac] (n): r.w3 += si,
/// n.w1 -= si; loops while n.w1 > 0 (signed).
pub fn wipe_down_two_3a0e(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 3a54-3a5a
    let (r_at, n_at) = (lp(-0xa), lp(-0x12));
    wr_rect(h, r_at, st.fx_rect_0ffc(0x10a4)); // 3a24-3a39
    wr_rect(h, n_at, st.fx_rect_0ffc(0x10ac)); // 3a3c-3a51
    let view = st.view_c_6316;
    while (rd_rect(h, n_at)[1] as i16) > 0 {
        // 3a5d-3a62: r.w3 += si; n.w1 -= si
        let r = rd_rect(h, r_at);
        wr_rect(h, r_at, [r[0], r[1], r[2], r[3].wrapping_add(si)]);
        let n = rd_rect(h, n_at);
        wr_rect(h, n_at, [n[0], n[1].wrapping_sub(si), n[2], n[3]]);
        h.invalidate_e9(n_at, r_at, view); // 3a63-3a7a
        if h.tick_1800() != 0 {
            break; // 3a7d-3a86
        }
    }
}

/// `wipe_up_two_3a96` (asm 3a96-3b1e; twin 0x3bbe) — effect 9:
/// two-rect wipe on ds:[0x10b4] (r) / [0x10bc] (n): r.w1 -= si,
/// n.w3 += si; loops while n.w3 < 0x280 (signed).
pub fn wipe_up_two_3a96(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 3adc-3ae2
    let (r_at, n_at) = (lp(-0xa), lp(-0x12));
    wr_rect(h, r_at, st.fx_rect_0ffc(0x10b4)); // 3aac-3ac1
    wr_rect(h, n_at, st.fx_rect_0ffc(0x10bc)); // 3ac4-3ad9
    let view = st.view_c_6316;
    while (rd_rect(h, n_at)[3] as i16 as i32) < 0x280 {
        // 3ae5-3aea: r.w1 -= si; n.w3 += si
        let r = rd_rect(h, r_at);
        wr_rect(h, r_at, [r[0], r[1].wrapping_sub(si), r[2], r[3]]);
        let n = rd_rect(h, n_at);
        wr_rect(h, n_at, [n[0], n[1], n[2], n[3].wrapping_add(si)]);
        h.invalidate_e9(n_at, r_at, view); // 3aeb-3b02
        if h.tick_1800() != 0 {
            break; // 3b05-3b0e
        }
    }
}

/// `wipe_right_two_3b1f` (asm 3b1f-3ba6; twin 0x3c47) — effect 10:
/// two-rect wipe on ds:[0x10c4] (r) / [0x10cc] (n): r.w2 += si,
/// n.w0 -= si; loops while n.w0 > 0 (signed).
pub fn wipe_right_two_3b1f(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 3b65-3b6b
    let (r_at, n_at) = (lp(-0xa), lp(-0x12));
    wr_rect(h, r_at, st.fx_rect_0ffc(0x10c4)); // 3b35-3b4a
    wr_rect(h, n_at, st.fx_rect_0ffc(0x10cc)); // 3b4d-3b62
    let view = st.view_c_6316;
    while (rd_rect(h, n_at)[0] as i16) > 0 {
        // 3b6e-3b73: r.w2 += si; n.w0 -= si
        let r = rd_rect(h, r_at);
        wr_rect(h, r_at, [r[0], r[1], r[2].wrapping_add(si), r[3]]);
        let n = rd_rect(h, n_at);
        wr_rect(h, n_at, [n[0].wrapping_sub(si), n[1], n[2], n[3]]);
        h.invalidate_e9(n_at, r_at, view); // 3b74-3b8b
        if h.tick_1800() != 0 {
            break; // 3b8e-3b97
        }
    }
}

/// `wipe_left_two_3ba7` (asm 3ba7-3c2f; twin 0x3ccf) — effect 11:
/// two-rect wipe on ds:[0x10d4] (r) / [0x10dc] (n): r.w0 -= si,
/// n.w2 += si; loops while n.w2 < 0x1e0 (signed).
pub fn wipe_left_two_3ba7(h: &mut dyn Seg1020Host, st: &DgroupState, step: u16) {
    let si = if (step as i16) > 0 { step } else { 0xa }; // 3bed-3bf3
    let (r_at, n_at) = (lp(-0xa), lp(-0x12));
    wr_rect(h, r_at, st.fx_rect_0ffc(0x10d4)); // 3bbd-3bd2
    wr_rect(h, n_at, st.fx_rect_0ffc(0x10dc)); // 3bd5-3bea
    let view = st.view_c_6316;
    while (rd_rect(h, n_at)[2] as i16 as i32) < 0x1e0 {
        // 3bf6-3bfb: r.w0 -= si; n.w2 += si
        let r = rd_rect(h, r_at);
        wr_rect(h, r_at, [r[0].wrapping_sub(si), r[1], r[2], r[3]]);
        let n = rd_rect(h, n_at);
        wr_rect(h, n_at, [n[0], n[1], n[2].wrapping_add(si), n[3]]);
        h.invalidate_e9(n_at, r_at, view); // 3bfc-3c13
        if h.tick_1800() != 0 {
            break; // 3c16-3c1f
        }
    }
}

/// `fx_dispatch_3c30` (asm 3c30-3d2e; twin 0x3d58) — the effect
/// dispatcher: idle pump, then the 13-way cs:[0x3d2f] jump table over
/// `kind` (`ja` past 12 skips the switch; table = data, classified):
/// 0 scroll_up_2a5d · 1 dissolve_346c · 2 wipe_up_3561 · 3
/// wipe_down_35d6 · 4 wipe_up_pair_364c · 5 wipe_down_pair_373d · 6
/// wipe_right_pair_382d · 7 wipe_left_pair_391d · 8 wipe_down_two_3a0e
/// · 9 wipe_up_two_3a96 · 10 wipe_right_two_3b1f · 11 wipe_left_two_3ba7
/// · 12 ripple_2acd. Callees get (a=[bp+8] as step/first, b=[bp+0xa] as
/// count/second). Tail: invalidate the ds:[0x10e4] closing frame and
/// `post_fx_2f5`.
pub fn fx_dispatch_3c30(h: &mut dyn Seg1020Host, st: &DgroupState, kind: u16, a: u16, b: u16) {
    FUN_1020_10b0(h); // 3c4a-3c4d
    match kind {
        // 3c4e-3c54: bx = kind; cmp 0xc; ja 0x3cef
        0 => scroll_up_2a5d(h, st, a),        // 3c5f
        1 => dissolve_346c(h, st, a, b),      // 3c76
        2 => wipe_up_3561(h, st, a),          // 3c81
        3 => wipe_down_35d6(h, st, a),        // 3c8c
        4 => wipe_up_pair_364c(h, st, a),     // 3c97
        5 => wipe_down_pair_373d(h, st, a),   // 3ca2
        6 => wipe_right_pair_382d(h, st, a),  // 3cad
        7 => wipe_left_pair_391d(h, st, a),   // 3cb8
        8 => wipe_down_two_3a0e(h, st, a),    // 3cc3
        9 => wipe_up_two_3a96(h, st, a),      // 3cce
        10 => wipe_right_two_3b1f(h, st, a),  // 3cd9
        11 => wipe_left_two_3ba7(h, st, a),   // 3ce4
        12 => ripple_2acd(h, st, a, b),       // 3c6b
        _ => {}
    }
    // 3cef-3d1e: closing frame ds:[0x10e4] invalidate
    let slot = lp(-0xa);
    wr_rect(h, slot, st.fx_rect_0ffc(0x10e4));
    h.invalidate_e9(slot, slot, st.view_c_6316);
    h.post_fx_2f5(); // 3d21
}

// ---- UNLOCK-only record getters (asm UNLOCK 1020, the segment's extra
// 0x128: gap 1f10..2037; no HH16 twin exists — HH16 0x1f10 is the landed
// `FUN_1020_1f10`). Each null-arm tail (e.g. 1f33 `xor ax,ax`) is
// unreferenced dead code — NO conditional encodes it — so the null case
// here is the fault-guard law, returning the dead arm's values. ----

/// `unlock_getter_1f14` (asm 1f14-1f38) — rec → far ptr at rec+0x14 →
/// the word it addresses; null-guard returns 0 (dead tail 1f33).
pub fn unlock_getter_1f14(h: &mut dyn Seg1020Host, rec: u32) -> u16 {
    if rec == 0 {
        return 0; // dead tail 1f33-1f38
    }
    let p = far32(read_u32(h, far_add(far32(rec), 0x14))); // 1f25-1f2b
    let w = h.mem_read(p, 2);
    u16::from_le_bytes([w[0], w[1]])
}

/// `unlock_getter_1f39` (asm 1f39-1f5a) — word at rec+0x1e; null-guard 0
/// (dead tail 1f55).
pub fn unlock_getter_1f39(h: &mut dyn Seg1020Host, rec: u32) -> u16 {
    if rec == 0 {
        return 0; // dead tail 1f55-1f5a
    }
    let w = h.mem_read(far_add(far32(rec), 0x1e), 2);
    u16::from_le_bytes([w[0], w[1]])
}

/// `unlock_getter_1f5b` (asm 1f5b-1f7c) — word at rec+0x34; null-guard 0
/// (dead tail 1f77).
pub fn unlock_getter_1f5b(h: &mut dyn Seg1020Host, rec: u32) -> u16 {
    if rec == 0 {
        return 0; // dead tail 1f77-1f7c
    }
    let w = h.mem_read(far_add(far32(rec), 0x34), 2);
    u16::from_le_bytes([w[0], w[1]])
}

/// `unlock_getter_1f7d` (asm 1f7d-1fba) — the dword at rec+0x18 (the
/// `shld edx,eax,0x10` rebuilds dx = high word; ax already holds the low
/// word). The dead tail (1fab) would return ds:[0x8e6] shifted — the
/// null-guard returns 0.
pub fn unlock_getter_1f7d(h: &mut dyn Seg1020Host, rec: u32) -> u32 {
    if rec == 0 {
        return 0; // dead tail 1fab-1fba loads ds:[0x8e6]
    }
    read_u32(h, far_add(far32(rec), 0x18)) // 1f97-1fa3
}

/// `unlock_getter_1fbb` (asm 1fbb-1fe2) — the dword at rec+0x40 (dx =
/// [rec+0x42], ax = [rec+0x40]); null-guard 0 (dead tail 1fdb zeroes
/// both).
pub fn unlock_getter_1fbb(h: &mut dyn Seg1020Host, rec: u32) -> u32 {
    if rec == 0 {
        return 0; // dead tail 1fdb-1fe2
    }
    read_u32(h, far_add(far32(rec), 0x40)) // 1fcc-1fd6
}

/// `unlock_getter_1fe3` (asm 1fe3-2004) — word at rec+0x36; null-guard 0
/// (dead tail 1fff).
pub fn unlock_getter_1fe3(h: &mut dyn Seg1020Host, rec: u32) -> u16 {
    if rec == 0 {
        return 0; // dead tail 1fff-2004
    }
    let w = h.mem_read(far_add(far32(rec), 0x36), 2);
    u16::from_le_bytes([w[0], w[1]])
}

/// `unlock_get_2005` (asm 2005-201c) — the word ds:[0x5a30].
pub fn unlock_get_2005(st: &DgroupState) -> u16 {
    st.un_cell_5a30
}

/// `unlock_set_201d` (asm 201d-2037) — store [bp+6] into ds:[0x5a30].
pub fn unlock_set_201d(st: &mut DgroupState, v: u16) {
    st.un_cell_5a30 = v; // 202e-2033
}

/// `FUN_1020_1dec` (Ghidra-unemitted; asm 1dec-1e0a) — the editor-vtable
/// **+0x78 entry** (byte-verified: the 1078 builder stores `mov word
/// es:[bx+0x78], 0xffff` at 0x0557 with the seg/off fixups at operands
/// 0x555/0x55b both → 1020:1dec; neighbor +0x7c → 1020:1e55). The HH16
/// twin of [`unlock_getter_1f14`]: rec → far ptr at rec+0x14 → the word
/// it addresses; the null-guard returns 0 (dead tail 1e0b-1e10). MAIN16
/// reads the thing's first cel word through it: `(+0x78)(thing.off,
/// thing.seg)` — FUN_1008_03c3 (main16_raw.c:5675, result → rec+4) and
/// FUN_1050_1c91 (:11815, result → rec+0xc).
pub fn FUN_1020_1dec(h: &mut dyn Seg1020Host, rec: u32) -> u16 {
    if rec == 0 {
        return 0; // dead tail 1e0b-1e10
    }
    let p = far32(read_u32(h, far_add(far32(rec), 0x14))); // 1e00-1e04
    let w = h.mem_read(p, 2);
    u16::from_le_bytes([w[0], w[1]])
}

/// `FUN_1020_1e55` (Ghidra-unemitted; asm 1e55-1e82) — the editor-vtable
/// **+0x7c entry** (builder stores at 0x0566/0x0560, fixups 0x564/0x56a →
/// 1020:1e55). The HH16 twin of [`unlock_getter_1f7d`]: the dword at
/// rec+0x18, returned dx:ax via the `shld edx,eax,0x10` rebuild (ax
/// already holds the low word). Frame reserve 4 (`mov ax,4`, asm 0x1e5f);
/// the dword local ss:[bp-6] is a dead spill of ds:[0xff8] (asm 0x1e67-
/// 0x1e6b — only the dead unwind tail 1e83-1e92 ever reads it back, the
/// UNLOCK twin's tail reads ds:[0x8e6] instead). MAIN16 site: FUN_1050_19d6
/// (main16_raw.c:10651) passes the far thing at param_1+0x6c/0x6e and
/// discards the return.
pub fn FUN_1020_1e55(h: &mut dyn Seg1020Host, rec: u32) -> u32 {
    if rec == 0 {
        return 0; // dead tail 1e83-1e92 loads ds:[0xff8]
    }
    read_u32(h, far_add(far32(rec), 0x18)) // 1e6f-1e77
}

// =====================================================================
// seg 1018 — ported bodies
// =====================================================================

/// `FUN_1018_06ff` (hh16_raw.c:5891-5905 | unlock_raw.c:5666-5680; asm
/// 1018:06ff-0716) — return the flag byte ds:[0x508a] (UNLOCK 0x4772).
pub fn FUN_1018_06ff(st: &DgroupState) -> u8 {
    st.flag_508a // 0710: mov al,[0x508a]
}

/// `FUN_1018_0e30` (hh16_raw.c:5906-5920 | unlock_raw.c:5681-5695; asm
/// 1018:0e30-0e47) — return the cursor-shape cache word ds:[0xf74]
/// (UNLOCK 0x862).
pub fn FUN_1018_0e30(st: &DgroupState) -> u16 {
    st.cursor_f74 // 0e41: mov ax,[0xf74]
}

/// `FUN_1018_0e48` (hh16_raw.c:5921-5936 | unlock_raw.c:5696-5711; asm
/// 1018:0e48-0e62) — set the cursor-shape cache word ds:[0xf74].
pub fn FUN_1018_0e48(st: &mut DgroupState, v: u16) {
    st.cursor_f74 = v; // 0e59-0e5c
}

/// `FUN_1018_1800` (Ghidra-unemitted; asm 1800-1820) — the editor-vtable
/// **+0x5a8 entry** (builder stores `mov word es:[bx+0x5a8], 0xffff` at
/// 1078:0x1a50, seg/off fixups 0x1a4e/0x1a55 → 1018:1800; the +0x5ac
/// neighbor is the 1821 twin → 10a8:04ae — NOT this body, and NOT the
/// mouse band). Pure forwarder: probe, `push dword [bp+6]` (size), the
/// reloc lcall → **10a8:03dd** (operand 0x1816), `add sp,4` → dx:ax =
/// the streamable block. MAIN16: FUN_1010_0073 (main16_raw.c:6727) — the
/// demo-nag band re-allocates the block it just freed through +0x5b0
/// (DAT_11c0_4f14 = (+0x5a8)(...)).
pub fn FUN_1018_1800(h: &mut dyn Seg1020Host, size: u32) -> u32 {
    h.stream_open_03dd(size) // asm 0x1815: lcall 10a8:03dd
}

/// `FUN_1018_1842` (Ghidra-unemitted; asm 1842-1864) — the editor-vtable
/// **+0x5b0 entry** (builder stores at 1078:0x1a72/0x1a6b, fixups
/// 0x1a70/0x1a77 → 1018:1842). Pure forwarder: probe, `push [bp+8];
/// push [bp+6]` (the block far), the reloc lcall → **1120:0ddd**
/// (operand 0x185a — dispose-handle), `add sp,4`; void. MAIN16:
/// FUN_1010_0073 (main16_raw.c:6720) disposes DAT_11c0_4f14 then zeroes
/// it before the MessageBox + re-alloc.
pub fn FUN_1018_1842(h: &mut dyn Seg1020Host, block: u32) {
    h.dispose_handle_0ddd(block) // asm 0x1859: lcall 1120:0ddd
}

/// `FUN_1018_11a4` (hh16_raw.c:5937-5960 | unlock_raw.c:5712-5735; asm
/// 1018:11a4-11f6, byte-identical in both binaries) — "same target"
/// test: both null, or both non-null with equal far strings
/// (`FUN_1000_153a` == 0).
pub fn FUN_1018_11a4(h: &mut dyn Seg1020Host, a: u32, b: u32) -> u8 {
    if a == 0 && b == 0 {
        return 1; // 11b5-11eb
    }
    if a != 0 && b != 0 && h.far_strcmp_153a(a, b) == 0 {
        return 1; // 11c5-11e9 (ax==0 → al=1)
    }
    0 // 11f1
}

/// `FUN_1018_13a3` (hh16_raw.c:6006-6036 | unlock_raw.c:5781-5811; asm
/// 1018:13a3-1405) — save the current cursor shape into *out, then set
/// the new one: the record's inner shape (rec->[8] deref → word +0x3f)
/// unless it is −1 (no set at all), else the ds:[0xf74] default.
pub fn FUN_1018_13a3(h: &mut dyn Seg1020Host, st: &DgroupState, out: Far, rec: u32) {
    // 13b4: cursor_get_16cf() (lcall, no stack cleanup)
    let cur = h.cursor_get_16cf();
    // 13b9-13be: *out = ax
    h.mem_write(out, &cur.to_le_bytes());
    // 13bf-13cf: rec == 0 or rec->[8] == 0 → default
    if rec == 0 {
        h.cursor_set_1745(st.cursor_f74); // 13f6-13ff
        return;
    }
    let rf = far32(rec);
    let iw = h.mem_read(far_add(rf, 8), 4);
    let inner = u32::from_le_bytes([iw[0], iw[1], iw[2], iw[3]]);
    if inner == 0 {
        h.cursor_set_1745(st.cursor_f74); // 13f6-13ff
        return;
    }
    // 13d1-13df: shape = inner->[0x3f]; −1 → exit WITHOUT a set
    let sw = h.mem_read(far_add(far32(inner), 0x3f), 2);
    let shape = u16::from_le_bytes([sw[0], sw[1]]);
    if shape == 0xffff {
        return; // 13df-13f4: jmp 13f4 → 1402
    }
    // 13e1-13f2: cursor_set_1745(shape)
    h.cursor_set_1745(shape);
}

/// `FUN_1018_1406` (hh16_raw.c:6037-6051 | unlock_raw.c:5812-5826; asm
/// 1018:1406-1428) — restore: `cursor_set_1745(*out)`.
pub fn FUN_1018_1406(h: &mut dyn Seg1020Host, out: Far) {
    let w = h.mem_read(out, 2);
    let shape = u16::from_le_bytes([w[0], w[1]]);
    h.cursor_set_1745(shape); // 1417-1422
}

/// `FUN_1018_152b` (hh16_raw.c:6204-6218 | unlock_raw.c:5979-5993; asm
/// 1018:152b-159f, byte-identical in both binaries) — scroll set with
/// cursor save/restore: save+set via 13a3 (rec = p3), compute
/// `ax = v − rec->[0x10] + rec->[0x14]` (rec != 0), `scroll_set_134c(win,
/// ax)` keeping dx:ax, restore via 1406 (the binary pushes two residue
/// words the callee never reads — asm 1581-1590), return dx:ax.
pub fn FUN_1018_152b(
    h: &mut dyn Seg1020Host,
    st: &DgroupState,
    win: Far,
    v: u16,
    rec: u32,
) -> (u16, u16) {
    let out = lp(-8);
    // 1541-1550: FUN_1018_13a3(ss:&out, p3) — exact 4-word shape
    FUN_1018_13a3(h, st, out, rec);
    // 153e: si = [bp+0xa]
    // 1553-156d: ax = p3 ? si − [p3+0x10] + [p3+0x14] : si
    let ax = if rec == 0 {
        v
    } else {
        let rf = far32(rec);
        let a = h.mem_read(far_add(rf, 0x10), 2);
        let b = h.mem_read(far_add(rf, 0x14), 2);
        v.wrapping_sub(u16::from_le_bytes([a[0], a[1]]))
            .wrapping_add(u16::from_le_bytes([b[0], b[1]]))
    };
    // 156e-157a: scroll_set_134c(win dword [bp+6], ax) → dx:ax saved
    let r = h.scroll_set_134c(win, ax);
    // 1581-1590: FUN_1018_1406(ss:&out) — the pushes of ([bp+0xe],
    // [bp+0xc]) are caller residue; 1406 reads only param_1.
    FUN_1018_1406(h, out);
    r // 1593-1596: dx:[bp-4], ax:[bp-6]
}

/// `FUN_1018_1bf0` (hh16_raw.c:6347-6363 | unlock_raw.c:6122-6138; asm
/// 1018:1bf0-1c24) — free both roster arrays: `roster_02b6` on the far
/// VALUE at ds:[0x55ec] (UNLOCK 0x4cd4) and at ds:[0x55f0] (0x4cd8).
pub fn FUN_1018_1bf0(h: &mut dyn Seg1020Host, st: &DgroupState) {
    h.roster_02b6(st.arr_ptr_55ec); // 1c01-1c0e
    h.roster_02b6(st.arr_ptr_55f0); // 1c11-1c1e
}

/// `FUN_1018_1c51` (hh16_raw.c:6364-6383 | unlock_raw.c:6139-6158; asm
/// 1018:1c51-1c83) — forward the idx-th dword of the array at
/// *ds:[0x55ec] (UNLOCK 0x4cd4) to `gport_op_065d`.
pub fn FUN_1018_1c51(h: &mut dyn Seg1020Host, st: &DgroupState, idx: u16) {
    // 1c62: es:bx = dword ds:[0x55ec]; 1c66: es:bx = dword es:[bx]
    let base = far32(read_u32(h, st.arr_ptr_55ec));
    // 1c69-1c6f: bx += idx*4 (16-bit offset add, no seg carry)
    let entry = far_add(base, idx.wrapping_mul(4));
    // 1c71-1c7d: gport_op_065d(dword at entry)
    let arg = read_u32(h, entry);
    h.gport_op_065d(arg);
}

// =====================================================================
// small helpers
// =====================================================================

fn read_u32(h: &mut dyn Seg1020Host, at: Far) -> u32 {
    if at == Far::NULL {
        return 0; // fault-guard
    }
    let b = h.mem_read(at, 4);
    u32::from_le_bytes([b[0], b[1], b[2], b[3]])
}

// =====================================================================
// tests — hand-computed fixtures over the fake host (no recording host)
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    /// Deterministic fake host: flat far-memory map + a call log + knobs.
    struct Fake {
        mem: BTreeMap<(u16, u16), u8>,
        log: Vec<String>,
        /// scripted rect_op_0de0 results (popped front; default 1)
        rect_ops: Vec<u8>,
        strcmp_equal: bool,
        visibility: u8,
        add_rect_al: u8,
        scroll: (u16, u16),
        cursor: u16,
        query_rect: [u16; 4],
        drag_pos: u32,
        track_al: u8,
        /// scripted pump_17cb results (popped front; default 0)
        pumps: Vec<u8>,
        tick_al: u8,
        pan_al: u8,
        /// 1784 writes this into *pt (None leaves memory alone)
        track_point: Option<u32>,
        /// scripted rand_mod_112c results (popped front; default 0)
        rands: Vec<u16>,
        /// scripted newanim_alloc_060b results (popped front; default 0
        /// = exhausted, the ctor's failure arm)
        allocs: Vec<u32>,
        /// scripted sprite_load_2a0f results (popped front; default 0)
        sprites: Vec<u32>,
        /// scripted stream_open_03dd results (popped front; default 0)
        streams: Vec<u32>,
        /// scripted heap_error_029c results (popped front; default 0x2a)
        heap_errs: Vec<u16>,
    }

    impl Fake {
        fn new() -> Fake {
            Fake {
                mem: BTreeMap::new(),
                log: Vec::new(),
                rect_ops: Vec::new(),
                strcmp_equal: true,
                visibility: 1,
                add_rect_al: 1,
                scroll: (0x1111, 0x2222),
                cursor: 0x0f0f,
                query_rect: [1, 2, 3, 4],
                drag_pos: 0,
                track_al: 0,
                pumps: Vec::new(),
                tick_al: 0,
                pan_al: 0,
                track_point: None,
                rands: Vec::new(),
                allocs: Vec::new(),
                sprites: Vec::new(),
                streams: Vec::new(),
                heap_errs: Vec::new(),
            }
        }
        fn put(&mut self, at: Far, bytes: &[u8]) {
            for (i, b) in bytes.iter().enumerate() {
                self.mem.insert((at.seg, at.off.wrapping_add(i as u16)), *b);
            }
        }
        fn rd(&self, at: Far, len: u16) -> Vec<u8> {
            (0..len)
                .map(|i| self.mem.get(&(at.seg, at.off.wrapping_add(i))).copied().unwrap_or(0))
                .collect()
        }
        fn rd_u32(&self, at: Far) -> u32 {
            let b = self.rd(at, 4);
            u32::from_le_bytes([b[0], b[1], b[2], b[3]])
        }
        fn node(&mut self, at: Far, next: Far, prev: Far, flagged: bool) {
            self.put(at, &pack(next).to_le_bytes());
            self.put(at.disp(4), &pack(prev).to_le_bytes());
            self.put(at.disp(0x2d), &[flagged as u8]);
        }
    }

    impl Seg1020Host for Fake {
        fn mem_read(&mut self, at: Far, len: u16) -> Vec<u8> {
            self.rd(at, len)
        }
        fn mem_write(&mut self, at: Far, data: &[u8]) {
            self.put(at, data);
        }
        fn copy_480f(&mut self, dst: Far, src: Far, cx: u16) {
            let bytes = self.rd(src, cx);
            self.put(dst, &bytes);
            self.log.push(format!("copy dst={dst:?} src={src:?} cx={cx}"));
        }
        fn far_strcmp_153a(&mut self, a: u32, b: u32) -> u16 {
            self.log.push(format!("strcmp {a:#x} {b:#x}"));
            u16::from(!self.strcmp_equal)
        }
        fn rect_op_0de0(&mut self, a: u32, b: u32, c: u32) -> u8 {
            let r = self.rect_ops.pop().unwrap_or(1);
            self.log.push(format!("rop {a:#x} {b:#x} {c:#x} -> {r}"));
            // a real clip fills its out rect (arg a) — mirror the seeded
            // query rect so copy-based arms see deterministic bytes.
            let mut bytes = [0u8; 8];
            for (i, w) in self.query_rect.iter().enumerate() {
                bytes[i * 2..i * 2 + 2].copy_from_slice(&w.to_le_bytes());
            }
            self.put(far32(a), &bytes);
            r
        }
        fn rect_zero_0c32(&mut self, out: u32) {
            self.log.push(format!("rzero {out:#x}"));
        }
        fn rect_store_0073(&mut self, a: u32, b: u32, out: u32) {
            self.log.push(format!("rstore {a:#x} {b:#x} {out:#x}"));
        }
        fn sprite_draw_1651(&mut self, rect: Far, a: u32, b: u32, c: u16, d: u16) {
            self.log.push(format!("draw {rect:?} {a:#x} {b:#x} {c} {d}"));
        }
        fn stage_visible_4eed(&mut self, rec: u32) -> u8 {
            self.log.push(format!("vis {rec:#x}"));
            self.visibility
        }
        fn sprite_query_0e39(&mut self, obj: u32, out: Far) {
            let mut bytes = [0u8; 8];
            for (i, w) in self.query_rect.iter().enumerate() {
                bytes[i * 2..i * 2 + 2].copy_from_slice(&w.to_le_bytes());
            }
            self.put(out, &bytes);
            self.log.push(format!("query {obj:#x} {out:?}"));
        }
        fn blit_1eca(&mut self, dst: Far, spt: Far, r1: u32, r2: u32) {
            self.log.push(format!("blit {dst:?} {spt:?} {r1:#x} {r2:#x}"));
        }
        fn window_invalidate_1060(&mut self, obj: Far, rect: u32) {
            self.log.push(format!("inval {obj:?} {rect:#x}"));
        }
        fn batch_begin_1090_0000(&mut self, out: Far, ctx: u32) {
            self.log.push(format!("bbegin {out:?} {ctx:#x}"));
        }
        fn batch_end_1090_003a(&mut self, out: Far) {
            self.log.push(format!("bend {out:?}"));
        }
        fn gport_op_065d(&mut self, arg: u32) {
            self.log.push(format!("gp065d {arg:#x}"));
        }
        fn draw_gport_0fff(&mut self, rect: Far, ctx: u32) {
            self.log.push(format!("gp0fff {rect:?} {ctx:#x}"));
        }
        fn audio_lock_0cc1(&mut self) {
            self.log.push("lock".into());
        }
        fn dispose_handle_0ddd(&mut self, h: u32) {
            self.log.push(format!("dispose {h:#x}"));
        }
        fn release_0833(&mut self, this: Far) {
            self.log.push(format!("release {this:?}"));
        }
        fn script_begin_0225(&mut self, frame: Far) -> u8 {
            self.log.push(format!("begin {frame:?}"));
            1
        }
        fn layers_reset_01c9(&mut self, arg: Far) {
            self.log.push(format!("lreset {arg:?}"));
        }
        fn script_end_0270(&mut self, frame: Far) {
            self.log.push(format!("end {frame:?}"));
        }
        fn redraw_10a0_0000(&mut self, arg: Far) {
            self.log.push(format!("redraw {arg:?}"));
        }
        fn ui_begin_0378(&mut self) {
            self.log.push("uibegin".into());
        }
        fn cursor_get_16cf(&mut self) -> u16 {
            self.log.push("curget".into());
            self.cursor
        }
        fn cursor_set_1745(&mut self, shape: u16) {
            self.log.push(format!("curset {shape:#x}"));
        }
        fn scroll_set_134c(&mut self, win: Far, v: u16) -> (u16, u16) {
            self.log.push(format!("scroll {win:?} {v}"));
            self.scroll
        }
        fn roster_02b6(&mut self, ptr: Far) {
            self.log.push(format!("free {ptr:?}"));
        }
        fn idle_pump_0eb7(&mut self) {
            self.log.push("idle0eb7".into());
        }
        fn layers_sync_10c9(&mut self, head: Far) {
            self.log.push(format!("lsync {head:?}"));
        }
        fn vm_drain_1412(&mut self, arg: u16) {
            self.log.push(format!("drain {arg}"));
        }
        fn mark_01b0(&mut self, thing: u32, rect: Far) {
            self.log.push(format!("mark {thing:#x} {rect:?}"));
        }
        fn add_rect_03da(&mut self, thing: u32, rect: Far) -> u8 {
            self.log.push(format!("addrect {thing:#x} {rect:?}"));
            self.add_rect_al
        }
        fn fx_reveal_1688(&mut self, ctx: u32, obj: u32, rec: u32) {
            self.log.push(format!("fx1688 {ctx:#x} {obj:#x} {rec:#x}"));
        }
        fn gate_set_4978(&mut self, flag: u16, rec: u32) {
            self.log.push(format!("gate4978 {flag} {rec:#x}"));
        }
        fn drag_begin_4b58(&mut self, p4: u32, p3: u32, obj: u32, rec: u32) -> u32 {
            self.log.push(format!("begin4b58 {p4:#x} {p3:#x} {obj:#x} {rec:#x}"));
            self.drag_pos
        }
        fn drag_track_4c1d(&mut self, flag: Far, cur: u32, pos: u32, obj: u32, rec: u32) -> u8 {
            self.log.push(format!(
                "track4c1d {flag:?} {cur:#x} {pos:#x} {obj:#x} {rec:#x}"
            ));
            self.track_al
        }
        fn drag_end_4cdf(&mut self, obj: u32, rec: u32) {
            self.log.push(format!("end4cdf {obj:#x} {rec:#x}"));
        }
        fn pan_band_4d6f(&mut self, a: u32, obj: u32, rec: u32) {
            self.log.push(format!("pan4d6f {a:#x} {obj:#x} {rec:#x}"));
        }
        fn pan_view_4e11(&mut self, view: u32, obj: u32, rec: u32) {
            self.log.push(format!("pan4e11 {view:#x} {obj:#x} {rec:#x}"));
        }
        fn pan_arg_4f76(&mut self, a: u32, rec: u32) {
            self.log.push(format!("pan4f76 {a:#x} {rec:#x}"));
        }
        fn pan_ret_4fc5(&mut self, a: u32, rec: u32) -> u8 {
            self.log.push(format!("pan4fc5 {a:#x} {rec:#x}"));
            self.pan_al
        }
        fn invalidate_e9(&mut self, a: Far, b: Far, view: u32) {
            self.log.push(format!("inv_e9 {a:?} {b:?} {view:#x}"));
        }
        fn post_fx_2f5(&mut self) {
            self.log.push("post2f5".into());
        }
        fn track_point_1784(&mut self, pt: Far) {
            self.log.push(format!("trkpt {pt:?}"));
            if let Some(v) = self.track_point {
                self.put(pt, &v.to_le_bytes());
            }
        }
        fn pump_17cb(&mut self) -> u8 {
            self.log.push("pump17cb".into());
            if !self.pumps.is_empty() {
                self.pumps.remove(0)
            } else {
                0
            }
        }
        fn tick_1800(&mut self) -> u8 {
            self.log.push("tick1800".into());
            self.tick_al
        }
        fn rand_mod_112c(&mut self, n: u16) -> u16 {
            self.log.push(format!("rand {n}"));
            if !self.rands.is_empty() {
                self.rands.remove(0)
            } else {
                0
            }
        }
        fn ring_dispose_0b71(&mut self, this: u32) {
            self.log.push(format!("rdisp {this:#x}"));
        }
        fn setcel_07bc(&mut self, this: u32, v: u16) {
            self.log.push(format!("setcel {this:#x} {v}"));
        }
        fn paint_0c15(&mut self, arg: u32) {
            self.log.push(format!("paint {arg:#x}"));
        }
        fn vm_helper_1d8d(&mut self, cell_564c: u16, cell_564e: u32, idle: u32, flag: u16) {
            self.log
                .push(format!("vm1d8d {cell_564c} {cell_564e:#x} {idle:#x} {flag}"));
        }
        fn newanim_alloc_060b(&mut self, size: u32) -> u32 {
            let r = self.allocs.pop().unwrap_or(0);
            self.log.push(format!("alloc060b {size:#x} -> {r:#x}"));
            r
        }
        fn sprite_load_2a0f(&mut self, id: u16) -> u32 {
            let r = self.sprites.pop().unwrap_or(0);
            self.log.push(format!("sprite2a0f {id} -> {r:#x}"));
            r
        }
        fn stream_open_03dd(&mut self, size: u32) -> u32 {
            let r = self.streams.pop().unwrap_or(0);
            self.log.push(format!("stream03dd {size:#x} -> {r:#x}"));
            r
        }
        fn heap_error_029c(&mut self) -> u16 {
            let r = self.heap_errs.pop().unwrap_or(0x2a);
            self.log.push(format!("heaperr029c -> {r:#x}"));
            r
        }
        fn report_19ba(&mut self, w: u16, msg: Far, who: Far) {
            self.log.push(format!("report19ba {w:#x} {msg:?} {who:?}"));
        }
    }

    fn ent(w0: u16, w2: u16, dw4: u32, rect: [u16; 4]) -> TableEnt {
        TableEnt { w0, w2, dw4, rect }
    }

    // -- seg 1020 -------------------------------------------------------

    #[test]
    fn fun_1020_10b0_calls_idle_pump() {
        let mut h = Fake::new();
        FUN_1020_10b0(&mut h);
        assert_eq!(h.log, vec!["idle0eb7".to_string()]);
    }

    #[test]
    fn fun_1020_128c_sweeps_without_clip() {
        let mut h = Fake::new();
        let st = DgroupState {
            table_count_5656: 2,
            thing_table_5658: vec![
                ent(0x11, 0x22, 0x3333_4444, [10, 20, 30, 40]),
                ent(0x55, 0x66, 0x7777_8888, [50, 60, 70, 80]),
            ],
            ..Default::default()
        };
        FUN_1020_128c(&mut h, &st, 0xabcd, 0);
        // entry 0: copy from ds:0x5660, draw with the entry fields
        assert_eq!(h.log[0], format!("copy dst={:?} src={:?} cx=8", lp(-0xa), dg(0x5660)));
        assert_eq!(
            h.log[1],
            format!("draw {:?} {:#x} {:#x} {} {}", lp(-0xa), 0xabcd, 0x3333_4444, 0x22, 0x11)
        );
        assert_eq!(h.log[2], format!("copy dst={:?} src={:?} cx=8", lp(-0xa), dg(0x5670)));
        assert_eq!(
            h.log[3],
            format!("draw {:?} {:#x} {:#x} {} {}", lp(-0xa), 0xabcd, 0x7777_8888, 0x66, 0x55)
        );
        assert_eq!(h.log.len(), 4);
    }

    #[test]
    fn fun_1020_128c_sweeps_with_clip() {
        let mut h = Fake::new();
        h.rect_ops = vec![0, 1]; // entry0 keep, entry1 drop
        let st = DgroupState {
            table_count_5656: 2,
            thing_table_5658: vec![ent(1, 2, 3, [0; 4]), ent(4, 5, 6, [0; 4])],
            ..Default::default()
        };
        FUN_1020_128c(&mut h, &st, 7, 0x99);
        assert_eq!(
            h.log[1],
            format!("rop {:#x} {:#x} {:#x} -> 1", pack(lp(-0xa)), 0x99, pack(lp(-0xa)))
        );
        assert_eq!(h.log[2], format!("draw {:?} {:#x} {:#x} {} {}", lp(-0xa), 7, 3, 2, 1));
        // entry 1 dropped (copy + rop, no draw)
        assert_eq!(h.log.len(), 5);
        assert!(h.log[4].starts_with("rop") && h.log[4].ends_with("-> 0"));
    }

    #[test]
    fn fun_1020_1321_gates_and_switches() {
        // both zero → nothing at all
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        FUN_1020_1321(&mut h, &mut st, 0);
        assert!(h.log.is_empty());
        // switch 7 → 9 with one table entry: begin, lreset (count != 0),
        // install, lsync, the (view_a, 0) replay sweep, end
        let mut h2 = Fake::new();
        let mut st2 = DgroupState {
            script_5652: 7,
            table_count_5656: 1,
            thing_table_5658: vec![ent(1, 2, 3, [0; 4])],
            view_a_62d2: 0x55,
            ..Default::default()
        };
        FUN_1020_1321(&mut h2, &mut st2, 9);
        let f = format!("{:?}", lp(-0x16));
        assert_eq!(h2.log[0], format!("begin {f}"));
        assert_eq!(h2.log[1], format!("lreset {:?}", dg(0x56f8)));
        assert_eq!(st2.script_5652, 9);
        assert_eq!(h2.log[2], format!("lsync {:?}", dg(0x5652)));
        // the replay passes param_3 = 0 → no rect op, straight draw
        assert_eq!(
            h2.log[3],
            format!("copy dst={:?} src={:?} cx=8", lp(-0xa), dg(0x5660))
        );
        assert_eq!(h2.log[4], format!("draw {:?} {:#x} {:#x} {} {}", lp(-0xa), 0x55, 3, 2, 1));
        assert_eq!(h2.log.last(), Some(&format!("end {f}")));
        // same script → begin+end only, no switch work
        let mut h3 = Fake::new();
        let mut st3 = DgroupState { script_5652: 7, ..Default::default() };
        FUN_1020_1321(&mut h3, &mut st3, 7);
        assert_eq!(h3.log.len(), 2);
        assert_eq!(st3.script_5652, 7);
    }

    #[test]
    fn fun_1020_1321_reset_gated_on_table_count() {
        let mut h = Fake::new();
        let mut st = DgroupState { script_5652: 5, ..Default::default() };
        FUN_1020_1321(&mut h, &mut st, 6); // count == 0 → no lreset
        assert!(!h.log.iter().any(|l| l.starts_with("lreset")));
        assert_eq!(st.script_5652, 6);
    }

    #[test]
    fn fun_1020_13c3_gates_on_script() {
        let mut h = Fake::new();
        let st = DgroupState::default();
        FUN_1020_13c3(&mut h, &st, 1, 2);
        assert!(h.log.is_empty());
        // script live + one entry → the sweep runs
        let mut h = Fake::new();
        let st = DgroupState {
            script_5652: 9,
            table_count_5656: 1,
            thing_table_5658: vec![ent(4, 5, 6, [0; 4])],
            ..Default::default()
        };
        FUN_1020_13c3(&mut h, &st, 0xaa, 0xbb);
        assert_eq!(h.log[0], format!("copy dst={:?} src={:?} cx=8", lp(-0xa), dg(0x5660)));
        assert_eq!(
            h.log[1],
            format!("rop {:#x} {:#x} {:#x} -> 1", pack(lp(-0xa)), 0xbb, pack(lp(-0xa)))
        );
        assert_eq!(h.log[2], format!("draw {:?} {:#x} {:#x} {} {}", lp(-0xa), 0xaa, 6, 5, 4));
    }

    #[test]
    fn fun_1020_13f3_drains_zero() {
        let mut h = Fake::new();
        FUN_1020_13f3(&mut h);
        assert_eq!(h.log, vec!["drain 0".to_string()]);
    }

    #[test]
    fn fun_1020_1f10_clip_outcomes() {
        // both survive → merge into *p5, return 1
        let mut h = Fake::new();
        let st = DgroupState { view_a_62d2: 0x5555, ..Default::default() };
        let p5 = pack(lp(-0x40));
        assert_eq!(FUN_1020_1f10(&mut h, &st, 0xa, 0xb, p5), 1);
        assert_eq!(h.log[0], format!("query {:#x} {:?}", 0x5555, lp(-0xa)));
        assert_eq!(
            h.log[1],
            format!("rop {:#x} {:#x} {:#x} -> 1", pack(lp(-0x12)), pack(lp(-0xa)), 0xa)
        );
        assert_eq!(
            h.log[2],
            format!("rop {:#x} {:#x} {:#x} -> 1", pack(lp(-0x1a)), pack(lp(-0xa)), 0xb)
        );
        assert_eq!(
            h.log[3],
            format!("rstore {:#x} {:#x} {p5:#x}", pack(lp(-0x12)), pack(lp(-0x1a)))
        );
        // only the first survives → *p5 = r1's bytes (query_rect seeded)
        let mut h = Fake::new();
        h.rect_ops = vec![0, 1];
        assert_eq!(FUN_1020_1f10(&mut h, &st, 0xa, 0xb, p5), 1);
        let got = h.rd(lp(-0x40), 8);
        let want = {
            let mut b = [0u8; 8];
            for (i, w) in [1u16, 2, 3, 4].iter().enumerate() {
                b[i * 2..i * 2 + 2].copy_from_slice(&w.to_le_bytes());
            }
            b
        };
        assert_eq!(got, want);
        // only the second survives → *p5 = r2
        let mut h = Fake::new();
        h.rect_ops = vec![1, 0];
        assert_eq!(FUN_1020_1f10(&mut h, &st, 0xa, 0xb, p5), 1);
        assert_eq!(h.rd(lp(-0x40), 8), want);
        // none survive → zero-rect report, return 0
        let mut h = Fake::new();
        h.rect_ops = vec![0, 0];
        assert_eq!(FUN_1020_1f10(&mut h, &st, 0xa, 0xb, p5), 0);
        assert_eq!(h.log.last().unwrap(), &format!("rzero {p5:#x}"));
    }

    #[test]
    fn fun_1020_201e_disposes_and_stamps() {
        let mut h = Fake::new();
        let this = lp(-0x60);
        h.put(this.disp(0x20), &0xdead_beefu32.to_le_bytes());
        h.put(this.disp(8), &[0xff; 4]);
        FUN_1020_201e(&mut h, this);
        assert_eq!(h.log[0], format!("dispose {:#x}", 0xdead_beefu32));
        assert_eq!(h.rd(this.disp(0x20), 4), vec![0; 4]);
        assert_eq!(h.rd(this.disp(8), 4), 0x6d696e61u32.to_le_bytes().to_vec());
        assert_eq!(h.log.last().unwrap(), &format!("release {this:?}"));
        // NULL guard: no faulting derefs, nothing logged
        let mut h = Fake::new();
        FUN_1020_201e(&mut h, Far::NULL);
        assert!(h.log.is_empty());
    }

    #[test]
    fn fun_1020_206c_self_ring_and_unlink() {
        // self-ring: *head == head → head = NULL, dispose still runs
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        let a = lp(-0x70);
        h.node(a, a, a, false);
        st.ring_head_cell = a;
        FUN_1020_206c(&mut h, &mut st, a);
        assert_eq!(st.ring_head_cell, Far::NULL);
        assert_eq!(h.log.last().unwrap(), &format!("release {a:?}"));
        // multi-node: unlink then dispose
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        let a = lp(-0x70);
        let b = lp(-0x80);
        h.node(a, b, b, false); // ring a→b→a, head = a
        h.node(b, a, a, false);
        st.ring_head_cell = a;
        FUN_1020_206c(&mut h, &mut st, b);
        // unlinking b rewires a into a self-ring; head unchanged
        assert_eq!(st.ring_head_cell, a);
        assert_eq!(h.rd_u32(a), pack(a)); // a.next: b → a
        assert_eq!(h.rd_u32(a.disp(4)), pack(a)); // a.prev: b → a
        assert_eq!(h.log.last().unwrap(), &format!("release {b:?}"));
    }

    #[test]
    fn fun_1020_211d_disposes_flagged_only() {
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        let a = lp(-0x70);
        let b = lp(-0x80);
        let c = lp(-0x90);
        h.node(a, b, c, false);
        h.node(b, c, a, true); // flagged
        h.node(c, a, b, false);
        st.ring_head_cell = a;
        FUN_1020_211d(&mut h, &mut st);
        let releases: Vec<_> = h.log.iter().filter(|l| l.starts_with("release")).collect();
        assert_eq!(releases, vec![&format!("release {b:?}")]);
    }

    #[test]
    fn fun_1020_217f_clears_flag_and_disposes_all() {
        let mut h = Fake::new();
        let mut st = DgroupState { idle_flag_fe2: 77, ..Default::default() };
        let a = lp(-0x70);
        let b = lp(-0x80);
        h.node(a, b, b, false);
        h.node(b, a, a, false);
        st.ring_head_cell = a;
        FUN_1020_217f(&mut h, &mut st);
        assert_eq!(st.idle_flag_fe2, 0);
        assert_eq!(st.ring_head_cell, Far::NULL);
        let releases: Vec<_> = h.log.iter().filter(|l| l.starts_with("release")).collect();
        assert_eq!(releases.len(), 2);
    }

    #[test]
    fn fun_1020_21e9_unlink_head_and_middle() {
        // head case: head advances to node->next
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        let a = lp(-0x70);
        let b = lp(-0x80);
        h.node(a, b, b, false);
        h.node(b, a, a, false);
        st.ring_head_cell = a;
        FUN_1020_21e9(&mut h, &mut st, a, RING_HEAD);
        assert_eq!(st.ring_head_cell, b);
        // b inherits the self-ring: b.next = a.next = b, b.prev = a.prev = b
        assert_eq!(h.rd_u32(b), pack(b));
        assert_eq!(h.rd_u32(b.disp(4)), pack(b));
        // middle case: head unchanged, both neighbours rewired
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        let a = lp(-0x70);
        let b = lp(-0x80);
        let c = lp(-0x90);
        h.node(a, b, c, false);
        h.node(b, c, a, false);
        h.node(c, a, b, false);
        st.ring_head_cell = a;
        FUN_1020_21e9(&mut h, &mut st, b, RING_HEAD);
        assert_eq!(st.ring_head_cell, a);
        assert_eq!(h.rd_u32(a), pack(c)); // a.next: b → c
        assert_eq!(h.rd_u32(c.disp(4)), pack(a)); // c.prev: b → a
    }

    #[test]
    fn fun_1020_2271_visibility() {
        let mut h = Fake::new();
        let this = lp(-0x70);
        assert_eq!(FUN_1020_2271(&mut h, this), 0);
        h.put(this.disp(0x14), &pack(lp(-0x30)).to_le_bytes());
        h.visibility = 0x42;
        assert_eq!(FUN_1020_2271(&mut h, this), 0x42);
        assert_eq!(h.log.last(), Some(&format!("vis {:#x}", pack(lp(-0x30)))));
    }

    #[test]
    fn fun_1020_22aa_same_local_rect() {
        let mut h = Fake::new();
        let l = format!("{:?}", lp(-0xa));
        assert_eq!(FUN_1020_22aa(&mut h, 0x11, 0x22), 1);
        assert_eq!(h.log[0], format!("mark {:#x} {l}", 0x11));
        assert_eq!(h.log[1], format!("addrect {:#x} {l}", 0x22));
    }

    #[test]
    fn fun_1020_22e7_error_path_and_loop() {
        let mut h = Fake::new();
        let mut st = DgroupState {
            view_c_6316: 0x64,
            loop_count_631e: 1,
            thing_rect_1498: 0x99,
            ..Default::default()
        };
        // seed the ds:0x6320 entry array + the caller rect at `out`
        let entry = dg(0x6320);
        h.put(entry, &7u32.to_le_bytes());
        let out = lp(-0x40);
        h.put(out, &[1, 2, 3, 4, 5, 6, 7, 8]);
        h.rect_ops = vec![1, 1]; // walk rop then loop rop
        FUN_1020_22e7(&mut h, &mut st, 1, 0, out, 0, 0);
        // trace arm ran; error copy sourced the OUT far rect
        assert_eq!(h.log[0], "uibegin".to_string());
        assert_eq!(h.log[1], format!("copy dst={:?} src={out:?} cx=8", lp(-0x10)));
        // batch begin/end around the walk (empty ring → straight to gport)
        assert_eq!(h.log[2], format!("bbegin {:?} {:#x}", lp(-8), 0x64));
        assert_eq!(h.log[3], format!("gp0fff {:?} {:#x}", lp(-0x10), 0x64));
        assert_eq!(h.log[4], format!("bend {:?}", lp(-8)));
        assert_eq!(h.log[5], "lock".to_string());
        assert_eq!(h.log[6], format!("lreset {:?}", lp(-0x10)));
        assert_eq!(h.log[7], format!("bbegin {:?} {:#x}", lp(-8), 0x64));
        // the ds:0x6320 loop hit once
        assert_eq!(
            h.log[8],
            format!("rop {:#x} {:#x} {:#x} -> 1", pack(lp(-0x18)), pack(lp(-0x10)), pack(entry))
        );
        assert_eq!(h.log[9], format!("redraw {entry:?}"));
        assert_eq!(h.log[10], format!("inval {entry:?} {:#x}", 0x99));
        assert_eq!(h.log[11], format!("bend {:?}", lp(-8)));
        assert_eq!(h.log.len(), 12);
    }

    #[test]
    fn fun_1020_22e7_full_path_stamps_and_walks() {
        let mut h = Fake::new();
        let mut st = DgroupState {
            view_b_6312: 0x62,
            view_c_6316: 0x64,
            ..Default::default()
        };
        let hdr = lp(-0x50);
        let out = lp(-0x40);
        FUN_1020_22e7(&mut h, &mut st, 0, pack(hdr), out, 1, 0);
        // hdr path: mark, rect merge to hdr+0xc, stamps, out write
        assert_eq!(h.log[0], format!("mark {:#x} {:?}", pack(hdr), lp(-0x10)));
        assert_eq!(
            h.log[1],
            format!("rstore {:#x} {:#x} {:#x}", pack(lp(-0x10)), pack(lp(-0x10)), pack(hdr.disp(0xc)))
        );
        assert_eq!(h.rd(hdr.disp(0x1a), 2), 0xfd80u16.to_le_bytes().to_vec());
        assert_eq!(h.rd(hdr.disp(0x18), 2), 0xfe20u16.to_le_bytes().to_vec());
        assert_eq!(h.rd(out, 8), h.rd(lp(-0x10), 8));
        // batch + flush blit + lock
        assert_eq!(h.log[2], format!("bbegin {:?} {:#x}", lp(-8), 0x64));
        assert_eq!(
            h.log[3],
            format!("blit {:?} {:?} {:#x} {:#x}", lp(-0x10), lp(-0x10), 0x64, 0x62)
        );
        assert_eq!(h.log[4], "lock".to_string());
        // empty ring → gport + end + lock + reset + begin + end
        assert_eq!(h.log[5], format!("gp0fff {:?} {:#x}", lp(-0x10), 0x64));
        assert_eq!(h.log[6], format!("bend {:?}", lp(-8)));
        assert_eq!(h.log[7], "lock".to_string());
        assert_eq!(h.log[8], format!("lreset {:?}", lp(-0x10)));
        assert_eq!(h.log.last(), Some(&format!("bend {:?}", lp(-8))));
    }

    #[test]
    fn fun_1020_22e7_walk_prefers_visible_stopping_sel() {
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        let a = lp(-0x70);
        let b = lp(-0x80);
        h.node(a, b, b, false);
        h.node(b, a, a, true);
        // b carries a streamable header at +0x14 so 2271 reports it visible
        h.put(b.disp(0x14), &pack(lp(-0x30)).to_le_bytes());
        st.ring_head_cell = a;
        // sel = b: visible (1), stop arm returns 1 → walk starts at b
        h.rect_ops = vec![0]; // walk rect op drops (no draw)
        h.visibility = 1;
        FUN_1020_22e7(&mut h, &mut st, 0, 0, Far::NULL, 0, pack(b));
        let marks: Vec<_> = h.log.iter().filter(|l| l.starts_with("mark")).collect();
        // 22aa marks sel too; the WALK mark is the one against r24
        assert_eq!(marks.len(), 2);
        assert_eq!(marks[1], &format!("mark {:#x} {:?}", pack(b), lp(-0x24)));
        // head unchanged (sel path never writes the head cell)
        assert_eq!(st.ring_head_cell, a);
    }

    // -- seg 1018 -------------------------------------------------------

    #[test]
    fn fun_1018_flag_and_cursor_accessors() {
        let mut st = DgroupState { flag_508a: 0x5a, cursor_f74: 0x1234, ..Default::default() };
        assert_eq!(FUN_1018_06ff(&st), 0x5a);
        assert_eq!(FUN_1018_0e30(&st), 0x1234);
        FUN_1018_0e48(&mut st, 0xbeef);
        assert_eq!(st.cursor_f74, 0xbeef);
    }

    #[test]
    fn fun_1018_11a4_same_target_cases() {
        let mut h = Fake::new();
        assert_eq!(FUN_1018_11a4(&mut h, 0, 0), 1);
        assert!(h.log.is_empty()); // both-null short-circuits before strcmp
        h.strcmp_equal = true;
        assert_eq!(FUN_1018_11a4(&mut h, 0x1111, 0x2222), 1);
        h.strcmp_equal = false;
        assert_eq!(FUN_1018_11a4(&mut h, 0x1111, 0x2222), 0);
        // one null, one not → 0 without a strcmp
        let mut h = Fake::new();
        assert_eq!(FUN_1018_11a4(&mut h, 0x1111, 0), 0);
        assert_eq!(FUN_1018_11a4(&mut h, 0, 0x2222), 0);
        assert!(h.log.is_empty());
    }

    #[test]
    fn fun_1018_13a3_save_and_set() {
        let mut h = Fake::new();
        let st = DgroupState { cursor_f74: 0x777, ..Default::default() };
        let out = lp(-0x20);
        // default path (rec == 0): save current, set ds:[0xf74]
        FUN_1018_13a3(&mut h, &st, out, 0);
        assert_eq!(h.cursor, 0x0f0f);
        assert_eq!(h.rd(out, 2), 0x0f0fu16.to_le_bytes().to_vec());
        assert_eq!(h.log, vec!["curget".to_string(), "curset 0x777".to_string()]);
        // record path: rec->[8] → inner → shape at +0x3f
        let mut h = Fake::new();
        let rec = lp(-0x30);
        let inner = lp(-0x38);
        h.put(rec.disp(8), &pack(inner).to_le_bytes());
        h.put(inner.disp(0x3f), &0x1234u16.to_le_bytes());
        FUN_1018_13a3(&mut h, &st, out, pack(rec));
        assert_eq!(h.log, vec!["curget".to_string(), "curset 0x1234".to_string()]);
        // −1 shape → save only, NO set call
        let mut h = Fake::new();
        h.put(rec.disp(8), &pack(inner).to_le_bytes());
        h.put(inner.disp(0x3f), &0xffffu16.to_le_bytes());
        FUN_1018_13a3(&mut h, &st, out, pack(rec));
        assert_eq!(h.log, vec!["curget".to_string()]);
        // record with NULL inner → default shape
        let mut h = Fake::new();
        h.put(rec.disp(8), &0u32.to_le_bytes());
        FUN_1018_13a3(&mut h, &st, out, pack(rec));
        assert_eq!(h.log, vec!["curget".to_string(), "curset 0x777".to_string()]);
    }

    #[test]
    fn fun_1018_1406_restores_saved_shape() {
        let mut h = Fake::new();
        let out = lp(-0x20);
        h.put(out, &0x4321u16.to_le_bytes());
        FUN_1018_1406(&mut h, out);
        assert_eq!(h.log, vec!["curset 0x4321".to_string()]);
    }

    #[test]
    fn fun_1018_152b_scroll_math_and_restore() {
        let mut h = Fake::new();
        let st = DgroupState { cursor_f74: 7, ..Default::default() };
        let win = lp(-0x28);
        // rec == 0 → 134c(win, v)
        assert_eq!(FUN_1018_152b(&mut h, &st, win, 100, 0), (0x1111, 0x2222));
        assert_eq!(h.log[0].contains("curget"), true);
        assert!(h.log.iter().any(|l| l == &format!("scroll {win:?} 100")));
        assert!(h.log.last().unwrap().starts_with("curset")); // restore via 1406
        // rec != 0 → v − [0x10] + [0x14]
        let mut h = Fake::new();
        let rec = lp(-0x30);
        h.put(rec.disp(0x10), &30u16.to_le_bytes());
        h.put(rec.disp(0x14), &5u16.to_le_bytes());
        FUN_1018_152b(&mut h, &st, win, 100, pack(rec));
        assert!(h.log.iter().any(|l| l == &format!("scroll {win:?} 75")));
        // save out local holds the current cursor (0x0f0f) at restore time
        assert_eq!(h.rd(lp(-8), 2), 0x0f0fu16.to_le_bytes().to_vec());
    }

    #[test]
    fn fun_1018_1bf0_frees_both_arrays() {
        let mut h = Fake::new();
        let st = DgroupState {
            arr_ptr_55ec: Far { off: 0x1000, seg: 0x2abc },
            arr_ptr_55f0: Far { off: 0x2000, seg: 0x2abc },
            ..Default::default()
        };
        FUN_1018_1bf0(&mut h, &st);
        assert_eq!(
            h.log,
            vec![
                format!("free {:?}", Far { off: 0x1000, seg: 0x2abc }),
                format!("free {:?}", Far { off: 0x2000, seg: 0x2abc }),
            ]
        );
    }

    #[test]
    fn fun_1018_1c51_forwards_idx_dword() {
        let mut h = Fake::new();
        let st = DgroupState {
            arr_ptr_55ec: Far { off: 0x9000, seg: 0x2abc },
            ..Default::default()
        };
        let arr = lp(-0x50); // *arr_ptr → array base
        h.put(st.arr_ptr_55ec, &pack(arr).to_le_bytes());
        h.put(arr.disp(8), &0xcafe_f00du32.to_le_bytes()); // idx 2 entry
        FUN_1018_1c51(&mut h, &st, 2);
        assert_eq!(h.log, vec![format!("gp065d {:#x}", 0xcafe_f00du32)]);
        // idx wraps inside the offset only
        FUN_1018_1c51(&mut h, &st, 0);
        assert_eq!(h.log.last(), Some(&"gp065d 0x0".to_string()));
    }

    // -- twin sanity (the UNLOCK bodies differ only in DGROUP immediates) --

    #[test]
    fn twin_dgroup_map_documented_shifts() {
        // −0x918 family
        assert_eq!(0x5648u32.wrapping_sub(0x4d30), 0x918);
        assert_eq!(0x5652u32.wrapping_sub(0x4d3a), 0x918);
        assert_eq!(0x6320u32.wrapping_sub(0x5a08), 0x918);
        assert_eq!(0x508au32.wrapping_sub(0x4772), 0x918);
        assert_eq!(0x55ecu32.wrapping_sub(0x4cd4), 0x918);
        // strays
        assert_eq!(0x1498u32.wrapping_sub(0x0d8c), 0x70c);
        assert_eq!(0x0f74u32.wrapping_sub(0x0862), 0x712);
        // UNLOCK seg-1020 tail shift
        assert_eq!(0x2038u32.wrapping_sub(0x1f10), 0x128);
        assert_eq!(0x240fu32.wrapping_sub(0x22e7), 0x128);
    }

    // -- wave-34: the unemitted band 20ba..3d49 + UNLOCK getters --------

    /// Seed `r` at fx-bank offset `off`.
    fn bank_set(bank: &mut Vec<u16>, off: u16, r: [u16; 4]) {
        let i = ((off - 0xffc) / 2) as usize;
        while bank.len() < i + 4 {
            bank.push(0);
        }
        bank[i..i + 4].copy_from_slice(&r);
    }

    /// A thing far-struct with the streamable header (+0x14) and object
    /// dword (+0x18) the pan/gate family reads.
    fn with_hdr(h: &mut Fake, this: Far, rec: Far, obj: u32) -> u32 {
        h.put(far_add(this, 0x14), &pack(rec).to_le_bytes());
        h.put(far_add(this, 0x18), &obj.to_le_bytes());
        pack(this)
    }

    #[test]
    fn dispose_thing_20ba_script_and_idle_arms() {
        let mut h = Fake::new();
        let mut st = DgroupState { script_5652: 0x222, ..Default::default() };
        // this == script → 1321(0) runs (begin/end, no sweep), then
        // ring dispose + setcel + the flag byte
        dispose_thing_20ba(&mut h, &mut st, 0x222);
        assert_eq!(
            h.log,
            vec![
                format!("begin {:?}", lp(-0x16)),
                format!("end {:?}", lp(-0x16)),
                "rdisp 0x222".to_string(),
                "setcel 0x222 1".to_string(),
            ]
        );
        assert_eq!(h.rd(far32(0x222).disp(0x2d), 1), vec![1]);
        assert_eq!(st.script_5652, 0); // 1321 cleared the live script
        // this == idle → 2855 first (idle != 0, gate rec 0, flag 0)
        let mut h = Fake::new();
        let mut st = DgroupState { idle_flag_fe2: 0x555, ..Default::default() };
        dispose_thing_20ba(&mut h, &mut st, 0x555);
        assert_eq!(h.log, vec!["rdisp 0x555".to_string(), "setcel 0x555 1".to_string()]);
        assert_eq!(st.idle_flag_fe2, 0); // 2855 cleared it
    }

    #[test]
    fn redraw_thing_2542_marks_then_22e7() {
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        redraw_thing_2542(&mut h, &mut st, 0x11);
        // 22e7(trace=1, hdr=0, out=lp(-0xa), flush=1, sel=this)
        assert_eq!(h.log[0], format!("mark {:#x} {:?}", 0x11, lp(-0xa)));
        assert_eq!(h.log[1], "uibegin".to_string());
        assert_eq!(
            h.log[2],
            format!("copy dst={:?} src={:?} cx=8", lp(-0x10), lp(-0xa))
        );
        // +bbegin, blit, lock, gp0fff, bend, lock, lreset, bbegin, bend
        assert_eq!(h.log.len(), 12);
    }

    #[test]
    fn invalidate_thing_2586_visible_and_fallback() {
        let mut h = Fake::new();
        let mut st = DgroupState { view_c_6316: 0x64, ..Default::default() };
        let this = lp(-0x70);
        let rec = with_hdr(&mut h, this, lp(-0x30), 0x77);
        h.visibility = 0x2a;
        invalidate_thing_2586(&mut h, &mut st, rec);
        assert_eq!(h.log[0], format!("vis {:#x}", pack(lp(-0x30))));
        assert_eq!(h.log[1], format!("fx1688 {:#x} {:#x} {:#x}", 0x64, 0x77, pack(lp(-0x30))));
        assert_eq!(h.log[2], format!("mark {:#x} {:?}", rec, lp(-0xe)));
        assert_eq!(h.log[3], format!("lreset {:?}", lp(-0xe)));
        // invisible → falls back to the 22e7 wrapper (its mark first)
        let mut h = Fake::new();
        let t = with_hdr(&mut h, lp(-0x70), lp(-0x30), 0x77);
        h.visibility = 0;
        invalidate_thing_2586(&mut h, &mut st, t);
        assert_eq!(h.log[0], format!("vis {:#x}", pack(lp(-0x30))));
        assert_eq!(h.log[1], format!("mark {t:#x} {:?}", lp(-0xa)));
        // dead header → straight to the wrapper, no vis probe
        let mut h = Fake::new();
        let t = with_hdr(&mut h, lp(-0x70), Far::NULL, 0x77);
        invalidate_thing_2586(&mut h, &mut st, t);
        assert_eq!(h.log[0], format!("mark {t:#x} {:?}", lp(-0xa)));
    }

    #[test]
    fn gate_set_260f_sets_gate_then_invalidates() {
        let mut h = Fake::new();
        let mut st = DgroupState { view_c_6316: 0x64, ..Default::default() };
        let this = lp(-0x70);
        let rec = with_hdr(&mut h, this, lp(-0x30), 0x77);
        gate_set_260f(&mut h, &mut st, rec, 7);
        assert_eq!(h.log[0], format!("gate4978 7 {:#x}", pack(lp(-0x30))));
        assert_eq!(h.log[1], format!("vis {:#x}", pack(lp(-0x30)))); // 2586 chained
        assert_eq!(h.log.len(), 5);
        // dead header → nothing at all
        let mut h = Fake::new();
        gate_set_260f(&mut h, &mut st, rec, 7);
        assert!(h.log.is_empty());
    }

    #[test]
    fn drag_track_2653_pump_move_track_end() {
        let mut h = Fake::new();
        let mut st = DgroupState { view_c_6316: 0x64, ..Default::default() };
        let this = lp(-0x70);
        let rec = with_hdr(&mut h, this, lp(-0x30), 0x77);
        h.pumps = vec![1, 0];
        h.drag_pos = 0x1234;
        h.track_point = Some(0x5678);
        drag_track_2653(&mut h, &mut st, rec, 0x1111, 0x2222);
        assert_eq!(
            h.log[0],
            format!("begin4b58 {:#x} {:#x} {:#x} {:#x}", 0x2222, 0x1111, 0x77, pack(lp(-0x30)))
        );
        // 2586 (visible rec)
        assert_eq!(h.log[1], format!("vis {:#x}", pack(lp(-0x30))));
        assert_eq!(h.log[4], format!("lreset {:?}", lp(-0xe)));
        // iteration 1: pump, sample, moved (0x1111 → 0x5678), track (al 0)
        assert_eq!(h.log[5], "pump17cb".to_string());
        assert_eq!(h.log[6], format!("trkpt {:?}", lp(0xa)));
        assert_eq!(
            h.log[7],
            format!(
                "track4c1d {:?} {:#x} {:#x} {:#x} {:#x}",
                lp(-0xc),
                pack(lp(0xa)),
                0x1234,
                0x77,
                pack(lp(-0x30))
            )
        );
        // iteration 2: pump returns 0 → end
        assert_eq!(h.log[8], "pump17cb".to_string());
        assert_eq!(h.log[9], format!("end4cdf {:#x} {:#x}", 0x77, pack(lp(-0x30))));
        assert_eq!(h.log.len(), 10);
        // the slot now holds the sampled point; the flag byte stayed 0
        assert_eq!(h.rd(lp(0xa), 4), 0x5678u32.to_le_bytes().to_vec());
        assert_eq!(h.rd(lp(-0xc), 1), vec![0]);
        // dead header → straight exit
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        drag_track_2653(&mut h, &mut st, rec, 0, 0);
        assert!(h.log.is_empty());
    }

    #[test]
    fn pan_band_view_arg_forwarders_275b_279c_27df_2818() {
        let mk = |h: &mut Fake| {
            let t = with_hdr(h, lp(-0x70), lp(-0x30), 0x77);
            (t, DgroupState { view_a_62d2: 0x62, ..Default::default() })
        };
        let mut h = Fake::new();
        let (t, _st) = mk(&mut h);
        pan_band_275b(&mut h, t, 0xa1);
        assert_eq!(h.log, vec![format!("pan4d6f {:#x} {:#x} {:#x}", 0xa1, 0x77, pack(lp(-0x30)))]);
        let mut h = Fake::new();
        let (t, st) = mk(&mut h);
        pan_view_279c(&mut h, &st, t);
        assert_eq!(h.log, vec![format!("pan4e11 {:#x} {:#x} {:#x}", 0x62, 0x77, pack(lp(-0x30)))]);
        let mut h = Fake::new();
        let (t, _) = mk(&mut h);
        pan_arg_27df(&mut h, t, 0xa2);
        assert_eq!(h.log, vec![format!("pan4f76 {:#x} {:#x}", 0xa2, pack(lp(-0x30)))]);
        let mut h = Fake::new();
        let (t, _) = mk(&mut h);
        h.pan_al = 0x33;
        assert_eq!(pan_ret_2818(&mut h, t, 0xa3), 0x33);
        assert_eq!(h.log, vec![format!("pan4fc5 {:#x} {:#x}", 0xa3, pack(lp(-0x30)))]);
        // dead header: no calls, 2818 returns 0
        let mut h = Fake::new();
        let t = with_hdr(&mut h, lp(-0x70), Far::NULL, 0x77);
        pan_band_275b(&mut h, t, 1);
        pan_arg_27df(&mut h, t, 1);
        assert_eq!(pan_ret_2818(&mut h, t, 1), 0);
        assert!(h.log.is_empty());
    }

    #[test]
    fn redraw_all_2855_pan_start_28cb_and_idle_get() {
        let mut h = Fake::new();
        let mut st = DgroupState {
            idle_flag_fe2: 0x99,
            pan_cell_564c: 0xc,
            pan_cell_564e: 0xe,
            ..Default::default()
        };
        redraw_all_2855(&mut h, &mut st, 1);
        assert_eq!(h.log, vec!["vm1d8d 12 0xe 0x99 1".to_string()]);
        assert_eq!(st.idle_flag_fe2, 0);
        // flag 0 → no 1d8d
        let mut h = Fake::new();
        st.idle_flag_fe2 = 0x99;
        redraw_all_2855(&mut h, &mut st, 0);
        assert!(h.log.is_empty());
        assert_eq!(st.idle_flag_fe2, 0);
        // pan_start: different thing forces the redraw first (idle 0 →
        // nothing), then the stores + gate(1)
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        pan_start_28cb(&mut h, &mut st, 0x77, 0x88, 0xc);
        assert!(h.log.is_empty());
        assert_eq!(st.idle_flag_fe2, 0x77);
        assert_eq!(st.pan_cell_564e, 0x88);
        assert_eq!(st.pan_cell_564c, 0xc);
        assert_eq!(idle_get_291d(&st), 0x77);
        // same-thing pan start → NO redraw (this == idle skips 28ad);
        // stores + gate(1) only (rec 0 → nothing logged)
        let mut h = Fake::new();
        let mut st = DgroupState {
            idle_flag_fe2: 0x77,
            pan_cell_564c: 5,
            pan_cell_564e: 6,
            ..Default::default()
        };
        pan_start_28cb(&mut h, &mut st, 0x77, 0x88, 0xc);
        assert!(h.log.is_empty());
        assert_eq!(st.pan_cell_564e, 0x88);
        // a DIFFERENT thing first forces redraw_all_now (idle != 0 → 1d8d
        // with the OLD cells), then the new state lands
        pan_start_28cb(&mut h, &mut st, 0x99, 0xaa, 0xd);
        assert_eq!(h.log[0], "vm1d8d 12 0x88 0x77 1".to_string()); // old cells
        assert_eq!(st.idle_flag_fe2, 0x99);
        assert_eq!(st.pan_cell_564e, 0xaa);
        assert_eq!(st.pan_cell_564c, 0xd);
    }

    #[test]
    fn pan_gates_2939_2987_29c1_29f5_2a27() {
        // drag gate: only the idle thing drags
        let mut h = Fake::new();
        let this = lp(-0x70);
        let t = with_hdr(&mut h, this, lp(-0x30), 0x77);
        let mut st = DgroupState { idle_flag_fe2: t, ..Default::default() };
        assert_eq!(drag_gate_2939(&mut h, &mut st, t, 3, 4), 1);
        assert_eq!(h.log[0], format!("begin4b58 0x4 0x3 0x77 {:#x}", pack(lp(-0x30))));
        // foreign thing → redraw_all_now (idle != 0, pan cells 0)
        let mut h = Fake::new();
        let mut st = DgroupState { idle_flag_fe2: 0x99, ..Default::default() };
        assert_eq!(drag_gate_2939(&mut h, &mut st, pack(this), 0, 0), 0);
        assert_eq!(h.log, vec!["vm1d8d 0 0x0 0x99 1".to_string()]);
        assert_eq!(st.idle_flag_fe2, 0);
        // idle == 0 → plain 0
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        assert_eq!(drag_gate_2939(&mut h, &mut st, 1, 0, 0), 0);
        assert!(h.log.is_empty());
        // the remaining gates forward to their pan bodies when idle
        let mk = |h: &mut Fake| {
            let this = lp(-0x70);
            let t = with_hdr(h, this, lp(-0x30), 0x77);
            DgroupState { idle_flag_fe2: t, view_a_62d2: 0x62, ..Default::default() }
        };
        let mut h = Fake::new();
        let mut st = mk(&mut h);
        assert_eq!(pan_band_gate_2987(&mut h, &mut st, 0xa1), 1);
        assert_eq!(h.log, vec![format!("pan4d6f {:#x} 0x77 {:#x}", 0xa1, pack(lp(-0x30)))]);
        let mut h = Fake::new();
        let mut st = mk(&mut h);
        assert_eq!(pan_view_gate_29c1(&mut h, &mut st), 1);
        assert_eq!(h.log, vec![format!("pan4e11 {:#x} 0x77 {:#x}", 0x62, pack(lp(-0x30)))]);
        let mut h = Fake::new();
        let mut st = mk(&mut h);
        pan_arg_gate_29f5(&mut h, &mut st, 0xa2);
        assert_eq!(h.log, vec![format!("pan4f76 {:#x} {:#x}", 0xa2, pack(lp(-0x30)))]);
        let mut h = Fake::new();
        let mut st = mk(&mut h);
        h.pan_al = 0x44;
        assert_eq!(pan_ret_gate_2a27(&mut h, &mut st, 0xa3), 0x44);
        assert_eq!(h.log.last(), Some(&format!("pan4fc5 {:#x} {:#x}", 0xa3, pack(lp(-0x30)))));
        // idle 0 → gates return 0 with no calls
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        assert_eq!(pan_band_gate_2987(&mut h, &mut st, 1), 0);
        assert_eq!(pan_view_gate_29c1(&mut h, &mut st), 0);
        assert_eq!(pan_ret_gate_2a27(&mut h, &mut st, 1), 0);
        pan_arg_gate_29f5(&mut h, &mut st, 1);
        assert!(h.log.is_empty());
    }

    #[test]
    fn scroll_up_2a5d_steps_until_nonpositive() {
        let mut h = Fake::new();
        let mut bank = Vec::new();
        bank_set(&mut bank, 0xffc, [0, 30, 100, 60]);
        let st = DgroupState { fx_bank_0ffc: bank, view_c_6316: 0x64, ..Default::default() };
        scroll_up_2a5d(&mut h, &st, 25);
        // step 1: 30→5 band [0,5,100,85]; step 2: 5→-20 band [0,0xffec,100,110]
        assert_eq!(h.log[0], format!("inv_e9 {:?} {:?} {:#x}", lp(-0xa), lp(-0xa), 0x64));
        assert_eq!(h.log.len(), 4); // 2 invalidates + 2 ticks
        assert_eq!(h.rd(lp(-0xa), 8), {
            let mut b = Vec::new();
            for w in [0u16, 0xffec, 100, 110] {
                b.extend_from_slice(&w.to_le_bytes());
            }
            b
        });
        // step ≤ 0 → 10 (2a8f): 30→20→10→0, three iterations
        let mut h = Fake::new();
        scroll_up_2a5d(&mut h, &st, 0);
        assert_eq!(h.log.len(), 6);
        assert_eq!(rd_rect(&mut h, lp(-0xa))[3], 90);
    }

    #[test]
    fn ripple_2acd_base_clamps_and_strip_walk() {
        let mut h = Fake::new();
        let mut bank = Vec::new();
        bank_set(&mut bank, 0x1004, [200, 100, 300, 200]);
        let st = DgroupState { fx_bank_0ffc: bank, view_c_6316: 0x64, ..Default::default() };
        ripple_2acd(&mut h, &st, 50, 40);
        // base band r = [160, 50, 340, 250] (y1 ≤ 0x280, x0 ≥ 0, x1 ≤ 0x1e0)
        assert_eq!(h.log[0], format!("inv_e9 {:?} {:?} {:#x}", lp(-0xa), lp(-0xa), 0x64));
        // strips walk outward until D.y1 hits the 0x280 clamp (8 iterations:
        // 250 + 8*50 → 650 → 640 stops the continue test)
        assert_eq!(rd_rect(&mut h, lp(-0x12)), [0, 0xfea2, 40, 650]); // A
        assert_eq!(rd_rect(&mut h, lp(-0x2a))[3], 640); // D.y1 clamped
        // 1 base + 8 strip iterations × 4 invalidates
        assert_eq!(h.log.iter().filter(|l| l.starts_with("inv_e9")).count(), 33);
        assert_eq!(h.log.last(), Some(&"tick1800".to_string()));
    }

    #[test]
    fn dissolve_346c_random_bands_then_paint_and_idle() {
        let mut h = Fake::new();
        let mut bank = Vec::new();
        bank_set(&mut bank, 0x100c, [0, 0, 60, 60]);
        let st = DgroupState { fx_bank_0ffc: bank, view_c_6316: 0x64, ..Default::default() };
        h.rands = vec![1, 2, 0, 1, 2, 0]; // 3 iterations × (wy, wx)
        dissolve_346c(&mut h, &st, 20, 3);
        // q = 60/20 = 3 each call; bands (wx, wy, wx+20, wy+20)
        assert_eq!(h.log[0], "rand 3".to_string());
        assert_eq!(h.log[1], "rand 3".to_string());
        assert_eq!(h.log[2], format!("inv_e9 {:?} {:?} {:#x}", lp(-0x12), lp(-0x12), 0x64));
        // the slot holds the LAST band (rands 4/5: wy=40, wx=0)
        assert_eq!(rd_rect(&mut h, lp(-0x12)), [0, 40, 20, 60]);
        // count bounds the loop (3 iterations = 6 rands), then tail
        assert_eq!(h.log[h.log.len() - 2], "paint 0x0".to_string());
        assert_eq!(h.log[h.log.len() - 1], "idle0eb7".to_string());
        assert_eq!(h.log.iter().filter(|l| l.starts_with("rand")).count(), 6);
        // step ≤ 0 → 0x10; count ≤ 0 → 0x1388 (bounded run here via bank)
        let mut h = Fake::new();
        h.rands = vec![1, 1, 1, 1]; // 2 iterations × (wy, wx)
        dissolve_346c(&mut h, &st, 0, 2);
        assert_eq!(rd_rect(&mut h, lp(-0x12)), [16, 16, 32, 32]);
    }

    #[test]
    fn wipe_up_down_3561_35d6() {
        let mut h = Fake::new();
        let mut bank = Vec::new();
        bank_set(&mut bank, 0x1014, [10, 30, 110, 60]);
        bank_set(&mut bank, 0x101c, [10, 200, 110, 400]);
        let st = DgroupState { fx_bank_0ffc: bank, view_c_6316: 0x64, ..Default::default() };
        wipe_up_3561(&mut h, &st, 25);
        // word1 30→5 (word3=30), 5→-20 (word3=5); 2 invalidates
        assert_eq!(h.log.iter().filter(|l| l.starts_with("inv_e9")).count(), 2);
        assert_eq!(rd_rect(&mut h, lp(-0xa)), [10, 0xffec, 110, 5]);
        wipe_down_35d6(&mut h, &st, 150);
        // word3 400→550 (word1=400), 550→700 (word1=550); 700 ≥ 0x280 stop
        assert_eq!(rd_rect(&mut h, lp(-0xa)), [10, 550, 110, 700]);
        assert_eq!(h.log.iter().filter(|l| l.starts_with("inv_e9")).count(), 4);
    }

    #[test]
    fn wipe_up_pair_364c_two_shapes_and_r_equals_n() {
        let mut h = Fake::new();
        let mut bank = Vec::new();
        bank_set(&mut bank, 0x1024, [0, 0, 0, 20]);
        bank_set(&mut bank, 0x102c, [0, 0, 0, 20]);
        bank_set(&mut bank, 0x1034, [0, 600, 0, 630]);
        bank_set(&mut bank, 0x103c, [5, 5, 5, 5]);
        let st = DgroupState {
            fx_bank_0ffc: bank,
            view_a_62d2: 0x62,
            view_c_6316: 0x64,
            ..Default::default()
        };
        wipe_up_pair_364c(&mut h, &st, 15);
        // one iteration (m.w3 630+15 = 645 ≥ 0x280 stops the next test)
        assert_eq!(h.log[0], format!("inv_e9 {:?} {:?} {:#x}", lp(-0x12), lp(-0xa), 0x62));
        assert_eq!(h.log[1], format!("inv_e9 {:?} {:?} {:#x}", lp(-0x22), lp(-0x1a), 0x64));
        assert_eq!(rd_rect(&mut h, lp(-0xa)), [0, 0, 0, 35]); // r = n
        assert_eq!(rd_rect(&mut h, lp(-0x1a)), [0, 585, 0, 645]);
        assert_eq!(h.log.iter().filter(|l| l.starts_with("inv_e9")).count(), 2);
    }

    #[test]
    fn wipe_right_pair_382d_spot() {
        let mut h = Fake::new();
        let mut bank = Vec::new();
        bank_set(&mut bank, 0x1064, [100, 0, 0, 0]);
        bank_set(&mut bank, 0x106c, [0, 0, 100, 0]);
        bank_set(&mut bank, 0x1074, [30, 0, 0, 0]);
        bank_set(&mut bank, 0x107c, [7, 7, 7, 7]);
        let st = DgroupState {
            fx_bank_0ffc: bank,
            view_a_62d2: 0x62,
            view_c_6316: 0x64,
            ..Default::default()
        };
        wipe_right_pair_382d(&mut h, &st, 40);
        // one iteration: m.w0 30−40 = wrap; loop test m.w0 > 0 fails
        assert_eq!(rd_rect(&mut h, lp(-0x1a)), [0xfff6, 0, 40, 0]);
        assert_eq!(rd_rect(&mut h, lp(-0x12)), [0, 0, 60, 0]);
        assert_eq!(rd_rect(&mut h, lp(-0xa)), [0, 0, 60, 0]); // r = n
        assert_eq!(h.log.iter().filter(|l| l.starts_with("inv_e9")).count(), 2);
    }

    #[test]
    fn wipe_two_family_spots_3a0e_3ba7() {
        let mut h = Fake::new();
        let mut bank = Vec::new();
        bank_set(&mut bank, 0x10a4, [0, 0, 0, 10]);
        bank_set(&mut bank, 0x10ac, [0, 10, 0, 0]);
        let st = DgroupState { fx_bank_0ffc: bank, view_c_6316: 0x64, ..Default::default() };
        wipe_down_two_3a0e(&mut h, &st, 5);
        // n.w1 10→5→0, r.w3 10→15→20; 2 invalidates
        assert_eq!(h.log.iter().filter(|l| l.starts_with("inv_e9")).count(), 2);
        assert_eq!(rd_rect(&mut h, lp(-0xa)), [0, 0, 0, 20]);
        assert_eq!(rd_rect(&mut h, lp(-0x12)), [0, 0, 0, 0]);
        // 3ba7 runs until n.w2 ≥ 0x1e0: (480−10)/12 → 40 iterations
        let mut h = Fake::new();
        let mut bank = Vec::new();
        bank_set(&mut bank, 0x10d4, [30, 0, 0, 0]);
        bank_set(&mut bank, 0x10dc, [0, 0, 10, 0]);
        let st = DgroupState { fx_bank_0ffc: bank, view_c_6316: 0x64, ..Default::default() };
        wipe_left_two_3ba7(&mut h, &st, 12);
        assert_eq!(h.log.iter().filter(|l| l.starts_with("inv_e9")).count(), 40);
        assert_eq!(rd_rect(&mut h, lp(-0x12))[2], 490);
        assert_eq!(rd_rect(&mut h, lp(-0xa))[0], 0xfe3e); // 30 − 12*40 wraps
    }

    #[test]
    fn fx_dispatch_3c30_routes_closes_and_defaults() {
        let mut h = Fake::new();
        let mut bank = Vec::new();
        bank_set(&mut bank, 0x101c, [0, 600, 0, 630]);
        bank_set(&mut bank, 0x10e4, [1, 2, 3, 4]);
        let st = DgroupState { fx_bank_0ffc: bank, view_c_6316: 0x64, ..Default::default() };
        fx_dispatch_3c30(&mut h, &st, 3, 5, 0); // wipe_down_35d6
        assert_eq!(h.log[0], "idle0eb7".to_string());
        // effect: 2 invalidates (630→635→640), then the closing frame
        let invs: Vec<_> = h.log.iter().filter(|l| l.starts_with("inv_e9")).collect();
        assert_eq!(invs.len(), 3);
        assert_eq!(invs[2], &format!("inv_e9 {:?} {:?} {:#x}", lp(-0xa), lp(-0xa), 0x64));
        assert_eq!(rd_rect(&mut h, lp(-0xa)), [1, 2, 3, 4]); // closing frame reloaded
        assert_eq!(h.log.last(), Some(&"post2f5".to_string()));
        // kind > 12 skips the switch (only idle + closing + post)
        let mut h = Fake::new();
        let mut bank = Vec::new();
        bank_set(&mut bank, 0x10e4, [9, 9, 9, 9]);
        let st = DgroupState { fx_bank_0ffc: bank, view_c_6316: 0x64, ..Default::default() };
        fx_dispatch_3c30(&mut h, &st, 13, 0, 0);
        assert_eq!(
            h.log,
            vec![
                "idle0eb7".to_string(),
                format!("inv_e9 {:?} {:?} {:#x}", lp(-0xa), lp(-0xa), 0x64),
                "post2f5".to_string(),
            ]
        );
    }

    #[test]
    fn unlock_getters_read_fields_and_guard_null() {
        let mut h = Fake::new();
        let rec = lp(-0x30);
        h.put(far_add(rec, 0x14), &pack(lp(-0x38)).to_le_bytes());
        h.put(lp(-0x38), &0xbeefu16.to_le_bytes());
        h.put(far_add(rec, 0x1e), &0x11u16.to_le_bytes());
        h.put(far_add(rec, 0x34), &0x22u16.to_le_bytes());
        h.put(far_add(rec, 0x18), &0xdead_beefu32.to_le_bytes());
        h.put(far_add(rec, 0x40), &0xcafe_0001u32.to_le_bytes());
        h.put(far_add(rec, 0x36), &0x33u16.to_le_bytes());
        assert_eq!(unlock_getter_1f14(&mut h, pack(rec)), 0xbeef);
        assert_eq!(unlock_getter_1f39(&mut h, pack(rec)), 0x11);
        assert_eq!(unlock_getter_1f5b(&mut h, pack(rec)), 0x22);
        assert_eq!(unlock_getter_1f7d(&mut h, pack(rec)), 0xdead_beef);
        assert_eq!(unlock_getter_1fbb(&mut h, pack(rec)), 0xcafe_0001);
        assert_eq!(unlock_getter_1fe3(&mut h, pack(rec)), 0x33);
        // null-guard returns the dead tails' zero
        assert_eq!(unlock_getter_1f14(&mut h, 0), 0);
        assert_eq!(unlock_getter_1f39(&mut h, 0), 0);
        assert_eq!(unlock_getter_1f5b(&mut h, 0), 0);
        assert_eq!(unlock_getter_1f7d(&mut h, 0), 0);
        assert_eq!(unlock_getter_1fbb(&mut h, 0), 0);
        assert_eq!(unlock_getter_1fe3(&mut h, 0), 0);
        // the ds:[0x5a30] cell
        let mut st = DgroupState::default();
        assert_eq!(unlock_get_2005(&st), 0);
        unlock_set_201d(&mut st, 0x777);
        assert_eq!(unlock_get_2005(&st), 0x777);
    }

    /// asm 1dec-1e0a (the +0x78 vtable entry): rec → far@+0x14 → word;
    /// asm 1e55-1e82 (the +0x7c entry): the dword@+0x18, dx:ax order;
    /// null-guard = the dead tails' zero (1e0b / 1e83).
    #[test]
    fn vtable_78_7c_getters_match_the_dead_tail_law() {
        let mut h = Fake::new();
        let rec = lp(-0x30);
        h.put(far_add(rec, 0x14), &pack(lp(-0x38)).to_le_bytes());
        h.put(lp(-0x38), &0xbeefu16.to_le_bytes());
        h.put(far_add(rec, 0x18), &0xdead_beefu32.to_le_bytes());
        // 1e04: mov ax,es:[bx] off the rec+0x14 far; 1e77: shld rebuilds
        // dx = high word (dx:ax = 0xdead_beef)
        assert_eq!(FUN_1020_1dec(&mut h, pack(rec)), 0xbeef);
        assert_eq!(FUN_1020_1e55(&mut h, pack(rec)), 0xdead_beef);
        // dead tails: 1e0b xor ax,ax / 1e83 loads ds:[0xff8] — the guard
        // returns 0 (the house law unlock_getter_1f14/1f7d)
        assert_eq!(FUN_1020_1dec(&mut h, 0), 0);
        assert_eq!(FUN_1020_1e55(&mut h, 0), 0);
    }

    /// asm 1800-1820 / 1842-1864: the pure forwarders into 10a8:03dd
    /// (size dword → far) and 1120:0ddd (block far → void), with the
    /// exact dword/word push shapes from the sites (main16_raw.c:6720/
    /// 6727: dispose then re-alloc into DAT_11c0_4f14).
    #[test]
    fn vtable_5a8_5b0_forwarders_keep_the_block_shapes() {
        let mut h = Fake::new();
        h.streams.push(0x0804_0200); // scripted 10a8:03dd dx:ax
        assert_eq!(FUN_1018_1800(&mut h, 0x800), 0x0804_0200);
        assert_eq!(h.log[0], "stream03dd 0x800 -> 0x8040200");
        FUN_1018_1842(&mut h, 0x0804_0200);
        assert_eq!(h.log[1], "dispose 0x8040200");
        // the 1842 word-push order ([bp+8] then [bp+6]) packs the SAME
        // dword (off low, seg high) — 0x1859 hands 1120:0ddd one far
        assert_eq!(u16::from_le_bytes(0x0804_0200u32.to_le_bytes()[..2].try_into().unwrap()), 0x0200);
    }

    #[test]
    fn wave34_unlock_twin_offsets() {
        // the 32-body band twins sit at +0x128 in UNLOCK row 9
        assert_eq!(0x20bau32 + 0x128, 0x21e2);
        assert_eq!(0x2542u32 + 0x128, 0x266a);
        assert_eq!(0x2acdu32 + 0x128, 0x2bf5);
        assert_eq!(0x3c30u32 + 0x128, 0x3d58);
        // the fx bank rides the −0x712 UNLOCK DGROUP band (asm 2b85, 2bf5, 3e17)
        assert_eq!(0xffcu32.wrapping_sub(0x8ea), 0x712);
        assert_eq!(0x1004u32.wrapping_sub(0x8f2), 0x712);
        assert_eq!(0x10e4u32.wrapping_sub(0x9d2), 0x712);
        // pan cells stay on the −0x918 band; the idle flag on −0x712
        assert_eq!(0x564cu32.wrapping_sub(0x4d34), 0x918);
        assert_eq!(0x564eu32.wrapping_sub(0x4d36), 0x918);
        assert_eq!(0xfe2u32.wrapping_sub(0x8d0), 0x712);
    }

    // -- wave-42: FUN_1020_0a11 SetThingTime + FUN_1020_062a NewAnimation --

    #[test]
    fn set_thing_time_0a11_stores_dword_at_0x40() {
        let mut h = Fake::new();
        let thing = Far { seg: 0x4000, off: 0x300 };
        // sentinels either side of the store prove the 4-byte law
        h.put(far_add(thing, 0x3e), &[0xaa, 0xaa]);
        h.put(far_add(thing, 0x44), &[0xbb, 0xbb]);
        FUN_1020_0a11(&mut h, thing, 0x1122_3344);
        // asm 0a25-0a2d: mov eax,[bp+0xa]; mov es:[bx+0x40],eax
        assert_eq!(h.rd_u32(far_add(thing, 0x40)), 0x1122_3344);
        assert_eq!(h.rd(far_add(thing, 0x3e), 2), vec![0xaa, 0xaa]);
        assert_eq!(h.rd(far_add(thing, 0x44), 2), vec![0xbb, 0xbb]);
        // the stkchk probe is event-only; the body touches nothing else
        assert!(h.log.is_empty());
    }

    #[test]
    fn set_thing_time_0a11_wraps_and_guards_null() {
        let mut h = Fake::new();
        let thing = Far { seg: 0x4000, off: 0x300 };
        FUN_1020_0a11(&mut h, thing, 0xffff_ffff);
        assert_eq!(h.rd_u32(far_add(thing, 0x40)), 0xffff_ffff);
        // the fault-guard law (201e/2271 precedent): null → no deref
        let mut h2 = Fake::new();
        FUN_1020_0a11(&mut h2, Far::NULL, 7);
        assert!(h2.log.is_empty());
    }

    #[test]
    fn newanimation_062a_ctor_initializes_every_field() {
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        st.timescale_6348 = -3; // the sign-extension input (asm 0744)
        let rec = Far { seg: 0x6000, off: 0x1000 };
        h.allocs.push(pack(rec));
        h.sprites.push(0x2222_1111); // GetSpritePtr dx:ax
        h.streams.push(0x4444_3333); // stream open dx:ax

        let got = FUN_1020_062a(&mut h, &mut st, 7, 0x0055, 0x0044);
        assert_eq!(got, rec);

        // empty ring → self-ring (asm 06cc-06e3), head cell latched
        assert_eq!(st.ring_head_cell, rec);
        assert_eq!(h.rd_u32(rec), pack(rec)); // +0x00 next = self
        assert_eq!(h.rd_u32(far_add(rec, 4)), pack(rec)); // +0x04 prev = self
        // 'ANIM' stamp (asm 06a2-06ad: dword 0x4d494e41)
        assert_eq!(h.rd(far_add(rec, 8), 4), vec![0x41, 0x4e, 0x49, 0x4d]);
        // sprite header dword (asm 0697-06a1: +0x14 = ax, +0x16 = dx)
        assert_eq!(h.rd_u32(far_add(rec, 0x14)), 0x2222_1111);
        // position words, the asm cross-store (0678-0689):
        // +0x1a ← [bp+8], +0x18 ← [bp+0xa]
        assert_eq!(h.rd(far_add(rec, 0x18), 2), vec![0x44, 0x00]);
        assert_eq!(h.rd(far_add(rec, 0x1a), 2), vec![0x55, 0x00]);
        // streamable handle dword (asm 06b9-06c3)
        assert_eq!(h.rd_u32(far_add(rec, 0x20)), 0x4444_3333);
        // flag bytes/words (asm 071e-076b)
        assert_eq!(h.rd(far_add(rec, 0x2e), 1), vec![1]);
        assert_eq!(h.rd(far_add(rec, 0x2f), 1), vec![0]);
        assert_eq!(h.rd(far_add(rec, 0x30), 1), vec![0]);
        assert_eq!(h.rd(far_add(rec, 0x31), 1), vec![1]);
        assert_eq!(h.rd(far_add(rec, 0x32), 2), vec![0, 0]);
        assert_eq!(h.rd(far_add(rec, 0x34), 2), vec![0xff, 0xff]);
        // timescale dword = sign-extended word ds:[0x6348] (asm 0744-0751)
        assert_eq!(h.rd_u32(far_add(rec, 0x36)), 0xffff_fffd);
        assert_eq!(h.rd(far_add(rec, 0x3e), 2), vec![0, 0]);
        // the dirty stamp (asm 0726)
        assert_eq!(st.dirty_fee, 1);
        // call order: alloc → sprite → stream, exactly the three seams
        assert_eq!(
            h.log,
            vec![
                format!("alloc060b 0x44 -> {:#x}", pack(rec)),
                "sprite2a0f 7 -> 0x22221111".to_string(),
                "stream03dd 0x0 -> 0x44443333".to_string(),
            ]
        );
    }

    #[test]
    fn newanimation_062a_inserts_before_ring_head() {
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        let a = Far { seg: 0x5000, off: 0x10 };
        let b = Far { seg: 0x5000, off: 0x20 };
        let rec = Far { seg: 0x5000, off: 0x30 };
        // pre-seed the 2-node ring: A(head) ⇄ B
        h.node(a, b, b, false);
        h.node(b, a, a, false);
        st.ring_head_cell = a;
        h.allocs.push(pack(rec));

        let got = FUN_1020_062a(&mut h, &mut st, 1, 0, 0);
        assert_eq!(got, rec);
        // the head cell is ONLY stored on the empty arm (asm 06df); a
        // non-empty insert links the newcomer BEFORE the head and the
        // head stays at A: rec.next = A (06e5-06ee), rec.prev = A.prev
        // = B (06f0-0700)
        assert_eq!(st.ring_head_cell, a);
        assert_eq!(h.rd_u32(rec), pack(a));
        assert_eq!(h.rd_u32(far_add(rec, 4)), pack(b));
        // B.next = rec (asm 0701-0710: (head+4)->0 = rec)
        assert_eq!(h.rd_u32(b), pack(rec));
        // A.prev = rec (asm 0711-071d)
        assert_eq!(h.rd_u32(far_add(a, 4)), pack(rec));
        // walk it: rec → A → B → rec
        assert_eq!(far32(h.rd_u32(far32(h.rd_u32(rec)))), b);
    }

    #[test]
    fn newanimation_062a_alloc_fail_reports_and_returns_null() {
        let mut h = Fake::new(); // allocs empty → 0:0 = exhausted
        let mut st = DgroupState::default();
        h.heap_errs.push(0x1234);

        let got = FUN_1020_062a(&mut h, &mut st, 9, 1, 2);
        assert_eq!(got, Far::NULL);
        // failure arm only (asm 0654-0669): heap error + the two-string
        // report ("NewAnimation.1"@ds:0x1109, "No room for animation
        // record"@ds:0x10ec); then jmp 076c with the locals still zero.
        assert_eq!(
            h.log,
            vec![
                "alloc060b 0x44 -> 0x0".to_string(),
                "heaperr029c -> 0x1234".to_string(),
                format!(
                    "report19ba 0x1234 {:?} {:?}",
                    dg(0x1109),
                    dg(0x10ec)
                ),
            ]
        );
        // no ring touch, no dirty stamp on the failure arm
        assert_eq!(st.ring_head_cell, Far::NULL);
        assert_eq!(st.dirty_fee, 0);
    }

    #[test]
    fn newanimation_ctor_then_206c_dispose_roundtrip() {
        let mut h = Fake::new();
        let mut st = DgroupState::default();
        let rec = Far { seg: 0x6000, off: 0x1000 };
        h.allocs.push(pack(rec));
        let got = FUN_1020_062a(&mut h, &mut st, 3, 0x11, 0x22);
        assert_eq!(got, rec);
        // ctor stamped 'ANIM'; the dispose family stamps 'anim' over it
        assert_eq!(h.rd(far_add(rec, 8), 4), vec![0x41, 0x4e, 0x49, 0x4d]);
        FUN_1020_206c(&mut h, &mut st, rec);
        // self-ring head empties (206c's first==head law)…
        assert_eq!(st.ring_head_cell, Far::NULL);
        // …and 201e disposes the ctor's +0x20 handle and restamps 'anim'
        assert_eq!(h.rd_u32(far_add(rec, 0x20)), 0);
        assert_eq!(h.rd(far_add(rec, 8), 4), vec![0x61, 0x6e, 0x69, 0x6d]);
        assert_eq!(h.log.last(), Some(&format!("release {:?}", rec)));
    }

    #[test]
    fn wave42_dgroup_twin_offsets() {
        // the ctor's two cells ride the two UNLOCK DGROUP bands
        // (asm HH16 0726/0744 ↔ UNLOCK 0726/0744)
        assert_eq!(0xfeeu32.wrapping_sub(0x8dc), 0x712);
        assert_eq!(0x6348u32.wrapping_sub(0x5a30), 0x918);
        // the fail-path strings ride −0x712 (0x1109/0x10ec ↔ 0x9f7/0x9da)
        assert_eq!(0x1109u32.wrapping_sub(0x9f7), 0x712);
        assert_eq!(0x10ecu32.wrapping_sub(0x9da), 0x712);
    }
}
