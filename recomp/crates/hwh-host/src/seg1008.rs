//! hwh-host::seg1008 — MAIN16.DLL seg-1008: the token/event ctor + api
//! forwarder band (wave-30 direct port; PARTIAL — see census).
//!
//! MAIN16 seg table row 1 (cite law `0x1000 + 8*(NE row − 5)`, offset raw;
//! same parse family as seg1198/seg1108).
//!
//! ELEVEN decomp bodies ported 1:1 (each disassembled; the DAT_11c0_4f10
//! calls are the SECOND api table — the _SCRIPTMAIN handshake's dispatcher
//! seam; DAT_11c0_4f0c is the 353-entry engine table):
//!
//! | body | asm | role |
//! |---|---|---|
//! | FUN_1008_01c9 | 01c9..0273 | event ctor: alloc 0x14, tag 0x1da5, api10+0x0 gate, 47eb block push → 059c |
//! | FUN_1008_0284 | 0284..0323 | event-ctor twin: alloc 0x14, tag 0x1da5, +0xe = mask, api10+0x0 (mask&0x3fff, 0, far pair) → +0xc/+0xa; returns this dx:ax |
//! | FUN_1008_03c3 | 03c3..045d | 0x14-byte token ctor: api0+0x78 → +8, api10+0x10 → +0xa/+0xc |
//! | FUN_1008_0548 | 0548..059b | mover dispatch: this+8 == -1 → 059c else 0823 (47eb block push first) |
//! | FUN_1008_059c | 059c..0822 | mover arm 1: +0x1f0 gates, +0x148 create → +8, +0xc, +0xe4/+0x120 (0xc000), +0x4 → +4 dword, api10+0x10(word) → +0xa/+0xc, +0x1f4/+0x204/+0x108/+0x21c (0x8000), +0x1f4/+0x204/+0x21c/+0x214 (0x40) |
//! | FUN_1008_0823 | 0823..0a42 | mover arm 2: +0x1f0 gates, +0x44, +0x14c/+0x124, conditional +0x200 ×2, +0x1f4/+0x204/+0x108/+0x21c (0x8000), +0x200/+0x1f4/+0x204/+0x21c/+0x214 (0x40) |
//! | FUN_1008_0b88 | 0b88..0bb2 | api10+0x1c: (w@+0xa, w@+0xc), add sp,4 |
//! | FUN_1008_100d | 100d..103b | api10+0x74: (dword param, w@+0xc, w@+0xa), add sp,8 |
//! | FUN_1008_103c | 103c..106a | api10+0x78: identical shape |
//! | FUN_1008_1daa | 1daa..1dce | stdcall retf 0xa: param > 0 → UnLockSegment(-1) (one-word import); ax = 1 |
//! | FUN_1008_1dd1 | 1dd1..1de8 | stdcall retf 2: ax = 1 |
//!
//! FUN_1008_01c9's ctor layout (asm): tag 0x1da5 @+0 (`s__ld__ld__hd__hd_11c0_1d9b
//! + 10` — additive render), vptr word @+2 = 0x1008 (segment selector,
//! `s_In_the_full_version…_11c0_0fcf + 0x39`), +4 dword = 0, +8 = 0xffff,
//! +0x10/+0x12 = 0xffff, +0xe = the mask param; api10+0x0 (mask & 0x3fff,
//! dword 0, far param-pair) → dx:ax → +0xc/+0xa; 47eb block push; near
//! call FUN_1008_059c(this); tally.
//!
//! ## Corrections (asm wins; disassembled full-range this wave)
//! * api10 slot +0x10 takes ONE word (asm 0443..044f and 06b0..06bc:
//!   `push word es:[bx+8]` + `add sp,2`). The landed `api10_0x10(Far)`
//!   modeled that word as a far arg before the full disassembly — it is
//!   memory-equivalent for the landed 03c3 test and stays; the movers use
//!   the word-exact `api10_0x10_w`.
//! * The 059c create-call's trailing pair is the raw literal
//!   `push ds; push 0x88` (asm 060d/060e — the decomp renders it
//!   `s_Click…_11c0_11b7 + 9`), and the +0x120/+0x1f4 leading words are
//!   raw `0xffff, 0xffff` (Ghidra additive renders, not string pointers).
//! * 059c/0823 re-read `this+0xxe` / byte `this+0xf` from memory at every
//!   gate (asm 05c3/05e2/0650/06cd/0762, 084a/0869/08cd/097f) — the ports
//!   re-read too (an api call may mutate the token between gates).
//!
//! ## Census (flanking bodies found in this wave's full-range windows)
//! * `0x0324..0x03c2` — Ghidra-unemitted ctor twin between 0284 and 03c3:
//!   allocs 0x14 when `[bp+6]==0`, tags 0x1da5/vptr (fixup kind=2 tf=4 →
//!   vtable 1008:1d9d), copies `w es:[bp+0xa]+0xe → this+0xe`, then 4f10
//!   slot +8 with (w [bp+0xa]+0xc, w [bp+0xa]+0xa) → +0xc/+0xa (asm
//!   0324..03c2). PORTED this wave as [`FUN_1008_0324`].
//! * `0x0bb3..0x0bdd` — Ghidra-unemitted 0b88 twin: identical shape,
//!   4f10 slot +0x20 (asm 0bc7..0bd7). PORTED this wave as
//!   [`FUN_1008_0bb3`].
//! * The decomp-emitted forwarder band 0bde..0ef8 (slots +0x24/+0x38/
//!   +0x3c/+0x44/+0x58/+0x5c) remains unported, as before this wave —
//!   separate debt (the wave-34 flag; the 1160 loader band calls
//!   0bde/0d71/0d94→119e/0ec1/126f/138c/13b8 from seg_tails_c).
//!
//! **Status: unwired infrastructure** — zero render delta.

#![allow(non_snake_case)]

use crate::maint::{DGROUP_SEG, Far};

pub const SEG_1008: u16 = 0x1008;
/// The event/token tag (additive render `s__ld__ld__hd__hd_11c0_1d9b + 10`).
pub const TAG_TOKEN: u16 = 0x1da5;

/// Exact-push-shape host surface (house law).
pub trait Seg1008Host {
    // far memory
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_byte(&self, p: Far) -> u8;
    fn get_dword(&self, p: Far) -> u32;

    // RTL imports (landed twins in crate::seg1000)
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// the 8-byte ss:stack block push (0548@056b: dx=ss, ax=lea [bp+0xa],
    /// cx=8 → landed twin crate::seg1000::FUN_1000_47eb family).
    fn block_push_1000_47eb(&mut self, src: Far, bytes: u16);
    fn stack_check_1000_4106(&mut self, _n: u16) {}

    // engine imports
    /// `lcall 1008:059c` / near-call — the mover arm 1. Pinned call-order
    /// seam for the landed 01c9/0548 fixtures; the 1:1 body is ported below
    /// as `FUN_1008_059c` (its four param words arrive through the caller's
    /// 47eb block push, which this seam does not carry).
    fn mover_059c(&mut self, this: Far);
    /// `lcall 1008:0823` — mover arm 2. Same seam-vs-ported split as
    /// mover_059c (ported below as `FUN_1008_0823`).
    fn mover_0823(&mut self, this: Far);
    /// KERNEL UnLockSegment(-1) — one-word import (1daa@1dc3).
    fn unlock_segment(&mut self, seg: u16);

    // api seams
    /// `les bx,[0x4f10]; lcall es:[bx+0x0]` — (mask & 0x3fff word, dword 0,
    /// far pair) → dx:ax (01c9@024a site).
    fn api10_0x0(&mut self, mask: u16, zero: u32, pair: Far) -> u32;
    /// `les bx,[0x4f0c]; lcall es:[bx+0x78]` — two words (w@+4, w@+6) →
    /// far result (03c3@+0x78 site).
    fn api0_0x78(&mut self, a: u16, b: u16) -> Far;
    /// `les bx,[0x4f10]; lcall es:[bx+0x10]` — one far arg → dword
    /// (03c3@+0x10 site).
    fn api10_0x10(&mut self, p: Far) -> u32;
    /// `les bx,[0x4f10]; lcall es:[bx+0x74]` — (dword, word, word), add
    /// sp,8 (100d).
    fn api10_0x74(&mut self, dword: u32, a: u16, b: u16);
    /// `les bx,[0x4f10]; lcall es:[bx+0x78]` — same shape as 0x74 (103c).
    fn api10_0x78(&mut self, dword: u32, a: u16, b: u16);

    // ---- wave-30 mover surfaces (059c/0823/0b88/0284) ----
    // Arg order = callee order (last-pushed word first); each doc gives the
    // raw push sequence with asm cites.

    /// `les bx,[0x4f0c]; lcall es:[bx+0x1f0]` — pushes (1|0) → ax, add
    /// sp,2 (059c@05cb..05d6 and @05e9..05f4; 0823@0852..085d/0870..087b).
    fn api0_0x1f0(&mut self, w: u16) -> u16;
    /// `les bx,[0x4f0c]; lcall es:[bx+0x148]` — pushes (mask&0x3fff, di,
    /// si, dword 0, ds, 0x88) → callee args (Far ds:0x88, 0, si, di, mask),
    /// add sp,0xe → ax (059c@0600..061a).
    fn api0_0x148(&mut self, ds_ptr: Far, zero: u32, si: u16, di: u16, mask14: u16) -> u16;
    /// `les bx,[0x4f10]; lcall es:[bx+0xc]` — pushes (w@+0xc, w@+0xa,
    /// w@+8) → callee args (w8, wa, wb), add sp,6; void (059c@0633..064a).
    fn api10_0xc(&mut self, w8: u16, wa: u16, wb: u16);
    /// `les bx,[0x4f0c]; lcall es:[bx+0xe4]` — pushes (this.seg, this.off,
    /// w@+8) → callee args (w8, Far this), add sp,6; void
    /// (059c@0658..066e).
    fn api0_0xe4(&mut self, w8: u16, this: Far);
    /// `les bx,[0x4f0c]; lcall es:[bx+0x120]` — pushes (0xffff, 0xffff,
    /// w@+8) → callee args (w8, 0xffff, 0xffff), add sp,6; void
    /// (059c@0671..0687).
    fn api0_0x120(&mut self, w8: u16, f1: u16, f2: u16);
    /// `les bx,[0x4f0c]; lcall es:[bx+4]` — pushes (w2, w3, w@+8) → callee
    /// args (w8, w3, w2), add sp,6 → dx:ax (059c@068a..06a9).
    fn api0_0x4(&mut self, w8: u16, w3: u16, w2: u16) -> u32;
    /// `les bx,[0x4f10]; lcall es:[bx+0x10]` — ONE word push → dx:ax
    /// (`push word es:[bx+8]`, add sp,2 — 059c@06b0..06bc, 03c3@0443..044f).
    /// Word-exact surface; see the header shape correction.
    fn api10_0x10_w(&mut self, w8: u16) -> u32;
    /// `les bx,[0x4f0c]; lcall es:[bx+0x44]` — pushes (w2, w3, w@+6,
    /// w@+4) → callee args (Far{off=+4, seg=+6}, w3, w2), add sp,8; void
    /// (0823@0884..089d).
    fn api0_0x44(&mut self, p: Far, w3: u16, w2: u16);
    /// `les bx,[0x4f0c]; lcall es:[bx+0x14c]` — pushes (di, si, w@+8) →
    /// callee args (w8, si, di), add sp,6; void (0823@08a0..08b2).
    fn api0_0x14c(&mut self, w8: u16, si: u16, di: u16);
    /// `les bx,[0x4f0c]; lcall es:[bx+0x124]` — same trio as 0x14c
    /// (0823@08b5..08c7).
    fn api0_0x124(&mut self, w8: u16, si: u16, di: u16);
    /// `les bx,[0x4f0c]; lcall es:[bx+0x200]` — one word → void; guarded
    /// by `(i16)this+0x10 >= 0` (0823@08da..08f1) and `(i16)this+0x12 >= 0`
    /// (0823@098b..09a2).
    fn api0_0x200(&mut self, w: u16);
    /// `les bx,[0x4f0c]; lcall es:[bx+0x1f4]` — pushes (0xffff, 0xffff,
    /// mode 1|0, ss, lea rect) → callee args (Far ss:rect, mode, 0xffff,
    /// 0xffff), add sp,0xa → ax (059c@06f4..070a arm 1 / @0788..079e arm 2;
    /// 0823@0911..0927 / @09c2..09d8).
    fn api0_0x1f4(&mut self, rect: Far, mode: u16, f1: u16, f2: u16) -> u16;
    /// `les bx,[0x4f0c]; lcall es:[bx+0x204]` — pushes (this.seg,
    /// this.off, handle) → callee args (handle, Far this), add sp,6; void
    /// (059c@0714..072a/@07a8..07be; 0823@0931..0947/@09e2..09f8).
    fn api0_0x204(&mut self, w: u16, this: Far);
    /// `les bx,[0x4f0c]; lcall es:[bx+0x108]` — pushes (w@+8, ss, lea
    /// out-dword) → callee args (Far ss:out, w8), add sp,6; void — the
    /// callee fills *out (059c@072d..0742; 0823@094a..095f).
    fn api0_0x108(&mut self, out: Far, w8: u16);
    /// `les bx,[0x4f0c]; lcall es:[bx+0x21c]` — pushes (dword v, dword 0,
    /// handle) → callee args (handle, 0, v), add sp,0xa; void
    /// (059c@0745..075c/@07c8..07dd; 0823@0962..0979/@0a00..0a17).
    fn api0_0x21c(&mut self, w: u16, zero: u32, v: u32);
    /// `les bx,[0x4f0c]; lcall es:[bx+0x214]` — pushes (dword v, 4,
    /// handle) → callee args (handle, 4, v), add sp,8; void
    /// (059c@07e9..07fd; 0823@0a23..0a37).
    fn api0_0x214(&mut self, w: u16, k: u16, v: u32);
    /// `les bx,[0x4f10]; lcall es:[bx+0x1c]` — pushes (w@+0xc, w@+0xa) →
    /// callee args (a=+0xa, b=+0xc), add sp,4; void (0b88@0b9c..0bac).
    fn api10_0x1c(&mut self, a: u16, b: u16);
    /// `les bx,[0x4f10]; lcall es:[bx+8]` — pushes (w@+0xc, w@+0xa) →
    /// callee args (a=+0xa, b=+0xc), add sp,4 → dx:ax (0324@0395..03a5;
    /// the 0324 ctor-twin store into +0xa/+0xc).
    fn api10_0x8(&mut self, a: u16, b: u16) -> u32;
    /// `les bx,[0x4f10]; lcall es:[bx+0x20]` — same two-word shape as
    /// api10_0x1c, void (0bb3@0bc7..0bd7; the 0b88 twin through slot
    /// +0x20).
    fn api10_0x20(&mut self, a: u16, b: u16);

    fn tally_inc(&mut self);
    fn tally(&self) -> u32;
}

/// Synthetic ss segment for the movers' bp-relative locals — the 0548
/// placeholder convention (`fffe:fffa`); slot offset = `0x10000 + disp`
/// (bp rendered 0x10000): `[bp-0xe]` → 0xfff2, `[bp-0x1e]` → 0xffe2.
pub const SS_LOCAL_SEG: u16 = 0xfffe;

/// `FUN_1008_100d(this, param)` — asm `0x100d..0x103b`: `push dword
/// [bp+0xa]; push w es:[bx+0xc]; push w es:[bx+0xa]; lcall es:[bx+0x74]`
/// (4f10 table), `add sp,8`; void.
pub fn FUN_1008_100d(env: &mut dyn Seg1008Host, this: Far, dword: u32) {
    let b = env.get_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg });
    let a = env.get_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg });
    env.api10_0x74(dword, b, a);
}

/// `FUN_1008_103c(this, param)` — asm `0x103c..0x106a`: the 100d shape
/// through api10+0x78.
pub fn FUN_1008_103c(env: &mut dyn Seg1008Host, this: Far, dword: u32) {
    let b = env.get_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg });
    let a = env.get_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg });
    env.api10_0x78(dword, b, a);
}

/// `FUN_1008_0548(this, w2, w3, w4)` — asm `0x0548..0x059b`: this+8 == -1
/// → 47eb block push (ss:bp+0xa, 8 bytes) + FUN_1008_059c(this); else the
/// same into FUN_1008_0823(this). Both movers are CENSUS bodies — the
/// dispatch order and the 8-byte block push are pinned here.
pub fn FUN_1008_0548(env: &mut dyn Seg1008Host, this: Far, w2: u16, w3: u16, w4: u16) {
    let sel = env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg });
    let _ = (w2, w3, w4); // the pushed param window the block push copies
    env.block_push_1000_47eb(
        Far { off: 0xfffa, seg: 0xfffe }, // placeholder replaced in tests via events
        8,
    );
    if sel == 0xffff {
        env.mover_059c(this);
    } else {
        env.mover_0823(this);
    }
}

/// `FUN_1008_1daa(param)` — asm `0x1daa..0x1dce`: stdcall (retf 0xa);
/// param (word @[bp+0xa]) > 0 → `push -1; lcall` UnLockSegment(-1); ax = 1.
pub fn FUN_1008_1daa(env: &mut dyn Seg1008Host, param: u16) -> u16 {
    if param > 0 {
        env.unlock_segment(0xffff);
    }
    1
}

/// `FUN_1008_1dd1()` — asm `0x1dd1..0x1de8`: stdcall (retf 2); ax = 1.
pub fn FUN_1008_1dd1() -> u16 {
    1
}

/// `FUN_1008_03c3(this, param_2)` — asm `0x03c3..0x045d` (decomp-verified):
/// null → alloc(0x14) (both-zero → tally-only); vptr word @+2 = 0x1008;
/// tag 0x1da5 @+0; word @+0xe = 0; words @+0x10/+0x12 = 0xffff; +4 dword =
/// param_2; api0+0x78(w@+4, w@+6) → far → +8; api10+0x10(far +8) → dword →
/// +0xa/+0xc; tally; returns this.
pub fn FUN_1008_03c3(env: &mut dyn Seg1008Host, this: Far, param_2: u32) -> Far {
    let mut this = this;
    if this.off == 0 && this.seg == 0 {
        this = env.alloc_1000_402a(0x14);
        if this.off == 0 && this.seg == 0 {
            env.tally_inc();
            return this;
        }
    }
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1008);
    env.put_word(this, TAG_TOKEN);
    env.put_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }, 0);
    env.put_word(Far { off: this.off.wrapping_add(0x10), seg: this.seg }, 0xffff);
    env.put_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg }, 0xffff);
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, param_2);
    let a = env.get_word(Far { off: this.off.wrapping_add(4), seg: this.seg });
    let b = env.get_word(Far { off: this.off.wrapping_add(6), seg: this.seg });
    let p = env.api0_0x78(a, b);
    env.put_word(Far { off: this.off.wrapping_add(8), seg: this.seg }, p.off);
    env.put_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, p.seg);
    let v = env.api10_0x10(p);
    env.put_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, v as u16);
    env.put_word(
        Far { off: this.off.wrapping_add(0xc), seg: this.seg },
        (v >> 16) as u16,
    );
    env.tally_inc();
    this
}

/// `FUN_1008_01c9(this, mask, pw1, pw2, pw3)` — asm `0x01c9..0x0273`
/// (decomp-verified): null → alloc(0x14) (both-zero → tally-only 0273);
/// vptr word @+2 = 0x1008; tag 0x1da5 @+0; +0xe = mask (the caller dword's
/// word @+0x14 window); +8/+0x10/+0x12 = 0xffff; +4 dword = 0; api10+0x0
/// (mask & 0x3fff, dword 0, far param-pair) → dx:ax → +0xc/+0xa; 47eb
/// block push; near-call FUN_1008_059c(this); tally; returns this.
pub fn FUN_1008_01c9(
    env: &mut dyn Seg1008Host,
    this: Far,
    mask: u16,
    pair: Far,
) -> Far {
    let mut this = this;
    if this.off == 0 && this.seg == 0 {
        this = env.alloc_1000_402a(0x14);
        if this.off == 0 && this.seg == 0 {
            env.tally_inc();
            return this;
        }
    }
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1008);
    env.put_word(this, TAG_TOKEN);
    env.put_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }, mask);
    env.put_word(Far { off: this.off.wrapping_add(8), seg: this.seg }, 0xffff);
    env.put_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg }, 0xffff);
    env.put_word(Far { off: this.off.wrapping_add(0x10), seg: this.seg }, 0xffff);
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0);
    let v = env.api10_0x0(mask & 0x3fff, 0, pair);
    env.put_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, v as u16);
    env.put_word(
        Far { off: this.off.wrapping_add(0xc), seg: this.seg },
        (v >> 16) as u16,
    );
    env.block_push_1000_47eb(Far { off: 0, seg: 0 }, 8);
    env.mover_059c(this);
    env.tally_inc();
    this
}

/// `FUN_1008_0284(this, pair, mask)` — asm `0x0284..0x0323` (decomp
/// main16_raw.c:5567-5645). Frame: this dword @[bp+6], far pair
/// @[bp+0xa/+0xc], mask @[bp+0xe] (`mov si,[bp+0xe]`, asm 0296). Null →
/// alloc(0x14) (asm 029e..02b2; both-zero → tally-only 0313); vptr word
/// @+2 = 0x1008 (fixup-patched, asm 02b7); tag 0x1da5 @+0 (02bd); +0xe =
/// mask (02c5); +8/+0x12/+0x10 = 0xffff (02cc/02d8/02df); +4 dword = 0
/// (02e6); api10+0x0 (mask & 0x3fff, dword 0, far pair) → dx:ax →
/// +0xc/+0xa (02ef..030f); tally (0313); returns this in dx:ax (0319..031c).
pub fn FUN_1008_0284(env: &mut dyn Seg1008Host, this: Far, pair: Far, mask: u16) -> Far {
    let mut this = this;
    if this.off == 0 && this.seg == 0 {
        this = env.alloc_1000_402a(0x14); // asm 02a0..02ad
        if this.off == 0 && this.seg == 0 {
            env.tally_inc(); // asm 0313
            return this;
        }
    }
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1008);
    env.put_word(this, TAG_TOKEN);
    env.put_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }, mask);
    env.put_word(Far { off: this.off.wrapping_add(8), seg: this.seg }, 0xffff);
    env.put_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg }, 0xffff);
    env.put_word(Far { off: this.off.wrapping_add(0x10), seg: this.seg }, 0xffff);
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0);
    let v = env.api10_0x0(mask & 0x3fff, 0, pair);
    env.put_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, (v >> 16) as u16);
    env.put_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, v as u16);
    env.tally_inc();
    this
}

/// `FUN_1008_059c(this, w2, w3, w4, w5)` — asm `0x059c..0x0822` (decomp
/// main16_raw.c:5715-5986). Frame: this @[bp+6], w2..w5 @[bp+0xa..+0x10];
/// `si = w5 - w3`, `di = w4 - w2` (05b0..05be, signed 16-bit). Gates
/// re-read memory each time (05c3/05e2/0650/06cd/0762):
/// * `w@this+0xe & 0x8000` → si -= api0+0x1f0(1) (05cb..05dc, res [bp-4]);
/// * `b@this+0xf & 0x40` → di -= api0+0x1f0(0) (05e9..05fa, res [bp-6]);
/// * api0+0x148(ds:0x88, 0, si, di, mask&0x3fff) → handle → this+8
///   (0600..0620); handle == 0 → dword +0xa/+4 = 0, stop (0627/0802..0811);
/// * api10+0xc(w@+8, w@+0xa, w@+0xc) (0633..064a);
/// * `w@+0xe & 0xc000` → api0+0xe4(w@+8, this), api0+0x120(w@+8, 0xffff,
///   0xffff) (0650..0687);
/// * api0+0x4(w@+8, w3, w2) → dword → +4 (068a..06a9);
/// * api10+0x10(word w@+8) → dword → +0xa/+0xc (06b0..06c6);
/// * `w@+0xe & 0x8000` → RECT1 [bp-0xe]={w2, w5-res1, w2+di, w5}
///   (06d7..06f1), api0+0x1f4(FFFE:FFF2, 1) → +0x10 (06f4..0710),
///   api0+0x204 (0714..072a), api0+0x108(FFFE:FFE2, w@+8) (072d..0742),
///   api0+0x21c(+0x10, 0, dword [bp-0x1e]) (0745..075c);
/// * `b@+0xf & 0x40` → RECT2 [bp-0x16]={w4-res2, w4, w5, w3+si}
///   (076b..0785), api0+0x1f4(FFFE:FFEA, 0) → +0x12 (0788..07a4),
///   api0+0x204 (07a8..07be), api0+0x21c(+0x12, 0, (i32)(i16)(si<<2))
///   (07c1..07dd), api0+0x214(+0x12, 4, (i32)(si/2)) (07e0..07fd).
pub fn FUN_1008_059c(env: &mut dyn Seg1008Host, this: Far, w2: u16, w3: u16, w4: u16, w5: u16) {
    let mut si = w5.wrapping_sub(w3) as i16; // asm 05b0..05b6
    let mut di = w4.wrapping_sub(w2) as i16; // asm 05b8..05be
    let mut res1 = 0i16; // [bp-4]
    let mut res2 = 0i16; // [bp-6]
    if env.get_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }) & 0x8000 != 0 {
        res1 = env.api0_0x1f0(1) as i16;
        si = si.wrapping_sub(res1);
    }
    if env.get_byte(Far { off: this.off.wrapping_add(0xf), seg: this.seg }) & 0x40 != 0 {
        res2 = env.api0_0x1f0(0) as i16;
        di = di.wrapping_sub(res2);
    }
    let handle = env.api0_0x148(
        Far { off: 0x88, seg: DGROUP_SEG }, // raw push ds; push 0x88 (asm 060d/060e)
        0,
        si as u16,
        di as u16,
        env.get_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }) & 0x3fff, // asm 0600..0607
    );
    env.put_word(Far { off: this.off.wrapping_add(8), seg: this.seg }, handle);
    if handle == 0 {
        env.put_dword(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, 0);
        env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0);
        return; // asm 0802..0811 → 081a epilogue
    }
    // asm re-reads this+8 / this+0xe from memory at every site
    // (063e/0661/067a/0693/06b0, 0650/06cd) — model that exactly.
    env.api10_0xc(
        env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg }),
        env.get_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }),
        env.get_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg }),
    );
    if env.get_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }) & 0xc000 != 0 {
        env.api0_0xe4(
            env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg }),
            this,
        );
        env.api0_0x120(
            env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg }),
            0xffff,
            0xffff,
        );
    }
    let v = env.api0_0x4(
        env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg }),
        w3,
        w2,
    );
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, v);
    let v = env.api10_0x10_w(env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg }));
    env.put_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, (v >> 16) as u16);
    env.put_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }, v as u16);
    if env.get_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }) & 0x8000 != 0 {
        // RECT1 [bp-0xe] (asm write order 06d7/06dd/06e5/06ee → slots
        // 0xfff2/0xfff6/0xfff4/0xfff8)
        env.put_word(Far { off: 0xfff2, seg: SS_LOCAL_SEG }, w2);
        env.put_word(
            Far { off: 0xfff6, seg: SS_LOCAL_SEG },
            w2.wrapping_add(di as u16),
        );
        env.put_word(
            Far { off: 0xfff4, seg: SS_LOCAL_SEG },
            w5.wrapping_sub(res1 as u16),
        );
        env.put_word(Far { off: 0xfff8, seg: SS_LOCAL_SEG }, w5);
        let h = env.api0_0x1f4(Far { off: 0xfff2, seg: SS_LOCAL_SEG }, 1, 0xffff, 0xffff);
        env.put_word(Far { off: this.off.wrapping_add(0x10), seg: this.seg }, h);
        env.api0_0x204(h, this);
        let out = Far { off: 0xffe2, seg: SS_LOCAL_SEG }; // [bp-0x1e]
        env.api0_0x108(
            out,
            env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg }), // asm 0730
        );
        let dv = env.get_dword(out); // push dword [bp-0x1e] (asm 0745)
        env.api0_0x21c(h, 0, dv);
    }
    if env.get_byte(Far { off: this.off.wrapping_add(0xf), seg: this.seg }) & 0x40 != 0 {
        // RECT2 [bp-0x16] (asm write order 076b/0774/077a/0780 → slots
        // 0xffea/0xffee/0xffec/0xfff0)
        env.put_word(
            Far { off: 0xffea, seg: SS_LOCAL_SEG },
            w4.wrapping_sub(res2 as u16),
        );
        env.put_word(Far { off: 0xffee, seg: SS_LOCAL_SEG }, w5);
        env.put_word(Far { off: 0xffec, seg: SS_LOCAL_SEG }, w4);
        env.put_word(
            Far { off: 0xfff0, seg: SS_LOCAL_SEG },
            w3.wrapping_add(si as u16),
        );
        let h = env.api0_0x1f4(Far { off: 0xffea, seg: SS_LOCAL_SEG }, 0, 0xffff, 0xffff);
        env.put_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg }, h);
        env.api0_0x204(h, this);
        let wide = si.wrapping_shl(2) as i32; // shl ax,2 + cwde (asm 07c1..07c6)
        env.api0_0x21c(h, 0, wide as u32);
        let half = (si / 2) as i32; // cdq/sub ax,dx/sar 1/cwde (asm 07e0..07e7)
        env.api0_0x214(h, 4, half as u32);
    }
}

/// `FUN_1008_0823(this, w2, w3, w4, w5)` — asm `0x0823..0x0a42` (decomp
/// main16_raw.c:5987-6289). Same si/di setup and +0x1f0 gates as 059c
/// (0837..0881), then — no create/zero arm, this+8 is assumed live:
/// * api0+0x44(Far{off=+4, seg=+6}, w3, w2) (0884..089d);
/// * api0+0x14c(w@+8, si, di), api0+0x124(w@+8, si, di) (08a0..08c7);
/// * `w@+0xe & 0x8000` → if (i16)w@+0x10 >= 0: api0+0x200(w@+0x10)
///   (08cd..08f1); RECT1 [bp-0xe]={w2, w5-res1, w2+di, w5} (08f4..090e);
///   api0+0x1f4(FFFE:FFF2, 1) → +0x10 (0911..092d); api0+0x204 (0931..0947);
///   api0+0x108(FFFE:FFE2, w@+8) (094a..095f); api0+0x21c(+0x10, 0,
///   dword [bp-0x1e]) (0962..0979);
/// * `b@+0xf & 0x40` → if (i16)w@+0x12 >= 0: api0+0x200(w@+0x12)
///   (097f..09a2); RECT2 [bp-0x16]={w4-res2, w4, w5, w3+si} (09a5..09bf);
///   api0+0x1f4(FFFE:FFEA, 0) → +0x12 (09c2..09de); api0+0x204 (09e2..09f8);
///   api0+0x21c(+0x12, 0, (i32)(i16)(si<<2)) (09fb..0a17);
///   api0+0x214(+0x12, 4, (i32)(si/2)) (0a1a..0a37).
pub fn FUN_1008_0823(env: &mut dyn Seg1008Host, this: Far, w2: u16, w3: u16, w4: u16, w5: u16) {
    let mut si = w5.wrapping_sub(w3) as i16; // asm 0837..083d
    let mut di = w4.wrapping_sub(w2) as i16; // asm 083f..0845
    let mut res1 = 0i16; // [bp-4]
    let mut res2 = 0i16; // [bp-6]
    if env.get_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }) & 0x8000 != 0 {
        res1 = env.api0_0x1f0(1) as i16;
        si = si.wrapping_sub(res1);
    }
    if env.get_byte(Far { off: this.off.wrapping_add(0xf), seg: this.seg }) & 0x40 != 0 {
        res2 = env.api0_0x1f0(0) as i16;
        di = di.wrapping_sub(res2);
    }
    env.api0_0x44(
        Far {
            off: env.get_word(Far { off: this.off.wrapping_add(4), seg: this.seg }),
            seg: env.get_word(Far { off: this.off.wrapping_add(6), seg: this.seg }),
        },
        w3,
        w2,
    );
    // asm re-reads this+8 / this+0xe at every site (08a5/08ba/094d, 08cd)
    env.api0_0x14c(
        env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg }),
        si as u16,
        di as u16,
    );
    env.api0_0x124(
        env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg }),
        si as u16,
        di as u16,
    );
    if env.get_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }) & 0x8000 != 0 {
        if (env.get_word(Far { off: this.off.wrapping_add(0x10), seg: this.seg }) as i16) >= 0 {
            let h = env.get_word(Far { off: this.off.wrapping_add(0x10), seg: this.seg });
            env.api0_0x200(h);
        }
        // RECT1 [bp-0xe] (asm write order 08f4/08fa/0902/090b → slots
        // 0xfff2/0xfff6/0xfff4/0xfff8)
        env.put_word(Far { off: 0xfff2, seg: SS_LOCAL_SEG }, w2);
        env.put_word(
            Far { off: 0xfff6, seg: SS_LOCAL_SEG },
            w2.wrapping_add(di as u16),
        );
        env.put_word(
            Far { off: 0xfff4, seg: SS_LOCAL_SEG },
            w5.wrapping_sub(res1 as u16),
        );
        env.put_word(Far { off: 0xfff8, seg: SS_LOCAL_SEG }, w5);
        let h = env.api0_0x1f4(Far { off: 0xfff2, seg: SS_LOCAL_SEG }, 1, 0xffff, 0xffff);
        env.put_word(Far { off: this.off.wrapping_add(0x10), seg: this.seg }, h);
        env.api0_0x204(h, this);
        let out = Far { off: 0xffe2, seg: SS_LOCAL_SEG }; // [bp-0x1e]
        env.api0_0x108(
            out,
            env.get_word(Far { off: this.off.wrapping_add(8), seg: this.seg }), // asm 094d
        );
        let dv = env.get_dword(out); // push dword [bp-0x1e] (asm 0962)
        env.api0_0x21c(h, 0, dv);
    }
    if env.get_byte(Far { off: this.off.wrapping_add(0xf), seg: this.seg }) & 0x40 != 0 {
        if (env.get_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg }) as i16) >= 0 {
            let h = env.get_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg });
            env.api0_0x200(h);
        }
        // RECT2 [bp-0x16] (asm write order 09a5/09ae/09b4/09ba → slots
        // 0xffea/0xffee/0xffec/0xfff0)
        env.put_word(
            Far { off: 0xffea, seg: SS_LOCAL_SEG },
            w4.wrapping_sub(res2 as u16),
        );
        env.put_word(Far { off: 0xffee, seg: SS_LOCAL_SEG }, w5);
        env.put_word(Far { off: 0xffec, seg: SS_LOCAL_SEG }, w4);
        env.put_word(
            Far { off: 0xfff0, seg: SS_LOCAL_SEG },
            w3.wrapping_add(si as u16),
        );
        let h = env.api0_0x1f4(Far { off: 0xffea, seg: SS_LOCAL_SEG }, 0, 0xffff, 0xffff);
        env.put_word(Far { off: this.off.wrapping_add(0x12), seg: this.seg }, h);
        env.api0_0x204(h, this);
        let wide = si.wrapping_shl(2) as i32; // shl ax,2 + cwde (asm 09fb..0a00)
        env.api0_0x21c(h, 0, wide as u32);
        let half = (si / 2) as i32; // cdq/sub ax,dx/sar 1/cwde (asm 0a1a..0a21)
        env.api0_0x214(h, 4, half as u32);
    }
}

/// `FUN_1008_0b88(this)` — asm `0x0b88..0x0bb2` (decomp
/// main16_raw.c:6290-6440): stack-check prologue only, then
/// `les bx,[bp+6]; push w es:[bx+0xc]; push w es:[bx+0xa];
/// les bx,[0x4f10]; lcall es:[bx+0x1c]; add sp,4` (0b99..0bac); void.
pub fn FUN_1008_0b88(env: &mut dyn Seg1008Host, this: Far) {
    let b = env.get_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg }); // asm 0b9c
    let a = env.get_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }); // asm 0ba0
    env.api10_0x1c(a, b);
}

/// `FUN_1008_0324(this, pair)` — asm `0x0324..0x03c2` (Ghidra-unemitted;
/// the census twin between 0284 and 03c3). `this` dword @[bp+6], `pair`
/// far @[bp+0xa]. Null → `alloc(0x14)` (asm 033c..0349; both-zero →
/// tally-only 03b3); vptr word @+2 = 0x1008 (fixup kind=2 tf=4 at asm
/// 0357 → vtable 1008:1d9d, additive law — the raw `00 00` imm wins);
/// tag 0x1da5 @+0 (asm 0359); `w [pair+0xe] → this+0xe` (asm
/// 0361..0368); +8/+0x12/+0x10 = 0xffff (036c..0385); +4 dword = 0
/// (0386..0391); api10 slot +8 with (w [pair+0xc], w [pair+0xa]) →
/// callee (a=+0xa, b=+0xc) → dx:ax → +0xc/+0xa (0392..03a5, store
/// 03a8..03b1); tally (03b3); returns this in dx:ax (03b9..03c2).
pub fn FUN_1008_0324(env: &mut dyn Seg1008Host, this: Far, pair: Far) -> Far {
    env.stack_check_1000_4106(0); // asm 0330..0334
    let mut this = this;
    if this == Far::NULL {
        this = env.alloc_1000_402a(0x14); // asm 033c..0343
        if this == Far::NULL {
            env.tally_inc(); // asm 03b3..03b8 runs before the return
            return Far::NULL; // asm 034c..034e
        }
    }
    let at = |d: u16| Far { off: this.off.wrapping_add(d), seg: this.seg };
    env.put_word(at(2), SEG_1008); // asm 0353..0358 (fixup → 1008:1d9d)
    env.put_word(at(0), TAG_TOKEN); // asm 0359..035e
    env.put_word(at(0xe), env.get_word(Far { off: pair.off.wrapping_add(0xe), seg: pair.seg })); // asm 0361..0368
    env.put_word(at(8), 0xffff); // asm 036c..0374
    env.put_word(at(0x12), 0xffff); // asm 0375..037e
    env.put_word(at(0x10), 0xffff); // asm 037f..0385
    env.put_dword(at(4), 0); // asm 0386..0391
    let b = env.get_word(Far { off: pair.off.wrapping_add(0xc), seg: pair.seg }); // asm 0395
    let a = env.get_word(Far { off: pair.off.wrapping_add(0xa), seg: pair.seg }); // asm 0399
    let r = env.api10_0x8(a, b); // asm 039d..03a5
    env.put_word(at(0xc), (r >> 16) as u16); // asm 03a8..03ab (+0xc = dx)
    env.put_word(at(0xa), r as u16); // asm 03af (+0xa = ax)
    env.tally_inc(); // asm 03b3..03b8
    this // asm 03b9..03c2
}

/// `FUN_1008_0bb3(this)` — asm `0x0bb3..0x0bdd` (Ghidra-unemitted; the
/// 0b88 twin through api10 slot +0x20): stack-check prologue only, then
/// `les bx,[bp+6]; push w es:[bx+0xc]; push w es:[bx+0xa];
/// les bx,[0x4f10]; lcall es:[bx+0x20]; add sp,4` (0bc4..0bd9); void.
pub fn FUN_1008_0bb3(env: &mut dyn Seg1008Host, this: Far) {
    let b = env.get_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg }); // asm 0bc7
    let a = env.get_word(Far { off: this.off.wrapping_add(0xa), seg: this.seg }); // asm 0bcb
    env.api10_0x20(a, b);
}

// =====================================================================
// Tests
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;

    #[derive(Default)]
    struct Fixture {
        far: std::collections::BTreeMap<u32, u8>,
        tally: u32,
        allocs: Vec<(u16, Far)>,
        fail_alloc: bool,
        events: Vec<String>,
        api10_0_answer: u32,
        api10_8_answer: u32,
        api0_78_answer: Far,
        api10_10_answer: u32,
        api0_1f0_answers: std::collections::VecDeque<u16>,
        api0_148_answer: u16,
        api0_4_answer: u32,
        api10_10w_answer: u32,
        api0_1f4_answers: std::collections::VecDeque<u16>,
        api0_108_fill: u32,
    }

    fn key(p: Far) -> u32 {
        ((p.seg as u32) << 16) | p.off as u32
    }

    fn fstr(p: Far) -> String {
        format!("{:x}:{:x}", p.seg, p.off)
    }

    impl Fixture {
        fn block(&mut self) -> Far {
            Far { off: 0x5020 + self.allocs.len() as u16 * 0x20, seg: 0x4000 }
        }
        fn w(&self, base: Far, off: u16) -> u16 {
            self.get_word(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
        fn dw(&self, base: Far, off: u16) -> u32 {
            self.get_dword(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
    }

    impl Seg1008Host for Fixture {
        fn put_word(&mut self, p: Far, v: u16) {
            self.put_byte(p, v as u8);
            self.put_byte(Far { off: p.off.wrapping_add(1), seg: p.seg }, (v >> 8) as u8);
        }
        fn put_byte(&mut self, p: Far, v: u8) {
            self.far.insert(key(p), v);
        }
        fn put_dword(&mut self, p: Far, v: u32) {
            for i in 0..4 {
                self.put_byte(Far { off: p.off.wrapping_add(i), seg: p.seg }, (v >> (8 * i)) as u8);
            }
        }
        fn get_word(&self, p: Far) -> u16 {
            (self.get_dword(p) & 0xffff) as u16
        }
        fn get_byte(&self, p: Far) -> u8 {
            *self.far.get(&key(p)).unwrap_or(&0)
        }
        fn get_dword(&self, p: Far) -> u32 {
            let g = |i: u16| {
                *self
                    .far
                    .get(&key(Far { off: p.off.wrapping_add(i), seg: p.seg }))
                    .unwrap_or(&0) as u32
            };
            g(0) | g(1) << 8 | g(2) << 16 | g(3) << 24
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            if self.fail_alloc {
                return Far::NULL;
            }
            let f = self.block();
            self.allocs.push((bytes, f));
            f
        }
        fn block_push_1000_47eb(&mut self, src: Far, bytes: u16) {
            self.events.push(format!("47eb({}, {bytes})", fstr(src)));
        }
        fn mover_059c(&mut self, this: Far) {
            self.events.push(format!("059c({})", fstr(this)));
        }
        fn mover_0823(&mut self, this: Far) {
            self.events.push(format!("0823({})", fstr(this)));
        }
        fn unlock_segment(&mut self, seg: u16) {
            self.events.push(format!("unlock({seg:#x})"));
        }
        fn api10_0x0(&mut self, mask: u16, zero: u32, pair: Far) -> u32 {
            self.events
                .push(format!("api10_0({mask:#x},{zero},{})", fstr(pair)));
            self.api10_0_answer
        }
        fn api0_0x78(&mut self, a: u16, b: u16) -> Far {
            self.events.push(format!("api0_78({a},{b})"));
            self.api0_78_answer
        }
        fn api10_0x10(&mut self, p: Far) -> u32 {
            self.events.push(format!("api10_10({})", fstr(p)));
            self.api10_10_answer
        }
        fn api10_0x74(&mut self, dword: u32, a: u16, b: u16) {
            self.events.push(format!("api10_74({dword:#x},{b},{a})"));
        }
        fn api10_0x78(&mut self, dword: u32, a: u16, b: u16) {
            self.events.push(format!("api10_78({dword:#x},{b},{a})"));
        }
        fn api0_0x1f0(&mut self, w: u16) -> u16 {
            self.events.push(format!("api0_1f0({w})"));
            self.api0_1f0_answers.pop_front().unwrap_or(0)
        }
        fn api0_0x148(&mut self, ds_ptr: Far, zero: u32, si: u16, di: u16, mask14: u16) -> u16 {
            self.events
                .push(format!("api0_148({},{zero},{si},{di},{mask14:#x})", fstr(ds_ptr)));
            self.api0_148_answer
        }
        fn api10_0xc(&mut self, w8: u16, wa: u16, wb: u16) {
            self.events.push(format!("api10_c({w8},{wa},{wb})"));
        }
        fn api0_0xe4(&mut self, w8: u16, this: Far) {
            self.events.push(format!("api0_e4({w8},{})", fstr(this)));
        }
        fn api0_0x120(&mut self, w8: u16, f1: u16, f2: u16) {
            self.events.push(format!("api0_120({w8},{f1},{f2})"));
        }
        fn api0_0x4(&mut self, w8: u16, w3: u16, w2: u16) -> u32 {
            self.events.push(format!("api0_4({w8},{w3},{w2})"));
            self.api0_4_answer
        }
        fn api10_0x10_w(&mut self, w8: u16) -> u32 {
            self.events.push(format!("api10_10w({w8})"));
            self.api10_10w_answer
        }
        fn api0_0x44(&mut self, p: Far, w3: u16, w2: u16) {
            self.events.push(format!("api0_44({},{w3},{w2})", fstr(p)));
        }
        fn api0_0x14c(&mut self, w8: u16, si: u16, di: u16) {
            self.events.push(format!("api0_14c({w8},{si},{di})"));
        }
        fn api0_0x124(&mut self, w8: u16, si: u16, di: u16) {
            self.events.push(format!("api0_124({w8},{si},{di})"));
        }
        fn api0_0x200(&mut self, w: u16) {
            self.events.push(format!("api0_200({w})"));
        }
        fn api0_0x1f4(&mut self, rect: Far, mode: u16, f1: u16, f2: u16) -> u16 {
            self.events
                .push(format!("api0_1f4({},{mode},{f1},{f2})", fstr(rect)));
            self.api0_1f4_answers.pop_front().unwrap_or(0)
        }
        fn api0_0x204(&mut self, w: u16, this: Far) {
            self.events.push(format!("api0_204({w},{})", fstr(this)));
        }
        fn api0_0x108(&mut self, out: Far, w8: u16) {
            self.events.push(format!("api0_108({},{w8})", fstr(out)));
            // the callee fills *out (the by-ref dword)
            self.put_dword(out, self.api0_108_fill);
        }
        fn api0_0x21c(&mut self, w: u16, zero: u32, v: u32) {
            self.events.push(format!("api0_21c({w},{zero},{v:#x})"));
        }
        fn api0_0x214(&mut self, w: u16, k: u16, v: u32) {
            self.events.push(format!("api0_214({w},{k},{v:#x})"));
        }
        fn api10_0x1c(&mut self, a: u16, b: u16) {
            self.events.push(format!("api10_1c({a},{b})"));
        }
        fn api10_0x8(&mut self, a: u16, b: u16) -> u32 {
            self.events.push(format!("api10_8({a},{b})"));
            self.api10_8_answer
        }
        fn api10_0x20(&mut self, a: u16, b: u16) {
            self.events.push(format!("api10_20({a},{b})"));
        }
        fn tally_inc(&mut self) {
            self.tally += 1;
        }
        fn tally(&self) -> u32 {
            self.tally
        }
    }

    #[test]
    fn forwarder_100d_pushes_dword_then_this_words_to_slot_0x74() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_word(Far { off: t.off + 0xa, seg: t.seg }, 0x11);
        f.put_word(Far { off: t.off + 0xc, seg: t.seg }, 0x22);
        FUN_1008_100d(&mut f, t, 0xdead_beef);
        // push order: dword param, +0xc, +0xa → callee args (param, +0xc, +0xa)
        assert_eq!(f.events, vec!["api10_74(0xdeadbeef,17,34)"]);
    }

    #[test]
    fn forwarder_103c_uses_slot_0x78() {
        let mut f = Fixture::default();
        let t = f.block();
        FUN_1008_103c(&mut f, t, 1);
        assert_eq!(f.events, vec!["api10_78(0x1,0,0)"]);
    }

    #[test]
    fn dispatch_0548_minus_one_selects_059c_else_0823() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_word(Far { off: t.off + 8, seg: t.seg }, 0xffff);
        FUN_1008_0548(&mut f, t, 0, 0, 0);
        // the 47eb 8-byte block push runs before the branch (asm 0563..056b)
        assert_eq!(f.events, vec!["47eb(fffe:fffa, 8)", "059c(4000:5020)"]);
        let mut g = Fixture::default();
        let t2 = g.block();
        g.put_word(Far { off: t2.off + 8, seg: t2.seg }, 0x1234);
        FUN_1008_0548(&mut g, t2, 0, 0, 0);
        assert_eq!(g.events, vec!["47eb(fffe:fffa, 8)", "0823(4000:5020)"]);
    }

    #[test]
    fn unlock_wrapper_1daa_gates_on_param_and_returns_one() {
        let mut f = Fixture::default();
        assert_eq!(FUN_1008_1daa(&mut f, 0), 1);
        assert!(f.events.is_empty());
        assert_eq!(FUN_1008_1daa(&mut f, 5), 1);
        assert_eq!(f.events, vec!["unlock(0xffff)"]);
    }

    #[test]
    fn stub_1dd1_returns_one() {
        assert_eq!(FUN_1008_1dd1(), 1);
    }

    #[test]
    fn token_ctor_03c3_threads_the_two_api_calls() {
        let mut f = Fixture::default();
        f.api0_78_answer = Far { off: 0x777, seg: 0x4000 };
        f.api10_10_answer = 0x0003_0009;
        let out = FUN_1008_03c3(&mut f, Far::NULL, 0x5566_7788);
        assert_eq!(f.allocs, vec![(0x14, out)]);
        assert_eq!(f.w(out, 0), TAG_TOKEN);
        assert_eq!(f.w(out, 2), SEG_1008);
        assert_eq!(f.w(out, 0xe), 0);
        assert_eq!(f.w(out, 0x10), 0xffff);
        assert_eq!(f.w(out, 0x12), 0xffff);
        assert_eq!(f.dw(out, 4), 0x5566_7788);
        assert_eq!(
            f.events,
            vec!["api0_78(30600,21862)".to_string(), format!("api10_10({})", fstr(f.api0_78_answer))]
        );
        // asm overlap: the +0xa dword store clobbers the far result's
        // segment word — only the +8 low word survives (asm 0396..03c2)
        assert_eq!(f.w(out, 8), 0x0777);
        assert_eq!(f.dw(out, 0xa), 0x0003_0009);
        assert_eq!(f.tally, 1);
    }

    #[test]
    fn event_ctor_01c9_stamps_and_gates_through_api10_slot_0() {
        let mut f = Fixture::default();
        f.api10_0_answer = 0x0002_0001;
        let pair = Far { off: 0x300, seg: 0x4000 };
        let out = FUN_1008_01c9(&mut f, Far::NULL, 0x4001, pair);
        assert_eq!(f.allocs, vec![(0x14, out)]);
        assert_eq!(f.w(out, 0), TAG_TOKEN);
        assert_eq!(f.w(out, 2), SEG_1008);
        assert_eq!(f.w(out, 0xe), 0x4001);
        assert_eq!(f.w(out, 8), 0xffff);
        assert_eq!(f.w(out, 0x10), 0xffff);
        assert_eq!(f.w(out, 0x12), 0xffff);
        assert_eq!(f.dw(out, 4), 0);
        assert_eq!(f.events[0], "api10_0(0x1,0,4000:300)"); // mask & 0x3fff
        assert_eq!(f.dw(out, 0xa), 0x0002_0001);
        assert!(f
            .events
            .contains(&format!("059c({})", fstr(out))));
        assert_eq!(f.tally, 1);
    }

    #[test]
    fn ctor_0284_stamps_and_gates_through_api10_slot_0() {
        let mut f = Fixture::default();
        f.api10_0_answer = 0x0002_0001;
        let pair = Far { off: 0x300, seg: 0x4000 };
        let out = FUN_1008_0284(&mut f, Far::NULL, pair, 0x4001);
        assert_eq!(f.allocs, vec![(0x14, out)]);
        assert_eq!(f.w(out, 0), TAG_TOKEN);
        assert_eq!(f.w(out, 2), SEG_1008);
        assert_eq!(f.w(out, 0xe), 0x4001);
        assert_eq!(f.w(out, 8), 0xffff);
        assert_eq!(f.w(out, 0x10), 0xffff);
        assert_eq!(f.w(out, 0x12), 0xffff);
        assert_eq!(f.dw(out, 4), 0);
        assert_eq!(f.events, vec!["api10_0(0x1,0,4000:300)"]); // mask & 0x3fff
        assert_eq!(f.dw(out, 0xa), 0x0002_0001);
        assert_eq!(f.tally, 1);
        // non-null this: no alloc, same gate shape (asm 029e jne 0x2b4)
        let mut g = Fixture::default();
        let t = g.block();
        let out2 = FUN_1008_0284(&mut g, t, pair, 0x8002);
        assert_eq!(out2, t);
        assert!(g.allocs.is_empty());
        assert_eq!(g.events, vec!["api10_0(0x2,0,4000:300)"]);
        assert_eq!(g.tally, 1);
    }

    #[test]
    fn mover_059c_zero_handle_zeroes_fields_and_stops() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_word(Far { off: t.off + 0xe, seg: t.seg }, 1); // bit15 clear, mask14 = 1
        f.api0_148_answer = 0;
        FUN_1008_059c(&mut f, t, 10, 20, 30, 40);
        // si = 40-20 = 20, di = 30-10 = 20; no 1f0 gates fired
        assert_eq!(f.events, vec!["api0_148(11c0:88,0,20,20,0x1)"]);
        assert_eq!(f.w(t, 8), 0);
        assert_eq!(f.dw(t, 0xa), 0);
        assert_eq!(f.dw(t, 4), 0);
    }

    #[test]
    fn mover_059c_full_arm_threads_all_slots() {
        let mut f = Fixture::default();
        let t = f.block(); // 4000:5020
        f.put_word(Far { off: t.off + 0xa, seg: t.seg }, 0x33);
        f.put_word(Far { off: t.off + 0xc, seg: t.seg }, 0x44);
        f.put_word(Far { off: t.off + 0xe, seg: t.seg }, 0xc001); // bits 15+14; byte +0xf = 0xc0
        f.api0_1f0_answers = [3u16, 5].into();
        f.api0_148_answer = 0x77;
        f.api0_4_answer = 0x1122_3344;
        f.api10_10w_answer = 0x0003_0009;
        f.api0_1f4_answers = [0x11u16, 0x12].into();
        f.api0_108_fill = 0xcafe_babe;
        FUN_1008_059c(&mut f, t, 10, 20, 30, 40);
        // si = (40-20)-3 = 17, di = (30-10)-5 = 15
        assert_eq!(f.events, vec![
            "api0_1f0(1)".to_string(),
            "api0_1f0(0)".to_string(),
            "api0_148(11c0:88,0,17,15,0x1)".to_string(),
            "api10_c(119,51,68)".to_string(),
            "api0_e4(119,4000:5020)".to_string(),
            "api0_120(119,65535,65535)".to_string(),
            "api0_4(119,20,10)".to_string(),
            "api10_10w(119)".to_string(),
            "api0_1f4(fffe:fff2,1,65535,65535)".to_string(),
            "api0_204(17,4000:5020)".to_string(),
            "api0_108(fffe:ffe2,119)".to_string(),
            "api0_21c(17,0,0xcafebabe)".to_string(),
            "api0_1f4(fffe:ffea,0,65535,65535)".to_string(),
            "api0_204(18,4000:5020)".to_string(),
            "api0_21c(18,0,0x44)".to_string(), // (17<<2 as i16) = 68
            "api0_214(18,4,0x8)".to_string(),  // 17/2 = 8
        ]);
        assert_eq!(f.w(t, 8), 0x77);
        assert_eq!(f.dw(t, 4), 0x1122_3344);
        assert_eq!(f.dw(t, 0xa), 0x0003_0009);
        assert_eq!(f.w(t, 0x10), 0x11);
        assert_eq!(f.w(t, 0x12), 0x12);
        // RECT1 [bp-0xe] (asm 06d7..06f1): {w2, w5-res1, w2+di, w5}
        assert_eq!(f.w(Far { off: 0xfff2, seg: SS_LOCAL_SEG }, 0), 10);
        assert_eq!(f.w(Far { off: 0xfff4, seg: SS_LOCAL_SEG }, 0), 37);
        assert_eq!(f.w(Far { off: 0xfff6, seg: SS_LOCAL_SEG }, 0), 25);
        assert_eq!(f.w(Far { off: 0xfff8, seg: SS_LOCAL_SEG }, 0), 40);
        // RECT2 [bp-0x16] (asm 076b..0785): {w4-res2, w4, w5, w3+si}
        assert_eq!(f.w(Far { off: 0xffea, seg: SS_LOCAL_SEG }, 0), 25);
        assert_eq!(f.w(Far { off: 0xffec, seg: SS_LOCAL_SEG }, 0), 30);
        assert_eq!(f.w(Far { off: 0xffee, seg: SS_LOCAL_SEG }, 0), 40);
        assert_eq!(f.w(Far { off: 0xfff0, seg: SS_LOCAL_SEG }, 0), 37);
    }

    #[test]
    fn mover_0823_full_arm_threads_all_slots() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_dword(Far { off: t.off + 4, seg: t.seg }, 0x4000_3344); // far literal @+4/+6
        f.put_word(Far { off: t.off + 8, seg: t.seg }, 0x77);
        f.put_word(Far { off: t.off + 0xe, seg: t.seg }, 0xc001);
        f.put_word(Far { off: t.off + 0x10, seg: t.seg }, 7); // >= 0 → +0x200 fires
        f.put_word(Far { off: t.off + 0x12, seg: t.seg }, 8);
        f.api0_1f0_answers = [3u16, 5].into();
        f.api0_1f4_answers = [0x11u16, 0x12].into();
        f.api0_108_fill = 0xcafe_babe;
        FUN_1008_0823(&mut f, t, 10, 20, 30, 40);
        assert_eq!(f.events, vec![
            "api0_1f0(1)".to_string(),
            "api0_1f0(0)".to_string(),
            "api0_44(4000:3344,20,10)".to_string(),
            "api0_14c(119,17,15)".to_string(),
            "api0_124(119,17,15)".to_string(),
            "api0_200(7)".to_string(),
            "api0_1f4(fffe:fff2,1,65535,65535)".to_string(),
            "api0_204(17,4000:5020)".to_string(),
            "api0_108(fffe:ffe2,119)".to_string(),
            "api0_21c(17,0,0xcafebabe)".to_string(),
            "api0_200(8)".to_string(),
            "api0_1f4(fffe:ffea,0,65535,65535)".to_string(),
            "api0_204(18,4000:5020)".to_string(),
            "api0_21c(18,0,0x44)".to_string(),
            "api0_214(18,4,0x8)".to_string(),
        ]);
        assert_eq!(f.w(t, 0x10), 0x11);
        assert_eq!(f.w(t, 0x12), 0x12);
    }

    #[test]
    fn mover_0823_negative_handle_skips_200_release() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_word(Far { off: t.off + 8, seg: t.seg }, 0x77);
        f.put_word(Far { off: t.off + 0xe, seg: t.seg }, 0x8000); // arm 1 only
        f.put_word(Far { off: t.off + 0x10, seg: t.seg }, 0xffff); // (i16) < 0
        f.api0_1f0_answers = [2u16].into();
        FUN_1008_0823(&mut f, t, 0, 0, 0, 0);
        assert_eq!(f.events, vec![
            "api0_1f0(1)".to_string(),
            "api0_44(0:0,0,0)".to_string(),
            "api0_14c(119,65534,0)".to_string(), // si = -2 → 0xfffe
            "api0_124(119,65534,0)".to_string(),
            "api0_1f4(fffe:fff2,1,65535,65535)".to_string(),
            "api0_204(0,4000:5020)".to_string(),
            "api0_108(fffe:ffe2,119)".to_string(),
            "api0_21c(0,0,0x0)".to_string(),
        ]);
        // si = 0-0-2 = -2 → w5-res1 word wraps to 0xfffe (asm 0902 sub)
        assert_eq!(f.w(Far { off: 0xfff4, seg: SS_LOCAL_SEG }, 0), 0xfffe);
    }

    #[test]
    fn b88_forwards_words_a_and_c_to_slot_1c() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_word(Far { off: t.off + 0xa, seg: t.seg }, 0x11);
        f.put_word(Far { off: t.off + 0xc, seg: t.seg }, 0x22);
        FUN_1008_0b88(&mut f, t);
        assert_eq!(f.events, vec!["api10_1c(17,34)"]); // callee order: +0xa then +0xc
    }

    #[test]
    fn ctor_twin_0324_stamps_and_gates_through_api10_slot_8() {
        let mut f = Fixture::default();
        f.api10_8_answer = 0x0002_0001;
        let pair = Far { off: 0x300, seg: 0x4000 };
        f.put_word(Far { off: pair.off + 0xe, seg: pair.seg }, 0xbeef);
        f.put_word(Far { off: pair.off + 0xa, seg: pair.seg }, 0x11);
        f.put_word(Far { off: pair.off + 0xc, seg: pair.seg }, 0x22);
        let out = FUN_1008_0324(&mut f, Far::NULL, pair);
        assert_eq!(f.allocs, vec![(0x14, out)]);
        assert_eq!(f.w(out, 0), TAG_TOKEN);
        assert_eq!(f.w(out, 2), SEG_1008); // fixup kind=2 tf=4 → 1008:1d9d (asm 0357)
        assert_eq!(f.w(out, 0xe), 0xbeef); // copied from pair+0xe (asm 0361..0368)
        assert_eq!(f.w(out, 8), 0xffff);
        assert_eq!(f.w(out, 0x10), 0xffff);
        assert_eq!(f.w(out, 0x12), 0xffff);
        assert_eq!(f.dw(out, 4), 0);
        assert_eq!(f.events, vec!["api10_8(17,34)"]); // callee order: +0xa then +0xc
        assert_eq!(f.dw(out, 0xa), 0x0002_0001);
        assert_eq!(f.tally, 1);
        // non-null this: no alloc, same gate shape (asm 0335 jne 0x350)
        let mut g = Fixture::default();
        let t = g.block();
        let out2 = FUN_1008_0324(&mut g, t, pair);
        assert_eq!(out2, t);
        assert!(g.allocs.is_empty());
        assert_eq!(g.events, vec!["api10_8(0,0)"]); // g's pair is unseeded
        assert_eq!(g.tally, 1);
        // alloc failure: tally-only, no gate (asm 034c je 0x3b3)
        let mut h = Fixture {
            fail_alloc: true,
            ..Fixture::default()
        };
        assert_eq!(FUN_1008_0324(&mut h, Far::NULL, pair), Far::NULL);
        assert!(h.events.is_empty());
        assert_eq!(h.tally, 1);
    }

    #[test]
    fn bbb3_twin_forwards_words_a_and_c_to_slot_20() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_word(Far { off: t.off + 0xa, seg: t.seg }, 0x11);
        f.put_word(Far { off: t.off + 0xc, seg: t.seg }, 0x22);
        FUN_1008_0bb3(&mut f, t);
        assert_eq!(f.events, vec!["api10_20(17,34)"]);
    }
}
