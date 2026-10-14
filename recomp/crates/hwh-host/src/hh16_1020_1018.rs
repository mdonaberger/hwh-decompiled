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
//! | FUN_1020_03da | :6456 | :6231 | 03da-0778 | SKIP — 01b0-family |
//! | FUN_1020_0779 | :6485 | :6260 | 0779-07bb | SKIP — anim.rs:88 (damage-mark VM half) |
//! | FUN_1020_07bc | :6509 | :6284 | 07bc-083b | SKIP — anim.rs:386 (op1 SETCEL) |
//! | FUN_1020_083c | :6528 | :6303 | 083c-08ad | SKIP — anim.rs:477 |
//! | FUN_1020_08ae | :6557 | :6332 | 08ae-08e3 | SKIP — anim.rs:391 (op2) |
//! | FUN_1020_08e4 | :6574 | :6349 | 08e4-0c14 | SKIP — anim.rs:428 (op6) |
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
//! ## Ghidra-unemitted, census-only (NOT ported, ranges recorded)
//!
//! * HH16 1020: **0x20ba-0x211c** — full-thing disposer ([bp+6] ==
//!   dword ds:[0xfe2] → `call 0x2855`; == [0x5652] → `FUN_1020_1321(0)`;
//!   then `FUN_1020_0b71(this)`, `FUN_1020_07bc(this, 1)`, `this->[0x2d]
//!   = 1`). **0x2542-0x2585** — 22e7 wrapper: `01b0(this, &st)`;
//!   `22e7(1, 0, &st, 1, this)`. **0x2586-0x260e** — visibility-filtered
//!   invalidate (`10f0:4eed(this->[0x14])` gate → 1651/1090/10e0 family).
//!   Further prologue-bearing unemitted bodies at 0x260f, 0x2653, 0x275b,
//!   0x279c, 0x27df, 0x2818, 0x2855, 0x28ad, 0x28cb, 0x291d, 0x2939,
//!   0x2987, 0x29c1, 0x29f5, 0x2a27, 0x2a5d, 0x2acd, 0x346c, 0x3561,
//!   0x35d6, 0x364c, 0x373d, 0x382d, 0x391d, 0x3a0e, 0x3a96, 0x3b1f,
//!   0x3ba7, 0x3c30 (scan `8c d0 90 45 55`; segment ends 0x3d49).
//! * UNLOCK 1020 gap **0x1f10-0x2037** (the segment's extra 0x128): eight
//!   tiny unemitted record getters at 0x1f14, 0x1f39, 0x1f5b, 0x1f7d,
//!   0x1fbb, 0x1fe3, 0x2005, 0x201d (`les bx,[bp+6]; …word es:[bx+0x14 /
//!   0x1e / 0x34 …]` with `xor ax,ax` fallback arms).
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
}
