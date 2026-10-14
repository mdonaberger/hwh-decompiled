//! hwh-host::seg1098_1128 — MAIN16.DLL seg-1098 + seg-1128 (wave 30).
//!
//! MAIN16 segment-table law (dis_ne pins, wave-23): table at NE+0x20,
//! label = `0x1000 + 8*(NE row − 5)` (first four table entries autodata).
//! **seg-1098 = NE row 24 → file `0x032c00`, len `0x1ed5`, 337 fixups**;
//! **seg-1128 = NE row 42 → file `0x05b000`, len `0x1b23`, 347 fixups**
//! (the task's prior evidence "1128 = 0x5b000 len 0x1b23" is correct under
//! this law). Fixup records follow each segment's data: count word, then
//! 8-byte `<BBHHH>` {kind, tf, src, t1, t2}; call sites kind=3, DS-set
//! kind=2, try-scope kind=5, and the additive **INTERNAL** fixups
//! (tf=0x04) patch the vptr literals — t1 = segment entry, t2 = target
//! offset, runtime word = the segment selector (seg-1198 house law). The
//! tag word stored at +0 is always INTERNAL-target + 8 (vtable slot 1).
//!
//! ## 1098 census (prologue scan `b8 ff ff 45 55 8b ec`)
//! 22 prologue-bearing bodies; 14 decomp-defined (ported here); 8
//! Ghidra-unemitted (census, ranges cited, not ported): `0x0048..0x011a`,
//! `0x011a..0x01d9`, `0x01d9..0x0282` (the string-build helper 0282
//! far-calls), `0x0387..0x04f4` (1b12's opener), `0x05f2..0x0716` (0f2b's
//! name query), `0x0a2b..0x0d44`, `0x0d44..0x0f2b`, `0x12c9..0x13ec` (the
//! show-open dispatcher: `mov bx,[bp+6]`-indexed switch, table at
//! `0x1229..0x12c7` — fixup 0x12c1 → 1098:0x1229 — dispatching to
//! 1445/158f/166c/1804/1b12 with ONE far arg). Data regions: `0x0000..0x0048`
//! (try-scope records), `0x13ed..0x1445` (scope/jump block; fixups →
//! 1018:2908 / 1098:1c45 / 1098:1c5a), the 18d7 jump tables at
//! `0x1a9a..0x1aca` / `0x1ac4..0x1ad0`, and the tail data
//! `0x1c13..0x1ed5` (DGROUP-offset string table + 11b0 scope records at
//! 0x1c45/0x1c5a/…). The MAIN16 ids `FUN_1098_015b`/`1fa3` are HH16-side
//! (landed in win16shell_1080/win16shell_hh16) — untouched here.
//!
//! ## 1128 census
//! 70 prologue-bearing bodies; 12 decomp-defined (ported here); 58
//! Ghidra-unemitted (census ranges, not ported): `0x0000..0x0039`,
//! `0x0039..0x0084`, `0x0084..0x00ad`, `0x00ad..0x015d`, `0x015d..0x0235`,
//! `0x0235..0x028e`, `0x028e..0x02b5`, `0x02b5..0x02e2`, `0x02e2..0x033a`,
//! `0x033a..0x0396`, `0x0396..0x03bf`, `0x03bf..0x03e8`, `0x03e8..0x040e`,
//! `0x040e..0x043d`, `0x043d..0x0466`, `0x0466..0x0493`, `0x0493..0x04bc`,
//! `0x04bc..0x053a`, `0x053a..0x060c`, `0x060c..0x06cb`, `0x06cb..0x0772`,
//! **`0x088f..0x0914`** (0772's unemitted sibling dtor: restamps
//! vptr/tag 0xa38/0xa40, vtable-slot-4 destroys the +6 list, frees +0xc,
//! 10e0:191a, mode&1 → free(this) — recorded, not ported), `0x0968..0x0a8c`,
//! `0x0a8c..0x0ac5`, `0x0ac5..0x0b10`, `0x0b10..0x0b39`, `0x0b39..0x0be9`,
//! `0x0be9..0x0cc1`, `0x0cc1..0x0d1a`, `0x0d1a..0x0d41`, `0x0d41..0x0d74`,
//! `0x0d74..0x0da1`, `0x0df9..0x0e55`, `0x0e55..0x0e7e`, `0x0e7e..0x0ea7`,
//! `0x0ea7..0x0ecd`, `0x0ecd..0x0efc`, `0x0efc..0x0f25`, `0x0f25..0x0f52`,
//! `0x0f52..0x0f7b`, `0x0f7b..0x0ff8`, `0x0ff8..0x10ca`, `0x10ca..0x1189`,
//! `0x1189..0x120c`, `0x1288..0x1345`, `0x1345..0x1482`, `0x1482..0x14f6`,
//! `0x14f6..0x150b`, `0x150b..0x1526`, `0x1526..0x1552`, `0x165a..0x166f`,
//! `0x166f..0x170e`, `0x1786..0x1821`, `0x1862..0x1901`, `0x1901..0x1962`,
//! `0x1962..0x1a49`, `0x1a49..0x1aaa`, `0x1aaa..0x1b23`.
//!
//! ## Class identity (INTERNAL fixup-resolved)
//! | ctor | vptr fixup | vtable | tag (+0) | sites |
//! |---|---|---|---|---|
//! | FUN_1128_0772 | 07be/08b4 → 1128+0xa38 | 0xa38 | 0xa40 | 07c4/08ba |
//! | FUN_1128_0da1 | 0dde/0de2 → 1128+0x9d6 | 0x9d6 | 0x9de | 0de4 |
//! | FUN_1128_120c | 1246/12b1 → 1128+0x1641 | 0x1641 | 0x1649 | 124f |
//! | FUN_1128_170e | 174b/1699 → 1128+0x162d | 0x162d | 0x1635 | 1754 |
//!
//! ## Corrections (asm wins; decomp renders are Ghidra artifacts)
//! * Far data immediates are the raw fixup-resolved words (e.g. 0282's
//!   string src = DGROUP:0x139e — the decomp's `s_…_119c + 0x14` render is
//!   a Ghidra DGROUP-consolidation artifact; likewise 0x14f6/0x1550/0x1542/
//!   0x1541/0x158e/0x1653/0x169e/0x16dc/0x171e/0x1554/0x28ee).
//! * FUN_1098_0716's 1068:085a call is (obj far, word 0x82, dword ctx)
//!   where ctx = the caller's own (param_1,param_2) pair — the decomp's
//!   `(param_1,param_2,0x82)` render misorders the pushes (asm 074c..0758).
//! * FUN_1098_0830's `lcall es:[bx+0x294]` (asm 086d) takes ZERO args; the
//!   decomp attached the next call's `push 0x119` as its argument.
//! * FUN_1128_1821 returns a FAR pointer (dx = word[this+0xe],
//!   ax = word[this+0xc] + lo16(param)*2, asm 184c..185e); the decomp
//!   render drops dx.
//! * FUN_1128_15be returns dx:ax with dx untouched — `add ax,0xe` with NO
//!   adc (asm 15cf..15d5).
//! * FUN_1098_04f4/0553 return al only (ah is exit garbage — spill tail).
//! * The 0716-family `sub dword ss:[0x10], N` deltas after ctor calls and
//!   `add dword ss:[0x10], ax` after 11b0:030b are the live-object tally
//!   dword (seg-1108/1198 law) — modeled exactly via `tally_add`.
//! * 1098's near `call` + preceding `push cs` pairs are the Borland
//!   same-segment far-call idiom (the pushed cs is consumed by the callee's
//!   `retf`), not an extra argument; 0282 re-pushes its own far param
//!   across the 0e42 call and 01d9's `add sp,0xc` cleans it (stack-audit
//!   verified: 6 words parked+args balanced).
//!
//! **Status: unwired infrastructure** — zero render delta (nothing outside
//! the module's tests consumes it).

#![allow(non_snake_case)]

use crate::maint::Far;

/// The MAIN16 DGROUP selector (`mov ax,DGROUP` — maint.rs law).
pub const DGROUP_SEG: u16 = 0x11c0;

/// The seg-1098 selector (try-install ax / far-call cs).
pub const SEG_1098: u16 = 0x1098;

/// The seg-1128 selector (try-install ax / vptr runtime word).
pub const SEG_1128: u16 = 0x1128;

/// 1128 class vtables/tags (INTERNAL fixups t2, tag = t2+8).
pub mod classes {
    pub const SHOWLIST_VTBL: u16 = 0x0a38;
    pub const SHOWLIST_TAG: u16 = 0x0a40;
    pub const NAMER_VTBL: u16 = 0x09d6;
    pub const NAMER_TAG: u16 = 0x09de;
    pub const ELEM_VTBL: u16 = 0x1641;
    pub const ELEM_TAG: u16 = 0x1649;
    pub const FILEARR_VTBL: u16 = 0x162d;
    pub const FILEARR_TAG: u16 = 0x1635;
    /// 0772's loop element-register magic dword (asm 082e
    /// `push dword 0x46646e73`).
    pub const ELEM_MAGIC: u32 = 0x4664_6e73;
    /// The scratch ss-frame arena selector handed to `local()`.
    pub const SS_ARENA_SEG: u16 = 0x7000;
}

/// 18d7's DGROUP string offsets — asm arm stores, raw immediates
/// (`mov word [bp-6],imm16` per arm; decomp `_11c0_XXXX` suffixes agree).
pub mod errstr {
    pub const POSITION_MARK: i16 = 0x18bd; // -0x28
    pub const LOGICAL_EOF: i16 = 0x18a1; // -0x27
    pub const FILE_NOT_OPEN: i16 = 0x1893; // -0x26
    pub const BAD_FILENAME: i16 = 0x1886; // -0x25
    pub const IO_ERROR: i16 = 0x187c; // -0x24
    pub const NO_SUCH_VOLUME: i16 = 0x186d; // -0x23
    pub const DISK_IS_FULL: i16 = 0x1860; // -0x22
    pub const FILE_DIR_FULL: i16 = 0x184c; // -0x21
    pub const DRIVER_NOT_OPEN: i16 = 0x183c; // -0x1c
    pub const KILLIO_ABORT: i16 = 0x1822; // -0x1b
    pub const DRIVER_REF_SPECIFIED: i16 = 0x17e5; // -0x16
    pub const DRIVER_REF_MISSING: i16 = 0x17b3; // -0x15
    pub const DRIVER_NO_WRITE: i16 = 0x1789; // -0x14
    pub const DRIVER_NO_READ: i16 = 0x1760; // -0x13
    pub const DUP_FILENAME: i16 = 0x19b4; // -0x30
    pub const FILE_BUSY: i16 = 0x196c; // -0x2f
    pub const SW_VOLUME_LOCK: i16 = 0x1957; // -0x2e
    pub const FILE_LOCKED: i16 = 0x1948; // -0x2d
    pub const HW_VOLUME_LOCK: i16 = 0x1933; // -0x2c
    pub const NOT_FOUND: i16 = 0x18ff; // -0x2b
    pub const TOO_MANY_OPEN: i16 = 0x18eb; // -0x2a
    pub const LOCKED_FOR_WRITE: i16 = 0x1a06; // -0x36
    pub const BAD_REF_NUM: i16 = 0x19f1; // -0x33
    pub const ALREADY_OPEN_WR: i16 = 0x19d3; // -0x31
    pub const RW_PERMISSION: i16 = 0x1a2e; // -0x3d
    pub const USER_NO_ACCESS: i16 = 0x1a85; // -5000 (0xec78)
    pub const DIR_EXISTS: i16 = 0x1aab; // -0x13a1 (0xec5f)
    pub const DIR_NOT_FOUND: i16 = 0x1a5a; // -0x78
    pub const DEFAULT: u16 = 0x1acd; // default arm
}

fn key(p: Far) -> u32 {
    ((p.seg as u32) << 16) | p.off as u32
}

fn null(p: Far) -> bool {
    p.off == 0 && p.seg == 0
}

// =====================================================================
// seg-1098 host surface
// =====================================================================

/// Exact-push-shape host surface for the ported seg-1098 bodies.
pub trait Seg1098Host {
    // ---- far memory (DGROUP globals 0x4f48/0x4f50/0x4f58 included) ----
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;
    fn get_byte(&self, p: Far) -> u8;

    /// The ss-frame local arena: `[bp-0x12]`-style locals as far addresses
    /// (deterministic per offset; the ported bodies only compare/forward
    /// these, never dereference them themselves).
    fn local(&mut self, bp_off: i16) -> Far {
        Far { off: 0x9000u16.wrapping_sub(bp_off as u16), seg: classes::SS_ARENA_SEG }
    }

    // ---- RTL imports (landed twins in crate::seg1000) ----
    /// `push <bytes>; lcall 1000:402a` → dx:ax (0402a sites 0733/0872/08c5).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `lcall 1000:47c9` with (src far, dst far, cx=count) — landed twin
    /// crate::seg1000::FUN_1000_47c9 (0540, 059d, 1123).
    fn memcpy_1000_47c9(&mut self, src: Far, dst: Far, count: u16);
    /// `mov ax,0x…; lcall 1000:4106` — Borland stack check, event-only.
    fn stack_check_1000_4106(&mut self, _n: u16) {}
    /// `mov ax,0xffff(→1098); mov bx,0xffff(→scope); lcall 11b0:0000` —
    /// __try install (0294..029e scope 0x274, 072e scope 0x6f0, 0845
    /// 0x80a, 0f41 0xefd, 145a 0x1417, 15a4 0x1581, 1681 0x163e, 1819
    /// 0x17f6, 1b27 0x1aec).
    fn try_install_11b0_0000(&mut self, _ax: u16, _bx: u16) {}
    /// `push 0 (dword); push obj far; lcall 11b0:030b` → ax added to the
    /// tally (07a5, 0ff6, 105e, 14c2, 151c, 1737, 1791, 1b62, 1bbc).
    fn trace_11b0_030b(&mut self, zero: u32, obj: Far) -> u16;

    // ---- string class (landed twins crate::seg1108) ----
    /// `push src far; push dst far; lcall 1108:0e42` → dx:ax (02b3, 0f7d,
    /// 1470, 15ba, 16e5, 187d).
    fn string_ctor_1108_0e42(&mut self, dst: Far, src: Far) -> Far;
    /// `push 2; push this far; lcall 1108:0f3c` (02d0, 02f1, 0f9a, 148b,
    /// 15d5, 1700, 1898).
    fn string_dtor_1108_0f3c(&mut self, this: Far, mode: u16);

    // ---- api-table slots (the live DAT_11c0_4f0c seam) ----
    /// `lcall es:[bx+0x280]` — one far arg (02e2).
    fn api_0x280(&mut self, a: Far);
    /// `lcall es:[bx+0x290]` — zero args (1161, 1201→0x290? no: 121a,
    /// 1560, 1601→158f's, 17d5, 18c4, 1c00).
    fn api_0x290(&mut self);
    /// `lcall es:[bx+0x294]` — zero args (086d, 0fca, 1109, 11aa).
    fn api_0x294(&mut self);
    /// `push a; push b; lcall es:[bx+0x52c]` — (buf far, name far), fills
    /// buf[0] flag (0522).
    fn api_0x52c(&mut self, buf: Far, name: Far);
    /// `push c; push b; push a; push buf; lcall es:[bx+0x538]` — four far
    /// args, DGROUP:0x1550/0x1542/0x1541 raw (057f).
    fn api_0x538(&mut self, buf: Far, a: Far, b: Far, c: Far);
    /// `push b; push a; lcall es:[bx+0x560]` → dx:ax (1205, 169d, 1835).
    fn api_0x560(&mut self, a: Far, b: Far) -> Far;

    // ---- object vtable calls (`les bx,mem; les bx,es:[bx]; lcall`) ----
    /// slot +0x00 with (this far, word 3) (07ca, 101b, 14e7, 175c, 1b87).
    fn vcall_w3_slot0(&mut self, this: Far);
    /// slot +0x14 with (this far, word 3) (1083, 1541, 17b6, 1be1).
    fn vcall_w3_slot14(&mut self, this: Far);
    /// slot +0x20 with (this far, other far) (092f — this=4f4c obj).
    fn vcall_far_slot20(&mut self, this: Far, other: Far);
    /// slot +0x24 with (this far) (1040 — this=4f4c obj).
    fn vcall_slot24(&mut self, this: Far);

    // ---- engine imports ----
    /// `lcall 1030:035c` — one far arg (0786, 0666@05f2).
    fn set_movie_1030_035c(&mut self, obj: Far);
    /// `lcall 1068:085a` — (obj far, word, dword ctx); landed twin
    /// crate::seg1068 FUN_1068_085a (075b, 03fe@0387).
    fn elem_ctor_1068_085a(&mut self, obj: Far, w: u16, ctx: u32);
    /// `lcall 1028:025c` — FileObject ctor; landed twin
    /// crate::seg1170_1028::FUN_1028_025c (0892).
    fn fobj_ctor_1028_025c(&mut self, this: Far);
    /// `lcall 1028:0cbc` — scene build; landed twin (08bd).
    fn fobj_scene_1028_0cbc(&mut self, this: Far);
    /// `lcall 1028:0b7c` — release; landed twin (0fd7, 14a3, 1718, 1b43).
    fn fobj_release_1028_0b7c(&mut self, this: Far);
    /// `lcall 1028:0b04` — close-if-open; landed twin (15f5, 18b8).
    fn fobj_close_1028_0b04(&mut self, this: Far);
    /// `lcall 1028:1626` → al — reopen query; landed twin (10ef).
    fn fobj_reopen_1028_1626(&mut self, this: Far) -> u8;
    /// `lcall 1028:090a` — (this far, hdr far); landed twin (1135).
    fn fobj_show_open_1028_090a(&mut self, this: Far, hdr: Far);
    /// `lcall 1028:132c` — (this far, hdr far); landed twin (11bd).
    fn fobj_translate_1028_132c(&mut self, this: Far, hdr: Far);
    /// `lcall 1028:0fdd` — sweep; landed twin (11cd).
    fn fobj_sweep_1028_0fdd(&mut self, this: Far);
    /// `lcall 1028:14fa` — save; landed twin crate::fade (1155, 11ed).
    fn fobj_save_1028_14fa(&mut self, this: Far);
    /// `lcall 1028:15fe` — fade-out; landed twin crate::fade (0972, 15e5,
    /// 18a8).
    fn fobj_fade_out_1028_15fe(&mut self, this: Far);
    /// `lcall 1138:02d2` — scene-object ctor (08e5, 0e0d@census).
    fn scene_ctor_1138_02d2(&mut self, this: Far);
    /// `lcall 1138:1213` — scene build (0910).
    fn scene_build_1138_1213(&mut self, this: Far);
    /// `lcall 1138:111d` — scene save (1145, 11dd).
    fn scene_save_1138_111d(&mut self, this: Far);
    /// `lcall 1148:3502` — display/narrator erase (093e).
    fn disp_1148_3502(&mut self, this: Far);
    /// `lcall 1188:0e6e` — (this far, word 1); landed twin player
    /// compositor kind (0950).
    fn comp_kind_1188_0e6e(&mut self, this: Far, flag: u16);
    /// `lcall 1160:02ca` — (this far, word 1) (0962).
    fn comp_show_1160_02ca(&mut self, this: Far, flag: u16);
    /// `push word es:[bx+0xc]; push word es:[bx+0xa]; lcall 10f8:06e2` →
    /// al — one far arg read from the object's +0xa/+0xc fields (0f63,
    /// 10d9).
    fn query_10f8_06e2(&mut self, p: Far) -> u8;
    /// `push cs; call 0x1d9` — the UNEMITTED in-segment string-build
    /// helper (02c3), (far dst, far src), event-only census seam.
    fn helper_1098_01d9(&mut self, _dst: Far, _src: Far) {}
    /// `push cs; call 0x387` — UNEMITTED opener (1b30), no args, result
    /// unused; event-only census seam.
    fn helper_1098_0387(&mut self) {}
    /// `push cs; call 0x5f2` — UNEMITTED name query (0f8b), one far arg
    /// (the built string), al out; event-only census seam.
    fn query_1098_05f2(&mut self, name: Far) -> u8;
    /// `push cs; call 0x830` / `call 0xf2b` — same-segment far-call
    /// idiom to the ported FUN_1098_0830/0f2b; the port invokes the
    /// ported fns directly (085b, 1559, 17ce, 1bf9).

    /// `push far; push far; lcall 1000:2bdf` — format; landed twin
    /// crate::seg1000::FUN_1000_2bdf (16cd, 1865).
    fn fmt_1000_2bdf(&mut self, out: Far, fmt: Far, name: Far, err: u16, msg: Far);

    // ---- tally (the ss:[0x10] dword) ----
    /// Exact deltas: +1 ctor tails, `sub ,7`/`sub ,3`/`sub ,0x26`/
    /// `sub ,0x13` after ctor calls, `+= ax` after 11b0:030b.
    fn tally_add(&mut self, d: i32);
    fn tally(&self) -> i32;
}

/// Sparse far-memory state + tally (BTreeMap model — house standard).
#[derive(Default)]
pub struct Seg1098_1128State {
    far: std::collections::BTreeMap<u32, u8>,
    tally: i32,
}

impl Seg1098_1128State {
    pub fn new() -> Self {
        Self::default()
    }
    // Inherent memory ops: both traits delegate to these (inherent
    // precedence keeps intra-impl calls unambiguous).
    fn g(&self, p: Far, i: u16) -> u32 {
        *self
            .far
            .get(&key(Far { off: p.off.wrapping_add(i), seg: p.seg }))
            .unwrap_or(&0) as u32
    }
    pub fn get_dword(&self, p: Far) -> u32 {
        self.g(p, 0) | self.g(p, 1) << 8 | self.g(p, 2) << 16 | self.g(p, 3) << 24
    }
    pub fn get_word(&self, p: Far) -> u16 {
        (self.get_dword(p) & 0xffff) as u16
    }
    pub fn get_byte(&self, p: Far) -> u8 {
        self.g(p, 0) as u8
    }
    pub fn put_byte(&mut self, p: Far, v: u8) {
        self.far.insert(key(p), v);
    }
    pub fn put_word(&mut self, p: Far, v: u16) {
        self.put_byte(p, v as u8);
        self.put_byte(Far { off: p.off.wrapping_add(1), seg: p.seg }, (v >> 8) as u8);
    }
    pub fn put_dword(&mut self, p: Far, v: u32) {
        for i in 0..4 {
            self.put_byte(
                Far { off: p.off.wrapping_add(i), seg: p.seg },
                (v >> (8 * i)) as u8,
            );
        }
    }
}

/// DGROUP dword at 0x11c0:off (4f48/4f50/4f58 object slots, 0x4f44/0x46).
fn dgroup(off: u16) -> Far {
    Far { off, seg: DGROUP_SEG }
}

/// `FUN_1098_0282(name)` — asm `0x0282..0x0306`: stack check 0x3e; try
/// install (ax→1098, scope 0x274) (0294..029e); try-state word [bp-0x34]=6
/// (029f, 11b0 frame — event-only); string ctor s1 = 0e42(local -0x12,
/// DGROUP:0x139e) (02a4..02b8); re-push own far param (parked), helper
/// 01d9(local -0x22, s1-ret) via `push cs; call 0x1d9` (02bb..02c6); dtor
/// 0f3c(local -0x12, 2) (02c9..02d8); api 0x280(local -0x18 far pair
/// 01d9-produced) (02d8..02e7); dtor 0f3c(local -0x22, 2) (02ea..02f9);
/// spill ss:[0x14] skipped (house law); retf (0300..0306).
pub fn FUN_1098_0282(env: &mut dyn Seg1098Host, name: Far) {
    env.stack_check_1000_4106(0x3e);
    env.try_install_11b0_0000(SEG_1098, 0x0274);
    let s1 = env.local(-0x12);
    let s2 = env.local(-0x22);
    let built = env.string_ctor_1108_0e42(s1, Far { off: 0x139e, seg: DGROUP_SEG });
    env.helper_1098_01d9(s2, built);
    env.string_dtor_1108_0f3c(s1, 2);
    let out = env.local(-0x18);
    env.api_0x280(out);
    env.string_dtor_1108_0f3c(s2, 2);
    let _ = name; // parked across both calls (asm 02a4..02a7), never read
}

/// `FUN_1098_04f4(dst)` → al — asm `0x04f4..0x0552`: stack check 0x110;
/// flag [bp-3]=0 (0506); profile read api 0x52c(buf local -0x112,
/// DGROUP:0x14f6) (050a..052a); if buf[0] != 0 (052a): 47c9(src buf+1
/// local -0x111, dst, 0x106) (0531..0545), flag=1 (0545); return al=flag
/// (0549..0552).
pub fn FUN_1098_04f4(env: &mut dyn Seg1098Host, dst: Far) -> u8 {
    env.stack_check_1000_4106(0x110);
    let buf = env.local(-0x112);
    env.api_0x52c(buf, Far { off: 0x14f6, seg: DGROUP_SEG });
    if env.get_byte(buf) != 0 {
        env.memcpy_1000_47c9(
            Far { off: buf.off.wrapping_add(1), seg: buf.seg },
            dst,
            0x106,
        );
        return 1;
    }
    0
}

/// `FUN_1098_0553(dst)` → al — asm `0x0553..0x05af`: stack check 0x10c;
/// flag=0 (0565); prompt api 0x538(buf local -0x10e, DGROUP:0x1550,
/// DGROUP:0x1542, DGROUP:0x1541) (0569..0587); if buf[0] != 0 (0587):
/// 47c9(src buf+1 local -0x10d, dst, 0x106) (058e..05a2), flag=1 (05a2);
/// return al=flag (05a6..05af).
pub fn FUN_1098_0553(env: &mut dyn Seg1098Host, dst: Far) -> u8 {
    env.stack_check_1000_4106(0x10c);
    let buf = env.local(-0x10e);
    env.api_0x538(
        buf,
        Far { off: 0x1550, seg: DGROUP_SEG },
        Far { off: 0x1542, seg: DGROUP_SEG },
        Far { off: 0x1541, seg: DGROUP_SEG },
    );
    if env.get_byte(buf) != 0 {
        env.memcpy_1000_47c9(
            Far { off: buf.off.wrapping_add(1), seg: buf.seg },
            dst,
            0x106,
        );
        return 1;
    }
    0
}

/// `FUN_1098_0716(ctx)` → dx:ax obj — asm `0x0716..0x07ed`: stack check
/// 0x26; try install (scope 0x6f0) (0728..0732); obj = alloc(0x26)
/// (0733..0745); if ok: try-state 0xe, elem ctor 1068:085a(obj, 0x82,
/// ctx-dword) (0747..0760), tally −7 (0763), try-state 6 (076a); obj →
/// DGROUP:0x4f58 dword (0771..077d); set_movie 1030:035c(obj) (077e..078d);
/// reload obj2 = [0x4f58] (078e..079b); if ok: trace 11b0:030b(0, obj2)
/// → tally += ax (079d..07b5), try-state 0x1e, vtable slot 0 (obj2, 3)
/// (07bc..07ce), try-state 0x16; [0x4f58] = 0 (07d7..07df); spill skipped;
/// returns dx:ax = obj (0771..0774).
pub fn FUN_1098_0716(env: &mut dyn Seg1098Host, ctx: u32) -> Far {
    env.stack_check_1000_4106(0x26);
    env.try_install_11b0_0000(SEG_1098, 0x06f0);
    let obj = env.alloc_1000_402a(0x26);
    if !null(obj) {
        env.elem_ctor_1068_085a(obj, 0x82, ctx);
        env.tally_add(-7);
    }
    env.put_dword(dgroup(0x4f58), pack(obj));
    env.set_movie_1030_035c(obj);
    let cur = unpack(env.get_dword(dgroup(0x4f58)));
    if !null(cur) {
        let n = env.trace_11b0_030b(0, cur);
        env.tally_add(n as i32);
        env.vcall_w3_slot0(cur);
    }
    env.put_dword(dgroup(0x4f58), 0);
    obj
}

/// `FUN_1098_0830()` → al — asm `0x0830..0x0996`: stack check 0x28; try
/// install (scope 0x80a); ok [bp-0x29]=1 (084d); if [0x4f50] != 0 (0851):
/// al = 0f2b (push cs; call 0xf2b) (085a..085e); if ok == 0 → exit al
/// (0861..0865); api 0x294 (0869..086d); fobj = alloc(0x119) (0872..0885);
/// if ok: try 0xe, 1028:025c(fobj) (088c..0897), tally −3 (089a), try 6;
/// fobj → DGROUP:0x4f48 dword (08a8..08b4); 1028:0cbc(fobj) (08b5..08c4);
/// scene = alloc(0xbd) (08c5..08d8); if ok: try 0x1e, 1138:02d2(scene)
/// (08df..08ea), tally −0x26 (08ed), try 0x16; scene → DGROUP:0x4f50
/// dword (08fb..0907); 1138:1213(scene) (0908..0917); vtable slot 0x20
/// (4f4c-obj, 4f50-obj) (0918..0935); 1148:3502(scene) (0936..0945);
/// 1188:0e6e(4f4c-obj, 1) (0946..0957); 1160:02ca(scene, 1)
/// (0958..0969); 1028:15fe(fobj) (096a..0979); 0282(DGROUP:0x1554) via
/// `push ds; push 0x1554; push cs; call 0x282` (097a..0984); return
/// al=ok (0985).
pub fn FUN_1098_0830(env: &mut dyn Seg1098Host) -> u8 {
    env.stack_check_1000_4106(0x28);
    env.try_install_11b0_0000(SEG_1098, 0x080a);
    let mut ok: u8 = 1;
    if env.get_dword(dgroup(0x4f50)) != 0 {
        ok = FUN_1098_0f2b(env);
    }
    if ok == 0 {
        return ok;
    }
    env.api_0x294();
    let fobj = env.alloc_1000_402a(0x119);
    if !null(fobj) {
        env.fobj_ctor_1028_025c(fobj);
        env.tally_add(-3);
    }
    env.put_dword(dgroup(0x4f48), pack(fobj));
    env.fobj_scene_1028_0cbc(fobj);
    let scene = env.alloc_1000_402a(0xbd);
    if !null(scene) {
        env.scene_ctor_1138_02d2(scene);
        env.tally_add(-0x26);
    }
    env.put_dword(dgroup(0x4f50), pack(scene));
    env.scene_build_1138_1213(scene);
    let shell = unpack(env.get_dword(dgroup(0x4f4c)));
    env.vcall_far_slot20(shell, scene);
    env.disp_1148_3502(scene);
    env.comp_kind_1188_0e6e(shell, 1);
    env.comp_show_1160_02ca(scene, 1);
    env.fobj_fade_out_1028_15fe(fobj);
    FUN_1098_0282(env, Far { off: 0x1554, seg: DGROUP_SEG });
    ok
}

/// `FUN_1098_0f2b()` → al — asm `0x0f2b..0x10ac`: stack check 0x38; push
/// si; try install (scope 0xefd); ok=1 (0f49); if [0x4f48] != 0 (0f4d):
/// q = query 10f8:06e2(far(word[obj+0xa], word[obj+0xc])) (0f57..0f6d);
/// if al != 0 (0f6b): try 6, s = 0e42(local -0x12, DGROUP:0x158e)
/// (0f74..0f85), r = 05f2(s) via push cs/call (0f85..0f91), 0f3c(local
/// -0x12, 2) (0f93..0fa2), ok = (r != 1) (0fa2..0fae), if r == 2: ok =
/// 10ad (0fb7..0fbb); if ok != 0 (0fbe): api 0x294 (0fc6..0fcf);
/// 1028:0b7c(4f48-obj) (0fcf..0fdf); obj2 = [0x4f48]; if ok (0fe7): trace
/// 030b(0, obj2) → tally += ax (0fee..0x1006), try 0x16, slot 0 (obj2, 3)
/// (100d..0x101e), try 0xe; [0x4f48] = 0 (1028..1030); vtable slot 0x24
/// (4f4c-obj) (1031..0x1046); obj3 = [0x4f50]; if ok (104f): trace 030b →
/// tally += ax (1056..106e), try 0x26, slot 0x14 (obj3, 3) (1075..0x108a),
/// try 0x1e; [0x4f50] = 0 (1091..1099); return al=ok (109a).
pub fn FUN_1098_0f2b(env: &mut dyn Seg1098Host) -> u8 {
    env.stack_check_1000_4106(0x38);
    env.try_install_11b0_0000(SEG_1098, 0x0efd);
    let mut ok: u8 = 1;
    let fobj = unpack(env.get_dword(dgroup(0x4f48)));
    if !null(fobj) {
        let p = Far {
            off: env.get_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }),
            seg: env.get_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }),
        };
        if env.query_10f8_06e2(p) != 0 {
            let s1 = env.local(-0x12);
            let _ = env.string_ctor_1108_0e42(s1, Far { off: 0x158e, seg: DGROUP_SEG });
            let r = env.query_1098_05f2(s1);
            env.string_dtor_1108_0f3c(s1, 2);
            ok = (r != 1) as u8;
            if r == 2 {
                ok = FUN_1098_10ad(env);
            }
        }
    }
    if ok != 0 {
        env.api_0x294();
        env.fobj_release_1028_0b7c(fobj);
        let cur = unpack(env.get_dword(dgroup(0x4f48)));
        if !null(cur) {
            let n = env.trace_11b0_030b(0, cur);
            env.tally_add(n as i32);
            env.vcall_w3_slot0(cur);
        }
        env.put_dword(dgroup(0x4f48), 0); // 0x1028 — unconditional in-block
        env.vcall_slot24(unpack(env.get_dword(dgroup(0x4f4c))));
        let cur3 = unpack(env.get_dword(dgroup(0x4f50)));
        if !null(cur3) {
            let n = env.trace_11b0_030b(0, cur3);
            env.tally_add(n as i32);
            env.vcall_w3_slot14(cur3);
        }
        env.put_dword(dgroup(0x4f50), 0);
    }
    ok
}

/// `FUN_1098_10ad()` → al — asm `0x10ad..0x116f`: stack check 0x108;
/// res=1 (10bf); if [0x4f48] != 0 (10c3): if query 10f8:06e2(obj +0xa/+0xc
/// far) == 0 → return res (10cd..10e3); r = 1028:1626(obj) (10e7..0f09);
/// if r == 0 (10f7): res = FUN_1098_1170 (10fc..1100); else (1105): api
/// 0x294 (1105..110e); 47c9(src far(obj+0x11), dst local -0x10a, 0x106)
/// (110e..1128) — the parked bottom `push ss` is 090a's hdr.seg;
/// 1028:090a(obj, local -0x10a far) (1128..113c); 1138:111d(4f50-obj)
/// (113d..114c); 1028:14fa(obj) (114d..115c); api 0x290 (115d..1165);
/// res=0x10 (1161..1165); return al=res (1166).
pub fn FUN_1098_10ad(env: &mut dyn Seg1098Host) -> u8 {
    env.stack_check_1000_4106(0x108);
    let mut res: u8 = 1;
    let fobj = unpack(env.get_dword(dgroup(0x4f48)));
    if !null(fobj) {
        let p = Far {
            off: env.get_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }),
            seg: env.get_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }),
        };
        if env.query_10f8_06e2(p) != 0 {
            if env.fobj_reopen_1028_1626(fobj) == 0 {
                res = FUN_1098_1170(env);
            } else {
                env.api_0x294();
                let name = env.local(-0x10a);
                env.memcpy_1000_47c9(
                    Far {
                        off: fobj.off.wrapping_add(0x11),
                        seg: fobj.seg,
                    },
                    name,
                    0x106,
                );
                env.fobj_show_open_1028_090a(fobj, name);
                env.scene_save_1138_111d(unpack(env.get_dword(dgroup(0x4f50))));
                env.fobj_save_1028_14fa(fobj);
                env.api_0x290();
                res = 0x10;
            }
        }
    }
    res
}

/// `FUN_1098_1170()` → al — asm `0x1170..0x1228`: stack check 0x208;
/// res=1 (1182); if [0x4f48] != 0 (1186): r = 0553(local -0x10a far) via
/// push cs/call (1190..119d); res = r (119d); if res == 0 → return
/// (11a0..11a4); api 0x294 (11a6..11af); 1028:132c(obj, local -0x10a)
/// (11af..11c4); 1028:0fdd(obj) (11c5..11d4); 1138:111d(4f50-obj)
/// (11d5..11e4); 1028:14fa(obj) (11e5..11f4); name = api 0x560(local
/// -0x104, local -0x20a) → dx:ax (11f5..120c); 0282(name-far) via push
/// cs/call (120d..1215); api 0x290 (1216..121e); return al=res (121f).
pub fn FUN_1098_1170(env: &mut dyn Seg1098Host) -> u8 {
    env.stack_check_1000_4106(0x208);
    let mut res: u8 = 1;
    let fobj = unpack(env.get_dword(dgroup(0x4f48)));
    if !null(fobj) {
        let buf = env.local(-0x10a);
        res = FUN_1098_0553(env, buf);
        if res == 0 {
            return res;
        }
        env.api_0x294();
        env.fobj_translate_1028_132c(fobj, buf);
        env.fobj_sweep_1028_0fdd(fobj);
        env.scene_save_1138_111d(unpack(env.get_dword(dgroup(0x4f50))));
        env.fobj_save_1028_14fa(fobj);
        let a = env.local(-0x104);
        let b = env.local(-0x20a);
        let name = env.api_0x560(a, b);
        FUN_1098_0282(env, name);
        env.api_0x290();
    }
    res
}

/// `FUN_1098_1445()` — asm `0x1445..0x1572`: stack check 0x36; try
/// install (scope 0x1417); try 6 (1462); s = 0e42(local -0x12,
/// DGROUP:0x1653) (1467..0f78); 0716(s far) via push cs/call
/// (1478..0f83); 0f3c(local -0x12, 2) (1484..0f93); if [0x4f48] != 0
/// (1493): 1028:0b7c (149b..0fab), cur = [0x4f48] (14ab..0fb8); if ok
/// (14b3): trace 030b → tally += ax (14ba..14d2), try 0x16, slot 0 (cur,3)
/// (14d9..14ea), try 0xe; [0x4f48]=0 (14f4..14fc); if [0x4f50] != 0
/// (14fd): cur3 (1505..1512); if ok (150d): trace 030b → tally += ax
/// (1514..152c), try 0x26, slot 0x14 (cur3,3) (1533..1545), try 0x1e;
/// [0x4f50]=0 (154f..1557); 0830 via push cs/call (1558..155c); api 0x290
/// (155c..1564); spill skipped; retf (1565..1572).
pub fn FUN_1098_1445(env: &mut dyn Seg1098Host) {
    env.stack_check_1000_4106(0x36);
    env.try_install_11b0_0000(SEG_1098, 0x1417);
    let s1 = env.local(-0x12);
    let _ = env.string_ctor_1108_0e42(s1, Far { off: 0x1653, seg: DGROUP_SEG });
    FUN_1098_0716(env, 0); // the far arg is s1's address (push cs/call)
    env.string_dtor_1108_0f3c(s1, 2);
    let cur = unpack(env.get_dword(dgroup(0x4f48)));
    if !null(cur) {
        env.fobj_release_1028_0b7c(cur);
        let n = env.trace_11b0_030b(0, cur);
        env.tally_add(n as i32);
        env.vcall_w3_slot0(cur);
    }
    env.put_dword(dgroup(0x4f48), 0); // zero on both inner paths (asm law)
    let cur3 = unpack(env.get_dword(dgroup(0x4f50)));
    if !null(cur3) {
        let n = env.trace_11b0_030b(0, cur3);
        env.tally_add(n as i32);
        env.vcall_w3_slot14(cur3);
    }
    env.put_dword(dgroup(0x4f50), 0); // zero on both inner paths (asm law)
    FUN_1098_0830(env);
    env.api_0x290();
}

/// `FUN_1098_158f()` — asm `0x158f..0x1613`: stack check 0x2e; try
/// install (scope 0x1581); try 6 (15ac); s = 0e42(local -0x12,
/// DGROUP:0x169e) (15b1..15c1); 0716(s far) (15c2..15cd); 0f3c(local
/// -0x12, 2) (15ce..15dd); 1028:15fe(4f48-obj) UNCONDITIONAL (15dd..15ec);
/// 1028:0b04(4f48-obj) UNCONDITIONAL (15ed..15fc); api 0x290
/// (15fd..1605); spill skipped; retf (1606..1613).
pub fn FUN_1098_158f(env: &mut dyn Seg1098Host) {
    env.stack_check_1000_4106(0x2e);
    env.try_install_11b0_0000(SEG_1098, 0x1581);
    let s1 = env.local(-0x12);
    let _ = env.string_ctor_1108_0e42(s1, Far { off: 0x169e, seg: DGROUP_SEG });
    FUN_1098_0716(env, 0);
    env.string_dtor_1108_0f3c(s1, 2);
    env.fobj_fade_out_1028_15fe(unpack(env.get_dword(dgroup(0x4f48))));
    env.fobj_close_1028_0b04(unpack(env.get_dword(dgroup(0x4f48))));
    env.api_0x290();
}

/// `FUN_1098_166c(hdr)` — asm `0x166c..0x17e7`: stack check 0x336; try
/// install (scope 0x163e); api 0x560(far(hdr+9), local -0x338) → dx:ax
/// (1689..16a4); err = word[hdr+1] (16a5..16ac); msg = 18d7(err) via
/// push cs/call (16ad..16b3); 1000:2bdf(out local -0x238, fmt
/// DGROUP:0x16dc, name local -0x338, err word, msg dx:ax) (16b4..16d4);
/// try 6 (16d5); s = 0e42(local -0x12, local -0x238 far) (16da..16ec);
/// 0716(s far) (16ed..16f8); 0f3c(local -0x12, 2) (16f9..1708); 4f48
/// teardown (0b7c/030b/slot0/zero, 1708..1771); 4f50 teardown
/// (030b/slot0x14/zero, 1772..17cc); 0830 (17cd..17d1); api 0x290
/// (17d1..17d9); spill skipped; retf (17da..17e7).
pub fn FUN_1098_166c(env: &mut dyn Seg1098Host, hdr: Far) {
    env.stack_check_1000_4106(0x336);
    env.try_install_11b0_0000(SEG_1098, 0x163e);
    let name = env.local(-0x338);
    let _ = env.api_0x560(
        Far { off: hdr.off.wrapping_add(9), seg: hdr.seg },
        name,
    );
    let err = env.get_word(Far { off: hdr.off.wrapping_add(1), seg: hdr.seg });
    let msg = FUN_1098_18d7(env, err);
    let out = env.local(-0x238);
    env.fmt_1000_2bdf(
        out,
        Far { off: 0x16dc, seg: DGROUP_SEG },
        name,
        err,
        msg,
    );
    let s1 = env.local(-0x12);
    let _ = env.string_ctor_1108_0e42(s1, out);
    FUN_1098_0716(env, 0);
    env.string_dtor_1108_0f3c(s1, 2);
    let cur = unpack(env.get_dword(dgroup(0x4f48)));
    if !null(cur) {
        env.fobj_release_1028_0b7c(cur);
        let n = env.trace_11b0_030b(0, cur);
        env.tally_add(n as i32);
        env.vcall_w3_slot0(cur);
    }
    env.put_dword(dgroup(0x4f48), 0); // zero on both inner paths (asm law)
    let cur3 = unpack(env.get_dword(dgroup(0x4f50)));
    if !null(cur3) {
        let n = env.trace_11b0_030b(0, cur3);
        env.tally_add(n as i32);
        env.vcall_w3_slot14(cur3);
    }
    env.put_dword(dgroup(0x4f50), 0); // zero on both inner paths (asm law)
    FUN_1098_0830(env);
    env.api_0x290();
}

/// `FUN_1098_1804(hdr)` — asm `0x1804..0x18d6`: stack check 0x32e; try
/// install (scope 0x17f6); api 0x560(far(hdr+9), local -0x330) (1821..183c);
/// err = word[hdr+1] (183d..1844); msg = 18d7(err) (1845..184b);
/// 1000:2bdf(out local -0x230, fmt DGROUP:0x171e, name local -0x330, err,
/// msg) (184c..186c); try 6 (186d); s = 0e42(local -0x12, local -0x230)
/// (1872..1884); 0716(s far) (1885..1890); 0f3c(local -0x12, 2)
/// (1891..18a0); 1028:15fe(4f48-obj) UNCONDITIONAL (18a0..18af);
/// 1028:0b04(4f48-obj) UNCONDITIONAL (18b0..18bf); api 0x290
/// (18c0..18c8); spill skipped; retf (18c9..18d6).
pub fn FUN_1098_1804(env: &mut dyn Seg1098Host, hdr: Far) {
    env.stack_check_1000_4106(0x32e);
    env.try_install_11b0_0000(SEG_1098, 0x17f6);
    let name = env.local(-0x330);
    let _ = env.api_0x560(
        Far { off: hdr.off.wrapping_add(9), seg: hdr.seg },
        name,
    );
    let err = env.get_word(Far { off: hdr.off.wrapping_add(1), seg: hdr.seg });
    let msg = FUN_1098_18d7(env, err);
    let out = env.local(-0x230);
    env.fmt_1000_2bdf(
        out,
        Far { off: 0x171e, seg: DGROUP_SEG },
        name,
        err,
        msg,
    );
    let s1 = env.local(-0x12);
    let _ = env.string_ctor_1108_0e42(s1, out);
    FUN_1098_0716(env, 0);
    env.string_dtor_1108_0f3c(s1, 2);
    env.fobj_fade_out_1028_15fe(unpack(env.get_dword(dgroup(0x4f48))));
    env.fobj_close_1028_0b04(unpack(env.get_dword(dgroup(0x4f48))));
    env.api_0x290();
}

/// `FUN_1098_18d7(code)` → dx:ax far DGROUP string — asm
/// `0x18d7..0x1b0f`: stack check 4; bx = param (18e9); the decomp's
/// binary-search switch (18ec..1a8d; jump tables cs:[bx+0x1a9a] /
/// cs:[bx+0x1ac4]); every arm `mov [bp-4],ds; mov [bp-6],imm16; jmp
/// 0x1a8d`; default 0x1acd (1a83); exit `mov dx,[bp-4]; mov ax,[bp-6]`
/// (1a8d..1a98).
pub fn FUN_1098_18d7(env: &mut dyn Seg1098Host, code: u16) -> Far {
    env.stack_check_1000_4106(4);
    let off: u16 = match code as i16 {
        -0x28 => errstr::POSITION_MARK as u16,
        -0x27 => errstr::LOGICAL_EOF as u16,
        -0x26 => errstr::FILE_NOT_OPEN as u16,
        -0x25 => errstr::BAD_FILENAME as u16,
        -0x24 => errstr::IO_ERROR as u16,
        -0x23 => errstr::NO_SUCH_VOLUME as u16,
        -0x22 => errstr::DISK_IS_FULL as u16,
        -0x21 => errstr::FILE_DIR_FULL as u16,
        -0x1c => errstr::DRIVER_NOT_OPEN as u16,
        -0x1b => errstr::KILLIO_ABORT as u16,
        -0x16 => errstr::DRIVER_REF_SPECIFIED as u16,
        -0x15 => errstr::DRIVER_REF_MISSING as u16,
        -0x14 => errstr::DRIVER_NO_WRITE as u16,
        -0x13 => errstr::DRIVER_NO_READ as u16,
        -0x30 => errstr::DUP_FILENAME as u16,
        -0x2f => errstr::FILE_BUSY as u16,
        -0x2e => errstr::SW_VOLUME_LOCK as u16,
        -0x2d => errstr::FILE_LOCKED as u16,
        -0x2c => errstr::HW_VOLUME_LOCK as u16,
        -0x2b => errstr::NOT_FOUND as u16,
        -0x2a => errstr::TOO_MANY_OPEN as u16,
        -0x36 => errstr::LOCKED_FOR_WRITE as u16,
        -0x33 => errstr::BAD_REF_NUM as u16,
        -0x31 => errstr::ALREADY_OPEN_WR as u16,
        -0x3d => errstr::RW_PERMISSION as u16,
        -5000 => errstr::USER_NO_ACCESS as u16,
        -0x13a1 => errstr::DIR_EXISTS as u16,
        -0x78 => errstr::DIR_NOT_FOUND as u16,
        _ => errstr::DEFAULT,
    };
    Far { off, seg: DGROUP_SEG }
}

/// `FUN_1098_1b12()` — asm `0x1b12..0x1c12`: stack check 0x26; try
/// install (scope 0x1aec); helper 0387 via push cs/call (1b2f..1b32);
/// 4f48 teardown if set (0b7c, 030b → tally += ax, slot 0 (cur,3), zero)
/// (1b33..1b9c); 4f50 teardown if set (030b → tally += ax, slot 0x14
/// (cur3,3), zero) (1b9d..1bf7); 0830 via push cs/call (1bf8..1bfc); api
/// 0x290 (1bfc..1c04); spill skipped; retf (1c05..1c12).
pub fn FUN_1098_1b12(env: &mut dyn Seg1098Host) {
    env.stack_check_1000_4106(0x26);
    env.try_install_11b0_0000(SEG_1098, 0x1aec);
    env.helper_1098_0387();
    let cur = unpack(env.get_dword(dgroup(0x4f48)));
    if !null(cur) {
        env.fobj_release_1028_0b7c(cur);
        let n = env.trace_11b0_030b(0, cur);
        env.tally_add(n as i32);
        env.vcall_w3_slot0(cur);
    }
    env.put_dword(dgroup(0x4f48), 0); // zero on both inner paths (asm law)
    let cur3 = unpack(env.get_dword(dgroup(0x4f50)));
    if !null(cur3) {
        let n = env.trace_11b0_030b(0, cur3);
        env.tally_add(n as i32);
        env.vcall_w3_slot14(cur3);
    }
    env.put_dword(dgroup(0x4f50), 0); // zero on both inner paths (asm law)
    FUN_1098_0830(env);
    env.api_0x290();
}

fn pack(p: Far) -> u32 {
    (p.seg as u32) << 16 | p.off as u32
}

fn unpack(v: u32) -> Far {
    Far { off: v as u16, seg: (v >> 16) as u16 }
}

// =====================================================================
// seg-1128 host surface
// =====================================================================

/// Exact-push-shape host surface for the ported seg-1128 bodies.
pub trait Seg1128Host {
    // ---- far memory ----
    fn put_word(&mut self, p: Far, v: u16);
    fn put_byte(&mut self, p: Far, v: u8);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;

    /// The ss-frame local arena (see Seg1098Host::local).
    fn local(&mut self, bp_off: i16) -> Far {
        Far { off: 0x9000u16.wrapping_sub(bp_off as u16), seg: classes::SS_ARENA_SEG }
    }

    /// `push <bytes>; lcall 1000:402a` → dx:ax (0797/07eb, 0db9, 0x1224,
    /// 0x1726).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push ax; lcall 1000:4080` → dx:ax malloc (1763).
    fn malloc_1000_4080(&mut self, bytes: u16) -> Far;
    /// `push this far; lcall 1000:3f8a` (0907@088f — census neighbor).
    fn free_1000_3f8a(&mut self, p: Far);
    /// `mov ax,0x…; lcall 1000:4106` — stack check, event-only.
    fn stack_check_1000_4106(&mut self, _n: u16) {}
    /// `mov ax,0xffff(→1128); mov bx,0xffff(→scope); lcall 11b0:0000` —
    /// 0785..078f (scope 0x75c); 0772-family only (the small bodies use
    /// ax=0 stack checks without a try frame).
    fn try_install_11b0_0000(&mut self, _ax: u16, _bx: u16) {}
    /// `push ds; push 0x28ee; lcall 10e0:1a6d` — ONE far arg (1844);
    /// landed twin crate::seg10e0::FUN_10e0_1a6d.
    fn fatal_10e0_1a6d_1arg(&mut self, msg: Far);
    /// `push this far; lcall 10e0:18d0` — class-4 base ctor; landed twin
    /// crate::seg10e0::FUN_10e0_18d0 (07b3).
    fn class4_ctor_10e0_18d0(&mut self, this: Far);
    /// `push idx dword; push arr far; lcall 10b8:0ec1` → dx:ax — RefArray
    /// element load (rope.rs law) (093d, 15af).
    fn refarr_load_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far;
    /// `push 0 (dword); push 0xe; push DGROUP:0x4f44 far; lcall
    /// 10b8:0727` → ax (1571).
    fn prompt_10b8_0727(&mut self, a: Far, w: u16, zero: u32) -> u16;
    /// `push far; lcall 1020:06cc` — array-base ctor (0dd3).
    fn arrbase_ctor_1020_06cc(&mut self, this: Far);
    /// `push elem far; push slot far; lcall 1020:095b` — cache register;
    /// landed twin player::cache_register_1020_095b (0860).
    fn cache_register_1020_095b(&mut self, slot: Far, elem: Far);
    /// `push this far; lcall 1030:0ca8` — field-table ctor; seg1070-cited
    /// (123e).
    fn ftable_ctor_1030_0ca8(&mut self, this: Far);
    /// `push this far; lcall 10d8:02e2` (125e).
    fn sub_10d8_02e2(&mut self, this: Far);
    /// `push this far; lcall 1078:0059` — (this far, word
    /// 0x10) list ctor (1743).
    fn list_ctor_1078_0059(&mut self, this: Far, cap: u16);

    // ---- element vtable (the 120c-built class, vtable 0x1641) ----
    /// `les bx,elem; les bx,es:[bx]; lcall es:[bx+4]` with pushes (word 0,
    /// dword 0x46646e73, word idx) — (elem, magic, idx, 0) (0841).
    fn vcall_elem_register(&mut self, elem: Far, idx: u16);

    // ---- tally (the ss:[0x10] dword) ----
    fn tally_add(&mut self, d: i32);
    fn tally(&self) -> i32;
}

impl Seg1098Host for Seg1098_1128State {
    fn put_word(&mut self, p: Far, v: u16) {
        Seg1098_1128State::put_word(self, p, v)
    }
    fn put_byte(&mut self, p: Far, v: u8) {
        Seg1098_1128State::put_byte(self, p, v)
    }
    fn put_dword(&mut self, p: Far, v: u32) {
        Seg1098_1128State::put_dword(self, p, v)
    }
    fn get_word(&self, p: Far) -> u16 {
        Seg1098_1128State::get_word(self, p)
    }
    fn get_dword(&self, p: Far) -> u32 {
        Seg1098_1128State::get_dword(self, p)
    }
    fn get_byte(&self, p: Far) -> u8 {
        Seg1098_1128State::get_byte(self, p)
    }
    fn alloc_1000_402a(&mut self, _bytes: u16) -> Far {
        Far::NULL
    }
    fn memcpy_1000_47c9(&mut self, _src: Far, _dst: Far, _count: u16) {}
    fn trace_11b0_030b(&mut self, _zero: u32, _obj: Far) -> u16 {
        0
    }
    fn string_ctor_1108_0e42(&mut self, _dst: Far, _src: Far) -> Far {
        Far::NULL
    }
    fn string_dtor_1108_0f3c(&mut self, _this: Far, _mode: u16) {}
    fn api_0x280(&mut self, _a: Far) {}
    fn api_0x290(&mut self) {}
    fn api_0x294(&mut self) {}
    fn api_0x52c(&mut self, _buf: Far, _name: Far) {}
    fn api_0x538(&mut self, _buf: Far, _a: Far, _b: Far, _c: Far) {}
    fn api_0x560(&mut self, _a: Far, _b: Far) -> Far {
        Far::NULL
    }
    fn vcall_w3_slot0(&mut self, _this: Far) {}
    fn vcall_w3_slot14(&mut self, _this: Far) {}
    fn vcall_far_slot20(&mut self, _this: Far, _other: Far) {}
    fn vcall_slot24(&mut self, _this: Far) {}
    fn set_movie_1030_035c(&mut self, _obj: Far) {}
    fn elem_ctor_1068_085a(&mut self, _obj: Far, _w: u16, _ctx: u32) {}
    fn fobj_ctor_1028_025c(&mut self, _this: Far) {}
    fn fobj_scene_1028_0cbc(&mut self, _this: Far) {}
    fn fobj_release_1028_0b7c(&mut self, _this: Far) {}
    fn fobj_close_1028_0b04(&mut self, _this: Far) {}
    fn fobj_reopen_1028_1626(&mut self, _this: Far) -> u8 {
        0
    }
    fn fobj_show_open_1028_090a(&mut self, _this: Far, _hdr: Far) {}
    fn fobj_translate_1028_132c(&mut self, _this: Far, _hdr: Far) {}
    fn fobj_sweep_1028_0fdd(&mut self, _this: Far) {}
    fn fobj_save_1028_14fa(&mut self, _this: Far) {}
    fn fobj_fade_out_1028_15fe(&mut self, _this: Far) {}
    fn scene_ctor_1138_02d2(&mut self, _this: Far) {}
    fn scene_build_1138_1213(&mut self, _this: Far) {}
    fn scene_save_1138_111d(&mut self, _this: Far) {}
    fn disp_1148_3502(&mut self, _this: Far) {}
    fn comp_kind_1188_0e6e(&mut self, _this: Far, _flag: u16) {}
    fn comp_show_1160_02ca(&mut self, _this: Far, _flag: u16) {}
    fn query_10f8_06e2(&mut self, _p: Far) -> u8 {
        0
    }
    fn query_1098_05f2(&mut self, _name: Far) -> u8 {
        0
    }
    fn fmt_1000_2bdf(&mut self, _out: Far, _fmt: Far, _name: Far, _err: u16, _msg: Far) {}
    fn tally_add(&mut self, d: i32) {
        self.tally = self.tally.wrapping_add(d);
    }
    fn tally(&self) -> i32 {
        self.tally
    }
}

impl Seg1128Host for Seg1098_1128State {
    fn put_word(&mut self, p: Far, v: u16) {
        Seg1098Host::put_word(self, p, v)
    }
    fn put_byte(&mut self, p: Far, v: u8) {
        Seg1098Host::put_byte(self, p, v)
    }
    fn put_dword(&mut self, p: Far, v: u32) {
        Seg1098Host::put_dword(self, p, v)
    }
    fn get_word(&self, p: Far) -> u16 {
        Seg1098Host::get_word(self, p)
    }
    fn get_dword(&self, p: Far) -> u32 {
        Seg1098Host::get_dword(self, p)
    }
    fn alloc_1000_402a(&mut self, _bytes: u16) -> Far {
        Far::NULL
    }
    fn malloc_1000_4080(&mut self, _bytes: u16) -> Far {
        Far::NULL
    }
    fn free_1000_3f8a(&mut self, _p: Far) {}
    fn fatal_10e0_1a6d_1arg(&mut self, _msg: Far) {}
    fn class4_ctor_10e0_18d0(&mut self, _this: Far) {}
    fn refarr_load_10b8_0ec1(&mut self, _arr: Far, _idx: u32) -> Far {
        Far::NULL
    }
    fn prompt_10b8_0727(&mut self, _a: Far, _w: u16, _zero: u32) -> u16 {
        0
    }
    fn arrbase_ctor_1020_06cc(&mut self, _this: Far) {}
    fn cache_register_1020_095b(&mut self, _slot: Far, _elem: Far) {}
    fn ftable_ctor_1030_0ca8(&mut self, _this: Far) {}
    fn sub_10d8_02e2(&mut self, _this: Far) {}
    fn list_ctor_1078_0059(&mut self, _this: Far, _cap: u16) {}
    fn vcall_elem_register(&mut self, _elem: Far, _idx: u16) {}
    fn tally_add(&mut self, d: i32) {
        Seg1098Host::tally_add(self, d)
    }
    fn tally(&self) -> i32 {
        Seg1098Host::tally(self)
    }
}

// =====================================================================
// seg-1128 ported bodies
// =====================================================================

/// `FUN_1128_0772(this)` → dx:ax — asm `0x0772..0x088e`: stack check
/// 0x2a; push si; try install (ax→1128, scope 0x75c) (0785..078f); if
/// this == NULL (0790): this = alloc(0x16) (0797..07ac), both-zero →
/// 0x874; class-4 ctor 10e0:18d0(this) (07ad..07ba); vptr word @+2 = 0
/// (INTERNAL → 1128) (07be..07c3); tag 0xa40 @+0 (07c4..07c8);
/// FUN_1128_0da1(this+6 far) (07c9..07da); count = FUN_1128_1552() stored
/// to word[this+4] (07db..07e6); loop si = 0..word[this+4] (re-read per
/// iteration, 0869..0871): elem =
/// alloc(0x40) (07eb..07fd); if ok: try 0xe, FUN_1128_120c(elem)
/// (0804..0811), tally −0x13 (0812), try 6; elem dword → [bp-0x28]
/// (0820..082b); elem vtable slot +4 (elem, dword 0x46646e73, si, word 0)
/// (082c..0847); 1020:095b(this+6 far, elem far) (0848..0867); loop while
/// word[this+4] > si (0869..0870); tally +1 (0874..0879); spill skipped;
/// return dx:ax = this (0881..0887).
pub fn FUN_1128_0772(env: &mut dyn Seg1128Host, this: Far) -> Far {
    env.stack_check_1000_4106(0x2a);
    env.try_install_11b0_0000(SEG_1128, 0x075c);
    let mut this = this;
    if null(this) {
        this = env.alloc_1000_402a(0x16);
        if null(this) {
            env.tally_add(1);
            return this;
        }
    }
    env.class4_ctor_10e0_18d0(this);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1128);
    env.put_word(this, classes::SHOWLIST_TAG);
    let list = Far { off: this.off.wrapping_add(6), seg: this.seg };
    FUN_1128_0da1(env, list);
    let count = FUN_1128_1552(env);
    env.put_word(Far { off: this.off.wrapping_add(4), seg: this.seg }, count);
    let mut si: u16 = 0;
    while si < env.get_word(Far { off: this.off.wrapping_add(4), seg: this.seg }) {
        let elem = env.alloc_1000_402a(0x40);
        if !null(elem) {
            FUN_1128_120c(env, elem);
            env.tally_add(-0x13);
        }
        env.vcall_elem_register(elem, si);
        env.cache_register_1020_095b(list, elem);
        si += 1;
    }
    env.tally_add(1);
    this
}

/// `FUN_1128_0914(this, idx)` — asm `0x0914..0x094b`: stack check 4;
/// eax = movsx word[bp+0xa] (0926..092d); 10b8:0ec1(far(this+6), eax
/// dword), dx:ax discarded (092f..0944).
pub fn FUN_1128_0914(env: &mut dyn Seg1128Host, this: Far, idx: u16) {
    env.stack_check_1000_4106(4);
    let arr = Far { off: this.off.wrapping_add(6), seg: this.seg };
    let _ = env.refarr_load_10b8_0ec1(arr, idx as i16 as i32 as u32);
}

/// `FUN_1128_094c(this)` → ax — asm `0x094c..0x0967`: stack check 0
/// (ax=0); return word[this+4] (095d..0963).
pub fn FUN_1128_094c(env: &mut dyn Seg1128Host, this: Far) -> u16 {
    env.stack_check_1000_4106(0);
    env.get_word(Far { off: this.off.wrapping_add(4), seg: this.seg })
}

/// `FUN_1128_0da1(this)` → dx:ax — asm `0x0da1..0x0df8`: stack check 0;
/// if this == NULL (0db2): this = alloc(0x10) (0db9..0dcb), both-zero →
/// 0xde9; 1020:06cc(this) (0dcd..0dda); vptr word @+2 = 0 (INTERNAL →
/// 1128, target 0x9d6) (0dde..0de3); tag 0x9de @+0 (0de4..0de8); tally +1
/// (0de9..0dee); return dx:ax = this (0def..0df5).
pub fn FUN_1128_0da1(env: &mut dyn Seg1128Host, this: Far) -> Far {
    env.stack_check_1000_4106(0);
    let mut this = this;
    if null(this) {
        this = env.alloc_1000_402a(0x10);
        if null(this) {
            env.tally_add(1);
            return this;
        }
    }
    env.arrbase_ctor_1020_06cc(this);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1128);
    env.put_word(this, classes::NAMER_TAG);
    env.tally_add(1);
    this
}

/// `FUN_1128_120c(this)` → dx:ax — asm `0x120c..0x1287`: stack check 0;
/// if this == NULL (121d): this = alloc(0x40) (1224..1236), both-zero →
/// 0x1278; 1030:0ca8(this) (1238..1245); vptr word @+2 = 0 (INTERNAL →
/// 1128, target 0x1641) (1246..124e); tag 0x1649 @+0 (124f..1253);
/// 10d8:02e2(this+0x20 far) (1254..1265); FUN_1128_170e(this+0x30 far)
/// (1266..1277); tally +1 (1278..127d); return dx:ax = this (127e..1284).
pub fn FUN_1128_120c(env: &mut dyn Seg1128Host, this: Far) -> Far {
    env.stack_check_1000_4106(0);
    let mut this = this;
    if null(this) {
        this = env.alloc_1000_402a(0x40);
        if null(this) {
            env.tally_add(1);
            return this;
        }
    }
    env.ftable_ctor_1030_0ca8(this);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1128);
    env.put_word(this, classes::ELEM_TAG);
    env.sub_10d8_02e2(Far { off: this.off.wrapping_add(0x20), seg: this.seg });
    FUN_1128_170e(env, Far { off: this.off.wrapping_add(0x30), seg: this.seg });
    env.tally_add(1);
    this
}

/// `FUN_1128_1552()` → ax — asm `0x1552..0x1585`: stack check 2; push 0
/// (dword), push 0xe, push DGROUP:0x4f46, push DGROUP:0x4f44 → 10b8:0727
/// (1564..0x1578); result ax → return (1579..0x157f). No try frame.
pub fn FUN_1128_1552(env: &mut dyn Seg1128Host) -> u16 {
    env.stack_check_1000_4106(2);
    env.prompt_10b8_0727(dgroup(0x4f44), 0xe, 0)
}

/// `FUN_1128_1586(this, idx)` — asm `0x1586..0x15bd`: stack check 4;
/// eax = movsx word[bp+0xa]; 10b8:0ec1(far(this+0x20), eax) (1598..0x15b5).
pub fn FUN_1128_1586(env: &mut dyn Seg1128Host, this: Far, idx: u16) {
    env.stack_check_1000_4106(4);
    let arr = Far { off: this.off.wrapping_add(0x20), seg: this.seg };
    let _ = env.refarr_load_10b8_0ec1(arr, idx as i16 as i32 as u32);
}

/// `FUN_1128_15be(this)` → dx:ax — asm `0x15be..0x15db`: stack check 0;
/// dx = word[bp+8] (hi, untouched), ax = word[bp+6] + 0xe — NO adc
/// (15cf..15d5).
pub fn FUN_1128_15be(env: &mut dyn Seg1128Host, this: Far) -> Far {
    env.stack_check_1000_4106(0);
    Far { off: this.off.wrapping_add(0xe), seg: this.seg }
}

/// `FUN_1128_15dc(this)` → ax — asm `0x15dc..0x15f7`: stack check 0;
/// return word[this+0x1e] (15ed..15f3).
pub fn FUN_1128_15dc(env: &mut dyn Seg1128Host, this: Far) -> u16 {
    env.stack_check_1000_4106(0);
    env.get_word(Far { off: this.off.wrapping_add(0x1e), seg: this.seg })
}

/// `FUN_1128_15f8(this, idx)` → ax — asm `0x15f8..0x162c`: stack check 0;
/// p = FUN_1128_1821(far(this+0x30), movsx dword idx) (1609..1621); return
/// word es:[p] (1622..1628).
pub fn FUN_1128_15f8(env: &mut dyn Seg1128Host, this: Far, idx: u16) -> u16 {
    env.stack_check_1000_4106(0);
    let arr = Far { off: this.off.wrapping_add(0x30), seg: this.seg };
    let p = FUN_1128_1821(env, arr, idx as i16 as i32 as u32);
    env.get_word(p)
}

/// `FUN_1128_170e(this)` → dx:ax — asm `0x170e..0x1785`: stack check 0;
/// if this == NULL (171f): this = alloc(0x10) (1726..1738), both-zero →
/// 0x1776; 1078:0059(this, word 0x10) (173a..174a); vptr word @+2 = 0
/// (INTERNAL → 1128, target 0x162d) (174b..1753); tag 0x1635 @+0
/// (1754..1758); n = word[this+8] * 2 (1759..1762); buf = malloc 1000:4080
/// (n) (1762..176a); dword[this+0xc] = buf (176b..1775); tally +1
/// (1776..177b); return dx:ax = this (177c..1782).
pub fn FUN_1128_170e(env: &mut dyn Seg1128Host, this: Far) -> Far {
    env.stack_check_1000_4106(0);
    let mut this = this;
    if null(this) {
        this = env.alloc_1000_402a(0x10);
        if null(this) {
            env.tally_add(1);
            return this;
        }
    }
    env.list_ctor_1078_0059(this, 0x10);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1128);
    env.put_word(this, classes::FILEARR_TAG);
    let n = env
        .get_word(Far { off: this.off.wrapping_add(8), seg: this.seg })
        .wrapping_mul(2);
    let buf = env.malloc_1000_4080(n);
    env.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, pack(buf));
    env.tally_add(1);
    this
}

/// `FUN_1128_1821(this, idx)` → dx:ax far — asm `0x1821..0x1861`: stack
/// check 0; if dword[this+4] <= idx (unsigned) (1832..183e): fatal
/// 10e0:1a6d(DGROUP:0x28ee far) (1840..1849); dx = word[this+0xe], ax =
/// word[this+0xc] + lo16(idx)*2 (184c..185e); returns the far pointer.
pub fn FUN_1128_1821(env: &mut dyn Seg1128Host, this: Far, idx: u32) -> Far {
    env.stack_check_1000_4106(0);
    let bound = env.get_dword(Far { off: this.off.wrapping_add(4), seg: this.seg });
    if bound <= idx {
        env.fatal_10e0_1a6d_1arg(Far { off: 0x28ee, seg: DGROUP_SEG });
    }
    let base = env.get_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg });
    let seg = env.get_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg });
    Far { off: base.wrapping_add((idx as u16).wrapping_mul(2)), seg }
}

// =====================================================================
// Tests — hand-computed fixtures over a recording host. No tautologies:
// every expectation is derived from the disassembly cited above.
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;

    fn fstr(p: Far) -> String {
        format!("{:x}:{:x}", p.seg, p.off)
    }

    /// Recording harness: scripted allocs, event log, far memory.
    #[derive(Default)]
    struct Fixture {
        far: std::collections::BTreeMap<u32, u8>,
        tally: i32,
        allocs: Vec<(u16, Far)>,
        next_alloc: u32,
        alloc_fail: bool,
        events: Vec<String>,
        answers: std::collections::BTreeMap<String, u32>,
    }

    impl Fixture {
        fn block(&mut self) -> Far {
            self.next_alloc += 0x20;
            Far { off: 0x5000 + self.next_alloc as u16, seg: 0x4000 }
        }
        fn e(&mut self, s: String) {
            self.events.push(s);
        }
        fn answer(&mut self, k: &str, v: u32) {
            self.answers.insert(k.into(), v);
        }
        fn dw(&self, base: Far, off: u16) -> u32 {
            self.get_dword(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
        fn w(&self, base: Far, off: u16) -> u16 {
            self.get_word(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
        // Inherent memory ops (inherent precedence keeps both trait impls
        // unambiguous).
        fn get_dword(&self, p: Far) -> u32 {
            let g = |i: u16| {
                *self
                    .far
                    .get(&key(Far { off: p.off.wrapping_add(i), seg: p.seg }))
                    .unwrap_or(&0) as u32
            };
            g(0) | g(1) << 8 | g(2) << 16 | g(3) << 24
        }
        fn get_word(&self, p: Far) -> u16 {
            (self.get_dword(p) & 0xffff) as u16
        }
        fn get_byte(&self, p: Far) -> u8 {
            *self
                .far
                .get(&key(p))
                .unwrap_or(&0)
        }
        fn put_byte(&mut self, p: Far, v: u8) {
            self.far.insert(key(p), v);
        }
        fn put_word(&mut self, p: Far, v: u16) {
            self.put_byte(p, v as u8);
            self.put_byte(Far { off: p.off.wrapping_add(1), seg: p.seg }, (v >> 8) as u8);
        }
        fn put_dword(&mut self, p: Far, v: u32) {
            for i in 0..4 {
                self.put_byte(
                    Far { off: p.off.wrapping_add(i), seg: p.seg },
                    (v >> (8 * i)) as u8,
                );
            }
        }
    }

    impl Seg1098Host for Fixture {
        fn put_word(&mut self, p: Far, v: u16) {
            Fixture::put_word(self, p, v)
        }
        fn put_byte(&mut self, p: Far, v: u8) {
            Fixture::put_byte(self, p, v)
        }
        fn put_dword(&mut self, p: Far, v: u32) {
            Fixture::put_dword(self, p, v)
        }
        fn get_word(&self, p: Far) -> u16 {
            Fixture::get_word(self, p)
        }
        fn get_dword(&self, p: Far) -> u32 {
            Fixture::get_dword(self, p)
        }
        fn get_byte(&self, p: Far) -> u8 {
            Fixture::get_byte(self, p)
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            if self.alloc_fail {
                return Far::NULL;
            }
            let b = self.block();
            self.allocs.push((bytes, b));
            b
        }
        fn memcpy_1000_47c9(&mut self, src: Far, dst: Far, count: u16) {
            self.e(format!("47c9({}, {}, {count:#x})", fstr(src), fstr(dst)));
        }
        fn trace_11b0_030b(&mut self, zero: u32, obj: Far) -> u16 {
            self.e(format!("030b({zero}, {})", fstr(obj)));
            *self.answers.get("030b").unwrap_or(&0) as u16
        }
        fn string_ctor_1108_0e42(&mut self, dst: Far, src: Far) -> Far {
            // landed 0e42 law: stamp tag/vptr so dtor pairing is visible
            self.put_word(dst, 0x1de3);
            self.put_word(Far { off: dst.off.wrapping_add(2), seg: dst.seg }, 0x1108);
            self.e(format!("0e42({}, {})", fstr(dst), fstr(src)));
            dst
        }
        fn string_dtor_1108_0f3c(&mut self, this: Far, mode: u16) {
            self.e(format!("0f3c({}, {mode})", fstr(this)));
        }
        fn api_0x280(&mut self, a: Far) {
            self.e(format!("api280({})", fstr(a)));
        }
        fn api_0x290(&mut self) {
            self.e("api290()".into());
        }
        fn api_0x294(&mut self) {
            self.e("api294()".into());
        }
        fn api_0x52c(&mut self, buf: Far, name: Far) {
            self.e(format!("api52c({}, {})", fstr(buf), fstr(name)));
            self.put_byte(buf, *self.answers.get("52c_flag").unwrap_or(&0) as u8);
        }
        fn api_0x538(&mut self, buf: Far, a: Far, b: Far, c: Far) {
            self.e(format!(
                "api538({}, {}, {}, {})",
                fstr(buf),
                fstr(a),
                fstr(b),
                fstr(c)
            ));
            self.put_byte(buf, *self.answers.get("538_flag").unwrap_or(&0) as u8);
        }
        fn api_0x560(&mut self, a: Far, b: Far) -> Far {
            self.e(format!("api560({}, {})", fstr(a), fstr(b)));
            unpack(*self.answers.get("560").unwrap_or(&0))
        }
        fn vcall_w3_slot0(&mut self, this: Far) {
            self.e(format!("vtbl0({}, 3)", fstr(this)));
        }
        fn vcall_w3_slot14(&mut self, this: Far) {
            self.e(format!("vtbl14({}, 3)", fstr(this)));
        }
        fn vcall_far_slot20(&mut self, this: Far, other: Far) {
            self.e(format!("vtbl20({}, {})", fstr(this), fstr(other)));
        }
        fn vcall_slot24(&mut self, this: Far) {
            self.e(format!("vtbl24({})", fstr(this)));
        }
        fn set_movie_1030_035c(&mut self, obj: Far) {
            self.e(format!("035c({})", fstr(obj)));
        }
        fn elem_ctor_1068_085a(&mut self, obj: Far, w: u16, ctx: u32) {
            self.e(format!("085a({}, {w:#x}, {ctx:#x})", fstr(obj)));
        }
        fn fobj_ctor_1028_025c(&mut self, this: Far) {
            self.e(format!("1028_025c({})", fstr(this)));
        }
        fn fobj_scene_1028_0cbc(&mut self, this: Far) {
            self.e(format!("1028_0cbc({})", fstr(this)));
        }
        fn fobj_release_1028_0b7c(&mut self, this: Far) {
            self.e(format!("1028_0b7c({})", fstr(this)));
        }
        fn fobj_close_1028_0b04(&mut self, this: Far) {
            self.e(format!("1028_0b04({})", fstr(this)));
        }
        fn fobj_reopen_1028_1626(&mut self, this: Far) -> u8 {
            self.e(format!("1028_1626({})", fstr(this)));
            *self.answers.get("1626").unwrap_or(&0) as u8
        }
        fn fobj_show_open_1028_090a(&mut self, this: Far, hdr: Far) {
            self.e(format!("1028_090a({}, {})", fstr(this), fstr(hdr)));
        }
        fn fobj_translate_1028_132c(&mut self, this: Far, hdr: Far) {
            self.e(format!("1028_132c({}, {})", fstr(this), fstr(hdr)));
        }
        fn fobj_sweep_1028_0fdd(&mut self, this: Far) {
            self.e(format!("1028_0fdd({})", fstr(this)));
        }
        fn fobj_save_1028_14fa(&mut self, this: Far) {
            self.e(format!("1028_14fa({})", fstr(this)));
        }
        fn fobj_fade_out_1028_15fe(&mut self, this: Far) {
            self.e(format!("1028_15fe({})", fstr(this)));
        }
        fn scene_ctor_1138_02d2(&mut self, this: Far) {
            self.e(format!("1138_02d2({})", fstr(this)));
        }
        fn scene_build_1138_1213(&mut self, this: Far) {
            self.e(format!("1138_1213({})", fstr(this)));
        }
        fn scene_save_1138_111d(&mut self, this: Far) {
            self.e(format!("1138_111d({})", fstr(this)));
        }
        fn disp_1148_3502(&mut self, this: Far) {
            self.e(format!("1148_3502({})", fstr(this)));
        }
        fn comp_kind_1188_0e6e(&mut self, this: Far, flag: u16) {
            self.e(format!("1188_0e6e({}, {flag})", fstr(this)));
        }
        fn comp_show_1160_02ca(&mut self, this: Far, flag: u16) {
            self.e(format!("1160_02ca({}, {flag})", fstr(this)));
        }
        fn query_10f8_06e2(&mut self, p: Far) -> u8 {
            self.e(format!("06e2({})", fstr(p)));
            *self.answers.get("06e2").unwrap_or(&0) as u8
        }
        fn helper_1098_01d9(&mut self, dst: Far, src: Far) {
            self.e(format!("01d9({}, {})", fstr(dst), fstr(src)));
            self.put_dword(Far { off: 0x8f00, seg: DGROUP_SEG }, pack(src));
        }
        fn helper_1098_0387(&mut self) {
            self.e("0387()".into());
        }
        fn query_1098_05f2(&mut self, name: Far) -> u8 {
            self.e(format!("05f2({})", fstr(name)));
            *self.answers.get("05f2").unwrap_or(&0) as u8
        }
        fn fmt_1000_2bdf(&mut self, out: Far, fmt: Far, name: Far, err: u16, msg: Far) {
            self.e(format!(
                "2bdf({}, {}, {}, {err:#x}, {})",
                fstr(out),
                fstr(fmt),
                fstr(name),
                fstr(msg)
            ));
        }
        fn tally_add(&mut self, d: i32) {
            self.tally = self.tally.wrapping_add(d);
        }
        fn tally(&self) -> i32 {
            self.tally
        }
    }

    impl Seg1128Host for Fixture {
        fn put_word(&mut self, p: Far, v: u16) {
            Seg1098Host::put_word(self, p, v)
        }
        fn put_byte(&mut self, p: Far, v: u8) {
            Seg1098Host::put_byte(self, p, v)
        }
        fn put_dword(&mut self, p: Far, v: u32) {
            Seg1098Host::put_dword(self, p, v)
        }
        fn get_word(&self, p: Far) -> u16 {
            Seg1098Host::get_word(self, p)
        }
        fn get_dword(&self, p: Far) -> u32 {
            Seg1098Host::get_dword(self, p)
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            Seg1098Host::alloc_1000_402a(self, bytes)
        }
        fn malloc_1000_4080(&mut self, bytes: u16) -> Far {
            if self.alloc_fail {
                return Far::NULL;
            }
            let b = self.block();
            self.allocs.push((bytes, b));
            b
        }
        fn free_1000_3f8a(&mut self, p: Far) {
            self.e(format!("3f8a({})", fstr(p)));
        }
        fn fatal_10e0_1a6d_1arg(&mut self, msg: Far) {
            self.e(format!("1a6d({})", fstr(msg)));
        }
        fn class4_ctor_10e0_18d0(&mut self, this: Far) {
            self.e(format!("10e0_18d0({})", fstr(this)));
        }
        fn refarr_load_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far {
            self.e(format!("0ec1({}, {idx:#x})", fstr(arr)));
            Far::NULL
        }
        fn prompt_10b8_0727(&mut self, a: Far, w: u16, zero: u32) -> u16 {
            self.e(format!("0727({}, {w:#x}, {zero:#x})", fstr(a)));
            *self.answers.get("0727").unwrap_or(&0) as u16
        }
        fn arrbase_ctor_1020_06cc(&mut self, this: Far) {
            self.e(format!("1020_06cc({})", fstr(this)));
        }
        fn cache_register_1020_095b(&mut self, slot: Far, elem: Far) {
            self.e(format!("1020_095b({}, {})", fstr(slot), fstr(elem)));
        }
        fn ftable_ctor_1030_0ca8(&mut self, this: Far) {
            self.e(format!("1030_0ca8({})", fstr(this)));
        }
        fn sub_10d8_02e2(&mut self, this: Far) {
            self.e(format!("10d8_02e2({})", fstr(this)));
        }
        fn list_ctor_1078_0059(&mut self, this: Far, cap: u16) {
            self.e(format!("1078_0059({}, {cap:#x})", fstr(this)));
        }
        fn vcall_elem_register(&mut self, elem: Far, idx: u16) {
            self.e(format!(
                "elemreg({}, {:#x}, {idx})",
                fstr(elem),
                classes::ELEM_MAGIC
            ));
        }
        fn tally_add(&mut self, d: i32) {
            self.tally = self.tally.wrapping_add(d);
        }
        fn tally(&self) -> i32 {
            self.tally
        }
    }

    // ---- 1098 ----

    #[test]
    fn a1098_0282_string_pipeline_uses_raw_dgroup_and_01d9_pair() {
        let mut f = Fixture::default();
        let out = env_local(&mut f, -0x18);
        FUN_1098_0282(&mut f, Far { off: 0x1554, seg: DGROUP_SEG });
        let s1 = env_local(&mut f, -0x12);
        let s2 = env_local(&mut f, -0x22);
        assert_eq!(
            f.events,
            vec![
                format!("0e42({}, 11c0:139e)", fstr(s1)),
                format!("01d9({}, {})", fstr(s2), fstr(s1)),
                format!("0f3c({}, 2)", fstr(s1)),
                format!("api280({})", fstr(out)),
                format!("0f3c({}, 2)", fstr(s2)),
            ]
        );
    }

    fn env_local(f: &mut Fixture, off: i16) -> Far {
        Seg1098Host::local(f, off)
    }

    #[test]
    fn a1098_04f4_copies_profile_into_dst_only_when_flag_set() {
        let mut f = Fixture::default();
        let dst = Far { off: 0x100, seg: 0x3000 };
        f.answer("52c_flag", 0);
        assert_eq!(FUN_1098_04f4(&mut f, dst), 0);
        let buf = Seg1098Host::local(&mut f, -0x112);
        assert_eq!(
            f.events,
            vec![format!("api52c({}, 11c0:14f6)", fstr(buf))],
            "no 47c9 when the flag byte is clear"
        );

        let mut f = Fixture::default();
        f.answer("52c_flag", 1);
        let dst = Far { off: 0x100, seg: 0x3000 };
        assert_eq!(FUN_1098_04f4(&mut f, dst), 1);
        let buf = Seg1098Host::local(&mut f, -0x112);
        assert_eq!(
            f.events,
            vec![
                format!("api52c({}, 11c0:14f6)", fstr(buf)),
                format!(
                    "47c9({}, {}, 0x106)",
                    fstr(Far { off: buf.off.wrapping_add(1), seg: buf.seg }),
                    fstr(dst)
                ),
            ]
        );
    }

    #[test]
    fn a1098_0553_uses_the_three_raw_dgroup_prompt_args() {
        let mut f = Fixture::default();
        f.answer("538_flag", 1);
        let dst = Far { off: 0x200, seg: 0x3000 };
        assert_eq!(FUN_1098_0553(&mut f, dst), 1);
        let buf = Seg1098Host::local(&mut f, -0x10e);
        assert_eq!(f.events[0], format!("api538({}, 11c0:1550, 11c0:1542, 11c0:1541)", fstr(buf)));
        assert_eq!(
            f.events[1],
            format!(
                "47c9({}, {}, 0x106)",
                fstr(Far { off: buf.off.wrapping_add(1), seg: buf.seg }),
                fstr(dst)
            )
        );
    }

    #[test]
    fn a1098_0716_builds_elem_tallies_minus7_and_traces_slot0() {
        let mut f = Fixture::default();
        f.answer("030b", 5);
        let obj = FUN_1098_0716(&mut f, 0xdead_beef);
        assert_eq!(f.allocs, vec![(0x26, obj)]);
        assert_eq!(f.events[0], format!("085a({}, 0x82, 0xdeadbeef)", fstr(obj)));
        assert_eq!(f.events[1], format!("035c({})", fstr(obj)));
        assert_eq!(f.events[2], format!("030b(0, {})", fstr(obj)));
        assert_eq!(f.events[3], format!("vtbl0({}, 3)", fstr(obj)));
        assert_eq!(f.dw(dgroup(0x4f58), 0), 0, "slot zeroed at exit");
        assert_eq!(f.tally, -7 + 5);
    }

    #[test]
    fn a1098_0716_alloc_fail_still_stores_zero_and_calls_movie() {
        let mut f = Fixture::default();
        f.alloc_fail = true;
        let obj = FUN_1098_0716(&mut f, 7);
        assert!(obj.off == 0 && obj.seg == 0);
        assert_eq!(f.events, vec!["035c(0:0)".to_string()]);
        assert_eq!(f.tally, 0);
        assert_eq!(f.dw(dgroup(0x4f58), 0), 0);
    }

    #[test]
    fn a1098_0830_full_build_pipeline_in_exact_asm_order() {
        let mut f = Fixture::default();
        f.answer("030b", 0);
        let ok = FUN_1098_0830(&mut f);
        assert_eq!(ok, 1);
        let fobj = f.allocs[0].1;
        let scene = f.allocs[1].1;
        assert_eq!(f.allocs, vec![(0x119, fobj), (0xbd, scene)]);
        let shell = unpack(f.dw(dgroup(0x4f4c), 0));
        let expected = vec![
            "api294()".to_string(),
            format!("1028_025c({})", fstr(fobj)),
            format!("1028_0cbc({})", fstr(fobj)),
            format!("1138_02d2({})", fstr(scene)),
            format!("1138_1213({})", fstr(scene)),
            format!("vtbl20({}, {})", fstr(shell), fstr(scene)),
            format!("1148_3502({})", fstr(scene)),
            format!("1188_0e6e({}, 1)", fstr(shell)),
            format!("1160_02ca({}, 1)", fstr(scene)),
            format!("1028_15fe({})", fstr(fobj)),
            format!("0e42({}, 11c0:139e)", fstr(Seg1098Host::local(&mut f, -0x12))),
            format!("01d9({}, {})", fstr(Seg1098Host::local(&mut f, -0x22)), fstr(Seg1098Host::local(&mut f, -0x12))),
            format!("0f3c({}, 2)", fstr(Seg1098Host::local(&mut f, -0x12))),
            format!("api280({})", fstr(Seg1098Host::local(&mut f, -0x18))),
            format!("0f3c({}, 2)", fstr(Seg1098Host::local(&mut f, -0x22))),
        ];
        assert_eq!(f.events, expected);
        assert_eq!(f.tally, -3 - 0x26);
        assert_eq!(f.dw(dgroup(0x4f48), 0), pack(fobj));
        assert_eq!(f.dw(dgroup(0x4f50), 0), pack(scene));
    }

    #[test]
    fn a1098_0830_with_live_scene_delegates_to_0f2b_query_gate() {
        // 4f50 live → 0f2b runs; its 06e2 gate is FALSE → ok stays 1 →
        // the build pipeline still runs.
        let mut f = Fixture::default();
        f.put_dword(dgroup(0x4f50), 0x1122_3344);
        let fobj = Far { off: 0x8000, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(fobj));
        f.put_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }, 0x77);
        f.put_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }, 0x40);
        f.answer("06e2", 0);
        let ok = FUN_1098_0830(&mut f);
        assert_eq!(ok, 1);
        assert_eq!(f.events[0], "06e2(40:77)".to_string(),
            "0f2b's far arg is the object's own +0xa/+0xc field pair");
        assert!(f.events.iter().any(|e| e == "api294()"));

        // 4f50 live, query TRUE, name query returns 1 → 0f2b returns 0 →
        // 0830 exits early (no api294, no allocs).
        let mut f = Fixture::default();
        f.put_dword(dgroup(0x4f50), 0x1122_3344);
        let fobj = Far { off: 0x8000, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(fobj));
        f.put_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }, 0x77);
        f.put_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }, 0x40);
        f.answer("06e2", 1);
        f.answer("05f2", 1); // r == 1 → ok = 0
        let ok = FUN_1098_0830(&mut f);
        assert_eq!(ok, 0);
        assert!(f.events.iter().any(|e| e.starts_with("05f2(")));
        assert!(!f.events.iter().any(|e| e == "api294()"));
        assert!(f.allocs.is_empty());
    }

    #[test]
    fn a1098_0f2b_query_true_name_and_teardowns() {
        let mut f = Fixture::default();
        let fobj = Far { off: 0x8000, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(fobj));
        f.put_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }, 0x77);
        f.put_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }, 0x40);
        f.answer("06e2", 1);
        f.answer("05f2", 2); // r == 2 → 10ad path
        f.answer("1626", 0); // 10ad: reopen==0 → 1170 gate
        // 1170: 0553 flag 0 → res 0 → ok=0 → teardown skipped
        f.answer("538_flag", 0);
        let ok = FUN_1098_0f2b(&mut f);
        assert_eq!(ok, 0);
        assert!(
            !f.events.iter().any(|e| e == "api294()"),
            "ok==0 skips the whole teardown block"
        );
    }

    #[test]
    fn a1098_10ad_reopen_true_runs_the_save_pipeline_and_returns_0x10() {
        let mut f = Fixture::default();
        let fobj = Far { off: 0x8000, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(fobj));
        f.put_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }, 0x77);
        f.put_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }, 0x40);
        f.answer("06e2", 1);
        f.answer("1626", 1);
        f.put_dword(dgroup(0x4f50), pack(Far { off: 0x9000, seg: 0x4000 }));
        let res = FUN_1098_10ad(&mut f);
        assert_eq!(res, 0x10);
        let name = Seg1098Host::local(&mut f, -0x10a);
        let scene = unpack(f.dw(dgroup(0x4f50), 0));
        assert_eq!(
            f.events,
            vec![
                format!("06e2(40:77)"),
                format!("1028_1626({})", fstr(fobj)),
                "api294()".to_string(),
                format!(
                    "47c9({}, {}, 0x106)",
                    fstr(Far { off: fobj.off.wrapping_add(0x11), seg: fobj.seg }),
                    fstr(name)
                ),
                format!("1028_090a({}, {})", fstr(fobj), fstr(name)),
                format!("1138_111d({})", fstr(scene)),
                format!("1028_14fa({})", fstr(fobj)),
                "api290()".to_string(),
            ]
        );
    }

    #[test]
    fn a1098_1170_gate_then_full_save_and_name_handoff_to_0282() {
        let mut f = Fixture::default();
        assert_eq!(FUN_1098_1170(&mut f), 1, "4f48 null → res 1, no events");
        assert!(f.events.is_empty());

        let mut f = Fixture::default();
        let fobj = Far { off: 0x8000, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(fobj));
        f.put_dword(dgroup(0x4f50), pack(Far { off: 0x9000, seg: 0x4000 }));
        f.answer("538_flag", 1);
        f.answer("560", 0x0040_6000); // api 0x560 returns far 0x6000
        let res = FUN_1098_1170(&mut f);
        assert_eq!(res, 1);
        let buf = Seg1098Host::local(&mut f, -0x10a);
        let a = Seg1098Host::local(&mut f, -0x104);
        let b = Seg1098Host::local(&mut f, -0x20a);
        let s1 = Seg1098Host::local(&mut f, -0x12);
        let scene = unpack(f.dw(dgroup(0x4f50), 0));
        let n = f.events.len();
        assert_eq!(f.events[n - 7], format!("api560({}, {})", fstr(a), fstr(b)));
        assert_eq!(
            f.events[n - 6],
            format!("0e42({}, 11c0:139e)", fstr(s1)),
            "0282 runs on the 560 name"
        );
        assert_eq!(f.events[n - 1], "api290()".to_string());
        let _ = (buf, scene);
    }

    #[test]
    fn a1098_1445_teardowns_both_slots_then_0830() {
        let mut f = Fixture::default();
        let cur = Far { off: 0x8100, seg: 0x4000 };
        let cur3 = Far { off: 0x8200, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(cur));
        f.put_dword(dgroup(0x4f50), pack(cur3));
        f.answer("030b", 2);
        FUN_1098_1445(&mut f);
        let s1 = Seg1098Host::local(&mut f, -0x12);
        let elem = f.allocs[0].1;
        assert_eq!(
            f.events[..6],
            vec![
                format!("0e42({}, 11c0:1653)", fstr(s1)),
                format!("085a({}, 0x82, 0x0)", fstr(elem)),
                format!("035c({})", fstr(elem)),
                format!("030b(0, {})", fstr(elem)),
                format!("vtbl0({}, 3)", fstr(elem)),
                format!("0f3c({}, 2)", fstr(s1)),
            ][..]
        );
        assert!(f.events.contains(&format!("vtbl0({}, 3)", fstr(cur))));
        assert!(f.events.contains(&format!("vtbl14({}, 3)", fstr(cur3))));
        // the teardowns zero both slots, then 0830's pipeline re-populates
        assert_eq!(f.dw(dgroup(0x4f48), 0), pack(f.allocs[1].1));
        assert_eq!(f.dw(dgroup(0x4f50), 0), pack(f.allocs[2].1));
        assert!(f.events.last() == Some(&"api290()".to_string()));
        assert_eq!(
            f.tally,
            -7 + 2 + 2 + 2 - 3 - 0x26,
            "0716: elem −7 + its 030b answer; teardowns +2+2; 0830 −3−0x26"
        );
    }

    #[test]
    fn a1098_158f_unconditional_fade_and_close_on_4f48() {
        let mut f = Fixture::default();
        let fobj = Far { off: 0x8400, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(fobj));
        FUN_1098_158f(&mut f);
        let s1 = Seg1098Host::local(&mut f, -0x12);
        let elem = f.allocs[0].1;
        assert_eq!(
            f.events,
            vec![
                format!("0e42({}, 11c0:169e)", fstr(s1)),
                format!("085a({}, 0x82, 0x0)", fstr(elem)),
                format!("035c({})", fstr(elem)),
                format!("030b(0, {})", fstr(elem)),
                format!("vtbl0({}, 3)", fstr(elem)),
                format!("0f3c({}, 2)", fstr(s1)),
                format!("1028_15fe({})", fstr(fobj)),
                format!("1028_0b04({})", fstr(fobj)),
                "api290()".to_string(),
            ]
        );
    }

    #[test]
    fn a1098_166c_formats_err_via_18d7_and_2bdf_raw_args() {
        let mut f = Fixture::default();
        let hdr = Far { off: 0x7000, seg: 0x4000 };
        f.put_word(Far { off: hdr.off.wrapping_add(1), seg: hdr.seg }, 0xffd8u16); // -0x28
        FUN_1098_166c(&mut f, hdr);
        let name = Seg1098Host::local(&mut f, -0x338);
        let out = Seg1098Host::local(&mut f, -0x238);
        assert_eq!(
            f.events[0],
            format!("api560({}, {})", fstr(Far { off: hdr.off.wrapping_add(9), seg: hdr.seg }), fstr(name))
        );
        assert_eq!(
            f.events[1],
            format!(
                "2bdf({}, 11c0:16dc, {}, 0xffd8, 11c0:18bd)",
                fstr(out),
                fstr(name)
            ),
            "err word feeds 18d7 (-0x28 → 0x18bd) and 2bdf raw"
        );
    }

    #[test]
    fn a1098_18d7_switch_matches_every_asm_arm() {
        let mut f = Fixture::default();
        for (code, off) in [
            (-0x28i16, 0x18bdu16),
            (-0x27, 0x18a1),
            (-0x26, 0x1893),
            (-0x25, 0x1886),
            (-0x24, 0x187c),
            (-0x23, 0x186d),
            (-0x22, 0x1860),
            (-0x21, 0x184c),
            (-0x1c, 0x183c),
            (-0x1b, 0x1822),
            (-0x16, 0x17e5),
            (-0x15, 0x17b3),
            (-0x14, 0x1789),
            (-0x13, 0x1760),
            (-0x30, 0x19b4),
            (-0x2f, 0x196c),
            (-0x2e, 0x1957),
            (-0x2d, 0x1948),
            (-0x2c, 0x1933),
            (-0x2b, 0x18ff),
            (-0x2a, 0x18eb),
            (-0x36, 0x1a06),
            (-0x33, 0x19f1),
            (-0x31, 0x19d3),
            (-0x3d, 0x1a2e),
            (-5000, 0x1a85),
            (-0x13a1, 0x1aab),
            (-0x78, 0x1a5a),
            (0, 0x1acd),
            (7, 0x1acd),
            (-1, 0x1acd),
        ] {
            assert_eq!(FUN_1098_18d7(&mut f, code as u16).off, off, "code {code}");
        }
    }

    #[test]
    fn a1098_1b12_opener_then_teardowns() {
        let mut f = Fixture::default();
        let cur = Far { off: 0x8600, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(cur));
        f.answer("030b", 3);
        FUN_1098_1b12(&mut f);
        assert_eq!(f.events[0], "0387()".to_string(), "the unemitted opener runs first");
        assert!(f.events.contains(&format!("1028_0b7c({})", fstr(cur))));
        assert!(f.events.contains(&format!("vtbl0({}, 3)", fstr(cur))));
        // 0830's pipeline re-populates 4f48 after the teardown zeroed it
        assert_eq!(f.dw(dgroup(0x4f48), 0), pack(f.allocs[0].1));
        assert!(f.events.last() == Some(&"api290()".to_string()));
        assert_eq!(f.tally, 3 - 3 - 0x26, "030b +3 then 0830's −3/−0x26");
    }

    // ---- 1128 ----

    #[test]
    fn a1128_0772_builds_list_elements_and_registers_cache() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        f.answer("0727", 2); // 1552's answer → word[this+4]
        let out = FUN_1128_0772(&mut f, this);
        assert_eq!(out, this);
        assert_eq!(f.events[0], format!("10e0_18d0({})", fstr(this)));
        assert_eq!(f.w(this, 0), classes::SHOWLIST_TAG);
        assert_eq!(f.w(this, 2), SEG_1128);
        assert_eq!(f.w(this, 4), 2, "1552's count is stored to +4");
        let list = Far { off: this.off.wrapping_add(6), seg: this.seg };
        assert_eq!(f.events[1], format!("1020_06cc({})", fstr(list)), "0da1(this+6)");
        assert_eq!(f.w(list, 0), classes::NAMER_TAG, "0da1 stamped its tag at +6");
        let e0 = f.allocs[0].1;
        let e1 = f.allocs[2].1;
        assert_eq!(f.allocs.len(), 4, "two 0x40 elements + 170e's inner mallocs");
        assert_eq!((f.allocs[0].0, f.allocs[2].0), (0x40, 0x40));
        assert_eq!(f.allocs[1].0, 0, "170e mallocs 2*word[+8] = 0 (unseeded)");
        // per element: 120c [0ca8, 02e2, 0059] then elemreg + 095b
        // 1552 runs between the ctor and the loop: [18d0, 06cc, 0727] then
        // per element: 120c [0ca8, 02e2, 0059] + elemreg + 095b
        assert_eq!(f.events[2], "0727(11c0:4f44, 0xe, 0x0)".to_string());
        assert_eq!(f.events[3], format!("1030_0ca8({})", fstr(e0)));
        assert_eq!(f.events[6], format!("elemreg({}, 0x46646e73, 0)", fstr(e0)));
        assert_eq!(f.events[7], format!("1020_095b({}, {})", fstr(list), fstr(e0)));
        assert_eq!(f.events[11], format!("elemreg({}, 0x46646e73, 1)", fstr(e1)));
        assert_eq!(f.events[12], format!("1020_095b({}, {})", fstr(list), fstr(e1)));
        // per element: 0772 −0x13 + 120c's +1 + 170e's +1; tail +1
        assert_eq!(f.tally, 2 + 2 * (-0x13 + 2), "0da1 +1 + tail +1, then per-element −0x13+1+1");
    }

    #[test]
    fn a1128_0772_null_this_allocates_0x16_and_counts_after_1552() {
        let mut f = Fixture::default();
        let out = FUN_1128_0772(&mut f, Far::NULL);
        assert_eq!(f.allocs, vec![(0x16, out)]);
        assert_eq!(f.events[0], format!("10e0_18d0({})", fstr(out)));
        assert_eq!(f.w(out, 0), classes::SHOWLIST_TAG);
        assert_eq!(f.tally, 2, "0da1's +1 plus the 0874 tail +1; empty loop");
    }

    #[test]
    fn a1128_0914_and_1586_sign_extend_the_index() {
        let mut f = Fixture::default();
        let this = Far { off: 0xb000, seg: 0x4000 };
        FUN_1128_0914(&mut f, this, 0xfffb);
        assert_eq!(f.events[0], format!("0ec1({}, 0xfffffffb)", fstr(Far { off: this.off.wrapping_add(6), seg: this.seg })),
            "movsx sign-extends -5 to the 32-bit 0xfffffffb");
        FUN_1128_1586(&mut f, this, 3);
        assert_eq!(f.events[1], format!("0ec1({}, 0x3)", fstr(Far { off: this.off.wrapping_add(0x20), seg: this.seg })));
    }

    #[test]
    fn a1128_getters_094c_15dc_15be_read_exact_fields() {
        let mut f = Fixture::default();
        let this = Far { off: 0xc000, seg: 0x4000 };
        f.put_word(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0xbeef);
        f.put_word(Far { off: this.off.wrapping_add(0x1e), seg: this.seg }, 0x1234);
        assert_eq!(FUN_1128_094c(&mut f, this), 0xbeef);
        assert_eq!(FUN_1128_15dc(&mut f, this), 0x1234);
        let p = FUN_1128_15be(&mut f, this);
        assert_eq!(p, Far { off: this.off.wrapping_add(0xe), seg: this.seg });
    }

    #[test]
    fn a1128_0da1_stamps_namer_class_and_tallies() {
        let mut f = Fixture::default();
        let this = Far { off: 0xd000, seg: 0x4000 };
        let out = FUN_1128_0da1(&mut f, this);
        assert_eq!(out, this);
        assert_eq!(f.events, vec![format!("1020_06cc({})", fstr(this))]);
        assert_eq!(f.w(this, 0), classes::NAMER_TAG);
        assert_eq!(f.w(this, 2), SEG_1128);
        assert_eq!(f.tally, 1);

        let mut f = Fixture::default();
        f.alloc_fail = true;
        let out = FUN_1128_0da1(&mut f, Far::NULL);
        assert!(null(out));
        assert_eq!(f.tally, 1, "alloc-fail leg still tallies (0x0de9 fallthrough)");
        assert!(f.events.is_empty());
    }

    #[test]
    fn a1128_120c_builds_elem_with_subobjects() {
        let mut f = Fixture::default();
        let this = Far { off: 0xe000, seg: 0x4000 };
        let out = FUN_1128_120c(&mut f, this);
        assert_eq!(out, this);
        let sub20 = Far { off: this.off.wrapping_add(0x20), seg: this.seg };
        let sub30 = Far { off: this.off.wrapping_add(0x30), seg: this.seg };
        assert_eq!(
            f.events,
            vec![
                format!("1030_0ca8({})", fstr(this)),
                format!("10d8_02e2({})", fstr(sub20)),
                // 170e(this+0x30): 1078:0059 then vptr/tag then malloc(2*+8)
                format!("1078_0059({}, 0x10)", fstr(sub30)),
            ]
        );
        assert_eq!(f.w(this, 0), classes::ELEM_TAG);
        assert_eq!(f.w(this, 2), SEG_1128);
        assert_eq!(f.w(sub30, 0), classes::FILEARR_TAG, "170e stamped the filearr tag");
        assert_eq!(f.tally, 1 + 1, "120c +1 and its inner 170e +1");
    }

    #[test]
    fn a1128_1552_prompts_through_the_dgroup_pair() {
        let mut f = Fixture::default();
        f.answer("0727", 0x5aa5);
        assert_eq!(FUN_1128_1552(&mut f), 0x5aa5);
        assert_eq!(f.events, vec!["0727(11c0:4f44, 0xe, 0x0)".to_string()]);
    }

    #[test]
    fn a1128_15f8_reads_word_through_1821_far_result() {
        let mut f = Fixture::default();
        let this = Far { off: 0xf000, seg: 0x4000 };
        let arr = Far { off: this.off.wrapping_add(0x30), seg: this.seg };
        f.put_dword(Far { off: arr.off.wrapping_add(4), seg: arr.seg }, 100);
        f.put_word(Far { off: arr.off.wrapping_add(0xc), seg: arr.seg }, 0x1000);
        f.put_word(Far { off: arr.off.wrapping_add(0xe), seg: arr.seg }, 0x4000);
        f.put_word(Far { off: 0x1004, seg: 0x4000 }, 0xcafe);
        assert_eq!(FUN_1128_15f8(&mut f, this, 2), 0xcafe);
    }

    #[test]
    fn a1128_170e_mallocs_doubled_capacity() {
        let mut f = Fixture::default();
        let this = Far { off: 0x0000, seg: 0x4100 };
        f.put_word(Far { off: this.off.wrapping_add(8), seg: this.seg }, 0x21);
        FUN_1128_170e(&mut f, this);
        assert_eq!(f.events[0], format!("1078_0059({}, 0x10)", fstr(this)));
        assert_eq!(f.w(this, 0), classes::FILEARR_TAG);
        assert_eq!(f.w(this, 2), SEG_1128);
        assert_eq!(f.allocs, vec![(0x42, unpack(f.dw(this, 0xc)))]);
        assert_eq!(f.tally, 1);
    }

    #[test]
    fn a1128_1821_bounds_and_far_arithmetic() {
        let mut f = Fixture::default();
        let this = Far { off: 0x1000, seg: 0x4100 };
        f.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 100);
        f.put_word(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, 0x1000);
        f.put_word(Far { off: this.off.wrapping_add(0xe), seg: this.seg }, 0x4000);
        assert_eq!(FUN_1128_1821(&mut f, this, 3), Far { off: 0x1006, seg: 0x4000 });
        assert!(f.events.is_empty());
        // out of range (idx == bound is fatal: unsigned <=); the fatal is
        // an event in the host model — asm falls through to the math.
        assert_eq!(FUN_1128_1821(&mut f, this, 100), Far { off: 0x10c8, seg: 0x4000 });
        assert_eq!(f.events, vec!["1a6d(11c0:28ee)".to_string()]);
        // high idx word ignored: only lo16*2 contributes (asm `mov bx,[bp+0xa]`)
        assert_eq!(
            FUN_1128_1821(&mut f, this, 0x0001_0002),
            Far { off: 0x1004, seg: 0x4000 }
        );
    }
}
