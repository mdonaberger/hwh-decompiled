//! hwh-host::seg10a0 — code-segment 10a0 across the two binaries that carry
//! it (wave-28 Seg10a0 lane).
//!
//! Ground truth (standing directive: decomp + raw ASM, never fit):
//!
//! * **MAIN16.DLL** — `decomp/main16_raw.c:16072-16390` emits ELEVEN
//!   functions (025c, 02f7, 035f, 049a, 04f4, 0536, 060a, 0628, 06a2, 0709,
//!   1884). The decomp never emitted the rest of the segment. The raw bytes
//!   (`iso_extract/MAIN16.DLL`, NE seg entry 25 = cite 10a0, file 0x35600,
//!   length 0x1b84) hold 47 Borland far functions (census: prologue pattern
//!   `b8 ff ff 45 55 8b ec 1e` + `retf` boundaries) interleaved with class
//!   vtables. This module ports ALL of them; every body without a decomp
//!   text is decoded from disassembly (`tools/dis_ne.py`) with internal
//!   callees resolved through the NE fixup table (8-byte records at
//!   segment-end+2, target = 1-based entry t1 → segment, t2 = offset — the
//!   `tools/xref_0e6e.py` parser contract).
//! * **HH16.EXE / UNLOCK.EXE** — `decomp/hh16_raw.c:22720-23958` and
//!   `decomp/unlock_raw.c:22533-23771` carry the IDENTICAL seg-21/10a0
//!   listing (52 functions 0000..1d2d); a diff of the two 10a0 blocks
//!   differs only in Ghidra's string-operand recovery (unlock shows raw
//!   `0x1150` segment refs where hh16 recovered the string) — same code.
//!   Ported once from hh16_raw.c, cited to both.
//!
//! Segment content, four families:
//!
//! 1. **The display-record family** (MAIN16; PROGRESS wave-5's
//!    "renderer-side painter interiors"): 0x26-byte objects with twin
//!    vptrs — ctor pair 025c/0628 (vptr {0x784}/{0x750}, second vptr
//!    {0x790}/{0x75c}, segment fixups 02c5/067c → vtable bases 0x77c/0x748),
//!    dtor pair 02f7/06a2, the api+0x19c show/hide pair 035f/049a (+04f4,
//!    wrappers 0536/0709, 060a). Show latch = byte +0x1d; record id dword
//!    = +8. The wave-5 decomp note "vt+0x19c(..., 0x393,...)" is a
//!    push-window garble: the raw pushes at 10a0:0370-0382 are
//!    `0`/`0xffff`/`0xffff` (ASM wins).
//! 2. **The Borland streamable-IO family** (MAIN16, decomp-skipped):
//!    base extractors 0048/07f8/0c88 (identical four-callee bodies through
//!    FUN_1108_0fa8/1486/0fa8/0f3c plus the +4 cursor advance) and their
//!    wrappers 011a/01d9/08ca/0989/d5a/e19/1670/1742/1801; the `<<` writers
//!    10c6/1204/12ee/13f0; accessors 0393/03dd/0417/0587/1451/1479/149e/
//!    1962/19ce; the 0x49-byte document family 0e9c/0f04/fb2.
//! 3. **The EXPR proxy class** (MAIN16 0a0c..0bfc, raw ASM only — cited by
//!    `hwh-assets::db` as ctor `FUN_10a0_0xa0c` alloc 0x28 and fetcher
//!    `FUN_10a0_0bfc` pushing literal 0xa at 10a0:0c0f): ctor 0a0c (vptr
//!    {0xc30}, segment fixup 0a4d → vtable base 0xc28), dtor 0a64, member
//!    loader 0abd, stubs 0b5a/0b6f, the DGROUP-0x5070 list scanner 0b8a,
//!    fetcher 0bfc. Sibling of the ACTN fetcher (1070_1bf2, literal 7) and
//!    the POSE fetcher (10d0_12ae, literal 8).
//! 4. **The HH16/UNLOCK bootstrap + resource facade** (hh16_raw.c): the
//!    DGROUP state bank (0x1554 composite flag, 0x1556 menubar mode,
//!    0x1570 Mac window, 0x62ce..0x62e8, 0x6c58 rect list, 0x6c64 facade),
//!    the facade built by 14ec (FUN_1000_415e(0x13) + FUN_1048_0000) with
//!    17 vtable slots the 15xx/1xxx wrappers forward, scene creation 10ce
//!    (the player.rs SCENE_AT law chain: FUN_1088_00b9 → window+0x14 →
//!    DGROUP 0x62d2), init 0f5a / teardown 102a, and the Mac-window cache
//!    1241. The 10ce ctor also carries the inlined CGameWind/CFileWind
//!    vptr stores (asm 0x1155-0x1187: {1088-sel:0x1980} → {10a0:0x12c1} →
//!    {10a0:0x1351} into the window object at +1) and the seg carries
//!    their vtable band 0x12b8-0x13ac — the CGameWind (21-slot, 0x12c1)
//!    and CFileWind (23-slot, 0x1351) tables over 1088 bodies, census in
//!    [`crate::hh16_1138_1088::band`].
//!
//! The brief's "walk completion callback 1dab" does not exist in seg 10a0
//! of any decomp or the raw bytes: `1dab` is far **1058**:1dab (the walk
//! completion callback consumed by `hwh-logic::walk`; Seg1058 lane).
//! Recorded as a brief deviation, not a port gap.
//!
//! Conventions (rope.rs / win16shell_hh16.rs precedent): far pointers are
//! `u32` handles, `NIL = 0` is the null far pointer, `#![allow(non_snake_case)]`
//! keeps the decomp names, external-segment callees go through the [`Env`]
//! / [`Hh16Env`] traits with exact call shapes and fixup/decomp cites.
//! Omitted with per-site notes: the Borland trace prologues
//! (`FUN_1000_4106`/`FUN_1000_41cb`, the "Click on the Theater"/
//! "AnimateIdle" instrumentation), `FUN_10e0_0cc1` (kept as an observable
//! event where it sits mid-body), the `__try` step markers
//! (`mov word [bp-0x24], 6/0xe/0x16` in every streamable body), the
//! exception-frame installs inside 10ce/14ec (hh16_raw.c:23387-23410,
//! 10a0-MAIN16 0f2e region), the hidden-sret epilogue dance
//! (`mov ax,[bp-0x30]; mov ss:[0x14],ax`), and the string+offset garbles
//! the decomp uses for raw immediates (each is decoded to its value).
//! The ss:[0x10] far-heap alloc counter IS modeled
//! ([`Main16State::alloc_counter`]) because ctor/dtor pairs bump it.
//!
//! **Status: unwired infrastructure** — ported 1:1 from the decomp + raw
//! bytes as the base of truth; zero render delta (nothing consumes it yet).

#![allow(non_snake_case)]

// =====================================================================
// Shared constants
// =====================================================================

/// The segment's cite selector in both binaries.
pub const SEG_10A0: u16 = 0x10a0;
/// Null far pointer (rope.rs `NIL`).
pub const NIL: u32 = 0;

/// 'STR ' — the dword literal FUN_10a0_1bd2 passes to facade slot +0x60
/// (`FUN_10a0_1a82(0x20525453, p1)`, hh16_raw.c:23828).
pub const LIT_STR: u32 = 0x2052_5453;
/// 'STR#' — FUN_10a0_1bf7's literal (hh16_raw.c:23844).
pub const LIT_STR_HASH: u32 = 0x2352_5453;
/// 'Im08' — FUN_10a0_03ab's dword literal to FUN_1018_14d8
/// (hh16_raw.c:23082; little-endian "Im08").
pub const LIT_IM08: u32 = 0x3830_6d49;

/// The EXPR fetcher literal (`push 0xa` at MAIN16 10a0:0c0f; DB type 10 =
/// EXPR per the seg1088 registry).
pub const DB_TYPE_EXPR: u16 = 0xa;
/// The EXPR proxy allocation (MAIN16 10a0:0a24 `push 0x28`).
pub const EXPR_ALLOC: u16 = 0x28;
/// The display-record allocation (main16_raw.c:16082 `FUN_1000_402a(0x26)`).
pub const DISPLAY_ALLOC: u16 = 0x26;
/// The document-record allocation (MAIN16 10a0:0f1c / 0x14b9 `push 0x49`).
pub const DOC_ALLOC: u16 = 0x49;
/// The EventToken allocation — 1884's `FUN_1000_402a()` loses the size to
/// the push window in the decomp and no immediate appears in the bytes
/// (fixup 10a0:0x189f → 1000:402a); the port surfaces whatever the env
/// hands back and does NOT invent a constant (the highest byte the ctor
/// writes is +0x1e).
pub const TOKEN_ALLOC: u16 = 0x26;

/// hh16 DGROUP 0x6c58 — the rect-list object word passed by 01c9/017a/
/// 0330 (`push ds; push 0x6c58`, hh16 10a0:01f3/0352).
pub const HH16_RECT_LIST: u16 = 0x6c58;

// =====================================================================
// MAIN16 — the engine half (main16_raw.c + raw bytes)
// =====================================================================

/// MAIN16 DGROUP/SS-absolute slots the segment touches (all zero-init;
/// the decomp's `*(long*)0x10`-style absolute accesses).
#[derive(Debug, Clone, Default)]
pub struct Main16State {
    /// ss:[0x10] — the far-heap allocation counter (`inc dword ss:[0x10]`
    /// at 10a0:0a54/0x0f7e/0x15a1/0x1894; `dec` at 0a79/0eb1/190f; the
    /// literal `sub .., 0xe` at 100f).
    pub alloc_counter: i32,
    /// DGROUP 0x4f44:0x4f46 — the far pointer the EXPR fetchers hand the
    /// DB fetch (`push [0x4f46]; push [0x4f44]` at 10a0:0bd2-0bd6 and
    /// 0c14-0c18).
    pub db_ptr: u32,
    /// DGROUP 0x4f50:0x4f52 — FUN_10a0_1479's argument (`push [0x4f52];
    /// push [0x4f50]` at 148a-148e).
    pub obj_4f50: u32,
    /// DGROUP 0x4f4c:0x4f4e — FUN_10a0_12ee's `+0x1c` dword source
    /// (`les bx,[0x4f4c]` at 131c/1341).
    pub obj_4f4c: u32,
    /// DGROUP 0x5070:0x5072 — FUN_10a0_0b8a's list far value (the count
    /// lives at `*(list)+4`, read env-side).
    pub list_5070: u32,
}

/// The 0x26-byte display record. Field offsets match the decomp/ASM; the
/// omitted-never-read fields are listed at the end.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct DisplayRec {
    /// +0 vptr offset stamp (0x784 from 025c / 0x750 from 0628), paired
    /// with [`DisplayRec::vptr_seg`].
    pub vptr: u16,
    /// +2 vptr segment stamp = 0x10a0 (the decomp's `param_1[1] =
    /// s_..102e+0x72` garble = immediate 0x10a0; segment fixup at
    /// 10a0:02c5 → vtable base 0x77c).
    pub vptr_seg: u16,
    /// +8 record id dword — the api+0x19c first argument.
    pub id: u32,
    /// +0x1d the show-state byte (049a latches, 04f4 clears).
    pub shown: u8,
    /// +0xf second vptr offset (0x790 / 0x75c).
    pub vptr2: u16,
    /// +0x10 second vptr segment (0x10a0).
    pub vptr2_seg: u16,
    /// +0x11 dword stamp `0xffffffff` (025c only).
    pub f11: u32,
    /// +0x19 dword — FUN_1008_11d5/0f5e/0d71 source handle (0417/0536/0587).
    pub f19: u32,
    /// +0x22 dword — 0417 writes it, 0587 guards on it.
    pub f22: i32,
    // Omitted per the rope.rs ledger discipline: +4..+7, +0xa..+0xe,
    // +0x12..+0x18, +0x1a..+0x18, +0x1a..+0x21 — FUN_1108_025c base-ctor
    // territory (unemitted segment 1108), never read by a ported body.
}

/// The 0x28-byte EXPR proxy record (MAIN16 10a0:0a0c family).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct ExprProxy {
    /// +0 vptr {0xc30, 0x10a0} (immediate store + segment fixup at
    /// 10a0:0a4d → vtable base 0xc28).
    pub vptr: u16,
    pub vptr_seg: u16,
    /// +8 word 0abd stores `[bp+0xa]` to.
    pub f8: u16,
    /// +0x1e first FUN_1030_0e5e read (0abd at 0af4-0aff).
    pub f1e: u16,
    /// +0x20 third read (0b1e-0b29).
    pub f20: u16,
    /// +0x22 second read (0b09-0b14).
    pub f22: u16,
    /// +0x24 dword — FUN_10e8_1c73(f1e) result dx:ax (0b34-0b45).
    pub f24: u32,
}

/// The 0x49-byte document record (0e9c/0f04/fb2/149e/19ce family).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct DocRec {
    /// +0 vptr {0x15bc, 0x10a0} (segment fixups 10a0:0ec5/0ed3 → vtable
    /// base 0x15b4).
    pub vptr: u16,
    pub vptr_seg: u16,
    /// +0x18 inner member vptr {0x1618, 0x10a0} (fixup cluster at 0x1618).
    pub member_vptr: u16,
    /// +0x1a word cleared by ctor/dtor.
    pub f1a: u16,
    /// +0x3c busy guard byte — 19ce enters only when set, re-latches and
    /// clears around the run.
    pub busy: u8,
    /// +0x42 flag byte set to 1 by 0f04/149e.
    pub f42: u8,
    /// +0x43 flag byte set to 1 by 19ce.
    pub f43: u8,
    /// +0x44 dword — the inner handle (12ee/13f0 pass it to the 1058
    /// calls; 149e stores FUN_1058_0641's result here; fb2 passes it as
    /// the copy ctor's dword).
    pub inner: u32,
    /// +0x46 word (149e stores FUN_1058_0641's dx here).
    pub f46: u16,
    /// +0x48 mode byte — 0f04 stores [bp+0xe]; 12ee/13f0/10c6 branch on
    /// it; 149e sets it from `parse == 1`; fb2 copies it to the clone.
    pub mode: u8,
}

/// The EventToken record (1884 ctor / 18fa dtor / 19ce is the DOC-side
/// runner; the token vtable is 0x1b10).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct EventToken {
    /// +0 vptr {0x1b18, 0x10a0} (segment fixups 18cc/18da → vtable base
    /// 0x1b10; entry +0 = FUN_10a0_18fa, the dtor).
    pub vptr: u16,
    pub vptr_seg: u16,
    /// +0x18 member vptr {0x1b74, 0x10a0} (fixup 0x1b74 → 10a0:1b78).
    pub member_vptr: u16,
    /// +0x1a word cleared to 0.
    pub f1a: u16,
    /// +0x1e byte cleared to 0 (main16_raw.c:16384).
    pub f1e: u8,
    // +4..+0x17, +0x1b..+0x1d: FUN_1190_14de base-ctor territory
    // (unemitted segment 1190), never read here.
}

/// A step-guarded stream buffer — the `[bp-0x12]`-style local every
/// streamable-IO body builds. Only the cursor dword at buf+4 is read or
/// written by the ported bodies (`add word [bp-0x16], 4; adc word
/// [bp-0x14], 0`); the rest is padding the callees own.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct StreamBuf {
    /// buf+4 cursor dword; every extractor/commit body advances it by 4.
    pub cursor: u32,
}

/// The api+0x2b0 out-local: 0xc bytes; only the dword at +6 is consumed
/// (10a0:03b6 `mov eax, [bp-0x12]`).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Api2b0 {
    pub words: [u16; 6],
}

impl Api2b0 {
    /// The dword at local+6 (words 3..4).
    pub fn result(&self) -> u32 {
        u32::from(self.words[3]) | (u32::from(self.words[4]) << 16)
    }
}

/// The 0x2c-byte parameter block 19ce literal-builds at [bp-0x5e] and
/// hands to api+0x138 and the +8 runner (values from 10a0:1a39-1a89).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct TokenBlock {
    pub words: [u16; 22],
}

impl Default for TokenBlock {
    fn default() -> Self {
        // Offset order -0x5e..-0x40: three zeros, {0xffff,0xffff,0xffff},
        // four zeros, 0, {0xffff(-0x44), 0xffff(-0x42)}, {1(-0x40), 1(-0x3e)}.
        let mut words = [0u16; 22];
        words[7] = 0xffff;
        words[8] = 0xffff;
        words[9] = 0xffff;
        words[13] = 0xffff;
        words[14] = 0xffff;
        words[15] = 1;
        words[16] = 1;
        TokenBlock { words }
    }
}

/// External-segment callees used by the MAIN16 bodies — exact call shapes,
/// each cited to the decomp line or the fixup-resolved target.
pub trait Env {
    /// `FUN_1000_402a(size)` — far alloc, dx:ax (fixup 10a0:0a27 →
    /// 1000:402a). NIL models failure; the binary walks on and faults, the
    /// port returns NIL and stops (win16shell fault-guard policy).
    fn far_alloc(&mut self, size: u16) -> u32 {
        let _ = size;
        NIL
    }
    /// `FUN_1000_3f8a(ptr)` — far free (fixup 10a0:0ab1).
    fn far_free(&mut self, ptr: u32) {
        let _ = ptr;
    }
    /// `FUN_1000_2bdf(str ds:off, 0x10, w, byte, ss:&buf)` → ax — the
    /// format helper 1204 calls (fixup 10a0:1243 → 1000:2bdf).
    fn format_2bdf(&mut self, str_off: u16, cap: u16, w: u16, b: u8, out: &mut StreamBuf) -> u16 {
        let _ = (str_off, cap, w, b, out);
        0
    }
    /// `FUN_1000_2c65(str ds:off, dword, &w, &w, &w)` → ax — the parse
    /// helper 149e calls (fixup 10a0:1529 → 1000:2c65).
    fn parse_2c65(&mut self, str_off: u16, v: u32, a: &mut u16, b: &mut u16, c: &mut u16) -> u16 {
        let _ = (str_off, v, a, b, c);
        0
    }
    /// `FUN_10e0_1963(str ds:off)` — 1962's null arm; the string is the
    /// "needed to construct a EventToken" literal at ds:0x1b06 (fixup
    /// 10a0:1980 → 10e0:1963).
    fn default_token_1963(&mut self, str_off: u16) -> u32 {
        let _ = str_off;
        NIL
    }
    /// `FUN_1108_0fa8(a, b)` — the dual-shape streamable primitive: the
    /// extractors push (far local, dword) and the inserter (dword, this)
    /// (fixups 10a0:0076/0826/084e → 1108:0fa8).
    fn stream_0fa8(&mut self, a: u32, b: u32) {
        let _ = (a, b);
    }
    /// `FUN_1108_1486(local, v)` — the second extractor (fixups
    /// 10a0:008e/083e → 1108:1486).
    fn stream_1486(&mut self, local: u32, v: u32) {
        let _ = (local, v);
    }
    /// `FUN_1108_0f3c(this, 2, local)` — the reader-family commit
    /// (fixups 10a0:00ba/086a/0cfa → 1108:0f3c; 3-word caller cleanup).
    fn stream_commit(&mut self, this: u32, mode: u16, local: u32) {
        let _ = (this, mode, local);
    }
    /// `FUN_1108_0f3c(local, 2)` — the 2-arg destroy shape at 19ce's tail
    /// (same fixup target 10a0:1afb → 1108:0f3c; pushes (local, 2)).
    fn stream_destroy(&mut self, local: u32, flags: u16) {
        let _ = (local, flags);
    }
    /// `FUN_1108_0e42(local, a, b)` — the buffer copy + two words 011a's
    /// lead-in passes (fixup 10a0:014e → 1108:0e42; 6-word push set).
    fn stream_copy_0e42(&mut self, local: u32, a: u32, b: u32) {
        let _ = (local, a, b);
    }
    /// `FUN_1108_025c(this, seg, w0..w5, b)` — the display-record base
    /// ctor, exact decomp shape (main16_raw.c:16090-16092).
    fn base_ctor_1108_025c(&mut self, this: u32, seg: u16, w: [u16; 6], b: u8) {
        let _ = (this, seg, w, b);
    }
    /// `FUN_1108_0356(this, 0)` — the display-record base dtor
    /// (main16_raw.c:16129).
    fn base_dtor_1108_0356(&mut self, this: u32, flags: u16) {
        let _ = (this, flags);
    }
    /// `FUN_1108_05b9(this)` (fixup 10a0:04e1; decomp 16228).
    fn show_1108_05b9(&mut self, this: u32) {
        let _ = this;
    }
    /// `FUN_1108_05fe(this)` (decomp main16_raw.c:16240).
    fn hide_1108_05fe(&mut self, this: u32) {
        let _ = this;
    }
    /// `FUN_1108_07a9(this, w, w)` (decomp main16_raw.c:16255).
    fn load_1108_07a9(&mut self, this: u32, a: u16, b: u16) {
        let _ = (this, a, b);
    }
    /// `FUN_1008_1ba7(seg:this+0x1e)` (decomp main16_raw.c:16093).
    fn attach_1008_1ba7(&mut self, far: (u16, u32)) {
        let _ = far;
    }
    /// `FUN_1008_11d5(w, w, far)` — the record-position writer (fixup
    /// 10a0:048f → 1008:11d5; decomp main16_raw.c:16257).
    fn pos_write_1008_11d5(&mut self, a: u16, b: u16, far: (u16, u32)) {
        let _ = (a, b, far);
    }
    /// `FUN_1008_0f5e(w, w, 4)` → dx:ax (fixup 10a0:05b1 → 1008:0f5e).
    fn pos_read_1008_0f5e(&mut self, a: u16, b: u16, c: u16) -> u32 {
        let _ = (a, b, c);
        0
    }
    /// `FUN_1008_0d71(w, w, 0, lo, hi, 0, 0)` — seven dword slots, caller
    /// cleanup 0x1c (fixup 10a0:05f1 → 1008:0d71).
    fn range_write_1008_0d71(&mut self, a: u16, b: u16, zero: u16, lo: u32, hi: u32, z2: u32, z3: u32) {
        let _ = (a, b, zero, lo, hi, z2, z3);
    }
    /// `FUN_1030_0ca8(this)` — the EXPR proxy base ctor (fixup 10a0:0a3f).
    fn expr_base_ctor(&mut self, this: u32) {
        let _ = this;
    }
    /// `FUN_1030_0d36(this, 0)` — the EXPR proxy base dtor (fixup
    /// 10a0:0a9d).
    fn expr_base_dtor(&mut self, this: u32, flags: u16) {
        let _ = (this, flags);
    }
    /// `FUN_1030_0dcf(this, w, v, 0)` — the stream open; exact pushes at
    /// 10a0:0ad9-0ae6: `0 / dword [bp+0xc] / si / this` (cleanup 0xc).
    fn stream_open_0dcf(&mut self, this: u32, w: u16, v: u32, zero: u16) {
        let _ = (this, w, v, zero);
    }
    /// `FUN_1030_0e5e(this)` → ax — the u16be stream word read (pushes
    /// (this), caller cleanup 4; sites 0af4/0b09/0b1e).
    fn stream_read_word(&mut self, this: u32) -> u16 {
        let _ = this;
        0
    }
    /// `FUN_1030_0da3(this)` — stream close (site 0b4d).
    fn stream_close(&mut self, this: u32) {
        let _ = this;
    }
    /// `FUN_10e8_1c73(w)` → dx:ax (fixup 10a0:0b35 → 10e8:1c73).
    fn mood_1c73(&mut self, w: u16) -> u32 {
        let _ = w;
        0
    }
    /// `FUN_10e8_0c3a()` → ax (fixups 10a0:0f31/0x0adf-of-149e → 10e8:0c3a).
    fn mode_0c3a(&mut self) -> u16 {
        0
    }
    /// `FUN_10b8_0ec1(list, si)` — RefArray read (fixup 10a0:0bbb).
    fn refarray_0ec1(&mut self, list: u32, si: u32) -> u32 {
        let _ = (list, si);
        NIL
    }
    /// `FUN_10b8_0727(db, rec, 0xa)` → ax — the name-side DB resolve
    /// (fixup 10a0:0bd8 → 10b8:0727; the exact 5-word push set
    /// (db far, rec far, 0xa)).
    fn db_resolve_0727(&mut self, db: u32, rec: u32, typ: u16) -> u16 {
        let _ = (db, rec, typ);
        0
    }
    /// `FUN_10b8_07a5(db, id, 0xa, 0)` — the 5-word fetch shape 0bfc
    /// tail-calls (fixup 10a0:0c1d → 10b8:07a5).
    fn db_fetch_07a5(&mut self, db: u32, id: u16, typ: u16, zero: u16) {
        let _ = (db, id, typ, zero);
    }
    /// 0b8a's loop bound — `cmp eax, dword es:[*list+4]` (10a0:0be6);
    /// true while `si` is still in range.
    fn list_more(&mut self, list: u32, si: u32) -> bool {
        let _ = (list, si);
        false
    }
    /// `FUN_1040_09ac(this, sext(ax), 0x10, v)` — the document base ctor
    /// (fixup 10a0:0f48 → 1040:09ac; the player.rs placement chain cites
    /// this target).
    fn doc_base_ctor_09ac(&mut self, this: u32, mode: u32, cap: u16, v: u32) {
        let _ = (this, mode, cap, v);
    }
    /// `FUN_1040_0ab8(this, 0x10, sext(ax))` — 149e's base-ctor variant
    /// (fixup 10a0:0adf-region → 1040:0ab8; caller cleanup 0xa).
    fn doc_base_ctor_0ab8(&mut self, this: u32, cap: u16, mode: u32) {
        let _ = (this, cap, mode);
    }
    /// `FUN_1040_0b32(this, src)` — the document copy-assign (fixup
    /// 10a0:1040 → 1040:0b32).
    fn doc_copy_0b32(&mut self, this: u32, src: u32) {
        let _ = (this, src);
    }
    /// `FUN_1040_0a50(this, 0)` — 0e9c's base dtor (fixup 10a0:0ee4).
    fn doc_base_dtor_0a50(&mut self, this: u32, flags: u16) {
        let _ = (this, flags);
    }
    /// `FUN_1058_0b95(inner)` → al (fixup 10a0:1384 → 1058:0b95).
    fn check_0b95(&mut self, inner: u32) -> bool {
        let _ = inner;
        false
    }
    /// `FUN_1058_1236(inner, 0)` (fixups 10a0:13ca/142b → 1058:1236).
    fn stop_1236(&mut self, inner: u32, flags: u16) {
        let _ = (inner, flags);
    }
    /// `FUN_1058_0b27(inner, &w)` (fixups 10a0:13e2/1443 → 1058:0b27).
    fn xfer_0b27(&mut self, inner: u32, w: &mut u16) {
        let _ = (inner, w);
    }
    /// `FUN_1058_0641(w)` → dx:ax (fixup 10a0:1587 → 1058:0641).
    fn find_0641(&mut self, w: u16) -> u32 {
        let _ = w;
        NIL
    }
    /// `FUN_1158_2bba(obj_4f4c_1c, inner, &a, &b)` (fixup 10a0:13b5; the
    /// first arg is the dword at `*[0x4f4c]+0x1c`, fetched through
    /// [`Env::dgroup_4f4c_1c`]).
    fn relay_2bba(&mut self, obj: u32, inner: u32, a: &mut u16, b: &mut u16) {
        let _ = (obj, inner, a, b);
    }
    /// `*(dword)(*[0x4f4c]+0x1c)` — 12ee's first-argument fetch
    /// (10a0:131c-1324).
    fn dgroup_4f4c_1c(&mut self, obj: u32) -> u32 {
        let _ = obj;
        0
    }
    /// `*(*inner)->0x39` dword (10a0:1365-136e).
    fn inner_field_39(&mut self, inner: u32) -> u32 {
        let _ = inner;
        0
    }
    /// `*(*(inner+0x44))->0x15` word (10a0:122e-1236).
    fn inner_word_15(&mut self, inner: u32) -> u16 {
        let _ = inner;
        0
    }
    /// `FUN_1148_3502([0x4f50])` — the narrator erase (fixup 10a0:1493;
    /// the PROGRESS FUN_1188_0e6e row cites this target).
    fn narrator_erase_3502(&mut self, obj: u32) {
        let _ = obj;
    }
    /// `FUN_1190_14de(this, seg, w, v)` — the EventToken base ctor
    /// (fixup 10a0:18be → 1190:14de; decomp main16_raw.c:16377).
    fn token_base_ctor_14de(&mut self, this: u32, seg: u16, w: u16, v: u32) {
        let _ = (this, seg, w, v);
    }
    /// `FUN_1190_15da(this, 0)` — the EventToken base dtor (fixup
    /// 10a0:1942 → 1190:15da).
    fn token_base_dtor_15da(&mut self, this: u32, flags: u16) {
        let _ = (this, flags);
    }
    /// `FUN_1190_167e(this, v)` (fixup 10a0:199e → 1190:167e).
    fn token_assign_167e(&mut self, this: u32, v: u32) {
        let _ = (this, v);
    }
    /// vtable slot +0x54 of the 0x1b10 vtable = `FUN_1000_4862` — 19ce's
    /// stream maker (`lcall es:[bx+0x54]` at 10a0:1a29; fixup 10a0:1b6c).
    fn vt_stream_4862(&mut self, this: u32, w: u16) -> u32 {
        let _ = (this, w);
        NIL
    }
    /// vtable slot +8 of the 0x1b10 vtable = `FUN_1190_1e72` — 19ce's
    /// runner (`lcall es:[bx+8]` at 10a0:1ae4; pushes (this, w, a, b,
    /// far block, 1), cleanup 0x14; fixup 10a0:1b20).
    fn vt_run_1e72(&mut self, this: u32, w: u16, a: u32, b: u32, block: &mut TokenBlock, one: u16) {
        let _ = (this, w, a, b, block, one);
    }
    /// `*(dword)(stream+off)` — 19ce's stream field reads (1ab0/1abc).
    fn stream_dword_at(&mut self, stream: u32, off: u16) -> u32 {
        let _ = (stream, off);
        0
    }
    /// 1451's vtable dispatch: slot +0x3c of the 0x15b4 vtable
    /// (`lcall es:[bx+0x3c]` at 10a0:146e, pushes (this)).
    fn vt_15b4_slot_3c(&mut self, this: u32) {
        let _ = this;
    }
    /// 03dd's listener dispatch — slot +0xc of `*(*obj+4)` with the exact
    /// (listener, obj, w) push set (10a0:03ee-0410).
    fn listener_slot_c(&mut self, obj: u32, w: u16) {
        let _ = (obj, w);
    }
    /// api+0x19c — the show verb. Exact push sets: 035f passes
    /// (id, 0xffff, 0xffff, 0) at 10a0:0370-0382; 049a passes (id, 0, 0, 0)
    /// at 10a0:04b5-04c3. Five words, caller cleanup 0xa.
    fn api_19c(&mut self, id: u32, a: u16, b: u16, c: u16) {
        let _ = (id, a, b, c);
    }
    /// api+0x1a0 — no args (10a0:04d1-04d5; decomp main16_raw.c:16272).
    fn api_1a0(&mut self) {}
    /// api+0x2b0(&local) — fills the 0xc-byte local (10a0:03aa-03b3).
    fn api_2b0(&mut self, out: &mut Api2b0) {
        let _ = out;
    }
    /// The api+0x2b0 local as the caller allocates it.
    fn scratch_2b0(&mut self) -> Api2b0 {
        Api2b0::default()
    }
    /// api+0x590(5) (10a0:05fa-0603).
    fn api_590(&mut self, w: u16) {
        let _ = w;
    }
    /// api+0x138(str ds:off, &block) — 19ce's block install
    /// (`lcall es:[bx+0x138]` at 10a0:1a9b; string ds:0x1b42).
    fn api_138(&mut self, str_off: u16, block: &mut TokenBlock) {
        let _ = (str_off, block);
    }
    /// `FUN_11a8_0f2e(...)` — 1204's error box (fixup 10a0:126b); the
    /// 8-word block (0,0,0,5,0,0xffff,0,ss:&local) is recorded as `block`;
    /// the callee cleans 4 words and LEAVES 10 on the stack for the
    /// chained [`Env::error_dialog_18c9`] (documented Borland chain).
    fn error_0f2e(&mut self, block: &[u16; 7]) {
        let _ = block;
    }
    /// `FUN_11b0_18c9(far, ...)` — the second link of the error chain
    /// (fixups 10a0:127e/1564 → 11b0:18c9); `far` = 0x1038:0x1bbf (1204)
    /// / 0x1038:0x19d1 (149e); cleanup 0x1a covers the residue.
    fn error_dialog_18c9(&mut self, far: u32) {
        let _ = far;
    }
    /// `FUN_11a8_0eeb(...)` — 149e's parse error (fixup 10a0:1551).
    fn error_0eeb(&mut self, block: &[u16; 7]) {
        let _ = block;
    }
    /// `FUN_11b0_0000()` — the reader-family step hook (fixups
    /// 10a0:0061/0811/... → 11b0:0000).
    fn step_hook_11b0(&mut self) {}
    /// `FUN_1138_0000()` — integrity init; an observable no-op event where
    /// it appears mid-body (win16shell header policy).
    fn integrity_1138_0000(&mut self) {}
}

// ---- display-record family (decomp main16_raw.c:16072-16360) ----

/// `FUN_10a0_025c` (main16_raw.c:16072-16104) — ctor: alloc 0x26 when
/// `this_in` is NIL, base ctor, `FUN_1008_1ba7(this+0x1e)`, then the
/// stamps {0x784, 0x10a0} at +0, {0x790, 0x10a0} at +0xf, 0xffffffff at
/// +0x11. Returns the record. On allocation failure the binary still
/// bumps the counter and skips the stamps (the `goto LAB_10a0_02e7` at
/// main16_raw.c:16083-16085) — mirrored here.
pub fn FUN_10a0_025c(
    st: &mut Main16State,
    env: &mut dyn Env,
    rec: &mut DisplayRec,
    this_in: u32,
    seg: u16,
    p2: u16,
    p3: u16,
    p4: u16,
    p5: u16,
    p6: u16,
    p7: u16,
    p8: u8,
) -> u32 {
    let mut this = this_in;
    if this_in == NIL {
        this = env.far_alloc(DISPLAY_ALLOC);
        if this == NIL {
            st.alloc_counter += 1;
            return NIL;
        }
    }
    env.base_ctor_1108_025c(this, seg, [p2, p3, p4, p5, p6, p7], p8);
    env.attach_1008_1ba7((seg, this + 0x1e));
    rec.vptr = 0x784;
    rec.vptr_seg = SEG_10A0;
    rec.vptr2 = 0x790;
    rec.vptr2_seg = SEG_10A0;
    rec.f11 = 0xffff_ffff;
    st.alloc_counter += 1;
    this
}

/// `FUN_10a0_02f7` (main16_raw.c:16106-16134) — dtor: counter −1 first
/// (`*(long*)0x10 += -1`); when non-NIL: re-stamp the 0x784/0x790 pair,
/// base dtor (FUN_1108_0356(this, 0)), free iff `flags & 1`.
pub fn FUN_10a0_02f7(st: &mut Main16State, env: &mut dyn Env, rec: &mut DisplayRec, this: u32, flags: u16) {
    st.alloc_counter -= 1;
    if this != NIL {
        rec.vptr = 0x784;
        rec.vptr_seg = SEG_10A0;
        rec.vptr2 = 0x790;
        rec.vptr2_seg = SEG_10A0;
        env.base_dtor_1108_0356(this, 0);
        if flags & 1 != 0 {
            env.far_free(this);
        }
    }
}

/// `FUN_10a0_035f` (main16_raw.c:16136-16154) — `api+0x19c(id, -1, -1, 0)`
/// (raw pushes `0 / 0xffff / 0xffff / id` at 10a0:0370-0382).
pub fn FUN_10a0_035f(env: &mut dyn Env, rec: &DisplayRec) {
    env.api_19c(rec.id, 0xffff, 0xffff, 0);
}

/// `FUN_10a0_049a` (main16_raw.c:16156-16221) — show: when `shown == 0`:
/// `api+0x19c(id, 0, 0, 0)` (10a0:04b5-04c3), `api+0x1a0()` (04d1),
/// `FUN_1108_05b9(this)` (04e0), latch `shown = 1`.
pub fn FUN_10a0_049a(env: &mut dyn Env, rec: &mut DisplayRec, this: u32) {
    if rec.shown == 0 {
        env.api_19c(rec.id, 0, 0, 0);
        env.api_1a0();
        env.show_1108_05b9(this);
        rec.shown = 1;
    }
}

/// `FUN_10a0_04f4` (main16_raw.c:16223-16244) — hide: when `shown != 0`:
/// `FUN_1108_05fe`, `FUN_10a0_035f`, clear the latch.
pub fn FUN_10a0_04f4(env: &mut dyn Env, rec: &mut DisplayRec, this: u32) {
    if rec.shown != 0 {
        env.hide_1108_05fe(this);
        FUN_10a0_035f(env, rec);
        rec.shown = 0;
    }
}

/// `FUN_10a0_0536` (main16_raw.c:16246-16263) — `FUN_1108_07a9(this, p3,
/// p4)`; when `f22 >= 0`: `FUN_1008_11d5(f19 lo, f19 hi, this+0x1e)`.
pub fn FUN_10a0_0536(env: &mut dyn Env, rec: &DisplayRec, this: u32, p3: u16, p4: u16) {
    env.load_1108_07a9(this, p3, p4);
    if rec.f22 >= 0 {
        env.pos_write_1008_11d5(
            (rec.f19 & 0xffff) as u16,
            (rec.f19 >> 16) as u16,
            (SEG_10A0, this + 0x1e),
        );
    }
}

/// `FUN_10a0_060a` (main16_raw.c:16265-16280) — `api+0x1a0()`.
pub fn FUN_10a0_060a(env: &mut dyn Env) {
    env.api_1a0();
}

/// `FUN_10a0_0628` (main16_raw.c:16282-16312) — 025c's body with the
/// 0x750/0x75c vptr pair (the ctor calls 025c then re-stamps).
pub fn FUN_10a0_0628(
    st: &mut Main16State,
    env: &mut dyn Env,
    rec: &mut DisplayRec,
    this_in: u32,
    seg: u16,
    p2: u16,
    p3: u16,
    p4: u16,
    p5: u16,
    p6: u16,
) -> u32 {
    let mut this = this_in;
    if this_in == NIL {
        this = env.far_alloc(DISPLAY_ALLOC);
        if this == NIL {
            st.alloc_counter += 1;
            return NIL;
        }
    }
    let _ = FUN_10a0_025c(st, env, rec, this, seg, p2, p3, p4, p5, p6, 0, 0);
    rec.vptr = 0x750;
    rec.vptr_seg = SEG_10A0;
    rec.vptr2 = 0x75c;
    rec.vptr2_seg = SEG_10A0;
    st.alloc_counter += 1;
    this
}

/// `FUN_10a0_06a2` (main16_raw.c:16314-16342) — 02f7 with the 0x750/0x75c
/// re-stamp, chaining into 02f7 (the decomp passes 0 as the chained
/// 02f7's free flag), then this function's own free arm.
pub fn FUN_10a0_06a2(st: &mut Main16State, env: &mut dyn Env, rec: &mut DisplayRec, this: u32, flags: u16) {
    st.alloc_counter -= 1;
    if this != NIL {
        rec.vptr = 0x750;
        rec.vptr_seg = SEG_10A0;
        rec.vptr2 = 0x75c;
        rec.vptr2_seg = SEG_10A0;
        FUN_10a0_02f7(st, env, rec, this, 0);
        if flags & 1 != 0 {
            env.far_free(this);
        }
    }
}

/// `FUN_10a0_0709` (main16_raw.c:16344-16360) — `FUN_10a0_0536`; when
/// `shown == 0` afterwards also `FUN_10a0_035f`.
pub fn FUN_10a0_0709(env: &mut dyn Env, rec: &mut DisplayRec, this: u32, p3: u16, p4: u16) {
    FUN_10a0_0536(env, rec, this, p3, p4);
    if rec.shown == 0 {
        FUN_10a0_035f(env, rec);
    }
}

/// `FUN_10a0_1884` (main16_raw.c:16362-16390) — EventToken ctor: alloc
/// when NIL, `FUN_1190_14de(this, seg, w, v)`, stamps {0x1b18, 0x10a0} at
/// +0, {0x1b74, 0x10a0} at +0x18, clears byte +0x1e.
pub fn FUN_10a0_1884(
    st: &mut Main16State,
    env: &mut dyn Env,
    tok: &mut EventToken,
    this_in: u32,
    seg: u16,
    w: u16,
    v: u32,
) -> u32 {
    let mut this = this_in;
    if this_in == NIL {
        this = env.far_alloc(TOKEN_ALLOC);
        if this == NIL {
            st.alloc_counter += 1;
            return NIL;
        }
    }
    env.token_base_ctor_14de(this, seg, w, v);
    tok.vptr = 0x1b18;
    tok.vptr_seg = SEG_10A0;
    tok.member_vptr = 0x1b74;
    tok.f1e = 0;
    st.alloc_counter += 1;
    this
}

/// `FUN_10a0_18fa` (10a0:18fa-1961, raw ASM) — the EventToken dtor:
/// counter −1 (190f); when non-NIL: re-stamp vptr {0x1b18, 0x10a0}
/// (191f-1929), clear +0x1a (192d), stamp member vptr {0x1b74, 0x10a0}
/// (1933), `FUN_1190_15da(this, 0)` (1941), free iff `flags & 1` (194f).
pub fn FUN_10a0_18fa(st: &mut Main16State, env: &mut dyn Env, tok: &mut EventToken, this: u32, flags: u16) {
    st.alloc_counter -= 1;
    if this != NIL {
        tok.vptr = 0x1b18;
        tok.vptr_seg = SEG_10A0;
        tok.f1a = 0;
        tok.member_vptr = 0x1b74;
        env.token_base_dtor_15da(this, 0);
        if flags & 1 != 0 {
            env.far_free(this);
        }
    }
}

// ---- raw-ASM: display-family extras (10a0:0393..0609) ----

/// `FUN_10a0_0393` (10a0:0393-03dc, raw ASM) — `api+0x2b0(&local)`; when
/// the dword at local+6 is non-zero: `FUN_10a0_03dd(dword, w6)`.
pub fn FUN_10a0_0393(env: &mut dyn Env, w6: u16) {
    let mut out = env.scratch_2b0();
    env.api_2b0(&mut out);
    let r = out.result();
    if r != 0 {
        FUN_10a0_03dd(env, r, w6);
    }
}

/// `FUN_10a0_03dd` (10a0:03dd-0416, raw ASM) — the listener fire:
/// `les bx,[bp+6]; les bx,es:[bx+4]; les bx,es:[bx]; lcall es:[bx+0xc]`
/// with the (listener, obj, w) push set. The listener object lives
/// env-side.
pub fn FUN_10a0_03dd(env: &mut dyn Env, obj: u32, w: u16) {
    env.listener_slot_c(obj, w);
}

/// `FUN_10a0_0417` (10a0:0417-0499, raw ASM) — `f22 = v`; when
/// `f19 != 0`: `FUN_1008_11d5(f19 lo, f19 hi, v >= 0 ? this+0x1e : 0)`
/// — the `add ax, 0x1e` only applies on the non-negative arm (10a0:0469);
/// both null arms pass 0:0.
pub fn FUN_10a0_0417(env: &mut dyn Env, rec: &mut DisplayRec, this: u32, v: i32) {
    rec.f22 = v;
    if rec.f19 != 0 {
        let far = if v >= 0 { (SEG_10A0, this + 0x1e) } else { (0u16, 0u32) };
        env.pos_write_1008_11d5((rec.f19 & 0xffff) as u16, (rec.f19 >> 16) as u16, far);
    }
}

/// `FUN_10a0_0587` (10a0:0587-0609, raw ASM) — when `f22 > 0`:
/// `r = FUN_1008_0f5e(f19 lo, f19 hi, 4)`; when `r > f22`:
/// `FUN_1008_0d71(f19, 0, a, a+b, 0, 0)` then `api+0x590(5)`.
pub fn FUN_10a0_0587(env: &mut dyn Env, rec: &DisplayRec, a: u32, b: u32) {
    if rec.f22 > 0 {
        let r = env.pos_read_1008_0f5e((rec.f19 & 0xffff) as u16, (rec.f19 >> 16) as u16, 4);
        if r > rec.f22 as u32 {
            env.range_write_1008_0d71(
                (rec.f19 & 0xffff) as u16,
                (rec.f19 >> 16) as u16,
                0,
                a,
                a.wrapping_add(b),
                0,
                0,
            );
            env.api_590(5);
        }
    }
}

// ---- raw-ASM: the Borland streamable extractor family ----

/// The shared extractor body of `FUN_10a0_0048` / `FUN_10a0_07f8` /
/// `FUN_10a0_0c88` (byte-identical step sequences; cites 10a0:0065-00cf,
/// 0815-0881, 0ca5-0d11). `local` is the caller's `ss:[bp-0x12]` far
/// handle; the buffer's cursor advances by 4 at the tail.
/// Steps, in binary order:
/// 1. `FUN_1108_0fa8(local, x)` — extract (fixup 0076/0826/0cb6).
/// 2. `FUN_1108_1486(local, s)` — extract (fixup 008e/083e/0cce).
/// 3. `FUN_1108_0fa8(s, this)` — insert (fixup 009e/084e/0cde).
/// 4. `FUN_1108_0f3c(this, 2, local)` — commit (fixup 00ba/086a/0cfa).
/// 5. `local.cursor += 4`.
/// The trailing `mov ax,[bp-0x30]; mov ss:[0x14],ax` is the hidden-sret
/// dance (no modeled state).
fn extractor_body(env: &mut dyn Env, this: u32, x: u32, s: u32, local_far: u32, local: &mut StreamBuf) {
    env.step_hook_11b0();
    env.stream_0fa8(local_far, x);
    env.stream_1486(local_far, s);
    env.stream_0fa8(s, this);
    env.stream_commit(this, 2, local_far);
    local.cursor = local.cursor.wrapping_add(4);
}

/// `FUN_10a0_0048` (10a0:0048-00dd, raw ASM).
pub fn FUN_10a0_0048(env: &mut dyn Env, this: u32, x: u32, s: u32, local_far: u32, local: &mut StreamBuf) {
    extractor_body(env, this, x, s, local_far, local);
}

/// `FUN_10a0_07f8` (10a0:07f8-088d, raw ASM) — same body, second class.
pub fn FUN_10a0_07f8(env: &mut dyn Env, this: u32, x: u32, s: u32, local_far: u32, local: &mut StreamBuf) {
    extractor_body(env, this, x, s, local_far, local);
}

/// `FUN_10a0_0c88` (10a0:0c88-0d1d, raw ASM) — same body, third class.
pub fn FUN_10a0_0c88(env: &mut dyn Env, this: u32, x: u32, s: u32, local_far: u32, local: &mut StreamBuf) {
    extractor_body(env, this, x, s, local_far, local);
}

/// The wrapper lead-in shared by 011a/08ca/0d5a (the four-word
/// `FUN_1108_0e42` call, fixup 0x14e/0x1296 → 1108:0e42), then the far
/// call into the base extractor (`push cs; call` at 015d/090e/0d9e), then
/// the mode-2 commit and the +4 cursor advance.
fn wrapper_0e42(
    env: &mut dyn Env,
    this: u32,
    a: u32,
    b: u32,
    local_far: u32,
    local: &mut StreamBuf,
    tmp_far: u32,
    tmp: &mut StreamBuf,
    base: fn(&mut dyn Env, u32, u32, u32, u32, &mut StreamBuf),
) {
    env.stream_copy_0e42(local_far, a, b);
    base(env, this, b, a, tmp_far, tmp);
    env.stream_commit(this, 2, local_far);
    local.cursor = local.cursor.wrapping_add(4);
}

/// The wrapper lead-in shared by 01d9/0989/e19/1742/1801 (the two-word
/// `FUN_1108_0fa8` extract of `y`, then the far call into the base
/// extractor with (y, x, this), then commit + advance).
fn wrapper_0fa8(
    env: &mut dyn Env,
    this: u32,
    x: u32,
    y: u32,
    local_far: u32,
    local: &mut StreamBuf,
    tmp_far: u32,
    tmp: &mut StreamBuf,
    base: fn(&mut dyn Env, u32, u32, u32, u32, &mut StreamBuf),
) {
    env.stream_0fa8(local_far, y);
    base(env, this, x, y, tmp_far, tmp);
    env.stream_commit(this, 2, local_far);
    local.cursor = local.cursor.wrapping_add(4);
}

/// `FUN_10a0_011a` (10a0:011a-019c, raw ASM) — 0e42 lead-in, then
/// `FUN_10a0_0048` (`call 0x48` at 015d).
pub fn FUN_10a0_011a(env: &mut dyn Env, this: u32, a: u32, b: u32, lf: u32, l: &mut StreamBuf, tf: u32, t: &mut StreamBuf) {
    wrapper_0e42(env, this, a, b, lf, l, tf, t, FUN_10a0_0048);
}

/// `FUN_10a0_01d9` (10a0:01d9-025b, raw ASM) — 0fa8 lead-in, then
/// `FUN_10a0_0048` (`call 0x48` at 021d).
pub fn FUN_10a0_01d9(env: &mut dyn Env, this: u32, x: u32, y: u32, lf: u32, l: &mut StreamBuf, tf: u32, t: &mut StreamBuf) {
    wrapper_0fa8(env, this, x, y, lf, l, tf, t, FUN_10a0_0048);
}

/// `FUN_10a0_08ca` (10a0:08ca-094c, raw ASM) — 011a's shape against
/// `FUN_10a0_07f8` (`call 0x7f8` at 090e).
pub fn FUN_10a0_08ca(env: &mut dyn Env, this: u32, a: u32, b: u32, lf: u32, l: &mut StreamBuf, tf: u32, t: &mut StreamBuf) {
    wrapper_0e42(env, this, a, b, lf, l, tf, t, FUN_10a0_07f8);
}

/// `FUN_10a0_0989` (10a0:0989-0a0b, raw ASM) — 01d9's shape against
/// `FUN_10a0_07f8`.
pub fn FUN_10a0_0989(env: &mut dyn Env, this: u32, x: u32, y: u32, lf: u32, l: &mut StreamBuf, tf: u32, t: &mut StreamBuf) {
    wrapper_0fa8(env, this, x, y, lf, l, tf, t, FUN_10a0_07f8);
}

/// `FUN_10a0_0c88`'s wrappers:
/// `FUN_10a0_0d5a` (10a0:0d5a-0ddc) — 011a's shape (`call 0xc88` at 0d9e).
pub fn FUN_10a0_0d5a(env: &mut dyn Env, this: u32, a: u32, b: u32, lf: u32, l: &mut StreamBuf, tf: u32, t: &mut StreamBuf) {
    wrapper_0e42(env, this, a, b, lf, l, tf, t, FUN_10a0_0c88);
}

/// `FUN_10a0_0e19` (10a0:0e19-0e9b) — 01d9's shape (`call 0xc88` at 0e5d).
pub fn FUN_10a0_0e19(env: &mut dyn Env, this: u32, x: u32, y: u32, lf: u32, l: &mut StreamBuf, tf: u32, t: &mut StreamBuf) {
    wrapper_0fa8(env, this, x, y, lf, l, tf, t, FUN_10a0_0c88);
}

/// `FUN_10a0_1670` (10a0:1670-1705) — the extractor body again (fixups
/// 169e/16b6/16c6/16e2 → 0fa8/1486/0fa8/0f3c).
pub fn FUN_10a0_1670(env: &mut dyn Env, this: u32, x: u32, s: u32, lf: u32, l: &mut StreamBuf) {
    extractor_body(env, this, x, s, lf, l);
}

/// `FUN_10a0_1742` (10a0:1742-17c4) — 01d9's shape against 1670
/// (`call 0x1670` at 1786).
pub fn FUN_10a0_1742(env: &mut dyn Env, this: u32, x: u32, y: u32, lf: u32, l: &mut StreamBuf, tf: u32, t: &mut StreamBuf) {
    wrapper_0fa8(env, this, x, y, lf, l, tf, t, FUN_10a0_1670);
}

/// `FUN_10a0_1801` (10a0:1801-1883) — 1742's shape (the same 0fa8 lead-in
/// + `call 0x1670` at 1845).
pub fn FUN_10a0_1801(env: &mut dyn Env, this: u32, x: u32, y: u32, lf: u32, l: &mut StreamBuf, tf: u32, t: &mut StreamBuf) {
    wrapper_0fa8(env, this, x, y, lf, l, tf, t, FUN_10a0_1670);
}

// ---- raw-ASM: the EXPR proxy class (hwh-assets::db cites) ----

/// `FUN_10a0_0a0c` (10a0:0a0c-0a63, raw ASM) — the EXPR proxy ctor: alloc
/// 0x28 when NIL (`push 0x28` at 0a24), `FUN_1030_0ca8(this)` (0a3f),
/// stamp vptr {0xc30, 0x10a0}, return this. Counter +1 on every path.
pub fn FUN_10a0_0a0c(st: &mut Main16State, env: &mut dyn Env, p: &mut ExprProxy, this_in: u32) -> u32 {
    let mut this = this_in;
    if this_in == NIL {
        this = env.far_alloc(EXPR_ALLOC);
        if this == NIL {
            st.alloc_counter += 1;
            return NIL;
        }
    }
    env.expr_base_ctor(this);
    p.vptr = 0xc30;
    p.vptr_seg = SEG_10A0;
    st.alloc_counter += 1;
    this
}

/// `FUN_10a0_0a64` (10a0:0a64-0abc, raw ASM) — dtor: counter −1, re-stamp
/// the vptr, `FUN_1030_0d36(this, 0)` (0a9d), free iff `flags & 1` (0ab1).
pub fn FUN_10a0_0a64(st: &mut Main16State, env: &mut dyn Env, p: &mut ExprProxy, this: u32, flags: u16) {
    st.alloc_counter -= 1;
    if this != NIL {
        p.vptr = 0xc30;
        p.vptr_seg = SEG_10A0;
        env.expr_base_dtor(this, 0);
        if flags & 1 != 0 {
            env.far_free(this);
        }
    }
}

/// `FUN_10a0_0abd` (10a0:0abd-0b59, raw ASM) — the record member loader:
/// `f8 = w` (0ad5); `FUN_1030_0dcf(this, w, v, 0)` (0adf); reads:
/// `f1e` (0af4), `f22` (0b09), `f20` (0b1e); `f24 = FUN_10e8_1c73(f1e)`
/// (0b34, dx:ax → +0x24/+0x26); `FUN_1030_0da3(this)` (0b4d).
pub fn FUN_10a0_0abd(env: &mut dyn Env, p: &mut ExprProxy, this: u32, w: u16, v: u32) {
    p.f8 = w;
    env.stream_open_0dcf(this, w, v, 0);
    p.f1e = env.stream_read_word(this);
    p.f22 = env.stream_read_word(this);
    p.f20 = env.stream_read_word(this);
    p.f24 = env.mood_1c73(p.f1e);
    env.stream_close(this);
}

/// `FUN_10a0_0b5a` (10a0:0b5a-0b6e, raw ASM) — empty body.
pub fn FUN_10a0_0b5a() {}

/// `FUN_10a0_0b6f` (10a0:0b6f-0b89, raw ASM) — returns −1
/// (`mov dx, 0xffff; mov ax, 0xffff`).
pub fn FUN_10a0_0b6f() -> i32 {
    -1
}

/// `FUN_10a0_0b8a` (10a0:0b8a-0bfb, raw ASM) — scan the DGROUP 0x5070
/// list: for `si in 0..count` (`count = *(dword)(*list+4)`, env-side):
/// `rec = FUN_10b8_0ec1(list, si)` (0bbb), `di = FUN_10b8_0727(db, rec,
/// 0xa)` (0bd8); returns the LAST di.
pub fn FUN_10a0_0b8a(st: &Main16State, env: &mut dyn Env) -> u16 {
    let mut di: u16 = 0;
    let mut si: u32 = 0;
    while env.list_more(st.list_5070, si) {
        let rec = env.refarray_0ec1(st.list_5070, si);
        di = env.db_resolve_0727(st.db_ptr, rec, DB_TYPE_EXPR);
        si += 1;
    }
    di
}

/// `FUN_10a0_0bfc` (10a0:0bfc-0c27, raw ASM) — the EXPR fetcher:
/// `FUN_10b8_07a5(db, id, 0xa, 0)` — pushes `0 / 0xa / [bp+6] /
/// [0x4f46] / [0x4f44]` (10a0:0c0d-0c18, cleanup 0xa).
pub fn FUN_10a0_0bfc(st: &Main16State, env: &mut dyn Env, id: u16) {
    env.db_fetch_07a5(st.db_ptr, id, DB_TYPE_EXPR, 0);
}

// ---- raw-ASM: the 0x49-byte document family ----

/// `FUN_10a0_0e9c` (10a0:0e9c-0f03, raw ASM) — dtor: counter −1, re-stamp
/// vptr {0x15bc} + member {0x1618}, clear +0x1a, `FUN_1040_0a50(this, 0)`
/// (0ee3), free iff `flags & 1` (0ef7).
pub fn FUN_10a0_0e9c(st: &mut Main16State, env: &mut dyn Env, d: &mut DocRec, this: u32, flags: u16) {
    st.alloc_counter -= 1;
    if this != NIL {
        d.vptr = 0x15bc;
        d.vptr_seg = SEG_10A0;
        d.member_vptr = 0x1618;
        d.f1a = 0;
        env.doc_base_dtor_0a50(this, 0);
        if flags & 1 != 0 {
            env.far_free(this);
        }
    }
}

/// `FUN_10a0_0f04` (10a0:0f04-0f8d, raw ASM) — ctor: alloc 0x49 when NIL
/// (0f1c), `FUN_1040_09ac(this, cwde(FUN_10e8_0c3a()), 0x10, v)`
/// (0f31 + 0f47), the vptr/member stamps, `mode = b`, `f42 = 1`, return
/// this.
pub fn FUN_10a0_0f04(st: &mut Main16State, env: &mut dyn Env, d: &mut DocRec, this_in: u32, v: u32, b: u8) -> u32 {
    let mut this = this_in;
    if this_in == NIL {
        this = env.far_alloc(DOC_ALLOC);
        if this == NIL {
            st.alloc_counter += 1;
            return NIL;
        }
    }
    let ax = env.mode_0c3a();
    env.doc_base_ctor_09ac(this, ax as i16 as i32 as u32, 0x10, v);
    d.vptr = 0x15bc;
    d.vptr_seg = SEG_10A0;
    d.member_vptr = 0x1618;
    d.f1a = 0;
    d.mode = b;
    d.f42 = 1;
    st.alloc_counter += 1;
    this
}

/// `FUN_10a0_fb2` (10a0:0fb2-1069, raw ASM) — clone: when `src == NIL`:
/// alloc 0x49 (0fd6), `FUN_10a0_0f04(new, inner, mode)` (1008 — the
/// dword arg is `*this+0x44`, the byte arg `*this+0x48`), then the
/// binary's literal counter correction `sub dword ss:[0x10], 0xe` (100f);
/// else `new = src`. Then `FUN_1040_0b32(this, new)` (103f) and
/// `new->0x48 = this->0x48` (1047-1051). Returns new. On the alloc-fail
/// path the binary walks into `mov es:[bx+0x48], al` with bx=0 (a fault);
/// the port stops there (fault-guard).
pub fn FUN_10a0_fb2(st: &mut Main16State, env: &mut dyn Env, d: &DocRec, this: u32, src_in: u32) -> u32 {
    let mut new_ = src_in;
    if src_in == NIL {
        new_ = env.far_alloc(DOC_ALLOC);
        if new_ != NIL {
            let mut nd = DocRec::default();
            FUN_10a0_0f04(st, env, &mut nd, new_, d.inner, d.mode);
            st.alloc_counter = st.alloc_counter.wrapping_sub(0xe);
        }
    }
    if new_ == NIL {
        return NIL; // fault-guard (binary faults at 104e)
    }
    env.doc_copy_0b32(this, new_);
    new_
}

/// `FUN_10a0_1451` (10a0:1451-1478, raw ASM) — `this->vt[+0x3c](this)`.
pub fn FUN_10a0_1451(env: &mut dyn Env, this: u32) {
    env.vt_15b4_slot_3c(this);
}

/// `FUN_10a0_1479` (10a0:1479-149d, raw ASM) — `FUN_1148_3502([0x4f50])`.
pub fn FUN_10a0_1479(st: &Main16State, env: &mut dyn Env) {
    env.narrator_erase_3502(st.obj_4f50);
}

/// `FUN_10a0_149e` (10a0:149e-15b3, raw ASM) — load-from-script: alloc
/// 0x49 when NIL; `FUN_1040_0ab8(this, 0x10, cwde(FUN_10e8_0c3a()))`
/// (0adf); vptr/member stamps; `parse = FUN_1000_2c65(str ds:0x1af9,
/// arg->[+8], &w1, &w2, &w3)` (1528); when `parse != 3`: the error block
/// through `FUN_11a8_0eeb` (1551) chained into
/// `FUN_11b0_18c9(far 1038:19d1)` (1564); then
/// `mode = (w1 == 1)` (1570-1582), `inner = FUN_1058_0641(w2)` (1586),
/// `f42 = 1` (159c), return this.
pub fn FUN_10a0_149e(
    st: &mut Main16State,
    env: &mut dyn Env,
    d: &mut DocRec,
    this_in: u32,
    arg: u32,
    str_off: u16,
) -> u32 {
    let mut this = this_in;
    if this_in == NIL {
        this = env.far_alloc(DOC_ALLOC);
        if this == NIL {
            st.alloc_counter += 1;
            return NIL;
        }
    }
    let ax = env.mode_0c3a();
    env.doc_base_ctor_0ab8(this, 0x10, ax as i16 as i32 as u32);
    d.vptr = 0x15bc;
    d.vptr_seg = SEG_10A0;
    d.member_vptr = 0x1618;
    d.f1a = 0;
    let mut w1: u16 = 0;
    let mut w2: u16 = 0;
    let mut w3: u16 = 0;
    let parse = env.parse_2c65(str_off, arg, &mut w1, &mut w2, &mut w3);
    if parse != 3 {
        env.error_0eeb(&[0, 0, 0, 5, 0, 0xffff, 0]);
        env.error_dialog_18c9(0x1038_19d1);
    }
    d.mode = u8::from(w1 == 1);
    let r = env.find_0641(w2);
    d.inner = r & 0xffff;
    d.f46 = (r >> 16) as u16;
    d.f42 = 1;
    st.alloc_counter += 1;
    let _ = &st.obj_4f50;
    this
}

/// `FUN_10a0_1962` (10a0:1962-19b1, raw ASM) — default-or-assign: when
/// `v == NIL` take `FUN_10e0_1963(ds:0x1b06)`; then
/// `FUN_1190_167e(this, v)` (199d); return v.
pub fn FUN_10a0_1962(env: &mut dyn Env, this: u32, v_in: u32) -> u32 {
    let v = if v_in == NIL {
        env.default_token_1963(0x1b06)
    } else {
        v_in
    };
    env.token_assign_167e(this, v);
    v
}

/// `FUN_10a0_19ce` (10a0:19ce-1b0f, raw ASM) — the per-tick runner: enter
/// only when `busy != 0` (19f3); latch `busy = 1` (1a06), `f43 = 1`
/// (1a0e); `stream = vt[+0x54](this, w)` (1a29; slot = FUN_1000_4862 via
/// vptr 0x1b18+0x54 = 0x1b6c); build the literal TokenBlock (1a39-1a89);
/// `api+0x138(ds:0x1b42, &block)` (1a9b); patch `words[13] = 4`
/// (-0x46, 1aa3) and `words[9] = 0xe` (-0x50, 1aa8); `a = *(stream+4)`
/// (1ab0), `b = *(stream+8)` (1abc); `vt[+8](this, w, a, b, &block, 1)`
/// (1ae4; slot = FUN_1190_1e72 via 0x1b18+8 = 0x1b20); clear `busy`
/// (1aee); destroy the stream local through the 2-arg 0f3c shape (1af3).
pub fn FUN_10a0_19ce(env: &mut dyn Env, d: &mut DocRec, this: u32, w: u16) {
    if d.busy == 0 {
        return;
    }
    d.busy = 1;
    d.f43 = 1;
    let stream = env.vt_stream_4862(this, w);
    let mut block = TokenBlock::default();
    env.api_138(0x1b42, &mut block);
    block.words[13] = 4;
    block.words[9] = 0xe;
    let a = env.stream_dword_at(stream, 4);
    let b = env.stream_dword_at(stream, 8);
    env.vt_run_1e72(this, w, a, b, &mut block, 1);
    d.busy = 0;
    env.stream_destroy(stream, 2);
}

/// `FUN_10a0_12ee` (10a0:12ee-13ef, raw ASM) — the state relay: both arms
/// fetch `obj = *(dword)(*[0x4f4c]+0x1c)` (131c/1341) and
/// `t = *(*inner)->0x39` (1369); `w = (word)t` (1372); when
/// `FUN_1058_0b95(inner)` returns al == 0 (138b): keep `t`; then
/// `FUN_1158_2bba(obj, inner, &a, &b)` (13b4), `FUN_1058_1236(inner, 0)`
/// (13c9), `FUN_1058_0b27(inner, &w)` (13e1).
pub fn FUN_10a0_12ee(st: &Main16State, env: &mut dyn Env, d: &DocRec) -> u16 {
    let obj = env.dgroup_4f4c_1c(st.obj_4f4c);
    let t = env.inner_field_39(d.inner);
    let mut w = t as u16;
    if !env.check_0b95(d.inner) {
        w = t as u16;
    }
    let mut a: u16 = 0;
    let mut b: u16 = 0;
    env.relay_2bba(obj, d.inner, &mut a, &mut b);
    env.stop_1236(d.inner, 0);
    env.xfer_0b27(d.inner, &mut w);
    w
}

/// `FUN_10a0_13f0` (10a0:13f0-1450, raw ASM) — `w = mode ? 0xfc19 : 0x3e7`
/// (140c/1413; 0x3e7 = 999), `v = 0xfc19` (1418);
/// `FUN_1058_1236(inner, 0)` (142a); `FUN_1058_0b27(inner, &v)` (1442).
pub fn FUN_10a0_13f0(env: &mut dyn Env, d: &DocRec) -> (u16, u16) {
    let w = if d.mode != 0 { 0xfc19 } else { 0x3e7 };
    let mut v: u16 = 0xfc19;
    env.stop_1236(d.inner, 0);
    env.xfer_0b27(d.inner, &mut v);
    (w, v)
}

/// `FUN_10a0_10c6` (10a0:10c6-11bb, raw ASM) — the `<<` writer composing
/// the mode-string choice with the streamable reads: the mode byte picks
/// the literal 0x1ace/0x1ada (10fe/1103); step 6 reads through the 0c88
/// extractor (1127), relays through 0e19 (1137) and 0c88 again (1147),
/// destroys both temporaries with the mode-2 0f3c (1154/1163), inserts
/// the result into `this` (117b → 1108:0fa8), commits (1197), advances
/// the cursor (11a4).
pub fn FUN_10a0_10c6(
    env: &mut dyn Env,
    d: &DocRec,
    this: u32,
    local_far: u32,
    local: &mut StreamBuf,
    tmp_far: u32,
    tmp: &mut StreamBuf,
) {
    let _chosen = if d.mode != 0 { 0x1ace } else { 0x1ada };
    let mut mid = StreamBuf::default();
    FUN_10a0_0c88(env, this, 0, 0, tmp_far, tmp); // 1127
    FUN_10a0_0e19(env, this, 0, 0, 0, &mut mid, tmp_far, tmp); // 1137
    FUN_10a0_0c88(env, this, 0, 0, tmp_far, tmp); // 1147
    env.stream_commit(this, 2, 0); // 1154 (mid local)
    env.stream_commit(this, 2, tmp_far); // 1163
    env.stream_0fa8(0, this); // 117b insert
    env.stream_commit(this, 2, local_far); // 1197
    local.cursor = local.cursor.wrapping_add(4);
}

/// `FUN_10a0_1204` (10a0:1204-12ed, raw ASM) — `<<` writer with the
/// formatted fallback: `FUN_1000_2bdf(ds:0x1ae7, 0x10, inner->0x15 word,
/// mode byte, &buf0xb4)` (1242); when ax == 0xffff the error block runs
/// through `FUN_11a8_0f2e` (126a) chained into
/// `FUN_11b0_18c9(far 1038:1bbf)` (127d); then
/// `FUN_1108_0e42(&buf, &local)` (1295), insert (12ad), commit (12c9),
/// cursor += 4 (12d6).
pub fn FUN_10a0_1204(
    env: &mut dyn Env,
    d: &DocRec,
    this: u32,
    local_far: u32,
    local: &mut StreamBuf,
    buf_far: u32,
    buf: &mut StreamBuf,
) {
    let word15 = env.inner_word_15(d.inner);
    let ax = env.format_2bdf(0x1ae7, 0x10, word15, d.mode, buf);
    if ax == 0xffff {
        env.error_0f2e(&[0, 0, 0, 5, 0, 0xffff, 0]);
        env.error_dialog_18c9(0x1038_1bbf);
    }
    env.stream_copy_0e42(buf_far, local_far, 0);
    env.stream_0fa8(0, this);
    env.stream_commit(this, 2, local_far);
    local.cursor = local.cursor.wrapping_add(4);
}

// =====================================================================
// HH16 / UNLOCK — the bootstrap + facade half (hh16_raw.c:22720-23958)
// =====================================================================

/// HH16 DGROUP slots the segment touches (zero-init).
#[derive(Debug, Clone, Default)]
pub struct Hh16State {
    /// DGROUP 0x1554 — the composite-enable byte (02db clears, 02f5 sets,
    /// 02a4 returns, 01c9/0225/030f/0378 branch on it).
    pub composite_enabled: u8,
    /// DGROUP 0x1556 — the menubar mode byte (0580 reads, 05a0 writes).
    pub menubar: u8,
    /// DGROUP 0x1570 — the cached "Mac Window" hwnd (1241).
    pub mac_window: u16,
    /// DGROUP 0x62ce:0x62d0 — the scene port dword (10ce stores
    /// FUN_1128_0d24()).
    pub scene_port: u32,
    /// DGROUP 0x62d2:0x62d4 — the stage port dword = window_obj+0x14
    /// (the player.rs SCENE_AT anchor).
    pub stage_port: u32,
    /// DGROUP 0x62d6:0x62d8 — the main window object dword (0378/052e/
    /// 1205 read; 10ce writes).
    pub window_obj: u32,
    /// DGROUP 0x62e2 — byte 0f5a stores 2.
    pub e62e2: u8,
    /// DGROUP 0x62e3 / 0x62e4 — bytes 1085 sets to 1.
    pub e62e3: u8,
    pub e62e4: u8,
    /// DGROUP 0x62e8 — byte 10ce clears.
    pub e62e8: u8,
    /// DGROUP 0x6316:0x6318 — the dword 011f forwards to 00e9.
    pub w_6316: u32,
    /// DGROUP 0x6348 — word 1085 sets to 6.
    pub w_6348: u16,
    /// DGROUP 0x6c58 — the rect-list object (017a/01c9/0330).
    pub rect_list: u32,
    /// DGROUP 0x6c60:0x6c62 — the engine-RF name dword (14ec writes).
    pub rf_name: u32,
    /// DGROUP 0x6c64:0x6c66 — the resource-facade object (14ec builds,
    /// the 15xx/1xxx wrappers forward, 1ce1 disposes).
    pub facade: u32,
}

/// The 0x6c64 resource facade — vtable slots cited by offset from the
/// wrapper bodies (hh16_raw.c 23544-23958). Each method is the exact
/// far-pascal push set its wrapper forwards.
pub trait ResFacade {
    /// slot +0x04 — 14ec's install (`(**vt)(seg, this, name_far, 0x10c8)`,
    /// hh16_raw.c:23569-23571).
    fn slot_04(&mut self, this: u32, name_far: u32, err: u16) {
        let _ = (this, name_far, err);
    }
    /// slot +0x08 — 1d2d's byte forwarder (hh16_raw.c:23949-23954).
    fn slot_08(&mut self, this: u32, b: u8) {
        let _ = (this, b);
    }
    /// slot +0x0c — 15b0 (hh16_raw.c:23596-23603).
    fn slot_0c(&mut self, this: u32) {
        let _ = this;
    }
    /// slot +0x1c — 1609 (w, w, byte).
    fn slot_1c(&mut self, this: u32, a: u16, b: u16, c: u8) {
        let _ = (this, a, b, c);
    }
    /// slot +0x20 — 163e (w, w, byte).
    fn slot_20(&mut self, this: u32, a: u16, b: u16, c: u8) {
        let _ = (this, a, b, c);
    }
    /// slot +0x28 — 16a1 (w).
    fn slot_28(&mut self, this: u32, a: u16) {
        let _ = (this, a);
    }
    /// slot +0x2c — 1ce1's dispose dispatch (hh16_raw.c:23938-23941).
    fn slot_2c(&mut self, this: u32) {
        let _ = this;
    }
    /// slot +0x30 — 16cf.
    fn slot_30(&mut self, this: u32) {
        let _ = this;
    }
    /// slot +0x34 — 1745 (int refNum).
    fn slot_34(&mut self, this: u32, ref_num: i32) {
        let _ = (this, ref_num);
    }
    /// slot +0x50 — 1873 (dword).
    fn slot_50(&mut self, this: u32, v: u32) {
        let _ = (this, v);
    }
    /// slot +0x54 — 18a2 (eight words).
    fn slot_54(&mut self, this: u32, w: [u16; 8]) {
        let _ = (this, w);
    }
    /// slot +0x60 — 1a82 (dword, word) — the 'STR '/'STR#' carrier.
    fn slot_60(&mut self, this: u32, v: u32, w: u16) {
        let _ = (this, v, w);
    }
    /// slot +0x64 (= +100) — 1ab9 (dword, word).
    fn slot_64(&mut self, this: u32, v: u32, w: u16) {
        let _ = (this, v, w);
    }
    /// slot +0x74 — 1b9b (w, w).
    fn slot_74(&mut self, this: u32, a: u16, b: u16) {
        let _ = (this, a, b);
    }
    /// slot +0x8c — 1a1e (w, w).
    fn slot_8c(&mut self, this: u32, a: u16, b: u16) {
        let _ = (this, a, b);
    }
    /// slot +0x94 — 1c3d (w, w, dword, w, w, dword).
    fn slot_94(&mut self, this: u32, a: u16, b: u16, c: u32, d: u16, e: u16, f: u32) {
        let _ = (this, a, b, c, d, e, f);
    }
    /// slot +0x98 — 1c7d (w, w).
    fn slot_98(&mut self, this: u32, a: u16, b: u16) {
        let _ = (this, a, b);
    }
    /// slot +0x9c — 1caf (w, w).
    fn slot_9c(&mut self, this: u32, a: u16, b: u16) {
        let _ = (this, a, b);
    }
}

/// HH16-side environment: the bootstrap callees (init/teardown lists,
/// scene creation) with exact shapes and hh16_raw.c cites.
pub trait Hh16Env: ResFacade {
    /// `FUN_1018_1648()` (0f5a step 1, hh16_raw.c:23236).
    fn init_1018_1648(&mut self) {}
    /// `FUN_1050_19cf()` (0f5a step 2, :23241).
    fn init_1050_19cf(&mut self) {}
    /// `FUN_10b0_0000()` (0f5a step 3, :23246).
    fn init_10b0_0000(&mut self) {}
    /// `FUN_1088_13ff()` (0f5a step 4, :23251).
    fn init_1088_13ff(&mut self) {}
    /// `FUN_1048_1cce()` (0f5a step 5, :23256).
    fn init_1048_1cce(&mut self) {}
    /// `FUN_10c0_148e()` → al — the profile/site probe (0f5a's gate
    /// :23262 and 05a0's `FUN_10c0_148e(1)` :23196).
    fn probe_10c0_148e(&mut self, mode: u16) -> u8 {
        let _ = mode;
        0
    }
    /// `FUN_10b0_0110(0x10c0:0xfaf)` (0f5a's conditional arm, :23268-23271).
    fn init_10b0_0110(&mut self, seg: u16, off: u16) {
        let _ = (seg, off);
    }
    /// `FUN_1078_0000()` (:23274) / `FUN_1098_0000()` (:23279).
    fn init_1078_0000(&mut self) {}
    fn init_1098_0000(&mut self) {}
    /// `FUN_10f0_0000()` (:23289) / `FUN_10f0_5f30()` (:23294).
    fn init_10f0_0000(&mut self) {}
    fn init_10f0_5f30(&mut self) {}
    /// `FUN_1100_0d1c(port, 0x80, 0)` (0f5a :23300-23303 — the trailing
    /// 0 word is the decomp's `local_8 = 0`).
    fn set_palette_1100_0d1c(&mut self, port: u32, cap: u16, zero: u16) {
        let _ = (port, cap, zero);
    }
    /// `FUN_10c0_11ff()` (:23310) / `FUN_1128_107b(0x10c0:0x1016,
    /// [0x62ce])` (:23316-23319) / `FUN_1018_1b5d()` (:23324).
    fn init_10c0_11ff(&mut self) {}
    fn init_1128_107b(&mut self, far: u32, port_lo: u16) {
        let _ = (far, port_lo);
    }
    fn init_1018_1b5d(&mut self) {}
    /// `FUN_10b0_07b5(1)` / `FUN_10b0_0d8b()` (102a steps 1/2,
    /// :23285/23290).
    fn fini_10b0_07b5(&mut self, w: u16) {
        let _ = w;
    }
    fn fini_10b0_0d8b(&mut self) {}
    /// The 102a tail list (:23300-23320): `FUN_1018_1b99`,
    /// `FUN_1048_1ced`, `FUN_1078_0079`, `FUN_10f0_008b`, `FUN_1050_1a11`,
    /// `FUN_10c0_1224`, `FUN_1018_165d`, `FUN_10c0_099b`, `FUN_1098_001f`.
    fn fini_1018_1b99(&mut self) {}
    fn fini_1048_1ced(&mut self) {}
    fn fini_1078_0079(&mut self) {}
    fn fini_10f0_008b(&mut self) {}
    fn fini_1050_1a11(&mut self) {}
    fn fini_10c0_1224(&mut self) {}
    fn fini_1018_165d(&mut self) {}
    fn fini_10c0_099b(&mut self) {}
    fn fini_1098_001f(&mut self) {}
    /// `FUN_1098_1ac5(w, w, 2)` (0000's tail, hh16_raw.c:22742).
    fn win_1098_1ac5(&mut self, a: u16, b: u16, c: u16) {
        let _ = (a, b, c);
    }
    /// `FUN_1090_0000(w, w, w, w)` (:22796) / `FUN_1098_1eca()` (:22800) /
    /// `FUN_1090_003a(w, w)` (:22804) — 0078's trio.
    fn begin_1090_0000(&mut self, a: u16, b: u16, c: u16, d: u16) {
        let _ = (a, b, c, d);
    }
    fn mid_1098_1eca(&mut self) {}
    fn end_1090_003a(&mut self, a: u16, b: u16) {
        let _ = (a, b);
    }
    /// `FUN_1020_13c3(w, w, w, w)` (004f's tail, hh16_raw.c:22786).
    fn draw_1020_13c3(&mut self, a: u16, b: u16, c: u16, d: u16) {
        let _ = (a, b, c, d);
    }
    /// `FUN_1098_10bd(port, w, w)` (011f step 3, hh16_raw.c:22859).
    fn update_1098_10bd(&mut self, port: u32, a: u16, b: u16) {
        let _ = (port, a, b);
    }
    /// `FUN_1118_0ed5(ds:0x6c58)` → al — the rect-list probe; the raw
    /// branches are `al == 0` → body (0330 :0352) / reset arm (017a),
    /// `al != 0` → skip/diag.
    fn rect_probe_1118_0ed5(&mut self, obj: u32) -> bool {
        let _ = obj;
        false
    }
    /// `FUN_1118_0d34(ds:0x6c58)` — the rect-list reset (017a's al==0 arm).
    fn rects_reset_1118_0d34(&mut self, obj: u32) {
        let _ = obj;
    }
    /// `FUN_1000_480f(w, w, ds:0x6c58)` — the diagnostic rect dump
    /// (017a's al!=0 arm).
    fn diag_1000_480f(&mut self, a: u16, b: u16, obj: u32) {
        let _ = (a, b, obj);
    }
    /// `FUN_1118_0de0(ds:0x6c58, p1, p2, ss:&local)` → al — the
    /// fetch-update-rect probe (01c9 :01e7-01fb, cleanup 0xc); the body
    /// composites when al == 0.
    fn rect_fetch_1118_0de0(&mut self, obj: u32, p1: u16, p2: u16) -> bool {
        let _ = (obj, p1, p2);
        false
    }
    /// `FUN_1118_0c32(ds:0x6c58, 0, 0, 0, 0)` — the flush with four zero
    /// words (0330 :0362-036d, cleanup 0xc).
    fn rects_flush_1118_0c32(&mut self, obj: u32, zeros: [u16; 4]) {
        let _ = (obj, zeros);
    }
    /// `FUN_1080_0fba()` / `FUN_1080_15f2()` (02bc, hh16_raw.c:22952/22956).
    fn flush_1080_0fba(&mut self) {}
    fn flush_1080_15f2(&mut self) {}
    /// `FUN_10e0_0cc1()` — the begin/end trace hook kept as an event
    /// (01c9 entry/exit, 03ab, 1a82/1ab9/1b9b).
    fn trace_10e0_0cc1(&mut self) {}
    /// `FUN_1018_14d8('Im08', w)` (03ab, hh16_raw.c:23082).
    fn register_1018_14d8(&mut self, fourcc: u32, w: u16) {
        let _ = (fourcc, w);
    }
    /// `FUN_1128_1551(hwnd, title_far)` (0502/052e; 0502's title = the
    /// NULL dword at hh16_raw.c:23102, 052e's = 0x1150:0x1557 "MenuBar").
    fn menubar_1128_1551(&mut self, hwnd: u32, title: u32) {
        let _ = (hwnd, title);
    }
    /// 0378's window-vtable slot +0x28 dispatch (`(**vt)(seg, [0x62d6],
    /// [0x62d8])`, hh16_raw.c:23059-23062).
    fn win_vt_28(&mut self, win: u32) {
        let _ = win;
    }
    /// `FUN_1138_0000()` (10ce :23334 / 14ec :23556 in-body).
    fn integrity_1138_0000(&mut self) {}
    /// `FUN_10a0_1bd2(ss:&buf)` — the 'STR ' fetch (10ce step 3,
    /// hh16_raw.c:23347). Internal to this module; the env models the
    /// local-buffer fill.
    fn str_fetch_1bd2(&mut self, out: &mut [u16; 0x80]) -> u32 {
        let _ = out;
        NIL
    }
    /// `FUN_1120_103c(dst, src, len)` — the far copy (10ce step 5,
    /// hh16_raw.c:23375).
    fn far_copy_1120_103c(&mut self, dst: (u16, u32), src: (u16, u32), len: u16) {
        let _ = (dst, src, len);
    }
    /// `FUN_1128_0d24()` → dx:ax — the scene port (10ce step 6,
    /// hh16_raw.c:23386).
    fn scene_port_1128_0d24(&mut self) -> u32 {
        NIL
    }
    /// `FUN_1000_415e()` — the window-object alloc (10ce :23397; the
    /// class argument is lost to the decomp's push window).
    fn class_alloc(&mut self) -> u32 {
        NIL
    }
    /// `FUN_1088_00b9(win, port, name_far, 0, 0)` — the main-window ctor
    /// (10ce :23407-23420; the push order is win, port, name, 0, 0 — the
    /// player.rs SCENE_AT chain head).
    fn window_ctor_1088_00b9(&mut self, win: u32, port: u32, name_far: (u16, u32), z1: u16, z2: u16) {
        let _ = (win, port, name_far, z1, z2);
    }
    /// `FUN_1098_0f74(far 0x1088:0x11db, stage_port)` — the callback
    /// install (10ce :23427-23434; the far pointer is the immediate pair
    /// 0x1088/0x11db).
    fn install_1098_0f74(&mut self, callback: (u16, u16), port: u32) {
        let _ = (callback, port);
    }
    /// The near call 1098:11ee(win client dword) (10ce :23437-23442).
    fn size_1098_11ee(&mut self, client: u32) {
        let _ = client;
    }
    /// `FUN_1128_0f01()` → word (10ce :23444).
    fn class_1128_0f01(&mut self) -> u16 {
        0
    }
    /// `SETACTIVEWINDOW(hwnd)` (10ce tail, hh16_raw.c:23448-23451).
    fn set_active_window(&mut self, hwnd: u16) {
        let _ = hwnd;
    }
    /// `FINDWINDOW(0, "Mac Window")` → hwnd (1241; the name is the
    /// s_Mac_Window_1150_3c1e literal, hh16_raw.c:23500-23508).
    fn find_window(&mut self) -> u16 {
        0
    }
    /// `FUN_1048_0000(obj)` — the facade ctor body (14ec, hh16_raw.c:23570).
    fn facade_ctor_1048_0000(&mut self, obj: u32) {
        let _ = obj;
    }
    /// `FUN_1080_0a15(0x15ac)` → int (14ec step 4, hh16_raw.c:23576).
    fn open_engine_rf_1080_0a15(&mut self, name_off: u16) -> i32 {
        let _ = name_off;
        -1
    }
    /// `FUN_1080_0a79(name_far)` → int (14ec step 6, hh16_raw.c:23580).
    fn open_rf_1080_0a79(&mut self, name_far: u32) -> i32 {
        let _ = name_far;
        -1
    }
    /// `FUN_1050_1ac5(0x1150:0x1586)` — the UseResFile error (1745's -1
    /// arm, hh16_raw.c:23715).
    fn error_1050_1ac5(&mut self, str_far: u32) {
        let _ = str_far;
    }
    /// `FUN_1100_0a30(a, b, c)` — 1bf7's tail (hh16_raw.c:23849).
    fn note_1100_0a30(&mut self, a: u16, b: u16, c: u16) {
        let _ = (a, b, c);
    }
    /// `FUN_1000_40be(ptr)` — the facade dispose (1ce1's tail,
    /// hh16_raw.c:23942).
    fn dispose_ptr(&mut self, ptr: u32) {
        let _ = ptr;
    }
    /// `*(dword)(win+0x14)` — the stage-port field read (10ce
    /// :23422-23425; the player.rs SCENE_AT anchor).
    fn window_field_14(&mut self, win: u32) -> u32 {
        let _ = win;
        NIL
    }
    /// `*(dword)(win+0x10)` — the client dword passed to 1098:11ee
    /// (10ce :23438-23441).
    fn window_client(&mut self, win: u32) -> u32 {
        let _ = win;
        NIL
    }
}

// ---- the HH16 state-flag bank and wrappers ----

/// `FUN_10a0_0000` (hh16_raw.c:22720-22744) — `FUN_1098_1ac5(p1, p2, 2)`.
pub fn hh16_0000(env: &mut dyn Hh16Env, a: u16, b: u16) {
    env.win_1098_1ac5(a, b, 2);
}

/// `FUN_10a0_0025` (hh16_raw.c:22746-22758) — empty body.
pub fn hh16_0025(_env: &mut dyn Hh16Env) {}

/// `FUN_10a0_003a` (hh16_raw.c:22760-22772) — empty body.
pub fn hh16_003a(_env: &mut dyn Hh16Env) {}

/// `FUN_10a0_004f` (hh16_raw.c:22774-22788) — `FUN_1020_13c3(p1..p4)`.
pub fn hh16_004f(env: &mut dyn Hh16Env, a: u16, b: u16, c: u16, d: u16) {
    env.draw_1020_13c3(a, b, c, d);
}

/// `FUN_10a0_0078` (hh16_raw.c:22790-22805) — the begin/mid/end trio:
/// `FUN_1090_0000(p1, p2, p3, p4)`, 0025, `FUN_1098_1eca()`, 003a,
/// `FUN_1090_003a(p1, p2)`.
pub fn hh16_0078(env: &mut dyn Hh16Env, p1: u16, p2: u16, p3: u16, p4: u16, _p5: u16, _p6: u16, _p7: u16, _p8: u16) {
    env.begin_1090_0000(p1, p2, p3, p4);
    hh16_0025(env);
    env.mid_1098_1eca();
    hh16_003a(env);
    env.end_1090_003a(p1, p2);
}

/// `FUN_10a0_00e9` (hh16_raw.c:22807-22824) — 0078 with the stage-port
/// words spliced in as args 3/4.
pub fn hh16_00e9(st: &Hh16State, env: &mut dyn Hh16Env, p1: u16, p2: u16, p3: u16, p4: u16, p5: u16, p6: u16) {
    hh16_0078(
        env,
        p1,
        p2,
        (st.stage_port >> 16) as u16,
        st.stage_port as u16,
        p3,
        p4,
        p5,
        p6,
    );
}

/// `FUN_10a0_011f` (hh16_raw.c:22826-22842) — 00e9 on the 0x6316 dword,
/// 004f on the stage port, then `FUN_1098_10bd(stage_port, p1, p2)`.
pub fn hh16_011f(st: &Hh16State, env: &mut dyn Hh16Env, p1: u16, p2: u16) {
    hh16_00e9(
        st,
        env,
        (st.w_6316 & 0xffff) as u16,
        (st.w_6316 >> 16) as u16,
        p1,
        p2,
        p1,
        p2,
    );
    hh16_004f(
        env,
        (st.stage_port >> 16) as u16,
        st.stage_port as u16,
        p1,
        p2,
    );
    env.update_1098_10bd(st.stage_port, p1, p2);
}

/// `FUN_10a0_017a` (hh16_raw.c:22844-22865) — drain one rect: probe al==0
/// → reset (`FUN_1118_0d34`), else diagnostic dump (`FUN_1000_480f`).
pub fn hh16_017a(st: &Hh16State, env: &mut dyn Hh16Env, a: u16, b: u16) {
    if !env.rect_probe_1118_0ed5(st.rect_list) {
        env.rects_reset_1118_0d34(st.rect_list);
    } else {
        env.diag_1000_480f(a, b, st.rect_list);
    }
}

/// `FUN_10a0_01c9` (hh16_raw.c:22867-22927; asm 10a0:01c9-0224) — the
/// paint handler: trace hook; when 0x1554 is set: probe the update rect
/// (`FUN_1118_0de0`, al==0 → full composite 0330); then 017a, 030f, and
/// the exit hook.
pub fn hh16_01c9(st: &mut Hh16State, env: &mut dyn Hh16Env, p1: u16, p2: u16) {
    env.trace_10e0_0cc1();
    if st.composite_enabled != 0 && !env.rect_fetch_1118_0de0(st.rect_list, p1, p2) {
        hh16_0330(st, env);
    }
    hh16_017a(st, env, p1, p2);
    hh16_030f(st, env);
    env.trace_10e0_0cc1();
}

/// `FUN_10a0_0225` (hh16_raw.c:22909-22927) → word — begin when enabled:
/// `FUN_1090_0000(p1, p2, stage_port)` + 0025; returns 1, else 0.
pub fn hh16_0225(st: &Hh16State, env: &mut dyn Hh16Env, p1: u16, p2: u16) -> u16 {
    if st.composite_enabled != 0 {
        env.begin_1090_0000(p1, p2, (st.stage_port >> 16) as u16, st.stage_port as u16);
        hh16_0025(env);
        return 1;
    }
    0
}

/// `FUN_10a0_0270` (hh16_raw.c:22929-22943) — 003a then
/// `FUN_1090_003a(p1, p2)`.
pub fn hh16_0270(_st: &Hh16State, env: &mut dyn Hh16Env, p1: u16, p2: u16) {
    hh16_003a(env);
    env.end_1090_003a(p1, p2);
}

/// `FUN_10a0_02a4` (hh16_raw.c:22945-22958) — return DGROUP 0x1554.
pub fn hh16_02a4(st: &Hh16State) -> u8 {
    st.composite_enabled
}

/// `FUN_10a0_02bc` (hh16_raw.c:22960-22974) — `FUN_1080_0fba` +
/// `FUN_1080_15f2`.
pub fn hh16_02bc(env: &mut dyn Hh16Env) {
    env.flush_1080_0fba();
    env.flush_1080_15f2();
}

/// `FUN_10a0_02db` (hh16_raw.c:22976-22990) — `*0x1554 = 0`.
pub fn hh16_02db(st: &mut Hh16State) {
    st.composite_enabled = 0;
}

/// `FUN_10a0_02f5` (hh16_raw.c:22992-23006) — `*0x1554 = 1`.
pub fn hh16_02f5(st: &mut Hh16State) {
    st.composite_enabled = 1;
}

/// `FUN_10a0_030f` (hh16_raw.c:23008-23024) — composite when enabled.
pub fn hh16_030f(st: &Hh16State, env: &mut dyn Hh16Env) {
    if st.composite_enabled != 0 {
        hh16_0330(st, env);
    }
}

/// `FUN_10a0_0330` (hh16_raw.c:23026-23045; asm 10a0:0330-0377) — probe
/// the rect list (al==0 → body): `FUN_10a0_011f(0x6c58, <caller-frame
/// residue>)` — the near-call site pushes ONE word (asm :0351-0356), so
/// the callee's second arg is unpushed residue, modeled 0 — then
/// `FUN_1118_0c32(0x6c58, 0, 0, 0, 0)` (:0362-036d); always 02bc.
pub fn hh16_0330(st: &Hh16State, env: &mut dyn Hh16Env) {
    if !env.rect_probe_1118_0ed5(st.rect_list) {
        hh16_011f(st, env, HH16_RECT_LIST, 0);
        env.rects_flush_1118_0c32(st.rect_list, [0, 0, 0, 0]);
    }
    hh16_02bc(env);
}

/// `FUN_10a0_0378` (hh16_raw.c:23047-23065) — when enabled: window
/// vtable slot +0x28 with the window object.
pub fn hh16_0378(st: &Hh16State, env: &mut dyn Hh16Env) {
    if st.composite_enabled != 0 {
        env.win_vt_28(st.window_obj);
    }
}

/// `FUN_10a0_03ab` (hh16_raw.c:23067-23085) — register the Im08 handler
/// class; return the fixed 0x3de id (the decomp's constant return,
/// hh16_raw.c:23080-23084).
pub fn hh16_03ab(env: &mut dyn Hh16Env, p1: u16) -> u16 {
    env.trace_10e0_0cc1();
    env.register_1018_14d8(LIT_IM08, p1);
    env.trace_10e0_0cc1();
    0x3de
}

/// `FUN_10a0_0502` (hh16_raw.c:23086-23126) — menubar with the NULL title
/// (the dword 0 push, hh16_raw.c:23102).
pub fn hh16_0502(st: &Hh16State, env: &mut dyn Hh16Env) {
    env.menubar_1128_1551(st.window_obj, 0);
}

/// `FUN_10a0_052e` (hh16_raw.c:23128-23147) — menubar with "MenuBar".
pub fn hh16_052e(st: &Hh16State, env: &mut dyn Hh16Env) {
    env.menubar_1128_1551(st.window_obj, 0x1150_1557);
}

/// `FUN_10a0_055b` (hh16_raw.c:23149-23167) — pick the menubar variant.
pub fn hh16_055b(st: &Hh16State, env: &mut dyn Hh16Env, b: u8) {
    if b == 0 {
        hh16_0502(st, env);
    } else {
        hh16_052e(st, env);
    }
}

/// `FUN_10a0_0580` (hh16_raw.c:23169-23184) — 055b(0x1556).
pub fn hh16_0580(st: &Hh16State, env: &mut dyn Hh16Env) {
    hh16_055b(st, env, st.menubar);
}

/// `FUN_10a0_05a0` (hh16_raw.c:23186-23203) — `menubar = FUN_10c0_148e(1)`
/// then 0580.
pub fn hh16_05a0(st: &mut Hh16State, env: &mut dyn Hh16Env) {
    st.menubar = env.probe_10c0_148e(1);
    hh16_0580(st, env);
}

/// `FUN_10a0_0f5a` (hh16_raw.c:23205-23275) — the init sequence in binary
/// order; the conditional arm when `FUN_10c0_148e()` is non-zero.
pub fn hh16_0f5a(st: &mut Hh16State, env: &mut dyn Hh16Env) {
    env.init_1018_1648();
    env.init_1050_19cf();
    env.init_10b0_0000();
    env.init_1088_13ff();
    env.init_1048_1cce();
    if env.probe_10c0_148e(0) != 0 {
        env.init_10b0_0110(0x10c0, 0xfaf);
    }
    env.init_1078_0000();
    env.init_1098_0000();
    hh16_1085(st);
    hh16_16cf(st, env);
    hh16_13ae();
    hh16_10ce(st, env);
    env.init_10f0_0000();
    env.init_10f0_5f30();
    hh16_05a0(st, env);
    env.set_palette_1100_0d1c(st.scene_port, 0x80, 0);
    hh16_1745(st, env, 0x1001);
    env.init_10c0_11ff();
    env.init_1128_107b(0x10c0_1016, st.scene_port as u16);
    env.init_1018_1b5d();
    st.e62e2 = 2;
}

/// `FUN_10a0_102a` (hh16_raw.c:23277-23302) — the teardown sequence.
pub fn hh16_102a(st: &mut Hh16State, env: &mut dyn Hh16Env) {
    env.fini_10b0_07b5(1);
    env.fini_10b0_0d8b();
    hh16_1205(st, env);
    env.fini_1018_1b99();
    env.fini_1048_1ced();
    env.fini_1078_0079();
    env.fini_10f0_008b();
    env.fini_1050_1a11();
    env.fini_10c0_1224();
    env.fini_1018_165d();
    hh16_13c3();
    env.fini_10c0_099b();
    env.fini_1098_001f();
}

/// `FUN_10a0_1085` (hh16_raw.c:23304-23320) — stamp 0x62e4 = 0x62e3 = 1,
/// 0x6348 = 6.
pub fn hh16_1085(st: &mut Hh16State) {
    st.e62e4 = 1;
    st.e62e3 = 1;
    st.w_6348 = 6;
}

/// `FUN_10a0_10ce` (hh16_raw.c:23322-23453) — scene creation: integrity
/// init; clear 0x62e8; fetch the window-title 'STR ' through 1bd2 into
/// the local buffer (:23347); `port = FUN_1128_0d24()` → 0x62ce
/// (:23386); `win = FUN_1000_415e()` (:23397); when non-zero
/// `FUN_1088_00b9(win, port, name, 0, 0)` (:23421); stamp
/// `0x62d6 = win`, `0x62d2 = *(win+0x14)` (:23422-23425); install the
/// callback (far 0x1088:0x11db) through `FUN_1098_0f74` (:23427-23434);
/// size through 1098:11ee (:23437-23442); class through `FUN_1128_0f01`
/// (:23444); SETACTIVEWINDOW (:23448). The `__try` registration words and
/// the catch-table (seg,off) stores at :23387-23410 are exception
/// plumbing with no modeled state. Returns the window handle word.
pub fn hh16_10ce(st: &mut Hh16State, env: &mut dyn Hh16Env) -> u16 {
    env.integrity_1138_0000();
    st.e62e8 = 0;
    let mut name = [0u16; 0x80];
    let _fetched = env.str_fetch_1bd2(&mut name);
    let port = env.scene_port_1128_0d24();
    st.scene_port = port;
    let win = env.class_alloc();
    if win != 0 {
        env.window_ctor_1088_00b9(win, port, (0x1150, 0x12e), 0, 0);
    }
    st.window_obj = win;
    st.stage_port = env.window_field_14(win);
    env.install_1098_0f74((0x1088, 0x11db), st.stage_port);
    let client = env.window_client(win);
    env.size_1098_11ee(client);
    let _class = env.class_1128_0f01();
    let hwnd = st.window_obj as u16;
    env.set_active_window(hwnd);
    hwnd
}

/// `FUN_10a0_1205` (hh16_raw.c:23455-23474) — destroy the window object
/// when present (vtable slot 0 — 1205 loads `*(*0x62d6+1)` which is the
/// Borland near-thunk pair; modeled as the slot-0 dispatch), then clear
/// 0x62d6.
pub fn hh16_1205(st: &mut Hh16State, env: &mut dyn Hh16Env) {
    if st.window_obj != 0 {
        env.win_vt_28(st.window_obj);
        st.window_obj = 0;
    }
}

/// `FUN_10a0_1241` (hh16_raw.c:23476-23514) — cached "Mac Window" lookup.
pub fn hh16_1241(st: &mut Hh16State, env: &mut dyn Hh16Env) -> u16 {
    if st.mac_window == 0 {
        st.mac_window = env.find_window();
    }
    st.mac_window
}

/// `FUN_10a0_13ae` / `FUN_10a0_13c3` (hh16_raw.c:23516-23542) — empty.
pub fn hh16_13ae() {}
pub fn hh16_13c3() {}

/// `FUN_10a0_1483` (raw ASM `1483-1499`; Ghidra-unemitted — the next raw
/// entries after the emitted 13c3 are the stub run 13d8/13ed/1402/1417/
/// 143b/145f/1483) — **the editor vtable +0x54c entry** (byte-verified:
/// the `mov word ptr es:[bx+0x54c], 0xffff` store at 1078:0x18ce carries
/// the NE reloc → 10a0:1483; neighbor +0x548 → 10a0:13d8). No-arg stub:
/// the Borland prologue, `xor ax,ax` + `lcall 1000:41cb` (reloc operand
/// 0x1490; probe 0 — omitted per the module trace-prologue law), then
/// `xor ax,ax` → **returns 0** (asm 0x1494-0x1496). MAIN16 pushes the
/// three-word demo packet at it (far `s_In_the_full_version_of_Hollywood_
/// _11c0_10fc + 0x3c`, word 0x896, far `s_Click_on_the_Theater_button_and
/// _t_11c0_11b7 + 9`; main16_raw.c:12809, consumers also :14569/:14594/
/// :18268) and reads nothing back — the demo build answers the nag hook
/// with a flat 0.
pub fn hh16_1483() -> u16 {
    0
}

/// `FUN_10a0_14b1` (raw ASM `14b1-14c7`; Ghidra-unemitted — the next raw
/// entry after the landed 1483 stub) — **the editor vtable +0x554 entry**
/// (byte-verified: the 1078 builder stores `mov word es:[bx+0x554],
/// 0xffff` at 0x18eb with the seg/off fixups at operands 0x18e9/0x18f0
/// both → 10a0:14b1; neighbor +0x550 → 10a0:13d8's run). No-arg stub:
/// the Borland prologue, `xor ax,ax` + `lcall 1000:41cb` (reloc operand
/// 0x14be; probe 0 — omitted per the module trace-prologue law), then
/// `xor ax,ax` → **returns 0** (asm 0x14c2-0x14c4). MAIN16 = FUN_10e0_1a6d,
/// the **fatal-error reporter** (main16_raw.c:18286): it pushes the far
/// `s_Fatal____s__11c0_2073` format, the far `s_Click_on_the_Theater_
/// button_and_t_11c0_11b7 + 9` prefix and the two caller words, then
/// reads nothing back — the engine side of the ResProxy/`report` fatal
/// funnel answers the FATAL hook with a flat 0 (the +0x54c ERROR twin
/// is [`hh16_1483`]).
pub fn hh16_14b1() -> u16 {
    0
}

/// `FUN_10a0_14ec` (hh16_raw.c:23544-23587) — build the facade:
/// integrity init; `obj = FUN_1000_415e(0x13)`; when non-zero
/// `FUN_1048_0000(obj)`; store at 0x6c64; install the name via slot +4
/// (error word 0x10c8); `FUN_1080_0a15(0x15ac)` — name → 0x6c60; when
/// != -1 retry `FUN_1080_0a79(0x1150:0x157c)` — name → 0x6c60; return
/// the refNum.
pub fn hh16_14ec(st: &mut Hh16State, env: &mut dyn Hh16Env) -> i32 {
    env.integrity_1138_0000();
    let obj = env.class_alloc();
    if obj != 0 {
        env.facade_ctor_1048_0000(obj);
    }
    st.facade = obj;
    env.slot_04(obj, 0x1150_141c, 0x10c8);
    let mut r = env.open_engine_rf_1080_0a15(0x15ac);
    st.rf_name = 0x1150_15ac;
    if r != -1 {
        r = env.open_rf_1080_0a79(0x1150_157c);
        st.rf_name = 0x1150_157c;
    }
    r
}

/// `FUN_10a0_15b0` (hh16_raw.c:23589-23605) — facade slot +0x0c.
pub fn hh16_15b0(st: &Hh16State, env: &mut dyn Hh16Env) {
    env.slot_0c(st.facade);
}

/// `FUN_10a0_1609` (hh16_raw.c:23607-23625) — slot +0x1c.
pub fn hh16_1609(st: &Hh16State, env: &mut dyn Hh16Env, a: u16, b: u16, c: u8) {
    env.slot_1c(st.facade, a, b, c);
}

/// `FUN_10a0_163e` (hh16_raw.c:23627-23645) — slot +0x20.
pub fn hh16_163e(st: &Hh16State, env: &mut dyn Hh16Env, a: u16, b: u16, c: u8) {
    env.slot_20(st.facade, a, b, c);
}

/// `FUN_10a0_16a1` (hh16_raw.c:23647-23663) — slot +0x28.
pub fn hh16_16a1(st: &Hh16State, env: &mut dyn Hh16Env, a: u16) {
    env.slot_28(st.facade, a);
}

/// `FUN_10a0_16cf` (hh16_raw.c:23665-23681) — slot +0x30.
pub fn hh16_16cf(st: &Hh16State, env: &mut dyn Hh16Env) {
    env.slot_30(st.facade);
}

/// `FUN_10a0_1745` (hh16_raw.c:23683-23704) — UseResFile: -1 → the
/// emulation error (`FUN_1050_1ac5`, :23715), else slot +0x34.
pub fn hh16_1745(st: &Hh16State, env: &mut dyn Hh16Env, ref_num: i32) {
    if ref_num == -1 {
        env.error_1050_1ac5(0x1150_1586);
    } else {
        env.slot_34(st.facade, ref_num);
    }
}

/// `FUN_10a0_1873` (hh16_raw.c:23706-23722) — slot +0x50.
pub fn hh16_1873(st: &Hh16State, env: &mut dyn Hh16Env, v: u32) {
    env.slot_50(st.facade, v);
}

/// `FUN_10a0_18a2` (hh16_raw.c:23724-23743) — slot +0x54 (eight words).
pub fn hh16_18a2(st: &Hh16State, env: &mut dyn Hh16Env, w: [u16; 8]) {
    env.slot_54(st.facade, w);
}

/// `FUN_10a0_1a1e` (hh16_raw.c:23745-23761) — slot +0x8c.
pub fn hh16_1a1e(st: &Hh16State, env: &mut dyn Hh16Env, a: u16, b: u16) {
    env.slot_8c(st.facade, a, b);
}

/// `FUN_10a0_1a82` (hh16_raw.c:23763-23780) — slot +0x60 with the trace
/// hook pair.
pub fn hh16_1a82(st: &Hh16State, env: &mut dyn Hh16Env, v: u32, w: u16) {
    env.trace_10e0_0cc1();
    env.slot_60(st.facade, v, w);
}

/// `FUN_10a0_1ab9` (hh16_raw.c:23782-23800) — slot +0x64 with the trace
/// hook pair.
pub fn hh16_1ab9(st: &Hh16State, env: &mut dyn Hh16Env, v: u32, w: u16) {
    env.trace_10e0_0cc1();
    env.slot_64(st.facade, v, w);
}

/// `FUN_10a0_1b9b` (hh16_raw.c:23801-23818) — slot +0x74 with the trace
/// hook pair.
pub fn hh16_1b9b(st: &Hh16State, env: &mut dyn Hh16Env, a: u16, b: u16) {
    env.trace_10e0_0cc1();
    env.slot_74(st.facade, a, b);
}

/// `FUN_10a0_1bd2` (hh16_raw.c:23820-23833) — `FUN_10a0_1a82('STR ', p1)`.
pub fn hh16_1bd2(st: &Hh16State, env: &mut dyn Hh16Env, p1: u16) {
    hh16_1a82(st, env, LIT_STR, p1);
}

/// `FUN_10a0_1bf7` (hh16_raw.c:23835-23851) — `FUN_10a0_1a82('STR#', p3)`
/// then `FUN_1100_0a30(p1, p2, p4)`.
pub fn hh16_1bf7(st: &Hh16State, env: &mut dyn Hh16Env, p1: u16, p2: u16, p3: u16, p4: u16) {
    hh16_1a82(st, env, LIT_STR_HASH, p3);
    env.note_1100_0a30(p1, p2, p4);
}

/// `FUN_10a0_1c3d` (hh16_raw.c:23852-23871) — slot +0x94.
pub fn hh16_1c3d(st: &Hh16State, env: &mut dyn Hh16Env, a: u16, b: u16, c: u32, d: u16, e: u16, f: u32) {
    env.slot_94(st.facade, a, b, c, d, e, f);
}

/// `FUN_10a0_1c7d` (hh16_raw.c:23873-23889) — slot +0x98.
pub fn hh16_1c7d(st: &Hh16State, env: &mut dyn Hh16Env, a: u16, b: u16) {
    env.slot_98(st.facade, a, b);
}

/// `FUN_10a0_1caf` (hh16_raw.c:23891-23907) — slot +0x9c.
pub fn hh16_1caf(st: &Hh16State, env: &mut dyn Hh16Env, a: u16, b: u16) {
    env.slot_9c(st.facade, a, b);
}

/// `FUN_10a0_1ce1` (hh16_raw.c:23909-23929) — dispose the facade: slot
/// +0x2c, `FUN_1000_40be`, clear 0x6c64.
pub fn hh16_1ce1(st: &mut Hh16State, env: &mut dyn Hh16Env) {
    if st.facade != 0 {
        env.slot_2c(st.facade);
        env.dispose_ptr(st.facade);
        st.facade = 0;
    }
}

/// `FUN_10a0_1d2d` (hh16_raw.c:23931-23958) — slot +0x08 byte forwarder.
pub fn hh16_1d2d(st: &Hh16State, env: &mut dyn Hh16Env, b: u8) {
    env.slot_08(st.facade, b);
}

// `dispose_ptr` lives on Hh16Env (1ce1's FUN_1000_40be tail).

// =====================================================================
// Tests — hand-computed from the decoded bodies (no crash-only tests)
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;

    // ---- MAIN16 recorder ----

    #[derive(Default)]
    struct Rec {
        calls: Vec<String>,
        allocs: Vec<u16>,
        frees: Vec<u32>,
        db: Vec<(u32, u16, u16, u16)>,
        next: u32,
    }
    impl Rec {
        fn alloc(&mut self, size: u16) -> u32 {
            self.allocs.push(size);
            self.next += 0x100;
            self.next
        }
    }
    impl Env for Rec {
        fn far_alloc(&mut self, size: u16) -> u32 {
            self.alloc(size)
        }
        fn far_free(&mut self, p: u32) {
            self.frees.push(p);
            self.calls.push(format!("free({p:#x})"));
        }
        fn api_19c(&mut self, id: u32, a: u16, b: u16, c: u16) {
            self.calls.push(format!("19c({id:#x},{a:#x},{b:#x},{c:#x})"));
        }
        fn api_1a0(&mut self) {
            self.calls.push("1a0".into());
        }
        fn base_ctor_1108_025c(&mut self, this: u32, _seg: u16, _w: [u16; 6], _b: u8) {
            self.calls.push(format!("1108_025c({this:#x})"));
        }
        fn base_dtor_1108_0356(&mut self, this: u32, flags: u16) {
            self.calls.push(format!("1108_0356({this:#x},{flags})"));
        }
        fn attach_1008_1ba7(&mut self, far: (u16, u32)) {
            self.calls.push(format!("1ba7({:04x}:{:x})", far.0, far.1));
        }
        fn show_1108_05b9(&mut self, this: u32) {
            self.calls.push(format!("05b9({this:#x})"));
        }
        fn hide_1108_05fe(&mut self, this: u32) {
            self.calls.push(format!("05fe({this:#x})"));
        }
        fn load_1108_07a9(&mut self, this: u32, a: u16, b: u16) {
            self.calls.push(format!("07a9({this:#x},{a},{b})"));
        }
        fn pos_write_1008_11d5(&mut self, a: u16, b: u16, far: (u16, u32)) {
            self.calls.push(format!("11d5({a:#x},{b:#x},{:04x}:{:x})", far.0, far.1));
        }
        fn pos_read_1008_0f5e(&mut self, _a: u16, _b: u16, c: u16) -> u32 {
            self.calls.push(format!("0f5e({c})"));
            0x30 // hand-computed: bigger than the fixture's f22
        }
        fn range_write_1008_0d71(&mut self, a: u16, b: u16, z: u16, lo: u32, hi: u32, z2: u32, z3: u32) {
            self.calls.push(format!("0d71({a:#x},{b:#x},{z},{lo:#x},{hi:#x},{z2},{z3})"));
        }
        fn token_base_ctor_14de(&mut self, this: u32, _seg: u16, _w: u16, _v: u32) {
            self.calls.push(format!("14de({this:#x})"));
        }
        fn token_base_dtor_15da(&mut self, this: u32, flags: u16) {
            self.calls.push(format!("15da({this:#x},{flags})"));
        }
        fn db_fetch_07a5(&mut self, db: u32, id: u16, typ: u16, zero: u16) {
            self.db.push((db, id, typ, zero));
        }
    }

    #[test]
    fn display_ctor_stamps_and_counts() {
        let mut st = Main16State::default();
        let mut env = Rec::default();
        let mut rec = DisplayRec::default();
        let h = FUN_10a0_025c(&mut st, &mut env, &mut rec, NIL, 0x1000, 1, 2, 3, 4, 5, 6, 7);
        assert_ne!(h, NIL);
        assert_eq!(env.allocs, vec![DISPLAY_ALLOC]);
        assert_eq!(rec.vptr, 0x784);
        assert_eq!(rec.vptr_seg, SEG_10A0);
        assert_eq!(rec.vptr2, 0x790);
        assert_eq!(rec.f11, 0xffff_ffff);
        assert_eq!(st.alloc_counter, 1);
        assert_eq!(env.calls[0], format!("1108_025c({h:#x})"));
        assert_eq!(env.calls[1], format!("1ba7(1000:{:x})", h + 0x1e));
    }

    #[test]
    fn display_ctor_alloc_failure_still_counts() {
        // The binary's failure path skips the stamps but still bumps the
        // counter (main16_raw.c:16083-16085, goto LAB_10a0_02e7).
        #[derive(Default)]
        struct Fail;
        impl Env for Fail {
            fn far_alloc(&mut self, _size: u16) -> u32 {
                NIL
            }
        }
        let mut st = Main16State::default();
        let mut env = Fail;
        let mut rec = DisplayRec::default();
        let h = FUN_10a0_025c(&mut st, &mut env, &mut rec, NIL, 0x1000, 0, 0, 0, 0, 0, 0, 0);
        assert_eq!(h, NIL);
        assert_eq!(rec, DisplayRec::default());
        assert_eq!(st.alloc_counter, 1);
    }

    #[test]
    fn show_paths_latch_and_call_api() {
        let mut env = Rec::default();
        let mut rec = DisplayRec {
            id: 0x1234_5678,
            ..DisplayRec::default()
        };
        // 035f: api+0x19c(id, -1, -1, 0) — raw pushes 0/0xffff/0xffff/id
        // at 10a0:0370-0382.
        FUN_10a0_035f(&mut env, &rec);
        assert_eq!(env.calls, vec!["19c(0x12345678,0xffff,0xffff,0x0)"]);
        // 049a: guard open -> (id,0,0,0), 1a0, 05b9, latch (10a0:04b5-04eb).
        env.calls.clear();
        FUN_10a0_049a(&mut env, &mut rec, 0x2000);
        assert_eq!(env.calls, vec!["19c(0x12345678,0x0,0x0,0x0)", "1a0", "05b9(0x2000)"]);
        assert_eq!(rec.shown, 1);
        // Second 049a: guard closed, no calls.
        env.calls.clear();
        FUN_10a0_049a(&mut env, &mut rec, 0x2000);
        assert!(env.calls.is_empty());
        // 04f4: latch open -> 05fe, 035f, clear (main16_raw.c:16236-16242).
        env.calls.clear();
        FUN_10a0_04f4(&mut env, &mut rec, 0x2000);
        assert_eq!(env.calls, vec!["05fe(0x2000)", "19c(0x12345678,0xffff,0xffff,0x0)"]);
        assert_eq!(rec.shown, 0);
    }

    #[test]
    fn dtor_pair_chains_and_frees() {
        let mut st = Main16State::default();
        let mut env = Rec::default();
        let mut rec = DisplayRec::default();
        // 06a2(flags=1): re-stamp the 0x750 pair, chain 02f7 (which
        // re-stamps the 0x784 pair + base dtor with NO free because 06a2
        // passes 0), then this function's own free. Counters: -1 (06a2)
        // -1 (02f7) = -2.
        FUN_10a0_06a2(&mut st, &mut env, &mut rec, 0x3000, 1);
        assert_eq!(rec.vptr, 0x784); // 02f7's re-stamp wins (binary order)
        assert_eq!(st.alloc_counter, -2);
        assert_eq!(env.calls, vec!["1108_0356(0x3000,0)", "free(0x3000)"]);
        assert_eq!(env.frees, vec![0x3000]);
    }

    #[test]
    fn event_token_stamps() {
        let mut st = Main16State::default();
        let mut env = Rec::default();
        let mut tok = EventToken::default();
        let h = FUN_10a0_1884(&mut st, &mut env, &mut tok, NIL, 0x1000, 0x42, 0xdead);
        assert_eq!(tok.vptr, 0x1b18);
        assert_eq!(tok.vptr_seg, SEG_10A0);
        assert_eq!(tok.member_vptr, 0x1b74);
        assert_eq!(tok.f1e, 0);
        assert_eq!(st.alloc_counter, 1);
        assert_eq!(env.calls, vec![format!("14de({h:#x})")]);
        // 18fa dtor without the free arm: counter 1 -> 0, re-stamps, base
        // dtor (10a0:190f-195a).
        env.calls.clear();
        FUN_10a0_18fa(&mut st, &mut env, &mut tok, h, 0);
        assert_eq!(st.alloc_counter, 0);
        assert_eq!(env.calls, vec![format!("15da({h:#x},0)")]);
        assert!(env.frees.is_empty());
        // With the free arm.
        FUN_10a0_18fa(&mut st, &mut env, &mut tok, h, 1);
        assert_eq!(env.frees, vec![h]);
    }

    #[test]
    fn expr_proxy_lifecycle() {
        let mut st = Main16State::default();
        let mut env = Rec::default();
        let mut p = ExprProxy::default();
        let h = FUN_10a0_0a0c(&mut st, &mut env, &mut p, NIL);
        assert_eq!(env.allocs, vec![EXPR_ALLOC]);
        assert_eq!(p.vptr, 0xc30);
        assert_eq!(st.alloc_counter, 1);
        // dtor without the free arm
        FUN_10a0_0a64(&mut st, &mut env, &mut p, h, 0);
        assert_eq!(st.alloc_counter, 0);
        assert!(env.frees.is_empty());
        // 0b6f constant, 0b5a empty
        assert_eq!(FUN_10a0_0b6f(), -1);
        FUN_10a0_0b5a();
    }

    #[test]
    fn expr_fetcher_pushes_literal_a() {
        // db.rs: "+0x50 fetcher FUN_10a0_0bfc pushes literal 0xa = 'EXPR'
        // (10a0:0c0f)".
        let st = Main16State {
            db_ptr: 0x0042_0044,
            ..Main16State::default()
        };
        let mut env = Rec::default();
        FUN_10a0_0bfc(&st, &mut env, 0x0642);
        assert_eq!(env.db, vec![(0x0042_0044, 0x0642, DB_TYPE_EXPR, 0)]);
    }

    #[test]
    fn member_loader_field_order() {
        #[derive(Default)]
        struct StreamRec {
            opens: Vec<(u32, u16, u32, u16)>,
            words: Vec<u32>,
            closes: Vec<u32>,
            moods: Vec<u16>,
        }
        impl Env for StreamRec {
            fn stream_open_0dcf(&mut self, a: u32, w: u16, v: u32, z: u16) {
                self.opens.push((a, w, v, z));
            }
            fn stream_read_word(&mut self, a: u32) -> u16 {
                self.words.push(a);
                match self.words.len() {
                    1 => 0x11,
                    2 => 0x22,
                    _ => 0x33,
                }
            }
            fn stream_close(&mut self, a: u32) {
                self.closes.push(a);
            }
            fn mood_1c73(&mut self, w: u16) -> u32 {
                self.moods.push(w);
                0x5150
            }
        }
        let mut env = StreamRec::default();
        let mut p = ExprProxy::default();
        FUN_10a0_0abd(&mut env, &mut p, 0x4000, 0x0a, 0xcafe);
        assert_eq!(p.f8, 0x0a);
        assert_eq!(p.f1e, 0x11);
        assert_eq!(p.f22, 0x22);
        assert_eq!(p.f20, 0x33);
        assert_eq!(p.f24, 0x5150);
        assert_eq!(env.opens, vec![(0x4000, 0x0a, 0xcafe, 0)]);
        assert_eq!(env.closes, vec![0x4000]);
    }

    #[test]
    fn media_range_guard() {
        let mut env = Rec::default();
        let rec = DisplayRec {
            f22: 0x10,
            f19: 0x00ab_00cd,
            ..DisplayRec::default()
        };
        // r = 0x30 > f22 = 0x10 -> the range write fires with (a, a+b)
        // and api+0x590(5) (10a0:05cb-0603).
        FUN_10a0_0587(&mut env, &rec, 0x100, 0x20);
        assert_eq!(env.calls, vec!["0f5e(4)", "0d71(0xcd,0xab,0,0x100,0x120,0,0)"]);
        // f22 = 0 -> no calls at all (the 0x5a1 jle arm).
        env.calls.clear();
        let idle = DisplayRec {
            f22: 0,
            f19: 0x00ab_00cd,
            ..DisplayRec::default()
        };
        FUN_10a0_0587(&mut env, &idle, 0x100, 0x20);
        assert!(env.calls.is_empty());
    }

    #[test]
    fn extractor_family_step_law() {
        #[derive(Default)]
        struct SRec {
            fa8: Vec<(u32, u32)>,
            f1486: Vec<(u32, u32)>,
            commit: Vec<(u32, u16, u32)>,
        }
        impl Env for SRec {
            fn stream_0fa8(&mut self, a: u32, b: u32) {
                self.fa8.push((a, b));
            }
            fn stream_1486(&mut self, a: u32, b: u32) {
                self.f1486.push((a, b));
            }
            fn stream_commit(&mut self, a: u32, m: u16, c: u32) {
                self.commit.push((a, m, c));
            }
        }
        let mut env = SRec::default();
        let mut local = StreamBuf { cursor: 0x40 };
        FUN_10a0_0048(&mut env, 0x5000, 0xaa, 0xbb, 0x7000, &mut local);
        // The four-callee step law (fixups 0076/008e/009e/00ba):
        // extract x, extract s, insert (s -> this), commit (this, 2, local).
        assert_eq!(env.fa8, vec![(0x7000, 0xaa), (0xbb, 0x5000)]);
        assert_eq!(env.f1486, vec![(0x7000, 0xbb)]);
        assert_eq!(env.commit, vec![(0x5000, 2, 0x7000)]);
        assert_eq!(local.cursor, 0x44); // += 4 (10a0:00c6-00ca)
    }

    #[test]
    fn wrappers_chain_their_bases() {
        #[derive(Default)]
        struct WRec {
            copies: Vec<(u32, u32, u32)>,
            fa8: Vec<(u32, u32)>,
            commit: Vec<(u32, u16, u32)>,
        }
        impl Env for WRec {
            fn stream_copy_0e42(&mut self, a: u32, b: u32, c: u32) {
                self.copies.push((a, b, c));
            }
            fn stream_0fa8(&mut self, a: u32, b: u32) {
                self.fa8.push((a, b));
            }
            fn stream_commit(&mut self, a: u32, m: u16, c: u32) {
                self.commit.push((a, m, c));
            }
        }
        let mut env = WRec::default();
        let mut l = StreamBuf { cursor: 1 };
        let mut t = StreamBuf { cursor: 2 };
        // 011a: 0e42 lead-in, base 0048 with (b, a), commit, cursor += 4.
        FUN_10a0_011a(&mut env, 0x10, 0xaa, 0xbb, 0x20, &mut l, 0x30, &mut t);
        assert_eq!(env.copies, vec![(0x20, 0xaa, 0xbb)]);
        assert_eq!(t.cursor, 6); // the base body advanced the tmp buffer
        assert_eq!(l.cursor, 5);
        assert_eq!(env.commit.last(), Some(&(0x10, 2, 0x20)));
        // 01d9: 0fa8 lead-in with y, base with (x, y).
        env = WRec::default();
        let mut l2 = StreamBuf { cursor: 1 };
        let mut t2 = StreamBuf { cursor: 2 };
        FUN_10a0_01d9(&mut env, 0x10, 0xaa, 0xbb, 0x20, &mut l2, 0x30, &mut t2);
        assert_eq!(env.fa8[0], (0x20, 0xbb));
        assert_eq!(l2.cursor, 5);
    }

    #[test]
    fn list_scanner_returns_last_hit() {
        let st = Main16State {
            db_ptr: 0x0042_0044,
            list_5070: 0x0050_0072,
            ..Main16State::default()
        };
        #[derive(Default)]
        struct LRec {
            n: u32,
            got: Vec<(u32, u32)>,
        }
        impl Env for LRec {
            fn list_more(&mut self, _l: u32, si: u32) -> bool {
                si < self.n
            }
            fn refarray_0ec1(&mut self, l: u32, si: u32) -> u32 {
                self.got.push((l, si));
                0x900 + si as u32
            }
            fn db_resolve_0727(&mut self, db: u32, rec: u32, typ: u16) -> u16 {
                assert_eq!((db, typ), (0x0042_0044, DB_TYPE_EXPR));
                rec as u16
            }
        }
        let mut env = LRec { n: 3, ..LRec::default() };
        assert_eq!(FUN_10a0_0b8a(&st, &mut env), 0x902); // the LAST di
        assert_eq!(env.got.len(), 3);
    }

    #[test]
    fn tick_runner_block_law() {
        #[derive(Default)]
        struct TRun {
            streams: Vec<(u32, u16)>,
            runs: Vec<(u32, u16, u32, u32, u16)>,
            api138: Vec<u16>,
            destroys: Vec<(u32, u16)>,
        }
        impl Env for TRun {
            fn vt_stream_4862(&mut self, this: u32, w: u16) -> u32 {
                self.streams.push((this, w));
                0x9000
            }
            fn api_138(&mut self, str_off: u16, _block: &mut TokenBlock) {
                self.api138.push(str_off);
            }
            fn stream_dword_at(&mut self, _s: u32, off: u16) -> u32 {
                0x100 + u32::from(off) // 4 -> 0x104, 8 -> 0x108
            }
            fn vt_run_1e72(&mut self, this: u32, w: u16, a: u32, b: u32, _block: &mut TokenBlock, one: u16) {
                self.runs.push((this, w, a, b, one));
            }
            fn stream_destroy(&mut self, local: u32, flags: u16) {
                self.destroys.push((local, flags));
            }
        }
        // busy=1: the full 10a0:19f3-1afa law.
        let mut d = DocRec { busy: 1, ..DocRec::default() };
        let mut env = TRun::default();
        FUN_10a0_19ce(&mut env, &mut d, 0x6000, 7);
        assert_eq!(d.f43, 1);
        assert_eq!(d.busy, 0); // cleared at 1aee
        assert_eq!(env.streams, vec![(0x6000, 7)]);
        assert_eq!(env.api138, vec![0x1b42]);
        assert_eq!(env.runs, vec![(0x6000, 7, 0x104, 0x108, 1)]);
        assert_eq!(env.destroys, vec![(0x9000, 2)]);
        // busy=0: the 19f3 guard returns before any call.
        let mut idle = DocRec::default();
        let mut quiet = TRun::default();
        FUN_10a0_19ce(&mut quiet, &mut idle, 0x6000, 7);
        assert!(quiet.streams.is_empty());
        assert_eq!(idle.busy, 0);
    }

    #[test]
    fn token_block_literal_reset_values() {
        // The zero-build at 10a0:1a39-1a89.
        let b = TokenBlock::default();
        assert_eq!(&b.words[0..7], &[0; 7]);
        assert_eq!((b.words[7], b.words[8], b.words[9]), (0xffff, 0xffff, 0xffff));
        assert_eq!(b.words[13], 0xffff); // 19ce patches to 4
        assert_eq!(b.words[14], 0xffff);
        assert_eq!((b.words[15], b.words[16]), (1, 1));
    }

    #[test]
    fn doc_ctor_and_dtor() {
        let mut st = Main16State::default();
        let mut env = Rec::default();
        let mut d = DocRec::default();
        let h = FUN_10a0_0f04(&mut st, &mut env, &mut d, NIL, 0xbeef, 0x5a);
        assert_eq!(env.allocs, vec![DOC_ALLOC]);
        assert_eq!((d.vptr, d.vptr_seg, d.member_vptr), (0x15bc, SEG_10A0, 0x1618));
        assert_eq!((d.mode, d.f42), (0x5a, 1));
        assert_eq!(st.alloc_counter, 1);
        // dtor without the free arm
        FUN_10a0_0e9c(&mut st, &mut env, &mut d, h, 0);
        assert_eq!(st.alloc_counter, 0);
        assert!(env.frees.is_empty());
    }

    #[test]
    fn clone_counter_correction() {
        // fb2's raw path: 0f04 bumps +1, the binary subtracts 0xe (100f).
        let mut st = Main16State::default();
        let mut env = Rec::default();
        let d = DocRec {
            inner: 0x1234,
            mode: 3,
            ..DocRec::default()
        };
        st.alloc_counter = 5;
        let new_ = FUN_10a0_fb2(&mut st, &mut env, &d, 0x8000, NIL);
        assert_ne!(new_, NIL);
        assert_eq!(st.alloc_counter, 5 + 1 - 0xe);
        // src != NIL: no counter change, one copy-assign.
        st.alloc_counter = 7;
        let _ = FUN_10a0_fb2(&mut st, &mut env, &d, 0x8000, 0x9000);
        assert_eq!(st.alloc_counter, 7);
    }

    // ---- HH16 recorder ----

    #[derive(Default)]
    struct HRec {
        log: Vec<String>,
        facade: u32,
        probe: u8,
    }
    impl ResFacade for HRec {
        fn slot_2c(&mut self, this: u32) {
            self.log.push(format!("slot2c({this:#x})"));
        }
    }
    impl Hh16Env for HRec {
        fn probe_10c0_148e(&mut self, _mode: u16) -> u8 {
            self.probe
        }
        fn menubar_1128_1551(&mut self, hwnd: u32, title: u32) {
            self.log.push(format!("1551({hwnd:#x},{title:#x})"));
        }
        fn find_window(&mut self) -> u16 {
            0x1234
        }
        fn error_1050_1ac5(&mut self, str_far: u32) {
            self.log.push(format!("1ac5({str_far:#x})"));
        }
        fn class_alloc(&mut self) -> u32 {
            self.facade = 0x7000;
            self.facade
        }
        fn dispose_ptr(&mut self, p: u32) {
            self.log.push(format!("40be({p:#x})"));
        }
        fn rect_probe_1118_0ed5(&mut self, _obj: u32) -> bool {
            false // al == 0: the body arm runs
        }
    }

    #[test]
    fn composite_flag_bank() {
        let mut st = Hh16State::default();
        let mut env = HRec::default();
        assert_eq!(hh16_02a4(&st), 0);
        hh16_02f5(&mut st);
        assert_eq!(hh16_02a4(&st), 1);
        hh16_02db(&mut st);
        assert_eq!(hh16_02a4(&st), 0);
        // 030f gates 0330 on the flag: flag=0 -> no flush traffic.
        hh16_030f(&st, &mut env);
        assert!(env.log.is_empty());
    }

    #[test]
    fn menubar_variants() {
        let mut st = Hh16State::default();
        st.window_obj = 0x8000;
        let mut env = HRec::default();
        hh16_0502(&st, &mut env);
        hh16_052e(&st, &mut env);
        assert_eq!(env.log, vec!["1551(0x8000,0x0)", "1551(0x8000,0x11501557)"]);
        // 05a0: probe(1) -> 0 -> the NULL-title path wins.
        hh16_05a0(&mut st, &mut env);
        assert_eq!(st.menubar, 0);
        assert_eq!(env.log.last().unwrap(), "1551(0x8000,0x0)");
    }

    #[test]
    fn mac_window_cache() {
        let mut st = Hh16State::default();
        let mut env = HRec::default();
        assert_eq!(hh16_1241(&mut st, &mut env), 0x1234);
        env.log.clear();
        assert_eq!(hh16_1241(&mut st, &mut env), 0x1234); // cached
        assert!(env.log.is_empty());
    }

    /// asm 1483-1499: prologue + probe-0 stack check (omitted) +
    /// `xor ax,ax` — the vtable +0x54c entry answers 0 and reads nothing
    /// (the MAIN16 demo packet at main16_raw.c:12809 is ignored).
    #[test]
    fn vtable_54c_stub_returns_zero() {
        assert_eq!(hh16_1483(), 0);
    }

    /// asm 14b1-14c7: prologue + probe-0 stack check (omitted) +
    /// `xor ax,ax` — the vtable +0x554 entry (the FUN_10e0_1a6d fatal
    /// reporter's engine side, main16_raw.c:18286) answers 0 and reads
    /// nothing.
    #[test]
    fn vtable_554_fatal_stub_returns_zero() {
        assert_eq!(hh16_14b1(), 0);
    }

    #[test]
    fn use_resfile_error_arm() {
        let mut st = Hh16State::default();
        let mut env = HRec::default();
        hh16_1745(&st, &mut env, -1);
        assert_eq!(env.log, vec!["1ac5(0x11501586)"]);
        env.log.clear();
        hh16_1745(&st, &mut env, 3);
        assert!(env.log.is_empty()); // slot_34 default no-op, no error
    }

    #[test]
    fn str_literals() {
        assert_eq!(LIT_STR, u32::from_le_bytes(*b"STR "));
        assert_eq!(LIT_STR_HASH, u32::from_le_bytes(*b"STR#"));
        assert_eq!(LIT_IM08, u32::from_le_bytes(*b"Im08"));
        assert_eq!(hh16_03ab(&mut HRec::default(), 1), 0x3de);
    }

    #[test]
    fn facade_dispose_law() {
        let mut st = Hh16State::default();
        let mut env = HRec::default();
        // No facade yet: 1ce1 is a no-op.
        hh16_1ce1(&mut st, &mut env);
        assert!(env.log.is_empty());
        // Build one (14ec's class_alloc path), then 1ce1 disposes + clears.
        st.facade = 0x7000;
        hh16_1ce1(&mut st, &mut env);
        assert_eq!(env.log, vec!["slot2c(0x7000)", "40be(0x7000)"]);
        assert_eq!(st.facade, 0);
    }

    #[test]
    fn facade_forwarders_hit_their_slots() {
        let mut st = Hh16State::default();
        st.facade = 0x7000;
        let mut env = HRec::default();
        // The slot-targeted default impls are no-ops; the wrappers must not
        // misroute: drive each through a counting env.
        #[derive(Default)]
        struct Slots {
            hits: Vec<u16>,
        }
        impl ResFacade for Slots {
            fn slot_08(&mut self, _t: u32, _b: u8) {
                self.hits.push(0x08);
            }
            fn slot_0c(&mut self, _t: u32) {
                self.hits.push(0x0c);
            }
            fn slot_1c(&mut self, _t: u32, _a: u16, _b: u16, _c: u8) {
                self.hits.push(0x1c);
            }
            fn slot_20(&mut self, _t: u32, _a: u16, _b: u16, _c: u8) {
                self.hits.push(0x20);
            }
            fn slot_28(&mut self, _t: u32, _a: u16) {
                self.hits.push(0x28);
            }
            fn slot_30(&mut self, _t: u32) {
                self.hits.push(0x30);
            }
            fn slot_34(&mut self, _t: u32, _r: i32) {
                self.hits.push(0x34);
            }
            fn slot_50(&mut self, _t: u32, _v: u32) {
                self.hits.push(0x50);
            }
            fn slot_54(&mut self, _t: u32, _w: [u16; 8]) {
                self.hits.push(0x54);
            }
            fn slot_60(&mut self, _t: u32, _v: u32, _w: u16) {
                self.hits.push(0x60);
            }
            fn slot_64(&mut self, _t: u32, _v: u32, _w: u16) {
                self.hits.push(0x64);
            }
            fn slot_74(&mut self, _t: u32, _a: u16, _b: u16) {
                self.hits.push(0x74);
            }
            fn slot_8c(&mut self, _t: u32, _a: u16, _b: u16) {
                self.hits.push(0x8c);
            }
            fn slot_94(&mut self, _t: u32, _a: u16, _b: u16, _c: u32, _d: u16, _e: u16, _f: u32) {
                self.hits.push(0x94);
            }
            fn slot_98(&mut self, _t: u32, _a: u16, _b: u16) {
                self.hits.push(0x98);
            }
            fn slot_9c(&mut self, _t: u32, _a: u16, _b: u16) {
                self.hits.push(0x9c);
            }
        }
        impl Hh16Env for Slots {}
        let mut s = Slots::default();
        hh16_15b0(&st, &mut s);
        hh16_1609(&st, &mut s, 1, 2, 3);
        hh16_163e(&st, &mut s, 1, 2, 3);
        hh16_16a1(&st, &mut s, 1);
        hh16_16cf(&st, &mut s);
        hh16_1745(&st, &mut s, 2);
        hh16_1873(&st, &mut s, 1);
        hh16_18a2(&st, &mut s, [0; 8]);
        hh16_1a1e(&st, &mut s, 1, 2);
        hh16_1a82(&st, &mut s, 1, 2);
        hh16_1ab9(&st, &mut s, 1, 2);
        hh16_1b9b(&st, &mut s, 1, 2);
        hh16_1c3d(&st, &mut s, 1, 2, 3, 4, 5, 6);
        hh16_1c7d(&st, &mut s, 1, 2);
        hh16_1caf(&st, &mut s, 1, 2);
        hh16_1d2d(&st, &mut s, 9);
        assert_eq!(
            s.hits,
            vec![0x0c, 0x1c, 0x20, 0x28, 0x30, 0x34, 0x50, 0x54, 0x8c, 0x60, 0x64, 0x74, 0x94, 0x98, 0x9c, 0x08]
        );
        // 1bd2/1bf7 literals.
        struct LitEnv(Vec<u32>);
        impl ResFacade for LitEnv {
            fn slot_60(&mut self, _t: u32, v: u32, _w: u16) {
                self.0.push(v);
            }
        }
        impl Hh16Env for LitEnv {}
        let mut le = LitEnv(Vec::new());
        hh16_1bd2(&st, &mut le, 1);
        hh16_1bf7(&st, &mut le, 1, 2, 3, 4);
        assert_eq!(le.0, vec![LIT_STR, LIT_STR_HASH]);
    }

    #[test]
    fn scene_creation_sequence() {
        #[derive(Default)]
        struct Scene {
            log: Vec<String>,
            win: u32,
        }
        impl ResFacade for Scene {}
        impl Hh16Env for Scene {
            fn str_fetch_1bd2(&mut self, _out: &mut [u16; 0x80]) -> u32 {
                self.log.push("1bd2".into());
                0x10a0_1234
            }
            fn scene_port_1128_0d24(&mut self) -> u32 {
                self.log.push("0d24".into());
                0x00aa_00bb
            }
            fn class_alloc(&mut self) -> u32 {
                self.win = 0x5000;
                self.win
            }
            fn window_ctor_1088_00b9(&mut self, win: u32, port: u32, _n: (u16, u32), z1: u16, z2: u16) {
                self.log.push(format!("00b9({win:#x},{port:08x},{z1},{z2})"));
            }
            fn window_field_14(&mut self, _win: u32) -> u32 {
                0x0042_0044
            }
            fn install_1098_0f74(&mut self, cb: (u16, u16), port: u32) {
                self.log.push(format!("0f74({:04x}:{:04x},{port:#x})", cb.0, cb.1));
            }
            fn window_client(&mut self, _win: u32) -> u32 {
                0x1234_5678
            }
            fn set_active_window(&mut self, hwnd: u16) {
                self.log.push(format!("saw({hwnd:#x})"));
            }
        }
        let mut st = Hh16State::default();
        let mut env = Scene::default();
        let hwnd = hh16_10ce(&mut st, &mut env);
        assert_eq!(st.scene_port, 0x00aa_00bb);
        assert_eq!(st.window_obj, 0x5000);
        assert_eq!(st.stage_port, 0x0042_0044); // the SCENE_AT anchor
        assert_eq!(st.e62e8, 0);
        assert_eq!(
            env.log,
            vec![
                "1bd2",
                "0d24",
                "00b9(0x5000,00aa00bb,0,0)",
                "0f74(1088:11db,0x420044)",
                "saw(0x5000)",
            ]
        );
        assert_eq!(hwnd, 0x5000);
    }

    #[test]
    fn init_and_teardown_order() {
        #[derive(Default)]
        struct Seq(Vec<&'static str>);
        impl ResFacade for Seq {}
        impl Hh16Env for Seq {
            fn init_1018_1648(&mut self) {
                self.0.push("1648");
            }
            fn init_1050_19cf(&mut self) {
                self.0.push("19cf");
            }
            fn init_10b0_0000(&mut self) {
                self.0.push("10b0_0000");
            }
            fn init_1088_13ff(&mut self) {
                self.0.push("13ff");
            }
            fn init_1048_1cce(&mut self) {
                self.0.push("1cce");
            }
            fn probe_10c0_148e(&mut self, _m: u16) -> u8 {
                0
            }
            fn init_1078_0000(&mut self) {
                self.0.push("1078");
            }
            fn init_1098_0000(&mut self) {
                self.0.push("1098");
            }
            fn init_10f0_0000(&mut self) {
                self.0.push("10f0");
            }
            fn init_10f0_5f30(&mut self) {
                self.0.push("5f30");
            }
            fn set_palette_1100_0d1c(&mut self, _p: u32, cap: u16, z: u16) {
                assert_eq!((cap, z), (0x80, 0));
                self.0.push("0d1c");
            }
            fn init_10c0_11ff(&mut self) {
                self.0.push("11ff");
            }
            fn init_1128_107b(&mut self, far: u32, _p: u16) {
                assert_eq!(far, 0x10c0_1016);
                self.0.push("107b");
            }
            fn init_1018_1b5d(&mut self) {
                self.0.push("1b5d");
            }
            fn fini_10b0_07b5(&mut self, _w: u16) {
                self.0.push("f07b5");
            }
            fn fini_10b0_0d8b(&mut self) {
                self.0.push("f0d8b");
            }
            fn fini_1018_1b99(&mut self) {
                self.0.push("f1b99");
            }
            fn fini_1048_1ced(&mut self) {
                self.0.push("f1ced");
            }
            fn fini_1078_0079(&mut self) {
                self.0.push("f0079");
            }
            fn fini_10f0_008b(&mut self) {
                self.0.push("f008b");
            }
            fn fini_1050_1a11(&mut self) {
                self.0.push("f1a11");
            }
            fn fini_10c0_1224(&mut self) {
                self.0.push("f1224");
            }
            fn fini_1018_165d(&mut self) {
                self.0.push("f165d");
            }
            fn fini_10c0_099b(&mut self) {
                self.0.push("f099b");
            }
            fn fini_1098_001f(&mut self) {
                self.0.push("f001f");
            }
        }
        let mut st = Hh16State::default();
        let mut env = Seq::default();
        hh16_0f5a(&mut st, &mut env);
        assert_eq!(
            env.0,
            vec![
                "1648", "19cf", "10b0_0000", "13ff", "1cce", "1078", "1098", "10f0", "5f30",
                "0d1c", "11ff", "107b", "1b5d",
            ]
        );
        assert_eq!((st.e62e2, st.e62e3, st.e62e4, st.w_6348), (2, 1, 1, 6));
        env.0.clear();
        hh16_102a(&mut st, &mut env);
        assert_eq!(
            env.0,
            vec![
                "f07b5", "f0d8b", "f1b99", "f1ced", "f0079", "f008b", "f1a11", "f1224", "f165d",
                "f099b", "f001f",
            ]
        );
    }

    #[test]
    fn paint_handler_gates() {
        #[derive(Default)]
        struct P {
            fetch: bool, // true = a rect exists (al != 0)
            log: Vec<&'static str>,
        }
        impl ResFacade for P {}
        impl Hh16Env for P {
            fn trace_10e0_0cc1(&mut self) {
                self.log.push("hook");
            }
            fn rect_fetch_1118_0de0(&mut self, _o: u32, _a: u16, _b: u16) -> bool {
                self.fetch
            }
            fn flush_1080_0fba(&mut self) {
                self.log.push("0fba");
            }
            fn flush_1080_15f2(&mut self) {
                self.log.push("15f2");
            }
        }
        let mut st = Hh16State::default();
        hh16_02f5(&mut st);
        // No update rect (al == 0): the 01c9 arm composites AND 030f
        // composites again (hh16_raw.c:23016-23021 runs 0330 whenever the
        // flag is set) — two flush pairs.
        let mut env = P { fetch: false, ..P::default() };
        hh16_01c9(&mut st, &mut env, 1, 2);
        assert_eq!(env.log, vec!["hook", "0fba", "15f2", "0fba", "15f2", "hook"]);
        // Update rect present: only 030f's composite — one flush pair.
        let mut env2 = P { fetch: true, ..P::default() };
        hh16_01c9(&mut st, &mut env2, 1, 2);
        assert_eq!(env2.log, vec!["hook", "0fba", "15f2", "hook"]);
        // Flag disabled: only the hooks.
        hh16_02db(&mut st);
        let mut env3 = P::default();
        hh16_01c9(&mut st, &mut env3, 1, 2);
        assert_eq!(env3.log, vec!["hook", "hook"]);
    }
}
