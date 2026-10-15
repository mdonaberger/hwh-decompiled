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
//! 22 prologue-bearing bodies; 22 ported (14 decomp-defined + the 8
//! Ghidra-unemitted bodies landed wave-34): `0x0048..0x011a` (0048, the
//! concat-into string builder; 1128:053a is its byte-twin), `0x011a..0x01d9`
//! (011a, 2-arg ctor+0048 wrapper), `0x01d9..0x0282` (01d9, the string
//! build helper 0282 far-calls; its third arg slot reads caller-frame
//! residue on every observed call site), `0x0387..0x04f4` (0387, the 1b12
//! opener: two ctors, the word[4f48-obj+0x117]==0x64 movie choice),
//! `0x05f2..0x0716` (05f2, the name query: 1030:16c8 movie + 035c ax
//! return), `0x0a2b..0x0d44` (0a2b, the reopen pipeline), `0x0d44..0x0f2b`
//! (0d44, the load pipeline), `0x12c9..0x13ec` (12c9, the show-open
//! dispatcher: `mov bx,[bp+6]`-indexed scope table at `0x1229..0x12c7` —
//! fixup 0x12c1 → 1098:0x1229; the visible body gates a 0716 string build
//! on the dword arg then calls 0d44; the arms → 1445/158f/166c/1804/1b12
//! live in the `__try` handler block 0x133a..0x13dc, ported as
//! FUN_1098_12c9_handler). Data regions: `0x0000..0x0048`
//! (try-scope records), `0x13ed..0x1445` (scope/jump block; fixups →
//! 1018:2908 / 1098:1c45 / 1098:1c5a), the 18d7 jump tables at
//! `0x1a9a..0x1aca` / `0x1ac4..0x1ad0`, and the tail data
//! `0x1c13..0x1ed5` (DGROUP-offset string table + 11b0 scope records at
//! 0x1c45/0x1c5a/…). The MAIN16 ids `FUN_1098_015b`/`1fa3` are HH16-side
//! (landed in win16shell_1080/win16shell_hh16) — untouched here.
//!
//! Wave-34 asm laws: the try-state cookie churn ([bp-0x24]/[bp-0x34] etc.)
//! and the frame-local `dword += 4` residues are not ported; the epilogue
//! `mov ss:[0x14],ax` spills are skipped (house law); 0048's parked-arg
//! pops supply the dx:ax return; the 011a/0282→0048/01d9 calls push only
//! two far args (asm `add sp,0xc` over-cleans; frame-healed) — the third
//! slot is residue, modeled Far::NULL.
//!
//! ## 1128 census
//! 70 prologue-bearing bodies; 70 ported (12 decomp-defined + the 58
//! Ghidra-unemitted bodies landed wave-34). Byte-identical twin pairs
//! (diff-checked) are alias ports: 0ac5≡0039, 0b10≡0084, 0b39≡00ad (try
//! scope 0xaaf vs 0x23 — event-only), 0be9≡015d, 0d1a≡028e, 0d74≡02b5,
//! 0e55≡0396, 0e7e≡03bf, 0ea7≡03e8, 0ecd≡040e, 0efc≡043d, 0f25≡0466,
//! 0f52≡0493, 0f7b≡04bc (code; 04bc's range additionally carries the
//! 0x4f1..0x539 DATA tail — try-scope table + import stubs, classified),
//! 0ff8≡053a, 10ca≡060c, 1189≡06cb. Full ports: 0000/0a8c/14f6/165a (bare
//! stack probes — one-line stubs), 0039 (1020:0b5b find folded to != −1),
//! 00ad (list teardown loop), 015d (RefArray assign with realloc),
//! 0235/0cc1 (the 0x2023-class and NAMER vector dtors), 028e/02b5/0396/
//! 03bf/03e8/040e/043d/0466/0493 (1020-dispatch one-liners), 02e2/033a
//! (0x2023-class ctors), 04bc (b5b discard), 053a/060c/06cb (the 0048
//! string trio twins), 088f (the 0772 sibling dtor), 0968 (subtree search),
//! 0d41 (10b8:0f0e store), 0df9 (NAMER ctor with count), 1288 (ELEM dtor),
//! 1345 (field-table register + materialize), 1482 (find by id), 150b
//! (−1 return), 1526 (menu pick), 166f (FILEARR dtor), 1786 (reserve),
//! 1862 (remove-at; the leading `not ax` read is effect-free residue),
//! 1901 (index-of), 1962 (insert-at), 1a49 (push), 1aaa (FILEARR full
//! ctor). Landed census ranges excluded: 0772..088e (0772/0830), 0914..0967
//! (0914/094c), 120c..1287 (120c), 1552..1659 (1552/1586/15be/15dc/15f8),
//! 170e..1785 (170e), 1821..1861 (1821).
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
    /// The 02e2/033a-family far-vector class: vptr runtime word is the
    /// seg-1120 selector (INTERNAL fixup target 1120:0x201b), tag 0x2023.
    pub const REFVEC_VTBL_SEG: u16 = 0x1120;
    pub const REFVEC_TAG: u16 = 0x2023;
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
    /// `push src far; push dst far; lcall 1108:0fa8` — string copy/
    /// assign (0048@0075/009d, 01d9-family twins).
    fn string_copy_1108_0fa8(&mut self, dst: Far, src: Far);
    /// `push src far; push dst far; lcall 1108:1486` → dx:ax — string
    /// concat, result record consumed (0048@008d).
    fn string_concat_1108_1486(&mut self, dst: Far, src: Far) -> Far;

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
    /// `push ds:msg far; push word es:[hdr+1]; lcall es:[bx+0x54c]` — the
    /// error pop (138f@12c9 handler).
    fn api_0x54c(&mut self, w: u16, msg: Far);
    /// `push 0 (dword); push 0; lcall 11b0:1921` — handler-frame pop
    /// (13a0, 13cb@12c9 handler).
    fn frame_pop_11b0_1921(&mut self, zero: u32, zero2: u16);
    /// `lcall 11b0:20b2` — zero args; the handler's try exit
    /// (13d8@12c9 handler).
    fn try_exit_11b0_20b2(&mut self);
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
    /// `lcall 1030:035c` — one far arg (0786, 0666@05f2); 05f2 captures
    /// the ax return into its result register (asm 066e `mov si,ax`).
    fn set_movie_1030_035c(&mut self, obj: Far) -> u16;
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
    /// `push ds; push imm; lcall 10e0:1a6d` — ONE far arg fatal (13ba@12c9
    /// handler; the Seg1128Host twin covers the 1128 sites).
    fn fatal_10e0_1a6d_1arg(&mut self, msg: Far);
    /// `push <name far>; push 0x83; push obj far; lcall 1030:16c8` —
    /// named-movie build, tally −7 after (063b..0643@05f2).
    fn movie_name_1030_16c8(&mut self, obj: Far, w: u16, name: Far);
    /// `push buf far; push fobj far; lcall 1028:0dcb` — hand the profile
    /// buffer to the new FileObject (0c16@0a2b, 0de4@0d44).
    fn fobj_buf_1028_0dcb(&mut self, this: Far, buf: Far);
    /// `lcall 1138:0db2` — one far arg; scene build (variant of 1213)
    /// (0c69@0a2b, 0e37@0d44).
    fn scene_build2_1138_0db2(&mut self, this: Far);
    /// `push 1; push fobj far; lcall 1028:09cb` — show the fresh file
    /// object (0cbb@0a2b, 0e89@0d44).
    fn fobj_show_1028_9cb(&mut self, this: Far, flag: u16);
    /// `lcall 1190:03e4` → al — poll begin (0a4d@0a2b, 0d65@0d44).
    fn poll_begin_1190_3e4(&mut self) -> u8;
    /// `lcall 1190:03fc` — zero args, result discarded (0a55, 0d6d).
    fn poll_mark_1190_3fc(&mut self);
    /// `lcall 1190:041f` — poll end, run only when begin's al != 0
    /// (0cea@0a2b, 0ebc@0d44).
    fn poll_end_1190_41f(&mut self);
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
/// (029f, 11b0 frame — residue, not ported); string ctor s1 = 0e42(local
/// -0x12, DGROUP:0x139e) (02a4..02b8); FUN_1098_01d9(local -0x22, s1-ret)
/// via `push cs; call 0x1d9` — two far args (dst, built); the callee's
/// third arg slot reads caller-frame residue (asm over-clean 02c6 `add
/// sp,0xc` vs 4 pushed arg words; frame-healed) (02bb..02c6); dtor 0f3c
/// (local -0x12, 2) (02c9..02d8); api 0x280(local -0x18 far pair
/// 01d9-produced) (02d8..02e7); dtor 0f3c(local -0x22, 2) (02ea..02f9);
/// spill ss:[0x14] skipped (house law); retf (0300..0306).
pub fn FUN_1098_0282(env: &mut dyn Seg1098Host, name: Far) {
    env.stack_check_1000_4106(0x3e);
    env.try_install_11b0_0000(SEG_1098, 0x0274);
    let s1 = env.local(-0x12);
    let s2 = env.local(-0x22);
    let built = env.string_ctor_1108_0e42(s1, Far { off: 0x139e, seg: DGROUP_SEG });
    FUN_1098_01d9(env, s2, built);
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
    let _ = env.set_movie_1030_035c(obj);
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
            let r = FUN_1098_05f2(env, s1) as u8;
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
    FUN_1098_0387(env);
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

/// `FUN_1098_0048(dst, s2, s3)` → dx:ax — asm `0x0048..0x00dd`: the
/// concat-into string builder (1128:053a is its byte-twin). Stack check
/// 0x2e; try install (ax→1098, scope 0x2a) (005a..0065); try-state cookie
/// churn 6/0xe/0x16/0xe residue (not ported); s = copy 0fa8(local -0x12,
/// s2) (006a..007a); r = concat 1486(s, s3) → dx:ax (0082..0092); copy
/// 0fa8(dst, r) (0095..00a2); dtor 0f3c(local -0x12, 2) with the dst pair
/// parked under the 3-word cleanup (00b0..00be); the frame-local dword
/// `[bp-0x16/0x14] += 4` is residue (nothing reads it in-body); spill
/// ss:[0x14] skipped (house law); the parked pair pops into dx:ax →
/// returns dst (00d5..00dd). Called with only TWO far args by 011a (asm
/// 0161 `add sp,0xc` over-cleans 4 pushed words; frame-healed) — that
/// caller passes the s3 slot as residue (modeled Far::NULL).
pub fn FUN_1098_0048(env: &mut dyn Seg1098Host, dst: Far, s2: Far, s3: Far) -> Far {
    env.stack_check_1000_4106(0x2e);
    env.try_install_11b0_0000(SEG_1098, 0x002a);
    let s = env.local(-0x12);
    env.string_copy_1108_0fa8(s, s2);
    let r = env.string_concat_1108_1486(s, s3);
    env.string_copy_1108_0fa8(dst, r);
    env.string_dtor_1108_0f3c(s, 2);
    dst
}

/// `FUN_1098_011a(dst, src)` → dx:ax — asm `0x011a..0x019c`: stack check
/// 0x2e; try install (scope 0x104); r = ctor 0e42(local -0x12, src)
/// (013c..0152); FUN_1098_0048(dst, r, <residue>) via `push cs; call
/// 0x48` — 2-arg call, third slot stale (0155..0161); dtor 0f3c(local
/// -0x12, 2) (016f..017d); residue dword/spill skipped; parked pops →
/// returns dst (0194..019c).
pub fn FUN_1098_011a(env: &mut dyn Seg1098Host, dst: Far, src: Far) -> Far {
    env.stack_check_1000_4106(0x2e);
    env.try_install_11b0_0000(SEG_1098, 0x0104);
    let s = env.local(-0x12);
    let r = env.string_ctor_1108_0e42(s, src);
    FUN_1098_0048(env, dst, r, Far::NULL);
    env.string_dtor_1108_0f3c(s, 2);
    dst
}

/// `FUN_1098_01d9(dst, s2)` → dx:ax — asm `0x01d9..0x025b`: the string
/// build helper 0282 far-calls. Stack check 0x2e; try install (scope
/// 0x1c3); r = ctor 0e42(local -0x12, [bp+0xe/0x10]) — that arg slot is
/// caller-frame residue on every observed call site (0282 pushes only 4
/// arg words; modeled Far::NULL) (01fb..020b); FUN_1098_0048(dst, r, s2)
/// via `push cs; call 0x48` — full 3-arg call, 01d9's own [bp+0xa/0xc]
/// feeds 0048's s3 (020e..0220); dtor 0f3c(local -0x12, 2) (022e..023c);
/// residue dword/spill skipped; returns dst (0253..025b).
pub fn FUN_1098_01d9(env: &mut dyn Seg1098Host, dst: Far, s2: Far) -> Far {
    env.stack_check_1000_4106(0x2e);
    env.try_install_11b0_0000(SEG_1098, 0x01c3);
    let s = env.local(-0x12);
    let r = env.string_ctor_1108_0e42(s, Far::NULL);
    FUN_1098_0048(env, dst, r, s2);
    env.string_dtor_1108_0f3c(s, 2);
    dst
}

/// `FUN_1098_0387()` — asm `0x0387..0x04f3`: the 1b12 opener. Stack check
/// 0x4a; try install (scope 0x349); s1 = ctor 0e42(local -0x12,
/// DGROUP:0x13b0) (03a9..03b7); s2 = ctor 0e42(local -0x22, DGROUP:0x145b)
/// (03ba..03c8); if word[0x4f48-obj + 0x117] == 0x64 (03cb..03d5): obj =
/// alloc(0x26), elem ctor 1068:085a(obj, 0xd3, ss:local -0x22 packed),
/// tally −7 (03d7..040d); else: obj = alloc(0x26), 085a(obj, 0xd3,
/// ss:local -0x12 packed), tally −7 (041c..0452); chosen → DGROUP:0x4f58
/// dword (045f..0465); set_movie 1030:035c (0466..0473); reload cur =
/// [0x4f58]; if ok: trace 11b0:030b → tally += ax, vtable slot 0 (cur, 3)
/// (0476..04b8); [0x4f58] = 0 (04bf); dtor 0f3c(local -0x22, 2) then
/// 0f3c(local -0x12, 2) (04c8..04e3); spill skipped; no meaningful
/// return (04e6..04f3).
pub fn FUN_1098_0387(env: &mut dyn Seg1098Host) {
    env.stack_check_1000_4106(0x4a);
    env.try_install_11b0_0000(SEG_1098, 0x0349);
    let s1 = env.local(-0x12);
    let s2 = env.local(-0x22);
    let _ = env.string_ctor_1108_0e42(s1, Far { off: 0x13b0, seg: DGROUP_SEG });
    let _ = env.string_ctor_1108_0e42(s2, Far { off: 0x145b, seg: DGROUP_SEG });
    let cur = unpack(env.get_dword(dgroup(0x4f48)));
    let obj = if !null(cur)
        && env.get_word(Far { off: cur.off.wrapping_add(0x117), seg: cur.seg }) == 0x64
    {
        let obj = env.alloc_1000_402a(0x26);
        if !null(obj) {
            env.elem_ctor_1068_085a(obj, 0xd3, pack(s2));
            env.tally_add(-7);
        }
        obj
    } else {
        let obj = env.alloc_1000_402a(0x26);
        if !null(obj) {
            env.elem_ctor_1068_085a(obj, 0xd3, pack(s1));
            env.tally_add(-7);
        }
        obj
    };
    env.put_dword(dgroup(0x4f58), pack(obj));
    let _ = env.set_movie_1030_035c(obj);
    let cur = unpack(env.get_dword(dgroup(0x4f58)));
    if !null(cur) {
        let n = env.trace_11b0_030b(0, cur);
        env.tally_add(n as i32);
        env.vcall_w3_slot0(cur);
    }
    env.put_dword(dgroup(0x4f58), 0);
    env.string_dtor_1108_0f3c(s2, 2);
    env.string_dtor_1108_0f3c(s1, 2);
}

/// `FUN_1098_05f2(name)` → ax — asm `0x05f2..0x06d3`: the name query
/// 0f2b/0a2b call. Stack check 0x26; push si; try install (scope 0x5cc);
/// si = 3 (0610); obj = alloc(0x26) (0613..0620); if ok: named-movie
/// build 1030:16c8(obj, 0x83, name), tally −7 (062c..064a); obj →
/// DGROUP:0x4f58 (0657..065d); si = ax of set_movie 1030:035c (0666..066e);
/// reload cur; if ok: trace 030b → tally += ax, vtable slot 0 (cur, 3)
/// (0670..06b7); [0x4f58] = 0 (06b9); return ax = si (06c2..06d3).
pub fn FUN_1098_05f2(env: &mut dyn Seg1098Host, name: Far) -> u16 {
    env.stack_check_1000_4106(0x26);
    env.try_install_11b0_0000(SEG_1098, 0x05cc);
    let obj = env.alloc_1000_402a(0x26);
    if !null(obj) {
        env.movie_name_1030_16c8(obj, 0x83, name);
        env.tally_add(-7);
    }
    env.put_dword(dgroup(0x4f58), pack(obj));
    // si = 3 (0610) is overwritten on both paths by the 035c ax (066e)
    let si = env.set_movie_1030_035c(obj);
    let cur = unpack(env.get_dword(dgroup(0x4f58)));
    if !null(cur) {
        let n = env.trace_11b0_030b(0, cur);
        env.tally_add(n as i32);
        env.vcall_w3_slot0(cur);
    }
    env.put_dword(dgroup(0x4f58), 0);
    si
}

/// `FUN_1098_0a2b()` → al — asm `0x0a2b..0x0d01`: the reopen pipeline.
/// Stack check 0x246; push si; try install (scope 0x9dd); ok = 1 (0a49);
/// flag = poll begin 1190:03e4 (0a4d..0a52); poll mark 1190:03fc
/// (0a55); if [0x4f50] != 0 AND [0x4f48] != 0 (0a5a..0a68): q = query
/// 10f8:06e2(far(obj+0xa/+0xc)); if al != 0 (0a7e): s = ctor 0e42(local
/// -0x12, DGROUP:0x155d) (0a87..0a95), r = FUN_1098_05f2(s) via push
/// cs/call (0a98..0aa1), dtor 0f3c(local -0x12, 2) (0aa6..0ab2), ok =
/// (r != 1) (0ab5..0ac1), if r == 2: ok = FUN_1098_10ad (0ac4..0ace);
/// if ok != 0 (0ad1): ok = FUN_1098_04f4(local -0x148) via push cs/call
/// (0ad9..0ae6); if ok != 0 (0ae9): api 0x294 (0af1..0af5); 1028:0b7c
/// (4f48-obj) (0afa..0b07); 4f48 teardown (030b → tally += ax, slot 0,
/// zero) (0b0a..0b5b); vtable slot 0x24 (4f4c-obj) (0b5c..0b6f); 4f50
/// teardown (030b, slot 0x14, zero) (0b72..0bc4); fobj = alloc(0x119),
/// if ok: 1028:025c, tally −3 (0bc5..0bf9); [0x4f48] = fobj
/// (0bfb..0c05); 1028:0dcb(fobj, local -0x148) (0c08..0c1b); scene =
/// alloc(0xbd), if ok: 1138:02d2, tally −0x26 (0c1e..0c52); [0x4f50] =
/// scene (0c54..0c60); 1138:0db2(scene) (0c61..0c6e); vtable slot 0x20
/// (4f4c-obj, scene) (0c71..0c8c); 1148:3502(scene) (0c8f..0c9c);
/// 1188:0e6e(4f4c-obj, 2) (0c9f..0cae); 1028:09cb(fobj, 1)
/// (0cb1..0cc0); name = api 0x560(local -0x142, local -0x248) (0cc3..0cd8);
/// 0282(name-far) via push cs/call (0cdb..0ce1); if flag != 0: poll end
/// 1190:041f (0ce4..0cef); return al = ok (0cef..0d01).
pub fn FUN_1098_0a2b(env: &mut dyn Seg1098Host) -> u8 {
    env.stack_check_1000_4106(0x246);
    env.try_install_11b0_0000(SEG_1098, 0x09dd);
    let mut ok: u8 = 1;
    let flag = env.poll_begin_1190_3e4();
    env.poll_mark_1190_3fc();
    let fobj = unpack(env.get_dword(dgroup(0x4f48)));
    if !null(unpack(env.get_dword(dgroup(0x4f50)))) && !null(fobj) {
        let p = Far {
            off: env.get_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }),
            seg: env.get_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }),
        };
        if env.query_10f8_06e2(p) != 0 {
            let s1 = env.local(-0x12);
            let _ = env.string_ctor_1108_0e42(s1, Far { off: 0x155d, seg: DGROUP_SEG });
            let r = FUN_1098_05f2(env, s1) as u8;
            env.string_dtor_1108_0f3c(s1, 2);
            ok = (r != 1) as u8;
            if r == 2 {
                ok = FUN_1098_10ad(env);
            }
        }
    }
    if ok != 0 {
        let prof = env.local(-0x148);
        ok = FUN_1098_04f4(env, prof);
        if ok != 0 {
            env.api_0x294();
            env.fobj_release_1028_0b7c(fobj);
            let cur = unpack(env.get_dword(dgroup(0x4f48)));
            if !null(cur) {
                let n = env.trace_11b0_030b(0, cur);
                env.tally_add(n as i32);
                env.vcall_w3_slot0(cur);
            }
            env.put_dword(dgroup(0x4f48), 0);
            env.vcall_slot24(unpack(env.get_dword(dgroup(0x4f4c))));
            let cur3 = unpack(env.get_dword(dgroup(0x4f50)));
            if !null(cur3) {
                let n = env.trace_11b0_030b(0, cur3);
                env.tally_add(n as i32);
                env.vcall_w3_slot14(cur3);
            }
            env.put_dword(dgroup(0x4f50), 0);
            let fobj2 = env.alloc_1000_402a(0x119);
            if !null(fobj2) {
                env.fobj_ctor_1028_025c(fobj2);
                env.tally_add(-3);
            }
            env.put_dword(dgroup(0x4f48), pack(fobj2));
            env.fobj_buf_1028_0dcb(fobj2, prof);
            let scene = env.alloc_1000_402a(0xbd);
            if !null(scene) {
                env.scene_ctor_1138_02d2(scene);
                env.tally_add(-0x26);
            }
            env.put_dword(dgroup(0x4f50), pack(scene));
            env.scene_build2_1138_0db2(scene);
            let shell = unpack(env.get_dword(dgroup(0x4f4c)));
            env.vcall_far_slot20(shell, scene);
            env.disp_1148_3502(scene);
            env.comp_kind_1188_0e6e(shell, 2);
            env.fobj_show_1028_9cb(fobj2, 1);
            let a = env.local(-0x142);
            let b = env.local(-0x248);
            let name = env.api_0x560(a, b);
            FUN_1098_0282(env, name);
        }
    }
    if flag != 0 {
        env.poll_end_1190_41f();
    }
    ok
}

/// `FUN_1098_0d44(hdr)` → al — asm `0x0d44..0x0ed2`: the load pipeline.
/// Stack check 0x128; try install (scope 0xd1e); ok = 1 (0d61); flag =
/// poll begin 1190:03e4 (0d65..0d6a); poll mark 1190:03fc (0d6d); if
/// [0x4f50] != 0 (0d72): ok = FUN_1098_0f2b via push cs/call (0d7b..0d7f);
/// if ok != 0 (0d82): api 0x294 (0d8a..0d8e); fobj = alloc(0x119), if
/// ok: 1028:025c, tally −3 (0d93..0dc7); [0x4f48] = fobj (0dcf..0dd5);
/// 1028:0dcb(fobj, hdr) (0dd6..0de9); scene = alloc(0xbd), if ok:
/// 1138:02d2, tally −0x26 (0dec..0xe20); [0x4f50] = scene (0e22..0e2e);
/// 1138:0db2(scene) (0e2f..0e3c); vtable slot 0x20 (4f4c-obj, scene)
/// (0e3f..0e5a); 1148:3502(scene) (0e5d..0e6a); 1188:0e6e(4f4c-obj, 2)
/// (0e6d..0e7c); 1028:09cb(fobj, 1) (0e7f..0e8e); name = api 0x560(local
/// -0x12a, far(hdr+6)) (0e91..0eaa); 0282(name-far) via push cs/call
/// (0ead..0eb3); if flag != 0: poll end 1190:041f (0eb6..0ebf); return
/// al = ok (0ec1..0ed2).
pub fn FUN_1098_0d44(env: &mut dyn Seg1098Host, hdr: Far) -> u8 {
    env.stack_check_1000_4106(0x128);
    env.try_install_11b0_0000(SEG_1098, 0x0d1e);
    let mut ok: u8 = 1;
    let flag = env.poll_begin_1190_3e4();
    env.poll_mark_1190_3fc();
    if !null(unpack(env.get_dword(dgroup(0x4f50)))) {
        ok = FUN_1098_0f2b(env);
    }
    if ok != 0 {
        env.api_0x294();
        let fobj = env.alloc_1000_402a(0x119);
        if !null(fobj) {
            env.fobj_ctor_1028_025c(fobj);
            env.tally_add(-3);
        }
        env.put_dword(dgroup(0x4f48), pack(fobj));
        env.fobj_buf_1028_0dcb(fobj, hdr);
        let scene = env.alloc_1000_402a(0xbd);
        if !null(scene) {
            env.scene_ctor_1138_02d2(scene);
            env.tally_add(-0x26);
        }
        env.put_dword(dgroup(0x4f50), pack(scene));
        env.scene_build2_1138_0db2(scene);
        let shell = unpack(env.get_dword(dgroup(0x4f4c)));
        env.vcall_far_slot20(shell, scene);
        env.disp_1148_3502(scene);
        env.comp_kind_1188_0e6e(shell, 2);
        env.fobj_show_1028_9cb(fobj, 1);
        let a = Far { off: hdr.off.wrapping_add(6), seg: hdr.seg };
        let b = env.local(-0x12a);
        let name = env.api_0x560(a, b);
        FUN_1098_0282(env, name);
    }
    if flag != 0 {
        env.poll_end_1190_41f();
    }
    ok
}

/// `FUN_1098_12c9(arg, n)` — asm `0x12c9..0x13ec`: the show-open
/// dispatcher body. Stack check 0x32; push si/di; try install (ax→1098,
/// scope 0x12af — the Borland scope table 0x1229..0x12c7 with fixup
/// 0x12c1 → 1098:0x1229) (12dd..12e8); if n > 1 signed (12e8..12ed): s =
/// ctor 0e42(local -0x16, DGROUP:0x15bf) (12f4..0302), FUN_1098_0716(s)
/// via push cs/call (0305..030e), dtor 0f3c(local -0x16, 2)
/// (0311..031d); FUN_1098_0d44(arg) via push cs/call (0e25..0e2f);
/// spill skipped; pop di/si; retf (0dd..0ec). The __try HANDLER block
/// (0x133a..0x13dc) is unreachable from this flow — the 11b0 exception
/// machinery lands there; ported as FUN_1098_12c9_handler.
pub fn FUN_1098_12c9(env: &mut dyn Seg1098Host, arg: Far, n: u32) {
    env.stack_check_1000_4106(0x32);
    env.try_install_11b0_0000(SEG_1098, 0x12af);
    if (n as i32) > 1 {
        let s = env.local(-0x16);
        let _ = env.string_ctor_1108_0e42(s, Far { off: 0x15bf, seg: DGROUP_SEG });
        FUN_1098_0716(env, 0); // the far arg is s's address (push cs/call)
        env.string_dtor_1108_0f3c(s, 2);
    }
    FUN_1098_0d44(env, arg);
}

/// `FUN_1098_12c9_handler(at, arg)` — asm `0x133a..0x13dc`: the
/// dispatcher's __try handler block, entered only via the 11b0 exception
/// dispatch (not modeled); `at` is the handler-block entry offset.
/// Arms (each with the saved far arg): 0x133a → FUN_1098_1445;
/// 0x134e → FUN_1098_158f; 0x1360 → FUN_1098_166c; 0x1372 →
/// FUN_1098_1804; 0x1384 → api 0x54c(word[es:arg+1], DGROUP:0x15f3)
/// (0x384..0x398), frame pop 11b0:1921(0, 0) (0x39b..0x3a5),
/// FUN_1098_1b12 (0x3a8..0x3b3); 0x13ba → fatal 10e0:1a6d(DGROUP:0x1625)
/// (0x3ba..0x3c3), frame pop 11b0:1921 (0x3c6..0x3d0). The bare `jmp
/// 0x13d3` slots (0x134b, 0x135e, 0x1370, 0x1382, 0x13b8) are empty
/// arms. Common tail: try exit 11b0:20b2 (0x13d3..0x13d8).
pub fn FUN_1098_12c9_handler(env: &mut dyn Seg1098Host, at: u16, arg: Far) {
    match at {
        0x133a => FUN_1098_1445(env),
        0x134e => FUN_1098_158f(env),
        0x1360 => FUN_1098_166c(env, arg),
        0x1372 => FUN_1098_1804(env, arg),
        0x1384 => {
            let w = env.get_word(Far { off: arg.off.wrapping_add(1), seg: arg.seg });
            env.api_0x54c(w, Far { off: 0x15f3, seg: DGROUP_SEG });
            env.frame_pop_11b0_1921(0, 0);
            FUN_1098_1b12(env);
        }
        0x13ba => {
            env.fatal_10e0_1a6d_1arg(Far { off: 0x1625, seg: DGROUP_SEG });
            env.frame_pop_11b0_1921(0, 0);
        }
        _ => {}
    }
    env.try_exit_11b0_20b2();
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
    /// byte reads for the 1786/1862/1962 buffer shifts
    fn get_byte(&self, p: Far) -> u8;

    /// `push 0 (dword); push elem far; lcall 11b0:030b` → ax — the 00ad
    /// teardown loop's trace (0x0ff).
    fn trace_11b0_030b(&mut self, zero: u32, obj: Far) -> u16;
    /// `push 3; push elem far; lcall es:[bx]` — element vtable slot 0 with
    /// word 3 (0x124@00ad).
    fn vcall_w3_slot0(&mut self, this: Far);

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
    /// `mov ax,0xffff(→1128|scope-table); mov bx,0xffff(→scope); lcall
    /// 11b0:0000` — __try install. ax is the seg selector (00ad: t2=0) or
    /// the try-scope table offset (053a 0x4f2, 0ff8 0xfb0, 1345 0xfb0,
    /// 00ad 0x0); event-only.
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
    /// `push 0; push this far; lcall 1078:0000` — list base dtor
    /// (16ea@166f).
    fn list_dtor_1078_0000(&mut self, this: Far, flag: u16);
    /// `push 2; push sub far; lcall 10d8:0039` — the +0x20 sub-object
    /// dtor (12f0@1288).
    fn sub_dtor_10d8_0039(&mut self, this: Far, mode: u16);

    // ---- string class (landed twins crate::seg1108; the 053a trio) ----
    /// `push src far; push dst far; lcall 1108:0e42` → dx:ax
    /// (063f@060c, 06f8@06cb, 10fd@10ca, 11b6@1189).
    fn string_ctor_1108_0e42(&mut self, dst: Far, src: Far) -> Far;
    /// `push src far; push dst far; lcall 1108:0fa8` — copy/assign
    /// (0567@053a, 058f).
    fn string_copy_1108_0fa8(&mut self, dst: Far, src: Far);
    /// `push src far; push dst far; lcall 1108:1486` → dx:ax — concat
    /// (057f@053a).
    fn string_concat_1108_1486(&mut self, dst: Far, src: Far) -> Far;
    /// `push 2; push this far; lcall 1108:0f3c` (05ab@053a, 066a@060c,
    /// 0729@06cb, 1069@0ff8, 1128@10ca, 11e7@1189).
    fn string_dtor_1108_0f3c(&mut self, this: Far, mode: u16);
    /// `push src far; push dst far; lcall 1108:10a6` — string assign
    /// (139d@1345).
    fn string_assign_1108_10a6(&mut self, dst: Far, src: Far);

    // ---- RefArray / far-vector dispatch family (1020/10b8) ----
    /// `push key dword; push a far; lcall 1020:0b5b` → dx:ax — find by
    /// 32-bit key; 0039 folds dx:ax→eax and tests −1 (005f, 04e2, 0aeb).
    fn refarr_find_1020_b5b(&mut self, a: Far, key: u32) -> u32;
    /// `push 0; push this far; lcall 1020:07e8` — vector dispose
    /// (026d@0235, 0cf9@0cc1).
    fn refvec_dispose_1020_07e8(&mut self, this: Far, flag: u16);
    /// `push n dword; push a far; lcall 1020:0aa1` — resize to n
    /// (02a9@028e, 0402@03e8 (n=0), 0431@040e (n=count−1), 0d35@0d1a,
    /// 0ec1@0ea7, 0ef0@0ecd).
    fn refarr_resize_1020_aa1(&mut self, a: Far, n: u32);
    /// `push c dword; push b far; push a far; lcall 1020:09c9` —
    /// copy/insert family (02a9@02b5, 0d95@0d74).
    fn refarr_copy_1020_9c9(&mut self, a: Far, b: Far, c: u32);
    /// `push n dword; push this far; lcall 1020:075a` — ctor with count
    /// (0370@033a, 0e2f@0df9).
    fn refarr_ctor_1020_75a(&mut self, this: Far, n: u32);
    /// `push b far; push a far; lcall 1020:0841` (03b3@0396, 0e72@0e55).
    fn arr_1020_841(&mut self, a: Far, b: Far);
    /// `push b far; push a far; lcall 1020:090e` (03dc@03bf, 0e9b@0e7e).
    fn arr_1020_90e(&mut self, a: Far, b: Far);
    /// `push b far; push a far; lcall 1020:0c72` (045a@043d, 0f19@0efc).
    fn arr_1020_c72(&mut self, a: Far, b: Far);
    /// `push c dword; push b far; push a far; lcall 1020:0xcd2`
    /// (0487@0466, 0f46@0f25).
    fn arr_1020_cd2(&mut self, a: Far, b: Far, c: u32);
    /// `push b far; push a far; lcall 1020:0d30` (04b0@0493, 0f6f@0f52).
    fn arr_1020_d30(&mut self, a: Far, b: Far);
    /// `push c dword; push a far; lcall 10b8:0f0e` — keyed store into a
    /// RefArray (0d65@0d41).
    fn refstore_10b8_f0e(&mut self, a: Far, c: u32);
    /// `push 0 (dword); push b word; push a far; push w word; lcall
    /// 10b8:07a5` — menu pick with the DGROUP:0x4f44/46 pair base
    /// (1546@1526).
    fn menu_pick_10b8_7a5(&mut self, a: Far, b: u16, w: u16, zero: u32);

    // ---- field-table engine (1030) ----
    /// `push 0 (dword); push name far; push id; push this far; lcall
    /// 1030:0dcf` — register (id, name) (137b@1345).
    fn ftable_register_1030_dcf(&mut self, zero: u32, name: Far, id: u16, this: Far);
    /// `lcall 1030:0f37` → dx:ax — find the registered record
    /// (1389, 13de@1345).
    fn ftable_find_1030_f37(&mut self, this: Far) -> Far;
    /// `lcall 1030:0e5e` → ax — registered count (13ab, 1436@1345).
    fn ftable_count_1030_e5e(&mut self, this: Far) -> u16;
    /// `push 0; push this far; lcall 1030:0d36` — clear (1300@1288).
    fn ftable_clear_1030_d36(&mut self, this: Far, flag: u16);
    /// `lcall 1030:0da3` — one far arg, finish (146a@1345).
    fn ftable_done_1030_da3(&mut self, this: Far);

    /// `push 0; push this far; lcall 10e0:191a` — base-class teardown
    /// (08f3@088f).
    fn base_teardown_10e0_191a(&mut self, this: Far, flag: u16);

    // ---- element vtable (the 120c-built class, vtable 0x1641) ----
    /// `les bx,elem; les bx,es:[bx]; lcall es:[bx+4]` with pushes (word 0,
    /// dword 0x46646e73, word idx) — (elem, magic, idx, 0) (0841).
    fn vcall_elem_register(&mut self, elem: Far, idx: u16);
    /// `les bx,obj; les bx,es:[bx]; lcall es:[bx+4]` with one far arg —
    /// the RefArray/+0x20 sub-object virtual dtor slot (08d0@088f with
    /// this+6, 12c9@1288 with this+0x20).
    fn vcall_slot4(&mut self, obj: Far);
    /// `les bx,vec; les bx,es:[bx]; lcall es:[bx+8]` with one far arg —
    /// the FILEARR grow virtual (19b0@1962, 1a79@1a49).
    fn vcall_grow_slot8(&mut self, obj: Far);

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
    fn fatal_10e0_1a6d_1arg(&mut self, _msg: Far) {}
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
    fn api_0x54c(&mut self, _w: u16, _msg: Far) {}
    fn frame_pop_11b0_1921(&mut self, _zero: u32, _zero2: u16) {}
    fn try_exit_11b0_20b2(&mut self) {}
    fn api_0x538(&mut self, _buf: Far, _a: Far, _b: Far, _c: Far) {}
    fn api_0x560(&mut self, _a: Far, _b: Far) -> Far {
        Far::NULL
    }
    fn vcall_w3_slot0(&mut self, _this: Far) {}
    fn vcall_w3_slot14(&mut self, _this: Far) {}
    fn vcall_far_slot20(&mut self, _this: Far, _other: Far) {}
    fn vcall_slot24(&mut self, _this: Far) {}
    fn set_movie_1030_035c(&mut self, _obj: Far) -> u16 {
        0
    }
    fn movie_name_1030_16c8(&mut self, _obj: Far, _w: u16, _name: Far) {}
    fn fobj_buf_1028_0dcb(&mut self, _this: Far, _buf: Far) {}
    fn scene_build2_1138_0db2(&mut self, _this: Far) {}
    fn fobj_show_1028_9cb(&mut self, _this: Far, _flag: u16) {}
    fn poll_begin_1190_3e4(&mut self) -> u8 {
        0
    }
    fn poll_mark_1190_3fc(&mut self) {}
    fn poll_end_1190_41f(&mut self) {}
    fn string_copy_1108_0fa8(&mut self, _dst: Far, _src: Far) {}
    fn string_concat_1108_1486(&mut self, _dst: Far, _src: Far) -> Far {
        Far::NULL
    }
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
    fn get_byte(&self, p: Far) -> u8 {
        Seg1098Host::get_byte(self, p)
    }
    fn trace_11b0_030b(&mut self, _zero: u32, _obj: Far) -> u16 {
        0
    }
    fn vcall_w3_slot0(&mut self, _this: Far) {}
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
    fn list_dtor_1078_0000(&mut self, _this: Far, _flag: u16) {}
    fn sub_dtor_10d8_0039(&mut self, _this: Far, _mode: u16) {}
    fn string_ctor_1108_0e42(&mut self, _dst: Far, _src: Far) -> Far {
        Far::NULL
    }
    fn string_copy_1108_0fa8(&mut self, _dst: Far, _src: Far) {}
    fn string_concat_1108_1486(&mut self, _dst: Far, _src: Far) -> Far {
        Far::NULL
    }
    fn string_dtor_1108_0f3c(&mut self, _this: Far, _mode: u16) {}
    fn string_assign_1108_10a6(&mut self, _dst: Far, _src: Far) {}
    fn refarr_find_1020_b5b(&mut self, _a: Far, _key: u32) -> u32 {
        0xffff_ffff
    }
    fn refvec_dispose_1020_07e8(&mut self, _this: Far, _flag: u16) {}
    fn refarr_resize_1020_aa1(&mut self, _a: Far, _n: u32) {}
    fn refarr_copy_1020_9c9(&mut self, _a: Far, _b: Far, _c: u32) {}
    fn refarr_ctor_1020_75a(&mut self, _this: Far, _n: u32) {}
    fn arr_1020_841(&mut self, _a: Far, _b: Far) {}
    fn arr_1020_90e(&mut self, _a: Far, _b: Far) {}
    fn arr_1020_c72(&mut self, _a: Far, _b: Far) {}
    fn arr_1020_cd2(&mut self, _a: Far, _b: Far, _c: u32) {}
    fn arr_1020_d30(&mut self, _a: Far, _b: Far) {}
    fn refstore_10b8_f0e(&mut self, _a: Far, _c: u32) {}
    fn menu_pick_10b8_7a5(&mut self, _a: Far, _b: u16, _w: u16, _zero: u32) {}
    fn ftable_register_1030_dcf(&mut self, _zero: u32, _name: Far, _id: u16, _this: Far) {}
    fn ftable_find_1030_f37(&mut self, _this: Far) -> Far {
        Far::NULL
    }
    fn ftable_count_1030_e5e(&mut self, _this: Far) -> u16 {
        0
    }
    fn ftable_clear_1030_d36(&mut self, _this: Far, _flag: u16) {}
    fn ftable_done_1030_da3(&mut self, _this: Far) {}
    fn base_teardown_10e0_191a(&mut self, _this: Far, _flag: u16) {}
    fn vcall_slot4(&mut self, _obj: Far) {}
    fn vcall_grow_slot8(&mut self, _obj: Far) {}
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

/// `FUN_1128_0914(this, idx)` → dx:ax — asm `0x0914..0x094b`: stack check 4;
/// eax = movsx word[bp+0xa] (0926..092d); 10b8:0ec1(far(this+6), eax
/// dword), the dx:ax result is the function's return (consumed by 0968's
/// search loop, asm 0999..099c).
pub fn FUN_1128_0914(env: &mut dyn Seg1128Host, this: Far, idx: u16) -> Far {
    env.stack_check_1000_4106(4);
    let arr = Far { off: this.off.wrapping_add(6), seg: this.seg };
    env.refarr_load_10b8_0ec1(arr, idx as i16 as i32 as u32)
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

/// `FUN_1128_1586(this, idx)` → dx:ax — asm `0x1586..0x15bd`: stack check 4;
/// eax = movsx word[bp+0xa]; 10b8:0ec1(far(this+0x20), eax), the dx:ax
/// result is the function's return (consumed by 1482's find loop, asm
/// 14d5..14d8).
pub fn FUN_1128_1586(env: &mut dyn Seg1128Host, this: Far, idx: u16) -> Far {
    env.stack_check_1000_4106(4);
    let arr = Far { off: this.off.wrapping_add(0x20), seg: this.seg };
    env.refarr_load_10b8_0ec1(arr, idx as i16 as i32 as u32)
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
// seg-1128 wave-34 unemitted ports (census 0x0000..0x1b23)
// =====================================================================

/// `FUN_1128_0000()` — asm `0x0000..0x0014`: bare stack probe (ax=0) and
/// retf. Stub per asm.
pub fn FUN_1128_0000(env: &mut dyn Seg1128Host) {
    env.stack_check_1000_4106(0);
}

/// `FUN_1128_0039(a, key)` → al — asm `0x0039..0x0084`: stack check 4;
/// key dword → local; 1020:0b5b(a, key) → dx:ax; folded to eax via
/// `shl eax,0x10; shrd eax,edx,0x10` (0064..006d); al = (eax != −1)
/// (0070..007d).
pub fn FUN_1128_0039(env: &mut dyn Seg1128Host, a: Far, key: u32) -> u8 {
    env.stack_check_1000_4106(4);
    let r = env.refarr_find_1020_b5b(a, key);
    (r != 0xffff_ffff) as u8
}

/// `FUN_1128_0084(a, key)` — asm `0x0084..0x00ad`: stack check 0;
/// 1020:0b5b(a, key dword), result discarded (0095..00a6).
pub fn FUN_1128_0084(env: &mut dyn Seg1128Host, a: Far, key: u32) {
    env.stack_check_1000_4106(0);
    let _ = env.refarr_find_1020_b5b(a, key);
}

/// `FUN_1128_00ad(this)` — asm `0x00ad..0x015d`: the list-teardown loop.
/// Stack check 0x26; try install (ax→1128, scope 0x23) (00bf..00ca); for
/// i = 0..dword[es:this+4] (0135..0141): elem = dword[es:far[this+8] +
/// i*4] (00d4..00ea); if elem != 0 (00f0): trace 11b0:030b(0, elem) →
/// tally += ax, vtable slot 0 (elem, 3) (00f7..012a); end:
/// dword[es:this+4] = 0 (0143..014e); spill skipped. 0x0b39 is its
/// byte-twin (only the try scope differs: 0xaaf).
pub fn FUN_1128_00ad(env: &mut dyn Seg1128Host, this: Far) {
    env.stack_check_1000_4106(0x26);
    env.try_install_11b0_0000(SEG_1128, 0x0023);
    let count = env.get_dword(Far { off: this.off.wrapping_add(4), seg: this.seg });
    let base = unpack(env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }));
    let mut i: u32 = 0;
    while i < count {
        let elem = unpack(env.get_dword(Far {
            off: base.off.wrapping_add((i.wrapping_mul(4)) as u16),
            seg: base.seg,
        }));
        if !null(elem) {
            let n = env.trace_11b0_030b(0, elem);
            env.tally_add(n as i32);
            env.vcall_w3_slot0(elem);
        }
        i += 1;
    }
    env.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0);
}

/// `FUN_1128_015d(dst, src)` → dx:ax — asm `0x015d..0x0235`: RefArray
/// assign. Stack check 4; push si; if src != dst (dword, 0170..0178): if
/// dword[es:src+0xc] > dword[es:dst+0xc] (017c..018c): dword[dst+0xc] =
/// dword[src+0xc] (018e..019d); free 1000:3f8a(far[dst+8]) (019e..01ae);
/// buf = malloc 1000:4080(word[dst+0xc]*4 — `shl ax,2`) (01b1..01c1);
/// far[dst+8] = buf (01c4..01ce); dword[dst+4] = dword[src+4]
/// (01cf..01de); for i = 0..dword[dst+4]: dword[dst-arr + i*4] =
/// dword[src-arr + i*4] (01e9..0225); returns dx:ax = dst (0227..0235).
pub fn FUN_1128_015d(env: &mut dyn Seg1128Host, dst: Far, src: Far) -> Far {
    env.stack_check_1000_4106(4);
    if key(src) != key(dst) {
        let src_alloc = env.get_dword(Far { off: src.off.wrapping_add(0xc), seg: src.seg });
        let dst_alloc_off = Far { off: dst.off.wrapping_add(0xc), seg: dst.seg };
        if src_alloc > env.get_dword(dst_alloc_off) {
            env.put_dword(dst_alloc_off, src_alloc);
            env.free_1000_3f8a(unpack(env.get_dword(Far {
                off: dst.off.wrapping_add(8),
                seg: dst.seg,
            })));
            let buf = env.malloc_1000_4080((src_alloc as u16).wrapping_mul(4));
            env.put_dword(
                Far { off: dst.off.wrapping_add(8), seg: dst.seg },
                pack(buf),
            );
        }
    }
    let count_off = Far { off: dst.off.wrapping_add(4), seg: dst.seg };
    env.put_dword(
        count_off,
        env.get_dword(Far { off: src.off.wrapping_add(4), seg: src.seg }),
    );
    let count = env.get_dword(count_off);
    let darr = unpack(env.get_dword(Far { off: dst.off.wrapping_add(8), seg: dst.seg }));
    let sarr = unpack(env.get_dword(Far { off: src.off.wrapping_add(8), seg: src.seg }));
    let mut i: u32 = 0;
    while i < count {
        let e = env.get_dword(Far {
            off: sarr.off.wrapping_add((i.wrapping_mul(4)) as u16),
            seg: sarr.seg,
        });
        env.put_dword(
            Far {
                off: darr.off.wrapping_add((i.wrapping_mul(4)) as u16),
                seg: darr.seg,
            },
            e,
        );
        i += 1;
    }
    dst
}

/// `FUN_1128_0235(this, mode)` — asm `0x0235..0x028e`: the 0x2023-class
/// (vptr → 1120:0x201b) vector dtor. Stack check 0; si = mode (0247);
/// tally −1 (024a); if this != 0 (0250): stamp vptr word[this+2] = 0x1120
/// (INTERNAL 1120:0x201b), tag 0x2023 @+0 (0257..0264); 1020:07e8(this, 0)
/// (0265..0272); if mode&1: free 1000:3f8a(this) (0275..0286). 0x0cc1 is
/// the NAMER-class sibling (same body, vptr/tag 0x1128:0x9d6/0x9de).
pub fn FUN_1128_0235(env: &mut dyn Seg1128Host, this: Far, mode: u16) {
    env.stack_check_1000_4106(0);
    env.tally_add(-1);
    if !null(this) {
        env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, classes::REFVEC_VTBL_SEG);
        env.put_word(this, classes::REFVEC_TAG);
        env.refvec_dispose_1020_07e8(this, 0);
        if mode & 1 != 0 {
            env.free_1000_3f8a(this);
        }
    }
}

/// `FUN_1128_028e(a, n)` — asm `0x028e..0x02b5`: stack check 0;
/// 1020:0aa1(a, n dword) (029f..02ae).
pub fn FUN_1128_028e(env: &mut dyn Seg1128Host, a: Far, n: u32) {
    env.stack_check_1000_4106(0);
    env.refarr_resize_1020_aa1(a, n);
}

/// `FUN_1128_02b5(a, b, c)` — asm `0x02b5..0x02e2`: stack check 0;
/// 1020:09c9(a far, b far, c dword) (029f..02db → 02c6..02db).
pub fn FUN_1128_02b5(env: &mut dyn Seg1128Host, a: Far, b: Far, c: u32) {
    env.stack_check_1000_4106(0);
    env.refarr_copy_1020_9c9(a, b, c);
}

/// `FUN_1128_02e2(this)` → dx:ax — asm `0x02e2..0x033a`: the 0x2023-class
/// self-alloc ctor. Stack check 0; if this == NULL (02f3): this =
/// alloc(0x10) stored back through the caller's [bp+6/8] slot (02fa..0307),
/// both-zero → common tail; arrbase ctor 1020:06cc(this) (030e..0319);
/// stamp vptr word = 0x1120 (INTERNAL 1120:0x201b), tag 0x2023 @+0
/// (031c..0329); tally +1 (common tail 032a, runs on the alloc-fail path
/// too — 0da1 law); returns dx:ax = this.
pub fn FUN_1128_02e2(env: &mut dyn Seg1128Host, this: Far) -> Far {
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
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, classes::REFVEC_VTBL_SEG);
    env.put_word(this, classes::REFVEC_TAG);
    env.tally_add(1);
    this
}

/// `FUN_1128_033a(this, n)` → dx:ax — asm `0x033a..0x0396`: 02e2's twin
/// with 1020:075a(this, n dword) as the base ctor (0366..0375).
pub fn FUN_1128_033a(env: &mut dyn Seg1128Host, this: Far, n: u32) -> Far {
    env.stack_check_1000_4106(0);
    let mut this = this;
    if null(this) {
        this = env.alloc_1000_402a(0x10);
        if null(this) {
            env.tally_add(1);
            return this;
        }
    }
    env.refarr_ctor_1020_75a(this, n);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, classes::REFVEC_VTBL_SEG);
    env.put_word(this, classes::REFVEC_TAG);
    env.tally_add(1);
    this
}

/// `FUN_1128_0396(a, b)` — asm `0x0396..0x03bf`: stack check 0;
/// 1020:0841(a far, b far) (03a7..03b8).
pub fn FUN_1128_0396(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    env.stack_check_1000_4106(0);
    env.arr_1020_841(a, b);
}

/// `FUN_1128_03bf(a, b)` — asm `0x03bf..0x03e8`: stack check 0;
/// 1020:090e(a far, b far) (03d0..03e1).
pub fn FUN_1128_03bf(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    env.stack_check_1000_4106(0);
    env.arr_1020_90e(a, b);
}

/// `FUN_1128_03e8(a, b)` — asm `0x03e8..0x040e`: stack check 0;
/// 1020:0aa1(a far, b far, 0 dword) (03f9..0407).
pub fn FUN_1128_03e8(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    env.stack_check_1000_4106(0);
    let _ = b;
    env.refarr_resize_1020_aa1(a, 0);
}

/// `FUN_1128_040e(a, b)` — asm `0x040e..0x043d`: stack check 0; n =
/// dword[es:a+4] − 1 (041f..0429); 1020:0aa1(a, b, n) (042b..0436).
pub fn FUN_1128_040e(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    env.stack_check_1000_4106(0);
    let n = env
        .get_dword(Far { off: a.off.wrapping_add(4), seg: a.seg })
        .wrapping_sub(1);
    let _ = b;
    env.refarr_resize_1020_aa1(a, n);
}

/// `FUN_1128_043d(a, b)` — asm `0x043d..0x0466`: stack check 0;
/// 1020:0c72(a far, b far) (044e..045f).
pub fn FUN_1128_043d(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    env.stack_check_1000_4106(0);
    env.arr_1020_c72(a, b);
}

/// `FUN_1128_0466(a, b, c)` — asm `0x0466..0x0493`: stack check 0;
/// 1020:0cd2(a far, b far, c dword) (0477..048c).
pub fn FUN_1128_0466(env: &mut dyn Seg1128Host, a: Far, b: Far, c: u32) {
    env.stack_check_1000_4106(0);
    env.arr_1020_cd2(a, b, c);
}

/// `FUN_1128_0493(a, b)` — asm `0x0493..0x04bc`: stack check 0;
/// 1020:0d30(a far, b far) (04a4..04b5).
pub fn FUN_1128_0493(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    env.stack_check_1000_4106(0);
    env.arr_1020_d30(a, b);
}

/// `FUN_1128_04bc(a, key)` — asm `0x04bc..0x04f0`: stack check 4;
/// 1020:0b5b(a, key dword), result discarded (04ce..04e7). The census
/// range extends to 0x0539 but 0x04f1..0x0539 is DATA — the try-scope
/// table + import stubs (fixups → 1018:2908/0x294a, k5 self-offsets
/// 0x4f2/0x500/0x50e) — classified, not ported; it backs the scopes of
/// the 053a/060c/06cb/0ff8/10ca/1189 string bodies.
pub fn FUN_1128_04bc(env: &mut dyn Seg1128Host, a: Far, key: u32) {
    env.stack_check_1000_4106(4);
    let _ = env.refarr_find_1020_b5b(a, key);
}

/// `FUN_1128_053a(dst, s2, s3)` → dx:ax — asm `0x053a..0x05cf`: 0048's
/// byte-twin (only the try frame differs: ax→1128:0x4f2, scope 0x51c).
/// Stack check 0x2e; s = copy 0fa8(local -0x12, s2) (055c..056c); r =
/// concat 1486(s, s3) (0574..0584); copy 0fa8(dst, r) (0587..0594); dtor
/// 0f3c(local -0x12, 2), dst parked (05a2..05b0); residue dword/spill
/// skipped; parked pops → returns dst (05c7..05cf).
pub fn FUN_1128_053a(env: &mut dyn Seg1128Host, dst: Far, s2: Far, s3: Far) -> Far {
    env.stack_check_1000_4106(0x2e);
    env.try_install_11b0_0000(0x4f2, 0x051c);
    let s = env.local(-0x12);
    env.string_copy_1108_0fa8(s, s2);
    let r = env.string_concat_1108_1486(s, s3);
    env.string_copy_1108_0fa8(dst, r);
    env.string_dtor_1108_0f3c(s, 2);
    dst
}

/// `FUN_1128_060c(dst, src)` → dx:ax — asm `0x060c..0x068e`: 011a's twin
/// (try ax 0x4f2, scope 0x5f6). r = ctor 0e42(local -0x12, src)
/// (062e..0644); FUN_1128_053a(dst, r, <residue NULL>) via 2-arg `push
/// cs; call 0x53a` (0647..0653); dtor 0f3c(local -0x12, 2) (0661..066f);
/// returns dst (0686..068e).
pub fn FUN_1128_060c(env: &mut dyn Seg1128Host, dst: Far, src: Far) -> Far {
    env.stack_check_1000_4106(0x2e);
    env.try_install_11b0_0000(0x4f2, 0x05f6);
    let s = env.local(-0x12);
    let r = env.string_ctor_1108_0e42(s, src);
    FUN_1128_053a(env, dst, r, Far::NULL);
    env.string_dtor_1108_0f3c(s, 2);
    dst
}

/// `FUN_1128_06cb(dst, s2, s3)` → dx:ax — asm `0x06cb..0x074d`: 01d9's
/// twin (try ax 0x4f2, scope 0x6b5). r = ctor 0e42(local -0x12, s3)
/// (06ed..06fd); FUN_1128_053a(dst, r, s2) via full 3-arg call
/// (0700..0712); dtor 0f3c(local -0x12, 2) (0720..072e); returns dst
/// (0745..074d).
pub fn FUN_1128_06cb(env: &mut dyn Seg1128Host, dst: Far, s2: Far, s3: Far) -> Far {
    env.stack_check_1000_4106(0x2e);
    env.try_install_11b0_0000(0x4f2, 0x06b5);
    let s = env.local(-0x12);
    let r = env.string_ctor_1108_0e42(s, s3);
    FUN_1128_053a(env, dst, r, s2);
    env.string_dtor_1108_0f3c(s, 2);
    dst
}

/// `FUN_1128_088f(this, mode)` — asm `0x088f..0x0913`: the 0772 sibling
/// dtor (SHOWLIST class). Stack check 0; si = mode (08a1); tally −1
/// (08a4); if this != 0 (08aa): stamp vptr word = 0x1128 (INTERNAL
/// 0xa38), tag 0xa40 @+0 (08b1..08be); vtable slot +4 of the far object
/// at this+6 with (this+6 far) — the list's virtual dtor (08bf..08d4);
/// FUN_1128_0cc1(this+6 far, 2) via lcall 1128:0xcc1 (08d7..08e8); base
/// teardown 10e0:191a(this, 0) (08eb..08f8); if mode&1: free 1000:3f8a
/// (this) (08fb..090c).
pub fn FUN_1128_088f(env: &mut dyn Seg1128Host, this: Far, mode: u16) {
    env.stack_check_1000_4106(0);
    env.tally_add(-1);
    if !null(this) {
        env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1128);
        env.put_word(this, classes::SHOWLIST_TAG);
        let list = Far { off: this.off.wrapping_add(6), seg: this.seg };
        env.vcall_slot4(list);
        FUN_1128_0cc1(env, list, 2);
        env.base_teardown_10e0_191a(this, 0);
        if mode & 1 != 0 {
            env.free_1000_3f8a(this);
        }
    }
}

/// `FUN_1128_0968(this, id)` → dx:ax — asm `0x0968..0x09d5`: subtree
/// search by id. Stack check 8; push si/di; di = id (097c); found = 0
/// (097f); si = 0 (0987); while word[this+4] > si signed (09be..09c5):
/// elem = FUN_1128_0914(this, si) via push cs/call (098b..0996); if elem
/// != 0 (09b4): found = lcall 1128:0x1482(elem, di) — same-segment far
/// call (099f..09ab); if found != 0 → break (09b4..09bb); else si++.
/// Returns found (0 if none) (09c7..09d5).
pub fn FUN_1128_0968(env: &mut dyn Seg1128Host, this: Far, id: u16) -> Far {
    env.stack_check_1000_4106(8);
    let mut found = Far::NULL;
    let mut si: u16 = 0;
    loop {
        let count = env.get_word(Far { off: this.off.wrapping_add(4), seg: this.seg });
        if (count as i16) <= (si as i16) {
            break;
        }
        let elem = FUN_1128_0914(env, this, si);
        if !null(elem) {
            found = FUN_1128_1482(env, elem, id);
            if !null(found) {
                break;
            }
        }
        si = si.wrapping_add(1);
    }
    found
}

/// `FUN_1128_0a8c()` — asm `0x0a8c..0x0aa0`: bare stack probe and retf.
/// Stub per asm.
pub fn FUN_1128_0a8c(env: &mut dyn Seg1128Host) {
    env.stack_check_1000_4106(0);
}

/// `FUN_1128_0ac5(a, key)` → al — asm `0x0ac5..0x0b10`: byte-identical to
/// 0039 (diff-checked wave-34); alias port.
pub fn FUN_1128_0ac5(env: &mut dyn Seg1128Host, a: Far, key: u32) -> u8 {
    FUN_1128_0039(env, a, key)
}

/// `FUN_1128_0b10(a, key)` — asm `0x0b10..0x0b39`: byte-identical to 0084
/// (diff-checked wave-34); alias port.
pub fn FUN_1128_0b10(env: &mut dyn Seg1128Host, a: Far, key: u32) {
    FUN_1128_0084(env, a, key)
}

/// `FUN_1128_0b39(this)` — asm `0x0b39..0x0be8`: 00ad's byte-twin (only
/// the try scope differs: 0xaaf; event-only, invisible in the model);
/// alias port.
pub fn FUN_1128_0b39(env: &mut dyn Seg1128Host, this: Far) {
    FUN_1128_00ad(env, this)
}

/// `FUN_1128_0be9(dst, src)` → dx:ax — asm `0x0be9..0x0cc0`: byte-identical
/// to 015d (diff-checked wave-34); alias port.
pub fn FUN_1128_0be9(env: &mut dyn Seg1128Host, dst: Far, src: Far) -> Far {
    FUN_1128_015d(env, dst, src)
}

/// `FUN_1128_0cc1(this, mode)` — asm `0x0cc1..0x0d19`: the NAMER-class
/// (0x9d6/0x9de) vector dtor — 0235's sibling with the 1128 vptr. Stack
/// check 0; si = mode (0cd3); tally −1 (0cd6); if this != 0: stamp vptr
/// word = 0x1128 (INTERNAL 0x9d6), tag 0x9de @+0 (0ce3..0cf0);
/// 1020:07e8(this, 0) (0cf1..0cfe); if mode&1: free (0d01..0d12).
pub fn FUN_1128_0cc1(env: &mut dyn Seg1128Host, this: Far, mode: u16) {
    env.stack_check_1000_4106(0);
    env.tally_add(-1);
    if !null(this) {
        env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1128);
        env.put_word(this, classes::NAMER_TAG);
        env.refvec_dispose_1020_07e8(this, 0);
        if mode & 1 != 0 {
            env.free_1000_3f8a(this);
        }
    }
}

/// `FUN_1128_0d1a(a, n)` — asm `0x0d1a..0x0d40`: byte-identical to 028e
/// (diff-checked wave-34); alias port.
pub fn FUN_1128_0d1a(env: &mut dyn Seg1128Host, a: Far, n: u32) {
    FUN_1128_028e(env, a, n)
}

/// `FUN_1128_0d41(a, c)` — asm `0x0d41..0x0d73`: stack check 4; c dword →
/// local; 10b8:0f0e(a far, c dword) (0d5b..0d6a).
pub fn FUN_1128_0d41(env: &mut dyn Seg1128Host, a: Far, c: u32) {
    env.stack_check_1000_4106(4);
    env.refstore_10b8_f0e(a, c);
}

/// `FUN_1128_0d74(a, b, c)` — asm `0x0d74..0x0da0`: byte-identical to 02b5
/// (diff-checked wave-34); alias port.
pub fn FUN_1128_0d74(env: &mut dyn Seg1128Host, a: Far, b: Far, c: u32) {
    FUN_1128_02b5(env, a, b, c)
}

/// `FUN_1128_0df9(this, n)` → dx:ax — asm `0x0df9..0x0e54`: the NAMER
/// self-alloc ctor with count (033a's sibling, 1020:075a base ctor,
/// vptr/tag 0x1128:0x9d6/0x9de; tally +1 common tail).
pub fn FUN_1128_0df9(env: &mut dyn Seg1128Host, this: Far, n: u32) -> Far {
    env.stack_check_1000_4106(0);
    let mut this = this;
    if null(this) {
        this = env.alloc_1000_402a(0x10);
        if null(this) {
            env.tally_add(1);
            return this;
        }
    }
    env.refarr_ctor_1020_75a(this, n);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1128);
    env.put_word(this, classes::NAMER_TAG);
    env.tally_add(1);
    this
}

/// `FUN_1128_0e55(a, b)` — asm `0x0e55..0x0e7d`: byte-identical to 0396
/// (diff-checked wave-34); alias port.
pub fn FUN_1128_0e55(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    FUN_1128_0396(env, a, b)
}

/// `FUN_1128_0e7e(a, b)` — asm `0x0e7e..0x0ea6`: byte-identical to 03bf
/// (diff-checked wave-34); alias port.
pub fn FUN_1128_0e7e(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    FUN_1128_03bf(env, a, b)
}

/// `FUN_1128_0ea7(a, b)` — asm `0x0ea7..0x0ecc`: byte-identical to 03e8
/// (diff-checked wave-34); alias port.
pub fn FUN_1128_0ea7(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    FUN_1128_03e8(env, a, b)
}

/// `FUN_1128_0ecd(a, b)` — asm `0x0ecd..0x0efb`: byte-identical to 040e
/// (diff-checked wave-34); alias port.
pub fn FUN_1128_0ecd(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    FUN_1128_040e(env, a, b)
}

/// `FUN_1128_0efc(a, b)` — asm `0x0efc..0x0f24`: byte-identical to 043d
/// (diff-checked wave-34); alias port.
pub fn FUN_1128_0efc(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    FUN_1128_043d(env, a, b)
}

/// `FUN_1128_0f25(a, b, c)` — asm `0x0f25..0x0f51`: byte-identical to 0466
/// (diff-checked wave-34); alias port.
pub fn FUN_1128_0f25(env: &mut dyn Seg1128Host, a: Far, b: Far, c: u32) {
    FUN_1128_0466(env, a, b, c)
}

/// `FUN_1128_0f52(a, b)` — asm `0x0f52..0x0f7a`: byte-identical to 0493
/// (diff-checked wave-34); alias port.
pub fn FUN_1128_0f52(env: &mut dyn Seg1128Host, a: Far, b: Far) {
    FUN_1128_0493(env, a, b)
}

/// `FUN_1128_0f7b(a, key)` — asm `0x0f7b..0x0faf`: byte-identical to
/// 04bc's code (04bc's census range additionally carries the 0x4f1..0x539
/// data tail); alias port.
pub fn FUN_1128_0f7b(env: &mut dyn Seg1128Host, a: Far, key: u32) {
    FUN_1128_04bc(env, a, key)
}

/// `FUN_1128_0ff8(dst, s2, s3)` → dx:ax — asm `0x0ff8..0x108d`: 053a's
/// byte-twin (try ax 0xfb0, scope 0xfda); alias port.
pub fn FUN_1128_0ff8(env: &mut dyn Seg1128Host, dst: Far, s2: Far, s3: Far) -> Far {
    FUN_1128_053a(env, dst, s2, s3)
}

/// `FUN_1128_10ca(dst, src)` → dx:ax — asm `0x10ca..0x1188`: 060c's
/// byte-twin (try ax 0xfb0, scope 0x10b4); alias port.
pub fn FUN_1128_10ca(env: &mut dyn Seg1128Host, dst: Far, src: Far) -> Far {
    FUN_1128_060c(env, dst, src)
}

/// `FUN_1128_1189(dst, s2, s3)` → dx:ax — asm `0x1189..0x120c`: 06cb's
/// byte-twin (try ax 0xfb0, scope 0x1173); alias port.
pub fn FUN_1128_1189(env: &mut dyn Seg1128Host, dst: Far, s2: Far, s3: Far) -> Far {
    FUN_1128_06cb(env, dst, s2, s3)
}

/// `FUN_1128_1288(this, mode)` — asm `0x1288..0x1320`: the ELEM dtor.
/// Stack check 0; si = mode (129a); tally −1 (129d); if this != 0: stamp
/// vptr word = 0x1128 (INTERNAL 0x1641), tag 0x1649 @+0 (12aa..12b7);
/// vtable slot +4 of the far object at this+0x20 (12b8..12cd);
/// FUN_1128_166f(this+0x30 far, 2) via lcall 1128:0x166f (12d0..12e1);
/// 10d8:0039(this+0x20 far, 2) (12e4..0x12f5); 1030:0d36(this, 0)
/// (0x12f8..0x1305); if mode&1: free (0x1308..0x1319).
pub fn FUN_1128_1288(env: &mut dyn Seg1128Host, this: Far, mode: u16) {
    env.stack_check_1000_4106(0);
    env.tally_add(-1);
    if !null(this) {
        env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1128);
        env.put_word(this, classes::ELEM_TAG);
        let sub = Far { off: this.off.wrapping_add(0x20), seg: this.seg };
        env.vcall_slot4(sub);
        FUN_1128_166f(env, Far { off: this.off.wrapping_add(0x30), seg: this.seg }, 2);
        env.sub_dtor_10d8_0039(sub, 2);
        env.ftable_clear_1030_d36(this, 0);
        if mode & 1 != 0 {
            env.free_1000_3f8a(this);
        }
    }
}

/// `FUN_1128_1345(this, id, name)` — asm `0x1345..0x1481`: the field-table
/// register+materialize. Stack check 0x2c; push si/di; di = id (1359); try
/// install (ax→1128:0xfb0, scope 0x132f); word[this+8] = id (1367..0136d);
/// 1030:0dcf(0 dword, name far, id, this far) (0x136e..0x1380); r = lcall
/// 1030:0f37(this) → dx:ax (0x1383..0x138e); 1108:10a6(this+0x0e far, r)
/// (0x1391..0x13a2); count = lcall 1030:0e5e(this) → word[this+0x1e]
/// (0x13a5..0x13b9); for si = 0..word[this+0x1e] (re-read, 0x1459..0x1460):
/// rec = alloc(0x10) (0x13bf..0x13cc); if ok: r2 = 1030:0f37(this)
/// (0x13d8..0x13e3), ctor 0e42(rec, r2) (0x13e6..0x13f3), tally −4
/// (0x13f6), rec → [bp-0x28] copy chain (0x404..0x417), cache register
/// 1020:095b(this+0x20 far, rec far) (0x418..0x142d), count2 = 1030:0e5e
/// (this) (0x430..0x143b), FILEARR push 1128:1a49(this+0x30 far,
/// ss:count2-word) (0x441..0x1455 — same-segment far call); end: 1030:0da3
/// (this) (0x464..0x146f); spill skipped; retf (0x472..0x1481).
pub fn FUN_1128_1345(env: &mut dyn Seg1128Host, this: Far, id: u16, name: Far) {
    env.stack_check_1000_4106(0x2c);
    env.try_install_11b0_0000(0xfb0, 0x132f);
    env.put_word(Far { off: this.off.wrapping_add(8), seg: this.seg }, id);
    env.ftable_register_1030_dcf(0, name, id, this);
    let r = env.ftable_find_1030_f37(this);
    env.string_assign_1108_10a6(
        Far { off: this.off.wrapping_add(0xe), seg: this.seg },
        r,
    );
    let count = env.ftable_count_1030_e5e(this);
    env.put_word(Far { off: this.off.wrapping_add(0x1e), seg: this.seg }, count);
    let mut si: u16 = 0;
    while si < env.get_word(Far { off: this.off.wrapping_add(0x1e), seg: this.seg }) {
        let rec = env.alloc_1000_402a(0x10);
        if !null(rec) {
            let r2 = env.ftable_find_1030_f37(this);
            let _ = env.string_ctor_1108_0e42(rec, r2);
            env.tally_add(-4);
            env.cache_register_1020_095b(
                Far { off: this.off.wrapping_add(0x20), seg: this.seg },
                rec,
            );
            let c = env.ftable_count_1030_e5e(this);
            let slot = env.local(-0x2e);
            env.put_word(slot, c);
            FUN_1128_1a49(
                env,
                Far { off: this.off.wrapping_add(0x30), seg: this.seg },
                slot,
            );
        }
        si = si.wrapping_add(1);
    }
    env.ftable_done_1030_da3(this);
}

/// `FUN_1128_1482(this, id)` → dx:ax — asm `0x1482..0x14f5`: find by id.
/// Stack check 4; push si/di; di = id (1496); found = 0 (1499); si = 0
/// (0x14a1); while word[this+0x1e] > si signed (0x14de..0x14e5): p =
/// FUN_1128_1821(this+0x30 far, movsx si dword) (0x4a5..0x4ba); if
/// word[es:p] == di (0x4c1..0x4c4): found = FUN_1128_1586(this, si) via
/// push cs/call (0x4c6..0x4d2); break (0x4db); else si++. Returns found
/// (0 if none) (0x4e7..0x4f5).
pub fn FUN_1128_1482(env: &mut dyn Seg1128Host, this: Far, id: u16) -> Far {
    env.stack_check_1000_4106(4);
    let mut found = Far::NULL;
    let mut si: u16 = 0;
    loop {
        let count = env.get_word(Far { off: this.off.wrapping_add(0x1e), seg: this.seg });
        if (count as i16) <= (si as i16) {
            break;
        }
        let arr = Far { off: this.off.wrapping_add(0x30), seg: this.seg };
        let p = FUN_1128_1821(env, arr, si as i16 as i32 as u32);
        if env.get_word(p) == id {
            found = FUN_1128_1586(env, this, si);
            break;
        }
        si = si.wrapping_add(1);
    }
    found
}

/// `FUN_1128_14f6()` — asm `0x14f6..0x150a`: bare stack probe and retf.
/// Stub per asm.
pub fn FUN_1128_14f6(env: &mut dyn Seg1128Host) {
    env.stack_check_1000_4106(0);
}

/// `FUN_1128_150b()` → dx:ax = −1 — asm `0x150b..0x1525`: stack check 0;
/// `mov dx,0xffff; mov ax,0xffff` (0x151c..0x1521, plain immediates — no
/// fixups); the not-found far return.
pub fn FUN_1128_150b(env: &mut dyn Seg1128Host) -> u32 {
    env.stack_check_1000_4106(0);
    0xffff_ffff
}

/// `FUN_1128_1526(a)` — asm `0x1526..0x1551`: stack check 0; menu pick
/// 10b8:07a5(far(0x4f44/0x4f46), word[bp+6], 0xe, 0 dword) (0x537..0x54b).
pub fn FUN_1128_1526(env: &mut dyn Seg1128Host, a: Far) {
    env.stack_check_1000_4106(0);
    env.menu_pick_10b8_7a5(dgroup(0x4f44), a.off, 0xe, 0);
}

/// `FUN_1128_165a()` — asm `0x165a..0x166e`: bare stack probe and retf.
/// Stub per asm.
pub fn FUN_1128_165a(env: &mut dyn Seg1128Host) {
    env.stack_check_1000_4106(0);
}

/// `FUN_1128_166f(this, mode)` — asm `0x166f..0x170d`: the FILEARR dtor.
/// Stack check 4; si = mode (0x1682); tally −1 (0x1685); if this != 0:
/// stamp vptr word = 0x1128 (INTERNAL 0x162d), tag 0x1635 @+0
/// (0x1692..0x169f); for i = 0..dword[this+4]: read word[buf + i*2], `not
/// ax`, DISCARDED — effect-free residue (0x16aa..0x16cd); free
/// 1000:3f8a(buf far[this+0xc]) (0x16cf..0x16df); 1078:0000(this, 0)
/// (0x16e2..0x16ef); if mode&1: free (0x16f2..0x1703).
pub fn FUN_1128_166f(env: &mut dyn Seg1128Host, this: Far, mode: u16) {
    env.stack_check_1000_4106(4);
    env.tally_add(-1);
    if !null(this) {
        env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1128);
        env.put_word(this, classes::FILEARR_TAG);
        let buf = unpack(env.get_dword(Far {
            off: this.off.wrapping_add(0xc),
            seg: this.seg,
        }));
        let count = env.get_dword(Far { off: this.off.wrapping_add(4), seg: this.seg });
        let mut i: u32 = 0;
        while i < count {
            // `mov ax, es:[bx]; not ax` — no write-back: compiler residue.
            let _ = env.get_word(Far {
                off: buf.off.wrapping_add((i.wrapping_mul(2)) as u16),
                seg: buf.seg,
            });
            i += 1;
        }
        env.free_1000_3f8a(buf);
        env.list_dtor_1078_0000(this, 0);
        if mode & 1 != 0 {
            env.free_1000_3f8a(this);
        }
    }
}

/// `FUN_1128_1786(this, n)` — asm `0x1786..0x1820`: FILEARR reserve.
/// Stack check 8; if dword[this+8] >= n → no-op (0x1798..0x17a4); buf =
/// malloc 1000:4080(word(n)*2) (0x7a6..0x7b1); byte-copy
/// count*2 = dword[this+8]*2 bytes from the old buffer (0x7c4..0x17ed);
/// free 1000:3f8a(old far[this+0xc]) (0x7ef..0x17ff); dword[this+0xc] =
/// buf, dword[this+8] = n (0x802..0x1815).
pub fn FUN_1128_1786(env: &mut dyn Seg1128Host, this: Far, n: u32) {
    env.stack_check_1000_4106(8);
    let cap_off = Far { off: this.off.wrapping_add(8), seg: this.seg };
    if env.get_dword(cap_off) >= n {
        return;
    }
    let newbuf = env.malloc_1000_4080((n as u16).wrapping_mul(2));
    let old = unpack(env.get_dword(Far {
        off: this.off.wrapping_add(0xc),
        seg: this.seg,
    }));
    let bytes = env.get_dword(cap_off).wrapping_mul(2);
    let mut j: u32 = 0;
    while j < bytes {
        let v = env.get_byte(Far {
            off: old.off.wrapping_add(j as u16),
            seg: old.seg,
        });
        env.put_byte(
            Far {
                off: newbuf.off.wrapping_add(j as u16),
                seg: newbuf.seg,
            },
            v,
        );
        j += 1;
    }
    env.free_1000_3f8a(old);
    env.put_dword(
        Far { off: this.off.wrapping_add(0xc), seg: this.seg },
        pack(newbuf),
    );
    env.put_dword(cap_off, n);
}

/// `FUN_1128_1862(this, idx)` — asm `0x1862..0x1900`: FILEARR remove-at.
/// Stack check 0x10; buf = far[this+0xc]; read word[buf + idx*2], `not
/// ax`, DISCARDED — effect-free residue (0x877..0x886); byte-shift the
/// tail left by 2: for j = 0..(count−idx−1)*2: buf[idx*2+j] =
/// buf[idx*2+2+j] (0x887..0x18f0); dec dword[this+4] (0x8f2..0x18f5).
pub fn FUN_1128_1862(env: &mut dyn Seg1128Host, this: Far, idx: u32) {
    env.stack_check_1000_4106(0x10);
    let buf = unpack(env.get_dword(Far {
        off: this.off.wrapping_add(0xc),
        seg: this.seg,
    }));
    // `mov ax, es:[bx]; not ax` — no write-back: compiler residue.
    let _ = env.get_word(Far {
        off: buf.off.wrapping_add((idx.wrapping_mul(2)) as u16),
        seg: buf.seg,
    });
    let dst = (idx as u16).wrapping_mul(2);
    let src = dst.wrapping_add(2);
    let bytes = env
        .get_dword(Far { off: this.off.wrapping_add(4), seg: this.seg })
        .wrapping_sub(idx)
        .wrapping_sub(1)
        .wrapping_mul(2);
    let mut j: u32 = 0;
    while j < bytes {
        let v = env.get_byte(Far {
            off: buf.off.wrapping_add(src.wrapping_add(j as u16)),
            seg: buf.seg,
        });
        env.put_byte(
            Far {
                off: buf.off.wrapping_add(dst.wrapping_add(j as u16)),
                seg: buf.seg,
            },
            v,
        );
        j += 1;
    }
    let cnt_off = Far { off: this.off.wrapping_add(4), seg: this.seg };
    env.put_dword(cnt_off, env.get_dword(cnt_off).wrapping_sub(1));
}

/// `FUN_1128_1901(this, val)` → dx:ax — asm `0x1901..0x1961`: FILEARR
/// index-of. Stack check 4; for i = 0..dword[this+4] (0x947..0x1953): if
/// word[buf + i*2] == word[es:val] (0x91d..0x1934): return i as the
/// dx:ax dword (0x936..0x1942); not found → 0xffffffff (0x955..0x1961).
pub fn FUN_1128_1901(env: &mut dyn Seg1128Host, this: Far, val: Far) -> u32 {
    env.stack_check_1000_4106(4);
    let buf = unpack(env.get_dword(Far {
        off: this.off.wrapping_add(0xc),
        seg: this.seg,
    }));
    let v = env.get_word(val);
    let mut i: u32 = 0;
    while i < env.get_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }) {
        if env.get_word(Far {
            off: buf.off.wrapping_add((i.wrapping_mul(2)) as u16),
            seg: buf.seg,
        }) == v
        {
            return i;
        }
        i += 1;
    }
    0xffff_ffff
}

/// `FUN_1128_1962(this, val, pos)` — asm `0x1962..0x1a48`: FILEARR
/// insert-at. Stack check 0x10; if dword[this+4] <= pos (0x975..0x1981):
/// fatal 10e0:1a6d(DGROUP:0x2919) then jump to the exit — no insert
/// (0x983..0x198f); if count >= dword[this+8] (0x992..0x19a2): vtable
/// slot +8 of the object's own vptr with (this far) — the grow virtual
/// (0x9a4..0x19b4); byte-shift the tail right by 2: for j =
/// 0..(count−pos)*2: buf[pos*2+2+j] = buf[pos*2+j] (0x9b7..0x1a1e); inc
/// dword[this+4] (0x1a20..0x1a27); word[buf + pos*2] = word[es:val]
/// (0x1a28..0x1a3e).
pub fn FUN_1128_1962(env: &mut dyn Seg1128Host, this: Far, val: Far, pos: u32) {
    env.stack_check_1000_4106(0x10);
    let cnt_off = Far { off: this.off.wrapping_add(4), seg: this.seg };
    let count = env.get_dword(cnt_off);
    if count <= pos {
        env.fatal_10e0_1a6d_1arg(Far { off: 0x2919, seg: DGROUP_SEG });
        return;
    }
    if count >= env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }) {
        env.vcall_grow_slot8(this);
    }
    let buf = unpack(env.get_dword(Far {
        off: this.off.wrapping_add(0xc),
        seg: this.seg,
    }));
    let read = (pos as u16).wrapping_mul(2);
    let write = read.wrapping_add(2);
    let bytes = count.wrapping_sub(pos).wrapping_mul(2);
    let mut j: u32 = 0;
    while j < bytes {
        let v = env.get_byte(Far {
            off: buf.off.wrapping_add(read.wrapping_add(j as u16)),
            seg: buf.seg,
        });
        env.put_byte(
            Far {
                off: buf.off.wrapping_add(write.wrapping_add(j as u16)),
                seg: buf.seg,
            },
            v,
        );
        j += 1;
    }
    env.put_dword(cnt_off, count.wrapping_add(1));
    env.put_word(
        Far {
            off: buf.off.wrapping_add(read),
            seg: buf.seg,
        },
        env.get_word(val),
    );
}

/// `FUN_1128_1a49(this, val)` — asm `0x1a49..0x1aa9`: FILEARR push.
/// Stack check 0; if dword[this+4] >= dword[this+8] (0x5b..0x1a6b):
/// vtable slot +8 with (this far) — the grow virtual (0x6d..0x1a7d);
/// word[buf + count*2] = word[es:val] (0x80..0x1a9c); inc dword[this+4]
/// (0x9d..0x1aa4).
pub fn FUN_1128_1a49(env: &mut dyn Seg1128Host, this: Far, val: Far) {
    env.stack_check_1000_4106(0);
    let cnt_off = Far { off: this.off.wrapping_add(4), seg: this.seg };
    let count = env.get_dword(cnt_off);
    if count >= env.get_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }) {
        env.vcall_grow_slot8(this);
    }
    let buf = unpack(env.get_dword(Far {
        off: this.off.wrapping_add(0xc),
        seg: this.seg,
    }));
    env.put_word(
        Far {
            off: buf.off.wrapping_add((count.wrapping_mul(2)) as u16),
            seg: buf.seg,
        },
        env.get_word(val),
    );
    env.put_dword(cnt_off, count.wrapping_add(1));
}

/// `FUN_1128_1aaa(this, cap)` → dx:ax — asm `0x1aaa..0x1b22`: the FILEARR
/// full ctor (170e is its cap=0x10 wrapper). Stack check 0; if this ==
/// NULL: this = alloc(0x10) through the caller's slot, both-zero → common
/// tail; list ctor 1078:0059(this, cap) (0x1ad6..0x1ae5); stamp vptr word
/// = 0x1128 (INTERNAL 0x162d), tag 0x1635 @+0 (0x1ae8..0x1af5); buf =
/// malloc 1000:4080(word[this+4]*2) (0x1af6..0x1b05); far[this+0xc] = buf
/// (0x1b08..0x1b12); tally +1 (common tail 0x1b13); returns dx:ax = this.
pub fn FUN_1128_1aaa(env: &mut dyn Seg1128Host, this: Far, cap: u16) -> Far {
    env.stack_check_1000_4106(0);
    let mut this = this;
    if null(this) {
        this = env.alloc_1000_402a(0x10);
        if null(this) {
            env.tally_add(1);
            return this;
        }
    }
    env.list_ctor_1078_0059(this, cap);
    env.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, SEG_1128);
    env.put_word(this, classes::FILEARR_TAG);
    let n = env
        .get_word(Far { off: this.off.wrapping_add(4), seg: this.seg })
        .wrapping_mul(2);
    let buf = env.malloc_1000_4080(n);
    env.put_dword(
        Far { off: this.off.wrapping_add(0xc), seg: this.seg },
        pack(buf),
    );
    env.tally_add(1);
    this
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
        fn set_movie_1030_035c(&mut self, obj: Far) -> u16 {
            self.e(format!("035c({})", fstr(obj)));
            *self.answers.get("035c").unwrap_or(&0) as u16
        }
        fn movie_name_1030_16c8(&mut self, obj: Far, w: u16, name: Far) {
            self.e(format!("16c8({}, {w:#x}, {})", fstr(obj), fstr(name)));
        }
        fn fobj_buf_1028_0dcb(&mut self, this: Far, buf: Far) {
            self.e(format!("1028_0dcb({}, {})", fstr(this), fstr(buf)));
        }
        fn scene_build2_1138_0db2(&mut self, this: Far) {
            self.e(format!("1138_0db2({})", fstr(this)));
        }
        fn fobj_show_1028_9cb(&mut self, this: Far, flag: u16) {
            self.e(format!("1028_09cb({}, {flag})", fstr(this)));
        }
        fn poll_begin_1190_3e4(&mut self) -> u8 {
            self.e("1190_03e4()".into());
            *self.answers.get("03e4").unwrap_or(&0) as u8
        }
        fn poll_mark_1190_3fc(&mut self) {
            self.e("1190_03fc()".into());
        }
        fn poll_end_1190_41f(&mut self) {
            self.e("1190_041f()".into());
        }
        fn string_copy_1108_0fa8(&mut self, dst: Far, src: Far) {
            self.e(format!("0fa8({}, {})", fstr(dst), fstr(src)));
        }
        fn string_concat_1108_1486(&mut self, dst: Far, src: Far) -> Far {
            self.e(format!("1486({}, {})", fstr(dst), fstr(src)));
            unpack(*self.answers.get("1486").unwrap_or(&0))
        }
        fn api_0x54c(&mut self, w: u16, msg: Far) {
            self.e(format!("api54c({w:#x}, {})", fstr(msg)));
        }
        fn frame_pop_11b0_1921(&mut self, zero: u32, zero2: u16) {
            self.e(format!("1921({zero:#x}, {zero2:#x})"));
        }
        fn try_exit_11b0_20b2(&mut self) {
            self.e("20b2()".into());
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
        fn fatal_10e0_1a6d_1arg(&mut self, msg: Far) {
            self.e(format!("1a6d({})", fstr(msg)));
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
        fn get_byte(&self, p: Far) -> u8 {
            Seg1098Host::get_byte(self, p)
        }
        fn trace_11b0_030b(&mut self, zero: u32, obj: Far) -> u16 {
            self.e(format!("030b({zero}, {})", fstr(obj)));
            *self.answers.get("030b").unwrap_or(&0) as u16
        }
        fn vcall_w3_slot0(&mut self, this: Far) {
            self.e(format!("vtbl0({}, 3)", fstr(this)));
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
            unpack(*self.answers.get("0ec1").unwrap_or(&0))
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
        fn list_dtor_1078_0000(&mut self, this: Far, flag: u16) {
            self.e(format!("1078_0000({}, {flag})", fstr(this)));
        }
        fn sub_dtor_10d8_0039(&mut self, this: Far, mode: u16) {
            self.e(format!("10d8_0039({}, {mode})", fstr(this)));
        }
        fn string_ctor_1108_0e42(&mut self, dst: Far, src: Far) -> Far {
            // landed 0e42 law: stamp tag/vptr so dtor pairing is visible
            self.put_word(dst, 0x1de3);
            self.put_word(Far { off: dst.off.wrapping_add(2), seg: dst.seg }, 0x1108);
            self.e(format!("0e42({}, {})", fstr(dst), fstr(src)));
            dst
        }
        fn string_copy_1108_0fa8(&mut self, dst: Far, src: Far) {
            self.e(format!("0fa8({}, {})", fstr(dst), fstr(src)));
        }
        fn string_concat_1108_1486(&mut self, dst: Far, src: Far) -> Far {
            self.e(format!("1486({}, {})", fstr(dst), fstr(src)));
            unpack(*self.answers.get("1486").unwrap_or(&0))
        }
        fn string_dtor_1108_0f3c(&mut self, this: Far, mode: u16) {
            self.e(format!("0f3c({}, {mode})", fstr(this)));
        }
        fn string_assign_1108_10a6(&mut self, dst: Far, src: Far) {
            self.e(format!("10a6({}, {})", fstr(dst), fstr(src)));
        }
        fn refarr_find_1020_b5b(&mut self, a: Far, key: u32) -> u32 {
            self.e(format!("0b5b({}, {key:#x})", fstr(a)));
            *self.answers.get("0b5b").unwrap_or(&0xffff_ffff)
        }
        fn refvec_dispose_1020_07e8(&mut self, this: Far, flag: u16) {
            self.e(format!("1020_07e8({}, {flag})", fstr(this)));
        }
        fn refarr_resize_1020_aa1(&mut self, a: Far, n: u32) {
            self.e(format!("1020_aa1({}, {n:#x})", fstr(a)));
        }
        fn refarr_copy_1020_9c9(&mut self, a: Far, b: Far, c: u32) {
            self.e(format!("1020_09c9({}, {}, {c:#x})", fstr(a), fstr(b)));
        }
        fn refarr_ctor_1020_75a(&mut self, this: Far, n: u32) {
            self.e(format!("1020_075a({}, {n:#x})", fstr(this)));
        }
        fn arr_1020_841(&mut self, a: Far, b: Far) {
            self.e(format!("1020_0841({}, {})", fstr(a), fstr(b)));
        }
        fn arr_1020_90e(&mut self, a: Far, b: Far) {
            self.e(format!("1020_090e({}, {})", fstr(a), fstr(b)));
        }
        fn arr_1020_c72(&mut self, a: Far, b: Far) {
            self.e(format!("1020_0c72({}, {})", fstr(a), fstr(b)));
        }
        fn arr_1020_cd2(&mut self, a: Far, b: Far, c: u32) {
            self.e(format!("1020_0cd2({}, {}, {c:#x})", fstr(a), fstr(b)));
        }
        fn arr_1020_d30(&mut self, a: Far, b: Far) {
            self.e(format!("1020_0d30({}, {})", fstr(a), fstr(b)));
        }
        fn refstore_10b8_f0e(&mut self, a: Far, c: u32) {
            self.e(format!("10b8_0f0e({}, {c:#x})", fstr(a)));
        }
        fn menu_pick_10b8_7a5(&mut self, a: Far, b: u16, w: u16, zero: u32) {
            self.e(format!("10b8_07a5({}, {b:#x}, {w:#x}, {zero:#x})", fstr(a)));
        }
        fn ftable_register_1030_dcf(&mut self, zero: u32, name: Far, id: u16, this: Far) {
            self.e(format!(
                "1030_0dcf({zero:#x}, {}, {id:#x}, {})",
                fstr(name),
                fstr(this)
            ));
        }
        fn ftable_find_1030_f37(&mut self, this: Far) -> Far {
            self.e(format!("1030_0f37({})", fstr(this)));
            unpack(*self.answers.get("0f37").unwrap_or(&0))
        }
        fn ftable_count_1030_e5e(&mut self, this: Far) -> u16 {
            self.e(format!("1030_0e5e({})", fstr(this)));
            *self.answers.get("0e5e").unwrap_or(&0) as u16
        }
        fn ftable_clear_1030_d36(&mut self, this: Far, flag: u16) {
            self.e(format!("1030_0d36({}, {flag})", fstr(this)));
        }
        fn ftable_done_1030_da3(&mut self, this: Far) {
            self.e(format!("1030_0da3({})", fstr(this)));
        }
        fn base_teardown_10e0_191a(&mut self, this: Far, flag: u16) {
            self.e(format!("10e0_191a({}, {flag})", fstr(this)));
        }
        fn vcall_slot4(&mut self, obj: Far) {
            self.e(format!("vtbl4({})", fstr(obj)));
        }
        fn vcall_grow_slot8(&mut self, obj: Far) {
            self.e(format!("vtbl8({})", fstr(obj)));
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
                // 01d9: residue ctor (third arg slot is caller-frame stale)
                format!("0e42({}, 0:0)", fstr(s1)),
                // 0048: copy s←r, concat s←built (arg2), copy dst←r2, dtor s
                format!("0fa8({}, {})", fstr(s1), fstr(s1)),
                format!("1486({}, {})", fstr(s1), fstr(s1)),
                format!("0fa8({}, 0:0)", fstr(s2)),
                format!("0f3c({}, 2)", fstr(s1)),
                format!("0f3c({}, 2)", fstr(s1)),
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
            // 0282's tail now expands through the ported 01d9/0048 chain
            format!("0e42({}, 11c0:139e)", fstr(Seg1098Host::local(&mut f, -0x12))),
            format!("0e42({}, 0:0)", fstr(Seg1098Host::local(&mut f, -0x12))),
            format!(
                "0fa8({}, {})",
                fstr(Seg1098Host::local(&mut f, -0x12)),
                fstr(Seg1098Host::local(&mut f, -0x12))
            ),
            format!(
                "1486({}, {})",
                fstr(Seg1098Host::local(&mut f, -0x12)),
                fstr(Seg1098Host::local(&mut f, -0x12))
            ),
            format!("0fa8({}, 0:0)", fstr(Seg1098Host::local(&mut f, -0x22))),
            format!("0f3c({}, 2)", fstr(Seg1098Host::local(&mut f, -0x12))),
            format!("0f3c({}, 2)", fstr(Seg1098Host::local(&mut f, -0x12))),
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
        // 0830 exits early (no api294, no build allocs — only 05f2's own
        // 0x26 movie block).
        let mut f = Fixture::default();
        f.put_dword(dgroup(0x4f50), 0x1122_3344);
        let fobj = Far { off: 0x8000, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(fobj));
        f.put_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }, 0x77);
        f.put_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }, 0x40);
        f.answer("06e2", 1);
        f.answer("035c", 1); // 05f2's si = the 035c ax → r == 1 → ok = 0
        let ok = FUN_1098_0830(&mut f);
        assert_eq!(ok, 0);
        assert!(
            f.events.iter().any(|e| e.starts_with("16c8(")),
            "05f2's named-movie build runs inside the gate"
        );
        assert!(!f.events.iter().any(|e| e == "api294()"));
        assert_eq!(f.allocs.len(), 1, "only 05f2's 0x26 movie block");
        assert_eq!(f.allocs[0].0, 0x26);
    }

    #[test]
    fn a1098_0f2b_query_true_name_and_teardowns() {
        let mut f = Fixture::default();
        let fobj = Far { off: 0x8000, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(fobj));
        f.put_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }, 0x77);
        f.put_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }, 0x40);
        f.answer("06e2", 1);
        f.answer("035c", 2); // 05f2's si = the 035c ax → r == 2 → 10ad path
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
        assert_eq!(f.events[n - 12], format!("api560({}, {})", fstr(a), fstr(b)));
        assert_eq!(
            f.events[n - 11],
            format!("0e42({}, 11c0:139e)", fstr(s1)),
            "0282 runs on the 560 name (its chain now expands to 10 events)"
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
        let s1 = Seg1098Host::local(&mut f, -0x12);
        let s2 = Seg1098Host::local(&mut f, -0x22);
        // 0387's opener: two ctors, the 0x117 != 0x64 branch, movie set
        assert_eq!(
            f.events[..8],
            vec![
                format!("0e42({}, 11c0:13b0)", fstr(s1)),
                format!("0e42({}, 11c0:145b)", fstr(s2)),
                format!("085a({}, 0xd3, 0x70009012)", fstr(f.allocs[0].1)),
                format!("035c({})", fstr(f.allocs[0].1)),
                format!("030b(0, {})", fstr(f.allocs[0].1)),
                format!("vtbl0({}, 3)", fstr(f.allocs[0].1)),
                format!("0f3c({}, 2)", fstr(s2)),
                format!("0f3c({}, 2)", fstr(s1)),
            ][..]
        );
        assert!(f.events.contains(&format!("1028_0b7c({})", fstr(cur))));
        assert!(f.events.contains(&format!("vtbl0({}, 3)", fstr(cur))));
        // 0830's pipeline re-populates 4f48 after the teardown zeroed it
        // (allocs[0] = 0387's movie elem, [1] = 0830's fobj)
        assert_eq!(f.dw(dgroup(0x4f48), 0), pack(f.allocs[1].1));
        assert!(f.events.last() == Some(&"api290()".to_string()));
        assert_eq!(
            f.tally,
            -7 + 3 + 3 - 3 - 0x26,
            "0387: elem −7 + its 030b +3; teardown +3; 0830 −3/−0x26"
        );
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

    // ---- wave-34: 1098 unemitted band ----

    #[test]
    fn a1098_0048_copies_concats_copies_disposes() {
        let mut f = Fixture::default();
        f.answer("1486", 0x4000_6000); // concat result record
        let dst = Far { off: 0x100, seg: 0x3000 };
        let s2 = Far { off: 0x200, seg: 0x3000 };
        let s3 = Far { off: 0x300, seg: 0x3000 };
        let out = FUN_1098_0048(&mut f, dst, s2, s3);
        assert_eq!(out, dst, "the parked pair returns dst");
        let s = Seg1098Host::local(&mut f, -0x12);
        assert_eq!(
            f.events,
            vec![
                format!("0fa8({}, {})", fstr(s), fstr(s2)),
                format!("1486({}, {})", fstr(s), fstr(s3)),
                format!("0fa8({}, 4000:6000)", fstr(dst)),
                format!("0f3c({}, 2)", fstr(s)),
            ]
        );
    }

    #[test]
    fn a1098_01d9_feeds_its_own_arg2_as_0048_s3() {
        let mut f = Fixture::default();
        let dst = Far { off: 0x100, seg: 0x3000 };
        let s2 = Far { off: 0x200, seg: 0x3000 };
        let out = FUN_1098_01d9(&mut f, dst, s2);
        assert_eq!(out, dst);
        let s = Seg1098Host::local(&mut f, -0x12);
        assert_eq!(
            f.events,
            vec![
                format!("0e42({}, 0:0)", fstr(s)),
                format!("0fa8({}, {})", fstr(s), fstr(s)),
                format!("1486({}, {})", fstr(s), fstr(s2)),
                format!("0fa8({}, 0:0)", fstr(dst)),
                format!("0f3c({}, 2)", fstr(s)),
                format!("0f3c({}, 2)", fstr(s)),
            ]
        );
    }

    #[test]
    fn a1098_011a_two_arg_call_passes_null_residue_to_0048() {
        let mut f = Fixture::default();
        let dst = Far { off: 0x100, seg: 0x3000 };
        let src = Far { off: 0x200, seg: 0x3000 };
        let out = FUN_1098_011a(&mut f, dst, src);
        assert_eq!(out, dst);
        let s = Seg1098Host::local(&mut f, -0x12);
        assert_eq!(
            f.events,
            vec![
                format!("0e42({}, {})", fstr(s), fstr(src)),
                // 0048(dst, r, NULL): copy s←r, concat residue, copy dst
                format!("0fa8({}, {})", fstr(s), fstr(s)),
                format!("1486({}, 0:0)", fstr(s)),
                format!("0fa8({}, 0:0)", fstr(dst)),
                format!("0f3c({}, 2)", fstr(s)),
                format!("0f3c({}, 2)", fstr(s)),
            ]
        );
    }

    #[test]
    fn a1098_0387_branches_on_the_4f48_obj_0x117_word() {
        // 4f48 empty → else branch: elem ctor's ctx is ss:local(-0x12)
        let mut f = Fixture::default();
        FUN_1098_0387(&mut f);
        let s1 = Seg1098Host::local(&mut f, -0x12);
        let s2 = Seg1098Host::local(&mut f, -0x22);
        let elem = f.allocs[0].1;
        assert_eq!(f.allocs, vec![(0x26, elem)]);
        assert_eq!(
            f.events[..6],
            vec![
                format!("0e42({}, 11c0:13b0)", fstr(s1)),
                format!("0e42({}, 11c0:145b)", fstr(s2)),
                format!("085a({}, 0xd3, 0x70009012)", fstr(elem)),
                format!("035c({})", fstr(elem)),
                format!("030b(0, {})", fstr(elem)),
                format!("vtbl0({}, 3)", fstr(elem)),
            ][..]
        );
        assert_eq!(
            f.events[6..8],
            vec![format!("0f3c({}, 2)", fstr(s2)), format!("0f3c({}, 2)", fstr(s1))][..]
        );
        assert_eq!(f.tally, -7);
        assert_eq!(f.dw(dgroup(0x4f58), 0), 0, "slot zeroed at exit");

        // word[4f48-obj + 0x117] == 0x64 → first branch: ctx is ss:local(-0x22)
        let mut f = Fixture::default();
        let prev = Far { off: 0x9000, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(prev));
        f.put_word(Far { off: prev.off.wrapping_add(0x117), seg: prev.seg }, 0x64);
        FUN_1098_0387(&mut f);
        let elem = f.allocs[0].1;
        assert_eq!(
            f.events[2],
            format!("085a({}, 0xd3, 0x70009022)", fstr(elem)),
            "the == 0x64 arm packs ss:local(-0x22)"
        );
    }

    #[test]
    fn a1098_05f2_returns_the_035c_ax_and_tears_down_the_movie() {
        let mut f = Fixture::default();
        f.answer("035c", 0xbeef);
        let name = Far { off: 0x700, seg: 0x4000 };
        let r = FUN_1098_05f2(&mut f, name);
        assert_eq!(r, 0xbeef);
        let elem = f.allocs[0].1;
        assert_eq!(f.allocs, vec![(0x26, elem)]);
        assert_eq!(
            f.events,
            vec![
                format!("16c8({}, 0x83, {})", fstr(elem), fstr(name)),
                format!("035c({})", fstr(elem)),
                format!("030b(0, {})", fstr(elem)),
                format!("vtbl0({}, 3)", fstr(elem)),
            ]
        );
        assert_eq!(f.tally, -7);
        assert_eq!(f.dw(dgroup(0x4f58), 0), 0);
    }

    #[test]
    fn a1098_0a2b_reopen_pipeline_in_asm_order() {
        let mut f = Fixture::default();
        let fobj = Far { off: 0x8000, seg: 0x4000 };
        let scene = Far { off: 0x8100, seg: 0x4000 };
        let shell = Far { off: 0x8200, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(fobj));
        f.put_dword(dgroup(0x4f50), pack(scene));
        f.put_dword(dgroup(0x4f4c), pack(shell));
        f.put_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }, 0x77);
        f.put_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }, 0x40);
        f.answer("06e2", 1);
        f.answer("035c", 3); // r = 3 → ok stays 1, no 10ad detour
        f.answer("03e4", 1); // poll begin → poll end runs at the tail
        f.answer("52c_flag", 1); // 04f4's profile flag → build proceeds
        let ok = FUN_1098_0a2b(&mut f);
        assert_eq!(ok, 1);
        // query gate block
        let s1 = Seg1098Host::local(&mut f, -0x12);
        let q = &f.events[..9];
        assert_eq!(q[0], "1190_03e4()".to_string());
        assert_eq!(q[1], "1190_03fc()".to_string());
        assert_eq!(q[2], "06e2(40:77)".to_string());
        assert_eq!(q[3], format!("0e42({}, 11c0:155d)", fstr(s1)));
        assert_eq!(q[4], format!("16c8({}, 0x83, {})", fstr(f.allocs[0].1), fstr(s1)));
        assert_eq!(q[5], format!("035c({})", fstr(f.allocs[0].1)));
        assert_eq!(q[6], format!("030b(0, {})", fstr(f.allocs[0].1)));
        assert_eq!(q[7], format!("vtbl0({}, 3)", fstr(f.allocs[0].1)));
        assert_eq!(q[8], format!("0f3c({}, 2)", fstr(s1)));
        // 04f4 reads the profile into its OWN frame's local(-0x112); the
        // 0a2b buffer (local -0x148) is the 47c9 dst and 0dcb arg
        let buf = Seg1098Host::local(&mut f, -0x112);
        let prof = Seg1098Host::local(&mut f, -0x148);
        let rest = &f.events[9..];
        assert_eq!(rest[0], format!("api52c({}, 11c0:14f6)", fstr(buf)));
        assert_eq!(
            rest[1],
            format!(
                "47c9({}, {}, 0x106)",
                fstr(Far { off: buf.off.wrapping_add(1), seg: buf.seg }),
                fstr(prof)
            )
        );
        assert_eq!(rest[2], "api294()".to_string());
        assert_eq!(rest[3], format!("1028_0b7c({})", fstr(fobj)));
        assert!(rest.iter().any(|e| e == &format!("vtbl24({})", fstr(shell))));
        assert!(rest.iter().any(|e| e == &format!("vtbl14({}, 3)", fstr(scene))));
        let fobj2 = f.allocs[1].1;
        let scene2 = f.allocs[2].1;
        assert_eq!((f.allocs[1].0, f.allocs[2].0), (0x119, 0xbd));
        assert!(rest.iter().any(|e| e == &format!("1028_0dcb({}, {})", fstr(fobj2), fstr(prof))));
        assert!(rest.iter().any(|e| e == &format!("1138_0db2({})", fstr(scene2))));
        assert!(rest.iter().any(|e| e == &format!("vtbl20({}, {})", fstr(shell), fstr(scene2))));
        assert!(rest.iter().any(|e| e == &format!("1188_0e6e({}, 2)", fstr(shell))));
        assert!(rest.iter().any(|e| e == &format!("1028_09cb({}, 1)", fstr(fobj2))));
        assert_eq!(
            f.events.last(),
            Some(&"1190_041f()".to_string()),
            "poll end runs because begin returned 1"
        );
        assert_eq!(f.tally, -7 - 3 - 0x26);
        assert_eq!(f.dw(dgroup(0x4f48), 0), pack(fobj2));
        assert_eq!(f.dw(dgroup(0x4f50), 0), pack(scene2));

        // query gate FALSE → the whole build block is skipped
        let mut f = Fixture::default();
        f.put_dword(dgroup(0x4f48), pack(fobj));
        f.put_dword(dgroup(0x4f50), pack(scene));
        f.put_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }, 0x77);
        f.put_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }, 0x40);
        f.answer("06e2", 0);
        f.answer("03e4", 0);
        // 52c_flag unset → 04f4's profile gate clears ok and skips the build
        let ok = FUN_1098_0a2b(&mut f);
        assert_eq!(ok, 0);
        let prof_buf = Seg1098Host::local(&mut f, -0x112);
        assert_eq!(
            f.events,
            vec![
                "1190_03e4()".to_string(),
                "1190_03fc()".to_string(),
                "06e2(40:77)".to_string(),
                format!("api52c({}, 11c0:14f6)", fstr(prof_buf)),
            ]
        );
        assert!(f.allocs.is_empty());
    }

    #[test]
    fn a1098_0d44_load_pipeline_and_poll_gating() {
        let mut f = Fixture::default();
        let hdr = Far { off: 0x6000, seg: 0x4000 };
        let shell = Far { off: 0x8200, seg: 0x4000 };
        f.put_dword(dgroup(0x4f4c), pack(shell));
        f.answer("03e4", 0); // poll begin 0 → no poll end
        let ok = FUN_1098_0d44(&mut f, hdr);
        assert_eq!(ok, 1);
        let fobj = f.allocs[0].1;
        let scene = f.allocs[1].1;
        assert_eq!((f.allocs[0].0, f.allocs[1].0), (0x119, 0xbd));
        assert_eq!(
            f.events[..3],
            vec![
                "1190_03e4()".to_string(),
                "1190_03fc()".to_string(),
                "api294()".to_string(),
            ][..]
        );
        assert!(f.events.contains(&format!("1028_0dcb({}, 4000:6000)", fstr(fobj))));
        assert!(f.events.contains(&format!("1138_0db2({})", fstr(scene))));
        assert!(f.events.contains(&format!("vtbl20({}, {})", fstr(shell), fstr(scene))));
        assert!(f.events.contains(&format!("1188_0e6e({}, 2)", fstr(shell))));
        assert!(f.events.contains(&format!("1028_09cb({}, 1)", fstr(fobj))));
        let name_b = Seg1098Host::local(&mut f, -0x12a);
        assert!(
            f.events
                .contains(&format!("api560({}, {})", fstr(Far { off: 0x6006, seg: 0x4000 }), fstr(name_b))),
            "0d44's 0x560 args are (hdr+6 far, local -0x12a)"
        );
        assert_eq!(f.tally, -3 - 0x26);
        let tail = format!("0f3c({}, 2)", fstr(Seg1098Host::local(&mut f, -0x22)));
        assert_eq!(
            f.events.last(),
            Some(&tail),
            "poll end skipped; the 0282 tail's last dtor closes the flow"
        );
        // live 4f50 → 0f2b gate runs first
        let mut f = Fixture::default();
        f.put_dword(dgroup(0x4f50), 0x1122_3344);
        let fobj = Far { off: 0x8000, seg: 0x4000 };
        f.put_dword(dgroup(0x4f48), pack(fobj));
        f.put_word(Far { off: fobj.off.wrapping_add(0xa), seg: fobj.seg }, 0x77);
        f.put_word(Far { off: fobj.off.wrapping_add(0xc), seg: fobj.seg }, 0x40);
        f.answer("06e2", 0);
        f.answer("03e4", 0);
        FUN_1098_0d44(&mut f, hdr);
        assert_eq!(f.events[2], "06e2(40:77)".to_string());
    }

    #[test]
    fn a1098_12c9_gates_the_string_build_on_the_dword_arg() {
        // n <= 1 → no string build, straight to 0d44
        let mut f = Fixture::default();
        let arg = Far { off: 0x500, seg: 0x4000 };
        FUN_1098_12c9(&mut f, arg, 1);
        assert!(
            !f.events.iter().any(|e| e.contains("11c0:15bf")),
            "n <= 1 skips the 15bf string + 0716"
        );
        assert!(f.events.contains(&format!("1028_0dcb({}, 4000:500)", fstr(f.allocs[0].1))));

        // n = 2 → build + 0716 (which allocates its own 0x26 movie)
        let mut f = Fixture::default();
        FUN_1098_12c9(&mut f, arg, 2);
        let s = Seg1098Host::local(&mut f, -0x16);
        assert_eq!(f.events[0], format!("0e42({}, 11c0:15bf)", fstr(s)));
        assert_eq!(f.events[1], format!("085a({}, 0x82, 0x0)", fstr(f.allocs[0].1)));
        assert_eq!(f.events[2], format!("035c({})", fstr(f.allocs[0].1)));
        assert_eq!(f.events[3], format!("030b(0, {})", fstr(f.allocs[0].1)));
        assert_eq!(f.events[5], format!("0f3c({}, 2)", fstr(s)));
        assert_eq!(f.tally, -7 - 3 - 0x26, "0716's −7 then 0d44's build");
    }

    #[test]
    fn a1098_12c9_handler_arms_dispatch_to_the_landed_family() {
        let arg = Far { off: 0x500, seg: 0x4000 };
        // 0x133a → 1445
        let mut f = Fixture::default();
        FUN_1098_12c9_handler(&mut f, 0x133a, arg);
        assert!(f.events.iter().any(|e| e.contains("11c0:1653")));
        assert_eq!(f.events.last(), Some(&"20b2()".to_string()));

        // 0x134e → 158f
        let mut f = Fixture::default();
        FUN_1098_12c9_handler(&mut f, 0x134e, arg);
        assert!(f.events.iter().any(|e| e.contains("11c0:169e")));
        assert_eq!(f.events.last(), Some(&"20b2()".to_string()));

        // 0x1360 → 166c; 0x1372 → 1804 (fmt via 18d7/2bdf on word[hdr+1])
        let mut f = Fixture::default();
        f.put_word(Far { off: arg.off.wrapping_add(1), seg: arg.seg }, 0xffd8u16);
        FUN_1098_12c9_handler(&mut f, 0x1360, arg);
        assert!(f.events.iter().any(|e| e.contains("11c0:16dc")));
        assert_eq!(f.events.last(), Some(&"20b2()".to_string()));
        let mut f = Fixture::default();
        f.put_word(Far { off: arg.off.wrapping_add(1), seg: arg.seg }, 0xffd8u16);
        FUN_1098_12c9_handler(&mut f, 0x1372, arg);
        assert!(f.events.iter().any(|e| e.contains("11c0:171e")));

        // 0x1384 → api 0x54c + frame pop + 1b12
        let mut f = Fixture::default();
        f.put_word(Far { off: arg.off.wrapping_add(1), seg: arg.seg }, 0x42);
        FUN_1098_12c9_handler(&mut f, 0x1384, arg);
        assert_eq!(f.events[0], "api54c(0x42, 11c0:15f3)".to_string());
        assert_eq!(f.events[1], "1921(0x0, 0x0)".to_string());
        assert!(f.events.iter().any(|e| e.contains("11c0:13b0")), "1b12's opener ran");
        assert_eq!(f.events.last(), Some(&"20b2()".to_string()));

        // 0x13ba → fatal + frame pop (no 1b12)
        let mut f = Fixture::default();
        FUN_1098_12c9_handler(&mut f, 0x13ba, arg);
        assert_eq!(f.events, vec!["1a6d(11c0:1625)".to_string(), "1921(0x0, 0x0)".to_string(), "20b2()".to_string()]);

        // empty arms still emit only the try exit
        let mut f = Fixture::default();
        FUN_1098_12c9_handler(&mut f, 0x134b, arg);
        assert_eq!(f.events, vec!["20b2()".to_string()]);
    }

    // ---- wave-34: 1128 unemitted band ----

    #[test]
    fn a1128_0039_folds_b5b_to_not_minus_one() {
        let mut f = Fixture::default();
        let a = Far { off: 0x100, seg: 0x4000 };
        f.answer("0b5b", 0xffff_ffff);
        assert_eq!(FUN_1128_0039(&mut f, a, 7), 0);
        f.answer("0b5b", 5);
        assert_eq!(FUN_1128_0039(&mut f, a, 7), 1);
        assert_eq!(f.events, vec!["0b5b(4000:100, 0x7)".to_string(), "0b5b(4000:100, 0x7)".to_string()]);
    }

    #[test]
    fn a1128_0084_discards_the_b5b_result() {
        let mut f = Fixture::default();
        f.answer("0b5b", 9);
        FUN_1128_0084(&mut f, Far { off: 0x100, seg: 0x4000 }, 3);
        assert_eq!(f.events, vec!["0b5b(4000:100, 0x3)".to_string()]);
    }

    #[test]
    fn a1128_00ad_tears_down_each_element_and_zeroes_the_count() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let base = Far { off: 0xb000, seg: 0x4000 };
        let e0 = Far { off: 0xc000, seg: 0x4000 };
        f.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 2);
        f.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, pack(base));
        f.put_dword(base, pack(e0));
        f.put_dword(Far { off: base.off.wrapping_add(4), seg: base.seg }, 0); // null elem skipped
        f.answer("030b", 2);
        FUN_1128_00ad(&mut f, this);
        assert_eq!(
            f.events,
            vec![
                format!("030b(0, {})", fstr(e0)),
                format!("vtbl0({}, 3)", fstr(e0)),
            ]
        );
        assert_eq!(f.dw(this, 4), 0, "count zeroed");
        assert_eq!(f.tally, 2);
        // alias: 0b39 behaves identically
        let mut f2 = Fixture::default();
        f2.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 2);
        f2.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, pack(base));
        f2.put_dword(base, pack(e0));
        FUN_1128_0b39(&mut f2, this);
        assert_eq!(f2.dw(this, 4), 0);
    }

    #[test]
    fn a1128_015d_reallocs_when_src_alloc_exceeds_dst_and_copies() {
        let mut f = Fixture::default();
        let dst = Far { off: 0xd000, seg: 0x4000 };
        let src = Far { off: 0xe000, seg: 0x4000 };
        let old_buf = Far { off: 0x5000, seg: 0x3000 };
        let sarr = Far { off: 0xf000, seg: 0x4000 };
        f.put_dword(Far { off: dst.off.wrapping_add(0xc), seg: dst.seg }, 4);
        f.put_dword(Far { off: dst.off.wrapping_add(8), seg: dst.seg }, pack(old_buf));
        f.put_dword(Far { off: src.off.wrapping_add(0xc), seg: src.seg }, 8);
        f.put_dword(Far { off: src.off.wrapping_add(4), seg: src.seg }, 2);
        f.put_dword(Far { off: src.off.wrapping_add(8), seg: src.seg }, pack(sarr));
        f.put_dword(sarr, 0x1111_2222);
        f.put_dword(Far { off: sarr.off.wrapping_add(4), seg: sarr.seg }, 0x3333_4444);
        let out = FUN_1128_015d(&mut f, dst, src);
        assert_eq!(out, dst);
        assert_eq!(f.events[0], format!("3f8a({})", fstr(old_buf)));
        assert_eq!(f.allocs, vec![(32, unpack(f.dw(dst, 8)))], "malloc(word[alloc]*4) = 8*4");
        assert_eq!(f.dw(dst, 4), 2);
        let darr = unpack(f.dw(dst, 8));
        assert_eq!(f.dw(darr, 0), 0x1111_2222);
        assert_eq!(f.dw(darr, 4), 0x3333_4444);
        // same record → no realloc, still copies
        let mut f = Fixture::default();
        f.put_dword(Far { off: dst.off.wrapping_add(0xc), seg: dst.seg }, 4);
        f.put_dword(Far { off: dst.off.wrapping_add(4), seg: dst.seg }, 0);
        let out = FUN_1128_015d(&mut f, dst, dst);
        assert_eq!(out, dst);
        assert!(f.events.is_empty() && f.allocs.is_empty());
    }

    #[test]
    fn a1128_0235_stamps_refvec_disposes_and_frees_on_odd_mode() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        FUN_1128_0235(&mut f, this, 1);
        assert_eq!(f.w(this, 0), classes::REFVEC_TAG);
        assert_eq!(f.w(this, 2), classes::REFVEC_VTBL_SEG);
        assert_eq!(f.events, vec![format!("1020_07e8({}, 0)", fstr(this)), format!("3f8a({})", fstr(this))]);
        assert_eq!(f.tally, -1);

        let mut f = Fixture::default();
        FUN_1128_0235(&mut f, Far::NULL, 0);
        assert_eq!(f.tally, -1, "tally decrements before the null check");
        assert!(f.events.is_empty());
        // 0cc1 = the NAMER sibling
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        FUN_1128_0cc1(&mut f, this, 0);
        assert_eq!(f.w(this, 0), classes::NAMER_TAG);
        assert_eq!(f.w(this, 2), SEG_1128);
        assert_eq!(f.tally, -1);
    }

    #[test]
    fn a1128_02e2_self_allocs_stamps_refvec_and_tallies() {
        let mut f = Fixture::default();
        let out = FUN_1128_02e2(&mut f, Far::NULL);
        assert_eq!(f.allocs, vec![(0x10, out)]);
        assert_eq!(f.events, vec![format!("1020_06cc({})", fstr(out))]);
        assert_eq!(f.w(out, 0), classes::REFVEC_TAG);
        assert_eq!(f.w(out, 2), classes::REFVEC_VTBL_SEG);
        assert_eq!(f.tally, 1);

        let mut f = Fixture::default();
        f.alloc_fail = true;
        let out = FUN_1128_02e2(&mut f, Far::NULL);
        assert!(null(out));
        assert_eq!(f.tally, 1, "alloc-fail leg still tallies (common tail)");
        assert!(f.events.is_empty());
    }

    #[test]
    fn a1128_033a_and_0df9_ctor_variants_stamp_their_classes() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let out = FUN_1128_033a(&mut f, this, 9);
        assert_eq!(out, this);
        assert_eq!(f.events, vec![format!("1020_075a({}, 0x9)", fstr(this))]);
        assert_eq!(f.w(this, 0), classes::REFVEC_TAG);
        assert_eq!(f.tally, 1);

        let mut f = Fixture::default();
        let out = FUN_1128_0df9(&mut f, Far::NULL, 3);
        assert_eq!(f.events, vec![format!("1020_075a({}, 0x3)", fstr(out))]);
        assert_eq!(f.w(out, 0), classes::NAMER_TAG, "0df9 stamps the NAMER class");
        assert_eq!(f.w(out, 2), SEG_1128);
        assert_eq!(f.tally, 1);
    }

    #[test]
    fn a1128_one_liner_dispatch_forwards_exact_args() {
        let a = Far { off: 0x100, seg: 0x4000 };
        let b = Far { off: 0x200, seg: 0x4000 };
        let mut f = Fixture::default();
        f.put_dword(Far { off: a.off.wrapping_add(4), seg: a.seg }, 7);
        FUN_1128_028e(&mut f, a, 0x55);
        FUN_1128_0d1a(&mut f, a, 0x55);
        assert_eq!(
            f.events,
            vec!["1020_aa1(4000:100, 0x55)".to_string(), "1020_aa1(4000:100, 0x55)".to_string()]
        );
        let mut f = Fixture::default();
        FUN_1128_03e8(&mut f, a, b);
        FUN_1128_0ea7(&mut f, a, b);
        assert_eq!(
            f.events,
            vec!["1020_aa1(4000:100, 0x0)".to_string(), "1020_aa1(4000:100, 0x0)".to_string()]
        );
        let mut f = Fixture::default();
        f.put_dword(Far { off: a.off.wrapping_add(4), seg: a.seg }, 7);
        FUN_1128_040e(&mut f, a, b);
        FUN_1128_0ecd(&mut f, a, b);
        assert_eq!(
            f.events,
            vec!["1020_aa1(4000:100, 0x6)".to_string(), "1020_aa1(4000:100, 0x6)".to_string()],
            "resize to count−1"
        );
        let mut f = Fixture::default();
        FUN_1128_02b5(&mut f, a, b, 0x11);
        FUN_1128_0d74(&mut f, a, b, 0x11);
        assert_eq!(
            f.events,
            vec!["1020_09c9(4000:100, 4000:200, 0x11)".to_string(), "1020_09c9(4000:100, 4000:200, 0x11)".to_string()]
        );
        for (port, alias) in [
            (0x0396u16, 0x0e55u16),
            (0x03bf, 0x0e7e),
            (0x043d, 0x0efc),
            (0x0493, 0x0f52),
        ] {
            let _ = (port, alias);
            let mut f = Fixture::default();
            FUN_1128_0396(&mut f, a, b);
            FUN_1128_03bf(&mut f, a, b);
            FUN_1128_043d(&mut f, a, b);
            FUN_1128_0493(&mut f, a, b);
            assert_eq!(
                f.events,
                vec![
                    "1020_0841(4000:100, 4000:200)".to_string(),
                    "1020_090e(4000:100, 4000:200)".to_string(),
                    "1020_0c72(4000:100, 4000:200)".to_string(),
                    "1020_0d30(4000:100, 4000:200)".to_string(),
                ]
            );
            break;
        }
        let mut f = Fixture::default();
        FUN_1128_0466(&mut f, a, b, 0x21);
        FUN_1128_0f25(&mut f, a, b, 0x21);
        assert_eq!(
            f.events,
            vec!["1020_0cd2(4000:100, 4000:200, 0x21)".to_string(), "1020_0cd2(4000:100, 4000:200, 0x21)".to_string()]
        );
        let mut f = Fixture::default();
        FUN_1128_04bc(&mut f, a, 0x31);
        FUN_1128_0f7b(&mut f, a, 0x31);
        FUN_1128_0b10(&mut f, a, 0x31);
        assert_eq!(
            f.events,
            vec![
                "0b5b(4000:100, 0x31)".to_string(),
                "0b5b(4000:100, 0x31)".to_string(),
                "0b5b(4000:100, 0x31)".to_string(),
            ]
        );
        let mut f = Fixture::default();
        FUN_1128_0d41(&mut f, a, 0x41);
        assert_eq!(f.events, vec!["10b8_0f0e(4000:100, 0x41)".to_string()]);
    }

    #[test]
    fn a1128_053a_trio_mirrors_the_1098_string_family() {
        let mut f = Fixture::default();
        f.answer("1486", 0x4000_6000);
        let dst = Far { off: 0x100, seg: 0x3000 };
        let s2 = Far { off: 0x200, seg: 0x3000 };
        let s3 = Far { off: 0x300, seg: 0x3000 };
        let out = FUN_1128_053a(&mut f, dst, s2, s3);
        assert_eq!(out, dst);
        let s = Seg1128Host::local(&mut f, -0x12);
        assert_eq!(
            f.events,
            vec![
                format!("0fa8({}, {})", fstr(s), fstr(s2)),
                format!("1486({}, {})", fstr(s), fstr(s3)),
                format!("0fa8({}, 4000:6000)", fstr(dst)),
                format!("0f3c({}, 2)", fstr(s)),
            ]
        );
        // 060c: ctor then 2-arg 053a (residue s3)
        let mut f = Fixture::default();
        let out = FUN_1128_060c(&mut f, dst, s3);
        assert_eq!(out, dst);
        assert_eq!(
            f.events,
            vec![
                format!("0e42({}, {})", fstr(s), fstr(s3)),
                format!("0fa8({}, {})", fstr(s), fstr(s)),
                format!("1486({}, 0:0)", fstr(s)),
                format!("0fa8({}, 0:0)", fstr(dst)),
                format!("0f3c({}, 2)", fstr(s)),
                format!("0f3c({}, 2)", fstr(s)),
            ]
        );
        // 06cb: ctor from s3 then full 053a(dst, r, s2)
        let mut f = Fixture::default();
        let out = FUN_1128_06cb(&mut f, dst, s2, s3);
        assert_eq!(out, dst);
        assert_eq!(
            f.events,
            vec![
                format!("0e42({}, {})", fstr(s), fstr(s3)),
                format!("0fa8({}, {})", fstr(s), fstr(s)),
                format!("1486({}, {})", fstr(s), fstr(s2)),
                format!("0fa8({}, 0:0)", fstr(dst)),
                format!("0f3c({}, 2)", fstr(s)),
                format!("0f3c({}, 2)", fstr(s)),
            ]
        );
        // aliases: 0ff8/10ca/1189 byte-twins
        let mut f = Fixture::default();
        FUN_1128_0ff8(&mut f, dst, s2, s3);
        FUN_1128_10ca(&mut f, dst, s3);
        FUN_1128_1189(&mut f, dst, s2, s3);
        assert_eq!(f.events.len(), 4 + 6 + 6);
    }

    #[test]
    fn a1128_088f_showlist_dtor_order() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        FUN_1128_088f(&mut f, this, 1);
        let list = Far { off: this.off.wrapping_add(6), seg: this.seg };
        assert_eq!(f.w(this, 0), classes::SHOWLIST_TAG);
        assert_eq!(f.w(this, 2), SEG_1128);
        assert_eq!(
            f.events,
            vec![
                format!("vtbl4({})", fstr(list)),
                format!("1020_07e8({}, 0)", fstr(list)),
                format!("10e0_191a({}, 0)", fstr(this)),
                format!("3f8a({})", fstr(this)),
            ]
        );
        assert_eq!(f.tally, -2, "088f −1 plus 0cc1's −1");
        // mode 0 → no free
        let mut f = Fixture::default();
        FUN_1128_088f(&mut f, this, 0);
        assert!(!f.events.iter().any(|e| e.starts_with("3f8a(")));
    }

    #[test]
    fn a1128_0968_walks_children_until_1482_hits() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let elem = Far { off: 0xb000, seg: 0x4000 };
        f.put_word(Far { off: this.off.wrapping_add(4), seg: this.seg }, 1);
        f.answer("0ec1", pack(elem));
        // elem's find-table: word[+0x1e] = 1; array +0x30 bounds/base; buf[0] = id
        f.put_word(Far { off: elem.off.wrapping_add(0x1e), seg: elem.seg }, 1);
        f.put_dword(
            Far { off: elem.off.wrapping_add(0x34), seg: elem.seg },
            1,
        );
        f.put_word(Far { off: elem.off.wrapping_add(0x3c), seg: elem.seg }, 0x2000);
        f.put_word(Far { off: elem.off.wrapping_add(0x3e), seg: elem.seg }, 0x4000);
        f.put_word(Far { off: 0x2000, seg: 0x4000 }, 0x42);
        let found = FUN_1128_0968(&mut f, this, 0x42);
        assert_eq!(found, elem, "the hit returns the 1586 load (same answer slot)");
        assert_eq!(
            f.events,
            vec![
                format!("0ec1({}, 0x0)", fstr(Far { off: this.off.wrapping_add(6), seg: this.seg })),
                format!("0ec1({}, 0x0)", fstr(Far { off: elem.off.wrapping_add(0x20), seg: elem.seg })),
            ]
        );
        // miss → loop exhausts, returns NULL
        let mut f = Fixture::default();
        f.put_word(Far { off: this.off.wrapping_add(4), seg: this.seg }, 1);
        f.answer("0ec1", pack(elem));
        f.put_word(Far { off: elem.off.wrapping_add(0x1e), seg: elem.seg }, 0);
        assert!(null(FUN_1128_0968(&mut f, this, 0x42)));
    }

    #[test]
    fn a1128_1288_elem_dtor_chain() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        FUN_1128_1288(&mut f, this, 1);
        let sub = Far { off: this.off.wrapping_add(0x20), seg: this.seg };
        let filearr = Far { off: this.off.wrapping_add(0x30), seg: this.seg };
        assert_eq!(f.w(this, 0), classes::ELEM_TAG);
        assert_eq!(f.w(this, 2), SEG_1128);
        assert_eq!(
            f.events,
            vec![
                format!("vtbl4({})", fstr(sub)),
                format!("3f8a({})", fstr(unpack(f.dw(filearr, 0xc))),),
                format!("1078_0000({}, 0)", fstr(filearr)),
                format!("10d8_0039({}, 2)", fstr(sub)),
                format!("1030_0d36({}, 0)", fstr(this)),
                format!("3f8a({})", fstr(this)),
            ]
        );
        assert_eq!(f.tally, -2, "1288 −1 plus 166f's −1");
    }

    #[test]
    fn a1128_1345_registers_and_materializes_the_table() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let name = Far { off: 0x6000, seg: 0x4000 };
        let rec = Far { off: 0x7000, seg: 0x4000 };
        f.answer("0f37", pack(rec));
        f.answer("0e5e", 1);
        // filearr at +0x30 with room: count 0, cap 4, buf seeded
        let arr = Far { off: this.off.wrapping_add(0x30), seg: this.seg };
        f.put_dword(Far { off: arr.off.wrapping_add(4), seg: arr.seg }, 0);
        f.put_dword(Far { off: arr.off.wrapping_add(8), seg: arr.seg }, 4);
        let buf = Far { off: 0x8000, seg: 0x4000 };
        f.put_dword(Far { off: arr.off.wrapping_add(0xc), seg: arr.seg }, pack(buf));
        FUN_1128_1345(&mut f, this, 0x42, name);
        assert_eq!(f.w(this, 8), 0x42);
        assert_eq!(f.w(this, 0xe), 0, "unseeded assign slot (fixture default)");
        assert_eq!(f.w(this, 0x1e), 1);
        assert_eq!(
            f.events[..2],
            vec![
                format!("1030_0dcf(0x0, {}, 0x42, {})", fstr(name), fstr(this)),
                format!("1030_0f37({})", fstr(this)),
            ][..]
        );
        let r = &f.events[2..];
        assert_eq!(r[0], format!("10a6({}, 4000:7000)", fstr(Far { off: this.off.wrapping_add(0xe), seg: this.seg })));
        assert_eq!(r[1], format!("1030_0e5e({})", fstr(this)));
        let e = f.allocs[0].1;
        assert_eq!(f.allocs, vec![(0x10, e)]);
        assert_eq!(r[2], format!("1030_0f37({})", fstr(this)));
        assert_eq!(r[3], format!("0e42({}, 4000:7000)", fstr(e)));
        assert_eq!(r[4], format!("1020_095b({}, {})", fstr(Far { off: this.off.wrapping_add(0x20), seg: this.seg }), fstr(e)));
        assert_eq!(r[5], format!("1030_0e5e({})", fstr(this)));
        assert_eq!(r[6], format!("1030_0da3({})", fstr(this)));
        assert_eq!(f.tally, -4);
        assert_eq!(f.dw(arr, 4), 1, "1a49 pushed one entry");
        assert_eq!(f.w(buf, 0), 1);
    }

    #[test]
    fn a1128_1482_finds_by_id_through_the_1821_far() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let arr = Far { off: this.off.wrapping_add(0x30), seg: this.seg };
        f.put_word(Far { off: this.off.wrapping_add(0x1e), seg: this.seg }, 1);
        f.put_dword(Far { off: arr.off.wrapping_add(4), seg: arr.seg }, 4);
        f.put_word(Far { off: arr.off.wrapping_add(0xc), seg: arr.seg }, 0x2000);
        f.put_word(Far { off: arr.off.wrapping_add(0xe), seg: arr.seg }, 0x4000);
        f.put_word(Far { off: 0x2000, seg: 0x4000 }, 0x42);
        let found = FUN_1128_1482(&mut f, this, 0x42);
        assert!(null(found), "the fixture's 0ec1 answer defaults to NULL");
        assert_eq!(
            f.events,
            vec![format!("0ec1({}, 0x0)", fstr(Far { off: this.off.wrapping_add(0x20), seg: this.seg }))]
        );
        // miss → no load
        let mut f = Fixture::default();
        f.put_word(Far { off: this.off.wrapping_add(0x1e), seg: this.seg }, 1);
        f.put_dword(Far { off: arr.off.wrapping_add(4), seg: arr.seg }, 4);
        f.put_word(Far { off: arr.off.wrapping_add(0xc), seg: arr.seg }, 0x2000);
        f.put_word(Far { off: arr.off.wrapping_add(0xe), seg: arr.seg }, 0x4000);
        f.put_word(Far { off: 0x2000, seg: 0x4000 }, 0x43);
        assert!(null(FUN_1128_1482(&mut f, this, 0x42)));
        assert!(f.events.is_empty());
    }

    #[test]
    fn a1128_stubs_and_the_minus_one_return() {
        let mut f = Fixture::default();
        FUN_1128_0000(&mut f);
        FUN_1128_0a8c(&mut f);
        FUN_1128_14f6(&mut f);
        FUN_1128_165a(&mut f);
        assert!(f.events.is_empty());
        assert_eq!(FUN_1128_150b(&mut f), 0xffff_ffff);
    }

    #[test]
    fn a1128_1526_menu_pick_uses_the_dgroup_base_pair() {
        let mut f = Fixture::default();
        FUN_1128_1526(&mut f, Far { off: 0x1234, seg: 0x4000 });
        assert_eq!(
            f.events,
            vec!["10b8_07a5(11c0:4f44, 0x1234, 0xe, 0x0)".to_string()]
        );
    }

    #[test]
    fn a1128_166f_frees_buffer_without_writing_back() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let buf = Far { off: 0xb000, seg: 0x4000 };
        f.put_word(Far { off: this.off.wrapping_add(2), seg: this.seg }, 0x1234);
        f.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 2);
        f.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, pack(buf));
        f.put_word(buf, 0xbeef);
        f.put_word(Far { off: buf.off.wrapping_add(2), seg: buf.seg }, 0xf00d);
        FUN_1128_166f(&mut f, this, 1);
        assert_eq!(f.w(this, 0), classes::FILEARR_TAG);
        assert_eq!(f.w(this, 2), SEG_1128);
        assert_eq!(
            f.events,
            vec![
                format!("3f8a({})", fstr(buf)),
                format!("1078_0000({}, 0)", fstr(this)),
                format!("3f8a({})", fstr(this)),
            ]
        );
        assert_eq!(f.w(buf, 0), 0xbeef, "the not-ax read leaves memory untouched");
        assert_eq!(f.tally, -1);
    }

    #[test]
    fn a1128_1786_reserve_grows_and_copies() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let old = Far { off: 0xb000, seg: 0x4000 };
        f.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, 2);
        f.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, pack(old));
        f.put_word(old, 0x1122);
        f.put_word(Far { off: old.off.wrapping_add(2), seg: old.seg }, 0x3344);
        // no-op when n <= cap
        FUN_1128_1786(&mut f, this, 2);
        assert!(f.allocs.is_empty() && f.events.is_empty());
        FUN_1128_1786(&mut f, this, 5);
        let new = f.allocs[0].1;
        assert_eq!(f.allocs, vec![(10, new)]);
        assert_eq!(f.events, vec![format!("3f8a({})", fstr(old))]);
        assert_eq!(f.dw(this, 0xc), pack(new));
        assert_eq!(f.dw(this, 8), 5);
        assert_eq!(f.w(new, 0), 0x1122);
        assert_eq!(f.w(new, 2), 0x3344, "count*2 bytes copied");
    }

    #[test]
    fn a1128_1862_removes_at_and_shifts_left() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let buf = Far { off: 0xb000, seg: 0x4000 };
        f.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 3);
        f.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, pack(buf));
        f.put_word(buf, 0x00aa);
        f.put_word(Far { off: buf.off.wrapping_add(2), seg: buf.seg }, 0x00bb);
        f.put_word(Far { off: buf.off.wrapping_add(4), seg: buf.seg }, 0x00cc);
        FUN_1128_1862(&mut f, this, 0);
        assert_eq!(f.dw(this, 4), 2);
        assert_eq!(f.w(buf, 0), 0x00bb);
        assert_eq!(f.w(buf, 2), 0x00cc);
        FUN_1128_1862(&mut f, this, 1);
        assert_eq!(f.dw(this, 4), 1, "removing the last element shifts nothing");
        assert_eq!(f.w(buf, 0), 0x00bb);
    }

    #[test]
    fn a1128_1901_index_of_word() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let buf = Far { off: 0xb000, seg: 0x4000 };
        let val = Far { off: 0xc000, seg: 0x4000 };
        f.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 3);
        f.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, pack(buf));
        f.put_word(buf, 0x11);
        f.put_word(Far { off: buf.off.wrapping_add(2), seg: buf.seg }, 0x22);
        f.put_word(Far { off: buf.off.wrapping_add(4), seg: buf.seg }, 0x33);
        f.put_word(val, 0x22);
        assert_eq!(FUN_1128_1901(&mut f, this, val), 1);
        f.put_word(val, 0x44);
        assert_eq!(FUN_1128_1901(&mut f, this, val), 0xffff_ffff);
    }

    #[test]
    fn a1128_1962_insert_at_with_grow_and_fatal_gates() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let buf = Far { off: 0xb000, seg: 0x4000 };
        let val = Far { off: 0xc000, seg: 0x4000 };
        f.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 2);
        f.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, 8);
        f.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, pack(buf));
        f.put_word(buf, 0x11);
        f.put_word(Far { off: buf.off.wrapping_add(2), seg: buf.seg }, 0x22);
        f.put_word(val, 0x99);
        FUN_1128_1962(&mut f, this, val, 1);
        assert_eq!(f.dw(this, 4), 3);
        assert_eq!(f.w(buf, 0), 0x11);
        assert_eq!(f.w(buf, 2), 0x99);
        assert_eq!(f.w(buf, 4), 0x22, "tail shifted right");
        assert!(f.events.is_empty(), "count < cap → no grow vcall");
        // full → grow vcall fires
        let mut f = Fixture::default();
        f.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 4);
        f.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, 4);
        f.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, pack(buf));
        FUN_1128_1962(&mut f, this, val, 0);
        assert_eq!(f.events, vec![format!("vtbl8({})", fstr(this))]);
        // pos >= count → fatal, no insert
        let mut f = Fixture::default();
        f.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 2);
        FUN_1128_1962(&mut f, this, val, 2);
        assert_eq!(f.events, vec!["1a6d(11c0:2919)".to_string()]);
        assert_eq!(f.dw(this, 4), 2);
    }

    #[test]
    fn a1128_1a49_push_appends_and_grows_when_full() {
        let mut f = Fixture::default();
        let this = Far { off: 0xa000, seg: 0x4000 };
        let buf = Far { off: 0xb000, seg: 0x4000 };
        let val = Far { off: 0xc000, seg: 0x4000 };
        f.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 1);
        f.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, 8);
        f.put_dword(Far { off: this.off.wrapping_add(0xc), seg: this.seg }, pack(buf));
        f.put_word(buf, 0x11);
        f.put_word(val, 0x77);
        FUN_1128_1a49(&mut f, this, val);
        assert_eq!(f.dw(this, 4), 2);
        assert_eq!(f.w(buf, 2), 0x77);
        assert!(f.events.is_empty());
        // full → grow vcall
        let mut f = Fixture::default();
        f.put_dword(Far { off: this.off.wrapping_add(4), seg: this.seg }, 8);
        f.put_dword(Far { off: this.off.wrapping_add(8), seg: this.seg }, 8);
        FUN_1128_1a49(&mut f, this, val);
        assert_eq!(f.events, vec![format!("vtbl8({})", fstr(this))]);
        assert_eq!(f.dw(this, 4), 9);
    }

    #[test]
    fn a1128_1aaa_ctor_allocs_stamps_and_mallocs_doubled_cap() {
        let mut f = Fixture::default();
        let out = FUN_1128_1aaa(&mut f, Far::NULL, 0x21);
        assert_eq!(f.allocs[0], (0x10, out));
        assert_eq!(f.events[0], format!("1078_0059({}, 0x21)", fstr(out)));
        assert_eq!(f.w(out, 0), classes::FILEARR_TAG);
        assert_eq!(f.w(out, 2), SEG_1128);
        // word[out+4] is unseeded → the malloc size is 0 (list_ctor is a
        // fixture no-op); assert the doubled-cap law via a seeded count
        assert_eq!(f.tally, 1);
        let mut f = Fixture::default();
        let this = Far { off: 0xd000, seg: 0x4000 };
        f.put_word(Far { off: this.off.wrapping_add(4), seg: this.seg }, 0x21);
        FUN_1128_1aaa(&mut f, this, 0x10);
        assert_eq!(f.allocs, vec![(0x42, unpack(f.dw(this, 0xc)))], "malloc(word[+4]*2)");
        assert_eq!(f.tally, 1);
    }
}
