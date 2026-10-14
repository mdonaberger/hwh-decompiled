//! hwh-host::seg1198 — MAIN16.DLL seg-1198: the TJobRecord constructor family
//! (wave-30 direct port; the M1198_1108Port lane's census + the fixup-annotated
//! disassembly are the sources).
//!
//! MAIN16 seg table row 57 (cite law `0x1000 + 8*(NE row − 5)` — MAIN16's
//! first four table entries are autodata; segment file `0x80400`,
//! len `0x1a25`; 333 fixup records follow the segment data, record
//! `<BBHHH>` = {kind, tf, src, tseg_row, toff}, target label =
//! `0x1000 + 8*(tseg_row − 1)`).
//!
//! `decomp/main16_raw.c` defines 18 `FUN_1198_*` bodies. Four were already
//! landed-cited by the speech rows (039f/03bf/0772/0a41 — the STOP-cue ctor
//! family) and 1147's call sites were cited; the nine UNCOVERED bodies are
//! ported here 1:1, each disassembled full-range:
//!
//! | body | asm | role | vtable (fixup-resolved) | tag |
//! |---|---|---|---|---|
//! | FUN_1198_025c | 025c..0324 | 0x19-byte base job ctor | 1198:040e (word @+2) | 0x416 |
//! | FUN_1198_03db | 03db..040d | (x,y) dword getter pair | — | — |
//! | FUN_1198_067a | 067a..06f1 | 0x1d-byte DONE-job ctor | 1198:0c94 | 0xc9c |
//! | FUN_1198_075a | 075a..0771 | virtual kind constant | — | returns 3 |
//! | FUN_1198_0f1c | 0f1c..1056 | 0x2b-byte voice-config job ctor | 1198:117f | 0x1187 |
//! | FUN_1198_10cb | 10cb..10df | virtual no-op (mode-1 hook) | — | empty |
//! | FUN_1198_1147 | 1147..117e | virtual poll (1→7, 2/3→0, else caller-DX) | — | — |
//! | FUN_1198_14e7 | 14e7..1540 | 0x19-byte open-job ctor | 1198:1a05 | 0x1a0d |
//! | FUN_1198_15da | 15da..1652 | 0x25-byte 3-dword job ctor | 1198:19f5 | 0x19fd |
//! | FUN_1198_18f2 | 18f2..194b | 0x19-byte lock-job ctor | 1198:19e5 | 0x19ed |
//!
//! ## The base-ctor push→arg mapping (asm-verified; the decomp call renders
//! are Ghidra mangles)
//! Every subclass pushes: `<dwords...>` then `push this.hi; push this.lo`
//! (TWO words — 0f7d/0f80, 1524/1527, …). Callee 025c's frame: this far
//! pair @[bp+6/+8], then p2 @[+0xa], p3 @[+0xe], p4 @[+0x12], p5 @[+0x16]
//! — i.e. the pushed sequence maps IN ORDER to (p2, p3, p4, p5):
//! * 14e7/18f2 push (dword 0, w1, w2, dw3, dw4) → p2=0, p3=w1|w2<<16,
//!   p4=dw3, p5=dw4.
//! * 0f1c pushes (dw4, dw3, w2, w1, cwde(mode==3), this) → p2=mode==3
//!   zero-extended, p3=w1|w2<<16, p4=dw3, p5=dw4.
//! * 067a/15da push four zero dwords → all-zero params.
//!
//! ## Corrections (asm wins; the decomp renders are Ghidra artifacts)
//! * Tag immediates: the decomp renders each tag word as
//!   `s_<DGROUP string> + addend` (e.g. `s_Attempt_to_open…_11c0_1a06 + 7`).
//!   The raw immediates are the tags above — 14e7 stores 0x1a0d (asm 0x153b
//!   `mov word es:[bx],0x1a0d`), NOT 0x1a06+7.
//! * The vptr word at +2 is a segment-selector fixup (`mov word
//!   es:[bx+2],0` patched at load); the resolved targets are CODE-segment
//!   vtables (1198:040e/0c94/117f/19e5/19f5/1a05) — the additive house law
//!   (the decomp renders them as the citing segment label).
//! * FUN_1198_025c's class-4 ctor call takes ONE far arg (`push [bp+8];
//!   push [bp+6]` → 10e0:18d0, asm 028a..0295); the decomp's
//!   `(this, this._2_2_)` render duplicated the arg.
//! * FUN_1198_0f1c's frame: `mov ax,0x1e; lcall 1000:4106` (stack check,
//!   omitted per house law, recorded as an event), then `mov ax,0xffff;
//!   mov bx,0xffff; lcall 11b0:0000` (the __try frame install — modeled as
//!   a trait event per the win16shell/seg10a0 precedent).
//! * FUN_1198_1147's out-of-range arm returns the CALLER's dx (asm falls
//!   through to `mov ax,dx` with dx untouched — the landed voice_channel
//!   passthrough precedent). 0f1c's 1147 call leaves dx as residue
//!   (hh16_0330 precedent: modeled 0, documented).
//! * 0f1c's epilogue `mov ax,[bp-0x20]; mov ss:[0x14],ax` is a never-read
//!   spill-store tail (win16shell `[bp-0x3c] → ss:0x14` precedent) — no
//!   modeled state.
//!
//! ## Census (unemitted, out of scope per house law)
//! The segment's remaining prologue-bearing bodies (the 0x088f dtor
//! sibling, the 0x10e0 mode dispatcher, other unemitted ctors) plus the
//! vtable blocks 040e/0c94/117f/19e5/19f5/1a05 and tail data are
//! Ghidra-unemitted: ranges recorded in the fixup-annotated dump, not
//! ported.
//!
//! **Status: unwired infrastructure** — zero render delta (nothing outside
//! the module's tests consumes it).

#![allow(non_snake_case)]

use crate::maint::Far;

/// The MAIN16 DGROUP selector (`mov ax,DGROUP` — maint.rs law).
pub const DGROUP_SEG: u16 = 0x11c0;

/// The seg-1198 selector stored as the vptr word's runtime value.
pub const SEG_1198: u16 = 0x1198;

/// Job-record tags (`*this = <tag>`); the class identity words.
pub mod tags {
    pub const BASE_025C: u16 = 0x416;
    pub const DONE_067A: u16 = 0xc9c;
    pub const VOICE_0F1C: u16 = 0x1187;
    pub const LOCK_18F2: u16 = 0x19ed;
    pub const FILE_15DA: u16 = 0x19fd;
    pub const OPEN_14E7: u16 = 0x1a0d;
}

/// Vtable far pointers behind the +2 selector fixups (fixup-resolved
/// targets; the runtime word is the segment selector — house additive law).
pub mod vtables {
    use super::{Far, SEG_1198};
    pub const BASE_025C: Far = Far { off: 0x040e, seg: SEG_1198 };
    pub const DONE_067A: Far = Far { off: 0x0c94, seg: SEG_1198 };
    pub const VOICE_0F1C: Far = Far { off: 0x117f, seg: SEG_1198 };
    pub const LOCK_18F2: Far = Far { off: 0x19e5, seg: SEG_1198 };
    pub const FILE_15DA: Far = Far { off: 0x19f5, seg: SEG_1198 };
    pub const OPEN_14E7: Far = Far { off: 0x1a05, seg: SEG_1198 };
}

/// The exact-push-shape host surface (house law; asm cite per method).
pub trait Seg1198Host {
    // ---- far memory (object field writes/reads) ----
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;

    // ---- imports (asm-resolved targets) ----
    /// `push <bytes>; lcall 1000:402a` — dx:ax malloc (sites 0277/0695/
    /// 0f4c/1502/15f5/190d; landed twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push [bp+8]; push [bp+6]; lcall 10e0:18d0` — class-4 ctor, ONE far
    /// arg (asm 028a..0295; landed twin crate::seg10e0::FUN_10e0_18d0).
    fn class4_ctor_10e0_18d0(&mut self, this: Far);
    /// `push word es:[bx+0xe]; push word es:[bx+0xc]; lcall 1190:1dfe` —
    /// dx:ax accessor (asm 02ec..02f9; landed twin crate::seg1190_11b0
    /// 1dfe).
    fn dword_1190_1dfe(&mut self, lo: u16, hi: u16) -> u32;
    /// `push 0 (dword); push this+0x19 far; lcall 1108:0e42` — string ctor
    /// at +0x19 (asm 0f99..0fa7).
    fn string_ctor_1108_0e42(&mut self, dst: Far, zero: u32);
    /// `push [bp+0x18]; push [bp+0x16]; push this+0x19 far; lcall
    /// 1108:10a6` — string assign (asm 0fce..0fe3).
    fn string_assign_1108_10a6(&mut self, dst: Far, src: Far);
    /// `push 2; push ss; lea ax,[bp+0xe]; push ax; lcall 1108:0f3c` —
    /// epilogue call, pushed order (word 2, far ss:bp+0xe) (asm 1034..1040).
    fn string_0f3c_1108_0f3c(&mut self, word: u16, src: Far);
    /// `mov ax,0xffff; mov bx,0xffff; lcall 11b0:0000` — __try frame
    /// install (asm 0f32..0f3c; landed twin crate::seg1190_11b0 0000).
    fn try_install_11b0_0000(&mut self, ax: u16, bx: u16) {}
    /// `mov ax,0x1e; lcall 1000:4106` — Borland stack check, event-only
    /// (house law: omitted bodies, pinned order).
    fn stack_check_1000_4106(&mut self, n: u16) {}
    /// `inc dword ss:[0x10]` — the live-object tally (0315/06f1/1043/1540/
    /// 1652/194b).
    fn tally_inc(&mut self);
    fn tally(&self) -> u32;
}

/// Sparse far-memory state + tally (BTreeMap model — house standard).
#[derive(Default)]
pub struct Seg1198State {
    far: std::collections::BTreeMap<u32, u8>,
    tally: u32,
}

fn key(p: Far) -> u32 {
    ((p.seg as u32) << 16) | p.off as u32
}

impl Seg1198State {
    pub fn new() -> Self {
        Self::default()
    }
    pub fn get_dword(&self, p: Far) -> u32 {
        let g = |i: u16| {
            *self
                .far
                .get(&key(Far { off: p.off.wrapping_add(i), seg: p.seg }))
                .unwrap_or(&0) as u32
        };
        g(0) | g(1) << 8 | g(2) << 16 | g(3) << 24
    }
}

/// `FUN_1198_025c(this, p2, p3, p4, p5)` — asm `0x025c..0x0324`: null
/// `this` → `alloc(0x19)` (0274..0286, both-zero → tally-only exit 0315);
/// class-4 ctor 10e0:18d0, one far arg (028a..0295); vptr word @+2 =
/// seg-1198 selector, fixup → vtable 1198:040e (0298..029b); tag 0x416 @+0
/// (029b..02a1); +0x15 = p2 (02a6..02ad); +4 = p4 (02b2..02b9); +8 = p5
/// (02be..02c5); byte +0x14 = 0 (02ca..02cd); +0xc = p3 (02d2..02d9);
/// +0x10 dword = p3 != 0 ? 1190:1dfe(+0xc pair) : 3 (02de..030c); tally
/// (0315); returns dx:ax = this (031b..0324).
pub fn FUN_1198_025c(
    env: &mut dyn Seg1198Host,
    this: Far,
    p2: u32,
    p3: u32,
    p4: u32,
    p5: u32,
) -> Far {
    let mut this = this;
    if this.off == 0 && this.seg == 0 {
        this = env.alloc_1000_402a(0x19);
        if this.off == 0 && this.seg == 0 {
            env.tally_inc();
            return this;
        }
    }
    env.class4_ctor_10e0_18d0(this);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1198);
    env.put_word(this, tags::BASE_025C);
    env.put_dword(Far { off: this.off.wrapping_add(0x15), seg: this.seg }, p2);
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, p4);
    env.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, p5);
    env.put_byte(Far { off: this.off.wrapping_add(0x14), seg: this.seg }, 0);
    env.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, p3);
    if p3 != 0 {
        let lo = env.get_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg });
        let hi = env.get_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg });
        let v = env.dword_1190_1dfe(lo, hi);
        env.put_dword(Far { off: this.off.wrapping_add(0x10), seg: this.seg }, v);
    } else {
        env.put_dword(Far { off: this.off.wrapping_add(0x10), seg: this.seg }, 3);
    }
    env.tally_inc();
    this
}

/// `FUN_1198_03db(this, out1, out2)` — asm `0x03db..0x040d`: trace only;
/// *out1 = *(this+4) dword (03ec..03f7); *out2 = *(this+8) dword
/// (03fb..0406). The caller's dx (param_1 hi half) is never read.
pub fn FUN_1198_03db(env: &mut dyn Seg1198Host, this: Far, out1: Far, out2: Far) {
    let a = env.get_dword(Far { off: this.off.wrapping_add(4), seg: this.seg });
    env.put_dword(out1, a);
    let b = env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg });
    env.put_dword(out2, b);
}

/// `FUN_1198_075a()` — asm `0x075a..0x0771`: trace; `mov ax,3` (076b).
pub fn FUN_1198_075a() -> u16 {
    3
}

/// `FUN_1198_10cb()` — asm `0x10cb..0x10df`: trace prologue only; the
/// mode-1 virtual hook is an EMPTY body (10dc..10df pop/retf).
pub fn FUN_1198_10cb() {}

/// `FUN_1198_1147(param, dx_in)` — asm `0x1147..0x117e`: param==1 → 7
/// (1158..116b `mov dx,7`), ==2 → 0 (1171 `xor dx,dx`), ==3 → 0 (1175),
/// else the untouched caller dx; returns ax=dx (1179).
pub fn FUN_1198_1147(param: u16, dx_in: u16) -> u16 {
    match param {
        1 => 7,
        2 | 3 => 0,
        _ => dx_in,
    }
}

/// Shared subclass-ctor skeleton (asm 067a/0f1c/14e7/15da/18f2): null
/// `this` → `alloc(bytes)` with the both-zero tally-only exit; then the
/// base ctor and the subclass tail.
fn alloc_if_null(env: &mut dyn Seg1198Host, this: Far, bytes: u16) -> Option<Far> {
    if this.off == 0 && this.seg == 0 {
        let t = env.alloc_1000_402a(bytes);
        if t.off == 0 && t.seg == 0 {
            env.tally_inc();
            return None;
        }
        Some(t)
    } else {
        Some(this)
    }
}

/// `FUN_1198_067a(this, p2)` — asm `0x067a..0x06f1`: null → alloc(0x1d)
/// (0692..06a4); four dword-zero pushes + this.hi/this.lo → near-call
/// FUN_1198_025c (06a6..06bd, `push cs; call 0x25c`, `add sp,0x14`); vptr
/// @+2, fixup → vtable 1198:0c94 (06c0..06c7); tag 0xc9c @+0 (06c9); +0x19
/// = p2 dword (06ce..06d5); `lcall 1198:075a` → cwde → +0x10 dword
/// (06dc..06e4); byte +0x14 = 0 (06e9..06ec); tally (06f1); returns dx:ax
/// = this.
pub fn FUN_1198_067a(env: &mut dyn Seg1198Host, this: Far, p2: u32) -> Far {
    let Some(this) = alloc_if_null(env, this, 0x1d) else {
        return this;
    };
    FUN_1198_025c(env, this, 0, 0, 0, 0);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1198);
    env.put_word(this, tags::DONE_067A);
    env.put_dword(Far { off: this.off.wrapping_add(0x19), seg: this.seg }, p2);
    let kind = FUN_1198_075a();
    env.put_dword(
        Far { off: this.off.wrapping_add(0x10), seg: this.seg },
        kind as i16 as i32 as u32,
    );
    env.put_byte(Far { off: this.off.wrapping_add(0x14), seg: this.seg }, 0);
    env.tally_inc();
    this
}

/// `FUN_1198_0f1c(this, w1, w2, dw3, dw4, mode, string_src)` — asm
/// `0x0f1c..0x1056`: stack-check + 11b0:0000 try-install events
/// (0f26..0f3c); si = mode (0f2f); null → alloc(0x2b) (0f49..0f5b);
/// base-ctor pushes (dw4 @0x22, dw3 @0x1e, w2 @0xc, w1 @0xa, cwde(mode==3),
/// this.hi, this.lo) → FUN_1198_025c (0f5f..0f88, `add sp,0x14`); vptr @+2
/// fixup → 1198:117f (0f8b..0f92); tag 0x1187 @+0 (0f94); `push 0 (dword);
/// push this+0x19 far` → 1108:0e42 string ctor (0f99..0fa7, `add sp,8`);
/// +0x29 = mode (0fae..0fb1); `push word +0x29; lcall 1198:1147` (dx
/// residue modeled 0) → cwde → +0x10 dword (0fb5..0fc9); `push [bp+0x18];
/// push [bp+0x16]; push this+0x19 far` → 1108:10a6 assign (0fce..0fe3);
/// mode arms (0fe9..0x1032): 1 → byte +0x14 = 1 + FUN_1198_10cb (2 far
/// pushes: this+0x19, this — 0ff8..0x101b, `add sp,8`), 2/3 → byte +0x14 =
/// 0; `push 2; push ss; lea ax,[bp+0xe]` → 1108:0f3c (1034..1040); tally
/// (1043); epilogue spill ss:[0x14] skipped (house law); returns dx:ax =
/// this (1050..1056). `string_src` = the caller-frame far string at
/// [bp+0x16]/[bp+0x18].
pub fn FUN_1198_0f1c(
    env: &mut dyn Seg1198Host,
    this: Far,
    w1: u16,
    w2: u16,
    dw3: u32,
    dw4: u32,
    mode: u16,
    string_src: Far,
) -> Far {
    env.stack_check_1000_4106(0x1e);
    env.try_install_11b0_0000(0xffff, 0xffff);
    let Some(this) = alloc_if_null(env, this, 0x2b) else {
        return this;
    };
    let zext = u32::from(mode == 3);
    FUN_1198_025c(env, this, zext, u32::from(w1) | u32::from(w2) << 16, dw3, dw4);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1198);
    env.put_word(this, tags::VOICE_0F1C);
    env.string_ctor_1108_0e42(Far { off: this.off.wrapping_add(0x19), seg: this.seg }, 0);
    env.put_word(Far { off: this.off.wrapping_add(0x29), seg: this.seg }, mode);
    // `push word +0x29; lcall 1198:1147` — dx residue (modeled 0, documented)
    let polled = FUN_1198_1147(mode, 0);
    env.put_dword(
        Far { off: this.off.wrapping_add(0x10), seg: this.seg },
        polled as i16 as i32 as u32,
    );
    env.string_assign_1108_10a6(
        Far { off: this.off.wrapping_add(0x19), seg: this.seg },
        string_src,
    );
    match env.get_word(Far { off: this.off.wrapping_add(0x29), seg: this.seg }) {
        1 => {
            env.put_byte(Far { off: this.off.wrapping_add(0x14), seg: this.seg }, 1);
            FUN_1198_10cb();
        }
        2 | 3 => {
            env.put_byte(Far { off: this.off.wrapping_add(0x14), seg: this.seg }, 0);
        }
        _ => {}
    }
    env.string_0f3c_1108_0f3c(2, string_src);
    env.tally_inc();
    this
}

/// `FUN_1198_14e7(this, w1, w2, dw3, dw4)` — asm `0x14e7..0x1540`: null →
/// alloc(0x19) (14ff..1511); base-ctor pushes (dw4 @0x12, dw3 @0xe, w2
/// @0xc, w1 @0xa, dword 0, this.hi, this.lo) → FUN_1198_025c (1513..152f,
/// `add sp,0x14`); vptr @+2 fixup → vtable 1198:1a05 (1532..1537); tag
/// 0x1a0d @+0 (153b); tally (1540); returns dx:ax = this.
pub fn FUN_1198_14e7(
    env: &mut dyn Seg1198Host,
    this: Far,
    w1: u16,
    w2: u16,
    dw3: u32,
    dw4: u32,
) -> Far {
    let Some(this) = alloc_if_null(env, this, 0x19) else {
        return this;
    };
    FUN_1198_025c(env, this, 0, u32::from(w1) | u32::from(w2) << 16, dw3, dw4);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1198);
    env.put_word(this, tags::OPEN_14E7);
    env.tally_inc();
    this
}

/// `FUN_1198_15da(this, p1, p2, p3)` — asm `0x15da..0x1652`: null →
/// alloc(0x25) (15f2..1604); four dword-zero pushes + this.hi/this.lo →
/// FUN_1198_025c (1606..161d, `add sp,0x14`); vptr @+2 fixup → vtable
/// 1198:19f5 (1620..1627); tag 0x19fd @+0 (1629); +0x1d = p2 (1631..1635);
/// +0x21 = p3 (163d..1641); +0x19 = p1 (1649..164d); tally (1652); returns
/// dx:ax = this.
pub fn FUN_1198_15da(env: &mut dyn Seg1198Host, this: Far, p1: u32, p2: u32, p3: u32) -> Far {
    let Some(this) = alloc_if_null(env, this, 0x25) else {
        return this;
    };
    FUN_1198_025c(env, this, 0, 0, 0, 0);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1198);
    env.put_word(this, tags::FILE_15DA);
    env.put_dword(Far { off: this.off.wrapping_add(0x1d), seg: this.seg }, p2);
    env.put_dword(Far { off: this.off.wrapping_add(0x21), seg: this.seg }, p3);
    env.put_dword(Far { off: this.off.wrapping_add(0x19), seg: this.seg }, p1);
    env.tally_inc();
    this
}

/// `FUN_1198_18f2(this, w1, w2, dw3, dw4)` — asm `0x18f2..0x194b`: null →
/// alloc(0x19) (190a..191c); the 14e7 push shape → FUN_1198_025c
/// (191e..193a, `add sp,0x14`); vptr @+2 fixup → vtable 1198:19e5
/// (193d..1942); tag 0x19ed @+0 (1946); tally (194b); returns dx:ax =
/// this.
pub fn FUN_1198_18f2(
    env: &mut dyn Seg1198Host,
    this: Far,
    w1: u16,
    w2: u16,
    dw3: u32,
    dw4: u32,
) -> Far {
    let Some(this) = alloc_if_null(env, this, 0x19) else {
        return this;
    };
    FUN_1198_025c(env, this, 0, u32::from(w1) | u32::from(w2) << 16, dw3, dw4);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1198);
    env.put_word(this, tags::LOCK_18F2);
    env.tally_inc();
    this
}

// =====================================================================
// Tests — hand-computed fixtures over a recording host. No tautologies:
// every expectation is derived from the disassembly above.
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;

    fn fstr(p: Far) -> String {
        format!("{:x}:{:x}", p.seg, p.off)
    }

    /// Recording harness: alloc returns pre-seeded blocks; imports record.
    #[derive(Default)]
    struct Fixture {
        far: std::collections::BTreeMap<u32, u8>,
        tally: u32,
        allocs: Vec<(u16, Far)>,
        next_alloc: u32,
        alloc_fail: bool,
        events: Vec<String>,
        dfe_answer: u32,
    }

    impl Fixture {
        fn block(&mut self) -> Far {
            self.next_alloc += 0x20;
            Far { off: 0x5000 + self.next_alloc as u16, seg: 0x4000 }
        }
        fn e(&mut self, s: String) {
            self.events.push(s);
        }
    }

    impl Seg1198Host for Fixture {
        fn put_word(&mut self, p: Far, v: u16) {
            self.put_byte(p, v as u8);
            self.put_byte(Far { off: p.off.wrapping_add(1), seg: p.seg }, (v >> 8) as u8);
        }
        fn put_byte(&mut self, p: Far, v: u8) {
            self.far.insert(key(p), v);
        }
        fn put_dword(&mut self, p: Far, v: u32) {
            for i in 0..4 {
                self.put_byte(
                    Far { off: p.off.wrapping_add(i), seg: p.seg },
                    (v >> (8 * i)) as u8,
                );
            }
        }
        fn get_word(&self, p: Far) -> u16 {
            (self.get_dword(p) & 0xffff) as u16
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
            if self.alloc_fail {
                return Far::NULL;
            }
            let f = self.block();
            self.allocs.push((bytes, f));
            f
        }
        fn class4_ctor_10e0_18d0(&mut self, this: Far) {
            self.e(format!("18d0({})", fstr(this)));
        }
        fn dword_1190_1dfe(&mut self, lo: u16, hi: u16) -> u32 {
            self.e(format!("1dfe({lo:#x},{hi:#x})"));
            self.dfe_answer
        }
        fn string_ctor_1108_0e42(&mut self, dst: Far, zero: u32) {
            self.e(format!("0e42({}, {zero})", fstr(dst)));
        }
        fn string_assign_1108_10a6(&mut self, dst: Far, src: Far) {
            self.e(format!("10a6({}, {})", fstr(dst), fstr(src)));
        }
        fn string_0f3c_1108_0f3c(&mut self, word: u16, src: Far) {
            self.e(format!("0f3c({word}, {})", fstr(src)));
        }
        fn try_install_11b0_0000(&mut self, ax: u16, bx: u16) {
            self.e(format!("11b0_0000({ax:#x},{bx:#x})"));
        }
        fn stack_check_1000_4106(&mut self, n: u16) {
            self.e(format!("4106({n:#x})"));
        }
        fn tally_inc(&mut self) {
            self.tally += 1;
        }
        fn tally(&self) -> u32 {
            self.tally
        }
    }

    impl Fixture {
        fn dw(&self, base: Far, off: u16) -> u32 {
            self.get_dword(Far { off: base.off + off, seg: base.seg })
        }
        fn w(&self, base: Far, off: u16) -> u16 {
            self.get_word(Far { off: base.off + off, seg: base.seg })
        }
        fn by(&self, base: Far, off: u16) -> u8 {
            *self
                .far
                .get(&key(Far { off: base.off + off, seg: base.seg }))
                .unwrap_or(&0)
        }
    }

    #[test]
    fn ctor_025c_allocates_0x19_stamps_vptr_tag_and_fields() {
        let mut f = Fixture::default();
        f.dfe_answer = 0x0002_0007;
        let out = FUN_1198_025c(&mut f, Far::NULL, 0x1122_3344, 0x5566_7788, 0x99aa_bbcc, 0xddee_ff00);
        assert_eq!(f.allocs, vec![(0x19, out)]);
        assert_eq!(f.w(out, 0), tags::BASE_025C);
        assert_eq!(f.w(out, 2), SEG_1198);
        assert_eq!(f.dw(out, 0x15), 0x1122_3344);
        assert_eq!(f.dw(out, 4), 0x99aa_bbcc);
        assert_eq!(f.dw(out, 8), 0xddee_ff00);
        assert_eq!(f.dw(out, 0xc), 0x5566_7788);
        assert_eq!(f.by(out, 0x14), 0);
        assert_eq!(f.events, vec![format!("18d0({})", fstr(out)), "1dfe(0x7788,0x5566)".into()]);
        assert_eq!(f.dw(out, 0x10), 0x0002_0007);
        assert_eq!(f.tally, 1);
    }

    #[test]
    fn ctor_025c_zero_p3_takes_the_constant_3_law() {
        let mut f = Fixture::default();
        let out = FUN_1198_025c(&mut f, Far::NULL, 0, 0, 0, 0);
        assert_eq!(f.dw(out, 0x10), 3);
        assert!(f.events.iter().all(|e| !e.starts_with("1dfe")));
    }

    #[test]
    fn ctor_025c_alloc_failure_only_bumps_the_tally() {
        let mut f = Fixture::default();
        f.alloc_fail = true;
        let out = FUN_1198_025c(&mut f, Far::NULL, 1, 2, 3, 4);
        assert!(out.off == 0 && out.seg == 0);
        assert_eq!(f.tally, 1);
        assert!(f.events.is_empty());
    }

    #[test]
    fn getter_03db_reads_plus4_and_plus8_dwords() {
        let mut f = Fixture::default();
        let t = f.block();
        f.put_dword(Far { off: t.off + 4, seg: t.seg }, 0x0bad_f00d);
        f.put_dword(Far { off: t.off + 8, seg: t.seg }, 0x1234_5678);
        let o1 = Far { off: 0x100, seg: 0x4000 };
        let o2 = Far { off: 0x200, seg: 0x4000 };
        FUN_1198_03db(&mut f, t, o1, o2);
        assert_eq!(f.get_dword(o1), 0x0bad_f00d);
        assert_eq!(f.get_dword(o2), 0x1234_5678);
    }

    #[test]
    fn done_ctor_067a_zero_base_stamps_and_constant_kind() {
        let mut f = Fixture::default();
        let out = FUN_1198_067a(&mut f, Far::NULL, 0xfeed_face);
        assert_eq!(f.allocs, vec![(0x1d, out)]);
        assert_eq!(f.w(out, 0), tags::DONE_067A);
        assert_eq!(f.w(out, 2), SEG_1198);
        assert_eq!(f.dw(out, 0x19), 0xfeed_face);
        // base ctor zero-params → p3==0 → constant-3 law at +0x10
        assert_eq!(f.dw(out, 0x10), 3);
        assert_eq!(f.by(out, 0x14), 0);
        assert!(f.events.iter().all(|e| !e.starts_with("1dfe")));
        // 025c's own tally (asm 0315) fires in addition to 067a's (06f1)
        assert_eq!(f.tally, 2);
    }

    #[test]
    fn kind_075a_returns_three() {
        assert_eq!(FUN_1198_075a(), 3);
    }

    #[test]
    fn poll_1147_kind_table_and_caller_dx_passthrough() {
        assert_eq!(FUN_1198_1147(1, 0xaaaa), 7);
        assert_eq!(FUN_1198_1147(2, 0xaaaa), 0);
        assert_eq!(FUN_1198_1147(3, 0xaaaa), 0);
        assert_eq!(FUN_1198_1147(4, 0xaaaa), 0xaaaa);
        assert_eq!(FUN_1198_1147(0, 0xbeef), 0xbeef);
    }

    #[test]
    fn open_ctor_14e7_push_shape_and_tag() {
        let mut f = Fixture::default();
        f.dfe_answer = 9;
        let out = FUN_1198_14e7(&mut f, Far::NULL, 0x11, 0x22, 0x3333_4444, 0x5555_6666);
        assert_eq!(f.allocs, vec![(0x19, out)]);
        assert_eq!(f.w(out, 0), tags::OPEN_14E7);
        assert_eq!(f.w(out, 2), SEG_1198);
        // pushed (dw4, dw3, w2, w1, 0, this) → p2=0 @+0x15, p3=(w1|w2<<16)
        // @+0xc, p4=dw3 @+4, p5=dw4 @+8; p3 != 0 → 1dfe(w1, w2)
        assert_eq!(f.dw(out, 0x15), 0);
        assert_eq!(f.dw(out, 0xc), 0x0022_0011);
        assert_eq!(f.dw(out, 4), 0x3333_4444);
        assert_eq!(f.dw(out, 8), 0x5555_6666);
        assert_eq!(f.events, vec![format!("18d0({})", fstr(out)), "1dfe(0x11,0x22)".into()]);
        assert_eq!(f.dw(out, 0x10), 9);
    }

    #[test]
    fn file_ctor_15da_allocates_0x25_and_stamps_three_dwords() {
        let mut f = Fixture::default();
        let out = FUN_1198_15da(&mut f, Far::NULL, 0x0102_0304, 0x0a0b_0c0d, 0x1112_1314);
        assert_eq!(f.allocs, vec![(0x25, out)]);
        assert_eq!(f.w(out, 0), tags::FILE_15DA);
        assert_eq!(f.w(out, 2), SEG_1198);
        assert_eq!(f.dw(out, 0x19), 0x0102_0304);
        assert_eq!(f.dw(out, 0x1d), 0x0a0b_0c0d);
        assert_eq!(f.dw(out, 0x21), 0x1112_1314);
        assert_eq!(f.dw(out, 0x10), 3);
        // 025c tally (0315) + 15da tally (1652)
        assert_eq!(f.tally, 2);
    }

    #[test]
    fn lock_ctor_18f2_allocates_0x19_with_its_vtable_tag() {
        let mut f = Fixture::default();
        let out = FUN_1198_18f2(&mut f, Far::NULL, 0x77, 0x88, 1, 2);
        assert_eq!(f.allocs, vec![(0x19, out)]);
        assert_eq!(f.w(out, 0), tags::LOCK_18F2);
        assert_eq!(f.w(out, 2), SEG_1198);
        assert_eq!(f.dw(out, 0xc), 0x0088_0077);
        assert_eq!(f.dw(out, 4), 1);
        assert_eq!(f.dw(out, 8), 2);
    }

    #[test]
    fn voice_ctor_0f1c_full_mode1_arms_the_hook() {
        let mut f = Fixture::default();
        let src = Far { off: 0x300, seg: 0x4000 };
        let out = FUN_1198_0f1c(&mut f, Far::NULL, 0x11, 0x22, 7, 9, 1, src);
        assert_eq!(f.allocs, vec![(0x2b, out)]);
        assert_eq!(f.w(out, 0), tags::VOICE_0F1C);
        assert_eq!(f.w(out, 2), SEG_1198);
        assert_eq!(f.w(out, 0x29), 1);
        assert_eq!(f.by(out, 0x14), 1);
        assert_eq!(
            f.events,
            vec![
                "4106(0x1e)".to_string(),
                "11b0_0000(0xffff,0xffff)".to_string(),
                format!("18d0({})", fstr(out)),
                // 025c's p3 = (w1|w2<<16) != 0 → the 1dfe path fires
                "1dfe(0x11,0x22)".to_string(),
                format!("0e42({}, 0)", fstr(Far { off: out.off + 0x19, seg: out.seg })),
                format!("10a6({}, {})", fstr(Far { off: out.off + 0x19, seg: out.seg }), fstr(src)),
                format!("0f3c(2, {})", fstr(src)),
            ]
        );
        // poll 1147 fed +0x29 (=1) → 7, sign-extended dword at +0x10
        assert_eq!(f.dw(out, 0x10), 7);
    }

    #[test]
    fn voice_ctor_0f1c_mode3_latches_cwde_one_into_the_base() {
        let mut f = Fixture::default();
        let src = Far { off: 0x300, seg: 0x4000 };
        let out = FUN_1198_0f1c(&mut f, Far::NULL, 0, 0, 0, 0, 3, src);
        assert_eq!(f.w(out, 0), tags::VOICE_0F1C);
        assert_eq!(f.w(out, 0x29), 3);
        assert_eq!(f.by(out, 0x14), 0);
        // p2 = cwde(mode==3) = 1 landed at +0x15; the 1147 poll (mode 3 →
        // 0) OVERWRITES +0x10 after the base ctor's constant-3 write
        assert_eq!(f.dw(out, 0x15), 1);
        assert_eq!(f.dw(out, 0x10), 0);
    }
}
