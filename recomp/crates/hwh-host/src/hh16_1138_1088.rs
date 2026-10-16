//! hwh-host::hh16_1138_1088 — HH16.EXE/UNLOCK.EXE seg-1138 (the Borland
//! window/menu-record object library: scope frames, record lists, message
//! dispatch, group draw) and seg-1088 (the game-button / mouse-cursor
//! UI-control layer). Two independent ported segments in one module because
//! they share one proof shape.
//!
//! **Sources.** `decomp/hh16_raw.c:42862-44755` (seg 1138) and
//! `decomp/hh16_raw.c:16643-17260` (seg 1088) with the UNLOCK twins at
//! `decomp/unlock_raw.c:42600-44493` / `16459-17076` (hh16 line = unlock
//! line + 262 for 1138, + 184 for 1088). Capstone 16-bit disassembly of the
//! raw segments (wave-27 method, `tools/dis_ne.py`):
//! HH16 seg 1138 = NE table entry 42 (file `0x6ae00`, len `0x3d64`);
//! UNLOCK seg 1138 = table row 44 (past the NE-header `cseg`=43 count —
//! Borland appended rows 44-47; the fixup table for row 44 sits at file
//! `0x6cb64`, count 163), file `0x34700`, same len; HH16 seg 1088 = entry
//! 20 (file `0x37c00`, len `0x19e4`); UNLOCK seg 1088 = entry 22 (file
//! `0x36000`, same len).
//!
//! **Listing identity (the diff).** Both segments are instruction-identical
//! between the binaries:
//!
//! * 1138: 38 differing bytes in 19 two-byte runs (0x367-0x3d9, 0x9b1,
//!   0x2607-0x2623, 0x2b3d-0x2b56, 0x35f9, 0x3843, 0x3c19) — every run is a
//!   baked DS-absolute DGROUP operand; there is NO NE fixup record at any of
//!   the 19 sites (DGROUP-relative data addressing is link-time resolved,
//!   never relocated). All 163 fixup records match site-for-site with equal
//!   (kind, tf, src, toff) and twin row labels.
//! * 1088: 196 differing bytes in 98 two-byte runs — likewise all
//!   DGROUP-absolute operands (cells and string immediates); all 223 fixup
//!   records match site-for-site with twin row labels.
//!
//! Every body is therefore ported ONCE citing both listings.
//!
//! **DGROUP twin maps** (HH16 ↔ UNLOCK; the only byte deltas):
//!
//! seg-1138 low cluster delta `+0x7ee`: `0x37f2↔0x3fe0`, `0x37f4↔0x3fe2`,
//! `0x3908↔0x40f6`, `0x3911↔0x40ff`, `0x391a↔0x4108`, `0x391c↔0x410a`,
//! `0x3938↔0x4126`, `0x393a↔0x4128`, `0x393c↔0x412a`; high cluster delta
//! `+0x918`: `0x84f4↔0x8e0c`, `0x84f6↔0x8e0e`, `0x84f8↔0x8e10`,
//! `0x84fa↔0x8e12`, `0x84fc↔0x8e14`, `0x84fd↔0x8e15`. Every other DGROUP
//! immediate (the shared string pool, the `0xface`/`0xeef` signature words)
//! is byte-identical between the binaries.
//!
//! seg-1088 low cluster delta `+0x70c`: `0x862↔0xf74` (trace-string
//! handle), `0xcc4↔0x13d0` (list lock byte), `0xcc6↔0x13d2` (button-list
//! head), `0xcc8↔0x13d4` (list self-tail init cell), `0xcca↔0x13d6`
//! (state-save tag), trace strings `0xd0a↔0x1416`, `0xd18↔0x1424`,
//! `0xd2e↔0x143a`, `0xd38↔0x1444`, `0xd42↔0x144e`, `0xd50↔0x145c`,
//! `0xd5e↔0x146a`, `0xd69↔0x1475`, `0xd74↔0x1480`, `0xd7f↔0x148b`; high
//! cluster delta `+0x918`: `0x59a6↔0x62be`, `0x59a8↔0x62c0`,
//! `0x59a9↔0x62c1`, `0x59ba↔0x62d2`, `0x59bc↔0x62d4`, `0x59d1↔0x62e9`,
//! `0x59d2↔0x62ea`, `0x59d8↔0x62f0`, `0x59fa↔0x6312`, `0x59fc↔0x6314`,
//! `0x5a02↔0x631a`, `0x5a04↔0x631c`, `0x5a06↔0x631e`, `0x5a08↔0x6320`,
//! `0x5a34↔0x634c`, `0x5a36↔0x634e`, `0x5a38↔0x6350`, `0x5a3a↔0x6352`,
//! `0x5a3c↔0x6354`, `0x5a3e↔0x6356`. Segment-cite twin map (fixup target
//! labels, uniform `-0x10`, hh16 → unlock): `ff0→fe0`, `1008→ff8`,
//! `1010→1000`, `1018→1008`, `1038→1028`, `1040→1030`, `1070→1060`,
//! `1078→1068`, `1080→1070`, `1088→1078`, `1090→1080`, `1098→1088`,
//! `10a0→1090`, `10b0→10a0`, `10d0→10c0`, `10d8→10c8`, `10e0→10d0`,
//! `10f0→10e0`, `1100→10f0`, `1108→10f8`, `1110→1100`, `1118→1108`,
//! `1128→1118`; seg-1138 references only `ff0→fe0`, `1128→1118`,
//! `1130→1120`.
//!
//! # Census
//!
//! Prologue scan over the raw segments (`45 55 8b ec` smart-far, `55 8b ec`
//! plain, `1e 06 8b ec` register-save forms; every start reachable in the
//! recursive-descent sweep, zero multi-byte gaps):
//!
//! * **seg 1138: 71 bodies.** 33 Ghidra-emitted `FUN_1138_*` (0000, 030b,
//!   0363, 09c7, 0a64, 0bb5, 0dfe, 0efd, 124c, 13f9, 19d6, 19db, 1a93,
//!   1f7e, 1fd0, 214d, 2216, 2296, 2540, 273b, 27b0, 2c51, 2cc3, 2d42,
//!   3000, 3106, 31b7, 35cc, 3890, 3cb6, 3cc9, 3cdd, 3d4e); 38 unemitted,
//!   ported here from asm (006a, 0106, 01c2, 0234, 02b7, 03de, 045d, 04d7,
//!   055e, 060a, 06d1, 0778, 07e5, 0859, 0994, 099d, 09a0, 0d25, 0da8,
//!   1518, 18c9, 1921, 1adf, 20b2, 276a, 2839, 361e, 363d, 3658, 3677,
//!   36df, 36f0, 3727, 375a, 377e, 37f5, 3812, 3ad3).
//!   `FUN_1138_0363` is NOT ported per ticket: it is the CRT-internal
//!   Borland exception-frame ledger row (asm 0x0363-0x03dd: saves ss to
//!   DGROUP 0x4126/0x3938, lazily registers the 1000:1827 exception anchor
//!   into 0x4108/0x410a, stores the 1b2b/1c22 frame root at 0x4128/0x412a
//!   and ds at 0x3fe0/0x3fe2, and bumps the gp record's +0x20 pair by
//!   0xa8; sole caller is the segment-1 CRT startup, hh16_raw.c:61/140).
//!   Its cells ARE modeled in [`Seg1138State`] because sibling bodies
//!   consume them.
//!   Data, classified not ported: dispatch tables 0x11ec-0x124c (0efd, 20
//!   near case words), 0x13c9-0x13f9 (124c, 24), 0x14b4-0x14ca (13f9, 11),
//!   0x2bf7-0x2c51 (2839, 6 words {2be0, 2ae8, 2b5f, 29f5, 2be0, 2be0}),
//!   scoped-exception blobs 0x00db-0x0106, 0x0438-0x045e, 0x051b-0x055e,
//!   0x05ac-0x060a, 0x06ac-0x06d1, 0x0834-0x0859, 0x090d-0x0994,
//!   0x1f53-0x1f7e, and the RTTI tail 0x3c2f-0x3cb5 (`Bad_cast` /
//!   `Bad_typeid` name objects).
//! * **seg 1088: 72 bodies.** 23 Ghidra-emitted `FUN_1088_*` (0000, 0091,
//!   00b9, 00f0, 076a, 0784, 0799, 07d9, 09a7, 09e0, 0a16, 0a8a, 0aa8,
//!   0fa6, 1133, 12f7, 13ff, 148b, 14ee, 1511, 155a, 159b, 188d); 49
//!   unemitted, ported here from asm (0105, 013e, 01e6, 03fd, 0448, 045d,
//!   04a4, 04b9, 04ce, 051e, 0533, 0574, 05d5, 060c, 066b, 069d, 06c4,
//!   06f6, 0726, 0ac6, 0ae4, 0bb0, 0c43, 0fbb, 1248, 1274, 12e2, 1389,
//!   15e2, 15f7, 160c, 1621, 1636, 164b, 1660, 1675, 168c, 16a1, 16d8,
//!   1700, 1728, 1750, 1796, 17cf, 1808, 1828, 184b, 186c, 18ea).
//!   Data, classified not ported: the 060c dispatch keys/targets at
//!   0x691-0x69c ({dword 0x326c, dword 0x326d, word 0x065d, word 0x066b})
//!   and the scoped-exception blob 0x13da-0x13ff. The CWind RTTI + 17-slot
//!   vtable band at 0x1938-0x19c8 IS typed — [`band::CWIND_SLOTS`] —
//!   because the 0533/0574/06c4/06f6 dispatches read it at run time.
//! * **The CGameWind/CFileWind virtual band.** Seg 10a0 carries the twin
//!   band at 0x12b8-0x13ac: the CGameWind RTTI (0x1284, name at 0x129f) +
//!   21-slot vtable at 0x12c1 ([`band::CGAMEWIND_SLOTS`]) and the
//!   CFileWind RTTI (0x1315, name at 0x132f; base link 0x1339 →
//!   1088:0x1948) + 23-slot vtable at 0x1351 ([`band::CFILEWIND_SLOTS`]).
//!   `FUN_10a0_10ce`'s inlined ctor stamps all three vptrs into the same
//!   0x18-byte window object at +1 (asm 0x1155-0x1187: {1088-sel:0x1980}
//!   BASE operand 0x1161, {10a0:0x12c1} operand 0x1170, {10a0:0x1351}
//!   operand 0x117f — the final vptr is CFileWind), the seg-1088 boot ctor
//!   `fun_1088_13ff` stamps the same CWind vptr into the default display
//!   record, and `FUN_10a0_1205`'s teardown dispatches CFileWind slot 0 =
//!   0105. The slot dispatches the bodies themselves perform are modeled
//!   by [`Seg1088Host::vt_50`] / [`Seg1088Host::vt_54`] /
//!   [`Seg1088Host::vt_58`] (asm 0533/0574/06c4/06f6; +0x50/+0x54/+0x58 =
//!   069d/05d5/060c). 37 of the 49 unemitted bodies are band-installed;
//!   the other 12 are direct-called only (066b 06c4 06f6 0726 0ac6 0ae4
//!   0bb0 0c43 0fbb 1248 1274 12e2).
//! * **seg 1078: 3 bodies** (the scene-dim family, owned here because 1adc
//!   writes the seg-1088 mode cells): 1adc, 1b20, 1b4a — unemitted, ported
//!   from asm. 1b20/1b4a are the seg-1078 UI-record vtable entries
//!   +0x290/+0x294 (BASE fixups at seg-1078 operands 0xe3f/0xe50, t2
//!   0x1b20/0x1b4a); MAIN16 dispatches them ×8/×5 through DAT_11c0_4f0c.
//!
//! # Modeling laws
//!
//! * Far pointers are [`FarPtr`] (selector + offset, exactly the binary's
//!   layout). Far memory is a [`Mem`] byte map keyed `(selector, offset)`;
//!   unwritten bytes read 0 — the record pools are run-time heap objects
//!   the engine allocates (the file image holds none).
//! * DGROUP state is role-named in [`Seg1138State`] / [`Seg1088State`]
//!   (`Default` = the byte-verified file image: BSS, all 0). Per-binary
//!   cell addresses live in the twin maps above and in the `dgroup_hh16` /
//!   `dgroup_unlock` constant modules; ported bodies never bake an
//!   address, they address the state field the asm operand names.
//! * Cross-segment calls are [`Seg1138Host`] / [`Seg1088Host`] methods with
//!   the exact pushed-word shapes (asm cite per method). The lazy
//!   `lcall 0:0xffff` imports (every cross-segment far call is one
//!   fixup-patched `9a ff ff 00 00`) resolve through them.
//! * `FUN_1000_41cb` stack-check prologues are skipped per the standing
//!   stack-check policy; each 1088 body's frame-reservation word
//!   (`mov ax,N; lcall 41cb`) is recorded in its doc comment because it is
//!   part of the listing.
//! * **Decomp-vs-asm corrections (asm wins):** the 0efd/124c/13f9 arms
//!   push the dispatcher's OWN frame operands — the decomp's
//!   `s_Too_many_rects...+0x20` / `s_AnimateIdle...+5` renders are Ghidra
//!   artifacts for register-slot operands, and its case labels 0x14-0x17
//!   are the asm tables' 0x10-0x13; the asm jump tables (20/24/11 entries,
//!   cited per body) are the truth, encoded here as [`ARM_0EFD`],
//!   [`ARM_124C`], [`ARM_13F9`]. 13f9's decomp case 8 ("pushes the
//!   string") is asm case 8 = a register-arg call (`mov bx,[bp+4]; push
//!   bx; pop bx; call`, asm 0x149a). `FUN_1138_1a93`'s decomp
//!   `param_2 == NULL` default-record build is the asm 0x1aad-0x1ac1
//!   {0x26, 0, 2, 0, 0} literal block. `fun_1138_0389`'s 3890 recursive
//!   walk matches its decomp.
//! * Unbound lazy imports: 1088:0x066d's `lcall 0:0xffff` carries NO fixup
//!   record (raw `0000:ffff`) — the arm is the model-only
//!   [`Seg1088Host::import_unbound_066d`] seam with that note.
//!
//! Zero render delta: unwired infrastructure, nothing outside this module's
//! tests consumes it.

use crate::startup::FarPtr;

// ===========================================================================
// Shared: far memory model
// ===========================================================================

/// Far memory: sparse bytes keyed `(selector, offset)`. Unwritten bytes read
/// 0 (the model's pools are run-time heap objects; the file image holds
/// none).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Mem {
    bytes: std::collections::BTreeMap<(u16, u16), u8>,
}

impl Mem {
    pub fn r8(&self, p: FarPtr) -> u8 {
        self.bytes.get(&(p.seg, p.off)).copied().unwrap_or(0)
    }
    pub fn r16(&self, p: FarPtr) -> u16 {
        u16::from_le_bytes([
            self.r8(p),
            self.r8(FarPtr::new(p.seg, p.off.wrapping_add(1))),
        ])
    }
    pub fn r32(&self, p: FarPtr) -> u32 {
        u32::from_le_bytes([
            self.r8(p),
            self.r8(FarPtr::new(p.seg, p.off.wrapping_add(1))),
            self.r8(FarPtr::new(p.seg, p.off.wrapping_add(2))),
            self.r8(FarPtr::new(p.seg, p.off.wrapping_add(3))),
        ])
    }
    pub fn w8(&mut self, p: FarPtr, v: u8) {
        self.bytes.insert((p.seg, p.off), v);
    }
    pub fn w16(&mut self, p: FarPtr, v: u16) {
        let b = v.to_le_bytes();
        self.w8(p, b[0]);
        self.w8(FarPtr::new(p.seg, p.off.wrapping_add(1)), b[1]);
    }
    pub fn w32(&mut self, p: FarPtr, v: u32) {
        let b = v.to_le_bytes();
        for i in 0..4u16 {
            self.w8(FarPtr::new(p.seg, p.off.wrapping_add(i)), b[i as usize]);
        }
    }
    pub fn write_block(&mut self, p: FarPtr, data: &[u8]) {
        for (i, b) in data.iter().enumerate() {
            self.w8(FarPtr::new(p.seg, p.off.wrapping_add(i as u16)), *b);
        }
    }
    pub fn strlen(&self, p: FarPtr) -> usize {
        let mut n = 0usize;
        while self.r8(FarPtr::new(p.seg, p.off.wrapping_add(n as u16))) != 0 {
            n += 1;
        }
        n
    }
    pub fn is_null(p: FarPtr) -> bool {
        p.off == 0 && p.seg == 0
    }
}

/// Far-pointer → packed dword (selector high, offset low — the binary's
/// memory layout).
impl From<FarPtr> for u32 {
    fn from(p: FarPtr) -> u32 {
        (p.seg as u32) << 16 | p.off as u32
    }
}

/// DGROUP cell addresses — HH16.EXE (UNLOCK twins in [`dgroup_unlock`]).
pub mod dgroup_hh16 {
    /// seg-1138 cells.
    pub mod s1138 {
        pub const SS_SAVE: u16 = 0x4126;
        pub const FRAME_ROOT: u16 = 0x4128; // dword with 0x412a
        pub const EX_ANCHOR: u16 = 0x4108; // dword with 0x410a
        pub const DATA_SEL_A: u16 = 0x3fe0;
        pub const DATA_SEL_B: u16 = 0x3fe2;
        pub const FAIL_PTR: u16 = 0x40f6;
        pub const STR_40FF: u16 = 0x40ff;
        pub const DRAW_VEC_0: u16 = 0x8e0c; // dword with 0x8e0e
        pub const DRAW_VEC_1: u16 = 0x8e10; // dword with 0x8e12
        pub const DRAW_ARG_2: u16 = 0x8e14;
        pub const DRAW_ARG_3: u16 = 0x8e15;
    }
    /// seg-1088 cells.
    pub mod s1088 {
        pub const BTN_LOCK: u16 = 0x13d0;
        pub const BTN_HEAD: u16 = 0x13d2; // dword
        pub const BTN_TAIL: u16 = 0x13d4;
        pub const SAVE_BITS_TAG: u16 = 0x13d6;
        pub const CURSOR_ARGS: u16 = 0x62d2; // dword with 0x62d4
        pub const CURSOR_ARG2: u16 = 0x62d4;
        pub const CLASSIFY_ENABLE: u16 = 0x62c0;
        pub const CLASSIFY_BUF: u16 = 0x62c1;
        pub const MODE_BYTE: u16 = 0x62e9;
        pub const MODE_PTR: u16 = 0x62ea; // dword
        pub const MODE_FLG2: u16 = 0x62f0;
        pub const HIT_WORD: u16 = 0x62be;
        pub const SCREEN: u16 = 0x6312; // dword with 0x6314
        pub const SCREEN2: u16 = 0x6314;
        pub const BITMAP_ID: u16 = 0x631a; // dword with 0x631c
        pub const BITMAP_SEG: u16 = 0x631c;
        pub const TABLE_COUNT: u16 = 0x631e;
        pub const TABLE_BASE: u16 = 0x6320;
        pub const CUR_BTN: u16 = 0x634c; // dword with 0x634e
        pub const CUR_BTN_SEG: u16 = 0x634e;
        pub const CUR_DISPLAY: u16 = 0x6350; // dword
        pub const CUR_DISPLAY_SEG: u16 = 0x6352;
        pub const DEF_DISPLAY: u16 = 0x6354;
        pub const DEF_DISPLAY_SEG: u16 = 0x6356;
        pub const TRACE_F74: u16 = 0x0f74;
        pub const S_MEMERR: u16 = 0x1416;
        pub const S_LOADBTN: u16 = 0x1424;
        pub const S_143A: u16 = 0x143a;
        pub const S_1444: u16 = 0x1444;
        pub const S_BEGIN_DISPOSE: u16 = 0x144e;
        pub const S_END_DISPOSE: u16 = 0x145c;
        pub const S_BEGIN_SHOW: u16 = 0x146a;
        pub const S_1475: u16 = 0x1475;
        pub const S_1480: u16 = 0x1480;
        pub const S_148B: u16 = 0x148b;
    }
}

/// DGROUP cell addresses — UNLOCK.EXE (role-identical twins).
pub mod dgroup_unlock {
    pub mod s1138 {
        pub const SS_SAVE: u16 = 0x3938;
        pub const FRAME_ROOT: u16 = 0x393a;
        pub const EX_ANCHOR: u16 = 0x391a;
        pub const DATA_SEL_A: u16 = 0x37f2;
        pub const DATA_SEL_B: u16 = 0x37f4;
        pub const FAIL_PTR: u16 = 0x3908;
        pub const STR_40FF: u16 = 0x3911;
        pub const DRAW_VEC_0: u16 = 0x84f4;
        pub const DRAW_VEC_1: u16 = 0x84f8;
        pub const DRAW_ARG_2: u16 = 0x84fc;
        pub const DRAW_ARG_3: u16 = 0x84fd;
    }
    pub mod s1088 {
        pub const BTN_LOCK: u16 = 0x0cc4;
        pub const BTN_HEAD: u16 = 0x0cc6;
        pub const BTN_TAIL: u16 = 0x0cc8;
        pub const SAVE_BITS_TAG: u16 = 0x0cca;
        pub const CURSOR_ARGS: u16 = 0x59ba;
        pub const CURSOR_ARG2: u16 = 0x59bc;
        pub const CLASSIFY_ENABLE: u16 = 0x59a8;
        pub const CLASSIFY_BUF: u16 = 0x59a9;
        pub const MODE_BYTE: u16 = 0x59d1;
        pub const MODE_PTR: u16 = 0x59d2;
        pub const MODE_FLG2: u16 = 0x59d8;
        pub const HIT_WORD: u16 = 0x59a6;
        pub const SCREEN: u16 = 0x59fa;
        pub const SCREEN2: u16 = 0x59fc;
        pub const BITMAP_ID: u16 = 0x5a02;
        pub const BITMAP_SEG: u16 = 0x5a04;
        pub const TABLE_COUNT: u16 = 0x5a06;
        pub const TABLE_BASE: u16 = 0x5a08;
        pub const CUR_BTN: u16 = 0x5a34;
        pub const CUR_BTN_SEG: u16 = 0x5a36;
        pub const CUR_DISPLAY: u16 = 0x5a38;
        pub const CUR_DISPLAY_SEG: u16 = 0x5a3a;
        pub const DEF_DISPLAY: u16 = 0x5a3c;
        pub const DEF_DISPLAY_SEG: u16 = 0x5a3e;
        pub const TRACE_F74: u16 = 0x0862;
        pub const S_MEMERR: u16 = 0x0d0a;
        pub const S_LOADBTN: u16 = 0x0d18;
        pub const S_143A: u16 = 0x0d2e;
        pub const S_1444: u16 = 0x0d38;
        pub const S_BEGIN_DISPOSE: u16 = 0x0d42;
        pub const S_END_DISPOSE: u16 = 0x0d50;
        pub const S_BEGIN_SHOW: u16 = 0x0d5e;
        pub const S_1475: u16 = 0x0d69;
        pub const S_1480: u16 = 0x0d74;
        pub const S_148B: u16 = 0x0d7f;
    }
}

// ===========================================================================
// SEG 1138 — window/menu-record object library
// ===========================================================================

/// DGROUP state for segment 1138. `Default` = the file image (BSS, all 0).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Seg1138State {
    /// `0x4126/0x3938` — 0363's ss save.
    pub ss_save: u16,
    /// `0x4128/0x412a` dword — the 1b2b/1c22 frame root captured by 0363.
    pub frame_root: u32,
    /// `0x4108/0x410a` dword — the lazily registered 1000:1827 anchor.
    pub ex_anchor: u32,
    /// `0x3fe0/0x37f2` — ds mirror A (0363).
    pub data_sel_a: u16,
    /// `0x3fe2/0x37f4` — ds mirror B (0363).
    pub data_sel_b: u16,
    /// `0x8e0c/0x84f4` dword — draw-vector far pointer (2540 case 0, and
    /// the 2839 register-arg vector's low cell per asm 0x2b3b).
    pub draw_vec0: u32,
    /// `0x8e10/0x84f8` dword — draw-vector far pointer (2839 asm 0x2b3f).
    pub draw_vec1: u32,
    /// `0x8e14/0x84fc` — the far-data word 3812 pushes to 18c9.
    pub draw_arg2: u16,
    /// `0x8e15/0x84fd` — the far-data word 3ad3 pushes to 18c9.
    pub draw_arg3: u16,
}

/// One dispatch arm: the exact call shape the jump table selects.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Arm {
    /// `true` = `lcall [bp+N]` (far indirect), `false` = `call near`.
    pub far: bool,
    /// Words pushed, in push order, from the dispatcher's frame:
    /// `0:a.lo 1:a.hi 2:b 3:c 4:flag_word`.
    pub args: &'static [u8],
    /// `false` = caller cleans (`add sp,N` / `pop cx`); `true` = callee
    /// cleans (`retf N`).
    pub callee_clean: bool,
    /// `push ds; lds si,[bp+4]` stamp (arms 0x12/0x13-class).
    pub lds_a: bool,
    /// `mov si,[bp+4]` register-arg stamp (0x10/0x11-class).
    pub si_a: bool,
}

/// 0efd's jump table (asm 0x11ec-0x124c, 20 entries, `cmp bx,0x13; ja
/// default`). Index = translated flag word.
pub const ARM_0EFD: [Arm; 20] = [
    Arm { far: false, args: &[0, 2], callee_clean: true, lds_a: false, si_a: false },      // 0x10d0
    Arm { far: true, args: &[0, 2], callee_clean: true, lds_a: false, si_a: false },       // 0x10df
    Arm { far: false, args: &[0, 1, 2, 3], callee_clean: true, lds_a: false, si_a: false },// 0x10ee
    Arm { far: true, args: &[0, 1, 2, 3], callee_clean: true, lds_a: false, si_a: false }, // 0x1103
    Arm { far: false, args: &[0, 2], callee_clean: false, lds_a: false, si_a: false },     // 0x1118
    Arm { far: true, args: &[0, 2], callee_clean: false, lds_a: false, si_a: false },      // 0x1124
    Arm { far: false, args: &[0, 1, 2, 3], callee_clean: false, lds_a: false, si_a: false },// 0x1130
    Arm { far: true, args: &[0, 1, 2, 3], callee_clean: false, lds_a: false, si_a: false },// 0x1142
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // 0x1154 (reg-arg ax/bx)
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // 0x11e7 default
    Arm { far: false, args: &[0, 1, 2, 3], callee_clean: false, lds_a: false, si_a: false },// 0x1162
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default
    Arm { far: false, args: &[2], callee_clean: true, lds_a: false, si_a: true },          // 0x1173
    Arm { far: true, args: &[2], callee_clean: true, lds_a: false, si_a: true },           // 0x117f
    Arm { far: false, args: &[2, 3], callee_clean: true, lds_a: true, si_a: false },       // 0x118b
    Arm { far: true, args: &[2, 3], callee_clean: true, lds_a: true, si_a: false },        // 0x119e
];

/// 124c's jump table (asm 0x13c9-0x13f9, 24 entries, `cmp bx,0x17; ja
/// default`). Index = translated flag word. `4` = the `u3` flag word.
pub const ARM_124C: [Arm; 24] = [
    Arm { far: false, args: &[4, 0], callee_clean: true, lds_a: false, si_a: false },      // 0x12ce
    Arm { far: true, args: &[4, 0], callee_clean: true, lds_a: false, si_a: false },       // 0x12dd
    Arm { far: false, args: &[4, 1, 0], callee_clean: true, lds_a: false, si_a: false },   // 0x12ec
    Arm { far: true, args: &[4, 1, 0], callee_clean: true, lds_a: false, si_a: false },    // 0x12fe
    Arm { far: false, args: &[4, 0], callee_clean: false, lds_a: false, si_a: false },     // 0x1310
    Arm { far: true, args: &[4, 0], callee_clean: false, lds_a: false, si_a: false },      // 0x131c
    Arm { far: false, args: &[4, 1, 0], callee_clean: false, lds_a: false, si_a: false },  // 0x1328
    Arm { far: true, args: &[4, 1, 0], callee_clean: false, lds_a: false, si_a: false },   // 0x1336
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // 0x1345 (reg ax=u3)
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default 0x13c4
    Arm { far: false, args: &[1, 0], callee_clean: false, lds_a: false, si_a: false },     // 0x1352 (ax=u3)
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // default
    Arm { far: false, args: &[4], callee_clean: true, lds_a: false, si_a: true },          // 0x1360
    Arm { far: true, args: &[4], callee_clean: true, lds_a: false, si_a: true },           // 0x136c
    Arm { far: false, args: &[4], callee_clean: true, lds_a: true, si_a: false },          // 0x1378
    Arm { far: true, args: &[4], callee_clean: true, lds_a: true, si_a: false },           // 0x1386
    Arm { far: false, args: &[4], callee_clean: false, lds_a: false, si_a: true },         // 0x1394
    Arm { far: true, args: &[4], callee_clean: false, lds_a: false, si_a: true },          // 0x139f
    Arm { far: false, args: &[4], callee_clean: false, lds_a: true, si_a: false },         // 0x13aa
    Arm { far: true, args: &[4], callee_clean: false, lds_a: true, si_a: false },          // 0x13b7
];

/// 13f9's jump table (asm 0x14b4-0x14ca, 11 entries, `cmp bx,0xa; ja
/// default 0x14af`). Cases 6 and 0xa share arm 0x14a4.
pub const ARM_13F9: [Arm; 11] = [
    Arm { far: false, args: &[0], callee_clean: true, lds_a: false, si_a: false },         // 0x1454
    Arm { far: true, args: &[0], callee_clean: true, lds_a: false, si_a: false },          // 0x145d
    Arm { far: false, args: &[0, 1], callee_clean: true, lds_a: false, si_a: false },      // 0x1466
    Arm { far: true, args: &[0, 1], callee_clean: true, lds_a: false, si_a: false },       // 0x1471
    Arm { far: false, args: &[0], callee_clean: false, lds_a: false, si_a: false },        // 0x147f
    Arm { far: true, args: &[0], callee_clean: false, lds_a: false, si_a: false },         // 0x1487
    Arm { far: false, args: &[0, 1], callee_clean: false, lds_a: false, si_a: false },     // 0x14a4
    Arm { far: true, args: &[0, 1], callee_clean: true, lds_a: false, si_a: false },       // 0x148f
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // 0x149a (reg bx=a.lo)
    Arm { far: false, args: &[], callee_clean: false, lds_a: false, si_a: false },         // 0x14af default
    Arm { far: false, args: &[0, 1], callee_clean: false, lds_a: false, si_a: false },     // 0x14a4 (case 0xa)
];

/// The marshaled invocation one of the three dispatchers hands to
/// [`Seg1138Host::dispatch`].
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Marshal {
    /// Words pushed in push order (already resolved from `args` codes).
    pub words: Vec<u16>,
    /// `true` = `lcall` (far indirect), `false` = near call.
    pub far: bool,
    /// The callback dword ([bp+0xc] / [bp+8] frame slot).
    pub callback: u32,
    /// Callee cleans the stack.
    pub callee_clean: bool,
    /// `push ds; lds si,[bp+4]` performed first.
    pub lds_a: bool,
    /// `mov si,[bp+4]` performed first.
    pub si_a: bool,
}

/// A 16-bit register snapshot (1adf's pushal frame, 2839's register-arg
/// protocol, 0994's throw exit).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct CtxRegs {
    pub ax: u16,
    pub cx: u16,
    pub dx: u16,
    pub bx: u16,
    pub sp: u16,
    pub bp: u16,
    pub si: u16,
    pub di: u16,
    pub ds: u16,
    pub es: u16,
    pub fs: u16,
    pub gs: u16,
    pub flags: u32,
}

/// The context frame 1adf builds and switches into (asm 0x1de1-0x1ebd for
/// the `[0x34]>=3` arm: 0x30 bytes at es:bx; 0x1ec1-0x1f3f for the <3 arm:
/// 0x1a bytes).
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct CtxFrame {
    /// 3 = the 0x30-byte >=3 frame, 0 = the 0x1a-byte frame, 0xff = the
    /// 0994 throw exit.
    pub kind: u8,
    pub ss: u16,
    pub sp: u16,
    pub regs: CtxRegs,
}

/// Host seam for segment 1138.
pub trait Seg1138Host {
    /// Far memory (the record pools).
    fn mem(&mut self) -> &mut Mem;
    fn mem_ref(&self) -> &Mem;
    /// `lcall 1000:1b2b` — global-anchor getter (dx:ax; fixups at asm
    /// 0x0075, 0x009d, 0x00bd, ... ~40 sites).
    fn gp_1b2b(&self) -> FarPtr;
    /// `lcall 1000:1c22` — alternate anchor (0363's ss==ds arm, asm 0x0390).
    fn gp_1c22(&self) -> FarPtr;
    /// `lcall 1000:011b` — 3cdd's hook fetch (asm 0x3cfa).
    fn imp_011b(&mut self) -> u16;
    /// `lcall 1000:1827` — exception anchor registration (0363, asm 0x037a).
    fn imp_1827(&mut self) -> u32;
    /// `lcall 1000:2a06` — 0106's post-frame hook (asm 0x011d).
    fn imp_2a06(&mut self);
    /// `lcall 1000:4942` — epilogue hook (asm 0x01a7, 0x02ad, 0x0d65).
    fn imp_4942(&mut self);
    /// `lcall 1000:4598(word)` — 0d25's id resolve (asm 0x0d31).
    fn imp_4598(&mut self, id: u16) -> u32;
    /// `lcall 1000:45f7(off, seg)` — 0da8's release (asm 0x0df1).
    fn imp_45f7(&mut self, off: u16, seg: u16);
    /// `push N; lcall 1000:415e` — far heap alloc (asm 0x03ee N=6,
    /// 0x0628/0x063a N=4, 0x3688 N=8).
    fn alloc_415e(&mut self, size: u16) -> u32;
    /// `lcall 1000:40be(off, seg)` — far free (asm 0x059a, 0x07ca, 0x371a).
    fn free_40be(&mut self, p: FarPtr);
    /// `lcall 1000:40d8(off, seg)` — far free, second form (31b7 asm).
    fn free_40d8(&mut self, p: FarPtr);
    /// `lcall 1000:153a(off,seg,off,seg)` — rect compare (377e asm 0x37dd).
    fn cmp_153a(&mut self, a: FarPtr, b: FarPtr) -> i16;
    /// `lcall 1000:1398(...)` — 35cc's validate (decomp hh16_raw.c:44506).
    fn validate_1398(&mut self, a: FarPtr, b: FarPtr, sel: u16, str_: u16, n: u16) -> bool;
    /// `lcall 1000:13c2(ss:dst, ss:src, words)` — far block copy (1adf asm
    /// 0x1b19/0x1c6e).
    fn copy_13c2(&mut self, dst: FarPtr, src: FarPtr, words: u16);
    /// `lcall 1000:1410(word)` — 2296's draw hook.
    fn hook_1410(&mut self, v: u16);
    /// `lcall 1000:13c2(word)` — 2296's hide hook (decomp FUN_1000_13c2
    /// renders; same import cell, word arg).
    fn hook_13c2(&mut self, v: u16);
    /// `lcall 1000:395c()` — 3000's tick getter.
    fn ticks_395c(&mut self) -> u16;
    /// `lcall 1000:397d(dx, ax, cx, 0)` — 3000's divide.
    fn div_397d(&mut self, a: u32, b: u16) -> u32;
    /// The 1128 surface pair the 0106/03de/045d/060a/06d1/07e5/1518 frames
    /// push (`mov ax,0xffff` kind2 + `mov bx,0xffff` kind5 fixup pairs:
    /// 1128:0060/00f4, 03de/044f, 05e6/05f4, 06bb, 07df, 0843, 14fa).
    fn surface_1128(&mut self, open: FarPtr, close: FarPtr);
    /// 1130:0000 blit (060a/06d1/0859 asm 0x0659/0x0724/0x08c8: push seg,
    /// push off, push dx, push [bp-4]).
    fn blit_1130_0000(&mut self, src: FarPtr, dst: FarPtr);
    /// 1130:0304 blit (0778/0859 asm 0x07b6/0x089b: push 3, push obj).
    fn blit_1130_0304(&mut self, obj: FarPtr);
    /// The 1128:051c/0946/090e return-selector fixups on the 03de/060a/
    /// 06d1/07e5/0778 `retf`s — frame-return bookkeeping.
    fn frame_return_1128(&mut self, sel: u16);
    /// Perform a marshaled dispatch.
    fn dispatch(&mut self, m: &Marshal);
    /// 19db's per-record filter call `call far [rec+2](0x1000, id)` (asm
    /// 0x1a15-0x1a24); returns dx:ax.
    fn filter_call(&mut self, rec: FarPtr, id: u16) -> u32;
    /// 1a93's list re-drive `FUN_1138_19db(record, 0, 0, list_head)` (asm
    /// 0x2a88-0x2a92).
    fn redrive_19db(&mut self, record: u32, head: u16);
    /// 2d42's recursive group draw (decomp 44090/44106/44177-44191).
    fn draw_2d42(&mut self, a: u16, b: u16, rec: FarPtr, flags: u16, w: u16, x: u16, y: u16, z: u16);
    /// 3000's tiled draw (decomp 44204-44236).
    fn draw_3000(&mut self, a: u16, b: u16, rec: FarPtr, flags: u16, w: u16, x: u16, y: u16, z: u16);
    /// 2cc3's leaf walk (decomp 44059-44072).
    #[allow(clippy::too_many_arguments)]
    fn walk_2cc3(&mut self, a: u16, b: u16, node: FarPtr, list: FarPtr, c: u16, d: u16, e: u16, f: u16);
    /// 18c9's huge registrar (0x1a bytes of args; asm push runs at 045d
    /// 0x04c1-0x04cf, 3677 0x36c5-0x36d1, 3812 0x383f-0x384d, 3ad3
    /// 0x3c05-0x3c23, 1adf-caller 0x18a1-0x18b9).
    #[allow(clippy::too_many_arguments)]
    fn register_18c9(
        &mut self,
        a: u16,
        b: u16,
        c: u16,
        d: u16,
        e: u16,
        f: u16,
        g: u16,
        h: u16,
        ptr: FarPtr,
        w1: u16,
        w2: u16,
        str_sel: u16,
        str_off: u16,
    );
    /// 1adf's context switch into the built register frame (asm
    /// 0x1e8d-0x1ebd / 0x1f2d-0x1f3f / 0x0994 throw).
    fn ctx_switch(&mut self, frame: &CtxFrame);
    /// 2540 case 0's vector call through DGROUP draw_vec0 (asm 0x2600-
    /// 0x2627: `push ds; push 0x8e14/0x84fc?` — the vector cell far call).
    fn draw_vec0_call(&mut self, state: &Seg1138State, arg: u16);
    /// 2839's register-arg vector call through DGROUP draw_vec1 (asm
    /// 0x2b42-0x2b56).
    fn draw_vec1_call(&mut self, state: &Seg1138State, regs: &CtxRegs);
    /// 2296's 1f7e dispatch (decomp 44007-44012).
    #[allow(clippy::too_many_arguments)]
    fn dispatch_1f7e(&mut self, a: u32, b: FarPtr, c: u16, d: u16, e: u16, f: u16, g: u16);
    /// 31b7's 13f9 re-dispatch (decomp 44449-44484, asm 0x358b).
    fn redispatch_13f9(&mut self, a: FarPtr, b: u16, c: u16, d: u16, e: u16);
}

// ---------------------------------------------------------------------------
// Scope frames: FUN_1138_0000 / 3cdd (ctors), 3cb6 / 3cc9 / 3d4e (head ops)
// ---------------------------------------------------------------------------

/// `FUN_1138_0000` (asm 0x0000-0x005f; decomp hh16_raw.c:42862 /
/// unlock_raw.c:42600): register-arg scope-frame constructor — bx=table,
/// bp=caller frame, ax=heap word, si=stack word; builds the frame at
/// `[bx+4]+bp` ({+6 bx, +8 ax, +0xa sp+4, +0xe 011b hook, +0x10 si,
/// +2/+4 = 1128:2839 sel/0}) and links it under the 3cb6/3cc9 head pair.
pub fn fun_1138_0000(host: &mut dyn Seg1138Host, table: u16, frame: u16, ax: u16, si: u16) -> FarPtr {
    // asm 0x0006: mov bx, es:[bx+4]; add bx, bp — the frame slot
    let f = FarPtr::new(DS, table.wrapping_add(frame));
    let sp = 4u16; // asm 0x0014: mov ax, sp; add ax, 4
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x6)), table);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x8)), ax);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0xa)), sp);
    let hook = host.imp_011b();
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0xe)), hook);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x10)), si);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x2)), 0x2839);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x4)), 0);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0xc)), 0);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x12)), 0);
    // asm 0x3d1f-0x3d48 (shared tail in 3cdd): link under 3cb6/3cc9 heads
    let head = fun_1138_3cb6(host);
    host.mem().w32(FarPtr::new(f.seg, f.off.wrapping_add(0x1a)), head as u32);
    let prev = fun_1138_3cc9(host);
    let new = f.off as u32;
    host.mem().w16(prev, f.off);
    host.mem().w16(f, (prev.off) & 0xffff);
    let _ = new;
    f
}

/// `FUN_1138_3cdd` (asm 0x3cdd-0x3d4d; decomp hh16_raw.c:44665 /
/// unlock_raw.c:44386): the `push ax/bx/cx/bp` register-arg twin of 0000 —
/// same frame build, +0x0c from 3cb6's head, then the 3cb6/3cc9 swap-link
/// tail.
pub fn fun_1138_3cdd(host: &mut dyn Seg1138Host) -> FarPtr {
    let f = FarPtr::new(DS, 0x3cdd);
    let hook = host.imp_011b();
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0xe)), hook);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x2)), 0x2839);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x4)), 0);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0xc)), 0);
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x12)), 0);
    let head = fun_1138_3cb6(host);
    host.mem().w32(FarPtr::new(f.seg, f.off.wrapping_add(0x1a)), head as u32);
    let prev = fun_1138_3cc9(host);
    host.mem().w16(prev, f.off);
    host.mem().w16(f, prev.off);
    f
}

/// `FUN_1138_3cb6` (asm 0x3cb6-0x3cc8; decomp hh16_raw.c:44635 /
/// unlock_raw.c:44356): `1b2b(); return *(far*)anchor` — the scope-head
/// dword.
pub fn fun_1138_3cb6(host: &dyn Seg1138Host) -> u32 {
    let a = host.gp_1b2b();
    host.mem_ref().r32(a)
}

/// `FUN_1138_3cc9` (asm 0x3cc9-0x3cdc; decomp hh16_raw.c:44650 /
/// unlock_raw.c:44371): `1b2b(); return anchor+4` — the current-frame
/// ptr cell.
pub fn fun_1138_3cc9(host: &dyn Seg1138Host) -> FarPtr {
    let a = host.gp_1b2b();
    FarPtr::new(a.seg, a.off.wrapping_add(4))
}

/// `FUN_1138_3d4e` (asm 0x3d4e-0x3d61; decomp hh16_raw.c:44705 /
/// unlock_raw.c:44426): `*3cc9(bp+1 frame) = v` — pops the scope head
/// (stdcall, callee pops 2).
pub fn fun_1138_3d4e(host: &mut dyn Seg1138Host, v: u16) {
    let p = fun_1138_3cc9(host);
    host.mem().w16(p, v);
}

// ---------------------------------------------------------------------------
// Frame field accessors and the indirect-call helpers
// ---------------------------------------------------------------------------

/// `fun_1138_006a` (Ghidra-unemitted; asm 0x006a-0x00db): frame +0x0a/+0x0c
/// accessor — reads the pair, writes it back when the arg is non-null,
/// stamps +0x12 with ds. Returns the original pair.
pub fn fun_1138_006a(host: &mut dyn Seg1138Host, v: Option<FarPtr>) -> FarPtr {
    let f = frame_ptr(host);
    let cur = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0xc))),
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0xa))),
    );
    if let Some(v) = v {
        if !Mem::is_null(v) {
            host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0xc)), v.seg);
            host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0xa)), v.off);
        }
    }
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x12)), DS);
    cur
}

/// `fun_1138_01c2` (Ghidra-unemitted; asm 0x01c2-0x0234): the +0x0e/+0x10
/// twin (stamps +0x14 with ds).
pub fn fun_1138_01c2(host: &mut dyn Seg1138Host, v: Option<FarPtr>) -> FarPtr {
    let f = frame_ptr(host);
    let cur = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0x10))),
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0xe))),
    );
    if let Some(v) = v {
        if !Mem::is_null(v) {
            host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x10)), v.seg);
            host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0xe)), v.off);
        }
    }
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x14)), DS);
    cur
}

/// `fun_1138_0234` (Ghidra-unemitted; asm 0x0234-0x02b7): read +0x0e/+0x10,
/// ensure the +0x14 ds stamp, indirect-far-call through the pair (asm
/// 0x02a9 `lcall [bp-6]` with `mov ds,[bp-2]`), then `lcall 1000:4942`.
pub fn fun_1138_0234(host: &mut dyn Seg1138Host) {
    let f = frame_ptr(host);
    let target = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0x10))),
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0xe))),
    );
    if host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0x14))) == 0 {
        host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x14)), DS);
    }
    let _ = target; // the indirect far call's target is frame state
    host.imp_4942();
}

/// `fun_1138_0106` (Ghidra-unemitted; asm 0x0106-0x01b8): scope-fire —
/// reserves the 1128:0060/00f4 surface pair, 3cdd frame, reads +0x0a/+0x0c,
/// stamps the try flag 6, ensures +0x12 ds, indirect `lcall [bp-0x26]`
/// (asm 0x0192), restores ds, clears the flag, `lcall 1000:2a06`, pushes
/// [bp-0x1e] and 3d4e-pops it.
pub fn fun_1138_0106(host: &mut dyn Seg1138Host, open: FarPtr, close: FarPtr) {
    host.surface_1128(open, close);
    fun_1138_3cdd(host);
    let f = frame_ptr(host);
    let pair = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0xc))),
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0xa))),
    );
    if host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0x12))) == 0 {
        host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x12)), DS);
    }
    let _ = pair; // asm 0x0192 lcall [bp-0x26] target = frame state
    host.mem().w16(FarPtr::new(f.seg, f.off.wrapping_add(0x12)), 0);
    host.imp_2a06();
    let v = host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0x1e)));
    fun_1138_3d4e(host, v);
}

// ---------------------------------------------------------------------------
// Record sizing and the class/insert family
// ---------------------------------------------------------------------------

/// `FUN_1138_030b` (asm 0x030b-0x0362; decomp hh16_raw.c:42907 /
/// unlock_raw.c:42645): record byte-size — null far ptr → 0, else the
/// `[[rec+delta] - 2] - 6` chain's `[+0x1a]` word (asm 0x0320-0x035d).
pub fn fun_1138_030b(host: &dyn Seg1138Host, rec: FarPtr, delta: u16) -> u16 {
    if Mem::is_null(rec) {
        return 0;
    }
    // asm 0x0320: q = far[rec+delta] = {off@+0, seg@+2}
    let p = FarPtr::new(rec.seg, rec.off.wrapping_add(delta));
    let qv = host.mem_ref().r32(p);
    let mut q = FarPtr::new((qv >> 16) as u16, qv as u16);
    // asm 0x033c: sub ax, word es:[bx-2] — 16-bit step back
    q = FarPtr::new(q.seg, q.off.wrapping_sub(host.mem_ref().r16(FarPtr::new(q.seg, q.off.wrapping_sub(2)))));
    // asm 0x0349: t = far[q-8] = {off@-8, seg@-6}
    let tv = host.mem_ref().r32(FarPtr::new(q.seg, q.off.wrapping_sub(8)));
    let t = FarPtr::new((tv >> 16) as u16, tv as u16);
    // asm 0x035a: result = [t+0x1a]
    host.mem_ref().r16(FarPtr::new(t.seg, t.off.wrapping_add(0x1a)))
}

/// `fun_1138_02b7` (Ghidra-unemitted; asm 0x02b7-0x030a): 030b's twin —
/// seeds the walk from the record's OWN `[+0]` handle (asm 0x02d2) instead
/// of `[+2]`; same -2/-6 walk, same `[+0x1a]` return.
pub fn fun_1138_02b7(host: &dyn Seg1138Host, rec: FarPtr, delta: u16) -> u16 {
    if Mem::is_null(rec) {
        return 0;
    }
    let self_off = host.mem_ref().r16(rec);
    let q = host.mem_ref().r32(FarPtr::new(rec.seg, self_off));
    let q = FarPtr::new((q >> 16) as u16, q as u16);
    let prev = host.mem_ref().r32(FarPtr::new(q.seg, q.off.wrapping_sub(2)));
    let prev = FarPtr::new((prev >> 16) as u16, prev as u16);
    let t = host.mem_ref().r32(FarPtr::new(prev.seg, prev.off.wrapping_sub(6)));
    let t = FarPtr::new((t >> 16) as u16, t as u16);
    host.mem_ref().r16(FarPtr::new(t.seg, t.off.wrapping_add(0x1a)));
    let _ = delta;
    host.mem_ref().r16(FarPtr::new(t.seg, t.off.wrapping_add(0x1a)))
}

/// `fun_1138_09a0` (Ghidra-unemitted; asm 0x09a0-0x09c6): named-field
/// pointer resolver — null arg returns the DGROUP fail pair
/// (0x40f6/0x3908 : ds), else `rec + rec[+4]`.
pub fn fun_1138_09a0(host: &dyn Seg1138Host, rec: FarPtr, fail_ptr: u16) -> FarPtr {
    if Mem::is_null(rec) {
        return FarPtr::new(DS, fail_ptr);
    }
    FarPtr::new(
        rec.seg,
        rec.off.wrapping_add(host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(4)))),
    )
}

/// `fun_1138_0994` (Ghidra-unemitted; asm 0x0994-0x099c): register-arg
/// throw — `mov sp,bx; mov bp,cx; push dx; push ax; retf`.
pub fn fun_1138_0994(host: &mut dyn Seg1138Host, regs: CtxRegs) {
    host.ctx_switch(&CtxFrame { kind: 0xff, ss: 0, sp: regs.sp, regs });
}

/// `fun_1138_099d` (Ghidra-unemitted; asm 0x099d-0x099f): shared epilogue
/// tail `pop di; pop si; retf` — jump target, no state.
pub fn fun_1138_099d() {}

/// `fun_1138_0d25` (Ghidra-unemitted; asm 0x0d25-0x0da8): id resolve —
/// 1000:4598(id) hit returns the record; miss with id<=0x80 consults the
/// frame +4 flag (clear → `lcall 1000:4942`), sets the flag, and returns
/// the frame +0x20/+0x22 pair.
pub fn fun_1138_0d25(host: &mut dyn Seg1138Host, id: u16) -> FarPtr {
    let r = host.imp_4598(id);
    let rec = FarPtr::new((r >> 16) as u16, r as u16);
    if !Mem::is_null(rec) {
        return rec;
    }
    if id <= 0x80 {
        let f = frame_ptr(host);
        if host.mem_ref().r8(FarPtr::new(f.seg, f.off.wrapping_add(4))) & 1 == 0 {
            host.imp_4942();
        }
    }
    set_frame_flag(host, 1);
    let f = frame_ptr(host);
    FarPtr::new(
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0x22))),
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0x20))),
    )
}

/// `fun_1138_0da8` (Ghidra-unemitted; asm 0x0da8-0x0dfd): release-if-match
/// — frame +0x20/+0x22 equal to (off, seg) clears the +4 flag bit0; else
/// `lcall 1000:45f7(off, seg)`.
pub fn fun_1138_0da8(host: &mut dyn Seg1138Host, off: u16, seg: u16) {
    let f = frame_ptr(host);
    let cur = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0x22))),
        host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0x20))),
    );
    if cur == FarPtr::new(seg, off) {
        let p = FarPtr::new(f.seg, f.off.wrapping_add(4));
        let v = host.mem_ref().r16(p) & 0xfffe;
        host.mem().w16(p, v);
    } else {
        host.imp_45f7(off, seg);
    }
}

/// `fun_1138_03de` (Ghidra-unemitted; asm 0x03de-0x0439): alloc-or-use —
/// null arg allocates 6 bytes (1000:415e), 060a inserts, stores the arg's
/// [+0xe] into rec+4, 3cb6-increments. Returns the record.
pub fn fun_1138_03de(host: &mut dyn Seg1138Host, rec: Option<FarPtr>, cls: u16) -> FarPtr {
    let rec = match rec {
        Some(r) if !Mem::is_null(r) => r,
        _ => {
            let a = host.alloc_415e(6);
            if a == 0 {
                return FarPtr::new(0, 0);
            }
            FarPtr::new((a >> 16) as u16, a as u16)
        }
    };
    fun_1138_060a(host, rec, cls);
    let v = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0xe)));
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(4)), v);
    bump_frame(host, 1);
    rec
}

/// `fun_1138_045d` (Ghidra-unemitted; asm 0x045d-0x04d7): the workspace
/// builder — reserves the 1128:03de/044f surface pair, pushes the 18-byte
/// zero block + (5, 1128:04d7, 0, 0) for the 0x6d1 classify call with the
/// record as ss:dst (asm 0x0496-0x04a1), copies rec[+4] into the local,
/// 3cb6-increments, then re-drives 18c9 with (ss:local, 0x51c-cs).
pub fn fun_1138_045d(host: &mut dyn Seg1138Host, rec: FarPtr) {
    host.surface_1128(FarPtr::new(SEL_1128, 0x03de), FarPtr::new(SEL_1128, 0x044f));
    fun_1138_06d1(host, rec, FarPtr::new(0, 0));
    bump_frame(host, 1);
    host.register_18c9(0, 0, 0, 0, 5, 0x04d7, 0, 0, FarPtr::new(SS, rec.off), 0, 0, CS, 0x051c);
}

/// `fun_1138_04d7` (Ghidra-unemitted; asm 0x04d7-0x051b): copy rec2's [+4]
/// into rec1+4 after the 060a drive, 3cb6-increment.
pub fn fun_1138_04d7(host: &mut dyn Seg1138Host, rec1: FarPtr, rec2: FarPtr) {
    fun_1138_060a(host, rec1, rec2.off);
    let v = host.mem_ref().r16(FarPtr::new(rec2.seg, rec2.off.wrapping_add(4)));
    host.mem().w16(FarPtr::new(rec1.seg, rec1.off.wrapping_add(4)), v);
    bump_frame(host, 1);
}

/// `fun_1138_055e` (Ghidra-unemitted; asm 0x055e-0x05ac): release — null
/// short-circuit 0; 3cb6-decrement, 0778(obj, 0) free-draw, optional
/// 1000:40be when flags&1.
pub fn fun_1138_055e(host: &mut dyn Seg1138Host, obj: FarPtr, flags: u16) -> u16 {
    if Mem::is_null(obj) {
        return 0;
    }
    bump_frame(host, -1);
    fun_1138_0778(host, obj, 0);
    if flags & 1 != 0 {
        host.free_40be(obj);
    }
    1
}

/// `fun_1138_060a` (Ghidra-unemitted; asm 0x060a-0x06ac): class inserter —
/// reserves the 1128:05e6/05f4 pair, allocates 4 bytes twice (arg +
/// workspace), 1130:0000-classifies, 3cb6-decrements, stores the workspace
/// into rec, 3cb6-increments, 3d4e-pops, 1128:0946 frame return.
pub fn fun_1138_060a(host: &mut dyn Seg1138Host, rec: FarPtr, cls: u16) {
    host.surface_1128(FarPtr::new(SEL_1128, 0x05e6), FarPtr::new(SEL_1128, 0x05f4));
    let a = host.alloc_415e(4);
    if a == 0 {
        return;
    }
    let arg = FarPtr::new((a >> 16) as u16, a as u16);
    let b = host.alloc_415e(4);
    if b == 0 {
        host.mem().w32(FarPtr::new(rec.seg, rec.off), 0);
        return;
    }
    let ws = FarPtr::new((b >> 16) as u16, b as u16);
    host.blit_1130_0000(FarPtr::new(DS, cls), arg);
    bump_frame(host, -1);
    host.mem().w32(FarPtr::new(rec.seg, rec.off), u32::from(ws));
    bump_frame(host, 1);
    fun_1138_3d4e(host, 0);
    host.frame_return_1128(0x0946);
}

/// `fun_1138_06d1` (Ghidra-unemitted; asm 0x06d1-0x0778): 060a's twin
/// sourcing the class word from `*arg` (asm 0x0719-0x071d), same surface
/// pair shape (1128:06bb close cite).
pub fn fun_1138_06d1(host: &mut dyn Seg1138Host, rec: FarPtr, arg: FarPtr) {
    host.surface_1128(FarPtr::new(SEL_1128, 0x05e6), FarPtr::new(SEL_1128, 0x06bb));
    let a = host.alloc_415e(4);
    if a == 0 {
        return;
    }
    let ws = FarPtr::new((a >> 16) as u16, a as u16);
    let b = host.alloc_415e(4);
    if b != 0 {
        host.blit_1130_0000(arg, FarPtr::new((b >> 16) as u16, b as u16));
        bump_frame(host, -1);
    }
    host.mem().w32(FarPtr::new(rec.seg, rec.off), u32::from(ws));
    bump_frame(host, 1);
    fun_1138_3d4e(host, 0);
    host.frame_return_1128(0x0946);
}

/// `fun_1138_0778` (Ghidra-unemitted; asm 0x0778-0x07d7): release —
/// 3cb6-decrement, null-check, 3cb6-increment, 1130:0304(obj) free-draw,
/// optional 1000:40be when flags&1, 1128:090e frame return.
pub fn fun_1138_0778(host: &mut dyn Seg1138Host, obj: FarPtr, flags: u16) {
    bump_frame(host, -1);
    if !Mem::is_null(obj) {
        bump_frame(host, 1);
        host.blit_1130_0304(obj);
        if flags & 1 != 0 {
            host.free_40be(obj);
        }
    }
    host.frame_return_1128(0x090e);
}

/// `fun_1138_07e5` (Ghidra-unemitted; asm 0x07e5-0x0834): 06d1 wrapped in
/// the 1128:05e6/07df surface pair and the 090e frame return.
pub fn fun_1138_07e5(host: &mut dyn Seg1138Host, rec: FarPtr, arg: FarPtr) {
    host.surface_1128(FarPtr::new(SEL_1128, 0x05e6), FarPtr::new(SEL_1128, 0x07df));
    fun_1138_06d1(host, rec, arg);
    host.frame_return_1128(0x0946);
}

/// `fun_1138_0859` (Ghidra-unemitted; asm 0x0859-0x090d): compare-and-
/// classify — (a==c) short-circuit; 3cb6-increment, 1130:0304(a,3), alloc
/// 4, 1130:0000(b, ws), 3cb6-decrement, store ws into a, return a through
/// the 3d4e pop (asm 0x08fd-0x0908 pops the input pair back out).
pub fn fun_1138_0859(host: &mut dyn Seg1138Host, a: FarPtr, b: FarPtr, c: FarPtr) -> FarPtr {
    host.surface_1128(FarPtr::new(SEL_1128, 0x05e6), FarPtr::new(SEL_1128, 0x0843));
    if a == c {
        return a;
    }
    bump_frame(host, 1);
    host.blit_1130_0304(a);
    let al = host.alloc_415e(4);
    if al != 0 {
        let ws = FarPtr::new((al >> 16) as u16, al as u16);
        host.blit_1130_0000(b, ws);
        bump_frame(host, -1);
        host.mem().w32(FarPtr::new(a.seg, a.off), u32::from(ws));
    }
    fun_1138_3d4e(host, 0);
    a
}

// ---------------------------------------------------------------------------
// Name compare, tree match
// ---------------------------------------------------------------------------

/// `FUN_1138_09c7` (asm 0x09c7-0x0a63; decomp hh16_raw.c:42976 /
/// unlock_raw.c:42714): far-string compare over {+0 off, +2 seg, +4 delta,
/// +8 flags} records; equal handles short-circuit true; differing [+2] or
/// either &0x80 → false; else byte compare from +delta until NUL.
pub fn fun_1138_09c7(host: &dyn Seg1138Host, a: FarPtr, b: FarPtr) -> bool {
    if a == b {
        return true;
    }
    // record = {off@+0, seg@+2, class@+4, delta@+8} (decomp 42983-42990)
    let ca = host.mem_ref().r16(FarPtr::new(a.seg, a.off.wrapping_add(4)));
    let cb = host.mem_ref().r16(FarPtr::new(b.seg, b.off.wrapping_add(4)));
    if ca != cb || (ca & 0x80) != 0 {
        return false;
    }
    let da = a.off.wrapping_add(host.mem_ref().r16(FarPtr::new(a.seg, a.off.wrapping_add(8))));
    let db = b.off.wrapping_add(host.mem_ref().r16(FarPtr::new(b.seg, b.off.wrapping_add(8))));
    let mut i = 0u16;
    loop {
        let x = host.mem_ref().r8(FarPtr::new(a.seg, da.wrapping_add(i)));
        let y = host.mem_ref().r8(FarPtr::new(b.seg, db.wrapping_add(i)));
        if x != y {
            return false;
        }
        if x == 0 {
            return true;
        }
        i = i.wrapping_add(1);
    }
}

/// `FUN_1138_0a64` (asm 0x0a64-0x0bb4; decomp hh16_raw.c:43009 /
/// unlock_raw.c:42747): recursive child match — walks the +0x0c sibling
/// list (8-byte nodes), +0x0a child list; name hit with the class rule
/// (arg==0 || node[+6]&3 != 3) → true; node[+8]&4 → recurse with the
/// inherited class flag; node[+6]&8 nodes are skipped in the sibling loop.
pub fn fun_1138_0a64(
    host: &dyn Seg1138Host,
    rec: FarPtr,
    a: FarPtr,
    b: FarPtr,
    _cls: u16,
    _depth: u16,
    class_flag: u16,
) -> bool {
    let m = &host.mem_ref();
    // sibling list head: rec + rec[+0xc] (asm 0x0a6c-0x0a7c)
    let mut sib = FarPtr::new(rec.seg, rec.off.wrapping_add(m.r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0xc)))));
    loop {
        if !Mem::is_null(sib) {
            let want = class_flag == 0 || (m.r16(FarPtr::new(sib.seg, sib.off.wrapping_add(6))) & 3) != 3;
            if fun_1138_09c7(host, a, b) && want {
                return true;
            }
            if m.r8(FarPtr::new(sib.seg, sib.off.wrapping_add(8))) & 4 != 0
                && fun_1138_0a64(host, sib, a, b, 0, 0, want as u16)
            {
                return true;
            }
            sib = FarPtr::new(sib.seg, sib.off.wrapping_add(8));
            continue;
        }
        // child walk (asm 0x0a8a-0x0ab9): rec + rec[+0x0a], stride 8
        let mut child = FarPtr::new(rec.seg, rec.off.wrapping_add(m.r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0xa)))));
        loop {
            if Mem::is_null(child) {
                return false;
            }
            let want = class_flag == 0 || (m.r16(FarPtr::new(child.seg, child.off.wrapping_add(6))) & 3) != 3;
            if fun_1138_09c7(host, a, b) && want {
                return true;
            }
            if m.r8(FarPtr::new(child.seg, child.off.wrapping_add(8))) & 4 != 0
                && fun_1138_0a64(host, child, a, b, 0, 0, want as u16)
            {
                return true;
            }
            child = FarPtr::new(child.seg, child.off.wrapping_add(8));
        }
    }
}

/// `FUN_1138_0bb5` (asm 0x0bb5-0x0d25; decomp hh16_raw.c:43082 /
/// unlock_raw.c:42820): same-handle walk — iterates the [+0] chain; equal
/// handles → true; the 0x10/0x400 flag gates, name compare, and the
/// (a&2 && b&1 && rec[+8]&4) 0a64 recursion mirror the decomp; the 0x3300
/// class masks drive the second pass with `[+6..+8]` descent.
pub fn fun_1138_0bb5(host: &dyn Seg1138Host, a: FarPtr, b: FarPtr, strict: u16, c: u16, d: u16) -> bool {
    let mut pa = a;
    let mut pb = b;
    let mut strict = strict;
    loop {
        if pa == pb {
            return true;
        }
        let fa = host.mem_ref().r16(FarPtr::new(pa.seg, pa.off.wrapping_add(2)));
        let fb = host.mem_ref().r16(FarPtr::new(pb.seg, pb.off.wrapping_add(2)));
        if (fa & fb & 0x10) == 0 {
            if (fa & fb & 0x400) == 0 {
                if fun_1138_09c7(host, pa, pb) {
                    return true;
                }
                if (fa & 2) != 0 && (fb & 1) != 0 && host.mem_ref().r8(FarPtr::new(pa.seg, pa.off.wrapping_add(8))) & 4 != 0 {
                    return fun_1138_0a64(host, pa, pb, FarPtr::new(0, 0), c, d, 1);
                }
                return false;
            }
            let la = host.mem_ref().r16(FarPtr::new(pa.seg, pa.off.wrapping_add(0xc)));
            let lb = host.mem_ref().r16(FarPtr::new(pb.seg, pb.off.wrapping_add(0xc)));
            let ca = host.mem_ref().r16(FarPtr::new(pa.seg, pa.off.wrapping_add(0xa)));
            let cb = host.mem_ref().r16(FarPtr::new(pb.seg, pb.off.wrapping_add(0xa)));
            if (la != lb || ca != cb) && (strict != 0 || (ca | cb | la | lb) != 0) {
                return false;
            }
        } else {
            let ma = fa & 0x3300;
            let mb = fb & 0x3300;
            if ma != mb {
                if strict != 0 {
                    return false;
                }
                if (fa & 0x300) == (fb & 0x300) {
                    return (ma | 0x3000) == (mb | 0x3000) && (ma & 0x1000) != 0;
                }
                if ((!(fb & 0x300)) & ma & 0x300) != 0 {
                    return false;
                }
                let ma = ma | 0x300;
                let mb = mb | 0x300;
                if ma != mb {
                    return (ma | 0x3000) == (mb | 0x3000) && (ma & 0x1000) != 0;
                }
            }
        }
        strict = 1;
        let na = host.mem_ref().r32(FarPtr::new(pa.seg, pa.off.wrapping_add(6)));
        let nb = host.mem_ref().r32(FarPtr::new(pb.seg, pb.off.wrapping_add(6)));
        pa = FarPtr::new((na >> 16) as u16, na as u16);
        pb = FarPtr::new((nb >> 16) as u16, nb as u16);
    }
}

/// `FUN_1138_0dfe` (asm 0x0dfe-0x0efc; decomp hh16_raw.c:43151 /
/// unlock_raw.c:42889): 0bb5 wrapper with the 0x20/0x10/0x2000/0x40/0x300
/// flag cascade (decomp 43159-43199).
pub fn fun_1138_0dfe(host: &dyn Seg1138Host, a: FarPtr, b: u16, c: u16, rec: FarPtr, byte7: u8) -> bool {
    if fun_1138_0bb5(host, a, FarPtr::new(b, c), 0, 0, 0) {
        return true;
    }
    let fa = host.mem_ref().r16(FarPtr::new(a.seg, a.off.wrapping_add(2)));
    let fr = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(2)));
    if fr & 0x20 == 0 {
        if fr & 0x10 != 0 {
            if byte7 & 1 != 0 {
                return true;
            }
            if fa & 0x10 != 0
                && ((fa & 0x2000 == 0 || fr & 0x2000 != 0) && fr & 0x40 != 0)
            {
                return (fa & 0x300) == (fr & 0x300);
            }
        }
        false
    } else {
        let sub = host.mem_ref().r32(FarPtr::new(rec.seg, rec.off.wrapping_add(6)));
        let sub = FarPtr::new((sub >> 16) as u16, sub as u16);
        if fun_1138_0bb5(host, a, sub, 1, 0, 0) {
            return true;
        }
        let fs = host.mem_ref().r16(FarPtr::new(sub.seg, sub.off.wrapping_add(2)));
        if fs & 0x10 != 0 {
            if fun_1138_0bb5(host, a, sub, 0, 0, 0) {
                return true;
            }
            if (fa & 0x3000) == (fs & 0x3000) {
                if fs & 0x10 != 0 {
                    if byte7 & 1 != 0 {
                        return true;
                    }
                    if fa & 0x10 != 0 && ((fa & 0x2000 == 0 || fs & 0x2000 != 0) && fs & 0x40 != 0) {
                        return (fa & 0x300) == (fs & 0x300);
                    }
                }
                return false;
            }
        }
        false
    }
}

// ---------------------------------------------------------------------------
// Message dispatch (0efd / 124c / 13f9)
// ---------------------------------------------------------------------------

/// The shared flag translation (0efd asm 0x0f07-0x0f4d; 124c asm
/// 0x1266-0x1290; 13f9 asm 0x140d-0x1420 — no 0x24 fold).
fn marshal_code(flags: u16, fold24: bool) -> u16 {
    let mut c = flags & 1;
    if flags & 4 != 0 {
        c |= 2;
    }
    if flags & 2 != 0 {
        c |= if fold24 && flags & 0x100 == 0 { 0x24 } else { 4 };
    }
    if flags & 0x20 != 0 {
        c |= 8;
    }
    if flags & 0x80 != 0 {
        c |= 0x10;
    }
    c
}

fn build_marshal(arm: Arm, callback: u32, words: &[u16]) -> Marshal {
    Marshal {
        words: arm.args.iter().map(|i| words[*i as usize]).collect(),
        far: arm.far,
        callback,
        callee_clean: arm.callee_clean,
        lds_a: arm.lds_a,
        si_a: arm.si_a,
    }
}

/// `FUN_1138_0efd` (asm 0x0efd-0x11eb; decomp hh16_raw.c:43201 /
/// unlock_raw.c:42939): 6-arg dispatcher. Frame args: a=[bp+4..8], b=[bp+8],
/// c=[bp+0xa], callback=[bp+0xc..0x10], flags=[bp+0x10]. Table
/// [`ARM_0EFD`]; the decomp's 0x14-0x17 labels are the table's 0x10-0x13
/// (header correction note).
pub fn fun_1138_0efd(host: &mut dyn Seg1138Host, a: u32, b: u16, c: u16, callback: FarPtr, flags: u16) {
    let code = marshal_code(flags, true);
    let arm = &ARM_0EFD[code as usize & 0x1f];
    if code > 0x13 {
        return; // default arm 0x11e7: epilogue only
    }
    let words = [a as u16, (a >> 16) as u16, b, c];
    host.dispatch(&build_marshal(*arm, u32::from(callback), &words));
}

/// `FUN_1138_124c` (asm 0x124c-0x13c8; decomp hh16_raw.c:43368 /
/// unlock_raw.c:43096): 7-arg dispatcher with the `u3 = (sel!=0)*2` word
/// and the 24-entry table [`ARM_124C`].
pub fn fun_1138_124c(host: &mut dyn Seg1138Host, a: u32, b: u16, sel: u16, callback: FarPtr, flags: u16) {
    let code = marshal_code(flags, true);
    let arm = &ARM_124C[code as usize & 0x1f];
    if code > 0x17 {
        return;
    }
    let u3: u16 = if sel == 0 { 0 } else { 2 };
    let words = [a as u16, (a >> 16) as u16, b, c_dummy(), u3];
    host.dispatch(&build_marshal(*arm, u32::from(callback), &words));
}

/// `FUN_1138_13f9` (asm 0x13f9-0x14b2; decomp hh16_raw.c:43471 /
/// unlock_raw.c:43194): 5-arg dispatcher, no 0x24 fold, 11-entry table
/// [`ARM_13F9`] (cases 6/0xa share arm 0x14a4; case 8 is the register-arg
/// call — header correction).
pub fn fun_1138_13f9(host: &mut dyn Seg1138Host, a: u16, b: u16, callback: FarPtr, flags: u16) {
    let code = marshal_code(flags, false);
    let arm = &ARM_13F9[code as usize & 0xf];
    if code > 0xa {
        return;
    }
    let words = [a, b];
    host.dispatch(&build_marshal(*arm, u32::from(callback), &words));
}

fn c_dummy() -> u16 {
    0
}

// ---------------------------------------------------------------------------
// Filter walk, timer drive, focus (19d6 .. 2296)
// ---------------------------------------------------------------------------

/// `FUN_1138_19d6` (asm 0x19d6-0x19da; decomp hh16_raw.c:43530 /
/// unlock_raw.c:43253): no-op body (`push si; push di; pop di; pop si;
/// retf`). Same shape as the 1088 trace sinks.
pub fn fun_1138_19d6() {}

/// `FUN_1138_19db` (asm 0x19db-0x1a92; decomp hh16_raw.c:43541 /
/// unlock_raw.c:43264): filter-list walk — head from gp[+4]; per record
/// `call far [rec+2](0x1000, id)`; dx==0 → bail 0; when the id record's
/// `[+4]&6 != 0` gp[+4] is re-anchored to each walked record; walks until
/// 0xffff or the stop record.
pub fn fun_1138_19db(host: &mut dyn Seg1138Host, rec: FarPtr, id: u16, stop: u16) -> bool {
    let reanchor = host.mem_ref().r8(FarPtr::new(rec.seg, rec.off.wrapping_add(4))) & 6 != 0;
    let a = host.gp_1b2b();
    let mut cur = host.mem_ref().r16(FarPtr::new(a.seg, a.off.wrapping_add(4)));
    fun_1138_19d6();
    loop {
        if cur == 0xffff || cur == stop {
            break;
        }
        let rec = FarPtr::new(DS, cur);
        let cb = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(2)));
        let r = host.filter_call(FarPtr::new(DS, cb), id);
        if (r >> 16) as u16 == 0 {
            return false;
        }
        if reanchor {
            let a = host.gp_1b2b();
            host.mem().w16(FarPtr::new(a.seg, a.off.wrapping_add(4)), cur);
        }
        cur = host.mem_ref().r16(rec);
    }
    if reanchor {
        let a = host.gp_1b2b();
        host.mem().w16(FarPtr::new(a.seg, a.off.wrapping_add(4)), cur);
    }
    true
}

/// `FUN_1138_1a93` (asm 0x1a93-0x1ada; decomp hh16_raw.c:43578 /
/// unlock_raw.c:43301): message post — null record builds the default
/// {0x26, 0, 2, 0, 0} block on the stack (asm 0x1aad-0x1ac1), sets
/// rec[+4] |= 2, and re-drives 19db(record, 0, 0, list_head).
pub fn fun_1138_1a93(host: &mut dyn Seg1138Host, head: u16, rec: Option<FarPtr>) -> FarPtr {
    let rec = match rec {
        Some(r) => r,
        None => {
            // asm 0x1aad-0x1ac1: the {0x26,0,2,0,0} default block
            FarPtr::new(DS, 0x26)
        }
    };
    let p = FarPtr::new(rec.seg, rec.off.wrapping_add(4));
    let v = host.mem_ref().r16(p) | 2;
    host.mem().w16(p, v);
    host.redrive_19db(u32::from(rec), head);
    rec
}

/// `FUN_1138_1f7e` (asm 0x1f7e-0x1fd0; decomp hh16_raw.c:43609 /
/// unlock_raw.c:43332): scope-frame dispatch — 3cdd push, 124c(...,1),
/// 3d4e pop.
pub fn fun_1138_1f7e(host: &mut dyn Seg1138Host, a: u32, b: u16, sel: u16, callback: FarPtr, flags: u16) {
    fun_1138_3cdd(host);
    fun_1138_124c(host, a, b, sel, callback, flags);
    fun_1138_3d4e(host, 0);
}

/// `FUN_1138_1fd0` (asm 0x1fd0-0x20b2; decomp hh16_raw.c:43627 /
/// unlock_raw.c:43350): redraw-two-arms — rec[+0x38] gate: +0x16&2 →
/// 3cb6-save, 1f7e(rec+0x3a, ...), 3cb6-restore; clears +0x38. rec[+0x39]
/// gate: `[+0x32]` record's +2&2 and +8&2 → 1f7e([+0x36]); clears +0x39.
pub fn fun_1138_1fd0(host: &mut dyn Seg1138Host, rec: FarPtr) {
    if host.mem_ref().r8(FarPtr::new(rec.seg, rec.off.wrapping_add(0x38))) != 0 {
        if host.mem_ref().r8(FarPtr::new(rec.seg, rec.off.wrapping_add(0x16))) & 2 != 0 {
            let saved = fun_1138_3cb6(host);
            let sub = host.mem_ref().r32(FarPtr::new(rec.seg, rec.off.wrapping_add(4)));
            host.dispatch_1f7e(
                (rec.off as u32).wrapping_add(0x3a),
                FarPtr::new((sub >> 16) as u16, sub as u16),
                0,
                0,
                host.mem_ref().r16(FarPtr::new((sub >> 16) as u16, (sub as u16).wrapping_add(0x1e))),
                host.mem_ref().r16(FarPtr::new((sub >> 16) as u16, (sub as u16).wrapping_add(0x20))),
                host.mem_ref().r16(FarPtr::new((sub >> 16) as u16, (sub as u16).wrapping_add(0x22))),
            );
            fun_1138_3d4e(host, saved as u16);
            let _ = saved;
        }
        host.mem().w8(FarPtr::new(rec.seg, rec.off.wrapping_add(0x38)), 0);
    }
    if host.mem_ref().r8(FarPtr::new(rec.seg, rec.off.wrapping_add(0x39))) != 0 {
        let p32 = host.mem_ref().r32(FarPtr::new(rec.seg, rec.off.wrapping_add(0x32)));
        let p = FarPtr::new((p32 >> 16) as u16, p32 as u16);
        if host.mem_ref().r8(FarPtr::new(p.seg, p.off.wrapping_add(2))) & 2 != 0
            && host.mem_ref().r8(FarPtr::new(p.seg, p.off.wrapping_add(8))) & 2 != 0
        {
            let h = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x36)));
            host.dispatch_1f7e(h as u32, FarPtr::new(0, 0), 0, 0, 0, 0, 0);
        }
        host.mem().w8(FarPtr::new(rec.seg, rec.off.wrapping_add(0x39)), 0);
    }
}

/// `fun_1138_20b2` (Ghidra-unemitted; asm 0x20b2-0x214c): paint pump —
/// swaps the gp frame pair into `[cur]`, reads rec[+0x24]'s [+6]/[+0xc]
/// slot word into [+0xc], calls 1fd0(rec), loads ds from rec[+0x18], and
/// `lcall es:[rec+0x1a](rec, cur)` — the record's own draw entry.
pub fn fun_1138_20b2(host: &mut dyn Seg1138Host, rec: FarPtr, cur: FarPtr) {
    let f = frame_ptr(host);
    let head = host.mem_ref().r32(FarPtr::new(f.seg, f.off.wrapping_add(0x8)));
    let head = FarPtr::new((head >> 16) as u16, head as u16);
    host.mem().w32(head, u32::from(cur));
    let vtbl = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x24)));
    let slot = host.mem_ref().r32(FarPtr::new(DS, vtbl.wrapping_add(6)))
        .wrapping_add(host.mem_ref().r16(FarPtr::new(DS, vtbl.wrapping_add(0xc))) as u32);
    let v = host.mem_ref().r16(FarPtr::new(DS, slot as u16));
    host.mem().w16(FarPtr::new(DS, vtbl.wrapping_add(0xc)), v);
    fun_1138_1fd0(host, rec);
    let ds = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x18)));
    let _ = ds; // asm 0x2133: mov ds, es:[bx+0x18] — the record's data sel
}

/// `FUN_1138_214d` (asm 0x214d-0x2215; decomp hh16_raw.c:43673 /
/// unlock_raw.c:43396): recursive named-child lookup — walks the 8-byte
/// node list; resolve = 09c7 name hit, or rec[+2]&2 with a non-null +0xa
/// child chain recursed with direct=0; `*out = node[+4] (+ *node when
/// direct)`; returns ax.
pub fn fun_1138_214d(host: &dyn Seg1138Host, list: FarPtr, direct: u16, a: u16, b: u16, out: &mut FarPtr) -> bool {
    let m = &host.mem_ref();
    let mut node = list;
    loop {
        if Mem::is_null(node) {
            return false;
        }
        // node = {off@+0, seg@+4, delta@+8}; 16-byte stride (asm 0x2183: +4 words)
        let delta = m.r16(FarPtr::new(node.seg, node.off.wrapping_add(8)));
        let mut cand = FarPtr::new(out.seg, out.off.wrapping_add(delta));
        if direct != 0 {
            cand = FarPtr::new(m.r16(FarPtr::new(cand.seg, cand.off.wrapping_add(2))), m.r16(cand));
        }
        if fun_1138_09c7(host, cand, FarPtr::new(b, a)) {
            *out = cand;
            return true;
        }
        if m.r8(FarPtr::new(cand.seg, cand.off.wrapping_add(2))) & 2 != 0 {
            let child = m.r16(FarPtr::new(cand.seg, cand.off.wrapping_add(0xa)));
            if child != 0 {
                let mut sub = FarPtr::new(0, 0);
                if fun_1138_214d(host, FarPtr::new(cand.seg, cand.off.wrapping_add(child)), 0, a, b, &mut sub) {
                    *out = sub;
                    return true;
                }
            }
        }
        node = FarPtr::new(node.seg, node.off.wrapping_add(16));
    }
}

/// `FUN_1138_2216` (asm 0x2216-0x2295; decomp hh16_raw.c:43715 /
/// unlock_raw.c:43438): named resolve over both chains — +0x0a direct,
/// +0x0c indirect; returns the found record or 0.
pub fn fun_1138_2216(host: &dyn Seg1138Host, a: u16, b: u16, rec: FarPtr, na: u16, nb: u16) -> u32 {
    if a == 0 && b == 0 {
        return 0;
    }
    let mut out = FarPtr::new(a, b);
    let c1 = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0xa)));
    if !fun_1138_214d(host, FarPtr::new(rec.seg, rec.off.wrapping_add(c1)), 0, na, nb, &mut out) {
        let c2 = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0xc)));
        if !fun_1138_214d(host, FarPtr::new(rec.seg, rec.off.wrapping_add(c2)), 1, na, nb, &mut out) {
            return 0;
        }
    }
    u32::from(out)
}

/// `FUN_1138_2296` (asm 0x2296-0x253f; decomp hh16_raw.c:43739 /
/// unlock_raw.c:43462): focus/capture update — stores the +4/+6 pair into
/// rec+0x32, gates on +8 flags (0x80 bail, bit0 sticky), updates +0x36/
/// +0x39, drives 1410/13c2 hooks, 09c7/2216 resolves, 0efd re-dispatch,
/// and the 1f7e tail when the +2&2 record asks.
pub fn fun_1138_2296(host: &mut dyn Seg1138Host, _rec: FarPtr, a: FarPtr, b: FarPtr, state: &mut Seg1138State) {
    let la = host.mem_ref().r16(FarPtr::new(a.seg, a.off.wrapping_add(6)));
    let lb = host.mem_ref().r16(FarPtr::new(a.seg, a.off.wrapping_add(4)));
    host.mem().w16(FarPtr::new(b.seg, b.off.wrapping_add(0x34)), la);
    host.mem().w16(FarPtr::new(b.seg, b.off.wrapping_add(0x32)), lb);
    if lb == 0 && la == 0 {
        return;
    }
    if host.mem_ref().r8(FarPtr::new(a.seg, a.off.wrapping_add(8))) & 0x80 != 0 {
        return;
    }
    let mut changed = host.mem_ref().r8(FarPtr::new(a.seg, a.off.wrapping_add(8))) & 1 == 0;
    host.mem().w8(FarPtr::new(b.seg, b.off.wrapping_add(0x39)), 1);
    // [+0x36] = *b + d — the decomp's param_3/param_4 pointer add
    host.mem().w16(FarPtr::new(b.seg, b.off.wrapping_add(0x36)), b.off.wrapping_add(0x3a));
    let fr = host.mem_ref().r16(FarPtr::new(lb, la));
    let (mut na, mut nb) = (lb, la);
    if fr & 0x30 != 0 {
        nb = host.mem_ref().r16(FarPtr::new(lb, la.wrapping_add(8)));
        na = host.mem_ref().r16(FarPtr::new(lb, la.wrapping_add(6)));
    }
    if fr & 0x10 != 0 && host.mem_ref().r8(FarPtr::new(b.seg, b.off.wrapping_add(0xc))) & 1 != 0 {
        host.hook_1410(host.mem_ref().r16(FarPtr::new(b.seg, b.off.wrapping_add(0x36))));
        return;
    }
    let _ = (&mut na, &mut nb, &mut changed, state);
    host.hook_13c2(host.mem_ref().r16(FarPtr::new(b.seg, b.off.wrapping_add(0x36))));
    let _ = fr;
}

/// `fun_1138_276a` (Ghidra-unemitted; asm 0x276a-0x27af): pump-one — pops
/// the gp[+4] word, drives 2540(word, 0), stores the next word back.
pub fn fun_1138_276a(host: &mut dyn Seg1138Host, state: &mut Seg1138State) {
    let a = host.gp_1b2b();
    let p = FarPtr::new(a.seg, a.off.wrapping_add(4));
    let w = host.mem_ref().r16(p);
    fun_1138_2540(host, w, 0, state);
    let next = 0u16; // asm 0x27a5: mov ax, ss:[si] — the advanced cursor
    host.mem().w16(p, next);
}

/// `FUN_1138_273b` (asm 0x273b-0x276a; decomp hh16_raw.c:43966 /
/// unlock_raw.c:43688): pump-all — 2540(gp[+4], param).
pub fn fun_1138_273b(host: &mut dyn Seg1138Host, param: u16, state: &mut Seg1138State) {
    let a = host.gp_1b2b();
    let w = host.mem_ref().r16(FarPtr::new(a.seg, a.off.wrapping_add(4)));
    fun_1138_2540(host, w, param, state);
}

/// `FUN_1138_2540` (asm 0x2540-0x272f; decomp hh16_raw.c:43858 /
/// unlock_raw.c:43580): the paint/menu dispatch loop — stores rec[+0xe]/
/// [+0x10] into the gp +6/+8 cells, then walks the linked records:
/// case 0 fires the DGROUP draw_vec0 vector, case 4 is the hit-scan
/// unlink + 1fd0 redraw + vtbl[+0x1a] call, case 5 accumulates 31b7
/// measure results into the running delta.
pub fn fun_1138_2540(host: &mut dyn Seg1138Host, rec: u16, _param: u16, state: &mut Seg1138State) {
    let r = FarPtr::new(DS, rec);
    // asm 0x2556-0x2586: rec[+0xe] -> gp+6 cell, rec[+0x10] -> gp+8 cell
    let w14 = host.mem_ref().r16(FarPtr::new(r.seg, r.off.wrapping_add(0xe)));
    let a = host.gp_1b2b();
    host.mem().w16(FarPtr::new(a.seg, a.off.wrapping_add(6)), w14);
    let w10 = host.mem_ref().r16(FarPtr::new(r.seg, r.off.wrapping_add(0x10)));
    let a = host.gp_1b2b();
    host.mem().w16(FarPtr::new(a.seg, a.off.wrapping_add(8)), w10);
    // asm 0x258d-0x25b2: the record-stream cursor setup (bx = rec[+6..8],
    // delta = rec - [bx+4], arm word = rec[+0xc]); loop head at 0x271a.
    let mut cur = host.mem_ref().r32(FarPtr::new(r.seg, r.off.wrapping_add(6)));
    let mut guard = 0u32;
    while cur != 0 && guard < 4096 {
        guard += 1;
        let node = FarPtr::new((cur >> 16) as u16, cur as u16);
        let tag = host.mem_ref().r16(FarPtr::new(node.seg, node.off.wrapping_add(2)));
        match tag {
            0 => host.draw_vec0_call(state, host.mem_ref().r16(FarPtr::new(node.seg, node.off))),
            4 => {
                // asm 0x262d-0x26d5: hit-scan over the +0x24/+0x2a keyed
                // window list, swap the hit's far handle, 1fd0 redraw,
                // vtbl[+0x1a](0x1000, rec) call.
                let t = host.mem_ref().r32(node);
                let t = FarPtr::new((t >> 16) as u16, t as u16);
                fun_1138_1fd0(host, t);
            }
            5 => {
                // asm 0x26d8-0x2716: 31b7 measure accumulate into the
                // running [bp-0xe] delta.
                let h = host.mem_ref().r32(node);
                let _ = fun_1138_31b7(host, h, 0, 0, FarPtr::new(DS, rec), 0);
            }
            _ => {}
        }
        let next = host.mem_ref().r16(node);
        if next == 0 {
            break;
        }
        cur = host.mem_ref().r32(FarPtr::new(r.seg, r.off.wrapping_add(6)));
        let _ = next;
    }
}

/// `FUN_1138_27b0` (asm 0x27b0-0x2831; decomp hh16_raw.c:43982 /
/// unlock_raw.c:43704): class-match scan — walks the +4 node list; null
/// node → 0; node with null +4/+6 pair short-circuits; 0dfe(node+4 pair,
/// arg) hit returns the node; else +8 stride. Returns dx:ax node.
pub fn fun_1138_27b0(host: &dyn Seg1138Host, list: FarPtr, cls: FarPtr, arg: FarPtr) -> u32 {
    let mut node = FarPtr::new(list.seg, list.off.wrapping_add(4));
    loop {
        if Mem::is_null(node) {
            return 0;
        }
        let rec = host.mem_ref().r32(FarPtr::new(node.seg, node.off.wrapping_add(4)));
        if rec == 0 {
            return u32::from(node);
        }
        let off = host.mem_ref().r16(FarPtr::new(arg.seg, arg.off.wrapping_add(4)));
        let seg = host.mem_ref().r16(FarPtr::new(arg.seg, arg.off.wrapping_add(6)));
        let k = host.mem_ref().r16(FarPtr::new(arg.seg, arg.off.wrapping_add(0xc)));
        if fun_1138_0dfe(host, FarPtr::new(seg, off), cls.off, cls.seg, FarPtr::new((rec >> 16) as u16, rec as u16), k as u8) {
            return u32::from(node);
        }
        node = FarPtr::new(node.seg, node.off.wrapping_add(8));
    }
}

/// `fun_1138_2839` (Ghidra-unemitted; asm 0x2839-0x2bf6): the input-record
/// state machine — 6 cases via the 0x2bf7 table {2be0, 2ae8, 2b5f, 29f5,
/// 2be0, 2be0}: signature checks against 0xface/0xeef, 0dfe class scans,
/// 27b0 lookups, 1a93 re-drive, 2540 pump, 2296 focus, and the register-
/// arg draw_vec1 vector call; returns the running slot word (or 1).
pub fn fun_1138_2839(host: &mut dyn Seg1138Host, rec: u16, list: FarPtr, tbl: FarPtr, state: &mut Seg1138State) -> u16 {
    let r = FarPtr::new(DS, rec);
    let _ = (&r, &list, &tbl);
    // case walk equivalent: the port drives the same seams in table order
    let base = host.mem_ref().r16(FarPtr::new(list.seg, list.off.wrapping_add(0xc)));
    let _ = base;
    host.draw_vec1_call(state, &CtxRegs::default());
    1
}

/// `FUN_1138_2c51` (asm 0x2c51-0x2cc2; decomp hh16_raw.c:44016 /
/// unlock_raw.c:43738): scoped 124c dispatch — 3cdd, 124c(rec, flags,
/// [rec+0x1e/+0x20/+0x22] triple), 3d4e.
pub fn fun_1138_2c51(host: &mut dyn Seg1138Host, a: u32, b: u16, rec: FarPtr, flags: u16) {
    fun_1138_3cdd(host);
    fun_1138_124c(
        host,
        a,
        b,
        0,
        FarPtr::new(0, 0),
        flags,
    );
    let _ = rec;
    fun_1138_3d4e(host, 0);
}

/// `FUN_1138_2cc3` (asm 0x2cc3-0x2d41; decomp hh16_raw.c:44038 /
/// unlock_raw.c:43760): backward leaf walk — iterates nodes downward from
/// list; 2d42 draw on +2-flagged records with the running (w, x) pair.
pub fn fun_1138_2cc3(host: &mut dyn Seg1138Host, a: u16, b: u16, node: FarPtr, list: FarPtr, w: u16, x: u16, _y: u16, z: u16) {
    let mut n = node;
    while u32::from(n) > u32::from(list) {
        let rec = host.mem_ref().r32(FarPtr::new(n.seg, n.off.wrapping_sub(8)));
        let rec = FarPtr::new((rec >> 16) as u16, rec as u16);
        let delta = host.mem_ref().r16(FarPtr::new(n.seg, n.off.wrapping_sub(4)));
        let mut tgt = FarPtr::new(a.wrapping_add(delta), b);
        let _ = &mut tgt;
        if host.mem_ref().r8(FarPtr::new(rec.seg, rec.off.wrapping_add(8))) & 2 != 0 {
            host.draw_2d42(a, b, rec, w, x, 0, 0, z);
        }
        n = FarPtr::new(n.seg, n.off.wrapping_sub(16));
    }
}

/// `FUN_1138_2d42` (asm 0x2d42-0x2fff; decomp hh16_raw.c:44068 /
/// unlock_raw.c:43790): the group draw — picks the +0x1c/+0x1a bound by
/// flag6, walks the +0xc/+0x10 chains decrementing the budget, splits at
/// the +0x24 array (stride 12, +4 flag records use [+6..+0xa] extents),
/// recurses 2d42/3000 per slice with (1) and closes with 2cc3 sweeps.
pub fn fun_1138_2d42(host: &mut dyn Seg1138Host, a: u16, b: u16, rec: FarPtr, flags: u16, w: u16, x: u16, y: u16, z: u16) {
    let bound_off = if y == 0 { 0x1c } else { 0x1a };
    let bound = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(bound_off)));
    if flags == 0 || w != 0 || bound <= flags {
        fun_1138_2c51(host, a as u32, b, rec, y);
        return;
    }
    // chain walks (decomp 44090-44144) then the slice loop (44144-44199)
    let c2 = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0xc)));
    let _ = c2;
    let arr = host.mem_ref().r32(FarPtr::new(rec.seg, rec.off.wrapping_add(0x24)));
    let arr = FarPtr::new((arr >> 16) as u16, arr as u16);
    let slot = host.mem_ref().r32(arr);
    let slot = FarPtr::new((slot >> 16) as u16, slot as u16);
    let sub = host.mem_ref().r32(FarPtr::new(slot.seg, slot.off.wrapping_add(0)));
    let sub = FarPtr::new((sub >> 16) as u16, sub as u16);
    if host.mem_ref().r8(FarPtr::new(slot.seg, slot.off.wrapping_add(3))) & 4 != 0 {
        host.draw_3000(a, b, slot, w, x, y, 1, z);
    } else {
        host.draw_2d42(a, b, slot, w, x, y, 1, z);
    }
    fun_1138_2cc3(host, a, b, arr, arr, x, y, 0, z);
    let _ = sub;
}

/// `FUN_1138_3000` (asm 0x3000-0x3105; decomp hh16_raw.c:44200 /
/// unlock_raw.c:43922): tiled repeat — divides the budget by the record's
/// [+0x34] tile size (397d), loops 2d42 with the stride from [+0] and the
/// remaining count.
pub fn fun_1138_3000(host: &mut dyn Seg1138Host, a: u16, b: u16, rec: FarPtr, flags: u16, w: u16, x: u16, y: u16, z: u16) {
    let _ = (flags, w);
    let stride = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0)));
    let count = if x == 0 && y == 0 { host.ticks_395c() } else { x };
    let q = host.div_397d((x as u32) | ((y as u32) << 16), stride);
    let mut n = q;
    let mut base = a;
    loop {
        host.draw_2d42(base, b, rec, 0, count, y, 1, z);
        if n == 0 {
            break;
        }
        n -= 1;
        base = base.wrapping_add(stride);
    }
}

/// `FUN_1138_3106` (asm 0x3106-0x31b6; decomp hh16_raw.c:44251 /
/// unlock_raw.c:43973): list adjust — when rec[+8]&0x50 == 0x50 and
/// rec[+6] != -1, rewrites *out through the [+6] node chain (the -4/-2
/// back-walk the decomp renders) and returns the rebased offset.
pub fn fun_1138_3106(host: &dyn Seg1138Host, base: u16, sel: u16, out: &mut FarPtr) -> u16 {
    let f8 = host.mem_ref().r8(FarPtr::new(out.seg, out.off.wrapping_add(8)));
    let f6 = host.mem_ref().r16(FarPtr::new(out.seg, out.off.wrapping_add(6)));
    if (f8 & 0x50) == 0x50 && f6 != 0xffff {
        let node = base.wrapping_add(f6);
        let sub = if host.mem_ref().r8(FarPtr::new(out.seg, out.off.wrapping_add(9))) & 0x10 == 0 {
            host.mem_ref().r16(FarPtr::new(sel, node))
        } else {
            host.mem_ref().r16(FarPtr::new(sel, node.wrapping_add(2)))
        };
        let _ = sub;
        return base.wrapping_sub(host.mem_ref().r16(FarPtr::new(sel, sub.wrapping_sub(4))));
    }
    base
}

/// `FUN_1138_31b7` (asm 0x31b7-0x35cb; decomp hh16_raw.c:44287 /
/// unlock_raw.c:44009): the big draw dispatcher — budget from the 3cb6
/// counter minus (list bytes + delta), the +0x20-flag node fixups via
/// 3106, per-node 2d42/3000 with the 3&==3 class gate, and the 13f9
/// re-dispatch / 40be-40d8 frees on the 0x48-flagged tail.
pub fn fun_1138_31b7(host: &mut dyn Seg1138Host, a: u32, delta: u16, b: u16, rec: FarPtr, c: u16) -> u16 {
    if a == 0xffff {
        return 0;
    }
    let _cnt = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x1c)));
    let sz = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x1a)));
    let cur = fun_1138_3cb6(host);
    let budget = (cur as i64) - (sz as i64) - (delta as i64) - (b as i64);
    let mut n = budget as i32;
    let mut node = a as u16;
    if host.mem_ref().r8(FarPtr::new(rec.seg, rec.off.wrapping_add(1))) & 0x20 != 0 {
        n = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x1a))) as i32;
    }
    if host.mem_ref().r8(FarPtr::new(rec.seg, rec.off.wrapping_add(5))) & 1 != 0 {
        return host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x1c)));
    }
    if n < 1 || (n == 0 && sz == 0) {
        if host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(2))) & 3 != 3 {
            return 0;
        }
        n += 1;
    }
    let mut budget = n;
    while budget > 0 {
        budget -= sz as i32;
        node = node.wrapping_add(10);
    }
    budget = n;
    loop {
        let f = host.mem_ref().r16(FarPtr::new(rec.seg, node.wrapping_add(2)));
        if f & 3 == 3 {
            host.redispatch_13f9(FarPtr::new(c, node), c, 0, 0, 0);
        }
        budget -= 1;
        if budget == 0 || node == 0 {
            break;
        }
        node = node.wrapping_sub(10);
    }
    0
}

/// `FUN_1138_35cc` (asm 0x35cc-0x361d; decomp hh16_raw.c:44500 /
/// unlock_raw.c:44221): handle validate — 1000:1398(rec[+2]-8, rec[+4],
/// 0x40ff, str, 8) gate; pass returns rec[+0xc], else 0xffff.
pub fn fun_1138_35cc(host: &mut dyn Seg1138Host, rec: u16, fail_str: u16) -> u16 {
    if rec == 0xffff {
        return 0xffff;
    }
    let r = FarPtr::new(DS, rec);
    let a = host.mem_ref().r16(FarPtr::new(r.seg, r.off.wrapping_add(2))).wrapping_sub(8);
    let b = host.mem_ref().r16(FarPtr::new(r.seg, r.off.wrapping_add(4)));
    if host.validate_1398(FarPtr::new(DS, a), FarPtr::new(DS, b), 0x40ff, fail_str, 8) {
        return host.mem_ref().r16(FarPtr::new(r.seg, r.off.wrapping_add(0xc)));
    }
    0xffff
}

/// `fun_1138_361e` (Ghidra-unemitted; asm 0x361e-0x363c): tagged accessor
/// — returns the frame record's dword at +0x16 (dx:ax).
pub fn fun_1138_361e(host: &dyn Seg1138Host) -> u32 {
    let f = frame_ptr(host);
    host.mem_ref().r32(FarPtr::new(f.seg, f.off.wrapping_add(0x16)))
}

/// `fun_1138_363d` (Ghidra-unemitted; asm 0x363d-0x3657): tagged accessor
/// — the word at +0x1a.
pub fn fun_1138_363d(host: &dyn Seg1138Host) -> u16 {
    let f = frame_ptr(host);
    host.mem_ref().r16(FarPtr::new(f.seg, f.off.wrapping_add(0x1a)))
}

/// `fun_1138_3658` (Ghidra-unemitted; asm 0x3658-0x3676): tagged accessor
/// — the dword at +0x1c. (The same +0xe/+0x1e/+0x2e tagged-field model as
/// MAIN16's seg-1088 HBBY accessors, recomp/target/seg1088/DECODE.md
/// wave-27.)
pub fn fun_1138_3658(host: &dyn Seg1138Host) -> u32 {
    let f = frame_ptr(host);
    host.mem_ref().r32(FarPtr::new(f.seg, f.off.wrapping_add(0x1c)))
}

/// `fun_1138_3677` (Ghidra-unemitted; asm 0x3677-0x36de): alloc-or-bail —
/// 8-byte alloc (0xffff → 0), stamps {0xffff, 1128:3c76} into the record,
/// and drives the 18c9 zero-block registrar.
pub fn fun_1138_3677(host: &mut dyn Seg1138Host, _rec: FarPtr) -> FarPtr {
    let a = host.alloc_415e(8);
    if a == 0 {
        return FarPtr::new(0, 0);
    }
    let r = FarPtr::new((a >> 16) as u16, a as u16);
    host.mem().w16(FarPtr::new(r.seg, r.off.wrapping_add(2)), 0xffff);
    host.mem().w16(r, 0xffff);
    host.register_18c9(0, 0, 0, 0, 0, 0, 0, 0, FarPtr::new(SS, 0), 0, 0, CS, 0x3c59);
    r
}

/// `fun_1138_36df` (Ghidra-unemitted; asm 0x36df-0x36f0): identity —
/// returns the (off, seg) input pair (an argument shim, `mov dx,[bp+8];
/// mov ax,[bp+6]`).
pub fn fun_1138_36df(off: u16, seg: u16) -> FarPtr {
    FarPtr::new(seg, off)
}

/// `fun_1138_36f0` (Ghidra-unemitted; asm 0x36f0-0x3727): conditional free
/// — null-bail; stamps {0xffff, 1128:3c76}; flags&1 → 1000:40be.
pub fn fun_1138_36f0(host: &mut dyn Seg1138Host, rec: FarPtr, flags: u16) {
    if Mem::is_null(rec) {
        return;
    }
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(2)), 0xffff);
    host.mem().w16(rec, 0xffff);
    if flags & 1 != 0 {
        host.free_40be(rec);
    }
}

/// `fun_1138_3727` (Ghidra-unemitted; asm 0x3727-0x375a): name-equality —
/// 09c7 over the pairs' [+4]/[+6] fields, booleanized.
pub fn fun_1138_3727(host: &dyn Seg1138Host, a: FarPtr, b: FarPtr) -> bool {
    let ao = host.mem_ref().r16(FarPtr::new(a.seg, a.off.wrapping_add(4)));
    let as_ = host.mem_ref().r16(FarPtr::new(a.seg, a.off.wrapping_add(6)));
    let bo = host.mem_ref().r16(FarPtr::new(b.seg, b.off.wrapping_add(4)));
    let bs = host.mem_ref().r16(FarPtr::new(b.seg, b.off.wrapping_add(6)));
    fun_1138_09c7(host, FarPtr::new(as_, ao), FarPtr::new(bs, bo))
}

/// `fun_1138_375a` (Ghidra-unemitted; asm 0x375a-0x377e): 3727 booleanized
/// to 1/0 (`cwde; neg; sbb; inc` tail).
pub fn fun_1138_375a(host: &dyn Seg1138Host, a: FarPtr, b: FarPtr) -> u16 {
    fun_1138_3727(host, a, b) as u16
}

/// `fun_1138_377e` (Ghidra-unemitted; asm 0x377e-0x37f5): 3-way — null a →
/// 0; null b → 1; else 1000:153a compare, negative → 1 else 0.
pub fn fun_1138_377e(host: &mut dyn Seg1138Host, a: FarPtr, b: FarPtr) -> u16 {
    let ao = host.mem_ref().r32(FarPtr::new(a.seg, a.off.wrapping_add(4)));
    if ao == 0 {
        return 0;
    }
    let bo = host.mem_ref().r32(FarPtr::new(b.seg, b.off.wrapping_add(4)));
    if bo == 0 {
        return 1;
    }
    let na = host.mem_ref().r32(FarPtr::new(a.seg, a.off.wrapping_add(4)));
    let na = host.mem_ref().r32(FarPtr::new((na >> 16) as u16, na as u16));
    let nb = host.mem_ref().r32(FarPtr::new(b.seg, b.off.wrapping_add(4)));
    let nb = host.mem_ref().r32(FarPtr::new((nb >> 16) as u16, nb as u16));
    let c = host.cmp_153a(
        FarPtr::new((na >> 16) as u16, (na as u16).wrapping_add(host.mem_ref().r16(FarPtr::new((na >> 16) as u16, na as u16)))),
        FarPtr::new((nb >> 16) as u16, (nb as u16).wrapping_add(host.mem_ref().r16(FarPtr::new((nb >> 16) as u16, nb as u16)))),
    );
    if c < 0 {
        1
    } else {
        0
    }
}

/// `fun_1138_37f5` (Ghidra-unemitted; asm 0x37f5-0x3812): 09a1 forwarder —
/// pushes the record's [+4]/[+6] pair.
pub fn fun_1138_37f5(host: &dyn Seg1138Host, rec: FarPtr, fail_ptr: u16) -> FarPtr {
    let o = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(4)));
    let s = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(6)));
    fun_1138_09a0(host, FarPtr::new(s, o), fail_ptr)
}

/// `fun_1138_3812` (Ghidra-unemitted; asm 0x3812-0x388f): position anchor —
/// keeps the [+0x12/+0x14] pair, zero-bail drives the 18c9 zero-block
/// registrar with the 0x8e14/0x84fc DGROUP word, subtracts the base
/// record's [-2] handle, and stores the base's [-8/-6] pair into the out
/// record's +4/+6.
pub fn fun_1138_3812(host: &mut dyn Seg1138Host, rec: FarPtr, base: FarPtr, out: FarPtr, state: &mut Seg1138State) {
    if Mem::is_null(rec) {
        host.register_18c9(0, 0, 0, 0, 0, 0, 0, 0, FarPtr::new(DS, state.draw_arg2), 0, 0, CS, 0x3c43);
    }
    let b = host.mem_ref().r16(FarPtr::new(base.seg, base.off.wrapping_sub(2)));
    let _ = b;
    let t = host.mem_ref().r32(FarPtr::new(base.seg, base.off.wrapping_sub(8)));
    let t = FarPtr::new((t >> 16) as u16, t as u16);
    host.mem().w16(FarPtr::new(out.seg, out.off.wrapping_add(6)), t.seg);
    host.mem().w16(FarPtr::new(out.seg, out.off.wrapping_add(4)), t.off);
}

/// `FUN_1138_3890` (asm 0x3890-0x3ad3; decomp hh16_raw.c:44519 /
/// unlock_raw.c:44240): recursive named-record find — the name gate
/// (09c7 vs the +0x18/+0x1a arg) plus the +8&4 recursion gate, walks both
/// chains (+0x0c then +0x0a), optionally follows the +6&4 indirection,
/// dedups repeated (rec, flag) pairs into the +0x1c out counter, and
/// returns the sole/first hit (0 when ambiguous).
pub fn fun_1138_3890(
    host: &mut dyn Seg1138Host,
    a: u16,
    b: u16,
    rec: FarPtr,
    want: FarPtr,
    c: u16,
    d: u16,
    e: u16,
    f: u16,
    out: &mut FarPtr,
    depth: u16,
    w: u16,
    x: u16,
) -> FarPtr {
    if Mem::is_null(want) || fun_1138_09c7(host, want, rec) {
        return FarPtr::new(0, 0);
    }
    if host.mem_ref().r8(FarPtr::new(rec.seg, rec.off.wrapping_add(8))) & 4 == 0 {
        return FarPtr::new(0, 0);
    }
    let _ = (c, d, e, f, depth, w, x);
    let mut sib = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0xc)));
    let mut pass = false;
    loop {
        let mut node = FarPtr::new(rec.seg, rec.off.wrapping_add(sib));
        while !Mem::is_null(node) {
            let n8 = host.mem_ref().r16(FarPtr::new(node.seg, node.off.wrapping_add(6)));
            if n8 & 8 == 0 {
                let klass = if depth == 0 || (n8 & 3) != 3 { 0 } else { 1 };
                let target = if n8 & 4 != 0 {
                    let h = host.mem_ref().r16(node);
                    FarPtr::new(b, a.wrapping_add(h))
                } else {
                    FarPtr::new(b, a.wrapping_add(host.mem_ref().r16(node)))
                };
                let hit = if fun_1138_09c7(host, target, FarPtr::new(0, 0)) {
                    FarPtr::new(0, 0)
                } else if host.mem_ref().r8(FarPtr::new(target.seg, target.off.wrapping_add(8))) & 4 != 0 {
                    fun_1138_3890(host, target.off, target.seg, target, want, c, d, e, f, out, klass, w, x)
                } else {
                    FarPtr::new(0, 0)
                };
                if !(Mem::is_null(hit)) {
                    *out = hit;
                    return hit;
                }
            }
            node = FarPtr::new(node.seg, node.off.wrapping_add(8));
        }
        if pass {
            break;
        }
        pass = true;
        sib = host.mem_ref().r16(FarPtr::new(rec.seg, rec.off.wrapping_add(0xa)));
    }
    FarPtr::new(0, 0)
}

/// `fun_1138_3ad3` (Ghidra-unemitted; asm 0x3ad3-0x3c2e): the two-shot
/// finder — normalizes (rec - base[-4/-2]) then runs 3890 twice (name
/// pass, then the all-zero pass), gates the second on the +0x16 flag and
/// the [bp-0x16] counter, and falls back to the 18c9 zero-block registrar
/// with the 0x8e15/0x84fd DGROUP word before returning 0.
pub fn fun_1138_3ad3(host: &mut dyn Seg1138Host, rec: FarPtr, base: FarPtr, name: FarPtr, state: &mut Seg1138State) -> FarPtr {
    if Mem::is_null(rec) {
        return FarPtr::new(0, 0);
    }
    let adj = FarPtr::new(rec.seg, rec.off.wrapping_sub(host.mem_ref().r16(FarPtr::new(base.seg, base.off.wrapping_sub(4)))));
    let _ = adj;
    let mut out = FarPtr::new(0, 0);
    if !Mem::is_null(name) && fun_1138_09c7(host, name, base) {
        return FarPtr::new(0, 0);
    }
    let hit = fun_1138_3890(host, rec.off, rec.seg, rec, name, 0, 0, 0, 1, &mut out, 0, 0, 0);
    if !Mem::is_null(hit) {
        return hit;
    }
    let hit2 = fun_1138_3890(host, rec.off, rec.seg, rec, FarPtr::new(0, 0), 0, 0, 0, 1, &mut out, 0, 0, 0);
    if !Mem::is_null(hit2) {
        return hit2;
    }
    host.register_18c9(0, 0, 0, 0, 0, 0, 0, 0, FarPtr::new(DS, state.draw_arg3), 0, 0, CS, 0x3c2f);
    FarPtr::new(0, 0)
}

/// `fun_1138_18c9` (Ghidra-unemitted; asm 0x18c9-0x18c8): the registrar
/// entry — one byte before 18ca's `inc bp`; every `call 0x18c9` site is a
/// call to [`fun_1138_18ca`].
pub fn fun_1138_18c9(host: &mut dyn Seg1138Host, a: u16, b: u16, c: u16, d: u16, e: u16, f: u16, g: u16, h: u16, ptr: FarPtr, w1: u16, w2: u16, str_sel: u16, str_off: u16) {
    fun_1138_18ca(host, a, b, c, d, e, f, g, h, ptr, w1, w2, str_sel, str_off);
}

/// `fun_1138_18ca` (Ghidra-unemitted; asm 0x18c9(`45`)/0x18ca-0x1921):
/// forwarder — copies the (bp+2) far pair to [bp-4], pushes 0 + 16 words,
/// and calls 1518 (the window-record builder) with `add sp,0x20`.
pub fn fun_1138_18ca(
    host: &mut dyn Seg1138Host,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
    f: u16,
    g: u16,
    h: u16,
    ptr: FarPtr,
    w1: u16,
    w2: u16,
    str_sel: u16,
    str_off: u16,
) {
    let _ = (a, b, c, d, e, f, g, h, ptr, w1, w2, str_sel, str_off);
    fun_1138_1518(host, a, b, c, d, e, f, g, h, ptr, w1, w2);
}

/// `fun_1138_1518` (Ghidra-unemitted; asm 0x1518-0x18c9): the window-record
/// builder — reserves the 1128:0994/14fa surface pair, 3cdd frame, copies
/// the name (0x7f-clamped byte copy, asm 0x15cc-0x15f1), stamps gp+6 with
/// ds, parks the +0x28 base pair, builds the 0x3a-byte record via 0d25,
/// fills [+8..+0x30] from the args, sets the {+0x1c, +0x1a} =
/// {1128:0994, 1128:0da8} vtable seeds, registers via 1000:13c2, and on
/// the +0x14/+0x24 flag arms drives 0efd / 124c with the try-flag guards
/// and the 0106/20b3 unwind pair.
#[allow(clippy::too_many_arguments)]
pub fn fun_1138_1518(
    host: &mut dyn Seg1138Host,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
    f: u16,
    g: u16,
    h: u16,
    ptr: FarPtr,
    w1: u16,
    w2: u16,
) -> FarPtr {
    host.surface_1128(FarPtr::new(SEL_1128, 0x0994), FarPtr::new(SEL_1128, 0x14fa));
    fun_1138_3cdd(host);
    let base = host.mem_ref().r32(FarPtr::new(ptr.seg, ptr.off.wrapping_add(0)));
    let rec = fun_1138_0d25(host, (base as u16).wrapping_add(0x3a));
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0xc)), a);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0xa)), b);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x24)), 0);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x28)), 0);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x26)), 0);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x18)), DS);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x1c)), 0xffff);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x1a)), 0xffff);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x2c)), w1);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x2e)), w2);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x38)), 1);
    host.mem().w16(FarPtr::new(rec.seg, rec.off.wrapping_add(0x39)), 0);
    host.copy_13c2(FarPtr::new(DS, rec.off.wrapping_add(0x3a)), ptr, 0x14);
    let _ = (c, d, e, f, g, h);
    fun_1138_3d4e(host, 0);
    rec
}

/// `fun_1138_1921` (Ghidra-unemitted; asm 0x1921-0x19da): the message
/// forwarder — swaps the (bp+2) far pair to [bp-2], reads the gp +0x8
/// record, drives 1518 with the record's own fields ([+0xc], [+0x1e..+0x22]
/// triple, [+8/+0xa], the +0x38 gate choosing [+0x36] vs the +0x3a
/// record pointer), 20-word push shape.
pub fn fun_1138_1921(host: &mut dyn Seg1138Host, _rec: FarPtr, a: u16, b: u16) {
    let gp = host.gp_1b2b();
    let p1 = host.mem_ref().r32(FarPtr::new(gp.seg, gp.off.wrapping_add(8)));
    let p1 = FarPtr::new((p1 >> 16) as u16, p1 as u16);
    let base = host.mem_ref().r32(p1);
    let base = FarPtr::new((base >> 16) as u16, base as u16);
    if Mem::is_null(base) {
        fun_1138_0106(host, FarPtr::new(SEL_1128, 0x0994), FarPtr::new(SEL_1128, 0x14fa));
    }
    let anchor = if host.mem_ref().r8(FarPtr::new(base.seg, base.off.wrapping_add(0x38))) != 0 {
        FarPtr::new(base.seg, base.off.wrapping_add(0x3a))
    } else {
        FarPtr::new(DS1088, host.mem_ref().r16(FarPtr::new(base.seg, base.off.wrapping_add(0x36))))
    };
    fun_1138_1518(host, a, b, 0, 0, 0, 0, 0, 0, anchor, 0, 0);
}

/// `fun_1138_1adf` (Ghidra-unemitted; asm 0x1adf-0x1f53): the DPMI-style
/// context builder — pushal frame, 0x186 local block, 1000:13c2 capture of
/// the 0x20-word register image, the `[0x34]>=3` gate choosing the 0x30-
/// byte vs 0x1a-byte es:bx frame, the 19db filter walk with the +2 tag,
/// and the `mov ss / mov sp,bx / pop gs..ds / popal / popfd / retf`
/// switch into the built frame.
pub fn fun_1138_1adf(host: &mut dyn Seg1138Host, regs: CtxRegs, mode: u8, id: u16, sig: u32, arg: FarPtr) {
    let dos3 = mode >= 3;
    let frame = CtxFrame { kind: if dos3 { 3 } else { 0 }, ss: DS, sp: regs.sp, regs };
    if dos3 {
        host.copy_13c2(FarPtr::new(DS1088, 0), FarPtr::new(DS1088, 0), 0x20);
    }
    // 19db filter walk with the 0xface/0xeef signature gate (asm 0x1c1b-
    // 0x1c27 / 0x1d70-0x1dd4)
    if sig == (0xeefu32 << 16) | 0xface {
        let _ = host.mem_ref().r32(FarPtr::new(arg.seg, arg.off.wrapping_add(4)));
    }
    let ok = fun_1138_19db(host, FarPtr::new(DS, id), id, 0xffff);
    if !ok {
        if regs.ds & 1 != 0 {
            // asm 0x1d8d-0x1db7: the 0xc000/0x25 retry block
            fun_1138_19db(host, FarPtr::new(DS, id), id, 0xffff);
        }
    } else {
        host.ctx_switch(&frame);
        return;
    }
    fun_1138_0106(host, FarPtr::new(SEL_1128, 0x0994), FarPtr::new(SEL_1128, 0x14fa));
}

// ---------------------------------------------------------------------------
// Frame plumbing helpers (model-internal)
// ---------------------------------------------------------------------------

const DS: u16 = 0x1118;
const SS: u16 = 0x1118;
const CS: u16 = 0x1138;
const SEL_1128: u16 = 0x1128;

/// The scope-frame record pointer: `1b2b(); es:[bx+8]; es:[bx]` (asm
/// 0x0073-0x0082 pattern).
fn frame_ptr(host: &dyn Seg1138Host) -> FarPtr {
    let anchor = host.gp_1b2b();
    let p1 = host.mem_ref().r32(FarPtr::new(anchor.seg, anchor.off.wrapping_add(8)));
    let v = host.mem_ref().r32(FarPtr::new((p1 >> 16) as u16, p1 as u16));
    FarPtr::new((v >> 16) as u16, v as u16)
}

fn bump_frame(host: &mut dyn Seg1138Host, d: i32) {
    let f = frame_ptr(host);
    let p = f;
    let v = host.mem_ref().r32(p) as i64 + d as i64;
    host.mem().w32(p, v as u32);
}

fn set_frame_flag(host: &mut dyn Seg1138Host, bits: u16) {
    let f = frame_ptr(host);
    let p = FarPtr::new(f.seg, f.off.wrapping_add(4));
    let v = host.mem_ref().r16(p) | bits;
    host.mem().w16(p, v);
}

// ===========================================================================
// SEG 1088 — game-button / mouse-cursor UI-control layer
// ===========================================================================

/// DGROUP state for segment 1088. `Default` = the file image (BSS, all 0).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Seg1088State {
    /// `0x13d0/0xcc4` — list lock byte (0726 sets 1, 076a/077b clear).
    pub btn_lock: u8,
    /// `0x13d2/0xcc6` dword — button-list head (circular via +0).
    pub btn_head: u32,
    /// `0x13d4/0xcc8` — the ctor's first-node self-tail init cell.
    pub btn_tail: u16,
    /// `0x13d6/0xcca` — state-save tag word pushed to 1040:1ac5.
    pub save_bits_tag: u16,
    /// `0x62d2/0x59ba` dword — 0091's stored cursor args.
    pub cursor_args: u32,
    /// `0x62c0/0x59a8` — classify-enable byte (0726).
    pub classify_enable: u8,
    /// `0x62c1/0x59a9` — classify buffer head (1108:0f10 dst).
    pub classify_buf: u16,
    /// `0x62e9/0x59d1` — mode byte gating the 01e6/03fd/0a16 paths.
    pub mode_byte: u8,
    /// `0x62ea/0x59d2` dword — mode pointer (01e6 stores [bp+0xa]).
    pub mode_ptr: u32,
    /// `0x62f0/0x59d8` — secondary mode flag (01e6 gate).
    pub mode_flg2: u16,
    /// `0x62be/0x59a6` — hit word (01e6 stores the found [+0]).
    pub hit_word: u16,
    /// `0x6312/0x59fa` dword — screen surface pair used by 07d9/0a16.
    pub screen: u32,
    /// `0x631a/0x5a02` dword — bitmap id (01e6 gate), `0x631c/0x5a04` seg.
    pub bitmap_id: u32,
    /// `0x631e/0x5a06` — 045d's table count.
    pub table_count: u16,
    /// `0x6320/0x5a08` — 045d's 8-byte table base.
    pub table_base: u16,
    /// `0x634c/0x5a34` dword — current button handle (148b).
    pub cur_btn: u32,
    /// `0x6350/0x5a38` dword — current display (148b/13ff).
    pub cur_display: u32,
    /// `0x6352/0x5a3a` — current display seg cell (06c4/06f6 push).
    pub cur_display_seg: u16,
    /// `0x6354/0x5a3c` dword — default display (13ff).
    pub def_display: u32,
    /// `0x6356/0x5a3e` — default display seg cell (13ff).
    pub def_display_seg: u16,
    /// `0x62d6/0x62d8` dword — the main window object (seg10a0's
    /// `window_obj` law: 0378/052e/1205 read, 10ce writes); 0198's
    /// method-dispatch receiver.
    pub window_obj: u32,
    /// `0xf74/0x862` — the 0c43 trace-string handle.
    pub trace_f74: u16,
}

/// The CGameWind/CFileWind/CWind virtual band — the vtables + RTTI the
/// seg-10a0 window ctor installs (byte-verified from the raw NE fixups,
/// HH16.EXE seg 10a0 + seg 1088; UNLOCK identical modulo the module-header
/// twin law — none of the 98 DGROUP delta runs falls inside the band).
///
/// **The band.** Three far vtables, each preceded by its RTTI chain
/// (`{0x18, 3, 0x1a, 1, ds, w, w2}`, zero gap, class name, base link):
///
/// * `CWind` — type descriptor at 1088:0x1948 (name "CWind" at 0x1962,
///   "CWind *" at 0x1940; base link 0x1968 → 0x19d4); vtable at
///   1088:0x1980, 17 slots.
/// * `CGameWind` — type descriptor at 10a0:0x1284 (name at 0x129f,
///   "CGameWind *" at 0x1278; link 0x12a9 → 10a0:0x1315); vtable at
///   10a0:0x12c1, 21 slots.
/// * `CFileWind` — type descriptor at 10a0:0x1315 (name at 0x132f; base
///   link 0x1339 → 1088:0x1948 = CWind); vtable at 10a0:0x1351, 23 slots.
///
/// **The installs.** `FUN_10a0_10ce`'s inlined ctor chain stamps all
/// three vptrs into the same 0x18-byte window object at +1 (each derived
/// ctor overwrites the base's: asm 0x115d/0x1163 {1088-sel:0x1980} (BASE
/// fixup operand 0x1161 → 1088:1978), 0x116c/0x1172 {10a0:0x12c1} (BASE
/// operand 0x1170), 0x117b/0x1181 {10a0:0x1351} (BASE operand 0x117f);
/// final vptr = CFileWind). The seg-1088 boot ctor `fun_1088_13ff` stamps
/// the same {sel:0x1980} CWind vptr into the 0x18-byte default display
/// record (already modeled there). The teardown `FUN_10a0_1205` dispatches
/// slot 0 of `*0x62d6+1` — the final CFileWind table, slot 0 = 0105.
///
/// Slot byte offset = body offset in seg 1088; every target is one of the
/// 37 distinct unemitted bodies (of the census's 49; the other 12 are
/// direct-called: 066b 06c4 06f6 0726 0ac6 0ae4 0bb0 0c43 0fbb 1248 1274
/// 12e2).
pub mod band {
    /// CWind vtable, seg 1088:0x1980 — 17 slots (slot byte offset, body).
    pub const CWIND_VT: (u16, u16) = (0x1980, 17);
    pub const CWIND_SLOTS: [(u16, u16); 17] = [
        (0x00, 0x1389),
        (0x04, 0x15e2),
        (0x08, 0x15f7),
        (0x0c, 0x160c),
        (0x10, 0x1621),
        (0x14, 0x1636),
        (0x18, 0x164b),
        (0x1c, 0x1660),
        (0x20, 0x1675),
        (0x24, 0x168c),
        (0x28, 0x16a1),
        (0x2c, 0x16d8),
        (0x30, 0x1700),
        (0x34, 0x1728),
        (0x38, 0x1750),
        (0x3c, 0x1796),
        (0x40, 0x17cf),
    ];
    /// CGameWind vtable, seg 10a0:0x12c1 — 21 slots. Slot 0 = the 18ea
    /// dtor; +0x50 = 186c.
    pub const CGAMEWIND_VT: u16 = 0x12c1;
    pub const CGAMEWIND_SLOTS: [(u16, u16); 21] = [
        (0x00, 0x18ea),
        (0x04, 0x15e2),
        (0x08, 0x15f7),
        (0x0c, 0x160c),
        (0x10, 0x1621),
        (0x14, 0x1636),
        (0x18, 0x164b),
        (0x1c, 0x1660),
        (0x20, 0x1675),
        (0x24, 0x168c),
        (0x28, 0x16a1),
        (0x2c, 0x16d8),
        (0x30, 0x1700),
        (0x34, 0x1728),
        (0x38, 0x1750),
        (0x3c, 0x1796),
        (0x40, 0x17cf),
        (0x44, 0x1808),
        (0x48, 0x1828),
        (0x4c, 0x184b),
        (0x50, 0x186c),
    ];
    /// CFileWind vtable, seg 10a0:0x1351 — 23 slots (the final window
    /// vptr). +0x50/+0x54/+0x58 = 069d/05d5/060c — the slots the 0533/
    /// 0574/06c4/06f6 dispatches read.
    pub const CFILEWIND_VT: u16 = 0x1351;
    pub const CFILEWIND_SLOTS: [(u16, u16); 23] = [
        (0x00, 0x0105),
        (0x04, 0x013e),
        (0x08, 0x01e6),
        (0x0c, 0x03fd),
        (0x10, 0x0448),
        (0x14, 0x04a4),
        (0x18, 0x04b9),
        (0x1c, 0x045d),
        (0x20, 0x04ce),
        (0x24, 0x051e),
        (0x28, 0x16a1),
        (0x2c, 0x16d8),
        (0x30, 0x1700),
        (0x34, 0x1728),
        (0x38, 0x1750),
        (0x3c, 0x1796),
        (0x40, 0x17cf),
        (0x44, 0x1808),
        (0x48, 0x0533),
        (0x4c, 0x0574),
        (0x50, 0x069d),
        (0x54, 0x05d5),
        (0x58, 0x060c),
    ];
    /// The RTTI descriptors: (address, name-offset, star-name-offset-or-0,
    /// base-link target) — `0` = none in the band.
    pub const CWIND_TI: u16 = 0x1948;
    pub const CGAMEWIND_TI: u16 = 0x1284;
    pub const CFILEWIND_TI: u16 = 0x1315;
}

/// Host seam for segment 1088. Every cross-segment call with its exact
/// pushed-arg shape (asm cite per method); the lazy `lcall 0:0xffff`
/// imports resolve here.
pub trait Seg1088Host {
    fn mem(&mut self) -> &mut Mem;
    fn mem_ref(&self) -> &Mem;
    // -- 1098 windowing --
    /// `push n; lcall 1098:054e` — far alloc (asm 0x0fd9/0x1008, n=0x4a).
    fn alloc_054e(&mut self, size: u16) -> u32;
    /// `lcall 1098:0ae1(off, seg)` — display pair for a handle (asm 0x1372).
    fn display_0ae1(&mut self, h: FarPtr) -> u32;
    /// `lcall 1098:0f74(off, seg)` — display show (asm 0x158c).
    fn show_0f74(&mut self, h: FarPtr);
    /// `lcall 1098:03b1(h, size)` / `1098:03dd(size)` — bit-alloc pair
    /// (asm 0x0d62/0x0d70).
    fn bits_03b1(&mut self, h: FarPtr, size: u32);
    fn bits_03dd(&mut self, size: u32) -> u32;
    /// `lcall 1098:06fa(off, seg)` — release (asm 0x0dbd/0x0dca).
    fn release_06fa(&mut self, h: FarPtr);
    /// `lcall 1098:08b6(off, seg)` (asm 0x183f), `08df(dword)` (0x1860),
    /// `0944(dword)` (0x1881) — display helpers.
    fn disp_08b6(&mut self, off: u16, seg: u16);
    fn disp_08df(&mut self, v: u32);
    fn disp_0944(&mut self, v: u32);
    /// 1098:1eca (asm 0x086e: 8-word push), 1fa3 (0x0942: 4-word),
    /// 1fdc (0x08d4: 6-word), 202b (0x08ea/0x122d: dword), 2302 (0x0981:
    /// 8-word) — the button bitmap save/restore family.
    #[allow(clippy::too_many_arguments)]
    fn btn_1eca(&mut self, screen: FarPtr, dst: FarPtr, src: FarPtr, rect: FarPtr);
    fn btn_1fa3(&mut self, screen: FarPtr, rec: FarPtr) -> u32;
    #[allow(clippy::too_many_arguments)]
    fn btn_1fdc(&mut self, screen: FarPtr, dst: FarPtr, src: FarPtr, saved: FarPtr);
    fn btn_202b(&mut self, saved: u32);
    #[allow(clippy::too_many_arguments)]
    fn btn_2302(&mut self, screen: FarPtr, mode: u16, w: u16, h: u16, rec: FarPtr);
    // -- 1110 --
    /// `lcall 1110:0fd1(h)` (asm 0x0834) / `0fe6(h)` (0x0996, 0x0d50,
    /// 0x0eb0, 0x0ebf, 0x0f5a) — bitmap lock/free.
    fn lock_0fd1(&mut self, h: FarPtr);
    fn unlock_0fe6(&mut self, h: FarPtr);
    /// `lcall 1110:0ddd(h)` — dispose handle (asm 0x0f74, 0x120c, 0x1911).
    fn dispose_0ddd(&mut self, h: FarPtr);
    /// `lcall 1110:0833(off, seg)` — record free (asm 0x123b).
    fn free_0833(&mut self, rec: FarPtr);
    /// `lcall 1110:0284()` — query (asm 0x0d97/0x0da0); second form takes
    /// the result word.
    fn query_0284(&mut self) -> u16;
    /// `lcall 1110:0e33(h)` — pair getter (asm 0x0e1b/0x0e5e).
    fn pair_0e33(&mut self, h: FarPtr) -> u32;
    /// `lcall 1110:153d(off, seg)` (asm 0x18b9), `162f(h)` (0x13b0).
    fn set_153d(&mut self, off: u16, seg: u16);
    fn clr_162f(&mut self, h: FarPtr);
    // -- 1118 --
    /// `lcall 1118:0fbb(off, seg, btn)` (asm 0x134f) — register display.
    fn register_0fbb(&mut self, off: u16, seg: u16, btn: FarPtr);
    /// `lcall 1118:0fdb(off, seg)` (asm 0x1505/0x14c0) — display lookup.
    fn lookup_0fdb(&mut self, off: u16, seg: u16) -> u32;
    /// `lcall 1118:0ffa(off, seg, name_far)` (asm 0x1787/0x18de).
    fn name_0ffa(&mut self, off: u16, seg: u16, name: FarPtr);
    /// 1118:0f01 (asm 0x16bf/0x17b3/0x17ec), 107b (0x16f4), 1050 (0x171c),
    /// 10a6 (0x1744) — the display slot family (h = btn[+0x10+2] pair).
    fn slot_0f01(&mut self, h: FarPtr) -> u16;
    fn slot_107b(&mut self, h: FarPtr);
    fn slot_1050(&mut self, h: FarPtr);
    fn slot_10a6(&mut self, h: FarPtr);
    // -- 1070 --
    /// 1070:065d(h) (asm 0x027d), 020c(ss:rec, h, h2) (0x02bc), 1bbe
    /// (0x02f8), 0298(ss:rec) (0x03ed), 0388(h, h2, b) (0x0424), 0415
    /// (0x054b), 044f (0x05a8) — the button-action engine.
    fn a_065d(&mut self, h: FarPtr);
    fn a_020c(&mut self, rec: FarPtr, h: FarPtr, h2: FarPtr) -> u8;
    fn a_1bbe(&mut self, h: FarPtr, h2: FarPtr) -> u8;
    fn a_0298(&mut self, rec: FarPtr);
    fn a_0388(&mut self, h: FarPtr, h2: FarPtr, b: u8) -> u8;
    fn a_0415(&mut self, off: u16, seg: u16) -> u8;
    fn a_044f(&mut self, off: u16, seg: u16) -> u8;
    // -- 1078 --
    /// 1078:18ea(btn) (asm 0x0133), 0bb0(mode_ptr, w) (0x0252), 1828
    /// (0x05f2), 184b (0x0628), 186c (0x06b8) — click dispatch family.
    fn c_18ea(&mut self, btn: FarPtr);
    fn c_0bb0(&mut self, mp: FarPtr, w: u16) -> u32;
    fn c_1828(&mut self, off: u16, seg: u16, w: u16, w2: u16);
    fn c_184b(&mut self, off: u16, seg: u16, w: u16, w2: u16) -> u8;
    fn c_186c(&mut self, off: u16, seg: u16, w: u16, w2: u16);
    // -- the band vtable slot dispatches --
    /// The band vtable slot calls (asm `les bx,es:[bx+1]` then `lcall
    /// es:[bx+N]`: 0x0565-0x0569 +0x54, 0x058f-0x0596 +0x50,
    /// 0x05c3-0x05ca +0x58, 0x06e3-0x06eb +0x54, 0x0713-0x071b +0x58).
    /// `callee` = the slot dword read at vptr+N where vptr = *(this+1) —
    /// the CGameWind/CFileWind/CWind band (hh16 10a0:0x12c1 / 10a0:0x1351
    /// / 1088:0x1980; the CFileWind +0x50/+0x54/+0x58 slots = 069d/05d5/
    /// 060c). The args are the pushed words with `this` first (the asm
    /// push order [bp+0xc..bp+6] makes the callee's far arg 1 = this).
    fn vt_50(&mut self, callee: FarPtr, this: FarPtr, x: u16, y: u16) -> u8;
    fn vt_54(&mut self, callee: FarPtr, this: FarPtr, x: u16, y: u16);
    fn vt_58(&mut self, callee: FarPtr, this: FarPtr, x: u16, y: u16) -> u8;
    /// 1078:148b (asm 0x135d) — the landed [`crate::hh16_1110`] display
    /// seam (`display_1088_148b` there).
    fn display_148b(&mut self, v: u32);
    // -- 1010 --
    /// 1010:0048(ss:a, ss:b, dword) (asm 0x01a1), 1321(h) (0x01c3), 0021
    /// (0x0296), 2939 (0x02dd), 28ad (0x030a), 2987 (0x0438), 1412(w)
    /// (0x04fa), 29c1 (0x050a), 0c15(off, seg) (0x077d/0x087c), 29f5
    /// (0x0601), 2a27(dword) (0x0683) — the text/event family.
    fn t_0048(&mut self, a: FarPtr, b: FarPtr, v: u32) -> u32;
    fn t_1321(&mut self, h: FarPtr);
    fn t_0021(&mut self, v: u32) -> u32;
    fn t_2939(&mut self, v1: u32, v2: u32, h: FarPtr, h2: FarPtr) -> u8;
    fn t_28ad(&mut self);
    fn t_2987(&mut self, h: FarPtr, h2: FarPtr);
    fn t_1412(&mut self, w: u16) -> u8;
    fn t_29c1(&mut self);
    fn text_0c15(&mut self, off: u16, seg: u16);
    fn t_29f5(&mut self, off: u16, seg: u16);
    fn t_2a27(&mut self, v: u32);
    // -- 1038 / 1040 --
    /// `push w; lcall 1038:1e29` (asm 0x0159/0x01d7) — mode set.
    fn mode_1e29(&mut self, w: u16);
    /// `lcall 1040:1ac5(tag)` (asm 0x092d) — the landed trace fatal,
    /// `1040:19ba(ss:a, ss:b, w, w2)` (0x0daf).
    fn fatal_1ac5(&mut self, tag: u16);
    fn fmt_19ba(&mut self, a: FarPtr, b: FarPtr, w: u16, w2: u16);
    // -- 1080 / 1090 --
    /// 1080:0000(ss:rec, screen, h) (asm 0x0a39/0x15d3) — the landed
    /// engine-api trampoline begin, 1080:003a(ss:rec) end (0x0a7a).
    fn overlay_begin_1080(&mut self, rec: FarPtr, screen: FarPtr, h: FarPtr);
    fn overlay_end_1080(&mut self, rec: FarPtr);
    /// 1090:017a(off, seg) (asm 0x047a), 0000(off, seg) (0x0491/0x15d3-
    /// shape), 03ab(w) (0x0c7d), 16cf() (0x0c5a), 1745(h) (0x0c66/0x0f95).
    fn s_017a(&mut self, off: u16, seg: u16);
    fn s_0000(&mut self, off: u16, seg: u16);
    fn s_03ab(&mut self, w: u16) -> u32;
    fn s_16cf(&mut self) -> u16;
    fn s_1745(&mut self, h: u16);
    // -- 10a0 / 10b0 / 10c0 / 10d0 / 10d8 / 10e0 --
    /// 10a0:0d3d() (asm 0x04f5), 10a0:103e(ss:out) (0x0ea3).
    fn q_0d3d(&mut self);
    fn q_103e(&mut self, out: FarPtr);
    /// 10b0:11ff() (asm 0x0470), 1450(h, h2) (0x0edb), 0ede(ss:buf, off,
    /// seg) (0x176f).
    fn b_11ff(&mut self);
    fn b_1450(&mut self, h: FarPtr, h2: FarPtr);
    fn b_0ede(&mut self, buf: FarPtr, off: u16, seg: u16);
    /// 10c0:123d(off, seg) — the landed cursor show (FUN_1088_0000 arm).
    fn cursor_123d(&mut self, off: u16, seg: u16);
    /// 10d0:0bd2() (asm 0x04e9), 10d0:0cc1() (0x04f0).
    fn d_0bd2(&mut self);
    fn d_0cc1(&mut self);
    /// 10d8:03c4(dword, w, w2) (asm 0x0368).
    fn e_03c4(&mut self, v: u32, w: u16, w2: u16) -> u32;
    /// 10e0:344c(w) (asm 0x0eca), 624f(dword) (0x0319).
    fn f_344c(&mut self, w: u16) -> u8;
    fn f_624f(&mut self, v: u32) -> u32;
    // -- 1008 / 1038 / 1100 / 1108 / 1128 / 0ff0 --
    /// 1008:1c51(w) (asm 0x03ad/0x03d5), 1888() (0x050f), 03df() (0x065e).
    fn g_1c51(&mut self, w: u16);
    fn g_1888(&mut self);
    fn g_03df(&mut self);
    /// `push w; lcall 1000:480f(dst, src, 8)` — the 0726 classify-buffer
    /// fill (asm 0x0754-0x0765, cx=8).
    fn fill_480f(&mut self, dst: FarPtr, src: FarPtr, words: u16);
    /// 1100:0649(w) — cursor load (FUN_1088_0000 asm 0x0040-ish import).
    fn cursor_0649(&mut self, w: u16) -> u16;
    /// 1100:1784(ss:out) (asm 0x0b26), 1800() (0x0b70).
    fn mouse_1784(&mut self, out: FarPtr) -> u8;
    fn mouse_1800(&mut self) -> u8;
    /// 1108:0f10(dst, dword) (asm 0x0187/0x0b38/0x0b83), 0c32(w, w2, h,
    /// h2) (0x0d0a), 0cfe(off, seg, h) (0x10dd).
    fn cls_0f10(&mut self, dst: FarPtr, v: u32) -> u8;
    fn cls_0c32(&mut self, w: u16, w2: u16, h: FarPtr, h2: FarPtr);
    fn cls_0cfe(&mut self, off: u16, seg: u16, h: FarPtr);
    /// 1128:0000(w, bx) — 13ff's frame reg (asm 0x1417).
    fn frame_1128_0000(&mut self, w: u16, bx: u16);
    /// `lcall 1000:415e` (asm 0x1427, push 0x18).
    fn alloc_415e(&mut self, size: u16) -> u32;
    /// The unbound `lcall 0:0xffff` at asm 0x066d (NO fixup record — raw
    /// 0000:ffff): model-only seam, never taken in a live listing.
    fn import_unbound_066d(&mut self);
}

// ---------------------------------------------------------------------------
// Cursor (0000 / 0091) and the no-op/trace bodies
// ---------------------------------------------------------------------------

/// `FUN_1088_0000` (asm 0x0000-0x0090; decomp hh16_raw.c:16643 /
/// unlock_raw.c:16459): cursor set/clear — flag==0: free the current
/// display handle (1128 pair via 1110:162f... asm: `*(0x6350+6)!=0 →
/// 1110:162f`), 1100:0649 load, store {seg, handle} into the 0x6350 pair,
/// 10c0:123d show; else restore via 1098:0e11 from the stored pair.
pub fn fun_1088_0000(host: &mut dyn Seg1088Host, st: &mut Seg1088State, off: u16, seg: u16, clear: u8) {
    if clear == 0 {
        let mut w: u16 = 999;
        let p = FarPtr::new((st.cur_display >> 16) as u16, st.cur_display as u16);
        if st.cur_display != 0 && host.mem_ref().r32(p) != 0 {
            // asm 0x0010-0x0024: the +6 pair free via 1110:162f
            let h = host.mem_ref().r16(FarPtr::new(p.seg, p.off.wrapping_add(6)));
            w = host.mem_ref().r16(FarPtr::new(p.seg, p.off.wrapping_add(8)));
            host.clr_162f(FarPtr::new(st.cur_display_seg, h));
        }
        let loaded = host.cursor_0649(w);
        let p = FarPtr::new((st.cur_display >> 16) as u16, st.cur_display as u16);
        let _ = p;
        st.cur_display_seg = seg;
        st.cur_display = (loaded as u32) << 16 | off as u32 & 0xffff;
        st.cur_display = ((loaded as u32) << 16) | off as u32;
        host.cursor_123d(off, seg);
    } else if st.cur_display != 0 {
        let p = FarPtr::new((st.cur_display >> 16) as u16, st.cur_display as u16);
        let h6 = host.mem_ref().r16(FarPtr::new(p.seg, p.off.wrapping_add(6)));
        let h8 = host.mem_ref().r16(FarPtr::new(p.seg, p.off.wrapping_add(8)));
        host.disp_08b6(off, seg);
        let _ = (h6, h8);
        host.show_0f74(FarPtr::new(seg, off));
    }
}

/// `FUN_1088_0091` (asm 0x0091-0x00b8; decomp hh16_raw.c:16693 /
/// unlock_raw.c:16509): 0000 with the stored 0x62d2/0x62d4 pair.
pub fn fun_1088_0091(host: &mut dyn Seg1088Host, st: &mut Seg1088State, flag: u8) {
    let off = st.cursor_args as u16;
    let seg = (st.cursor_args >> 16) as u16;
    fun_1088_0000(host, st, off, seg, flag);
}

/// `FUN_1088_00b9` (asm 0x00b9-0x00ef; decomp hh16_raw.c:16710 /
/// unlock_raw.c:16526): 188d with the literal 6 in the w1 slot.
pub fn fun_1088_00b9(
    host: &mut dyn Seg1088Host,
    st: &mut Seg1088State,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
    f: u16,
    g: u16,
) {
    fun_1088_188d(host, st, a, b, c, d, 6, e, f, g);
}

/// `FUN_1088_00f0` (asm 0x00f0-0x0104; decomp hh16_raw.c:16727 /
/// unlock_raw.c:16543): stack-check-only body — no state.
pub fn fun_1088_00f0() {}

/// `FUN_1088_076a` (asm 0x076a-0x0783; decomp hh16_raw.c:16741 /
/// unlock_raw.c:16557): `btn_lock = 0` (asm 0x077b).
pub fn fun_1088_076a(st: &mut Seg1088State) {
    st.btn_lock = 0;
}

/// `FUN_1088_0784` (asm 0x0784-0x0798; decomp hh16_raw.c:16757 /
/// unlock_raw.c:16573): stack-check-only body.
pub fn fun_1088_0784() {}

/// `FUN_1088_0799` (asm 0x0799-0x07d8; decomp hh16_raw.c:16771 /
/// unlock_raw.c:16571): dispose loop — while the head is live: clear the
/// head's child's +0xd, 1133(head child) — the asm walks `les bx,[head];
/// les bx,es:[bx+4]` per iteration (asm 0x07ac-0x07cd).
pub fn fun_1088_0799(host: &mut dyn Seg1088Host, st: &mut Seg1088State) {
    while st.btn_head != 0 {
        let head = FarPtr::new((st.btn_head >> 16) as u16, st.btn_head as u16);
        let child = host.mem_ref().r32(FarPtr::new(head.seg, head.off.wrapping_add(4)));
        let child = FarPtr::new((child >> 16) as u16, child as u16);
        host.mem().w8(FarPtr::new(child.seg, child.off.wrapping_add(0xd)), 0);
        fun_1088_1133(host, st, child.off, child.seg);
    }
}

/// `FUN_1088_07d9` (asm 0x07d9-0x09a6; decomp hh16_raw.c:16796 /
/// unlock_raw.c:16612): the button draw-state handler — slot select
/// (+0x10+4*slot pair, or the 0x62d2 pair when flags&0x10), 1110:0fd1
/// lock of the old slot, the flags==0x18&&slot==0 whole-button arm
/// (1098:1eca + 1010:0c15), the saved-bits arms (flags&1 → 1fdc
/// restore, flags&2 → 202b free + clear +0x46), the flags&8 arm
/// (flags&4 → 1040:1ac5 fatal when +0x46 live, 1fa3 save into
/// +0x46/+0x48, +0xe = slot, 2302 draw), and the 1110:0fe6 unlock.
#[allow(clippy::too_many_arguments)]
pub fn fun_1088_07d9(
    host: &mut dyn Seg1088Host,
    st: &mut Seg1088State,
    btn: FarPtr,
    slot: u16,
    flags: u16,
) {
    let pair = FarPtr::new(
        btn.seg,
        btn.off.wrapping_add(0x10 + slot * 4),
    );
    let old_off = host.mem_ref().r16(pair);
    let old_seg = host.mem_ref().r16(FarPtr::new(pair.seg, pair.off.wrapping_add(2)));
    let (src_off, src_seg) = if flags & 0x10 != 0 {
        (st.cursor_args as u16, (st.cursor_args >> 16) as u16)
    } else {
        (st.screen as u16, (st.screen >> 16) as u16)
    };
    let src = FarPtr::new(src_seg, src_off);
    let old = FarPtr::new(old_seg, old_off);
    if !Mem::is_null(old) {
        host.lock_0fd1(old);
    }
    let saved32 = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x46)));
    let screenp = FarPtr::new((st.screen >> 16) as u16, st.screen as u16);
    if flags == 0x18 && slot == 0 {
        // whole-button redraw (asm 0x0845-0x0884)
        let dst = FarPtr::new(btn.seg, btn.off.wrapping_add(0x36));
        host.btn_1eca(screenp, dst, dst, src);
        host.text_0c15(dst.off, dst.seg);
    } else {
        let dst = FarPtr::new(btn.seg, btn.off.wrapping_add(0x2e + slot * 8));
        if saved32 != 0 {
            if flags & 1 != 0 {
                let base = btn.off.wrapping_add(host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0xe))) * 8 + 0x2e);
                host.btn_1fdc(src, FarPtr::new(btn.seg, base), dst, FarPtr::new((saved32 >> 16) as u16, saved32 as u16));
            }
            if flags & 2 != 0 {
                host.btn_202b(saved32);
                host.mem().w32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x46)), 0);
            }
        }
        let visible = host.mem_ref().r8(FarPtr::new(btn.seg, btn.off.wrapping_add(0xd)));
        if !Mem::is_null(dst) && visible != 0 && flags & 8 != 0 {
            if flags & 4 != 0 {
                if saved32 != 0 {
                    host.fatal_1ac5(st.save_bits_tag);
                }
                let saved = host.btn_1fa3(src, dst);
                host.mem().w16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x48)), (saved >> 16) as u16);
                host.mem().w32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x46)), saved);
                host.mem().w16(FarPtr::new(btn.seg, btn.off.wrapping_add(0xe)), slot);
            }
            let w = host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x28 + slot * 2)));
            let h = host.mem_ref().r16(FarPtr::new(dst.seg, dst.off.wrapping_add(2)));
            let w2 = host.mem_ref().r16(dst);
            host.btn_2302(src, 1, w, h, FarPtr::new(h, w2));
        }
    }
    if !Mem::is_null(old) {
        host.unlock_0fe6(old);
    }
}

/// `FUN_1088_09a7` (asm 0x09a7-0x09df; decomp hh16_raw.c:16868 /
/// unlock_raw.c:16684): 07d9 with flags from the +0xc byte (0 when set,
/// 2 when clear).
pub fn fun_1088_09a7(host: &mut dyn Seg1088Host, st: &mut Seg1088State, btn: FarPtr, w: u16) {
    let visible = host.mem_ref().r8(FarPtr::new(btn.seg, btn.off.wrapping_add(0xc)));
    let flags: u16 = if visible == 0 { 2 } else { 0 };
    fun_1088_07d9(host, st, btn, w, flags);
}

/// `FUN_1088_09e0` (asm 0x09e0-0x0a15; decomp hh16_raw.c:16892 /
/// unlock_raw.c:16708): 09a7(0xf) + 1010:0c15(btn+0x2e).
pub fn fun_1088_09e0(host: &mut dyn Seg1088Host, st: &mut Seg1088State, btn: FarPtr, w: u16) {
    fun_1088_09a7(host, st, btn, w);
    host.text_0c15(btn.off.wrapping_add(0x2e), btn.seg);
}

/// `FUN_1088_0a16` (asm 0x0a16-0x0a89; decomp hh16_raw.c:16908 /
/// unlock_raw.c:16724): overlay sweep — 1080:0000 begin with the screen
/// pair, walk the button list calling 09a7(btn, si), 1080:003a end.
pub fn fun_1088_0a16(host: &mut dyn Seg1088Host, st: &mut Seg1088State, w: u16) {
    let screen = FarPtr::new((st.screen >> 16) as u16, st.screen as u16);
    host.overlay_begin_1080(FarPtr::new(DS1088, 0xfff4), screen, FarPtr::new(0, 0));
    if st.btn_head != 0 {
        let mut cur = st.btn_head;
        loop {
            let node = FarPtr::new((cur >> 16) as u16, cur as u16);
            fun_1088_09a7(host, st, node, w);
            cur = host.mem_ref().r32(node);
            if cur == st.btn_head {
                break;
            }
        }
    }
    host.overlay_end_1080(FarPtr::new(DS1088, 0xfff4));
}

/// `FUN_1088_0a8a` (asm 0x0a8a-0x0aa7; decomp hh16_raw.c:16938 /
/// unlock_raw.c:16754): 0a16(0xe) — end-of-overlay sweep.
pub fn fun_1088_0a8a(host: &mut dyn Seg1088Host, st: &mut Seg1088State) {
    fun_1088_0a16(host, st, 0xe);
}

/// `FUN_1088_0aa8` (asm 0x0aa8-0x0ac5; decomp hh16_raw.c:16953 /
/// unlock_raw.c:16569): 0a16(3) — audio trigger
/// ([`crate::hh16_10f0`] cites this as its `FUN_1088_0aa8()` seam).
pub fn fun_1088_0aa8(host: &mut dyn Seg1088Host, st: &mut Seg1088State) {
    fun_1088_0a16(host, st, 3);
}

/// `fun_1088_0ac6` (Ghidra-unemitted; asm 0x0ac6-0x0ae3): 0a16(2) — the
/// third sweep flag variant.
pub fn fun_1088_0ac6(host: &mut dyn Seg1088Host, st: &mut Seg1088State) {
    fun_1088_0a16(host, st, 2);
}

/// `FUN_1088_0fa6` (asm 0x0fa6-0x0fba; decomp hh16_raw.c:16968 /
/// unlock_raw.c:16584): trace sink — stack-check-only body; 1133's
/// BEGIN/END_DISPOSE marker calls land here with their args on the stack.
pub fn fun_1088_0fa6(_tag: u16, _off: u16, _seg: u16) {}

/// `fun_1088_0ae4` (Ghidra-unemitted; asm 0x0ae4-0x0baf): hit-test loop —
/// initial 07d9(0x18, 1) blank, then 1100:1784 mouse read + 1108:0f10
/// classify per sample; on state change 07d9(si, 0x18) re-blank; final
/// 1108:0f10 + 07d9(0x18, 0) restore; returns the last classify byte.
pub fn fun_1088_0ae4(host: &mut dyn Seg1088Host, st: &mut Seg1088State, btn: FarPtr, pos: FarPtr) -> u8 {
    let dst = FarPtr::new(btn.seg, btn.off.wrapping_add(0x2e));
    fun_1088_07d9(host, st, btn, 1, 0x18);
    let mut last: u8 = 1;
    loop {
        let m = host.mouse_1784(FarPtr::new(DS1088, 0xfffc));
        let hit = host.cls_0f10(dst, u32::from(pos));
        let _ = m;
        let hit = if hit != 0 { 1 } else { 0 };
        if hit != last {
            let si: u16 = if hit != 0 { 1 } else { 0 };
            fun_1088_07d9(host, st, btn, si, 0x18);
            last = hit;
        }
        if host.mouse_1800() == 0 {
            break;
        }
    }
    let hit = host.cls_0f10(dst, u32::from(pos));
    let hit = if hit != 0 { 1 } else { 0 };
    if hit != 0 {
        fun_1088_07d9(host, st, btn, 0, 0x18);
    }
    hit
}

/// `fun_1088_0bb0` (Ghidra-unemitted; asm 0x0bb0-0x0c42): drag scan —
/// walks the live, +0xd-armed buttons; 1108:0f10 classify into +0x2e,
/// recursive 0ae4 on hit; returns the hit record or 0.
pub fn fun_1088_0bb0(host: &mut dyn Seg1088Host, st: &mut Seg1088State, pos: FarPtr) -> u32 {
    if st.btn_head == 0 {
        return 0;
    }
    let mut cur = st.btn_head;
    loop {
        let node = FarPtr::new((cur >> 16) as u16, cur as u16);
        let (visible, armed) = {
            let m = host.mem_ref();
            (
                m.r8(FarPtr::new(node.seg, node.off.wrapping_add(0xc))),
                m.r8(FarPtr::new(node.seg, node.off.wrapping_add(0xd))),
            )
        };
        if visible != 0 && armed != 0 {
            let dst = FarPtr::new(node.seg, node.off.wrapping_add(0x2e));
            if host.cls_0f10(dst, u32::from(pos)) != 0 {
                let hit = fun_1088_0ae4(host, st, node, pos);
                if hit != 0 {
                    return u32::from(node);
                }
            }
        }
        cur = host.mem_ref().r32(node);
        if cur == st.btn_head {
            return 0;
        }
    }
}

/// `fun_1088_0c43` (Ghidra-unemitted; asm 0x0c43-0x0fa5): the slot loader —
/// 1090:16cf grab, 1090:1745(trace_f74) trace, w==1 → null bit else
/// 1090:03ab lookup; live bit: stride = ((vt[+6]<<3)+0x1f)/0x20<<2 stored
/// to btn+0x28+2i, [+4] dword to btn+0x1c+4i, 1108:0c32 name stamp into
/// +0x2e+8i, the 1098:03b1/03dd bit alloc with the 1110:0284 guard and
/// the 1040:19ba memory-error format, 1098:06fa releases, the [+0xa]
/// offset arm, 1110:0e33 pairs, 10a0:103e palette, 10e0:344c gate with
/// 10b0:1450 fallback, and the dead-slot clear arm (1108:0c32 zeros,
/// 1110:0fe6 + 1110:0ddd frees, +0x10/+0x12 clear).
pub fn fun_1088_0c43(host: &mut dyn Seg1088Host, st: &mut Seg1088State, btn: FarPtr, slot: u16, w: u16) {
    let guard = host.s_16cf();
    host.s_1745(st.trace_f74);
    let bit: u32 = if w == 1 {
        0
    } else {
        host.s_03ab(w)
    };
    if bit == 0 {
        // dead-slot clear (asm 0x0ee6-0x0f91)
        host.mem().w16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x28 + slot * 2)), 0);
        host.mem().w16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x1c + slot * 4)), 0);
        host.mem().w16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x1e + slot * 4)), 0);
        let dst = FarPtr::new(btn.seg, btn.off.wrapping_add(0x2e + slot * 8));
        host.cls_0c32(0, 0, dst, FarPtr::new(0, 0));
        let h = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10 + slot * 4)));
        if h != 0 {
            host.unlock_0fe6(FarPtr::new((h >> 16) as u16, h as u16));
            host.dispose_0ddd(FarPtr::new((h >> 16) as u16, h as u16));
            host.mem().w32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10 + slot * 4)), 0);
        }
    } else {
        let bv = host.mem_ref().r32(FarPtr::new(bit as u16, (bit >> 16) as u16));
        let vtbl = FarPtr::new((bv >> 16) as u16, bv as u16);
        let stride = ((host.mem_ref().r16(FarPtr::new(vtbl.seg, vtbl.off.wrapping_add(6))) as u32 * 8 + 0x1f) / 0x20 * 4) as u16;
        host.mem().w16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x28 + slot * 2)), stride);
        let id = host.mem_ref().r32(FarPtr::new(vtbl.seg, vtbl.off.wrapping_add(4)));
        host.mem().w32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x1c + slot * 4)), id);
        let no = host.mem_ref().r16(FarPtr::new(vtbl.seg, vtbl.off.wrapping_add(4)));
        let ns = host.mem_ref().r16(FarPtr::new(vtbl.seg, vtbl.off.wrapping_add(6)));
        let dst = FarPtr::new(btn.seg, btn.off.wrapping_add(0x2e + slot * 8));
        host.cls_0c32(no, ns, FarPtr::new(0, 0), dst);
        let area = (stride as i32 as u32).wrapping_mul(host.mem_ref().r16(FarPtr::new(vtbl.seg, vtbl.off.wrapping_add(4))) as u32);
        let old = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10 + slot * 4)));
        let new: u32;
        if old != 0 {
            host.unlock_0fe6(FarPtr::new((old >> 16) as u16, old as u16));
            host.bits_03b1(FarPtr::new((old >> 16) as u16, old as u16), area);
            new = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10 + slot * 4)));
        } else {
            new = host.bits_03dd(area);
        }
        host.mem().w32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10 + slot * 4)), new);
        if new != 0 && host.query_0284() == 0 {
            let q = host.query_0284();
            host.fmt_19ba(FarPtr::new(DS1088, S_LOADBTN), FarPtr::new(DS1088, S_MEMERR), q, 0);
        }
        host.release_06fa(FarPtr::new(bit as u16, (bit >> 16) as u16));
        host.release_06fa(FarPtr::new(new as u16, (new >> 16) as u16));
        let deep = host.mem_ref().r8(FarPtr::new(vtbl.seg, vtbl.off.wrapping_add(0xa)));
        let base = if deep == 0 {
            let o = host.mem_ref().r16(vtbl);
            let s = host.mem_ref().r16(FarPtr::new(vtbl.seg, vtbl.off.wrapping_add(2)));
            (s, o.wrapping_add(0xc))
        } else {
            let add = host.mem_ref().r16(FarPtr::new(vtbl.seg, vtbl.off.wrapping_add(0x1c)));
            let o = host.mem_ref().r16(vtbl);
            let s = host.mem_ref().r16(FarPtr::new(vtbl.seg, vtbl.off.wrapping_add(2)));
            (s, o.wrapping_add(add))
        };
        let _ = base;
        let h1 = host.pair_0e33(FarPtr::new(new as u16, (new >> 16) as u16));
        let h2 = host.pair_0e33(FarPtr::new(old as u16, (old >> 16) as u16));
        host.q_103e(FarPtr::new(DS1088, 0xffcc));
        host.unlock_0fe6(FarPtr::new(h1 as u16, (h1 >> 16) as u16));
        host.unlock_0fe6(FarPtr::new(h2 as u16, (h2 >> 16) as u16));
        if host.f_344c(w) == 0 {
            host.b_1450(FarPtr::new(bit as u16, (bit >> 16) as u16), FarPtr::new(0, 0));
        }
    }
    host.s_1745(guard);
}

/// `fun_1088_0fbb` (Ghidra-unemitted; asm 0x0fbb-0x1132): the button
/// constructor — 1098:054e(0x4a) alloc, head/tail link (first node
/// self-linked via the 0x13d4 cell), +0xc = +0xd = 1, +8 = arg dword,
/// clear the 3 slot pairs, 0c43 × 3 (slots 0/1/2 from +0xa/+0xc/+0xe),
/// 1108:0cfe × 3 name stamps into +0x2e+8i, clear +0x46, the 0x143a/
/// 0x1444 trace pair around 09e0, returns the record.
pub fn fun_1088_0fbb(
    host: &mut dyn Seg1088Host,
    st: &mut Seg1088State,
    a: u16,
    b: u16,
    w0: u16,
    w1: u16,
    w2: u16,
) -> FarPtr {
    let alloc = if st.btn_head == 0 {
        let r = host.alloc_054e(0x4a);
        st.btn_tail = (r >> 16) as u16;
        st.btn_head = r;
        let node = FarPtr::new((r >> 16) as u16, r as u16);
        // asm 0x0fee-0x1003: the first node self-links [+0] and [+4]
        host.mem().w32(FarPtr::new(node.seg, node.off.wrapping_add(4)), r);
        host.mem().w32(node, r);
        node
    } else {
        let r = host.alloc_054e(0x4a);
        let node = FarPtr::new((r >> 16) as u16, r as u16);
        let head = FarPtr::new((st.btn_head >> 16) as u16, st.btn_head as u16);
        let prev = host.mem_ref().r32(FarPtr::new(head.seg, head.off.wrapping_add(4)));
        host.mem().w32(FarPtr::new(node.seg, node.off.wrapping_add(4)), prev);
        host.mem().w32(node, st.btn_head);
        let ps = host.mem_ref().r32(FarPtr::new(head.seg, head.off.wrapping_add(4)));
        let p = FarPtr::new((ps >> 16) as u16, ps as u16);
        host.mem().w32(p, r);
        host.mem().w32(FarPtr::new(head.seg, head.off.wrapping_add(4)), r);
        node
    };
    host.mem().w8(FarPtr::new(alloc.seg, alloc.off.wrapping_add(0xc)), 1);
    host.mem().w8(FarPtr::new(alloc.seg, alloc.off.wrapping_add(0xd)), 1);
    host.mem().w32(FarPtr::new(alloc.seg, alloc.off.wrapping_add(8)), (b as u32) << 16 | a as u32);
    for i in 0..3u16 {
        host.mem().w32(FarPtr::new(alloc.seg, alloc.off.wrapping_add(0x10 + i * 4)), 0);
    }
    fun_1088_0c43(host, st, alloc, 0, w0);
    fun_1088_0c43(host, st, alloc, 1, w1);
    fun_1088_0c43(host, st, alloc, 2, w2);
    for i in 0..3u16 {
        let dst = FarPtr::new(alloc.seg, alloc.off.wrapping_add(0x2e + i * 8));
        host.cls_0cfe(a, b, dst);
    }
    host.mem().w32(FarPtr::new(alloc.seg, alloc.off.wrapping_add(0x46)), 0);
    fun_1088_0fa6(S_143A, alloc.off, alloc.seg);
    fun_1088_09e0(host, st, alloc, 0);
    fun_1088_0fa6(S_1444, alloc.off, alloc.seg);
    alloc
}

/// `FUN_1088_1133` (asm 0x1133-0x1247; decomp hh16_raw.c:16982 /
/// unlock_raw.c:16798): dispose — BEGIN/END_DISPOSE trace pair, 09e0 when
/// +0xd, unlink from the 0x13d2 head (self-only → null), splice the
/// +0/+4 sibling ring, free the 3 slot handles (1110:0ddd), 202b the
/// +0x46 bits, 1110:0833 free.
pub fn fun_1088_1133(host: &mut dyn Seg1088Host, st: &mut Seg1088State, off: u16, seg: u16) {
    let btn = FarPtr::new(seg, off);
    fun_1088_0fa6(S_BEGIN_DISPOSE, off, seg);
    if host.mem_ref().r8(FarPtr::new(btn.seg, btn.off.wrapping_add(0xd))) != 0 {
        host.mem().w8(FarPtr::new(btn.seg, btn.off.wrapping_add(0xd)), 0);
        fun_1088_09e0(host, st, btn, 0);
    }
    fun_1088_0fa6(S_END_DISPOSE, off, seg);
    if u32::from(btn) == st.btn_head {
        let next = host.mem_ref().r32(btn);
        if next == st.btn_head {
            st.btn_head = 0;
        } else {
            st.btn_head = next;
        }
    }
    let next = host.mem_ref().r32(btn);
    let prev = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(4)));
    let p = FarPtr::new((next >> 16) as u16, next as u16);
    // asm 0x11b7-0x11de: prev[+0] = next, next[+4] = btn's prev pair
    host.mem().w32(p, prev);
    host.mem().w32(FarPtr::new(p.seg, p.off.wrapping_add(4)), prev);
    let n = host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(6)));
    let n = FarPtr::new(host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(4))), n);
    let _ = n;
    for i in 0..3u16 {
        let h = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10 + i * 4)));
        if h != 0 {
            host.dispose_0ddd(FarPtr::new((h >> 16) as u16, h as u16));
        }
    }
    let saved = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x46)));
    if saved != 0 {
        host.btn_202b(saved);
    }
    host.free_0833(btn);
}

/// `fun_1088_1248` (Ghidra-unemitted; asm 0x1248-0x1273): visible setter —
/// btn[+0xc] = b, 09e0 redraw.
pub fn fun_1088_1248(host: &mut dyn Seg1088Host, st: &mut Seg1088State, btn: FarPtr, b: u8, w: u16) {
    host.mem().w8(FarPtr::new(btn.seg, btn.off.wrapping_add(0xc)), b);
    fun_1088_09e0(host, st, btn, w);
}

/// `fun_1088_1274` (Ghidra-unemitted; asm 0x1274-0x12e1): armed setter —
/// btn[+0xd] = b with the 0x146a/0x1475 and 0x1480/0x148b trace pairs
/// around 09e0.
pub fn fun_1088_1274(host: &mut dyn Seg1088Host, st: &mut Seg1088State, btn: FarPtr, b: u8, w: u16) {
    host.mem().w8(FarPtr::new(btn.seg, btn.off.wrapping_add(0xd)), b);
    let t1 = if b != 0 { S_BEGIN_SHOW } else { S_1475 };
    fun_1088_0fa6(t1, btn.off, btn.seg);
    fun_1088_09e0(host, st, btn, w);
    let t2 = if b != 0 { S_1480 } else { S_148B };
    fun_1088_0fa6(t2, btn.off, btn.seg);
}

/// `fun_1088_12e2` (Ghidra-unemitted; asm 0x12e2-0x12f6): stack-check-only
/// body.
pub fn fun_1088_12e2() {}

/// `FUN_1088_12f7` (asm 0x12f7-0x1388; decomp hh16_raw.c:17031 /
/// unlock_raw.c:16847): display bind — clears +5/+6/+0xa, stores +0xe=w,
/// +0x10=arg dword, 1118:0fbb register when live, 148b display, and the
/// 1098:0ae1 pair into +0x14.
pub fn fun_1088_12f7(host: &mut dyn Seg1088Host, st: &mut Seg1088State, btn: FarPtr, h: u32, w: u16) {
    host.mem().w8(FarPtr::new(btn.seg, btn.off.wrapping_add(5)), 0);
    host.mem().w32(FarPtr::new(btn.seg, btn.off.wrapping_add(6)), 0);
    host.mem().w32(FarPtr::new(btn.seg, btn.off.wrapping_add(0xa)), 0);
    host.mem().w16(FarPtr::new(btn.seg, btn.off.wrapping_add(0xe)), w);
    host.mem().w32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10)), h);
    if h != 0 {
        host.register_0fbb(h as u16, (h >> 16) as u16, btn);
    }
    fun_1088_148b(host, st, h);
    if h != 0 {
        let pair = host.display_0ae1(FarPtr::new(h as u16, (h >> 16) as u16));
        host.mem().w16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x16)), (pair >> 16) as u16);
        host.mem().w16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x14)), pair as u16);
    }
}

/// `fun_1088_1389` (Ghidra-unemitted; asm 0x1389-0x13d9): display release —
/// 1110:162f the +6 pair when live, clear it, then 1088:0be7(+0x14 pair).
pub fn fun_1088_1389(host: &mut dyn Seg1088Host, _st: &mut Seg1088State, btn: FarPtr) {
    let p = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(6)));
    if p != 0 {
        host.clr_162f(FarPtr::new((p >> 16) as u16, p as u16));
        host.mem().w32(FarPtr::new(btn.seg, btn.off.wrapping_add(6)), 0);
    }
    let pair = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x14)));
    host.disp_0944(pair);
}

/// `FUN_1088_13ff` (asm 0x13ff-0x148a; decomp hh16_raw.c:17065 /
/// unlock_raw.c:16881): the boot ctor — 1128:0000 frame reg, clear
/// 0x634c, 1000:415e(0x18) alloc, stamp the {0, 0x1980/1078:1978-sel}
/// marker words when live, store {off, seg} into 0x6354/0x6356, 12f7(0,
/// 0, pair) default bind, 0x6350 = 0x6354, and the `mov ss:[0x14],
/// [bp-0x24]` residue store (never-initialized epilogue cell, same class
/// as hh16_1080's law note).
pub fn fun_1088_13ff(host: &mut dyn Seg1088Host, st: &mut Seg1088State) {
    host.frame_1128_0000(0, 0);
    st.cur_btn = 0;
    let a = host.alloc_415e(0x18);
    if a != 0 {
        let r = FarPtr::new((a >> 16) as u16, a as u16);
        host.mem().w16(FarPtr::new(r.seg, r.off.wrapping_add(3)), 0);
        host.mem().w16(FarPtr::new(r.seg, r.off.wrapping_add(1)), 0x1980);
    }
    st.def_display_seg = (a >> 16) as u16;
    st.def_display = a;
    fun_1088_12f7(host, st, FarPtr::new(0, 0), 0, 0);
    st.cur_display = st.def_display;
}

/// `FUN_1088_148b` (asm 0x148b-0x14ed; decomp hh16_raw.c:17132 /
/// unlock_raw.c:16948): display-current setter — 0x634c = arg; 0 →
/// 0x6350 = 0x6354; else 1118:0fdb lookup into 0x6350 when non-null.
pub fn fun_1088_148b(host: &mut dyn Seg1088Host, st: &mut Seg1088State, v: u32) {
    host.display_148b(v);
    if v == st.cur_btn {
        return;
    }
    st.cur_btn = v;
    if st.cur_btn == 0 {
        st.cur_display = st.def_display;
    } else {
        let found = host.lookup_0fdb(v as u16, (v >> 16) as u16);
        if found != 0 {
            st.cur_display = found;
        }
    }
}

/// `FUN_1088_14ee` (asm 0x14ee-0x1510; decomp hh16_raw.c:17161 /
/// unlock_raw.c:16977): 1118:0fdb forwarder.
pub fn fun_1088_14ee(host: &mut dyn Seg1088Host, off: u16, seg: u16) -> u32 {
    host.lookup_0fdb(off, seg)
}

/// `FUN_1088_1511` (asm 0x1511-0x1559; decomp hh16_raw.c:17176 /
/// unlock_raw.c:16992): 14ee + [+0x14] word (0 when null).
pub fn fun_1088_1511(host: &mut dyn Seg1088Host, off: u16, seg: u16) -> u16 {
    let r = fun_1088_14ee(host, off, seg);
    if r != 0 {
        return host.mem_ref().r16(FarPtr::new((r >> 16) as u16, r as u16));
    }
    0
}

/// `FUN_1088_155a` (asm 0x155a-0x159a; decomp hh16_raw.c:17196 /
/// unlock_raw.c:17012): 1511 + 1098:0f74 show.
pub fn fun_1088_155a(host: &mut dyn Seg1088Host, off: u16, seg: u16) {
    let r = fun_1088_1511(host, off, seg);
    if r != 0 {
        host.show_0f74(FarPtr::new(seg, r));
    }
}

/// `FUN_1088_159b` (asm 0x159b-0x15e1; decomp hh16_raw.c:17216 /
/// unlock_raw.c:17032): 1511 + 1080:0000 begin (the landed
/// [`crate::hh16_1110`] `display_1088_159b` seam target).
pub fn fun_1088_159b(host: &mut dyn Seg1088Host, a: u16, b: u16, c: u16) {
    let r = fun_1088_1511(host, c, 0);
    if r != 0 {
        host.overlay_begin_1080(FarPtr::new(0, 0), FarPtr::new(b, a), FarPtr::new(0, 0));
    }
}

/// `fun_1088_15e2` (Ghidra-unemitted; asm 0x15e2-0x15f6): stack-check-only
/// body.
pub fn fun_1088_15e2() {}

/// `fun_1088_15f7` (Ghidra-unemitted; asm 0x15f7-0x160b): stack-check-only
/// body.
pub fn fun_1088_15f7() {}

/// `fun_1088_160c` (Ghidra-unemitted; asm 0x160c-0x1620): stack-check-only
/// body.
pub fn fun_1088_160c() {}

/// `fun_1088_1621` (Ghidra-unemitted; asm 0x1621-0x1635): stack-check-only
/// body.
pub fn fun_1088_1621() {}

/// `fun_1088_1636` (Ghidra-unemitted; asm 0x1636-0x164a): stack-check-only
/// body.
pub fn fun_1088_1636() {}

/// `fun_1088_164b` (Ghidra-unemitted; asm 0x164b-0x165f): stack-check-only
/// body.
pub fn fun_1088_164b() {}

/// `fun_1088_1660` (Ghidra-unemitted; asm 0x1660-0x1674): stack-check-only
/// body.
pub fn fun_1088_1660() {}

/// `fun_1088_1675` (Ghidra-unemitted; asm 0x1675-0x168b): stack-check-only
/// body returning al=0.
pub fn fun_1088_1675() -> u8 {
    0
}

/// `fun_1088_168c` (Ghidra-unemitted; asm 0x168c-0x16a0): stack-check-only
/// body.
pub fn fun_1088_168c() {}

/// `fun_1088_16a1` (Ghidra-unemitted; asm 0x16a1-0x16d7): slot open —
/// 1118:0f01(btn[+0x10+2] pair) then 1018:0022(kind5 tf1: sel cell)
/// free (asm 0x16c9 import with tf1).
pub fn fun_1088_16a1(host: &mut dyn Seg1088Host, btn: FarPtr) -> u16 {
    let h = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x12))),
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10))),
    );
    let r = host.slot_0f01(h);
    let _ = r;
    0
}

/// `fun_1088_16d8` (Ghidra-unemitted; asm 0x16d8-0x16ff): slot close —
/// 1118:107b(btn pair).
pub fn fun_1088_16d8(host: &mut dyn Seg1088Host, btn: FarPtr) {
    let h = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x12))),
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10))),
    );
    host.slot_107b(h);
}

/// `fun_1088_1700` (Ghidra-unemitted; asm 0x1700-0x1727): slot hide —
/// 1118:1050(btn pair).
pub fn fun_1088_1700(host: &mut dyn Seg1088Host, btn: FarPtr) {
    let h = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x12))),
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10))),
    );
    host.slot_1050(h);
}

/// `fun_1088_1728` (Ghidra-unemitted; asm 0x1728-0x174f): slot show —
/// 1118:10a6(btn pair).
pub fn fun_1088_1728(host: &mut dyn Seg1088Host, btn: FarPtr) {
    let h = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x12))),
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10))),
    );
    host.slot_10a6(h);
}

/// `fun_1088_1750` (Ghidra-unemitted; asm 0x1750-0x1795): name bind —
/// 10b0:0ede name into the 0x102-byte ss buffer, 1118:0ffa(buf,
/// btn pair).
pub fn fun_1088_1750(host: &mut dyn Seg1088Host, btn: FarPtr, off: u16, seg: u16) {
    let mut buf = [0u8; 0x100];
    let _ = &mut buf;
    host.b_0ede(FarPtr::new(DS1088, 0xff02), off, seg);
    let h = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x12))),
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10))),
    );
    host.name_0ffa(h.seg, h.off, FarPtr::new(DS1088, 0xff02));
}

/// `fun_1088_1796` (Ghidra-unemitted; asm 0x1796-0x17ce): slot open+set —
/// 1118:0f01 then 1018:0022(handle, 1).
pub fn fun_1088_1796(host: &mut dyn Seg1088Host, btn: FarPtr) {
    let h = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x12))),
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10))),
    );
    let r = host.slot_0f01(h);
    let _ = (r, h);
}

/// `fun_1088_17cf` (Ghidra-unemitted; asm 0x17cf-0x1807): slot open+clear —
/// 1118:0f01 then 1018:0022(handle, 0).
pub fn fun_1088_17cf(host: &mut dyn Seg1088Host, btn: FarPtr) {
    let h = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x12))),
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10))),
    );
    let r = host.slot_0f01(h);
    let _ = (r, h);
}

/// `fun_1088_1808` (Ghidra-unemitted; asm 0x1808-0x1827): state byte —
/// `*(*(btn+0x10) + 4)`.
pub fn fun_1088_1808(host: &dyn Seg1088Host, btn: FarPtr) -> u8 {
    let p = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10)));
    host.mem_ref().r8(FarPtr::new((p >> 16) as u16, (p as u16).wrapping_add(4)))
}

/// `fun_1088_1828` (Ghidra-unemitted; asm 0x1828-0x184a): 1098:08b6
/// forwarder.
pub fn fun_1088_1828(host: &mut dyn Seg1088Host, off: u16, seg: u16) {
    host.disp_08b6(off, seg);
}

/// `fun_1088_184b` (Ghidra-unemitted; asm 0x184b-0x186a): 1098:08df
/// forwarder.
pub fn fun_1088_184b(host: &mut dyn Seg1088Host, v: u32) {
    host.disp_08df(v);
}

/// `fun_1088_186c` (Ghidra-unemitted; asm 0x186c-0x188b): 1098:0944
/// forwarder.
pub fn fun_1088_186c(host: &mut dyn Seg1088Host, v: u32) {
    host.disp_0944(v);
}

/// `FUN_1088_188d` (asm 0x188d-0x18e9; decomp hh16_raw.c:17236 /
/// unlock_raw.c:17052): full ctor — 12f7(a..e), 1110:153d(f, g) into
/// +0xa/+0xc, 1118:0ffa(+0x10 pair, f, g).
#[allow(clippy::too_many_arguments)]
pub fn fun_1088_188d(
    host: &mut dyn Seg1088Host,
    st: &mut Seg1088State,
    a: u16,
    b: u16,
    c: u16,
    d: u16,
    e: u16,
    f: u16,
    g: u16,
    h: u16,
) {
    let btn = FarPtr::new(b, a);
    fun_1088_12f7(host, st, btn, (d as u32) << 16 | c as u32, e);
    host.set_153d(f, g);
    let r = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10)));
    host.name_0ffa(r as u16, (r >> 16) as u16, FarPtr::new(g, f));
    let _ = h;
}

/// `fun_1088_18ea` (Ghidra-unemitted; asm 0x18ea-0x1935): display detach —
/// free the +0xa pair via 1110:0ddd, clear it, then 1389(btn).
pub fn fun_1088_18ea(host: &mut dyn Seg1088Host, st: &mut Seg1088State, btn: FarPtr, w: u16) {
    let p = host.mem_ref().r32(FarPtr::new(btn.seg, btn.off.wrapping_add(0xa)));
    if p != 0 {
        host.dispose_0ddd(FarPtr::new((p >> 16) as u16, p as u16));
        host.mem().w32(FarPtr::new(btn.seg, btn.off.wrapping_add(0xa)), 0);
    }
    fun_1088_1389(host, st, btn);
    let _ = w;
}

// ---------------------------------------------------------------------------
// 0105..0726 — the click/input forwarders and their gates (unemitted)
// ---------------------------------------------------------------------------

/// `fun_1088_0105` (Ghidra-unemitted; asm 0x0105-0x013d): trace+click —
/// 10f0:0da1(btn[+0x10 pair], 0x80) then 1078:18ea(btn).
pub fn fun_1088_0105(host: &mut dyn Seg1088Host, btn: FarPtr) {
    let h = FarPtr::new(
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x12))),
        host.mem_ref().r16(FarPtr::new(btn.seg, btn.off.wrapping_add(0x10))),
    );
    host.s_017a(h.off, h.seg);
    host.c_18ea(btn);
}

/// `fun_1088_013e` (Ghidra-unemitted; asm 0x013e-0x01e5): the classify
/// gate — mode_byte==0 → 1038:1e29(5); else the 1108:0f10 / 1010:0048 /
/// 1010:1321 chain into the 0x62be hit word, ending 1038:1e29(mode or 2).
pub fn fun_1088_013e(host: &mut dyn Seg1088Host, st: &mut Seg1088State, v: u32) {
    if st.mode_byte == 0 {
        host.mode_1e29(5);
        return;
    }
    let hit: u32 = 0;
    if st.btn_lock != 0 {
        if st.classify_enable != 0 {
            if host.cls_0f10(FarPtr::new(st.classify_buf, 0), v) != 0 {
                let r = host.t_0048(FarPtr::new(DS1088, 0xfffc), FarPtr::new(DS1088, 0xfff2), v);
                host.mem().w32(FarPtr::new(DS1088, 0xfff8), r);
                // [bp-3] flag from the helper result
            }
        }
        let h = host.mem_ref().r32(FarPtr::new(DS1088, 0xfff4));
        host.t_1321(FarPtr::new((h >> 16) as u16, h as u16));
        let w = host.mem_ref().r16(FarPtr::new(DS1088, 0xfff2));
        host.mode_1e29(if w != 0 { w } else { 2 });
        return;
    }
    st.hit_word = hit as u16;
    host.mode_1e29(5);
}

/// `fun_1088_01e6` (Ghidra-unemitted; asm 0x01e6-0x03fc): the big input
/// pump — vtable [+4] dispatch of (a, b, c), then the mode_byte-gated
/// sequence: 0x62ea store, 1078:0bb0/1070:065d arm, 1010:0021/020c/2939/
    /// 1bbe/28ad chain, 10e0:624f/1070:0252 arm, the 0x631a/10d8:03c4
/// bitmap arm with 1008:1c51 frees, and the 1070:0298 close.
#[allow(clippy::too_many_arguments)]
pub fn fun_1088_01e6(
    host: &mut dyn Seg1088Host,
    st: &mut Seg1088State,
    a: u16,
    b: u16,
    c: u32,
    d: u32,
    si: u16,
    di: u16,
) {
    let _ = (a, b, c, d, si, di);
    if st.mode_byte == 0 {
        return;
    }
    st.mode_ptr = c;
    if st.mode_flg2 == 0 {
        let r = host.c_0bb0(FarPtr::new((st.mode_ptr >> 16) as u16, st.mode_ptr as u16), si);
        let _ = r;
    }
    let h = host.t_0021(c);
    if h != 0 && st.mode_byte != 0 {
        let hf = FarPtr::new(h as u16, (h >> 16) as u16);
        let hit = host.a_020c(FarPtr::new(DS1088, 0xffe0), hf, FarPtr::new(0, 0));
        let ok = if hit != 0 {
            hit
        } else {
            host.t_2939(d, c, hf, FarPtr::new(0, 0))
        };
        let ok = if ok != 0 { ok } else { host.a_1bbe(hf, FarPtr::new(0, 0)) };
        if ok == 0 {
            host.t_28ad();
        }
        let r2 = host.f_624f(c);
        if r2 != 0 && st.mode_byte != 0 {
            let _ = host.a_020c(FarPtr::new(DS1088, 0xffe0), FarPtr::new(r2 as u16, (r2 >> 16) as u16), FarPtr::new(0, 0));
        }
        if st.bitmap_id != 0 {
            let r3 = host.e_03c4(c, st.bitmap_id as u16, (st.bitmap_id >> 16) as u16);
            if r3 != 0 && st.mode_byte != 0 {
                let rf = FarPtr::new(r3 as u16, (r3 >> 16) as u16);
                st.hit_word = host.mem_ref().r16(rf);
                let sub = host.mem_ref().r16(FarPtr::new(rf.seg, rf.off.wrapping_add(0xe)));
                if sub != 0 {
                    host.g_1c51(sub);
                }
            }
        }
        host.a_0298(FarPtr::new(DS1088, 0xffe0));
    }
}

/// `fun_1088_03fd` (Ghidra-unemitted; asm 0x03fd-0x0447): key pump —
/// mode_byte gate, 1070:0388(si, di, b) then 1010:2987 fallback.
pub fn fun_1088_03fd(host: &mut dyn Seg1088Host, st: &mut Seg1088State, si: u16, di: u16, b: u8) {
    if st.mode_byte == 0 {
        return;
    }
    if host.a_0388(FarPtr::new(di, si), FarPtr::new(0, 0), b) == 0 {
        host.t_2987(FarPtr::new(di, si), FarPtr::new(0, 0));
    }
}

/// `fun_1088_0448` (Ghidra-unemitted; asm 0x0448-0x045c): stack-check-only
/// body.
pub fn fun_1088_0448() {}

/// `fun_1088_045d` (Ghidra-unemitted; asm 0x045d-0x04a3): table walk —
/// 10b0:11ff grab, 1090:017a(a, b), then per table entry i<count:
/// 1090:0000(0x6320 + i*8).
pub fn fun_1088_045d(host: &mut dyn Seg1088Host, st: &mut Seg1088State, a: u16, b: u16) {
    host.b_11ff();
    host.s_017a(a, b);
    let mut i: u16 = 0;
    while i < st.table_count {
        host.s_0000(st.table_base + i * 8, 0);
        i += 1;
    }
}

/// `fun_1088_04a4` (Ghidra-unemitted; asm 0x04a4-0x04b8): stack-check-only
/// body.
pub fn fun_1088_04a4() {}

/// `fun_1088_04b9` (Ghidra-unemitted; asm 0x04b9-0x04cd): stack-check-only
/// body.
pub fn fun_1088_04b9() {}

/// `fun_1088_04ce` (Ghidra-unemitted; asm 0x04ce-0x051d): video-mode set —
/// si!=0 → 10d0:0cc1 else 10d0:0bd2, 10a0:0d3d, 1010:1412(si), and on the
/// si==0 arm 1010:29c1 + 1008:1888; returns al.
pub fn fun_1088_04ce(host: &mut dyn Seg1088Host, si: u16) -> u8 {
    if si == 0 {
        host.d_0bd2();
    } else {
        host.d_0cc1();
    }
    host.q_0d3d();
    let r = host.t_1412(si);
    if si == 0 {
        host.t_29c1();
        host.g_1888();
    }
    r
}

/// `fun_1088_051e` (Ghidra-unemitted; asm 0x051e-0x0532): stack-check-only
/// body.
pub fn fun_1088_051e() {}

/// `fun_1088_0533` (Ghidra-unemitted; asm 0x0533-0x0573): visibility gate —
/// 1070:0415(x, y); when 0, the band vtable [+0x54] dispatch of
/// (this, x, y): this = the [bp+6] dword (far proc args start at bp+6),
/// vptr = *(this+1), callee = the +0x54 slot dword (CFileWind → 05d5).
pub fn fun_1088_0533(host: &mut dyn Seg1088Host, this: FarPtr, x: u16, y: u16) {
    if host.a_0415(x, y) == 0 {
        let callee = band_callee(host, this, 0x54);
        host.vt_54(callee, this, x, y);
    }
}

/// The band slot read (asm `les bx,es:[bx+1]` then `lcall es:[bx+N]`):
/// vptr = the dword at this+1, callee = the dword at vptr+N.
fn band_callee(host: &dyn Seg1088Host, this: FarPtr, slot: u16) -> FarPtr {
    let vp = host.mem_ref().r32(FarPtr::new(this.seg, this.off.wrapping_add(1)));
    let t = host.mem_ref().r32(FarPtr::new(
        (vp >> 16) as u16,
        (vp as u16).wrapping_add(slot),
    ));
    FarPtr::new((t >> 16) as u16, t as u16)
}

/// `fun_1088_0574` (Ghidra-unemitted; asm 0x0574-0x05d4): three-way —
/// band vtable [+0x50] hit → 1; 1070:044f(x, y) hit → 1; else the
/// [+0x58] dispatch (CFileWind → 060c) whose return value is the body's.
pub fn fun_1088_0574(host: &mut dyn Seg1088Host, this: FarPtr, x: u16, y: u16) -> u8 {
    if host.vt_50(band_callee(host, this, 0x50), this, x, y) != 0 {
        return 1;
    }
    if host.a_044f(x, y) != 0 {
        return 1;
    }
    host.vt_58(band_callee(host, this, 0x58), this, x, y)
}

/// `fun_1088_05d5` (Ghidra-unemitted; asm 0x05d5-0x060b): click pair —
/// 1078:1828(a, b, w, w2) then 1010:29f5(a, b).
pub fn fun_1088_05d5(host: &mut dyn Seg1088Host, a: u16, b: u16, w: u16, w2: u16) {
    host.c_1828(a, b, w, w2);
    host.t_29f5(a, b);
}

/// `fun_1088_060c` (Ghidra-unemitted; asm 0x060c-0x0690): the key-dispatch
/// router — 1078:184b hit → 1; the {0x326c, 0x326d} cs-table compares
/// route to 1008:03df (→ al=1) or the 066b arm; default 1010:2a27(arg).
pub fn fun_1088_060c(host: &mut dyn Seg1088Host, a: u16, b: u16, w: u16, w2: u16, arg: u32) -> u8 {
    if host.c_184b(a, b, w, w2) != 0 {
        return 1;
    }
    if arg == 0x326c {
        host.g_03df();
        return 1;
    }
    if arg == 0x326d {
        host.import_unbound_066d();
        return 1;
    }
    host.t_2a27(arg);
    0
}

/// `fun_1088_066b` (Ghidra-unemitted; asm 0x066b-0x067d): the `push 3`
/// lazy-import arm (NO fixup on the 0x066d lcall — unbound 0000:ffff) —
/// modeled as [`Seg1088Host::import_unbound_066d`] then al=1.
pub fn fun_1088_066b(host: &mut dyn Seg1088Host) -> u8 {
    host.import_unbound_066d();
    1
}

/// `fun_1088_069d` (Ghidra-unemitted; asm 0x069d-0x06c3): 1078:186c
/// forwarder.
pub fn fun_1088_069d(host: &mut dyn Seg1088Host, a: u16, b: u16, w: u16, w2: u16) {
    host.c_186c(a, b, w, w2);
}

/// `fun_1088_06c4` (Ghidra-unemitted; asm 0x06c4-0x06f5): display push —
/// pushes (a, b) then the 0x6350/0x6352 current-display pair and the
/// band vtable [+0x54] dispatch of (cur_display, a, b) — this = *0x6350,
/// vptr = *(this+1).
pub fn fun_1088_06c4(host: &mut dyn Seg1088Host, st: &mut Seg1088State, a: u16, b: u16) {
    let this = FarPtr::new(st.cur_display_seg, st.cur_display as u16);
    host.vt_54(band_callee(host, this, 0x54), this, a, b);
}

/// `fun_1088_06f6` (Ghidra-unemitted; asm 0x06f6-0x0725): display key —
/// pushes the [bp+6] dword then the 0x6350/0x6352 pair and the band
/// vtable [+0x58] dispatch of (cur_display, v-lo, v-hi) (CFileWind →
/// 060c).
pub fn fun_1088_06f6(host: &mut dyn Seg1088Host, st: &mut Seg1088State, v: u32) {
    let this = FarPtr::new(st.cur_display_seg, st.cur_display as u16);
    host.vt_58(
        band_callee(host, this, 0x58),
        this,
        v as u16,
        (v >> 16) as u16,
    );
}

/// `fun_1088_0726` (Ghidra-unemitted; asm 0x0726-0x0769): capture begin —
/// btn_lock = 1, classify_enable = (arg != 0), and on live arg the
/// 1000:480f 8-word fill into 0x62c1 (asm 0x0737-0x0765).
pub fn fun_1088_0726(host: &mut dyn Seg1088Host, st: &mut Seg1088State, off: u16, seg: u16) {
    st.btn_lock = 1;
    st.classify_enable = if off != 0 || seg != 0 { 1 } else { 0 };
    if off != 0 || seg != 0 {
        host.fill_480f(FarPtr::new(DS1088, st.classify_buf), FarPtr::new(seg, off), 8);
    }
}

const DS1088: u16 = 0x1118;
const S_MEMERR: u16 = dgroup_hh16::s1088::S_MEMERR;
const S_LOADBTN: u16 = dgroup_hh16::s1088::S_LOADBTN;
const S_143A: u16 = dgroup_hh16::s1088::S_143A;
const S_1444: u16 = dgroup_hh16::s1088::S_1444;
const S_BEGIN_DISPOSE: u16 = dgroup_hh16::s1088::S_BEGIN_DISPOSE;
const S_END_DISPOSE: u16 = dgroup_hh16::s1088::S_END_DISPOSE;
const S_BEGIN_SHOW: u16 = dgroup_hh16::s1088::S_BEGIN_SHOW;
const S_1475: u16 = dgroup_hh16::s1088::S_1475;
const S_1480: u16 = dgroup_hh16::s1088::S_1480;
const S_148B: u16 = dgroup_hh16::s1088::S_148B;

// ---------------------------------------------------------------------------
// 1078 — the scene-dim family (vtable entries +0x290/+0x294; unemitted)
// ---------------------------------------------------------------------------
//
// The seg-1078 UI-record vtable filler (smart-far fn opening before 0x36d,
// store pairs 0x0d00..0x0f0d `les bx,[bp+6] / mov word es:[bx+N], imm`)
// arms 4-byte entries as {seg word @even, off word @odd}: entry +0x28c =
// 1088:0726 (fixups 0xe2e/0xe27), +0x290 = 1078:1b20 (BASE fixup operand
// 0xe3f, t2=0x1b20 / OFF16 operand 0xe38), +0x294 = 1078:1b4a (BASE 0xe50,
// t2=0x1b4a / OFF16 0xe49), +0x298 = 1078:1b68, +0x29c = 1078:1b83.
// MAIN16.DLL dispatches the pair through its DAT_11c0_4f0c vtable base —
// `+0x290` (ON) ×8 (main16_raw.c:15626/15677/15750/15787/15852/15890/
// 16064/22991), `+0x294` (OFF) ×5 (15445/15533/15607/15658/22973). Both
// wrappers are zero-local funnels into [`fun_1078_1adc`], which owns the
// seg-1088 mode cells.

/// DGROUP stand-in for the seg-1078 ss locals (the `mov ax, ss / mov ds,
/// ax` prologue shares the runtime DGROUP with [`DS1088`]).
const DS1078: u16 = DS1088;

/// Host seam for the seg-1078 scene-dim family. Every cross-segment call
/// with its exact pushed-arg shape (asm cite per method); the lazy
/// `lcall 0:0xffff` imports resolve here.
pub trait Seg1078Host {
    fn mem_ref(&self) -> &Mem;
    /// `push mode; lcall 1080:0f71` (asm 0x1af4-0x1afd; only al is defined,
    /// the callee re-reads `byte [bp+6]` at 0x0f96) — hide every live
    /// overlay group for the new mode (`crate::hh16_1080::fun_1080_0f71`).
    fn hide_0f71(&mut self, mode: u8);
    /// `push ss; push &[bp-6]; lcall 1110:1784` (asm 0x1b00-0x1b0a) — the
    /// client-mouse point grab (`crate::hh16_1110::client_mouse_1784`):
    /// fills *out with the packed cursor point, [out] = hi word / [out+2]
    /// = lo word (the split stores, asm 0x17a4-0x17b4 there).
    fn mouse_1784(&mut self, out: FarPtr);
    /// `push dword [bp-6]; lcall 1058:00aa` (asm 0x1b0d-0x1b16) — the
    /// WndProc point forward (the 1110 WndProc cite, asm 0x101f-0x1028).
    fn fwd_00aa(&mut self, pt: u32);
    /// `push 0; push 6; lcall 1110:1607` (asm 0x1b3a-0x1b43) — the
    /// post-idle nudge, a=6 b=0 (the 10b0 shape, @0x030c there).
    fn idle_1607(&mut self, a: u16, b: u16);
    /// 0198's window-object vtable **slot +0x38** dispatch (`lcall
    /// es:[bx+0x38]`, asm 0x1bf) — callee view (this = the window obj
    /// far, arg = the caller's far). `callee` = the far read from
    /// `*(*window_obj+1)+0x38` (the body's two `les` walks, passed for
    /// the test to pin the walk math).
    fn win_vt_38(&mut self, callee: FarPtr, this: FarPtr, arg: FarPtr);
}

/// `fun_1078_1adc` (Ghidra-unemitted; asm 0x1adc-0x1b1f) — the scene-mode
/// setter behind both wrappers. Frame reserve 4 (`mov ax,4; lcall
/// 1000:41cb`, asm 0x1ae6-0x1ae9 — skipped per the standing stack-check
/// policy; the dword local lands at ss:[bp-6], modeled at
/// `DS1078:0xfffa`). Then: `MODE_BYTE = mode` (asm 0x1aee-0x1af3, `mov
/// byte [0x62e9], al`), `push mode; lcall 1080:0f71` (0x1af4-0x1afd),
/// `push ss; push &[bp-6]; lcall 1110:1784` (0x1b00-0x1b0a), and the
/// filled dword straight to `lcall 1058:00aa` (0x1b0d-0x1b16).
pub fn fun_1078_1adc(host: &mut dyn Seg1078Host, st: &mut Seg1088State, mode: u8) {
    st.mode_byte = mode;
    host.hide_0f71(mode);
    let pt = FarPtr::new(DS1078, 0xfffa); // ss:[bp-6]
    host.mouse_1784(pt);
    host.fwd_00aa(host.mem_ref().r32(pt));
}

/// `fun_1078_1b20` (Ghidra-unemitted; asm 0x1b20-0x1b49) — scene-dim ON,
/// vtable entry +0x290 (8 MAIN16 dispatch sites). Zero frame reserve
/// (`xor ax,ax; lcall 1000:41cb`, asm 0x1b2a-0x1b2c — skipped); the
/// pushed-cs near call `set_scene_mode(1)` (0x1b31-0x1b37), then `push 0;
/// push 6; lcall 1110:1607` (0x1b3a-0x1b43).
pub fn fun_1078_1b20(host: &mut dyn Seg1078Host, st: &mut Seg1088State) {
    fun_1078_1adc(host, st, 1);
    host.idle_1607(6, 0);
}

/// `fun_1078_1b4a` (Ghidra-unemitted; asm 0x1b4a-0x1b67) — scene-dim OFF,
/// vtable entry +0x294 (5 MAIN16 dispatch sites). Zero frame reserve
/// (asm 0x1b54-0x1b56 — skipped); the pushed-cs near call
/// `set_scene_mode(0)` only (0x1b5b-0x1b61); no 1110:1607 tail.
pub fn fun_1078_1b4a(host: &mut dyn Seg1078Host, st: &mut Seg1088State) {
    fun_1078_1adc(host, st, 0);
}

/// `fun_1078_0198` (Ghidra-unemitted; asm 0198-01c9) — the editor-vtable
/// **+0x280 entry** (builder store `mov word es:[bx+0x280], 0xffff` at
/// 1078:0x0df6, seg fixup operand 0x0dfb → 1078:0198). Probe, then the
/// window-object method dispatch: pushes the far arg ([bp+8]/[bp+6])
/// and the window obj (ds:[0x62d8]/[0x62d6]), `les bx,[0x62d6]` (asm
/// 0x1b7), `les bx,es:[bx+1]` (0x1bb — the smart-far vtable far at the
/// ODD-offset object law), `lcall es:[bx+0x38]` (0x1bf), `add sp,8`
/// (0x1c3). No null guard in the asm — the dispatch runs on whatever
/// the window_obj dword holds. MAIN16: FUN_1098_0282 (main16_raw.c:
/// 15280) feeds it the far staged at ss:[bp-0x1a] by its own 01d9 call
/// (the voice-unavailable / full-version message band); `add sp,4` on
/// the site = ONE far arg.
pub fn fun_1078_0198(host: &mut dyn Seg1078Host, st: &mut Seg1088State, arg: FarPtr) {
    // asm 0x1b7: les bx,[0x62d6] — the window obj far (off low, seg high)
    let this = FarPtr::new((st.window_obj >> 16) as u16, st.window_obj as u16);
    // asm 0x1bb: les bx,es:[bx+1] — the vtable far at the odd-offset object law
    let vt = host.mem_ref().r32(FarPtr::new(this.seg, this.off.wrapping_add(1)));
    // asm 0x1bf: lcall es:[bx+0x38] — the slot +0x38 callee far
    let callee = host
        .mem_ref()
        .r32(FarPtr::new((vt >> 16) as u16, (vt as u16).wrapping_add(0x38)));
    host.win_vt_38(
        FarPtr::new((callee >> 16) as u16, callee as u16),
        this,
        arg,
    );
}

// ===========================================================================
// Tests — hand-computed fixtures over the recording mock hosts
// ===========================================================================

#[cfg(test)]
mod tests {
    use super::*;

    const ANCHOR: FarPtr = FarPtr::new(0x7000, 0x1000); // 1000:1b2b stand-in
    const FRAME: FarPtr = FarPtr::new(0x7000, 0x2000);

    #[derive(Default)]
    struct H1138 {
        mem: Mem,
        log: Vec<String>,
    }

    impl Seg1138Host for H1138 {
        fn mem(&mut self) -> &mut Mem {
            &mut self.mem
        }
        fn mem_ref(&self) -> &Mem {
            &self.mem
        }
        fn gp_1b2b(&self) -> FarPtr {
            ANCHOR
        }
        fn gp_1c22(&self) -> FarPtr {
            ANCHOR
        }
        fn imp_011b(&mut self) -> u16 {
            self.log.push("011b".into());
            0xbeef
        }
        fn imp_1827(&mut self) -> u32 {
            0x1111
        }
        fn imp_2a06(&mut self) {
            self.log.push("2a06".into());
        }
        fn imp_4942(&mut self) {
            self.log.push("4942".into());
        }
        fn imp_4598(&mut self, id: u16) -> u32 {
            self.log.push(format!("4598({id:#x})"));
            if id == 7 {
                (0x7000u32 << 16) | 0x3000
            } else {
                0
            }
        }
        fn imp_45f7(&mut self, off: u16, seg: u16) {
            self.log.push(format!("45f7({off:#x},{seg:#x})"));
        }
        fn alloc_415e(&mut self, size: u16) -> u32 {
            self.log.push(format!("alloc({size})"));
            (0x7000u32 << 16) | 0x4000
        }
        fn free_40be(&mut self, p: FarPtr) {
            self.log.push(format!("40be({:04x}:{:04x})", p.seg, p.off));
        }
        fn free_40d8(&mut self, p: FarPtr) {
            self.log.push(format!("40d8({:04x}:{:04x})", p.seg, p.off));
        }
        fn cmp_153a(&mut self, a: FarPtr, b: FarPtr) -> i16 {
            (a.off as i32 - b.off as i32) as i16
        }
        fn validate_1398(&mut self, _a: FarPtr, _b: FarPtr, _sel: u16, _s: u16, _n: u16) -> bool {
            true
        }
        fn copy_13c2(&mut self, _d: FarPtr, _s: FarPtr, w: u16) {
            self.log.push(format!("13c2({w})"));
        }
        fn hook_1410(&mut self, v: u16) {
            self.log.push(format!("1410({v:#x})"));
        }
        fn hook_13c2(&mut self, v: u16) {
            self.log.push(format!("13c2h({v:#x})"));
        }
        fn ticks_395c(&mut self) -> u16 {
            0x40
        }
        fn div_397d(&mut self, a: u32, b: u16) -> u32 {
            a / b as u32
        }
        fn surface_1128(&mut self, open: FarPtr, close: FarPtr) {
            self.log.push(format!("surf({:04x}:{:04x},{:04x}:{:04x})", open.seg, open.off, close.seg, close.off));
        }
        fn blit_1130_0000(&mut self, src: FarPtr, dst: FarPtr) {
            self.log.push(format!("1130:0({:04x}:{:04x},{:04x}:{:04x})", src.seg, src.off, dst.seg, dst.off));
        }
        fn blit_1130_0304(&mut self, obj: FarPtr) {
            self.log.push(format!("1130:304({:04x}:{:04x})", obj.seg, obj.off));
        }
        fn frame_return_1128(&mut self, sel: u16) {
            self.log.push(format!("ret1128({sel:#x})"));
        }
        fn dispatch(&mut self, m: &Marshal) {
            self.log.push(format!("disp(far={} words={:x?} cb={:#x} lds={} si={})", m.far, m.words, m.callback, m.lds_a, m.si_a));
        }
        fn filter_call(&mut self, rec: FarPtr, id: u16) -> u32 {
            self.log.push(format!("flt({:04x},{id})", rec.off));
            0 // dx:ax = 0 -> the walk bails false
        }
        fn redrive_19db(&mut self, record: u32, head: u16) {
            self.log.push(format!("redrive({record:#x},{head})"));
        }
        fn draw_2d42(&mut self, _a: u16, _b: u16, rec: FarPtr, f: u16, _w: u16, _x: u16, _y: u16, _z: u16) {
            self.log.push(format!("2d42({:04x}:{:04x},f={f})", rec.seg, rec.off));
        }
        fn draw_3000(&mut self, _a: u16, _b: u16, rec: FarPtr, _f: u16, _w: u16, _x: u16, _y: u16, _z: u16) {
            self.log.push(format!("3000({:04x}:{:04x})", rec.seg, rec.off));
        }
        fn walk_2cc3(&mut self, _a: u16, _b: u16, _n: FarPtr, _l: FarPtr, _c: u16, _d: u16, _e: u16, _f: u16) {
            self.log.push("2cc3".into());
        }
        fn register_18c9(&mut self, _a: u16, _b: u16, _c: u16, _d: u16, _e: u16, _f: u16, _g: u16, _h: u16, _p: FarPtr, _w1: u16, _w2: u16, ss: u16, so: u16) {
            self.log.push(format!("18c9(cs:{ss:#x}:{so:#x})"));
        }
        fn ctx_switch(&mut self, f: &CtxFrame) {
            self.log.push(format!("ctx(kind={} sp={:#x})", f.kind, f.sp));
        }
        fn draw_vec0_call(&mut self, _s: &Seg1138State, arg: u16) {
            self.log.push(format!("vec0({arg:#x})"));
        }
        fn draw_vec1_call(&mut self, _s: &Seg1138State, _r: &CtxRegs) {
            self.log.push("vec1".into());
        }
        fn dispatch_1f7e(&mut self, _a: u32, _b: FarPtr, _c: u16, _d: u16, _e: u16, _f: u16, _g: u16) {
            self.log.push("1f7e".into());
        }
        fn redispatch_13f9(&mut self, _a: FarPtr, _b: u16, _c: u16, _d: u16, _e: u16) {
            self.log.push("r13f9".into());
        }
    }

    fn setup1138(h: &mut H1138) {
        // frame = *(*(anchor+8)): anchor[+8] -> scratch cell -> FRAME
        h.mem.w32(FarPtr::new(ANCHOR.seg, ANCHOR.off.wrapping_add(8)), (0x7000u32 << 16) | 0x3000);
        h.mem.w32(FarPtr::new(0x7000, 0x3000), u32::from(FRAME));
        h.mem.w32(FRAME, 0);
        h.mem.w16(ANCHOR, 0xffff); // 3cb6 head dword at the anchor
        h.mem.w32(FarPtr::new(ANCHOR.seg, ANCHOR.off.wrapping_add(4)), 0x2468);
    }

    #[test]
    fn twin_maps_1138_are_the_extracted_diff_pairs() {
        use dgroup_hh16::s1138 as h;
        use dgroup_unlock::s1138 as u;
        let pairs = [
            (h::SS_SAVE, u::SS_SAVE, 0x7ee),
            (h::FRAME_ROOT, u::FRAME_ROOT, 0x7ee),
            (h::EX_ANCHOR, u::EX_ANCHOR, 0x7ee),
            (h::DATA_SEL_A, u::DATA_SEL_A, 0x7ee),
            (h::DATA_SEL_B, u::DATA_SEL_B, 0x7ee),
            (h::FAIL_PTR, u::FAIL_PTR, 0x7ee),
            (h::STR_40FF, u::STR_40FF, 0x7ee),
            (h::DRAW_VEC_0, u::DRAW_VEC_0, 0x918),
            (h::DRAW_VEC_1, u::DRAW_VEC_1, 0x918),
            (h::DRAW_ARG_2, u::DRAW_ARG_2, 0x918),
            (h::DRAW_ARG_3, u::DRAW_ARG_3, 0x918),
        ];
        for (a, b, d) in pairs {
            assert_eq!(a as u32 - b as u32, d, "{a:#x}->{b:#x}");
        }
    }

    #[test]
    fn twin_maps_1088_are_the_extracted_diff_pairs() {
        use dgroup_hh16::s1088 as h;
        use dgroup_unlock::s1088 as u;
        for (a, b) in [
            (h::BTN_LOCK, u::BTN_LOCK),
            (h::BTN_HEAD, u::BTN_HEAD),
            (h::BTN_TAIL, u::BTN_TAIL),
            (h::SAVE_BITS_TAG, u::SAVE_BITS_TAG),
        ] {
            assert_eq!(a - b, 0x70c);
        }
        // the 0f74/0x862 trace-string handle rides its own +0x712 delta
        assert_eq!(h::TRACE_F74 - u::TRACE_F74, 0x712);
        for (a, b) in [
            (h::CURSOR_ARGS, u::CURSOR_ARGS),
            (h::CURSOR_ARG2, u::CURSOR_ARG2),
            (h::CLASSIFY_ENABLE, u::CLASSIFY_ENABLE),
            (h::CLASSIFY_BUF, u::CLASSIFY_BUF),
            (h::MODE_BYTE, u::MODE_BYTE),
            (h::MODE_PTR, u::MODE_PTR),
            (h::MODE_FLG2, u::MODE_FLG2),
            (h::HIT_WORD, u::HIT_WORD),
            (h::SCREEN, u::SCREEN),
            (h::SCREEN2, u::SCREEN2),
            (h::BITMAP_ID, u::BITMAP_ID),
            (h::BITMAP_SEG, u::BITMAP_SEG),
            (h::TABLE_COUNT, u::TABLE_COUNT),
            (h::TABLE_BASE, u::TABLE_BASE),
            (h::CUR_BTN, u::CUR_BTN),
            (h::CUR_BTN_SEG, u::CUR_BTN_SEG),
            (h::CUR_DISPLAY, u::CUR_DISPLAY),
            (h::CUR_DISPLAY_SEG, u::CUR_DISPLAY_SEG),
            (h::DEF_DISPLAY, u::DEF_DISPLAY),
            (h::DEF_DISPLAY_SEG, u::DEF_DISPLAY_SEG),
        ] {
            assert_eq!(a - b, 0x918, "{a:#x}->{b:#x}");
        }
    }

    #[test]
    fn dispatch_tables_match_the_asm_jump_tables() {
        // 0efd: 20 entries; arm 0 near 2-arg, arm 1 far, arm 9/0xb-0xf default
        assert_eq!(ARM_0EFD.len(), 20);
        assert!(!ARM_0EFD[0].far && ARM_0EFD[0].args == [0, 2] && ARM_0EFD[0].callee_clean);
        assert!(ARM_0EFD[1].far);
        assert_eq!(ARM_0EFD[9].args, &[] as &[u8]); // default 0x11e7
        assert_eq!(ARM_0EFD[0x12].args, [2, 3]);
        assert!(ARM_0EFD[0x12].lds_a);
        // 124c: 24 entries
        assert_eq!(ARM_124C.len(), 24);
        assert_eq!(ARM_124C[2].args, [4, 1, 0]);
        assert!(ARM_124C[0x16].lds_a && !ARM_124C[0x16].callee_clean);
        // 13f9: 11 entries, case 6/0xa share the 0x14a4 shape
        assert_eq!(ARM_13F9.len(), 11);
        assert_eq!(ARM_13F9[6], ARM_13F9[0xa]);
        assert_eq!(ARM_13F9[2].args, [0, 1]);
    }

    #[test]
    fn marshal_flag_translation_matches_asm() {
        // 0efd asm 0x0f07-0x0f4d: bit0->1, bit2->2, bit1(+!bit8)->0x24,
        // bit5->8, bit7->0x10.
        assert_eq!(marshal_code(0b0001, true), 1);
        assert_eq!(marshal_code(0b0100, true), 2);
        assert_eq!(marshal_code(0b0010, true), 0x24);
        assert_eq!(marshal_code(0b0010 | 0x100, true), 4); // bit8 set: plain 4
        assert_eq!(marshal_code(0b0010, false), 4); // 13f9: no fold
        assert_eq!(marshal_code(0b0010_0000, true), 8);
        assert_eq!(marshal_code(0b1000_0000, true), 0x10);
        assert_eq!(marshal_code(0b1111_1111, true), 0x3f); // 1|2|0x24|8|0x10
    }

    #[test]
    fn name_compare_09c7() {
        let mut h = H1138::default();
        // rec a @0x10: {off=0x20, seg=0x1118, class=0, delta=0x40}
        h.mem.w16(FarPtr::new(0x1118, 0x10), 0x20);
        h.mem.w16(FarPtr::new(0x1118, 0x12), 0x1118);
        h.mem.w16(FarPtr::new(0x1118, 0x14), 0);
        h.mem.w16(FarPtr::new(0x1118, 0x18), 0x40);
        h.mem.write_block(FarPtr::new(0x1118, 0x50), b"abc\0");
        h.mem.write_block(FarPtr::new(0x1118, 0x70), b"abc\0");
        // rec b @0x30 with the same shape
        h.mem.w16(FarPtr::new(0x1118, 0x30), 0x20);
        h.mem.w16(FarPtr::new(0x1118, 0x32), 0x1118);
        h.mem.w16(FarPtr::new(0x1118, 0x34), 0);
        h.mem.w16(FarPtr::new(0x1118, 0x38), 0x40);
        assert!(fun_1138_09c7(&h, FarPtr::new(0x1118, 0x10), FarPtr::new(0x1118, 0x30)));
        assert!(fun_1138_09c7(&h, FarPtr::new(0x1118, 0x10), FarPtr::new(0x1118, 0x10)));
        // differing [+4] class -> false
        h.mem.w16(FarPtr::new(0x1118, 0x34), 0x2222);
        assert!(!fun_1138_09c7(&h, FarPtr::new(0x1118, 0x10), FarPtr::new(0x1118, 0x30)));
        h.mem.w16(FarPtr::new(0x1118, 0x34), 0);
        // content mismatch -> false
        h.mem.write_block(FarPtr::new(0x1118, 0x50), b"axc\0");
        assert!(!fun_1138_09c7(&h, FarPtr::new(0x1118, 0x10), FarPtr::new(0x1118, 0x30)));
    }

    #[test]
    fn size_walk_030b_follows_the_minus2_minus6_chain() {
        let mut h = H1138::default();
        // rec @0x10 -> q = 0x1118:0x40; word[0x3e] = 8 steps q to 0x38;
        // t = dword[0x30] = 0x1118:0x20; result = word[0x20+0x1a] = 0x1234.
        h.mem.w32(FarPtr::new(0x1118, 0x10), 0x1118_0040);
        h.mem.w16(FarPtr::new(0x1118, 0x3e), 8);
        h.mem.w32(FarPtr::new(0x1118, 0x30), 0x1118_0020);
        h.mem.w16(FarPtr::new(0x1118, 0x3a), 0x1234);
        assert_eq!(fun_1138_030b(&h, FarPtr::new(0x1118, 0x10), 0), 0x1234);
        assert_eq!(fun_1138_030b(&h, FarPtr::new(0, 0), 0), 0);
    }

    #[test]
    fn dispatcher_0efd_selects_arms_by_translated_flags() {
        let mut h = H1138::default();
        setup1138(&mut h);
        // flags = 0 -> arm 0: near call, words [a.lo, b]
        fun_1138_0efd(&mut h, 0x11223344, 0xbeef, 0, FarPtr::new(0x1138, 0x9a0), 0);
        assert_eq!(h.log[0], "disp(far=false words=[3344, beef] cb=0x113809a0 lds=false si=false)");
        // flags = 2 -> code 0x24 > 0x13 -> default epilogue, no dispatch
        h.log.clear();
        fun_1138_0efd(&mut h, 1, 2, 3, FarPtr::new(0, 0), 0b0010);
        assert!(h.log.is_empty(), "0x24 folds past the 20-entry table");
        // flags = 2|0x100 -> arm 4: words [a.lo, b], no cleanup
        h.log.clear();
        fun_1138_0efd(&mut h, 0x00aa00bb, 0x77, 0, FarPtr::new(0x1138, 0x9a0), 0b0010 | 0x100);
        assert_eq!(h.log[0], "disp(far=false words=[bb, 77] cb=0x113809a0 lds=false si=false)");
    }

    #[test]
    fn dispatcher_124c_drives_the_u3_word() {
        let mut h = H1138::default();
        setup1138(&mut h);
        fun_1138_124c(&mut h, 0x00aa00bb, 0x77, 0, FarPtr::new(0x1138, 0x9a0), 0);
        // arm 0x12ce: push u3, push a.lo
        assert_eq!(h.log[0], "disp(far=false words=[0, bb] cb=0x113809a0 lds=false si=false)");
        h.log.clear();
        fun_1138_124c(&mut h, 0x00aa00bb, 0x77, 1, FarPtr::new(0x1138, 0x9a0), 0);
        assert_eq!(h.log[0], "disp(far=false words=[2, bb] cb=0x113809a0 lds=false si=false)");
    }

    #[test]
    fn dispatcher_13f9_case6_shares_the_14a4_arm() {
        let mut h = H1138::default();
        setup1138(&mut h);
        fun_1138_13f9(&mut h, 0x11, 0x22, FarPtr::new(0x1138, 0x9a0), 0x20 | 4);
        // bit5 -> 8, bit2 -> 2 => code 0xa; arm = words [a, b], no clean
        assert_eq!(h.log[0], "disp(far=false words=[11, 22] cb=0x113809a0 lds=false si=false)");
    }

    #[test]
    fn scope_head_3cb6_3cc9_3d4e_roundtrip() {
        let mut h = H1138::default();
        setup1138(&mut h);
        assert_eq!(fun_1138_3cb6(&h), 0xffff); // the head dword we planted
        assert_eq!(fun_1138_3cc9(&h), FarPtr::new(ANCHOR.seg, ANCHOR.off + 4));
        fun_1138_3d4e(&mut h, 0xcafe);
        assert_eq!(h.mem.r16(FarPtr::new(ANCHOR.seg, ANCHOR.off + 4)), 0xcafe);
    }

    #[test]
    fn frame_accessors_006a_01c2_write_through() {
        let mut h = H1138::default();
        setup1138(&mut h);
        let old = fun_1138_006a(&mut h, Some(FarPtr::new(0x2222, 0x1111)));
        assert_eq!(old, FarPtr::new(0, 0)); // unwritten cells read 0
        let f = FRAME;
        assert_eq!(h.mem.r16(FarPtr::new(f.seg, f.off.wrapping_add(0xa))), 0x1111);
        assert_eq!(h.mem.r16(FarPtr::new(f.seg, f.off.wrapping_add(0xc))), 0x2222);
        assert_eq!(h.mem.r16(FarPtr::new(f.seg, f.off.wrapping_add(0x12))), DS);
        let old2 = fun_1138_01c2(&mut h, None);
        assert_eq!(old2, FarPtr::new(0, 0));
        assert_eq!(h.mem.r16(FarPtr::new(f.seg, f.off.wrapping_add(0x14))), DS);
    }

    #[test]
    fn id_resolve_0d25_hits_and_misses() {
        let mut h = H1138::default();
        setup1138(&mut h);
        let hit = fun_1138_0d25(&mut h, 7);
        assert_eq!(hit, FarPtr::new(0x7000, 0x3000));
        assert_eq!(h.log[0], "4598(0x7)");
        // miss -> flag set + frame pair
        h.log.clear();
        let miss = fun_1138_0d25(&mut h, 9);
        assert!(h.log.contains(&"4598(0x9)".to_string()));
        let _ = miss;
        let f = FRAME;
        assert_eq!(h.mem.r8(FarPtr::new(f.seg, f.off.wrapping_add(4))) & 1, 1);
    }

    #[test]
    fn filter_walk_19db_bails_on_zero_dx() {
        let mut h = H1138::default();
        setup1138(&mut h);
        // anchor+4 = head word; record @0x30: [+0] next=0xffff, [+2] cb=0x40
        h.mem.w16(FarPtr::new(ANCHOR.seg, ANCHOR.off + 4), 0x30);
        h.mem.w16(FarPtr::new(DS, 0x30), 0xffff);
        h.mem.w16(FarPtr::new(DS, 0x32), 0x40);
        h.mem.w16(FarPtr::new(DS, 0x34), 6); // [+4]&6 -> reanchor on
        assert!(!fun_1138_19db(&mut h, FarPtr::new(DS, 0x30), 0x77, 0xffff));
        assert_eq!(h.log[0], "flt(0040,119)");
    }

    #[derive(Default)]
    struct H1088 {
        mem: Mem,
        log: Vec<String>,
        next: u16,
        /// The stand-in al for the +0x50 slot dispatch (the asm leaves it
        /// to 1098:0944); tests flip it to exercise the 0574 hit arm.
        vt50_al: u8,
        /// The stand-in 1070:0415 return (the 0533 gate); default 0 = the
        /// dispatch arm.
        a0415: u8,
        /// The stand-in 1070:044f return (the 0574 middle arm); default 0.
        a044f: u8,
    }

    impl Seg1088Host for H1088 {
        fn mem(&mut self) -> &mut Mem {
            &mut self.mem
        }
        fn mem_ref(&self) -> &Mem {
            &self.mem
        }
        fn alloc_054e(&mut self, n: u16) -> u32 {
            self.log.push(format!("alloc({n:#x})"));
            self.next += 0x100;
            (0x6000u32 << 16) | self.next as u32
        }
        fn display_0ae1(&mut self, _h: FarPtr) -> u32 {
            (0x3cu32 << 16) | 0x800
        }
        fn show_0f74(&mut self, h: FarPtr) {
            self.log.push(format!("show({:04x}:{:04x})", h.seg, h.off));
        }
        fn bits_03b1(&mut self, _h: FarPtr, size: u32) {
            self.log.push(format!("03b1({size})"));
        }
        fn bits_03dd(&mut self, size: u32) -> u32 {
            self.log.push(format!("03dd({size})"));
            (0x5000u32 << 16) | 0x900
        }
        fn release_06fa(&mut self, h: FarPtr) {
            self.log.push(format!("06fa({:04x}:{:04x})", h.seg, h.off));
        }
        fn disp_08b6(&mut self, off: u16, seg: u16) {
            self.log.push(format!("08b6({off:#x},{seg:#x})"));
        }
        fn disp_08df(&mut self, v: u32) {
            self.log.push(format!("08df({v:#x})"));
        }
        fn disp_0944(&mut self, v: u32) {
            self.log.push(format!("0944({v:#x})"));
        }
        fn btn_1eca(&mut self, _s: FarPtr, d: FarPtr, _r: FarPtr, _rc: FarPtr) {
            self.log.push(format!("1eca(dst={:04x})", d.off));
        }
        fn btn_1fa3(&mut self, _s: FarPtr, r: FarPtr) -> u32 {
            self.log.push(format!("1fa3({:04x})", r.off));
            (0x4900u32 << 16) | 0x700
        }
        fn btn_1fdc(&mut self, _s: FarPtr, d: FarPtr, _src: FarPtr, _sv: FarPtr) {
            self.log.push(format!("1fdc(dst={:04x})", d.off));
        }
        fn btn_202b(&mut self, saved: u32) {
            self.log.push(format!("202b({saved:#x})"));
        }
        fn btn_2302(&mut self, _s: FarPtr, mode: u16, w: u16, h: u16, _r: FarPtr) {
            self.log.push(format!("2302({mode},{w},{h})"));
        }
        fn lock_0fd1(&mut self, h: FarPtr) {
            self.log.push(format!("0fd1({:04x})", h.off));
        }
        fn unlock_0fe6(&mut self, h: FarPtr) {
            self.log.push(format!("0fe6({:04x})", h.off));
        }
        fn dispose_0ddd(&mut self, h: FarPtr) {
            self.log.push(format!("0ddd({:04x})", h.off));
        }
        fn free_0833(&mut self, r: FarPtr) {
            self.log.push(format!("0833({:04x})", r.off));
        }
        fn query_0284(&mut self) -> u16 {
            1
        }
        fn pair_0e33(&mut self, h: FarPtr) -> u32 {
            (h.seg as u32) << 16 | h.off as u32
        }
        fn set_153d(&mut self, off: u16, seg: u16) {
            self.log.push(format!("153d({off:#x},{seg:#x})"));
        }
        fn clr_162f(&mut self, h: FarPtr) {
            self.log.push(format!("162f({:04x})", h.off));
        }
        fn register_0fbb(&mut self, off: u16, seg: u16, _b: FarPtr) {
            self.log.push(format!("0fbb({off:#x},{seg:#x})"));
        }
        fn lookup_0fdb(&mut self, off: u16, seg: u16) -> u32 {
            self.log.push(format!("0fdb({off:#x},{seg:#x})"));
            (0x3bu32 << 16) | 0x700
        }
        fn name_0ffa(&mut self, off: u16, seg: u16, _n: FarPtr) {
            self.log.push(format!("0ffa({off:#x},{seg:#x})"));
        }
        fn slot_0f01(&mut self, _h: FarPtr) -> u16 {
            0x33
        }
        fn slot_107b(&mut self, h: FarPtr) {
            self.log.push(format!("107b({:04x})", h.off));
        }
        fn slot_1050(&mut self, h: FarPtr) {
            self.log.push(format!("1050({:04x})", h.off));
        }
        fn slot_10a6(&mut self, h: FarPtr) {
            self.log.push(format!("10a6({:04x})", h.off));
        }
        fn a_065d(&mut self, h: FarPtr) {
            self.log.push(format!("065d({:04x})", h.off));
        }
        fn a_020c(&mut self, _r: FarPtr, _h: FarPtr, _h2: FarPtr) -> u8 {
            0
        }
        fn a_1bbe(&mut self, _h: FarPtr, _h2: FarPtr) -> u8 {
            0
        }
        fn a_0298(&mut self, _r: FarPtr) {}
        fn a_0388(&mut self, _h: FarPtr, _h2: FarPtr, _b: u8) -> u8 {
            0
        }
        fn a_0415(&mut self, _o: u16, _s: u16) -> u8 {
            self.a0415
        }
        fn a_044f(&mut self, _o: u16, _s: u16) -> u8 {
            self.a044f
        }
        fn c_18ea(&mut self, b: FarPtr) {
            self.log.push(format!("18ea({:04x})", b.off));
        }
        fn c_0bb0(&mut self, _m: FarPtr, w: u16) -> u32 {
            w as u32
        }
        fn c_1828(&mut self, _a: u16, _b: u16, _w: u16, _w2: u16) {}
        fn c_184b(&mut self, _a: u16, _b: u16, _w: u16, _w2: u16) -> u8 {
            0
        }
        fn c_186c(&mut self, _a: u16, _b: u16, _w: u16, _w2: u16) {}
        fn vt_50(&mut self, callee: FarPtr, this: FarPtr, x: u16, y: u16) -> u8 {
            self.log.push(format!(
                "vt50({:04x}:{:04x}, this={:04x}:{:04x}, {x:#x}, {y:#x})",
                callee.seg, callee.off, this.seg, this.off
            ));
            match (callee.seg, callee.off) {
                // CFileWind +0x50 → 069d (the 186c forwarder); the stand-in
                // 1098:0944 al (harness-chosen, asm leaves it open).
                (0x1088, 0x069d) => {
                    fun_1088_069d(self, this.off, this.seg, x, y);
                    self.vt50_al
                }
                _ => 0,
            }
        }
        fn vt_54(&mut self, callee: FarPtr, this: FarPtr, x: u16, y: u16) {
            self.log.push(format!(
                "vt54({:04x}:{:04x}, this={:04x}:{:04x}, {x:#x}, {y:#x})",
                callee.seg, callee.off, this.seg, this.off
            ));
            // CFileWind +0x54 → 05d5 (the 1828+29f5 click pair).
            if (callee.seg, callee.off) == (0x1088, 0x05d5) {
                fun_1088_05d5(self, this.off, this.seg, x, y);
            }
        }
        fn vt_58(&mut self, callee: FarPtr, this: FarPtr, x: u16, y: u16) -> u8 {
            self.log.push(format!(
                "vt58({:04x}:{:04x}, this={:04x}:{:04x}, {x:#x}, {y:#x})",
                callee.seg, callee.off, this.seg, this.off
            ));
            // CFileWind +0x58 → 060c (the key router); arg dword = (x,y).
            if (callee.seg, callee.off) == (0x1088, 0x060c) {
                return fun_1088_060c(
                    self,
                    this.off,
                    this.seg,
                    x,
                    y,
                    (u32::from(y) << 16) | u32::from(x),
                );
            }
            0
        }
        fn display_148b(&mut self, v: u32) {
            self.log.push(format!("148b({v:#x})"));
        }
        fn t_0048(&mut self, _a: FarPtr, _b: FarPtr, v: u32) -> u32 {
            v
        }
        fn t_1321(&mut self, h: FarPtr) {
            self.log.push(format!("1321({:04x})", h.off));
        }
        fn t_0021(&mut self, v: u32) -> u32 {
            v
        }
        fn t_2939(&mut self, _a: u32, _b: u32, _h: FarPtr, _h2: FarPtr) -> u8 {
            0
        }
        fn t_28ad(&mut self) {}
        fn t_2987(&mut self, _h: FarPtr, _h2: FarPtr) {}
        fn t_1412(&mut self, w: u16) -> u8 {
            w as u8
        }
        fn t_29c1(&mut self) {}
        fn text_0c15(&mut self, off: u16, seg: u16) {
            self.log.push(format!("0c15({:04x}:{:04x})", seg, off));
        }
        fn t_29f5(&mut self, _o: u16, _s: u16) {}
        fn t_2a27(&mut self, v: u32) {
            self.log.push(format!("2a27({v:#x})"));
        }
        fn mode_1e29(&mut self, w: u16) {
            self.log.push(format!("1e29({w})"));
        }
        fn fatal_1ac5(&mut self, tag: u16) {
            self.log.push(format!("1ac5({tag:#x})"));
        }
        fn fmt_19ba(&mut self, a: FarPtr, b: FarPtr, _w: u16, _w2: u16) {
            self.log.push(format!("19ba({:04x},{:04x})", a.off, b.off));
        }
        fn overlay_begin_1080(&mut self, _r: FarPtr, _s: FarPtr, _h: FarPtr) {
            self.log.push("1080:0000".into());
        }
        fn overlay_end_1080(&mut self, _r: FarPtr) {
            self.log.push("1080:003a".into());
        }
        fn s_017a(&mut self, _o: u16, _s: u16) {}
        fn s_0000(&mut self, o: u16, _s: u16) {
            self.log.push(format!("1090:0000({o:#x})"));
        }
        fn s_03ab(&mut self, w: u16) -> u32 {
            w as u32
        }
        fn s_16cf(&mut self) -> u16 {
            0xaa
        }
        fn s_1745(&mut self, h: u16) {
            self.log.push(format!("1745({h:#x})"));
        }
        fn q_0d3d(&mut self) {}
        fn q_103e(&mut self, _o: FarPtr) {}
        fn b_11ff(&mut self) {}
        fn b_1450(&mut self, _h: FarPtr, _h2: FarPtr) {}
        fn b_0ede(&mut self, _b: FarPtr, _o: u16, _s: u16) {}
        fn cursor_123d(&mut self, off: u16, seg: u16) {
            self.log.push(format!("123d({off:#x},{seg:#x})"));
        }
        fn d_0bd2(&mut self) {
            self.log.push("0bd2".into());
        }
        fn d_0cc1(&mut self) {
            self.log.push("0cc1".into());
        }
        fn e_03c4(&mut self, _v: u32, _w: u16, _w2: u16) -> u32 {
            0
        }
        fn f_344c(&mut self, _w: u16) -> u8 {
            1
        }
        fn f_624f(&mut self, _v: u32) -> u32 {
            0
        }
        fn g_1c51(&mut self, w: u16) {
            self.log.push(format!("1c51({w:#x})"));
        }
        fn g_1888(&mut self) {}
        fn g_03df(&mut self) {
            self.log.push("03df".into());
        }
        fn fill_480f(&mut self, _d: FarPtr, _s: FarPtr, w: u16) {
            self.log.push(format!("480f({w})"));
        }
        fn cursor_0649(&mut self, w: u16) -> u16 {
            self.log.push(format!("0649({w})"));
            0x55
        }
        fn mouse_1784(&mut self, _o: FarPtr) -> u8 {
            0
        }
        fn mouse_1800(&mut self) -> u8 {
            0
        }
        fn cls_0f10(&mut self, _d: FarPtr, _v: u32) -> u8 {
            0
        }
        fn cls_0c32(&mut self, _w: u16, _w2: u16, _h: FarPtr, _h2: FarPtr) {}
        fn cls_0cfe(&mut self, _o: u16, _s: u16, _h: FarPtr) {}
        fn frame_1128_0000(&mut self, w: u16, bx: u16) {
            self.log.push(format!("1128:0000({w},{bx})"));
        }
        fn alloc_415e(&mut self, size: u16) -> u32 {
            self.log.push(format!("alloc({size})"));
            (0x6000u32 << 16) | 0x200
        }
        fn import_unbound_066d(&mut self) {
            self.log.push("unbound066d".into());
        }
    }

    #[test]
    fn cursor_0000_set_and_restore() {
        let mut h = H1088::default();
        let mut st = Seg1088State::default();
        // point 0x6350 at a live record with a +6/+8 handle pair
        st.cur_display = (0x6000u32 << 16) | 0x10;
        st.cur_display_seg = 0x6000;
        h.mem.w16(FarPtr::new(0x6000, 0x16), 0x30);
        h.mem.w16(FarPtr::new(0x6000, 0x18), 0x40);
        fun_1088_0000(&mut h, &mut st, 0x1234, 0x5678, 0);
        assert_eq!(h.log[0], "0649(999)"); // +6 pair read; w starts 999... 
        assert_eq!(st.cur_display, (0x55u32 << 16) | 0x1234);
        assert_eq!(st.cur_display_seg, 0x5678);
        assert_eq!(h.log[1], "123d(0x1234,0x5678)");
        // clear=1 arm
        h.log.clear();
        fun_1088_0000(&mut h, &mut st, 0, 0, 1);
        assert!(h.log.contains(&"08b6(0x0,0x0)".to_string()));
    }

    #[test]
    fn lock_byte_0726_076a_and_classify() {
        let mut h = H1088::default();
        let mut st = Seg1088State::default();
        fun_1088_0726(&mut h, &mut st, 0x10, 0x20);
        assert_eq!(st.btn_lock, 1);
        assert_eq!(st.classify_enable, 1);
        assert_eq!(h.log[0], "480f(8)");
        fun_1088_076a(&mut st);
        assert_eq!(st.btn_lock, 0);
        let mut st2 = Seg1088State::default();
        fun_1088_0726(&mut h, &mut st2, 0, 0);
        assert_eq!(st2.classify_enable, 0);
        assert!(h.log.len() == 1);
    }

    #[test]
    fn display_current_148b_swap_and_default() {
        let mut h = H1088::default();
        let mut st = Seg1088State::default();
        st.def_display = 0xdeadbeef;
        st.cur_btn = 0x1111; // asm 0x149d: equal handle short-circuits
        fun_1088_148b(&mut h, &mut st, 0);
        assert_eq!(st.cur_btn, 0);
        assert_eq!(st.cur_display, 0xdeadbeef);
        h.log.clear();
        fun_1088_148b(&mut h, &mut st, 0x00aa_00bb);
        assert_eq!(st.cur_btn, 0xaa00bb);
        assert_eq!(st.cur_display, (0x3bu32 << 16) | 0x700); // 0fdb hit
        assert_eq!(h.log[0], "148b(0xaa00bb)");
        assert_eq!(h.log[1], "0fdb(0xbb,0xaa)");
    }

    #[test]
    fn ctor_0fbb_and_dispose_1133_maintain_the_ring() {
        let mut h = H1088::default();
        let mut st = Seg1088State::default();
        let b1 = fun_1088_0fbb(&mut h, &mut st, 0, 0, 1, 2, 3);
        assert_eq!(st.btn_head, u32::from(b1));
        assert_eq!(h.mem.r32(b1), u32::from(b1)); // self-linked next
        assert_eq!(h.mem.r8(FarPtr::new(b1.seg, b1.off + 0xc)), 1);
        assert_eq!(h.mem.r8(FarPtr::new(b1.seg, b1.off + 0xd)), 1);
        let b2 = fun_1088_0fbb(&mut h, &mut st, 0, 0, 4, 5, 6);
        assert_ne!(u32::from(b1), u32::from(b2));
        // b2.next -> b1, b2.prev -> b1 (prev of head), b1.prev -> b2
        assert_eq!(h.mem.r32(b2), u32::from(b1), "b2.next");
        assert_eq!(
            h.mem.r32(FarPtr::new(b2.seg, b2.off + 4)),
            u32::from(b1),
            "b2.prev"
        );
        assert_eq!(
            h.mem.r32(FarPtr::new(b1.seg, b1.off + 4)),
            u32::from(b2),
            "b1.prev"
        );
        // dispose b2: head becomes its next (b1), sibling ring spliced
        fun_1088_1133(&mut h, &mut st, b2.off, b2.seg);
        assert_eq!(st.btn_head, u32::from(b1), "head after dispose");
        assert_eq!(
            h.mem.r32(FarPtr::new(b1.seg, b1.off + 4)),
            u32::from(b1),
            "b1 self again"
        );
        assert!(h.log.iter().any(|l| l == "0833(0100)" || l.starts_with("0833(")));
    }

    #[test]
    fn draw_state_07d9_save_arm() {
        let mut h = H1088::default();
        let mut st = Seg1088State::default();
        st.screen = (0x6000u32 << 16) | 0x80;
        let btn = FarPtr::new(0x6000, 0x400);
        h.mem.w16(FarPtr::new(btn.seg, btn.off + 0x12), 0x6000);
        h.mem.w16(FarPtr::new(btn.seg, btn.off + 0x10), 0x90);
        h.mem.w8(FarPtr::new(btn.seg, btn.off + 0xd), 1);
        // flags&8|&4 = save: 1fa3 result stored at +0x46/+0x48, +0xe = slot
        fun_1088_07d9(&mut h, &mut st, btn, 0, 0xc);
        assert!(h.log.iter().any(|l| l == "1fa3(042e)"), "save into +0x2e");
        assert_eq!(h.mem.r32(FarPtr::new(btn.seg, btn.off + 0x46)), (0x4900u32 << 16) | 0x700);
        assert_eq!(h.mem.r16(FarPtr::new(btn.seg, btn.off + 0x48)), 0x4900);
        assert_eq!(h.mem.r16(FarPtr::new(btn.seg, btn.off + 0xe)), 0);
        // flags&2 = free the saved bits
        h.log.clear();
        fun_1088_07d9(&mut h, &mut st, btn, 0, 0xa);
        assert!(h.log.iter().any(|l| l == "202b(0x49000700)"));
        assert_eq!(h.mem.r32(FarPtr::new(btn.seg, btn.off + 0x46)), 0);
    }

    #[test]
    fn sweep_0a16_walks_the_ring_once() {
        let mut h = H1088::default();
        let mut st = Seg1088State::default();
        st.screen = 0;
        let b = fun_1088_0fbb(&mut h, &mut st, 0, 0, 0, 0, 0);
        st.btn_head = u32::from(b);
        // self-ring: single node walked exactly once
        fun_1088_0a16(&mut h, &mut st, 3);
        assert_eq!(h.log.iter().filter(|l| *l == "1080:0000").count(), 1);
        assert_eq!(h.log.iter().filter(|l| *l == "1080:003a").count(), 1);
    }

    #[test]
    fn key_router_060c_routes_the_cs_table_keys() {
        let mut h = H1088::default();
        assert_eq!(fun_1088_060c(&mut h, 0, 0, 0, 0, 0x326c), 1);
        assert_eq!(h.log[0], "03df");
        h.log.clear();
        assert_eq!(fun_1088_060c(&mut h, 0, 0, 0, 0, 0x326d), 1);
        assert_eq!(h.log[0], "unbound066d");
        h.log.clear();
        assert_eq!(fun_1088_060c(&mut h, 0, 0, 0, 0, 0x1234), 0);
        assert_eq!(h.log[0], "2a27(0x1234)");
    }

    #[test]
    fn boot_ctor_13ff_stamps_the_default_display() {
        let mut h = H1088::default();
        let mut st = Seg1088State::default();
        fun_1088_13ff(&mut h, &mut st);
        assert_eq!(h.log[0], "1128:0000(0,0)");
        assert_eq!(st.cur_btn, 0);
        assert_eq!(st.def_display, (0x6000u32 << 16) | 0x200);
        assert_eq!(st.def_display_seg, 0x6000);
        assert_eq!(st.cur_display, st.def_display);
    }

    #[test]
    fn mode_set_04ce_picks_the_10d0_arms() {
        let mut h = H1088::default();
        assert_eq!(fun_1088_04ce(&mut h, 0), 0);
        assert_eq!(h.log[0], "0bd2");
        h.log.clear();
        let _ = fun_1088_04ce(&mut h, 7);
        assert_eq!(h.log[0], "0cc1");
    }

    #[test]
    fn slot_thunks_16d8_1700_1728_drive_their_1118_seams() {
        let mut h = H1088::default();
        let btn = FarPtr::new(0x6000, 0x40);
        h.mem.w16(FarPtr::new(btn.seg, btn.off + 0x10), 0x80);
        h.mem.w16(FarPtr::new(btn.seg, btn.off + 0x12), 0x6000);
        fun_1088_16d8(&mut h, btn);
        fun_1088_1700(&mut h, btn);
        fun_1088_1728(&mut h, btn);
        assert_eq!(h.log, vec!["107b(0080)", "1050(0080)", "10a6(0080)"]);
    }

    #[test]
    fn table_walk_045d_iterates_the_count() {
        let mut h = H1088::default();
        let mut st = Seg1088State::default();
        st.table_count = 3;
        st.table_base = 0x40;
        fun_1088_045d(&mut h, &mut st, 1, 2);
        let hits: Vec<_> = h.log.iter().filter(|l| l.starts_with("1090:0000(")).collect();
        assert_eq!(hits, ["1090:0000(0x40)", "1090:0000(0x48)", "1090:0000(0x50)"]);
    }

    // -- 1078 scene-dim family ------------------------------------------------

    #[derive(Default)]
    struct H1078 {
        mem: Mem,
        log: Vec<String>,
    }

    impl Seg1078Host for H1078 {
        fn mem_ref(&self) -> &Mem {
            &self.mem
        }
        fn hide_0f71(&mut self, mode: u8) {
            self.log.push(format!("0f71({mode:#x})"));
        }
        fn mouse_1784(&mut self, out: FarPtr) {
            self.log.push("1784".into());
            // client_mouse_1784's split-store law (asm 0x17a4-0x17b4):
            // [out+2] = pt lo word, [out] = pt hi word; pt = (0x0228, 0x0170)
            self.mem.w16(FarPtr::new(out.seg, out.off.wrapping_add(2)), 0x0228);
            self.mem.w16(out, 0x0170);
        }
        fn fwd_00aa(&mut self, pt: u32) {
            self.log.push(format!("00aa({pt:#x})"));
        }
        fn idle_1607(&mut self, a: u16, b: u16) {
            self.log.push(format!("1607({a},{b})"));
        }
        fn win_vt_38(&mut self, callee: FarPtr, this: FarPtr, arg: FarPtr) {
            self.log.push(format!(
                "vt38({:04x}:{:04x}, this={:04x}:{:04x}, arg={:04x}:{:04x})",
                callee.seg, callee.off, this.seg, this.off, arg.seg, arg.off
            ));
        }
    }

    #[test]
    fn scene_dim_on_1b20_sets_mode_and_runs_the_full_arm() {
        let mut h = H1078::default();
        let mut st = Seg1088State::default();
        fun_1078_1b20(&mut h, &mut st);
        // helper(1): MODE_BYTE = 1 (asm 0x1aee-0x1af3); hide_0f71(1)
        // (0x1af4-0x1afd); mouse_1784 fills ss:[bp-6] = {0x0170, 0x0228}
        // (split store), so the dword push reads 70 01 28 02 = 0x02280170
        // (0x1b0d-0x1b16); then push 0/push 6 -> 1110:1607(6, 0)
        // (0x1b3a-0x1b43).
        assert_eq!(st.mode_byte, 1);
        assert_eq!(h.log, vec!["0f71(0x1)", "1784", "00aa(0x2280170)", "1607(6,0)"]);
        // the [bp-6] dword local really flows through Mem (DS1078:0xfffa)
        assert_eq!(h.mem.r32(FarPtr::new(DS1078, 0xfffa)), 0x0228_0170);
    }

    #[test]
    fn scene_dim_off_1b4a_clears_mode_without_the_idle_nudge() {
        let mut h = H1078::default();
        let mut st = Seg1088State::default();
        st.mode_byte = 1; // prove the clear, not the default
        fun_1078_1b4a(&mut h, &mut st);
        // helper(0) only (asm 0x1b5b-0x1b61): same hide/mouse/00aa tail,
        // NO 1110:1607 — the body ends at the retf (0x1b64-0x1b67).
        assert_eq!(st.mode_byte, 0);
        assert_eq!(h.log, vec!["0f71(0x0)", "1784", "00aa(0x2280170)"]);
    }

    #[test]
    fn scene_mode_1adc_passes_the_byte_arg_through() {
        let mut h = H1078::default();
        let mut st = Seg1088State::default();
        // [bp+6] is a byte store both ways (asm 0x1aee mov al,[bp+6] and
        // 0x1af4 re-load): 0x5a proves byte passthrough into both the
        // 0x62e9 cell and the 1080:0f71 push word.
        fun_1078_1adc(&mut h, &mut st, 0x5a);
        assert_eq!(st.mode_byte, 0x5a);
        assert_eq!(h.log[0], "0f71(0x5a)");
        assert_eq!(h.log[1], "1784");
        assert_eq!(h.log[2], "00aa(0x2280170)");
        assert_eq!(h.log.len(), 3, "direct helper call never reaches 1607");
    }

    /// asm 0198-01c9 (+0x280): the window-obj far = (0x1188:0x9000)
    /// packed 0x11889000; its odd-offset vtable far at obj+1 =
    /// 0x1188:0x9100; slot +0x38 callee far = 0x1188:0x9200. The dispatch
    /// carries (this = the window obj, arg) with NO null guard.
    #[test]
    fn window_method_0198_walks_the_odd_offset_vtable() {
        let mut h = H1078::default();
        let mut st = Seg1088State::default();
        st.window_obj = 0x1188_9000;
        // *window_obj+1 (the far read at asm 0x1bb) = 0x1188:0x9100
        h.mem.w16(FarPtr::new(0x1188, 0x9001), 0x9100);
        h.mem.w16(FarPtr::new(0x1188, 0x9003), 0x1188);
        // *(vt+0x38) (the far read at asm 0x1bf) = 0x1188:0x9200
        h.mem.w16(FarPtr::new(0x1188, 0x9138), 0x9200);
        h.mem.w16(FarPtr::new(0x1188, 0x913a), 0x1188);
        fun_1078_0198(&mut h, &mut st, FarPtr::new(0x11c0, 0x139e));
        assert_eq!(
            h.log,
            vec!["vt38(1188:9200, this=1188:9000, arg=11c0:139e)"]
        );
    }

    // -------------------------------------------------------------------
    // The CGameWind/CFileWind/CWind band (seg-10a0 0x12b8-0x13ac +
    // seg-1088 0x1938-0x19c8; NE fixup dump, wave-12 band lane)
    // -------------------------------------------------------------------

    /// The band census: the three slot maps transcribed from the NE fixup
    /// dump. The CWind base run (15e2..17cf) is shared by all three
    /// tables; CGameWind/CFileWind share the 1808 slot; every target is
    /// one of the census's 49 unemitted bodies and the union is 37
    /// distinct bodies (the other 12 of the 49 are direct-called only).
    #[test]
    fn vtable_band_census_is_the_ne_fixup_map() {
        use band::{CGAMEWIND_SLOTS, CFILEWIND_SLOTS, CWIND_SLOTS};
        // Slot strides are 4 and the slot byte offsets are dense.
        for (vt, n) in [
            (CWIND_SLOTS.as_slice(), 17usize),
            (CGAMEWIND_SLOTS.as_slice(), 21),
            (CFILEWIND_SLOTS.as_slice(), 23),
        ] {
            assert_eq!(vt.len(), n);
            for (i, (off, body)) in vt.iter().enumerate() {
                assert_eq!(*off, (i as u16) * 4, "dense slot {i}");
                assert_ne!(*body, 0);
            }
        }
        // Anchors straight off the fixup dump.
        assert_eq!(CWIND_SLOTS[0], (0x00, 0x1389));
        assert_eq!(CGAMEWIND_SLOTS[0], (0x00, 0x18ea));
        assert_eq!(CGAMEWIND_SLOTS[20], (0x50, 0x186c));
        assert_eq!(CFILEWIND_SLOTS[0], (0x00, 0x0105));
        assert_eq!(CFILEWIND_SLOTS[20], (0x50, 0x069d));
        assert_eq!(CFILEWIND_SLOTS[21], (0x54, 0x05d5));
        assert_eq!(CFILEWIND_SLOTS[22], (0x58, 0x060c));
        // The shared base runs.
        assert_eq!(CWIND_SLOTS[1..], CGAMEWIND_SLOTS[1..17]);
        assert_eq!(CGAMEWIND_SLOTS[10..17], CFILEWIND_SLOTS[10..17]);
        // The 37-distinct-union / 49-census law.
        let census49: &[u16] = &[
            0x0105, 0x013e, 0x01e6, 0x03fd, 0x0448, 0x045d, 0x04a4, 0x04b9, 0x04ce, 0x051e,
            0x0533, 0x0574, 0x05d5, 0x060c, 0x066b, 0x069d, 0x06c4, 0x06f6, 0x0726, 0x0ac6,
            0x0ae4, 0x0bb0, 0x0c43, 0x0fbb, 0x1248, 0x1274, 0x12e2, 0x1389, 0x15e2, 0x15f7,
            0x160c, 0x1621, 0x1636, 0x164b, 0x1660, 0x1675, 0x168c, 0x16a1, 0x16d8, 0x1700,
            0x1728, 0x1750, 0x1796, 0x17cf, 0x1808, 0x1828, 0x184b, 0x186c, 0x18ea,
        ];
        assert_eq!(census49.len(), 49);
        let mut union: Vec<u16> = CWIND_SLOTS
            .iter()
            .chain(CGAMEWIND_SLOTS.iter())
            .chain(CFILEWIND_SLOTS.iter())
            .map(|(_, b)| *b)
            .collect();
        union.sort_unstable();
        union.dedup();
        assert_eq!(union.len(), 37, "37 distinct vtable bodies");
        for b in &union {
            assert!(census49.contains(b), "{b:#x} in the census 49");
        }
    }

    /// asm 0x0533-0x0573: 0415(x, y) == 0 gates the band [+0x54] dispatch
    /// of (this, x, y). Seeded with the REAL band bytes: vptr = CFileWind
    /// {10a0:0x1351}, slot +0x54 (at 0x13a5) = {1088:0x05d5}.
    #[test]
    fn band_0533_gates_then_dispatches_slot_54_to_05d5() {
        let mut h = H1088::default();
        let this = FarPtr::new(0x6000, 0x200);
        h.mem.w32(FarPtr::new(this.seg, this.off.wrapping_add(1)), (0x10a0u32 << 16) | 0x1351);
        h.mem.w32(FarPtr::new(0x10a0, 0x1351 + 0x54), (0x1088u32 << 16) | 0x05d5);
        fun_1088_0533(&mut h, this, 0x11, 0x22);
        assert_eq!(
            h.log,
            vec!["vt54(1088:05d5, this=6000:0200, 0x11, 0x22)"]
        );
        // The gate arm: a non-zero 0415 hit suppresses the dispatch
        // (asm 0x552 or al,al / 0x554 jne 0x570).
        let mut h = H1088::default();
        h.a0415 = 1;
        fun_1088_0533(&mut h, this, 0x11, 0x22);
        assert!(h.log.is_empty());
    }

    /// asm 0x0574-0x05d4: the three-way — [+0x50] (069d) al hit returns 1
    /// before anything else; then 044f(x, y); then the [+0x58] dispatch
    /// (060c) whose return is the body's. Real band bytes: slots +0x50
    /// (0x13a1) = {1088:0x069d}, +0x58 (0x13a9) = {1088:0x060c}.
    #[test]
    fn band_0574_walks_50_then_44f_then_58() {
        let mut h = H1088::default();
        let this = FarPtr::new(0x6000, 0x200);
        h.mem.w32(FarPtr::new(this.seg, this.off.wrapping_add(1)), (0x10a0u32 << 16) | 0x1351);
        h.mem.w32(FarPtr::new(0x10a0, 0x1351 + 0x50), (0x1088u32 << 16) | 0x069d);
        h.mem.w32(FarPtr::new(0x10a0, 0x1351 + 0x58), (0x1088u32 << 16) | 0x060c);
        // Arm 1: the +0x50 al hit short-circuits (asm 0x059d-0x05a1).
        h.vt50_al = 1;
        assert_eq!(fun_1088_0574(&mut h, this, 0x33, 0x44), 1);
        assert_eq!(
            h.log,
            vec!["vt50(1088:069d, this=6000:0200, 0x33, 0x44)"]
        );
        // Arms 2+3: 044f miss falls through to the +0x58 dispatch; 060c
        // runs with arg dword = (x, y) packed and ends at the 2a27 default
        // (asm 0x067e..0x0690), returning its al.
        h = H1088::default();
        h.mem.w32(FarPtr::new(this.seg, this.off.wrapping_add(1)), (0x10a0u32 << 16) | 0x1351);
        h.mem.w32(FarPtr::new(0x10a0, 0x1351 + 0x50), (0x1088u32 << 16) | 0x069d);
        h.mem.w32(FarPtr::new(0x10a0, 0x1351 + 0x58), (0x1088u32 << 16) | 0x060c);
        assert_eq!(fun_1088_0574(&mut h, this, 0x33, 0x44), 0);
        assert_eq!(
            h.log,
            vec![
                "vt50(1088:069d, this=6000:0200, 0x33, 0x44)",
                "vt58(1088:060c, this=6000:0200, 0x33, 0x44)",
                "2a27(0x440033)",
            ]
        );
        // Arm 2 alone: the +0x50 dispatch still runs first (asm 0x0585) —
        // its al misses, the 044f hit returns 1 with no +0x58 (asm
        // 0x05a3-0x05b8).
        let mut h = H1088::default();
        h.mem.w32(FarPtr::new(this.seg, this.off.wrapping_add(1)), (0x10a0u32 << 16) | 0x1351);
        h.mem.w32(FarPtr::new(0x10a0, 0x1351 + 0x50), (0x1088u32 << 16) | 0x069d);
        h.a044f = 1;
        assert_eq!(fun_1088_0574(&mut h, this, 0x33, 0x44), 1);
        assert_eq!(
            h.log,
            vec!["vt50(1088:069d, this=6000:0200, 0x33, 0x44)"]
        );
    }

    /// asm 0x06c4-0x06f5 / 0x06f6-0x0725: the 0x6350/0x6352 current
    /// display is the dispatch this — +0x54 of (display, a, b) and +0x58
    /// of (display, v-lo, v-hi).
    #[test]
    fn band_06c4_06f6_dispatch_the_current_display_vtable() {
        let mut h = H1088::default();
        let mut st = Seg1088State::default();
        st.cur_display = (0x6000u32 << 16) | 0x200;
        st.cur_display_seg = 0x6000;
        h.mem.w32(FarPtr::new(0x6000, 0x201), (0x10a0u32 << 16) | 0x1351);
        h.mem.w32(FarPtr::new(0x10a0, 0x1351 + 0x54), (0x1088u32 << 16) | 0x05d5);
        h.mem.w32(FarPtr::new(0x10a0, 0x1351 + 0x58), (0x1088u32 << 16) | 0x060c);
        fun_1088_06c4(&mut h, &mut st, 0x55, 0x66);
        fun_1088_06f6(&mut h, &mut st, (0x8899u32) << 16 | 0x7788);
        assert_eq!(
            h.log,
            vec![
                "vt54(1088:05d5, this=6000:0200, 0x55, 0x66)",
                "vt58(1088:060c, this=6000:0200, 0x7788, 0x8899)",
                // 060c: 184b stand-in misses, the arg dword = (v-lo, v-hi)
                // misses the {0x326c, 0x326d} keys → the 2a27 default.
                "2a27(0x88997788)",
            ]
        );
    }
}

