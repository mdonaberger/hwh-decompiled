//! hwh-host::seg_tails_final — MAIN16.DLL wave-32, the FINAL uncovered
//! decomp bodies (lane Final15): 8 in seg-1138 + 7 in seg-1148. After
//! this module's gate the project census covers 100% of decomp-defined
//! functions.
//!
//! Sources (house law: decomp + raw asm only):
//!   * Decomp: `decomp/main16_raw.c` — every body cited with its
//!     `FUN_xxxx_yyyy` token and decomp line; asm ranges re-derived from
//!     capstone on `iso_extract/MAIN16.DLL`.
//!   * Asm: per-body capstone dumps plus the FULL NE fixup chains
//!     (physical segment table at `ne+0x20`; each segment's fixup chain
//!     = count word + records at the segment data's file end; code
//!     records decode as {kind, tf, src(site), tseg, toff} with the
//!     cite law `0x1000 + 8*(tseg − 1)`: kind 3 = far-call target,
//!     kind 2 = DS-load selector, kind 5 = 16-bit try-handler offset).
//!     Every cite below is fixup-resolved or decomp-named and
//!     cross-checked against the other.
//!
//! ## Segment-table pins (this lane's re-derivation)
//! The NE header at file 0x90 declares `seg_count = 57`, but the
//! physical table holds 61 entries (the seg_tails_c finding). Entry →
//! cite = `0x1000 + 8*(entry − 5)`:
//!   * entry 44 = cite `0x1138`: file `0x5e200`, len `0x26f7`
//!     (Borland prologues verified at 02d2/0c1b/25e6; the 1138 fixup
//!     chain runs 0x608f7..0x61465, count 366).
//!   * entry 46 = cite `0x1148`: file `0x63600`, len `0x3ece` (the
//!     PROGRESS row-129 pin; prologues verified at 133e/3544; fixup
//!     chain count 441).
//! The decomp's `/* Segment: N */` headers number segments N = entry − 4.
//!
//! ## The family
//! seg-1138's band is the script/scene DOCUMENT LIFECYCLE: 02d2 builds
//! the empty scene record (fonts, printer, renderer, script slots);
//! 0db2/1213 load default script data into a scene; 111d tears the
//! token/actor lists down; 1b6c probes the scene id; 25e6/260d toggle
//! the theater +0xbc run flag through the [0x4f0c] director table.
//! seg-1148's band is the SHOW FILE layer: 133e probes the show token,
//! 169b/196e record editor intents into the scene script (the landed
//! 1b16/33a6/3b9d trio are their callees), 3051 hot-swaps a scene,
//! 3544 replays the staged scene delta through the record-kind
//! dispatch, 391e walks the staged list, 3ca1 compacts the token
//! window.
//!
//! ## Modeling laws (this module)
//!   * Far memory through the section trait's put/get word/dword/byte
//!     (seg1198 trait precedent); ss-frame locals via the seg_tails_c
//!     `local()`/`SS_ARENA_SEG` convention (the helpers are re-declared
//!     here because seg_tails_c itself is not registered in lib.rs).
//!   * `mov ax,<frame>; lcall 1000:4106` stack probes and the
//!     `mov ax,<sel>; mov bx,<handler>; lcall 11b0:0000` __try installs
//!     are event-only (house law); each body cites its probe frame and
//!     fixup-resolved handler target.
//!   * The `[bp-0x30]`-style EH guard words and the epilogue
//!     `mov ax,[bp-xx]; mov ss:[0x14],ax` spill-stores are never-read
//!     state — no modeled state (seg1198/seg1130 precedents).
//!   * The `inc/dec/add/sub dword ss:[0x10]` instance tally is an
//!     event (`bump_instance_tally`).
//!   * vptr stamps: `[obj+0]` = tag (vtable + 8), `[obj+2]` = the
//!     selector whose type-2 fixup names the true vtable (seg-1198
//!     additive law).
//!   * The decomp renders DGROUP-immediate args as
//!     `s_<string>_11c0_<off> + addend`; the raw immediates win
//!     (seg-1198 correction law) — e.g. 02d2's `push 0x295a`, 0db2's
//!     raises push 0x29bf, 196e's applies push ds:0x2af4/0x2af8.
//!   * Cross-segment calls go through the section traits with the EXACT
//!     pushed-arg shapes; where the callee is already landed the trait
//!     doc names the landed twin. Same-segment helper bodies
//!     (169b→133e, 3051→133e, 3544→391e) call the ported bodies
//!     through the `self_probe_133e` seam and a direct call
//!     respectively (the seg_tails_c 0304→0697 precedent).
//!
//! ## Corrections (asm wins; the decomp renders are Ghidra artifacts)
//!   * 196e's EventToken ctor call takes its flag byte from `[bp+0x1c]`
//!     (asm 1984); the decomp renders `[esp+0x1a]` — the same byte in
//!     the esp-relative frame.
//!   * 1213 stores 0 into `[this+0x91]` TWICE (asm 1355 and 1370); both
//!     kept.
//!   * 0db2's leg at 0e87 (guard=0xe then a bare lcall) is the __try
//!     handler — unreachable on the modeled path, event-only.
//!   * 3544's record-kind dispatch table (cs:0x38dc) holds dwords
//!     {3, 7, 0xf, 0x10, 0x12} with dispatch words
//!     {0x373f, 0x37a6, 0x373f, 0x36d7, 0x3642}: kinds 3 and 0xf share
//!     the "flag = 1" leg (asm-verified arithmetic `bx += 2*(5−i); jmp
//!     cs:[bx+0xa]`).
//!   * 3544's early-exit leg (asm 356e) reads the never-written
//!     `[bp-0x24]` for the ss:0x14 spill — omitted state, cited.
//!   * 3ca1's loop continues only while the walk's out dword equals the
//!     running index (asm 3d19..3d21); the decomp render hides this
//!     gate.
//!   * 111d's token-drop call is a 4-byte-clean lcall at site 0x1166
//!     (asm 1157..1169); the decomp renders it without the args.
//!   * The 1008:0d71 apply takes (this, w1, w2, w3) + three zero words:
//!     169b pushes (scene+8 dword, out_b, out_a) and 196e pushes
//!     (ds:0x2af4/0x2af8 far as one dword, b, b) — same callee, site
//!     distinct argument sources (asm 16e6..1712 vs 19cc..19f1).
//!
//! ## Census (all 15 lane ids; every body ported here)
//! | seg   | ids |
//! |-------|-----|
//! | 1138  | 02d2 · 0c1b · 0db2 · 111d · 1213 · 1b6c · 25e6 · 260d |
//! | 1148  | 133e · 169b · 196e · 3051 · 3544 · 391e · 3ca1 |
//!
//! Seg-1138's other decomp-defined bodies (0000/030b/0363/09c7/0a64/
//! 0bb5/0c72/1d50/1f09/22ee + 0bf1/0cad/0cff/1395) and seg-1148's
//! (02f8/11e1/14a0/15ab/1796/1829/1b16/1db5/1e81/22ee/24cb/27d6/2b64/
//! 2dee/33a6/3502/3b4b/3b9d/3be5/3c46/3d8d) are landed or
//! ledger-matched elsewhere — none re-tokened here.
//!
//! **Status: unwired infrastructure** — one `pub mod` line in lib.rs;
//! zero render delta by construction (nothing outside `#[cfg(test)]`
//! consumes the module).

#![allow(non_snake_case)]

use crate::maint::Far;

/// The MAIN16 DGROUP selector (maint.rs law; the 02d2-band prologues
/// patch `mov ax,0xffff` with it — fixup 0xdb3 → 11c0:0x2958).
pub const DGROUP: u16 = crate::maint::DGROUP_SEG;

/// The seg-1138 selector (vptr selector words' runtime value; the
/// type-2 fixups target 1138:26c3/1138:26df).
pub const SEG_1138: u16 = 0x1138;

/// The seg-1148 selector (the 3xxx band's DS-load patch target
/// `1148:0000` — kind-2 fixups at 0x3064/0x3559/0x3931/0x3ca2; those
/// bodies do no ds-relative reads, so the value is unobservable here).
pub const SEG_1148: u16 = 0x1148;

/// The ss-frame local arena segment (the seg1098_1128/seg_tails_c
/// convention; re-declared here — see header).
pub const SS_ARENA_SEG: u16 = 0x7000;

/// `ss:[bp - bp_off]` (house local idiom).
fn local(bp_off: u16) -> Far {
    Far { off: 0x9000u16.wrapping_sub(bp_off), seg: SS_ARENA_SEG }
}

/// Vptr pairs stamped by 02d2: obj+0/+2 = tag 0x26cb / fixup target
/// 1138:26c3 (asm 0336/0330, kind 2); obj+4/+6 = tag 0x26e7 / fixup
/// target 1138:26df (asm 0344; +6 stores 0).
pub mod vptrs {
    use super::SEG_1138;
    use crate::maint::Far;
    /// 02d2 obj+0/+2.
    pub const SCENE_26CB: (u16, Far) = (0x26cb, Far { off: 0x26c3, seg: SEG_1138 });
    /// 02d2 obj+4/+6.
    pub const SUB_26E7: (u16, Far) = (0x26e7, Far { off: 0x26df, seg: SEG_1138 });
}

/// Same-segment `base + disp` (16-bit offset wrap; the maint.rs `disp`
/// law).
fn at(base: Far, disp: u16) -> Far {
    Far { off: base.off.wrapping_add(disp), seg: base.seg }
}

// ===========================================================================
// SECTION seg-1138 — the scene/document lifecycle band
// (MAIN16 entry 44, file 0x5e200, len 0x26f7)
// ===========================================================================

/// The exact-push-shape host surface for the seg-1138 bodies (house
/// law; asm cite per method).
pub trait Seg1138Api {
    // ---- far memory (object fields + ss locals) ----
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;
    fn get_byte(&self, p: Far) -> u8;
    /// `mov ax, ds:[off]` under the body's DS (DGROUP for the 02d2
    /// band; fixture-seeded).
    fn dgroup_word(&self, off: u16) -> u16;
    /// `les bx, ptr [0x4f0c]` — a DGROUP-held far (director table).
    fn dgroup_far(&self, off: u16) -> Far {
        Far { off: self.dgroup_word(off), seg: self.dgroup_word(off.wrapping_add(2)) }
    }
    /// `[base+off]` as a Far (the `push [bx+off+2]; push [bx+off]`
    /// reload pattern).
    fn far_field(&self, base: Far, off: u16) -> Far {
        Far { off: self.get_word(at(base, off)), seg: self.get_word(at(base, off + 2)) }
    }

    // ---- events (house law) ----
    /// `mov ax,<frame>; lcall 1000:4106` stack probes.
    fn stack_probe_1000_4106(&mut self, ax: u16);
    /// `mov ax,<ds>; mov bx,<handler>; lcall 11b0:0000` — the __try
    /// install (landed twin crate::seg1190_11b0::register_0000).
    fn try_install_11b0_0000(&mut self, ds: u16, handler: Far);
    /// `inc/dec/add/sub dword ss:[0x10]` — the instance tally.
    fn bump_instance_tally(&mut self, delta: i32);

    // ---- imports (fixup/decomp-resolved) ----
    /// `push <bytes>; lcall 1000:402a` — dx:ax malloc (asm 02f9/03dc/
    /// 064a/06f0 in 02d2, 0e1c/0f1a/0f86 in 0db2, 1267 in 1213; landed
    /// twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push hi; push lo; lcall 1008:1ba7` — the scene-record ctor
    /// (asm 030d..0318 site 0x318 in 02d2; decomp FUN_1008_1ba7).
    fn ctor_1008_1ba7(&mut self, this: Far);
    /// `push hi; push (lo+4); lcall 10e0:18d0` — the class-4 subobject
    /// ctor (asm 031b..032a site 0x32a; the seg1198
    /// `class4_ctor_10e0_18d0` twin; ONE far arg).
    fn class4_ctor_10e0_18d0(&mut self, this: Far, at: Far);
    /// `push hi; push lo; lcall 1088:0315` — the sub-record ctor (asm
    /// 0350..0359 site 0x359 over this+8, 0374..037d site 0x37d over
    /// this+0x38, 063d..0647 site 0x647 over ss:[bp-0x12] in 02d2;
    /// 1306..1315 in 1213; decomp FUN_1088_0315).
    fn sub_ctor_1088_0315(&mut self, this: Far, at: Far);
    /// `push hi; push (lo+off); lcall 1140:xxxx` — the font ctors (asm
    /// 035c..036b site 0x36b = 1140:0348, 0380..038f site 0x38f =
    /// 1140:086d, 0392..03a1 site 0x3a1 = 1140:0dc4; fixups 0x367/
    /// 0x38b/0x39d; decomp FUN_1140_0348/086d/0dc4).
    fn font_ctor_1140_0348(&mut self, this: Far, at: Far);
    fn font_ctor_1140_086d(&mut self, this: Far, at: Far);
    fn font_ctor_1140_0dc4(&mut self, this: Far, at: Far);
    /// `push hi; push (lo+off); lcall 1178:09d2` — the printer-record
    /// ctors (asm 03a4..03b3/03b6..03c5/03c8..03d7 sites 0x3b3/0x3c5/
    /// 0x3d7; fixups 0x3af/0x3c1/0x3d3 → 1178:09d2; decomp
    /// FUN_1178_09d2).
    fn printer_1178_09d2(&mut self, this: Far, at: Far);
    /// `push 0x800b; push dword 0; push hi; push lo; lcall 1008:0284`
    /// — the mask-event ctor (asm 03f3..0404 site 0x404, 10 bytes; the
    /// landed twin crate::seg1008::FUN_1008_0284 models (this, pair,
    /// mask); THIS site is the raw 4-word push, result discarded).
    fn mask_ctor_1008_0284(&mut self, mask: u16, pair: u32, src: Far) -> Far;
    /// `push hi(+0x68); push lo(+0x66); lcall 1008:11d5` — the font
    /// setter (asm 0425..043b site 0x43c; decomp FUN_1008_11d5).
    fn font_set_1008_11d5(&mut self, font: Far);
    /// `push ss:[rect]; push 1; push dword 0; push hi; push lo; lcall
    /// 1008:0e2f` — the rect apply (asm 048b..04a5 site 0x4a5, 14
    /// bytes; decomp FUN_1008_0e2f).
    fn rect_apply_1008_0e2f(&mut self, this: Far, mode: u16, pair: u32, rect: Far);
    /// `push 0x295a; push ss:[rec]; lcall es:[bx+0x138]` through the
    /// `[0x4f0c]` director table (asm 04fd..050f site 0x50f, 8 bytes;
    /// the decomp renders `(*pcVar3)()` over `DAT_11c0_4f0c+0x138`).
    fn table_slot_138(&mut self, base: Far, msg: Far, rec: Far);
    /// `push −1(dword); push 0(dword); push ss:[rec]; push hi; push
    /// lo; lcall 1008:0dba` — the renderer pass (asm 0517..0532 site
    /// 0x532, 16 bytes; fixup 0x52e → 1008:0dba; decomp FUN_1008_0dba).
    fn renderer_1008_0dba(&mut self, this: Far, rec: Far, w_zero: u16, w_minus1: u16);
    /// `push ss:[script]; push word [0x2106]; push hi; push lo; lcall
    /// 1110:0280` — the script import (asm 0663..0677 site 0x677, 10
    /// bytes, tally −0x19 after; decomp FUN_1110_0280).
    fn import_1110_0280(&mut self, script: Far, w: u16, buf: Far);
    /// `push hi; push lo; lcall es:[bx+0x34]` — the virtual dispatch on
    /// the record at this+0x2c (asm 069c..06b3 site 0x6b3 and
    /// 06ce..06e5 site 0x6e5 in 02d2; decomp `(*pcVar3)()`).
    fn list_vcall_slot34(&mut self, this: Far, obj: Far);
    /// `push −1; push hi; push lo; lcall 1190:1be4` — the list drop
    /// (asm 06b5..06c8 site 0x6c8 in 02d2; landed twin
    /// crate::seg1190_11b0::delete_index_1be4 models a `&mut i32`;
    /// THIS site passes the literal −1).
    fn drop_1190_1be4(&mut self, this: Far, mode: i16);
    /// `push hi; push lo; lcall 1128:0772` — the script ctor (asm
    /// 0709..0714 site 0x714 in 02d2, 4 bytes, tally −8 after; decomp
    /// FUN_1128_0772).
    fn script_ctor_1128_0772(&mut self, buf: Far) -> Far;
    /// `push 2; push ss:[script]; lcall 1088:0039` — the script
    /// teardown (asm 0736..0742 site 0x743 in 02d2, 1376..1382 in 1213,
    /// 6 bytes; decomp FUN_1088_0039).
    fn teardown_1088_0039(&mut self, mode: u16, script: Far);
    /// `push dword idx; push hi; push (lo+off); lcall 10b8:0ec1` — the
    /// RefArrayBase load (asm 1149..1162 site 0x1162 over this+8 and
    /// 11a0..11b3 site 0x11b3 over this+0x50 in 111d — fixup 0x11af →
    /// 10b8:0ec1; 0ed3..0ee6 site 0xee6 over this+8 and 1030..1045
    /// site 0x1045 over this+0x50 in 0db2; decomp FUN_10b8_0ec1).
    fn list_entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far;
    /// `push hi; push lo; lcall 1058:1148` — the token drop (asm
    /// 1157..1166 site 0x1166 in 111d, 4 bytes; decomp FUN_1058_1148).
    fn token_drop_1058_1148(&mut self, e: Far);
    /// `push hi; push lo; lcall 1038:190f` — the actor drop (asm
    /// 11b6..11c0 site 0x11bd in 111d; decomp FUN_1038_190f).
    fn actor_drop_1038_190f(&mut self, e: Far);
    /// `push hi(+0x68); push lo(+0x66); lcall 1038:1998` — the scene
    /// scatter (asm 117b..118b site 0x1186 in 111d, 0ff2..1002 site
    /// 0x1002 in 0db2; fixup 0xffe → 1038:1998; decomp FUN_1038_1998).
    fn scatter_1038_1998(&mut self, scene: Far);
    /// `lcall 1058:066b` — the scene count (asm 0dd1..0dd5 in 0db2 —
    /// fixup 0xdd2 → 1058:066b; 1232..1236 in 1213; decomp
    /// FUN_1058_066b).
    fn scene_count_1058_066b(&mut self) -> u16;
    /// `push idx; lcall 1058:0641` — the scene get (asm 0dec..0df1,
    /// 1057..105e, 107a..1081 in 0db2, 123e..1244/12cd..12d4/
    /// 1326..132d in 1213; decomp FUN_1058_0641).
    fn scene_get_1058_0641(&mut self, idx: u16) -> Far;
    /// `push hi; push lo; push hi2; push (lo2+off); lcall 1020:095b` —
    /// the keyed insert (asm 0e02..0e17 site 0xe17 over this+8,
    /// 0e63..0e78 site 0xe78 over this+0x18, 0fcd..0fe2 site 0xfe2 over
    /// this+0x18 in 0db2 — fixup 0xe74 → 1020:095b; 124d..1262 site
    /// 0x1262 over this+8, 12ae..12c3 site 0x12c3 over this+0x18,
    /// 12ee..1303 site 0x1302 over this+0x50 in 1213; decomp
    /// FUN_1020_095b).
    fn list_insert_1020_095b(&mut self, arr: Far, e: Far);
    /// `push hi; push lo; lcall 1100:049e` — the buffer import (asm
    /// 0e33..0e3e site 0xe3e, 0f9d..0fa8 site 0xfab in 0db2 (each
    /// followed by tally −2), 127e..1289 site 0x1289 in 1213 (tally
    /// −2); decomp FUN_1100_049e).
    fn importer_1100_049e(&mut self, buf: Far);
    /// `push word pass; push hi; push lo; lcall 1058:025c` — the TTS
    /// record ctor (asm 0f31..0f3f site 0xf3f in 0db2, 6 bytes; fixup
    /// 0xf3b → 1058:025c; decomp FUN_1058_025c; tally −0xb after).
    fn tts_ctor_1058_025c(&mut self, buf: Far, pass: u16);
    /// `lcall` (no args) — the pass bound for 0db2's second phase (asm
    /// 0ead..0eb2 site 0xeb2; decomp FUN_1068_0e28; result gates the
    /// pass loop, [bp-0x38]).
    fn pass_bound_1068_0e28(&mut self) -> u16;
    /// `lcall` (no args) — the actor count for 0db2's tail (asm
    /// 1005..100a site 0x100a; decomp FUN_1038_196e).
    fn actor_count_1038_196e(&mut self) -> u16;
    /// `push hi; push lo; lcall 1150:091e` — the token scatter (asm
    /// 106c..1077 site 0x1077 in 0db2 — fixup 0x1073 → 1150:091e;
    /// 1318..1323 site 0x1323 in 1213 — fixup 0x131f; decomp
    /// FUN_1150_091e).
    fn scatter_1150_091e(&mut self, this: Far);
    /// `push ds; push <msg>; lcall 10e0:1963` — the nil raise (asm
    /// 109a..10a3 site 0x10a3 in 0db2 — msg 0x29bf; 1346..134f site
    /// 0x134f in 1213 — msg 0x29df; decomp FUN_10e0_1963).
    fn nil_raise_10e0_1963(&mut self, msg: Far);
    /// `push hi; push lo; lcall 1158:2daa` — the show flush (asm
    /// 10ff..110a site 0x110a in 0db2; decomp FUN_1158_2daa).
    fn flush_1158_2daa(&mut self, this: Far);
    /// `push hi; push lo; lcall 1058:0b95` — the scene-id probe (asm
    /// 1b7d..1b88 site 0x1b88 in 1b6c; decomp FUN_1058_0b95; al = id).
    fn probe_1058_0b95(&mut self, this: Far) -> u8;
    /// `les bx, ptr [0x4f0c]; lcall es:[bx+0x294]` — the director
    /// table's +0x294 slot (asm 25f7..25fb site 0x2600 in 25e6).
    fn table_slot_294(&mut self, base: Far);
    /// `les bx, ptr [0x4f0c]; lcall es:[bx+0x290]` — the +0x290 slot
    /// (asm 261e..2622 site 0x2627 in 260d).
    fn table_slot_290(&mut self, base: Far);
}

/// `FUN_1138_02d2` — the empty-scene builder (decomp line 21643; asm
/// 1138:02d2..0x075e). Frame 0x74, try handler 1138:0x294 (asm
/// 02dc..02ee). `this == NULL` → malloc(0xbd) (asm 02f6..0302); a NULL
/// result jumps to LAB_0745 (tally +1, dx:ax = 0). Otherwise:
/// ctor_1ba7(this) [318]; class4_18d0(this, this+4) [32a]; vptr stamps
/// {+0=0x26cb, +2=sel→1138:26c3} [0330..0339] and {+4=0x26e7, +6=0}
/// [033b..0348]; sub_ctor_0315(this, this+8) [359]; font_0348(this,
/// this+0x18) [36b]; sub_ctor_0315(this, this+0x38) [37d];
/// font_086d(this, this+0x50) [38f]; font_0dc4(this, this+0x6e) [3a1];
/// printer_09d2 ×3 (this+0x96/0xa2/0xae) [3b3/3c5/3d7]; malloc(0x14) →
/// font [3dc]; non-null → mask_ctor_0284(0x800b, 0, font) [404] +
/// tally −1; [this+0x66] = font [041d..0423]; font_set_11d5(font)
/// [43c]; [this+0xbb] = 0 [0441]; rect fills ss:[bp-0x50..bp-0x40]
/// (0xffffd8f0 dwords with a duplicate at −0x4c) then {7, 0x12, 0x12}
/// [0447..048a]; rect_apply_0e2f(font, 1, 0, ss:[bp-0x54]) [4a5];
/// 17-word record ss:[bp-0x76..bp-0x56] [04a8..04f8];
/// table_slot_138(DGROUP:0x295a, rec) [50f]; rec word −0x68 = 0xe
/// [0512]; renderer_0dba(font, rec, 0, −1) [532]; the 23-field store
/// band [0535..0637]; sub_ctor_0315(ss:[bp-0x12]) [647]; malloc(0x68)
/// → buf [651]; non-null → import_0280(script, [0x2106], buf) [677] +
/// tally −0x19; [this+0x2c] = buf [0691..0697];
/// list_vcall_slot34(this, buf) [6b3]; drop_1be4(buf, −1) [6c8];
/// list_vcall_slot34 again [6e5]; [this+0x64] = 0 [06ea]; malloc(0x16)
/// → rec2 [6f7]; non-null → script_ctor_0772(rec2) [714] + tally −8;
/// [this+0x6a] = rec2 [072e..0734]; teardown_0039(2, script) [743];
/// LAB_0745: tally +1; return this.
pub fn FUN_1138_02d2(api: &mut dyn Seg1138Api, this_in: Far) -> Far {
    api.stack_probe_1000_4106(0x74); // mov ax,0x74 (asm 02dc..02e3)
    api.try_install_11b0_0000(DGROUP, Far { off: 0x294, seg: SEG_1138 }); // asm 02e4..02ee
    let mut this = this_in;
    if this == Far::NULL {
        this = api.alloc_1000_402a(0xbd); // asm 02f6..0302
        if this == Far::NULL {
            api.bump_instance_tally(1); // asm 0745..074a
            return Far::NULL; // asm 074b..075e (dx:ax = 0)
        }
    }
    api.ctor_1008_1ba7(this); // asm 030d..0318
    api.class4_ctor_10e0_18d0(this, at(this, 4)); // asm 031b..032a
    let (tag0, sel0) = vptrs::SCENE_26CB;
    api.put_word(this, tag0); // asm 0336..033a
    api.put_word(at(this, 2), sel0.seg); // asm 0330 (selector fixup → 1138:26c3)
    let (tag4, _sel4) = vptrs::SUB_26E7;
    api.put_word(at(this, 4), tag4); // asm 0344..0349
    api.put_word(at(this, 6), 0); // asm 033e..0343
    api.sub_ctor_1088_0315(this, at(this, 8)); // asm 034a..0359
    api.font_ctor_1140_0348(this, at(this, 0x18)); // asm 035c..036b
    api.sub_ctor_1088_0315(this, at(this, 0x38)); // asm 036e..037d
    api.font_ctor_1140_086d(this, at(this, 0x50)); // asm 0380..038f
    api.font_ctor_1140_0dc4(this, at(this, 0x6e)); // asm 0392..03a1
    api.printer_1178_09d2(this, at(this, 0x96)); // asm 03a4..03b3
    api.printer_1178_09d2(this, at(this, 0xa2)); // asm 03b6..03c5
    api.printer_1178_09d2(this, at(this, 0xae)); // asm 03c8..03d7
    let font = api.alloc_1000_402a(0x14); // asm 03da..03e1
    if font != Far::NULL {
        // asm 03ee..0412: guard 0xe → 6
        let _stamped = api.mask_ctor_1008_0284(0x800b, 0, font); // asm 03f3..0404
        api.bump_instance_tally(-1); // asm 0407..040c
    }
    api.put_word(at(this, 0x66), font.off); // asm 0421..0424
    api.put_word(at(this, 0x68), font.seg); // asm 041d..0420
    let font_field = api.far_field(this, 0x66); // asm 042b..0435 reload
    api.font_set_1008_11d5(font_field); // asm 0425..043b
    api.put_byte(at(this, 0xbb), 0); // asm 0441..0446
    // rect fills (asm 0447..048a): dwords at −0x50/−0x4c/−0x48/−0x4c
    // (again)/−0x44/−0x40 = 0xffffd8f0, then −0x50=7, −0x4c=0x12,
    // −0x48=0x12; the apply passes ss:[bp-0x54].
    for off in [0x50u16, 0x4c, 0x48, 0x4c, 0x44, 0x40] {
        api.put_dword(local(off), 0xffff_d8f0);
    }
    let rect = local(0x54);
    api.put_dword(local(0x50), 7); // asm 0473..047a
    api.put_dword(local(0x4c), 0x12); // asm 047b..0482
    api.put_dword(local(0x48), 0x12); // asm 0483..048a
    api.rect_apply_1008_0e2f(font_field, 1, 0, rect); // asm 048b..04a5
    // 17-word record (asm 04a8..04f8).
    let rec = local(0x76);
    for (off, v) in [
        (0x76u16, 0u16), (0x74, 0), (0x72, 0), (0x70, 0xffff), (0x6e, 0xffff),
        (0x6c, 0xffff), (0x6a, 0), (0x68, 9), (0x66, 0), (0x64, 0), (0x62, 0),
        (0x60, 0), (0x5a, 0xffff), (0x56, 1), (0x5c, 0xffff), (0x58, 1),
        (0x5e, 0),
    ] {
        api.put_word(local(off), v);
    }
    api.table_slot_138(api.dgroup_far(0x4f0c), Far { off: 0x295a, seg: DGROUP }, rec); // asm 04fd..050f
    api.put_word(local(0x68), 0xe); // asm 0512..0516 (rec word −0x68)
    api.renderer_1008_0dba(font_field, rec, 0, 0xffff); // asm 0517..0532
    // the 23-field store band (asm 0535..0637)
    api.put_dword(at(this, 0x88), 0); // asm 0538
    api.put_dword(at(this, 0x28), 0); // asm 0545
    api.put_dword(at(this, 0x60), 0); // asm 0551
    api.put_dword(at(this, 0x34), 0); // asm 055d
    api.put_dword(at(this, 0x48), 0); // asm 0569
    api.put_dword(at(this, 0x4c), 0); // asm 0575
    api.put_byte(at(this, 0x94), 0); // asm 0581
    api.put_byte(at(this, 0x91), 0); // asm 058a
    api.put_byte(at(this, 0x95), 0); // asm 0593
    api.put_byte(at(this, 0x92), 0); // asm 059c
    api.put_byte(at(this, 0x7e), 0); // asm 05a5
    api.put_byte(at(this, 0x93), 0); // asm 05ad
    api.put_dword(at(this, 0x84), 0); // asm 05b6
    api.put_byte(at(this, 0x83), 1); // asm 05c3
    api.put_byte(at(this, 0x82), 0); // asm 05cc
    api.put_dword(at(this, 0x8c), 0); // asm 05d5
    api.put_byte(at(this, 0x7f), 0); // asm 05e2
    api.put_byte(at(this, 0x80), 0); // asm 05ea
    api.put_dword(at(this, 0xaa), 0); // asm 05f3..05fb
    api.put_dword(at(this, 0xa6), 0); // asm 05ff..0604
    api.put_dword(at(this, 0xb6), 0xffff_ffff); // asm 0608..0613
    api.put_dword(at(this, 0xb2), 0xffff_ffff); // asm 0617..061c
    api.put_byte(at(this, 0x81), 0); // asm 0620..0625
    api.put_byte(at(this, 0xba), 0); // asm 0629..062e
    api.put_byte(at(this, 0xbc), 0); // asm 0632..0637
    let script = local(0x12);
    api.sub_ctor_1088_0315(Far::NULL, script); // asm 063d..0647
    let buf = api.alloc_1000_402a(0x68); // asm 064a..0651
    if buf != Far::NULL {
        // asm 065e..0681: guard 0x26 → 0x1e
        api.import_1110_0280(script, api.dgroup_word(0x2106), buf); // asm 0663..0677
        api.bump_instance_tally(-0x19); // asm 067a..0680
    }
    api.put_word(at(this, 0x2c), buf.off); // asm 0695..0698
    api.put_word(at(this, 0x2e), buf.seg); // asm 0691..0694
    let obj = api.far_field(this, 0x2c); // asm 06a4..06aa reload
    api.list_vcall_slot34(this, obj); // asm 069c..06b3
    api.drop_1190_1be4(obj, -1); // asm 06b5..06c8
    api.list_vcall_slot34(this, obj); // asm 06ce..06e5
    api.put_word(at(this, 0x64), 0); // asm 06ea..06ef
    let rec2 = api.alloc_1000_402a(0x16); // asm 06f0..06f7
    if rec2 != Far::NULL {
        // asm 0704..071e: guard 0x36 → 0x2e
        let _built = api.script_ctor_1128_0772(rec2); // asm 0709..0714
        api.bump_instance_tally(-8); // asm 0717..071d
    }
    api.put_word(at(this, 0x6a), rec2.off); // asm 0732..0735
    api.put_word(at(this, 0x6c), rec2.seg); // asm 072e..0731
    api.teardown_1088_0039(2, script); // asm 0736..0742
    api.bump_instance_tally(1); // asm 0745..074a
    this // asm 0752..0757
}

/// `FUN_1138_0c1b` — the record-ready byte probe (decomp line 22058;
/// asm 1138:0c1b..0x0c37): returns `[this+0x82]` (asm 0c2c..0c2f).
pub fn FUN_1138_0c1b(api: &mut dyn Seg1138Api, this: Far) -> u8 {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 0c25..0c2b)
    api.get_byte(at(this, 0x82)) // asm 0c2c..0c2f
}

/// `FUN_1138_0db2` — the default-script loader (decomp line 22158; asm
/// 1138:0db2..0x111c). Frame 0x4c, try install at 0dcc (handler leg
/// 0e87, event-only).
/// 1. count = scene_count_066b() [dd1]; for i in 0..count (asm
///    0de4..0e9e): scene = scene_get_0641(i) [df1];
///    list_insert_095b(this+8, scene) [e17]; buf = malloc(0x36) [e21];
///    non-null → importer_049e(buf) [e3e] + tally −2;
///    list_insert_095b(this+0x18, buf) [e78].
/// 2. n = word[this+0xc] [0ea5..0eab]; limit = pass_bound_1068_0e28()
///    [eb2]; pass = 1 [eb5]; LOOP (asm 0ebd..0fe8): pass >= limit →
///    break to the tail; scan j in 0..n over list_entry_0ec1(this+8, j)
///    [ee6] for [e+0x17] == pass (asm 0eef..0f0f); miss → buf =
///    malloc(0x59) [f1f]; non-null → tts_ctor_025c(buf, pass) [f3f] +
///    tally −0xb; byte[buf+0x14] = 1 [f7f]; buf2 = malloc(0x36) [f8b];
///    non-null → importer_049e(buf2) [fab] + tally −2;
///    list_insert_095b(this+0x18, buf2) [fe2]; pass += 1 [fe5].
/// 3. tail (asm 0ff2..110a): scatter_1998([this+0x66] far) [1002]; n2 =
///    actor_count_196e() [100a]; for j in 0..n2:
///    list_entry_0ec1(this+0x50, j) [1045]; scene0 = scene_get_0641(0)
///    [105e] → [this+0x60] = scene0 [1064..106b]; scatter_091e(this)
///    [1077]; scene0b = scene_get_0641(0) [1081] → [this+0x30] =
///    scene0b [1087..108e]; == 0 → nil_raise_1963(DGROUP:0x29bf)
///    [10a3]; byte/dword stores: [this+0x83]=0 [10a9], [this+0xb6]=−1
///    [10cc], [this+0xb2]=−1 [10d5], [this+0x91]=0 [10de],
///    [this+0xbb]=0 [10e7], [this+0x92]=1 [10f0], [this+0x95]=1
///    [10f9]; flush_2daa(this) [110a].
pub fn FUN_1138_0db2(api: &mut dyn Seg1138Api, this: Far) {
    api.stack_probe_1000_4106(0x4c); // mov ax,0x4c (asm 0dbc..0dc3)
    api.try_install_11b0_0000(DGROUP, Far { off: 0, seg: 0 }); // asm 0dc6..0dd0
    let count = api.scene_count_1058_066b(); // asm 0dd1..0dd6
    let mut i: u32 = 0;
    while i < count as u32 {
        let scene = api.scene_get_1058_0641(i as u16); // asm 0de9..0df1
        api.list_insert_1020_095b(at(this, 8), scene); // asm 0e02..0e17
        let buf = api.alloc_1000_402a(0x36); // asm 0e1a..0e21
        if buf != Far::NULL {
            api.importer_1100_049e(buf); // asm 0e33..0e3e
            api.bump_instance_tally(-2); // asm 0e41..0e47
        }
        api.list_insert_1020_095b(at(this, 0x18), buf); // asm 0e63..0e78
        i += 1; // asm 0e91..0e96
    }
    let n = api.get_word(at(this, 0xc)); // asm 0ea2..0eab
    let limit = api.pass_bound_1068_0e28(); // asm 0ead..0eb2
    let mut pass: u16 = 1; // asm 0eb5..0eb7
    loop {
        if limit <= pass {
            break; // asm 0fe8..0fed (the decomp's `if (limit <= pass)` tail gate)
        }
        let mut found: u8 = 0; // asm 0ebd..0ec0
        let mut j: u32 = 0;
        while (j as i32) < (n as i32) {
            let e = api.list_entry_10b8_0ec1(at(this, 8), j); // asm 0ecb..0ee6
            if api.get_word(at(e, 0x17)) == pass {
                found = 1; // asm 0efb..0eff
                break; // asm 0eff..0f01
            }
            j += 1; // asm 0f01..0f06
        }
        if found == 0 {
            let buf = api.alloc_1000_402a(0x59); // asm 0f18..0f1f
            if buf != Far::NULL {
                api.tts_ctor_1058_025c(buf, pass); // asm 0f31..0f3f
                api.bump_instance_tally(-0xb); // asm 0f42..0f48
            }
            api.put_byte(at(buf, 0x14), 1); // asm 0f7c..0f81
            let buf2 = api.alloc_1000_402a(0x36); // asm 0f84..0f8b
            if buf2 != Far::NULL {
                api.importer_1100_049e(buf2); // asm 0f9d..0fa8
                api.bump_instance_tally(-2); // asm 0fab..0fb1
            }
            api.list_insert_1020_095b(at(this, 0x18), buf2); // asm 0fcd..0fe2
        }
        pass += 1; // asm 0fe5..0fe7
    }
    let scene66 = api.far_field(this, 0x66); // asm 0ff2..0ffc
    api.scatter_1038_1998(scene66); // asm 0ffd..1002
    let n2 = api.actor_count_1038_196e(); // asm 1005..100a
    let mut j2: u32 = 0;
    while j2 < n2 as u32 {
        api.list_entry_10b8_0ec1(at(this, 0x50), j2); // asm 1017..1045
        j2 += 1; // asm 1048..104d
    }
    let scene0 = api.scene_get_1058_0641(0); // asm 1057..105e
    api.put_word(at(this, 0x60), scene0.off); // asm 1068..106b
    api.put_word(at(this, 0x62), scene0.seg); // asm 1064..1067
    api.scatter_1150_091e(this); // asm 106c..1077
    let scene0b = api.scene_get_1058_0641(0); // asm 107a..1081
    api.put_word(at(this, 0x30), scene0b.off); // asm 108b..108e
    api.put_word(at(this, 0x32), scene0b.seg); // asm 1087..108a
    if api.get_dword(at(this, 0x30)) == 0 {
        api.nil_raise_10e0_1963(Far { off: 0x29bf, seg: DGROUP }); // asm 109a..10a3
    }
    api.put_byte(at(this, 0x83), 0); // asm 10a9..10ae
    api.put_dword(at(this, 0xb6), 0xffff_ffff); // asm 10c3..10d1
    api.put_dword(at(this, 0xb2), 0xffff_ffff); // asm 10d2..10dc
    api.put_byte(at(this, 0x91), 0); // asm 10de..10e3
    api.put_byte(at(this, 0xbb), 0); // asm 10e7..10ec
    api.put_byte(at(this, 0x92), 1); // asm 10f0..10f5
    api.put_byte(at(this, 0x95), 1); // asm 10f9..10fe
    api.flush_1158_2daa(this); // asm 10ff..110a
}

/// `FUN_1138_111d` — the scene teardown (decomp line 22514; asm
/// 1138:111d..0x11d8): for i in 0..[this+0xc] (dword, asm
/// 1141..1179): `list_entry_0ec1(this+8, i)` [1162] →
/// `token_drop_1148(e)` [1166]; `scatter_1998([this+0x66] far)`
/// [1186]; for j in 0..[this+0x54] (asm 118e..11d0):
/// `list_entry_0ec1(this+0x50, j)` [11ae] → `actor_drop_190f(e)`
/// [11bd].
pub fn FUN_1138_111d(api: &mut dyn Seg1138Api, this: Far) {
    api.stack_probe_1000_4106(0xc); // mov ax,0xc (asm 1127..112e)
    let mut i: u32 = 0;
    while i < api.get_dword(at(this, 0xc)) {
        let e = api.list_entry_10b8_0ec1(at(this, 8), i); // asm 1141..1162
        api.token_drop_1058_1148(e); // asm 1157..1166
        i += 1; // asm 1169..116e
    }
    let scene66 = api.far_field(this, 0x66); // asm 117b..1185
    api.scatter_1038_1998(scene66); // asm 1186..118b
    let mut j: u32 = 0;
    while j < api.get_dword(at(this, 0x54)) {
        let e = api.list_entry_10b8_0ec1(at(this, 0x50), j); // asm 1198..11b3
        api.actor_drop_1038_190f(e); // asm 11b6..11c0
        j += 1; // asm 11c0..11c5
    }
}

/// `FUN_1138_1213` — the default-scene loader (decomp line 22550; asm
/// 1138:1213..0x1394). Frame 0x42, try install (asm 1227..1231).
/// 1. count = scene_count_066b() [1236]; for i in 0..count (asm
///    123e..12c9): scene = scene_get_0641(i) [1244];
///    list_insert_095b(this+8, scene) [1262]; buf = malloc(0x36)
///    [126c]; non-null → importer_049e(buf) [1289] + tally −2;
///    list_insert_095b(this+0x18, buf) [12c3].
/// 2. scene0 = scene_get_0641(0) [12d4] → [this+0x60] = scene0
///    [12da..12e1]; v = far[this+0x60] [12e2..12ec];
///    list_insert_095b(this+0x50, v) [1302].
/// 3. sub_ctor_0315(ss:[bp-0x12]) [1315]; scatter_091e(this) [1323];
///    scene0b = scene_get_0641(0) [132d] → [this+0x30] = scene0b; == 0
///    → nil_raise_1963(DGROUP:0x29df) [134f]; byte stores [this+0x91]=0
///    [1355], [this+0xbb]=0 [135e], [this+0x92]=1 [1367], [this+0x91]=0
///    AGAIN [1370] (asm-verified double store); teardown_0039(2,
///    script) [1382].
pub fn FUN_1138_1213(api: &mut dyn Seg1138Api, this: Far) {
    api.stack_probe_1000_4106(0x42); // mov ax,0x42 (asm 121d..1224)
    api.try_install_11b0_0000(DGROUP, Far { off: 0, seg: 0 }); // asm 1227..1231
    let count = api.scene_count_1058_066b(); // asm 1232..1237
    let mut i: u16 = 0;
    while i < count {
        let scene = api.scene_get_1058_0641(i); // asm 123e..1244
        api.list_insert_1020_095b(at(this, 8), scene); // asm 124d..1262
        let buf = api.alloc_1000_402a(0x36); // asm 1265..126c
        if buf != Far::NULL {
            api.importer_1100_049e(buf); // asm 127e..1289
            api.bump_instance_tally(-2); // asm 128c..1292
        }
        api.list_insert_1020_095b(at(this, 0x18), buf); // asm 12ae..12c3
        i += 1; // asm 12c6
    }
    let scene0 = api.scene_get_1058_0641(0); // asm 12cd..12d4
    api.put_word(at(this, 0x60), scene0.off); // asm 12de..12e1
    api.put_word(at(this, 0x62), scene0.seg); // asm 12da..12dd
    let v = api.far_field(this, 0x60); // asm 12e2..12ec
    api.list_insert_1020_095b(at(this, 0x50), v); // asm 12ee..1303
    let script = local(0x12);
    api.sub_ctor_1088_0315(Far::NULL, script); // asm 1306..1315
    api.scatter_1150_091e(this); // asm 1318..1323
    let scene0b = api.scene_get_1058_0641(0); // asm 1326..132d
    api.put_word(at(this, 0x30), scene0b.off); // asm 1337..133a
    api.put_word(at(this, 0x32), scene0b.seg); // asm 1333..1336
    if api.get_dword(at(this, 0x30)) == 0 {
        api.nil_raise_10e0_1963(Far { off: 0x29df, seg: DGROUP }); // asm 1346..134f
    }
    api.put_byte(at(this, 0x91), 0); // asm 1355..135a
    api.put_byte(at(this, 0xbb), 0); // asm 135e..1363
    api.put_byte(at(this, 0x92), 1); // asm 1367..136c
    api.put_byte(at(this, 0x91), 0); // asm 1370..1375 (second store)
    api.teardown_1088_0039(2, script); // asm 1376..1382
}

/// `FUN_1138_1b6c` — the scene-id probe (decomp line 22897; asm
/// 1138:1b6c..0x1baf): `probe_0b95(this)` → al [1b88]; returns
/// `(al == kind) && ([this+0x17] != 0)` (asm 1b8b..1ba8; the decomp's
/// render matches exactly).
pub fn FUN_1138_1b6c(api: &mut dyn Seg1138Api, this: Far, kind: u8) -> u16 {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 1b76..1b7c)
    let id = api.probe_1058_0b95(this); // asm 1b7d..1b88
    if id == kind && api.get_word(at(this, 0x17)) != 0 {
        1 // asm 1b9a..1b9d
    } else {
        0 // asm 1b9f..1baa
    }
}

/// `FUN_1138_25e6` — the theater-on toggle (decomp line 22963; asm
/// 1138:25e6..0x260c): `table_slot_294([0x4f0c] far)` [2600];
/// `[this+0xbc] = 1` [2603].
pub fn FUN_1138_25e6(api: &mut dyn Seg1138Api, this: Far) {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 25f0..25f7)
    api.table_slot_294(api.dgroup_far(0x4f0c)); // asm 25f7..25fb
    api.put_byte(at(this, 0xbc), 1); // asm 2600..2608
}

/// `FUN_1138_260d` — the theater-off toggle (decomp line 22981; asm
/// 1138:260d..0x2633): `table_slot_290([0x4f0c] far)` [2627];
/// `[this+0xbc] = 0` [262a].
pub fn FUN_1138_260d(api: &mut dyn Seg1138Api, this: Far) {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 2617..261e)
    api.table_slot_290(api.dgroup_far(0x4f0c)); // asm 261e..2622
    api.put_byte(at(this, 0xbc), 0); // asm 2627..262f
}

// ===========================================================================
// SECTION seg-1148 — the show-file layer
// (MAIN16 entry 46, file 0x63600, len 0x3ece)
// ===========================================================================

/// The exact-push-shape host surface for the seg-1148 bodies (house
/// law; asm cite per method).
pub trait Seg1148Api {
    // ---- far memory + events ----
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;
    fn get_byte(&self, p: Far) -> u8;
    fn dgroup_word(&self, off: u16) -> u16;
    fn stack_probe_1000_4106(&mut self, ax: u16);
    /// `mov ax,<sel>; mov bx,<handler>; lcall 11b0:0000` — the 3xxx
    /// band's installs patch ax with the 1148 selector and bx with the
    /// in-segment handler: 3051→1148:0x303b, 3544→1148:0x352e,
    /// 391e→1148:0x3908 (kind-2/kind-5 fixups at 0x3064/0x3559/0x3931).
    fn try_install_11b0_0000(&mut self, ds: u16, handler: Far);
    fn bump_instance_tally(&mut self, delta: i32);
    /// `[base+off]` as a Far.
    fn far_field(&self, base: Far, off: u16) -> Far {
        Far { off: self.get_word(at(base, off)), seg: self.get_word(at(base, off + 2)) }
    }

    // ---- imports ----
    /// `push <bytes>; lcall 1000:402a` (asm 3090..3097 site 0x3097 in
    /// 3051 — fixup 0x3093; landed twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push dword bytes; lcall 1000:4080` — the 32-bit-size malloc
    /// (asm 35a8..35ae site 0x35ae in 3544 — fixup 0x35aa; landed twin
    /// crate::seg1000::FUN_1000_4080).
    fn alloc_1000_4080(&mut self, bytes: u32) -> Far;
    /// `push hi; push lo; lcall 1000:3fa4` — the far-heap free (asm
    /// 383d..3848 site 0x3848 in 3544 — fixup 0x3844; landed twin
    /// crate::seg1000::FUN_1000_3fa4).
    fn free_1000_3fa4(&mut self, block: Far);
    /// `push 0; push hi; push lo; lcall 11b0:030b` — the registry
    /// release, ax = the size word (asm 385a..3867 site 0x3867 in 3544,
    /// 3afb..3b03 site 0x3b03 in 391e — fixups 0x3863/0x3b04; landed
    /// twin crate::seg1190_11b0::registry_release_030b models (mem,
    /// obj, i); THIS site is the raw push pair).
    fn registry_release_11b0_030b(&mut self, obj: Far, i: u16) -> u16;
    /// `push ds; push 0x2b40; lcall 1190:06a4` (asm 36ae..36b7 site
    /// 0x36b7 in 3544 — fixup 0x36b3; landed twin
    /// crate::seg1190_11b0::report_06a4 is the unit body; THIS site
    /// carries the pushed msg far).
    fn raise_1190_06a4(&mut self, msg: Far);
    /// `push ds; push <msg>; lcall 10e0:1963` — the nil raise (asm
    /// 36b9..36bd site 0x36bd msg 0x2b60, 3730..3739 site 0x3739 msg
    /// 0x2b81, 3798..379c site 0x379c msg 0x2bb0, 380d..3816 site
    /// 0x3811 msg 0x2bdf in 3544; decomp FUN_10e0_1963).
    fn nil_raise_10e0_1963(&mut self, msg: Far);
    /// `push hi; push lo; lcall 1158:2a1c` — the show-token probe (asm
    /// 1354..135f site 0x135f in 133e; decomp FUN_1158_2a1c; al).
    fn probe_1158_2a1c(&mut self, this: Far) -> u8;
    /// `push ss:[&scratch]; push ss:[&result]; push hi; push lo; push
    /// cs; call 3be5` — the show-paths reader (NEAR call, 12-byte
    /// clean; asm 138b..13a0 site 0x13a0 in 133e (args &ss:[bp-0xa]
    /// then &ss:[bp-0xe]), 16ce..16e3 site 0x16e3 and 1723..1738 site
    /// 0x1738 in 169b (&ss:[bp-0xa] then &ss:[bp-6]), 19a0..19b5 site
    /// 0x19b5 in 196e (&ss:[bp-0xc] then &ss:[bp-8]); decomp
    /// FUN_1148_3be5 line 27191). `result` is the slot whose dword the
    /// callers consume (133e's token = [bp-0xe], 169b/196e's b =
    /// [bp-6]/[bp-8]).
    fn paths_1148_3be5(&mut self, this: Far, scratch: Far, result: Far);
    /// `push key(dword); push rec.hi; push rec.lo; lcall es:[bx+0x24]`
    /// — the record vtable probe (asm 13e1..13f5 site 0x13f5 in 133e,
    /// 3d23..3d37 site 0x3d37 in 3ca1; decomp `(*pcVar3)()`; al).
    fn vcall_slot24(&mut self, key: u32, rec: Far) -> u8;
    /// `push ss:[&out]; push −1(dword); push key(dword); push hi(+0x68);
    /// push lo(+0x66); lcall 1008:1165` — the keyed finder (asm
    /// 13ab..13c7 site 0x13c7 in 133e, 16 bytes — fixup 0x13c3; decomp
    /// FUN_1008_1165).
    fn find_1008_1165(&mut self, this: Far, key: u32, mode: i16, out: Far) -> Far;
    /// `push 0,0,0(words); push w3(dword); push w2(dword); push
    /// w1(dword); push hi(+0x68); push lo(+0x66); lcall 1008:0d71` —
    /// the script apply (asm 16e6..1712 site 0x1712 in 169b — 28 bytes,
    /// fixup 0x170e; 19cc..19f1 site 0x19f1 and 1a54..1a79 site 0x1a79
    /// in 196e; decomp FUN_1008_0d71). 169b passes
    /// (dword[scene+8], out_b, out_a); 196e passes (ds:0x2af4/0x2af8
    /// far packed as one dword, b, b) — see Corrections.
    fn apply_1008_0d71(&mut self, this: Far, w1: u32, w2: u32, w3: u32);
    /// `push cs; call 3b9d` — the record move (NEAR, 12-byte clean; asm
    /// 173b..174e site 0x174e in 169b, 1ace..1ae5 site 0x1ae5 in 196e;
    /// decomp FUN_1148_3b9d line 27174).
    fn move_1148_3b9d(&mut self, this: Far, from: u32, to: u32);
    /// `push 0(word); push scene.hi(+0xc); push scene.lo(+0xa); push
    /// word [0x4f4e]; push word [0x4f4c]; lcall 1188:1941` — the file
    /// open (asm 175d..1772 site 0x1772 in 169b, 10 bytes — fixup
    /// 0x176e; decomp FUN_1188_1941). Stack layout: arg1 = ds:[0x4f4c],
    /// arg2 = ds:[0x4f4e], arg3/4 = the scene far, arg5 = 0.
    fn open_1188_1941(&mut self, sel4c: u16, sel4e: u16, scene_lo: u16, scene_hi: u16, zero: u16);
    /// `push cs; call 3d8d` — the file closer (NEAR, 12-byte clean; asm
    /// 177b..178c site 0x178c in 169b; decomp FUN_1148_3d8d line 27342).
    fn closer_1148_3d8d(&mut self, this: Far, a: i32, b: i32);
    /// `push f(word); push hi(tok+2); push lo(tok); push kind(dword);
    /// push hi; push lo; push cs; call 1b16` — the EventToken ctor
    /// (NEAR, 14-byte clean; asm 1984..199d site 0x199d in 196e;
    /// landed: hwh_logic::shot's op-18 EventToken per PROGRESS row
    /// 124).
    fn ctor_1148_1b16(&mut self, this: Far, kind: u32, tok: Far, f: u8);
    /// `push cs; call 33a6` — Show::insertTokenGeneral (NEAR, 12-byte
    /// clean; asm 19fc..1a11 site 0x1a11 and 1a80..1a95 site 0x1a95 in
    /// 196e, 30d4..30e8 site 0x30e8 in 3051; landed
    /// hwh_logic::dispatch::insert_token_general per PROGRESS row 129).
    fn insert_1148_33a6(&mut self, this: Far, token: Far, idx: u32);
    /// `push idx(dword); push hi; push lo; lcall 1158:11fa` (asm
    /// 1aa4..1abd site 0x1abd in 196e, 12 bytes — fixup 0x1ab9; decomp
    /// FUN_1158_11fa).
    fn import_1158_11fa(&mut self, this: Far, token: Far, idx: u32);
    /// `push key(word); push hi; push lo; lcall 1168:025c` — the scene
    /// slot ctor (asm 30a9..30b7 site 0x30b7 in 3051, 6 bytes — fixup
    /// 0x30b3; landed twin crate::seg_tails_c::FUN_1168_025c models
    /// (slot, key); THIS site pushes key first).
    fn scene_ctor_1168_025c(&mut self, slot: Far, key: u16) -> Far;
    /// `push hi; push lo; lcall 1158:025c` — the scene detach (asm
    /// 30eb..30f6 site 0x30f6 in 3051 — fixup 0x30f2; decomp
    /// FUN_1158_025c).
    fn detach_1158_025c(&mut self, this: Far);
    /// `push dword idx; push hi; push (lo+0x54); lcall 10b8:0ec1` — the
    /// RefArrayBase load (asm 366a..367d site 0x367d in 3544 — fixup
    /// 0x3679).
    fn arr_entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far;
    /// `push key.hi; push key.lo; push hi; push (lo+8); lcall
    /// 1088:00dd` — the keyed slot probe (asm 3680..3691 site 0x3691,
    /// 36e9..36f8 site 0x36f8, 3716..371f site 0x371f, 374b..3760 site
    /// 0x3760, 3775..3782 site 0x3782, 37b8..37c2 site 0x37c2,
    /// 37df..37e9 site 0x37e9 in 3544 — fixups 0x368d/0x36f4/0x371b/
    /// 0x375c/0x3783/0x37c3/0x37ea; ax = slot or −1).
    fn probe_1088_00dd(&mut self, arr: Far, key: Far) -> i16;
    /// `push flag(word); push rec.hi; push rec.lo; lcall 1048:091d` —
    /// the flag-byte setter (asm 37fc..3808 site 0x3808 in 3544's kind-7
    /// leg — fixup 0x3804; decomp main16_raw.c FUN_1048_091d).
    fn flag_set_1048_091d(&mut self, rec: Far, flag: u8);
    /// `push hi(+0x68); push lo(+0x66); push −1(dword); push 0(dword);
    /// push −1(dword); lcall 1008:119e` — the staged-list open (asm
    /// 35c5..35de site 0x35de in 3544 and 396b..3984 site 0x3984 in
    /// 391e, 16 bytes — fixups 0x35da/0x3980; decomp FUN_1008_119e).
    fn find_1008_119e(&mut self, this: Far, a: i32, b: i32, c: i32) -> Far;
    /// `push list.hi; push list.lo; lcall es:[bx+4]` — first record
    /// (asm 3603..3613 site 0x3613 in 3544, 398d..399d site 0x399d in
    /// 391e; decomp `(*pcVar3)()`).
    fn lst_head_slot4(&mut self, list: Far) -> Far;
    /// `push list.hi; push list.lo; lcall es:[bx+8]` — next record
    /// (asm 381b..382b site 0x3827 in 3544, 39cc..39dc site 0x39d8 in
    /// 391e; decomp `(*pcVar3)()`).
    fn lst_next_slot8(&mut self, list: Far) -> Far;
    /// `push list.hi; push list.lo; lcall es:[bx+0x10]` — the walk
    /// index (asm 39a6..39b6 site 0x39b2, 39f1..3a0a site 0x3a01,
    /// 3ac3..3ad3 site 0x3acf in 391e; decomp `(*pcVar3)()`).
    fn lst_index_slot10(&mut self, list: Far) -> u32;
    /// `push who.hi; push who.lo; push it.hi; push it.lo; lcall
    /// es:[bx+0x48]` — the entry test (asm 3a17..3a2d site 0x3a2d in
    /// 391e; decomp `(*pcVar3)()`; al).
    fn lst_test_slot48(&mut self, who: Far, it: Far) -> u8;
    /// `lcall es:[bx+0x34]` on the entry vtable (asm 3a46..3a56 site
    /// 0x3a56 in 391e; decomp `(*pcVar3)()`).
    fn lst_vcall_slot34(&mut self, it: Far);
    /// `push mode; push list.hi; push list.lo; lcall es:[bx]` — the
    /// list dtor through slot 0 (asm 3879..388a site 0x388a in 3544,
    /// 3b15..3b2b site 0x3b28 in 391e; decomp `(*pcVar3)()`).
    fn lst_vt0_dtor(&mut self, list: Far, mode: u16);
    /// `push key(dword); push hi; push lo; lcall 1190:1be4` (asm
    /// 3a34..3a43 site 0x3a43 in 391e — fixup 0x3a3f; landed twin
    /// crate::seg1190_11b0::delete_index_1be4).
    fn delete_1190_1be4(&mut self, this: Far, key: u32);
    /// `push cs; call 3b4b` — the entry insert (NEAR, 12-byte clean;
    /// asm 3a59..3a6e site 0x3a6e in 391e; decomp FUN_1148_3b4b line
    /// 27150).
    fn insert_1148_3b4b(&mut self, this: Far, it: Far, key: u32);
    /// `push ss:[&out]; push −1(dword); push idx+1(dword); push hi;
    /// push lo; push cs; call 3c46` — the indexed walk (NEAR, 16-byte
    /// clean; asm 3cef..3d09 site 0x3d09 in 3ca1; decomp FUN_1148_3c46
    /// line 27217).
    fn walk_1148_3c46(&mut self, this: Far, idx: u32, sentinel: i32, out: Far) -> Far;
    /// `push −1(dword); push hi; push lo; near call 0x133e` — this
    /// segment's own probe body (asm 16b3..16c0 site 0x16c0 in 169b,
    /// 306e..307b site 0x307b in 3051, 8 bytes each; ported HERE —
    /// same-segment call sites re-enter the ported body, seg_tails_c
    /// 0304→0697 precedent).
    fn self_probe_133e(&mut self, this: Far) -> u8;
    /// `push word key; push rec.hi; push rec.lo; lcall 1138:25e6` — the
    /// cross-section theater-on (asm 3592..359d site 0x359d in 3544 —
    /// fixup 0x3599 → 1138:25e6; ported in THIS module as
    /// [`FUN_1138_25e6`]; the fixture routes the log through the same
    /// shape the 1138 body produces).
    fn theater_on_1138_25e6(&mut self, this: Far);
    /// `lcall 1138:260d` — the cross-section theater-off (asm
    /// 38ad..38be site 0x38be in 3544 — fixup 0x38ba → 1138:260d;
    /// ported in THIS module as [`FUN_1138_260d`]).
    fn theater_off_1138_260d(&mut self, this: Far);
}

/// `FUN_1148_133e` — the show-token probe (decomp line 24338; asm
/// 1148:133e..0x140f). Frame 0x12.
/// 1. flag = probe_2a1c(this) != 0 (asm 1354..1364 site 0x135f; decomp
///    FUN_1158_2a1c).
/// 2. token == −1 (dword, asm 136a): `[this+0xbb] != 0` → token =
///    dword[this+0x9e] (asm 137c..1389); else paths_3be5(this, &scratch
///    = ss:[bp-0xa], &result = ss:[bp-0xe]) [13a0] and token = result
///    (asm 13a3..13aa).
/// 3. rec = find_1165(this66, token, −1, &out = ss:[bp-6]) [13c7];
///    rec != 0 && token == out (asm 13d0..13df) → flag =
///    (vcall_slot24(token, rec) == 0) (asm 13e1..1405).
/// 4. return flag (asm 1406).
pub fn FUN_1148_133e(api: &mut dyn Seg1148Api, this: Far, token_in: u32) -> u8 {
    api.stack_probe_1000_4106(0x12); // mov ax,0x12 (asm 1348..134f)
    let mut flag: u8 = 0; // asm 1350..1353
    if api.probe_1158_2a1c(this) != 0 {
        flag = 1; // asm 1366..1369
    }
    let mut token = token_in;
    if token == 0xffff_ffff {
        if api.get_byte(at(this, 0xbb)) != 0 {
            token = api.get_dword(at(this, 0x9e)); // asm 137f..1389
        } else {
            let scratch = local(0xa);
            let result = local(0xe);
            api.paths_1148_3be5(this, scratch, result); // asm 138b..13a0
            token = api.get_dword(result); // asm 13a3..13aa
        }
    }
    let out = local(6);
    let rec = api.find_1008_1165(this, token, -1, out); // asm 13ab..13c7
    if rec != Far::NULL && token == api.get_dword(out) {
        let ok = api.vcall_slot24(token, rec); // asm 13e1..13f5
        flag = if ok == 0 { 1 } else { 0 }; // asm 13f8..1403
    }
    flag // asm 1406..1408
}

/// `FUN_1148_169b` — the scene-intent recorder (decomp line 24517; asm
/// 1148:169b..0x1795). Frame 0xc. `flag_e` = [bp+0xe] (the move leg),
/// `flag_10` = [bp+0x10] (early exit + closer).
/// 1. flag_10 == 0 → self_probe_133e(this, −1) [16c0]; nonzero →
///    return (asm 16c3..16cd).
/// 2. paths_3be5(this, &scratch = ss:[bp-0xa], &result = ss:[bp-6])
///    [16e3]; apply_0d71(this66, dword[scene+8], out_b, out_a, 0,0,0)
///    [1712] (push order 16ef/16f3: [bp-0xa] then [bp-6] then scene+8).
/// 3. flag_e != 0 (asm 1715): tmp = result (asm 171b..171f [bp-0xe] =
///    [bp-6]); paths_3be5 again [1738]; move_3b9d(this, tmp, result2)
///    [174e].
/// 4. byte[[scene+0x60] + 0x14] = 1 (asm 1751..1758).
/// 5. open_1941(0, w1, w2, [0x4f4e], [0x4f4c]) [1772].
/// 6. flag_10 == 0 → closer_3d8d(this, −1, −1) [178c].
pub fn FUN_1148_169b(api: &mut dyn Seg1148Api, this: Far, scene: Far, flag_e: u8, flag_10: u8) {
    api.stack_probe_1000_4106(0xc); // mov ax,0xc (asm 16a5..16ac)
    if flag_10 == 0 {
        let hit = api.self_probe_133e(this); // asm 16b3..16c0
        if hit != 0 {
            return; // asm 16c3..16cd
        }
    }
    let scratch = local(0xa);
    let result = local(6);
    api.paths_1148_3be5(this, scratch, result); // asm 16ce..16e3
    let scene8 = api.get_dword(at(scene, 8)); // asm 16f7..16fe
    let out_a = api.get_dword(scratch); // asm 16ef..16f2
    let out_b = api.get_dword(result); // asm 16f3..16f6
    api.apply_1008_0d71(this, scene8, out_b, out_a); // asm 16e6..1712
    if flag_e != 0 {
        let tmp = out_b; // asm 171b..171f ([bp-0xe] = [bp-6])
        api.paths_1148_3be5(this, scratch, result); // asm 1723..1738
        let result2 = api.get_dword(result); // asm 173b..173e
        api.move_1148_3b9d(this, tmp, result2); // asm 173f..174e
    }
    let rec = api.far_field(scene, 0x60); // asm 1751..1754
    api.put_byte(at(rec, 0x14), 1); // asm 1758
    api.open_1188_1941(api.dgroup_word(0x4f4c), api.dgroup_word(0x4f4e), scene.off, scene.seg, 0); // asm 175d..1772
    if flag_10 == 0 {
        api.closer_1148_3d8d(this, -1, -1); // asm 177b..178c
    }
}

/// `FUN_1148_196e` — the editor-record event creation (decomp line
/// 24728; asm 1148:196e..0x1af1). Frame 0xa. Args: this, kind (dword),
/// tokA/tokB/tokC (fars), f1a = [bp+0x1a] (the kind-leg gate), f1c =
/// [bp+0x1c] (the ctor flag byte — the decomp's `[esp+0x1a]` render).
/// Returns the [bp-3] flag.
/// 1. ctor_1b16(this, kind, tokC, f1c) [199d].
/// 2. paths_3be5(this, &scratch = ss:[bp-0xc], &result = ss:[bp-8])
///    [19b5].
/// 3. f1a != 0 (asm 19b8): kind ∈ {7, 0x12} → apply_0d71(this66,
///    ds:0x2af4, b, b) [19f1]; b += 1; a += 1 (asm 19f4..19fa).
///    insert_33a6(this, tokA, b) [1a11]; a += 1 [1a14].
/// 4. tokB != 0 (asm 1a1a): bound = b + (kind == 7 ? 3 : 2) (asm
///    1a23..1a3c); bound < a (signed, asm 1a3c..1a47) → flag = 1
///    [1a49]; kind == 7 → apply_0d71(this66, ds:0x2af8, a, a) [1a79];
///    a += 1 [1a7c]; insert_33a6(this, tokB, a) [1a95]; a += 1 [1a98];
///    else (asm 1a9e): f1a != 0 → import_11fa(this, tokA, b+1) [1abd].
/// 5. a − 2 > b (signed, asm 1ac0..1acc) → move_3b9d(this, b+1, a)
///    [1ae5]. Return flag (asm 1ae8).
pub fn FUN_1148_196e(
    api: &mut dyn Seg1148Api,
    this: Far,
    kind: u32,
    tok_a: Far,
    tok_b: Far,
    tok_c: Far,
    f1a: u8,
    f1c: u8,
) -> u8 {
    api.stack_probe_1000_4106(0xa); // mov ax,0xa (asm 1978..197f)
    let mut flag: u8 = 0; // asm 1980..1983
    api.ctor_1148_1b16(this, kind, tok_c, f1c); // asm 1984..199d
    let scratch = local(0xc);
    let result = local(8);
    api.paths_1148_3be5(this, scratch, result); // asm 19a0..19b5
    let mut b = api.get_dword(result); // asm [bp-8]
    let mut a = api.get_dword(scratch); // asm [bp-0xc]
    if f1a != 0 {
        if kind == 7 || kind == 0x12 {
            let msg = ((DGROUP as u32) << 16) | 0x2af4; // asm 19dd..19e0
            api.apply_1008_0d71(this, msg, b, b); // asm 19cc..19f1
            b = b.wrapping_add(1); // asm 19f4..19f7
            a = a.wrapping_add(1); // asm 19f8..19fa
        }
        api.insert_1148_33a6(this, tok_a, b); // asm 19fc..1a11
        a = a.wrapping_add(1); // asm 1a14..1a16
    }
    if tok_b != Far::NULL {
        let bound = b.wrapping_add(if kind == 7 { 3 } else { 2 }); // asm 1a23..1a3c
        if (bound as i32) < (a as i32) {
            flag = 1; // asm 1a49..1a4c
            if kind == 7 {
                let msg = ((DGROUP as u32) << 16) | 0x2af8; // asm 1a65..1a68
                api.apply_1008_0d71(this, msg, a, a); // asm 1a54..1a79
                a = a.wrapping_add(1); // asm 1a7c..1a7e
            }
            api.insert_1148_33a6(this, tok_b, a); // asm 1a80..1a95
            a = a.wrapping_add(1); // asm 1a98..1a9a
        } else if f1a != 0 {
            api.import_1158_11fa(this, tok_a, b.wrapping_add(1)); // asm 1aa4..1abd
        }
    }
    if (a.wrapping_sub(2) as i32) > (b as i32) {
        api.move_1148_3b9d(this, b.wrapping_add(1), a); // asm 1ace..1ae5
    }
    flag // asm 1ae8..1aea
}

/// `FUN_1148_3051` — the scene hot-swap (decomp line 26401; asm
/// 1148:3051..0x3106). Frame 0x26, try handler 1148:0x303b (asm
/// 3063..306d).
/// 1. self_probe_133e(this, −1) [307b]; nonzero → return (asm
///    307e..308f).
/// 2. allocated = malloc(0x56) [3097]; non-null → rec =
///    scene_ctor_168_025c(allocated, key) [30b7] + tally −0x11 (asm
///    30ba..30c0).
/// 3. insert_33a6(this, rec, −1) [30e8]; detach_158_025c(this) [30f6].
pub fn FUN_1148_3051(api: &mut dyn Seg1148Api, this: Far, key: u16) {
    api.stack_probe_1000_4106(0x26); // mov ax,0x26 (asm 305b..3062)
    api.try_install_11b0_0000(SEG_1148, Far { off: 0x303b, seg: SEG_1148 }); // asm 3063..306d
    let hit = api.self_probe_133e(this); // asm 306e..307b
    if hit != 0 {
        return; // asm 307e..308f
    }
    let mut rec = Far::NULL;
    let allocated = api.alloc_1000_402a(0x56); // asm 3090..3097
    if allocated != Far::NULL {
        rec = api.scene_ctor_1168_025c(allocated, key); // asm 30a9..30b7
        api.bump_instance_tally(-0x11); // asm 30ba..30c0
    }
    api.insert_1148_33a6(this, rec, 0xffff_ffff); // asm 30d4..30e8
    api.detach_1158_025c(this); // asm 30eb..30f6
}

/// `FUN_1148_3544` — the staged-delta replay (decomp line 26708; asm
/// 1148:3544..0x38db). Frame 0x40, try handler 1148:0x352e (asm
/// 3558..3562).
/// 1. [this+0x83] (dirty) == 0 → return (asm 3563..357d; the
///    [bp-0x24] spill-store is unmodeled).
/// 2. [this+0x83] = 0 [3581]; saved = [this+0xbc] [358a];
///    theater_on_1138_25e6(this) [359d]; flags = alloc_4080(dword
///    [this+0xc]) [35ae]; count = [this+0xc] [35b7]; list =
///    find_119e(this66, −1, 0, −1) [35de]; flags[0..count] = 0
///    [35eb..3601]; rec = lst_head_slot4(list) [3613].
/// 3. LOOP (asm 3616): rec != 0 → kind = dword[rec+4] [3619]; dispatch
///    on cs:0x38dc {3, 7, 0xf, 0x10, 0x12}:
///    * kind 3/0xf → leg 0x373f: key = far[rec+0x44]; probe_00dd ==
///      −1 → nil_raise(0x2bb0) [379c]; else probe again →
///      flags[idx] = 1 [3792].
///    * kind 7 → leg 0x37a6: probe; == −1 → nil_raise(0x2bdf) [3811];
///      else flags[probe] → flag_set_1048_091d(rec, byte) [3808].
///    * kind 0x10 → leg 0x36d7: probe; == −1 → nil_raise(0x2b81)
///      [3739]; else flags[probe] = 0 [372a].
///    * kind 0x12 → leg 0x3642: clear flags[0..count] [3646..365c];
///      for si in 0..dword[rec+0x58]: e = arr_entry_0ec1(rec+0x54, si)
///      [367d]; hit = probe_00dd(this+8, e) [3691]; hit != −1 →
///      flags[hit] = 1 [36a0]; then (movsx si) > count →
///      raise_06a4(DGROUP:0x2b40) [36b7] else nil_raise(0x2b60) [36bd].
///    * not found → next (asm 3637). All legs converge on the shared
///      next-fetch (asm 381b): rec = lst_next_slot8(list) [3827]; rec
///      != 0 → LOOP.
/// 4. EXIT (asm 383d): free_3fa4(flags) [3848]; list != 0 →
///    registry_release_030b(list, 0) [3867] + tally += ax; vt0(3,
///    list) [388a]; insert_391e(this, NULL) [38aa]; saved == 0 →
///    theater_off_1138_260d(this) [38be]; [this+0xbc] = saved [38c7].
pub fn FUN_1148_3544(api: &mut dyn Seg1148Api, this: Far) {
    api.stack_probe_1000_4106(0x40); // mov ax,0x40 (asm 354e..3555)
    api.try_install_11b0_0000(SEG_1148, Far { off: 0x352e, seg: SEG_1148 }); // asm 3556..3562
    if api.get_byte(at(this, 0x83)) == 0 {
        return; // asm 356c..357d
    }
    api.put_byte(at(this, 0x83), 0); // asm 357e..3586
    let saved = api.get_byte(at(this, 0xbc)); // asm 3587..3590
    api.theater_on_1138_25e6(this); // asm 3592..359d
    let flags = api.alloc_1000_4080(api.get_dword(at(this, 0xc)) as u32); // asm 35a0..35ae
    let count = api.get_dword(at(this, 0xc)); // asm 35b7..35c2
    let list = api.find_1008_119e(this, -1, 0, -1); // asm 35c5..35de
    let mut si: u32 = 0;
    while (si as i32) < (count as i32) {
        api.put_byte(at(flags, si as u16), 0); // asm 35eb..35f4
        si += 1; // asm 35f4
    }
    let mut rec = api.lst_head_slot4(list); // asm 3603..3613
    loop {
        if rec == Far::NULL {
            break; // asm 3834..3839
        }
        let kind = api.get_dword(at(rec, 4)); // asm 3616..3621
        match kind {
            3 | 0xf => {
                // leg 0x373f (asm 373f..37a4)
                let key = api.far_field(rec, 0x44); // asm 373f..3749
                if api.probe_1088_00dd(at(this, 8), key) == -1 {
                    // asm 376c..3771
                    api.nil_raise_10e0_1963(Far { off: 0x2bb0, seg: DGROUP }); // asm 3798..379c
                } else {
                    let idx = api.probe_1088_00dd(at(this, 8), key); // asm 3772..3782
                    api.put_byte(at(flags, idx as u16), 1); // asm 378a..3792
                }
            }
            7 => {
                // leg 0x37a6 (asm 37a6..3819)
                let key = api.far_field(rec, 0x44); // asm 37a6..37b0
                if api.probe_1088_00dd(at(this, 8), key) == -1 {
                    // asm 37d3..37d7
                    api.nil_raise_10e0_1963(Far { off: 0x2bdf, seg: DGROUP }); // asm 380d..3816
                } else {
                    let idx = api.probe_1088_00dd(at(this, 8), key); // asm 37d9..37e9
                    let byte = api.get_byte(at(flags, idx as u16)); // asm 37f9..37fb
                    api.flag_set_1048_091d(rec, byte); // asm 37fc..3808
                }
            }
            0x10 => {
                // leg 0x36d7 (asm 36d7..373c)
                let key = api.far_field(rec, 0x44); // asm 36d7..36e1
                if api.probe_1088_00dd(at(this, 8), key) == -1 {
                    // asm 3704..3708
                    api.nil_raise_10e0_1963(Far { off: 0x2b81, seg: DGROUP }); // asm 3730..3739
                } else {
                    let idx = api.probe_1088_00dd(at(this, 8), key); // asm 370a..371f
                    api.put_byte(at(flags, idx as u16), 0); // asm 3722..372b
                }
            }
            0x12 => {
                // leg 0x3642 (asm 3642..36d4)
                let mut c: u32 = 0;
                while (c as i32) < (count as i32) {
                    api.put_byte(at(flags, c as u16), 0); // asm 3646..365c
                    c += 1; // asm 365f
                }
                let mut si2: u32 = 0; // asm 365e
                while si2 < api.get_dword(at(rec, 0x58)) {
                    let e = api.arr_entry_10b8_0ec1(at(rec, 0x54), si2); // asm 366a..367d
                    let hit = api.probe_1088_00dd(at(this, 8), e); // asm 3680..3691
                    if hit != -1 {
                        api.put_byte(at(flags, hit as u16), 1); // asm 369b..36a1
                    }
                    if (si2 as i32) > (count as i32) {
                        api.raise_1190_06a4(Far { off: 0x2b40, seg: DGROUP }); // asm 36ae..36b7
                    } else {
                        api.nil_raise_10e0_1963(Far { off: 0x2b60, seg: DGROUP }); // asm 36b9..36bd
                    }
                    si2 += 1; // asm 36c5
                }
            }
            _ => {} // asm 3637: not found → shared next-fetch
        }
        rec = api.lst_next_slot8(list); // asm 381b..382b
    }
    api.free_1000_3fa4(flags); // asm 383d..3848
    if list != Far::NULL {
        let sz = api.registry_release_11b0_030b(list, 0); // asm 385a..3867
        api.bump_instance_tally(sz as i32); // asm 386a..386f (movzx add)
        api.lst_vt0_dtor(list, 3); // asm 3879..388a
    }
    FUN_1148_391e(api, this, Far::NULL); // asm 389c..38aa
    if saved == 0 {
        api.theater_off_1138_260d(this); // asm 38ad..38be
    }
    api.put_byte(at(this, 0xbc), saved); // asm 38c1..38c7
}

/// `FUN_1148_391e` — the staged-list walk (decomp line 26901; asm
/// 1148:391e..0x3b4a). Frame 0x3e, try handler 1148:0x3908 (asm
/// 3930..393a). `who` = [bp+0xa] far (the +0x48 test arg).
/// 1. list = find_119e(this66, −1, 0, −1) [3984] → [bp-0x40].
/// 2. it = lst_head_slot4(list) [399d]; idx = lst_index_slot10(list)
///    [39b2] → [bp-0x34]; it != 0 → nxt = lst_next_slot8(list) [39d8]
///    → [bp-0x30], else [bp-0x30] = 0; it != 0 → last =
///    lst_index_slot10(list) [3a01] → [bp-0x3c], else 0 (asm
///    39bf..3a0d).
/// 3. LOOP (asm 3a10..3ae8): it != 0:
///    * who != 0 → ok = lst_test_slot48(who, it) [3a2d]; ok != 0 →
///      skip the delete leg (asm 3a32 je 0x3a71 inverted: al == 0 →
///      leg).
///    * delete leg (asm 3a34): delete_1be4(this66, idx) [3a43];
///      lst_vcall_slot34(it) [3a56]; insert_3b4b(this, it, idx)
///      [3a6e].
///    * shift (asm 3a71..3adf): it ← nxt, idx ← last; nxt != 0 → nxt' =
///      lst_next_slot8(list) else 0; nxt' != 0 → last' =
///      lst_index_slot10(list) else 0.
/// 4. EXIT (asm 3aec): list != 0 → registry_release_030b(list, 0)
///    [3b03] + tally += ax; vt0(3, list) [3b28]; [bp-0x40] = 0 [3b35].
pub fn FUN_1148_391e(api: &mut dyn Seg1148Api, this: Far, who: Far) {
    api.stack_probe_1000_4106(0x3e); // mov ax,0x3e (asm 3928..392f)
    api.try_install_11b0_0000(SEG_1148, Far { off: 0x3908, seg: SEG_1148 }); // asm 3930..393a
    let list = api.find_1008_119e(this, -1, 0, -1); // asm 396b..3984
    let mut it = api.lst_head_slot4(list); // asm 398d..399d
    let mut idx = api.lst_index_slot10(list); // asm 39a6..39b6
    let mut nxt = if it != Far::NULL { api.lst_next_slot8(list) } else { Far::NULL }; // asm 39bf..39e2
    let mut last = if it != Far::NULL { api.lst_index_slot10(list) } else { 0 }; // asm 39e5..3a0d
    while it != Far::NULL {
        // asm 3ae3..3ae8 loop head
        let mut delete = true;
        if who != Far::NULL {
            let ok = api.lst_test_slot48(who, it); // asm 3a17..3a2d
            delete = ok == 0; // asm 3a30..3a32
        }
        if delete {
            api.delete_1190_1be4(this, idx); // asm 3a34..3a43
            api.lst_vcall_slot34(it); // asm 3a46..3a56
            api.insert_1148_3b4b(this, it, idx); // asm 3a59..3a6e
        }
        // shift (asm 3a71..3adf)
        let it2 = nxt; // asm 3a81..3a88 ([bp-0x28] = [bp-0x30])
        let idx2 = last; // asm 3a89..3a8f ([bp-0x34] = [bp-0x3c])
        let nxt2 = if nxt != Far::NULL { api.lst_next_slot8(list) } else { Far::NULL }; // asm 3a91..3ab4
        let last2 = if nxt2 != Far::NULL { api.lst_index_slot10(list) } else { 0 }; // asm 3ab7..3adf
        it = it2;
        idx = idx2;
        nxt = nxt2;
        last = last2;
    }
    if list != Far::NULL {
        let sz = api.registry_release_11b0_030b(list, 0); // asm 3afb..3b03
        api.bump_instance_tally(sz as i32); // asm 3b0b..3b10
        api.lst_vt0_dtor(list, 3); // asm 3b15..3b2b
    }
}

/// `FUN_1148_3ca1` — the token-window compactor (decomp line 27241; asm
/// 1148:3ca1..0x3d8c). Frame 0x12. `pa`/`pb` point at i32 cells.
/// 1. lo = *pa; hi = *pb (asm 3cb3..3cc5); hi < lo → hi = lo (asm
///    3cc9..3cd7); lo < 0 → return (asm 3cdb..3ce8).
/// 2. flag = 1 [3ce9]; LOOP (asm 3cef): rec = walk_3c46(this, lo + 1,
///    −1, &out = ss:[bp-0x12]) [3d09] → [bp-0x6/-0x4]; rec == 0 ||
///    out != lo (asm 3d12..3d21) → flag = 0 [3d4a]; else al =
///    vcall_slot24(out, rec) [3d37]: al != 0 → flag = 0 [3d3e] else
///    flag = 1 [3d44]; flag != 0 → lo += 1 [3d54]; loop while flag
///    [3d58].
/// 3. hi < lo → hi = lo [3d5e..3d6e]; *pa = lo [3d77]; *pb = hi
///    [3d82].
pub fn FUN_1148_3ca1(api: &mut dyn Seg1148Api, this: Far, pa: Far, pb: Far) {
    api.stack_probe_1000_4106(0x12); // mov ax,0x12 (asm 3cab..3cb2)
    let mut lo = api.get_dword(pa) as i32; // asm 3cb3..3cbd
    let mut hi = api.get_dword(pb) as i32; // asm 3cbe..3cc5
    if hi < lo {
        hi = lo; // asm 3cd3..3cd7
    }
    if lo < 0 {
        return; // asm 3cdb..3ce8
    }
    let mut flag: u8 = 1; // asm 3ce9..3cec
    while flag != 0 {
        // asm 3d58..3d5c loop head
        let out = local(0x12);
        let rec = api.walk_1148_3c46(this, (lo as u32).wrapping_add(1), -1, out); // asm 3cef..3d09
        if rec == Far::NULL || api.get_dword(out) != lo as u32 {
            flag = 0; // asm 3d4a..3d4c
        } else {
            let al = api.vcall_slot24(api.get_dword(out), rec); // asm 3d23..3d37
            flag = if al != 0 { 0 } else { 1 }; // asm 3d3a..3d46
        }
        if flag != 0 {
            lo = lo.wrapping_add(1); // asm 3d54..3d56
        }
    }
    if hi < lo {
        hi = lo; // asm 3d5e..3d6e
    }
    api.put_dword(pa, lo as u32); // asm 3d70..3d7a
    api.put_dword(pb, hi as u32); // asm 3d7b..3d85
}

// ===========================================================================
// Fixtures — hand-computed call logs + memory effects per body.
// ===========================================================================

#[cfg(test)]
mod tests {
    use super::*;

    /// Byte-granular far memory + a recording fake for both section
    /// traits. `log` records every cross-segment call in issue order;
    /// every test hand-computes the expected log.
    #[derive(Default)]
    struct Fake {
        mem: std::collections::BTreeMap<u32, u8>,
        log: Vec<String>,
        tally: i32,
        probes: Vec<u16>,
        tries: Vec<(u16, u16, u16)>,
        next_handle: u32,
        /// alloc_1000_402a/4080 return NULL when set (failure arms).
        fail_alloc: bool,
        /// scene_get_0641 returns NULL for idx 0 when set (the nil
        /// raise arms in 0db2/1213).
        null_scene0: bool,
        /// the u16 result of pass_bound_1068_0e28 (0db2's loop bound).
        pass_bound: u16,
        /// the u8 result of probe_1158_2a1c (133e's initial flag).
        probe_2a1c: u8,
        /// the i16 result of probe_1088_00dd (3544 legs) — slot or −1.
        probe_00dd: i16,
        /// the u8 result of vcall_slot24 (133e/3ca1).
        slot24: u8,
        /// the u8 result of lst_test_slot48 (391e).
        test48: u8,
        /// the u16 result of registry_release_11b0_030b.
        release: u16,
    }


    /// single-line Far render for log asserts ({:#x?} is multi-line)
    fn fs(f: Far) -> String {
        format!("Far {{ off: {:#x}, seg: {:#x} }}", f.off, f.seg)
    }
    fn key(f: Far) -> u32 {
        ((f.seg as u32) << 16) | f.off as u32
    }

    impl Fake {
        fn new() -> Self {
            Self::default()
        }
        // inherent accessors (tests call these to dodge the two-trait
        // method-name ambiguity)
        fn gb(&self, f: Far) -> u8 {
            self.mem.get(&key(f)).copied().unwrap_or(0)
        }
        fn gw(&self, f: Far) -> u16 {
            let lo = self.gb(f) as u16;
            let hi = self.gb(Far { off: f.off.wrapping_add(1), seg: f.seg }) as u16;
            lo | (hi << 8)
        }
        fn gd(&self, f: Far) -> u32 {
            self.gw(f) as u32
                | ((self.gw(Far { off: f.off.wrapping_add(2), seg: f.seg }) as u32) << 16)
        }
        fn sb(&mut self, f: Far, v: u8) {
            self.mem.insert(key(f), v);
        }
        fn sw(&mut self, f: Far, v: u16) {
            self.mem.insert(key(f), v as u8);
            self.mem.insert(key(Far { off: f.off.wrapping_add(1), seg: f.seg }), (v >> 8) as u8);
        }
        fn sd(&mut self, f: Far, v: u32) {
            self.sw(f, v as u16);
            self.sw(Far { off: f.off.wrapping_add(2), seg: f.seg }, (v >> 16) as u16);
        }
        fn handle(&mut self) -> Far {
            self.next_handle = self.next_handle.wrapping_add(0x100);
            Far { off: (self.next_handle & 0xffff) as u16, seg: (self.next_handle >> 16) as u16 | 0x1000 }
        }
        fn calls(&self) -> String {
            self.log.join(";")
        }
    }

    impl Seg1138Api for Fake {
        fn put_word(&mut self, p: Far, v: u16) {
            self.sw(p, v);
        }
        fn put_byte(&mut self, p: Far, v: u8) {
            self.mem.insert(key(p), v);
        }
        fn put_dword(&mut self, p: Far, v: u32) {
            self.sd(p, v);
        }
        fn get_word(&self, p: Far) -> u16 {
            self.gw(p)
        }
        fn get_dword(&self, p: Far) -> u32 {
            self.gd(p)
        }
        fn get_byte(&self, p: Far) -> u8 {
            self.gb(p)
        }
        fn dgroup_word(&self, off: u16) -> u16 {
            self.gw(Far { off, seg: DGROUP })
        }
        fn stack_probe_1000_4106(&mut self, ax: u16) {
            self.probes.push(ax);
        }
        fn try_install_11b0_0000(&mut self, ds: u16, handler: Far) {
            self.tries.push((ds, handler.seg, handler.off));
        }
        fn bump_instance_tally(&mut self, delta: i32) {
            self.tally += delta;
            self.log.push(format!("tally{delta:+}"));
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            self.log.push(format!("alloc({bytes:#x})"));
            if self.fail_alloc {
                Far::NULL
            } else {
                self.handle()
            }
        }
        fn ctor_1008_1ba7(&mut self, this: Far) {
            self.log.push(format!("1ba7({})", fs(this)));
        }
        fn class4_ctor_10e0_18d0(&mut self, _this: Far, at: Far) {
            self.log.push(format!("18d0({})", fs(at)));
        }
        fn sub_ctor_1088_0315(&mut self, _this: Far, at: Far) {
            self.log.push(format!("0315({})", fs(at)));
        }
        fn font_ctor_1140_0348(&mut self, _this: Far, at: Far) {
            self.log.push(format!("1140:0348({})", fs(at)));
        }
        fn font_ctor_1140_086d(&mut self, _this: Far, at: Far) {
            self.log.push(format!("1140:086d({})", fs(at)));
        }
        fn font_ctor_1140_0dc4(&mut self, _this: Far, at: Far) {
            self.log.push(format!("1140:0dc4({})", fs(at)));
        }
        fn printer_1178_09d2(&mut self, _this: Far, at: Far) {
            self.log.push(format!("1178:09d2({})", fs(at)));
        }
        fn mask_ctor_1008_0284(&mut self, mask: u16, pair: u32, src: Far) -> Far {
            self.log.push(format!("0284({mask:#x},{pair:#x},{})", fs(src)));
            src
        }
        fn font_set_1008_11d5(&mut self, font: Far) {
            self.log.push(format!("11d5({})", fs(font)));
        }
        fn rect_apply_1008_0e2f(&mut self, this: Far, mode: u16, pair: u32, rect: Far) {
            self.log.push(format!("0e2f({},{mode},{pair:#x},{})", fs(this), fs(rect)));
        }
        fn table_slot_138(&mut self, base: Far, msg: Far, rec: Far) {
            self.log.push(format!("slot138({},{},{})", fs(base), fs(msg), fs(rec)));
        }
        fn renderer_1008_0dba(&mut self, this: Far, rec: Far, w_zero: u16, w_minus1: u16) {
            self.log.push(format!("0dba({},{},{w_zero},{w_minus1:#x})", fs(this), fs(rec)));
        }
        fn import_1110_0280(&mut self, script: Far, w: u16, buf: Far) {
            self.log.push(format!("1110:0280({},{w:#x},{})", fs(script), fs(buf)));
        }
        fn list_vcall_slot34(&mut self, _this: Far, obj: Far) {
            self.log.push(format!("vt34({})", fs(obj)));
        }
        fn drop_1190_1be4(&mut self, this: Far, mode: i16) {
            self.log.push(format!("1be4({},{mode})", fs(this)));
        }
        fn script_ctor_1128_0772(&mut self, buf: Far) -> Far {
            self.log.push(format!("0772({})", fs(buf)));
            buf
        }
        fn teardown_1088_0039(&mut self, mode: u16, script: Far) {
            self.log.push(format!("0039({mode},{})", fs(script)));
        }
        fn list_entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far {
            self.log.push(format!("0ec1({},{idx})", fs(arr)));
            // deterministic element far: (arr.off + 0x10*idx, arr.seg+1)
            Far { off: arr.off.wrapping_add(0x10 * idx as u16), seg: arr.seg.wrapping_add(1) }
        }
        fn token_drop_1058_1148(&mut self, e: Far) {
            self.log.push(format!("1058:1148({})", fs(e)));
        }
        fn actor_drop_1038_190f(&mut self, e: Far) {
            self.log.push(format!("1038:190f({})", fs(e)));
        }
        fn scatter_1038_1998(&mut self, scene: Far) {
            self.log.push(format!("1998({})", fs(scene)));
        }
        fn scene_count_1058_066b(&mut self) -> u16 {
            self.log.push("066b".into());
            2
        }
        fn scene_get_1058_0641(&mut self, idx: u16) -> Far {
            self.log.push(format!("0641({idx})"));
            if self.null_scene0 && idx == 0 {
                Far::NULL
            } else {
                Far { off: 0x4000 + idx, seg: 0x2000 }
            }
        }
        fn list_insert_1020_095b(&mut self, arr: Far, e: Far) {
            self.log.push(format!("095b({},{})", fs(arr), fs(e)));
        }
        fn importer_1100_049e(&mut self, buf: Far) {
            self.log.push(format!("049e({})", fs(buf)));
        }
        fn tts_ctor_1058_025c(&mut self, buf: Far, pass: u16) {
            self.log.push(format!("1058:025c({},{pass})", fs(buf)));
        }
        fn pass_bound_1068_0e28(&mut self) -> u16 {
            self.log.push("1068:0e28".into());
            self.pass_bound
        }
        fn actor_count_1038_196e(&mut self) -> u16 {
            self.log.push("1038:196e".into());
            1
        }
        fn scatter_1150_091e(&mut self, this: Far) {
            self.log.push(format!("1150:091e({})", fs(this)));
        }
        fn nil_raise_10e0_1963(&mut self, msg: Far) {
            self.log.push(format!("1963({})", fs(msg)));
        }
        fn flush_1158_2daa(&mut self, this: Far) {
            self.log.push(format!("2daa({})", fs(this)));
        }
        fn probe_1058_0b95(&mut self, this: Far) -> u8 {
            self.log.push(format!("0b95({})", fs(this)));
            self.gb(at(this, 0x30)) // deterministic: the +0x30 byte
        }
        fn table_slot_294(&mut self, base: Far) {
            self.log.push(format!("slot294({})", fs(base)));
        }
        fn table_slot_290(&mut self, base: Far) {
            self.log.push(format!("slot290({})", fs(base)));
        }
    }

    impl Seg1148Api for Fake {
        fn put_word(&mut self, p: Far, v: u16) {
            self.sw(p, v);
        }
        fn put_byte(&mut self, p: Far, v: u8) {
            self.mem.insert(key(p), v);
        }
        fn put_dword(&mut self, p: Far, v: u32) {
            self.sd(p, v);
        }
        fn get_word(&self, p: Far) -> u16 {
            self.gw(p)
        }
        fn get_dword(&self, p: Far) -> u32 {
            self.gd(p)
        }
        fn get_byte(&self, p: Far) -> u8 {
            self.gb(p)
        }
        fn dgroup_word(&self, off: u16) -> u16 {
            self.gw(Far { off, seg: DGROUP })
        }
        fn stack_probe_1000_4106(&mut self, ax: u16) {
            self.probes.push(ax);
        }
        fn try_install_11b0_0000(&mut self, ds: u16, handler: Far) {
            self.tries.push((ds, handler.seg, handler.off));
        }
        fn bump_instance_tally(&mut self, delta: i32) {
            self.tally += delta;
            self.log.push(format!("tally{delta:+}"));
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            self.log.push(format!("alloc({bytes:#x})"));
            if self.fail_alloc {
                Far::NULL
            } else {
                self.handle()
            }
        }
        fn alloc_1000_4080(&mut self, bytes: u32) -> Far {
            self.log.push(format!("4080({bytes:#x})"));
            if self.fail_alloc {
                Far::NULL
            } else {
                self.handle()
            }
        }
        fn free_1000_3fa4(&mut self, block: Far) {
            self.log.push(format!("3fa4({})", fs(block)));
        }
        fn registry_release_11b0_030b(&mut self, obj: Far, i: u16) -> u16 {
            self.log.push(format!("030b({},{i})", fs(obj)));
            self.release
        }
        fn raise_1190_06a4(&mut self, msg: Far) {
            self.log.push(format!("06a4({})", fs(msg)));
        }
        fn nil_raise_10e0_1963(&mut self, msg: Far) {
            self.log.push(format!("1963({})", fs(msg)));
        }
        fn probe_1158_2a1c(&mut self, this: Far) -> u8 {
            self.log.push(format!("2a1c({})", fs(this)));
            self.probe_2a1c
        }
        fn paths_1148_3be5(&mut self, this: Far, scratch: Far, result: Far) {
            self.log.push(format!("3be5({})", fs(this)));
            // deterministic: scratch = 0, result = 7 (b starts at 7)
            self.sd(scratch, 0);
            self.sd(result, 7);
        }
        fn vcall_slot24(&mut self, k: u32, rec: Far) -> u8 {
            self.log.push(format!("vt24({k:#x},{})", fs(rec)));
            self.slot24
        }
        fn find_1008_1165(&mut self, this: Far, k: u32, mode: i16, out: Far) -> Far {
            self.log.push(format!("1165({},{k:#x},{mode})", fs(this)));
            self.sd(out, k); // out == key → the slot24 leg runs
            if k == 0 {
                Far::NULL
            } else {
                self.handle()
            }
        }
        fn apply_1008_0d71(&mut self, this: Far, w1: u32, w2: u32, w3: u32) {
            self.log.push(format!("0d71({},{w1:#x},{w2:#x},{w3:#x})", fs(this)));
        }
        fn move_1148_3b9d(&mut self, this: Far, from: u32, to: u32) {
            self.log.push(format!("3b9d({},{from:#x},{to:#x})", fs(this)));
        }
        fn open_1188_1941(&mut self, sel4c: u16, sel4e: u16, scene_lo: u16, scene_hi: u16, zero: u16) {
            self.log.push(format!("1941({sel4c:#x},{sel4e:#x},{scene_lo:#x},{scene_hi:#x},{zero})"));
        }
        fn closer_1148_3d8d(&mut self, this: Far, a: i32, b: i32) {
            self.log.push(format!("3d8d({},{a},{b})", fs(this)));
        }
        fn ctor_1148_1b16(&mut self, this: Far, kind: u32, tok: Far, f: u8) {
            self.log.push(format!("1b16({},{kind:#x},{},{f})", fs(this), fs(tok)));
        }
        fn insert_1148_33a6(&mut self, this: Far, token: Far, idx: u32) {
            self.log.push(format!("33a6({},{},{idx:#x})", fs(this), fs(token)));
        }
        fn import_1158_11fa(&mut self, this: Far, token: Far, idx: u32) {
            self.log.push(format!("11fa({},{},{idx:#x})", fs(this), fs(token)));
        }
        fn scene_ctor_1168_025c(&mut self, slot: Far, k: u16) -> Far {
            self.log.push(format!("1168:025c({},{k:#x})", fs(slot)));
            slot
        }
        fn detach_1158_025c(&mut self, this: Far) {
            self.log.push(format!("1158:025c({})", fs(this)));
        }
        fn arr_entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far {
            self.log.push(format!("0ec1({},{idx})", fs(arr)));
            Far { off: arr.off.wrapping_add(0x10 * idx as u16), seg: arr.seg.wrapping_add(1) }
        }
        fn probe_1088_00dd(&mut self, arr: Far, k: Far) -> i16 {
            self.log.push(format!("00dd({},{})", fs(arr), fs(k)));
            self.probe_00dd
        }
        fn flag_set_1048_091d(&mut self, rec: Far, flag: u8) {
            self.log.push(format!("1048:091d({},{flag})", fs(rec)));
        }
        fn find_1008_119e(&mut self, this: Far, a: i32, b: i32, c: i32) -> Far {
            self.log.push(format!("119e({},{a},{b},{c})", fs(this)));
            self.handle()
        }
        fn lst_head_slot4(&mut self, list: Far) -> Far {
            self.log.push(format!("vt+4({})", fs(list)));
            // first call → 0x7100, later calls → NULL (fixture walks)
            let n = self.log.iter().filter(|l| l.starts_with("vt+4")).count();
            if n <= 1 {
                Far { off: 0x7100, seg: 0x5000 }
            } else {
                Far::NULL
            }
        }
        fn lst_next_slot8(&mut self, list: Far) -> Far {
            self.log.push(format!("vt+8({})", fs(list)));
            // first call → 0x7200, second → NULL (fixture walks)
            let n = self.log.iter().filter(|l| l.starts_with("vt+8")).count();
            if n <= 1 {
                Far { off: 0x7200, seg: 0x5000 }
            } else {
                Far::NULL
            }
        }
        fn lst_index_slot10(&mut self, list: Far) -> u32 {
            self.log.push(format!("vt+0x10({})", fs(list)));
            7
        }
        fn lst_test_slot48(&mut self, who: Far, it: Far) -> u8 {
            self.log.push(format!("vt48({},{})", fs(who), fs(it)));
            self.test48
        }
        fn lst_vcall_slot34(&mut self, it: Far) {
            self.log.push(format!("vt34({})", fs(it)));
        }
        fn lst_vt0_dtor(&mut self, list: Far, mode: u16) {
            self.log.push(format!("vt0({},{mode})", fs(list)));
        }
        fn insert_1148_3b4b(&mut self, this: Far, it: Far, k: u32) {
            self.log.push(format!("3b4b({},{},{k:#x})", fs(this), fs(it)));
        }
        fn delete_1190_1be4(&mut self, this: Far, k: u32) {
            self.log.push(format!("1be4({},{k:#x})", fs(this)));
        }
        fn walk_1148_3c46(&mut self, this: Far, idx: u32, sentinel: i32, out: Far) -> Far {
            self.log.push(format!("3c46({},{idx},{sentinel})", fs(this)));
            // fixture bound: past idx 0x20 the walk misses (NULL, no out)
            if idx > 0x20 {
                return Far::NULL;
            }
            self.sd(out, idx.wrapping_sub(1)); // out = idx − 1 (the loop gate)
            self.handle()
        }
        fn self_probe_133e(&mut self, this: Far) -> u8 {
            self.log.push("self133e".into());
            FUN_1148_133e(self, this, 0xffff_ffff)
        }
        fn theater_on_1138_25e6(&mut self, this: Far) {
            // fixup 0x3599 → 1138:25e6; logged with the twin's shape.
            self.log.push(format!("1138:25e6({})", fs(this)));
        }
        fn theater_off_1138_260d(&mut self, this: Far) {
            self.log.push(format!("1138:260d({})", fs(this)));
        }
    }

    const SCENE: Far = Far { off: 0x0100, seg: 0x3000 };

    // ---- 1138:02d2 -----------------------------------------------------

    #[test]
    fn fn_1138_02d2_provided_this_builds_the_scene() {
        let mut f = Fake::new();
        let out = FUN_1138_02d2(&mut f, SCENE);
        assert_eq!(out, SCENE);
        assert_eq!(f.probes, vec![0x74]);
        assert_eq!(f.tries, vec![(DGROUP, SEG_1138, 0x294)]);
        // vptr stamps (asm 0330..0348)
        assert_eq!(f.gw(at(SCENE, 0)), 0x26cb);
        assert_eq!(f.gw(at(SCENE, 2)), SEG_1138);
        assert_eq!(f.gw(at(SCENE, 4)), 0x26e7);
        assert_eq!(f.gw(at(SCENE, 6)), 0);
        // field band spot checks (asm 05c3/05cc/0608/0632)
        assert_eq!(f.gb(at(SCENE, 0x83)), 1);
        assert_eq!(f.gb(at(SCENE, 0x82)), 0);
        assert_eq!(f.gd(at(SCENE, 0xb6)), 0xffff_ffff);
        assert_eq!(f.gb(at(SCENE, 0xbc)), 0);
        // the font allocation + mask ctor + tally pair
        assert!(f.calls().contains("alloc(0x14)"));
        assert!(f.calls().contains("0284(0x800b,0x0,"));
        assert!(f.calls().contains("tally-1"));
        // the script import + its −0x19 tally
        assert!(f.calls().contains("1110:0280("));
        assert!(f.calls().contains("tally-25"));
        // head order: ctor, class4, sub-ctors, fonts, printers
        assert!(f.calls().starts_with(
            "1ba7(Far { off: 0x100, seg: 0x3000 });18d0(Far { off: 0x104, seg: 0x3000 });\
0315(Far { off: 0x108, seg: 0x3000 });1140:0348(Far { off: 0x118, seg: 0x3000 });\
0315(Far { off: 0x138, seg: 0x3000 });1140:086d(Far { off: 0x150, seg: 0x3000 });\
1140:0dc4(Far { off: 0x16e, seg: 0x3000 });1178:09d2(Far { off: 0x196, seg: 0x3000 });\
1178:09d2(Far { off: 0x1a2, seg: 0x3000 });1178:09d2(Far { off: 0x1ae, seg: 0x3000 });"
        ));
        // net tally: −1 (mask) −0x19 (import) −8 (script) +1 (LAB_0745)
        assert_eq!(f.tally, -1 - 0x19 - 8 + 1);
    }

    #[test]
    fn fn_1138_02d2_null_this_allocates_and_null_result_returns_zero() {
        let mut f = Fake::new();
        f.fail_alloc = true;
        let out = FUN_1138_02d2(&mut f, Far::NULL);
        assert_eq!(out, Far::NULL);
        assert_eq!(f.calls(), "alloc(0xbd);tally+1");
        assert_eq!(f.probes, vec![0x74]);
    }

    // ---- 1138:0c1b -----------------------------------------------------

    #[test]
    fn fn_1138_0c1b_reads_the_ready_byte() {
        let mut f = Fake::new();
        f.sw(at(SCENE, 0x82), 0x2a37); // lo byte 0x37
        assert_eq!(FUN_1138_0c1b(&mut f, SCENE), 0x37);
        assert_eq!(f.probes, vec![0]);
        assert!(f.log.is_empty());
    }

    // ---- 1138:0db2 -----------------------------------------------------

    #[test]
    fn fn_1138_0db2_two_scene_pass_and_limit_zero_tail() {
        let mut f = Fake::new();
        f.pass_bound = 0; // asm 0fe8: pass(1) >= limit(0) → straight to the tail
        f.sw(at(SCENE, 0xc), 2); // inner scan bound (unused at limit 0)
        FUN_1138_0db2(&mut f, SCENE);
        let log = f.calls();
        // phase 1: two scene inserts + two (buf, import) pairs
        assert!(log.starts_with("066b;0641(0);095b("), "{log}");
        assert_eq!(log.matches("0641(").count(), 4); // phase1 ×2 + tail ×2
        assert_eq!(log.matches("alloc(0x36)").count(), 2);
        assert_eq!(log.matches("049e(").count(), 2);
        assert_eq!(log.matches("tally-2").count(), 2);
        // phase 2 walked nothing (limit 0): the only 0ec1 is the tail's
        assert_eq!(log.matches("0ec1(").count(), 1);
        // tail
        assert!(log.contains("1068:0e28"));
        assert!(log.contains("1998("));
        assert!(log.contains("1038:196e"));
        assert!(log.contains("1150:091e"));
        assert!(!log.contains("1963(")); // scene0 non-null → no raise
        assert_eq!(f.gd(at(SCENE, 0x30)), 0x2000_4000);
        assert_eq!(f.gd(at(SCENE, 0x60)), 0x2000_4000);
        assert_eq!(f.gb(at(SCENE, 0x83)), 0);
        assert_eq!(f.gb(at(SCENE, 0x92)), 1);
        assert_eq!(f.gb(at(SCENE, 0x95)), 1);
        assert_eq!(f.gd(at(SCENE, 0xb6)), 0xffff_ffff);
        assert!(log.ends_with("2daa(Far { off: 0x100, seg: 0x3000 })"), "{log}");
        assert_eq!(f.probes, vec![0x4c]);
        assert_eq!(f.tally, -4);
    }

    #[test]
    fn fn_1138_0db2_pass_loop_appends_the_missing_tts_record() {
        let mut f = Fake::new();
        f.pass_bound = 2; // asm 0fe8 `jl`: pass 1 < 2 → one scan pass
        f.sw(at(SCENE, 0xc), 1);
        FUN_1138_0db2(&mut f, SCENE);
        let log = f.calls();
        assert!(log.contains("1068:0e28"), "{log}");
        // the scan entry's +0x17 is 0 ≠ pass 1 → miss → append arm
        assert!(log.contains("alloc(0x59)"), "{log}");
        // third handle: phase1 used 0x100/0x200
        assert!(log.contains("1058:025c(Far { off: 0x300, seg: 0x1000 },1)"), "{log}");
        assert!(log.contains("tally-11")); // −0xb
        assert_eq!(f.tally, -2 - 2 - 2 - 0xb); // two phase-1 imports + ctor + the pass import
    }

    // ---- 1138:111d -----------------------------------------------------

    #[test]
    fn fn_1138_111d_teardown_walks_both_lists() {
        let mut f = Fake::new();
        f.sd(at(SCENE, 0xc), 2); // two tokens
        f.sd(at(SCENE, 0x54), 1); // one actor
        f.sw(at(SCENE, 0x66), 0xbeef);
        f.sw(at(SCENE, 0x68), 0xfeed);
        FUN_1138_111d(&mut f, SCENE);
        let log = f.calls();
        assert_eq!(f.probes, vec![0xc]);
        assert!(log.contains("0ec1(Far { off: 0x108, seg: 0x3000 },0)"), "{log}");
        assert!(log.contains("0ec1(Far { off: 0x108, seg: 0x3000 },1)"), "{log}");
        assert_eq!(log.matches("1058:1148(").count(), 2);
        assert!(log.contains("1998(Far { off: 0xbeef, seg: 0xfeed })"), "{log}");
        assert!(log.contains("0ec1(Far { off: 0x150, seg: 0x3000 },0)"), "{log}");
        assert_eq!(log.matches("1038:190f(").count(), 1);
        // token drops precede the scatter; actor drops follow it
        let scatter = log.find("1998").unwrap();
        assert!(log.find("1058:1148").unwrap() < scatter);
        assert!(log.find("1038:190f").unwrap() > scatter);
    }

    // ---- 1138:1213 -----------------------------------------------------

    #[test]
    fn fn_1138_1213_default_scene_load() {
        let mut f = Fake::new();
        FUN_1138_1213(&mut f, SCENE);
        let log = f.calls();
        assert_eq!(f.probes, vec![0x42]);
        // two scene passes (066b fake count = 2) × two inserts + the
        // this+0x50 tail insert
        assert_eq!(log.matches("095b(").count(), 5);
        assert!(log.contains("1150:091e"));
        // scene0b non-null → no nil raise
        assert!(!log.contains("1963("), "{log}");
        assert_eq!(f.gd(at(SCENE, 0x30)), 0x2000_4000);
        assert_eq!(f.gd(at(SCENE, 0x60)), 0x2000_4000);
        assert_eq!(f.gb(at(SCENE, 0x91)), 0); // the double store's final value
        assert_eq!(f.gb(at(SCENE, 0x92)), 1);
        assert!(log.ends_with("0039(2,Far { off: 0x8fee, seg: 0x7000 })"), "{log}");
        assert_eq!(f.tally, -4); // two passes × tally −2
    }

    #[test]
    fn fn_1138_1213_nil_scene0_raises_29df() {
        let mut f = Fake::new();
        f.null_scene0 = true;
        FUN_1138_1213(&mut f, SCENE);
        let log = f.calls();
        assert!(log.contains("1963(Far { off: 0x29df, seg: 0x11c0 })"), "{log}");
        assert_eq!(f.gd(at(SCENE, 0x30)), 0);
    }

    // ---- 1138:1b6c -----------------------------------------------------

    #[test]
    fn fn_1138_1b6c_matches_id_and_population() {
        let mut f = Fake::new();
        f.mem.insert(key(at(SCENE, 0x30)), 7); // probe_0b95's fake result
        f.sw(at(SCENE, 0x17), 1);
        assert_eq!(FUN_1138_1b6c(&mut f, SCENE, 7), 1);
        assert_eq!(FUN_1138_1b6c(&mut f, SCENE, 8), 0); // id mismatch
        f.sw(at(SCENE, 0x17), 0);
        assert_eq!(FUN_1138_1b6c(&mut f, SCENE, 7), 0); // unprefetched scene
    }

    // ---- 1138:25e6 / 260d ----------------------------------------------

    #[test]
    fn fn_1138_25e6_260d_toggle_the_run_flag() {
        let mut f = Fake::new();
        f.sd(Far { off: 0x4f0c, seg: DGROUP }, 0x1111_2222);
        FUN_1138_25e6(&mut f, SCENE);
        assert_eq!(f.calls(), "slot294(Far { off: 0x2222, seg: 0x1111 })");
        assert_eq!(f.gb(at(SCENE, 0xbc)), 1);
        assert_eq!(f.probes, vec![0]);
        let mut g = Fake::new();
        g.sd(Far { off: 0x4f0c, seg: DGROUP }, 0x1111_2222);
        FUN_1138_260d(&mut g, SCENE);
        assert_eq!(g.calls(), "slot290(Far { off: 0x2222, seg: 0x1111 })");
        assert_eq!(g.gb(at(SCENE, 0xbc)), 0);
    }

    // ---- 1148:133e -----------------------------------------------------

    #[test]
    fn fn_1148_133e_token_from_paths_when_neg_one() {
        let mut f = Fake::new();
        f.probe_2a1c = 1; // the initial flag
        f.slot24 = 0; // slot24 == 0 → flag stays 1
        let r = FUN_1148_133e(&mut f, SCENE, 0xffff_ffff);
        assert_eq!(r, 1);
        let log = f.calls();
        assert!(log.contains("2a1c(Far { off: 0x100, seg: 0x3000 })"), "{log}");
        assert!(log.contains("3be5(Far { off: 0x100, seg: 0x3000 })"), "{log}");
        // find_1165 ran with the paths result (the fake's 7)
        assert!(log.contains("1165(Far { off: 0x100, seg: 0x3000 },0x7,-1)"), "{log}");
        assert!(log.contains("vt24("));
        assert_eq!(f.probes, vec![0x12]);
    }

    #[test]
    fn fn_1148_133e_cached_token_and_slot24_flip() {
        let mut f = Fake::new();
        f.probe_2a1c = 0;
        f.slot24 = 1; // al != 0 → flag = 0
        f.sb(at(SCENE, 0xbb), 1);
        f.sd(at(SCENE, 0x9e), 0xdeadbeef);
        let r = FUN_1148_133e(&mut f, SCENE, 0xffff_ffff);
        assert_eq!(r, 0);
        assert!(!f.calls().contains("3be5")); // the cached arm skips paths
        assert!(f.calls().contains("1165(Far { off: 0x100, seg: 0x3000 },0xdeadbeef,-1)"));
    }

    // ---- 1148:169b -----------------------------------------------------

    #[test]
    fn fn_1148_169b_early_exit_on_probe_hit() {
        let mut f = Fake::new();
        f.probe_2a1c = 1; // 133e's initial flag
        f.slot24 = 0; // keeps 133e's flag 1 → early return
        FUN_1148_169b(&mut f, SCENE, Far { off: 0x900, seg: 0x4000 }, 0, 0);
        let log = f.calls();
        assert!(log.contains("self133e"), "{log}");
        assert!(!log.contains("0d71("), "{log}");
        assert!(!log.contains("1941("));
        assert!(!log.contains("3d8d("));
    }

    #[test]
    fn fn_1148_169b_full_path_with_move_leg() {
        let mut f = Fake::new();
        f.probe_2a1c = 0;
        f.slot24 = 1; // the 133e probe misses → full path
        f.sd(Far { off: 0x4f4c, seg: DGROUP }, 0x1234_5678);
        let scene = Far { off: 0x900, seg: 0x4000 };
        f.sd(at(scene, 8), 0xaabb_ccdd);
        f.sd(at(scene, 0x60), 0x7777_0000);
        FUN_1148_169b(&mut f, SCENE, scene, 1, 1);
        let log = f.calls();
        // apply: w1 = scene+8 dword, w2 = result (7), w3 = scratch (0)
        assert!(log.contains("0d71(Far { off: 0x100, seg: 0x3000 },0xaabbccdd,0x7,0x0)"), "{log}");
        // the move leg: tmp = 7, refreshed result = 7
        assert!(log.contains("3b9d(Far { off: 0x100, seg: 0x3000 },0x7,0x7)"), "{log}");
        // the scene record +0x14 flag (record far = (0x0000, 0x7777))
        assert_eq!(f.gb(Far { off: 0x14, seg: 0x7777 }), 1);
        // open with the DGROUP cells; flag_10 = 1 → no closer
        assert!(log.contains("1941(0x5678,0x1234,0x900,0x4000,0)"), "{log}");
        assert!(!log.contains("3d8d("));
    }

    // ---- 1148:196e -----------------------------------------------------

    #[test]
    fn fn_1148_196e_kind7_paths_and_import_arm() {
        let mut f = Fake::new();
        let tok_a = Far { off: 0x61, seg: 0x600 };
        let tok_b = Far { off: 0x62, seg: 0x600 };
        let tok_c = Far { off: 0x63, seg: 0x600 };
        // b = 7 (paths result); kind 7: apply(0x11c0_2af4, 7, 7);
        // b=8, a=8; insert(tokA, 8); bound = 8+3 = 11 < 8? NO →
        // else arm (f1a = 1): import_11fa(tokA, 9); tail: 8−2 = 6 > 8? no.
        let r = FUN_1148_196e(&mut f, SCENE, 7, tok_a, tok_b, tok_c, 1, 9);
        assert_eq!(r, 0);
        let log = f.calls();
        assert!(log.contains("1b16(Far { off: 0x100, seg: 0x3000 },0x7,Far { off: 0x63, seg: 0x600 },9)"), "{log}");
        assert!(log.contains("3be5("), "{log}");
        assert!(log.contains("0d71(Far { off: 0x100, seg: 0x3000 },0x11c02af4,0x7,0x7)"), "{log}");
        assert!(log.contains("33a6(Far { off: 0x100, seg: 0x3000 },Far { off: 0x61, seg: 0x600 },0x8)"), "{log}");
        assert!(log.contains("11fa(Far { off: 0x100, seg: 0x3000 },Far { off: 0x61, seg: 0x600 },0x9)"), "{log}");
        assert!(!log.contains("3b9d("), "{log}");
        assert_eq!(f.probes, vec![0xa]);
    }

    #[test]
    fn fn_1148_196e_kind12_inserts_tokb_and_moves() {
        let mut f = Fake::new();
        let tok_a = Far { off: 0x61, seg: 0x600 };
        let tok_b = Far { off: 0x62, seg: 0x600 };
        let tok_c = Far { off: 0x63, seg: 0x600 };
        // f1a = 0: no first-phase apply; b = 7, a = 7 after insert.
        // tokB given: bound = 7 + 2 = 9 < 8? NO → else arm skipped
        // (f1a = 0). Tail: 8−2 = 6 > 7? no.
        let r = FUN_1148_196e(&mut f, SCENE, 0x12, tok_a, tok_b, tok_c, 0, 0);
        assert_eq!(r, 0);
        let log = f.calls();
        assert!(log.contains("1b16(Far { off: 0x100, seg: 0x3000 },0x12,Far { off: 0x63, seg: 0x600 },0)"), "{log}");
        // f1a = 0 → the whole first phase (apply + insert) is skipped
        assert!(!log.contains("33a6("), "{log}");
        assert!(!log.contains("0d71("), "{log}");
        assert!(!log.contains("11fa("));
        assert!(!log.contains("3b9d("));
        // tokB == NULL skips the whole second phase (asm 1a1a je): the
        // 11fa arm lives inside it, so only the first phase runs
        let mut g = Fake::new();
        let r2 = FUN_1148_196e(&mut g, SCENE, 7, tok_a, Far::NULL, tok_c, 1, 0);
        assert_eq!(r2, 0);
        assert!(!g.calls().contains("3b9d("));
        assert!(!g.calls().contains("11fa("));
        assert!(g.calls().contains("0d71("));
        assert!(g.calls().contains("33a6("));
    }

    // ---- 1148:3051 -----------------------------------------------------

    #[test]
    fn fn_1148_3051_probe_hit_returns_early() {
        let mut f = Fake::new();
        f.probe_2a1c = 1;
        f.slot24 = 0; // 133e's flag stays 1 → early return
        FUN_1148_3051(&mut f, SCENE, 0x55);
        assert!(!f.calls().contains("alloc(0x56)"));
        assert!(!f.calls().contains("1168:025c"));
        assert_eq!(f.probes, vec![0x26, 0x12]);
    }

    #[test]
    fn fn_1148_3051_full_swap_builds_and_inserts() {
        let mut f = Fake::new();
        f.probe_2a1c = 0;
        f.slot24 = 1; // probe misses → full path
        FUN_1148_3051(&mut f, SCENE, 0x55);
        let log = f.calls();
        // 133e consumed handle 0x100 → the 0x56 alloc is 0x200
        assert!(log.contains("alloc(0x56)"), "{log}");
        assert!(log.contains("1168:025c(Far { off: 0x200, seg: 0x1000 },0x55)"), "{log}");
        assert!(log.contains("tally-17")); // −0x11
        assert!(log.contains("33a6(Far { off: 0x100, seg: 0x3000 },Far { off: 0x200, seg: 0x1000 },0xffffffff)"), "{log}");
        assert!(log.contains("1158:025c(Far { off: 0x100, seg: 0x3000 })"), "{log}");
        assert_eq!(f.tries.len(), 1);
        assert_eq!(f.tries[0], (SEG_1148, SEG_1148, 0x303b));
    }

    // ---- 1148:3544 -----------------------------------------------------

    #[test]
    fn fn_1148_3544_not_dirty_returns_immediately() {
        let mut f = Fake::new();
        FUN_1148_3544(&mut f, SCENE);
        assert_eq!(f.calls(), "");
        assert_eq!(f.probes, vec![0x40]);
        assert_eq!(f.tries, vec![(SEG_1148, SEG_1148, 0x352e)]);
    }

    #[test]
    fn fn_1148_3544_kind_0x10_clears_and_finishes() {
        let mut f = Fake::new();
        f.sb(at(SCENE, 0x83), 1); // dirty
        f.sb(at(SCENE, 0xbc), 1); // saved enabled → no 260d
        f.sd(at(SCENE, 0xc), 4); // count → flags size
        f.probe_00dd = 2; // slot found
        let rec = Far { off: 0x7100, seg: 0x5000 };
        f.sd(at(rec, 4), 0x10); // kind 0x10
        f.sd(at(rec, 0x44), 0x00c0_ffee); // the leg key
        FUN_1148_3544(&mut f, SCENE);
        let log = f.calls();
        assert!(log.contains("1138:25e6(Far { off: 0x100, seg: 0x3000 })"), "{log}");
        assert!(log.contains("4080(0x4)"), "{log}");
        assert!(log.contains("119e(Far { off: 0x100, seg: 0x3000 },-1,0,-1)"), "{log}");
        // the leg probed the record key (this+8 = (0x108, 0x3000))
        assert!(log.contains("00dd(Far { off: 0x108, seg: 0x3000 },Far { off: 0xffee, seg: 0xc0 })"), "{log}");
        assert_eq!(log.matches("00dd(").count(), 2); // the double probe
        // the flags byte at slot 2 was cleared: flags block = 0x0100/0x1000
        assert_eq!(f.gb(Far { off: 0x102, seg: 0x1000 }), 0);
        // exit: free + release + dtor + 391e + no 260d
        assert!(log.contains("3fa4(Far { off: 0x100, seg: 0x1000 })"), "{log}");
        assert!(log.contains("030b("), "{log}");
        assert!(log.contains("vt0("), "{log}");
        assert!(!log.contains("1138:260d"), "{log}");
        assert_eq!(f.gb(at(SCENE, 0xbc)), 1);
        // the second record (0x7200) has kind 0 → the not-found path ran
        assert!(log.contains("vt+8("));
    }

    #[test]
    fn fn_1148_3544_kind_3_sets_flag_and_off_restores() {
        let mut f = Fake::new();
        f.sb(at(SCENE, 0x83), 1);
        f.sb(at(SCENE, 0xbc), 0); // saved disabled → 260d at exit
        f.sd(at(SCENE, 0xc), 2);
        f.probe_00dd = 0;
        let rec = Far { off: 0x7100, seg: 0x5000 };
        f.sd(at(rec, 4), 3);
        f.sd(at(rec, 0x44), 0x1234_5678);
        FUN_1148_3544(&mut f, SCENE);
        let log = f.calls();
        assert!(log.contains("1138:260d(Far { off: 0x100, seg: 0x3000 })"), "{log}");
        assert_eq!(f.gb(at(SCENE, 0xbc)), 0);
        assert!(!log.contains("1048:091d")); // the kind-3 leg never sets flags
        assert_eq!(f.gb(Far { off: 0x0100, seg: 0x1000 }), 1); // flags[0] = 1
    }

    // ---- 1148:391e -----------------------------------------------------

    #[test]
    fn fn_1148_391e_walks_two_records_and_disposes() {
        let mut f = Fake::new();
        f.test48 = 0; // the +0x48 test fails → the delete leg runs
        f.release = 9; // the registry size word
        FUN_1148_391e(&mut f, SCENE, Far { off: 0x99, seg: 0x800 });
        let log = f.calls();
        assert_eq!(f.probes, vec![0x3e]);
        assert_eq!(f.tries, vec![(SEG_1148, SEG_1148, 0x3908)]);
        assert!(log.contains("119e(Far { off: 0x100, seg: 0x3000 },-1,0,-1)"), "{log}");
        assert!(log.contains("vt+4("), "{log}");
        // two iterations: each runs the +0x48 test, delete, vt34, 3b4b
        assert_eq!(log.matches("vt48(").count(), 2, "{log}");
        assert_eq!(log.matches("1be4(").count(), 2);
        assert_eq!(log.matches("vt34(").count(), 2);
        assert_eq!(log.matches("3b4b(").count(), 2);
        // the walk index (fake constant 7)
        assert!(log.contains("1be4(Far { off: 0x100, seg: 0x3000 },0x7)"), "{log}");
        // exit: release + tally +9, dtor
        assert!(log.contains("030b("), "{log}");
        assert_eq!(f.tally, 9);
        assert!(log.contains("vt0("), "{log}");
    }

    #[test]
    fn fn_1148_391e_null_who_deletes_without_tests() {
        let mut f = Fake::new();
        FUN_1148_391e(&mut f, SCENE, Far::NULL);
        let log = f.calls();
        assert!(!log.contains("vt48("), "{log}");
        assert_eq!(log.matches("3b4b(").count(), 2);
    }

    // ---- 1148:3ca1 -----------------------------------------------------

    #[test]
    fn fn_1148_3ca1_compacts_until_the_walk_gate_fails() {
        let mut f = Fake::new();
        let pa = Far { off: 0x10, seg: 0x900 };
        let pb = Far { off: 0x20, seg: 0x900 };
        f.sd(pa, 3);
        f.sd(pb, 5);
        // walk returns rec with out = idx − 1 (fake): iteration 1 walks
        // idx = 4 → out = 3 == lo → slot24 = 1 → flag 0 → stop.
        f.slot24 = 1;
        FUN_1148_3ca1(&mut f, SCENE, pa, pb);
        assert_eq!(f.gd(pa), 3); // lo unchanged (flag flipped on first pass)
        assert_eq!(f.gd(pb), 5);
        let log = f.calls();
        assert!(log.contains("3c46(Far { off: 0x100, seg: 0x3000 },4,-1)"), "{log}");
        assert!(log.contains("vt24(0x3,"), "{log}");
        assert_eq!(f.probes, vec![0x12]);
    }

    #[test]
    fn fn_1148_3ca1_negative_lo_returns_after_clamp() {
        let mut f = Fake::new();
        let pa = Far { off: 0x10, seg: 0x900 };
        let pb = Far { off: 0x20, seg: 0x900 };
        f.sd(pa, 0xffff_fff0u32); // −16
        f.sd(pb, 7);
        FUN_1148_3ca1(&mut f, SCENE, pa, pb);
        // hi(7) < lo(−16)? no → the < 0 return fires with no writes
        assert_eq!(f.gd(pa), 0xffff_fff0);
        assert_eq!(f.gd(pb), 7);
        assert!(f.log.is_empty());
    }

    #[test]
    fn fn_1148_3ca1_hi_clamps_up_to_lo() {
        let mut f = Fake::new();
        let pa = Far { off: 0x10, seg: 0x900 };
        let pb = Far { off: 0x20, seg: 0x900 };
        f.sd(pa, 9);
        f.sd(pb, 2);
        f.slot24 = 0; // al == 0 → flag stays 1 → lo advances until the
                      // fixture walk bound (idx > 0x20) misses
        FUN_1148_3ca1(&mut f, SCENE, pa, pb);
        assert!(f.gd(pa) > 9); // lo advanced
        assert_eq!(f.gd(pb), f.gd(pa)); // hi clamped to lo at exit
    }

    // ---- trait-core cross-checks ----------------------------------------

    #[test]
    fn far_helpers_wrap_in_segment() {
        let base = Far { off: 0xfff0, seg: 0x1234 };
        assert_eq!(at(base, 0x20), Far { off: 0x0010, seg: 0x1234 });
    }

    #[test]
    fn vptr_pairs_cite_the_fixup_targets() {
        let (tag, sel) = vptrs::SCENE_26CB;
        assert_eq!(tag, 0x26cb);
        assert_eq!(sel.off, 0x26c3);
        assert_eq!(sel.seg, SEG_1138);
        let (tag4, sel4) = vptrs::SUB_26E7;
        assert_eq!(tag4, 0x26e7);
        assert_eq!(sel4.off, 0x26df);
        assert_eq!(tag - sel.off, 8); // the additive law
        assert_eq!(tag4 - sel4.off, 8);
    }
}
