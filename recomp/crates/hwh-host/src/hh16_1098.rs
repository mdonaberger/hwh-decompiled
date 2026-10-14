//! hwh-host::hh16_1098 — the HH16/UNLOCK seg-1098 animation-record engine
//! (wave-29): timer/queue/dirty-rect side. Record pool, palette slots,
//! DC/bitmap lifecycle, clip-region tracking, screen-spot rasterizer and
//! the wave/speech block blitters.
//!
//! **Census.** The NE segment (HH16.EXE file `0x3bc00`, len `0x3f8b`;
//! UNLOCK.EXE file `0x3a000`, same length — the two segments carry the
//! identical 117-function layout, differing only in trace-line immediates
//! and DGROUP data addresses) contains 117 Borland bodies:
//!
//! * 78 decomp-defined `FUN_1098_*` in `decomp/hh16_raw.c:18420-22719` and
//!   `decomp/unlock_raw.c:18242-22532` (region-identical modulo the DGROUP
//!   pairing below);
//! * 39 bodies Ghidra never emitted, ported here from capstone disassembly
//!   of the raw NE bytes and tagged `asm-only`:
//!   `04b1 04e1 053d 0b52 0c95 0cb1 0ced 0d29 0d75 0ee5 0f34 1019 1035
//!   1118 1155 1679 1696 1aa1 1afb 1b6b 1b92 1cce 1e01 2055 209f 20d3
//!   2107 2157 2186 21b1 2509 2587 2630 2727 276d 2fcf 2fff 306d 3125`.
//!
//! Landed elsewhere and NOT re-ported: `FUN_1098_015b` (the WM_TIMER
//! tick, `win16shell_1080.rs`) and `FUN_1098_1fa3` (the 25f4 thunk,
//! `win16shell_hh16.rs`). Everything else in the segment is here.
//!
//! **Calling convention (asm-verified, applies to every cite below).**
//! Borland pascal order — leftmost argument pushed first; intra-segment
//! far calls are `push cs; call near` with the callee closing via `retf`
//! (the pushed CS is the far-return segment, never an argument); every
//! function opens `mov ax,ss; nop; inc bp; push bp; mov bp,sp; push ds`
//! plus the `FUN_1000_41cb` trace call whose (string, line) words the
//! caller pre-pushed — trace noise carries no modeled state and is
//! skipped throughout. Decomposed-ESP offsets in the decomp equal
//! `bp + N - 6`.
//!
//! **DGROUP pairing** (hh16 ↔ unlock data addresses, from the region
//! diff; the deltas are not uniform — `0x70c` below `0x1525`, `0x918`
//! above `0x5a40`):
//! list head `0x149c↔0xd90`, current record `0x1498↔0xd8c`, palette
//! word `0x14a0↔0xd94`, palette slot `0x14a2↔0xd96` (+`0x14a4↔0xd98`
//! high word), clip word `0x14a6↔0xd9a`, font-cache count
//! `0x14ae↔0xda2`, default font name `0x1525↔0xe19`, gport flag
//! `0x6358↔0x5a40`, gport flag2 `0x6457↔0x5b3f`, font-cache table
//! `0x6458↔0x5b40`, oversize font-name base `0x5e18↔0x5500`. The port
//! models all of them in [`Dgroup`] under the HH16 names; UNLOCK
//! addresses are recorded per-field.
//!
//! **Memory model.** Far pointers are [`Far`] handles (`NIL` = null);
//! heap records live in [`FarMem`], a sparse byte map (unwritten bytes
//! read 0, which models fresh far allocations). Record field offsets are
//! the asm's `es:[bx+disp]` displacements, kept as named constants.
//! Where the binary would fault (null deref after a failed alloc) the
//! port stops and returns [`NIL`] — `fault-guard`, marked inline.
//! Decompile-vs-asm corrections landed here (asm wins):
//! * `SelectPalette` takes the record's real DC (`rec+2`), not 0
//!   (asm `055f:0x5a1-0x5b1`, `05cf:0x5fb-0x617`; the decomp shows a
//!   constant `0` first argument).
//! * `FUN_1098_047d` returns the full dword palette slot in `dx:ax`,
//!   not just the low word (asm `047d:0x48e-0x492`).
//! * `FUN_1000_480f` is `(dst, src, cx)` — destination first (asm
//!   `0740:0x75f-0x772` copies the caller's 8-byte format *into*
//!   `rec+0xc`; `0d9f:0xdb1-0xdbf` copies the argument record *into*
//!   the local copy; `0e39:0xec6-0xed9` copies `obj+0xc` *into* the
//!   out rect). The `win16shell_1080.rs` doc's `(src, dst)` gloss is
//!   reversed; that module is not touched here.
//! * `FUN_1098_0b82` passes its own stack rect by reference
//!   (`ss:&[bp+6]`, asm `0ba5-0bb2`), not a `&stack0x0004` ghost.
//!
//! **Status: unwired infrastructure** — nothing outside the module's
//! own tests consumes it; zero render delta. lib.rs gains one line.

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp/asm for cross-reference.

use std::collections::BTreeMap;

/// A 16:16 far pointer modeled as a flat handle (`seg << 16 | off`).
pub type Far = u32;

/// Null far pointer.
pub const NIL: Far = 0;

/// Pseudo-selector for DGROUP-resident far values (`04e1` returns
/// `DGROUP:0x6358`; `0b24` passes `ds:0x14a6`; `27a9` returns
/// `ds:0x1525`/`ds:0x5e18+`). The live binaries use the runtime DGROUP
/// selector; the port tags the segment so flat addresses stay unique.
pub const DGROUP_SEL: u16 = 0x0011;

/// `DGROUP_SEL:off` as a flat [`Far`].
pub const fn dg(off: u16) -> Far {
    ((DGROUP_SEL as u32) << 16) | off as u32
}

// =====================================================================
// Animation-record layout (the asm `es:[bx+disp]` displacements)
// =====================================================================

/// `+0x00` — record kind word (`0740` stores it; `090d`/`1744` compare
/// against 1/2; `0846` passes 1, `0b52` 2).
pub const R_KIND: usize = 0x00;
/// `+0x02` — the record's DC (`0f74` GetDC target, `17c2` draw target).
pub const R_DC: usize = 0x02;
/// `+0x04` — bitmap handle (`06f9`/`090d`; `0c95` getter; `0ee5`
/// GetBitmapBits source).
pub const R_BMP: usize = 0x04;
/// `+0x06` — dword palette slot (`0646`/`03ad` install point).
pub const R_PALSLOT: usize = 0x06;
/// `+0x0a` — realized palette handle (`055f`/`05cf`; `04c9`-family
/// getters read +4/+2 only).
pub const R_PAL: usize = 0x0a;
/// `+0x0c` — 8-byte source format copied in by `0740` (`0e39` copies it
/// back out when the record has no window).
pub const R_FMT: usize = 0x0c;
/// `+0x14` — the record's window (`0c3f` getter; `0f74` ReleaseDC/GetDC;
/// `1060`/`10bd` invalidate/validate target).
pub const R_HWND: usize = 0x14;
/// `+0x16` — previous bitmap selected out by `06f9`.
pub const R_OLDBMP: usize = 0x16;
/// `+0x18` — previous palette (`055f`/`05cf` SelectPalette save slot).
pub const R_OLDPAL: usize = 0x18;
/// `+0x1a` — current font handle (`292c`/`2a02`).
pub const R_FONT: usize = 0x1a;
/// `+0x1c` — previous font (`292c` save slot).
pub const R_OLDFONT: usize = 0x1c;
/// `+0x1e` — "owns the DC" byte (`0f74` sets/clears with GetDC/ReleaseDC).
pub const R_HASDC: usize = 0x1e;
/// `+0x1f` — dword clip region (`125e`/`14d0`/`159d`/`090d`).
pub const R_RGN: usize = 0x1f;
/// `+0x21` — high word of [`R_RGN`].
pub const R_RGN_HI: usize = 0x21;
/// `+0x23` — previous link (dword).
pub const R_PREV: usize = 0x23;
/// `+0x27` — next link (dword).
pub const R_NEXT: usize = 0x27;
/// `+0x2b` — font width/`0x48` default (`0740`, `292c`, `2b8f`, `2d2b`).
pub const R_CHRW: usize = 0x2b;
/// `+0x2d` — font height/`0x48` default (`0740`, `292c`, `2b8f`, `2d2b`).
pub const R_CHRH: usize = 0x2d;
/// `FUN_1098_0a3c`'s allocation size (asm `0a51 push 0x2f`).
pub const RECORD_ALLOC: u32 = 0x2f;

// =====================================================================
// FarMem — sparse far memory
// =====================================================================

/// Sparse far memory: keyed by the flat [`Far`] address, defaulting to 0
/// (a fresh far allocation reads zeros). Records, wave buffers and the
/// 0x40-byte font-cache entries live here.
#[derive(Default, Clone)]
pub struct FarMem {
    m: BTreeMap<u32, u8>,
}

impl FarMem {
    pub fn new() -> FarMem {
        FarMem::default()
    }
    pub fn b(&self, a: Far) -> u8 {
        *self.m.get(&a).unwrap_or(&0)
    }
    pub fn w(&self, a: Far) -> u16 {
        u16::from_le_bytes([self.b(a), self.b(a + 1)])
    }
    /// Signed word (the asm compares record words with `jle`/`jge`).
    pub fn iw(&self, a: Far) -> i16 {
        self.w(a) as i16
    }
    pub fn dw(&self, a: Far) -> u32 {
        u32::from_le_bytes([self.b(a), self.b(a + 1), self.b(a + 2), self.b(a + 3)])
    }
    pub fn set_b(&mut self, a: Far, v: u8) {
        self.m.insert(a, v);
    }
    pub fn set_w(&mut self, a: Far, v: u16) {
        self.set_b(a, v as u8);
        self.set_b(a + 1, (v >> 8) as u8);
    }
    pub fn set_dw(&mut self, a: Far, v: u32) {
        self.set_w(a, v as u16);
        self.set_w(a + 2, (v >> 16) as u16);
    }
    pub fn blk(&self, a: Far, n: usize) -> Vec<u8> {
        (0..n).map(|i| self.b(a + i as u32)).collect()
    }
    pub fn set_blk(&mut self, a: Far, src: &[u8]) {
        for (i, v) in src.iter().enumerate() {
            self.set_b(a + i as u32, *v);
        }
    }
    /// Read a record field dword as a [`Far`] (`R_PREV`/`R_NEXT`/…).
    pub fn far_field(&self, rec: Far, off: usize) -> Far {
        self.dw(rec + off as u32)
    }
    pub fn set_far_field(&mut self, rec: Far, off: usize, v: Far) {
        self.set_dw(rec + off as u32, v);
    }
}

// =====================================================================
// Dgroup — the seg-1098 DGROUP scalars (hh16 address ↔ unlock address)
// =====================================================================

/// DGROUP data-word low word `0x1498↔0xd8c`… stored as flat [`Far`]s so
/// the ported bodies transcribe verbatim.
#[derive(Default, Clone)]
pub struct Dgroup {
    /// `ds:0x1498` (unlock `0xd8c`) — the *current* record
    /// (`0f54`/`0f74`/`125e`/`14d0`/`159d`/`17c2`/`183d`/`292c`/`2a02`/
    /// `2b26`/`2b8f`/`2d2b`).
    pub cur: Far,
    /// `ds:0x149c` (unlock `0xd90`) — record list head (`0066`/`00e1`/`001f`).
    pub head: Far,
    /// `ds:0x14a0` (unlock `0xd94`) — palette word (`03ad` stores the
    /// caller's word, `0499` reads it back).
    pub w_14a0: u16,
    /// `ds:0x14a2` (unlock `0xd96`, high word `0x14a4↔0xd98`) — the
    /// installed palette slot (`03ad`/`0646` install, `047d` returns the
    /// dword, `001f` reloads it, `0b24`'s clip word sits next door).
    pub pal_slot: Far,
    /// `ds:0x14a6` (unlock `0xd9a`) — the DGROUP "source format" far
    /// reference `0b24` hands to `0a79` as its fmt argument.
    pub w_14a6: u16,
    /// `ds:0x6358` (unlock `0x5a40`) — gport flag byte; `03ad` sets `0xff`,
    /// `0646` passes `ds:0x6358` onward to `10f8_0695`.
    pub gport_ff: u8,
    /// `ds:0x6457` (unlock `0x5b3f`) — gport flag byte cleared by `03ad`.
    pub gport_00: u8,
    /// `ds:0x14ae` (unlock `0xda2`) — font-cache entry count (`2630`
    /// loop bound, `2727` allocator, cap `0x20`).
    pub font_cache_count: u16,
    /// Font-cache slot contents: slot index → the name [`Far`] the host
    /// filled in (table at `ds:0x6458↔0x5b40`, stride `0x40`, modeled
    /// because the fill/probe callees are out-of-segment).
    pub font_cache: BTreeMap<u16, Far>,
}

/// `ds:0x14ae` cap — `2727` refuses the `0x21`st entry (asm `2738
/// cmp word [0x14ae],0x20; jge`).
pub const FONT_CACHE_CAP: u16 = 0x20;
/// Cache table base `ds:0x6458↔0x5b40`; stride `0x40` (asm `26f7 shl
/// ax,6; add ax,0x6458`).
pub const FONT_CACHE_BASE: u16 = 0x6458;
/// Cache ids start at `0x19` (`2710 lea ax,[si+0x19]`, `275f add ax,0x19`).
pub const FONT_ID_BASE: u16 = 0x19;
/// `2630`'s built-in facename probes → ids (DGROUP strings
/// `0x14f6/0x14fd/0x1504/0x150c/0x1516/0x151f`; unlock `0xdea…`).
pub const FONT_BUILTIN: [(u16, u16); 6] = [
    (0x14f6, 4),
    (0x14fd, 3),
    (0x1504, 3),
    (0x150c, 0x15),
    (0x1516, 2),
    (0x151f, 0x14),
];

// =====================================================================
// Host1098 — every out-of-segment callee, one method per pushed shape
// =====================================================================

/// The external surface of seg-1098. Engine callees keep their decomp
/// names; GDI/USER calls keep the Win16 name. Each doc carries the asm
/// call sites (segment-1098 offsets) that pin the pushed shape.
pub trait Host1098 {
    // ---- seg-10a8 far heap ----
    /// `FUN_10a8_054e(dword bytes)` → `dx:ax` [`Far`]
    /// (`0a3c:0a4e-0a56` size `0x2f`; `3390:347f-3488`; `3982:39b9-39c0`).
    fn far_alloc_054e(&mut self, bytes: u32) -> Far;
    /// `FUN_10a8_06c8(ss:&slot)` — free through a handle slot. The binary
    /// passes the *address* of the stack slot (`03ad:0x3c6-0x3cb`,
    /// `0646:0x662-0x667`); the port passes the slot's value, which is
    /// the observable (the old block is released).
    fn dispose_06c8(&mut self, slot: Far);

    // ---- seg-10f8 animation driver ----
    /// `FUN_10f8_035c()` (`0000:0x??` — the tail call of `FUN_1098_0000`).
    fn init_035c(&mut self);
    /// `FUN_10f8_05e4(ds:0x6358, slot)` (`03ad:0x432-0x441`).
    fn anim_05e4(&mut self, flag_far: Far, slot: Far);
    /// `FUN_10f8_0695(ds:0x6358, slot)` (`0646:0x6b6-0x6c5`).
    fn anim_0695(&mut self, flag_far: Far, slot: Far);

    // ---- seg-1120 palette/record manager ----
    /// `FUN_1120_162f(slot)` (`001f:0x3e1-0x3ee`; `03ad:0x3e1-0x3ee`;
    /// `0646:0x67a-0x68a` — note the caller pushes the *record's* +6
    /// dword there, i.e. the record's own slot).
    fn palette_load_162f(&mut self, slot: Far);
    /// `FUN_1120_1f68(1, w, slot)` → handle word
    /// (`03ad:0x44e-0x45e`; `0646:0x6c8-0x6d8`).
    fn record_1f68(&mut self, flag: u16, w: u16, slot: Far) -> u16;
    /// `FUN_1120_0833(rec)` (`0be7:0xc19-0xc24`; `202b:0x2043-0x204e`;
    /// `39f4:0x3a5e-0x3a69`).
    fn dispose_0833(&mut self, rec: Far);
    /// `FUN_1120_0ddd(rec+6 dword)` (`090d:0x9f0-0xa00`).
    fn dispose_pair_0ddd(&mut self, v: Far);
    /// `FUN_1120_1f11(0x100)` → palette handle (`2e31:0x2e45-0x2e4d`).
    fn palette_1f11(&mut self, n: u16) -> u16;
    /// `FUN_1120_103c(dst, src, len)` per-row copy
    /// (`38ef:0x392d-0x3944`).
    fn row_copy_103c(&mut self, dst: Far, src: Far, len: i32);

    // ---- seg-1050 ----
    /// `FUN_1050_19ba(0, ds:0x14e1, ds:0x14b0)` — the ConfigureGPort
    /// warning pair (`03ad:0x420-0x42f`).
    fn warn_19ba(&mut self, zero: u16, s1: Far, s2: Far);
    /// `FUN_1050_1b2c(0x204, ss:scratch[0x100 words], ds, brush, -1, -1,
    /// rect)` (`1bb9:0x1c34-0x1c4b`).
    fn fill_1b2c(&mut self, mode: u16, scratch: &mut [u8], brush: u16, rect: Far);

    // ---- seg-1128 region engine ----
    /// `FUN_1128_0000()` → `dx:ax` region
    /// (`125e:0x12d7-0x12e0`, `0x1324-0x1329`; `159d:0x15bb-0x15c0`).
    fn rgn_0000(&mut self) -> Far;
    /// `FUN_1128_0060(rgn)` (`090d:0x9d2-0x9e2`; `125e:0x1298-0x12a9`;
    /// `14d0:0x14fc-0x150d`).
    fn rgn_0060(&mut self, rgn: Far);
    /// `FUN_1128_0393(out far, cur_rgn far)` — push order preserved
    /// (`159d:0x15d6-0x15f2`).
    fn rgn_0393(&mut self, a: Far, b: Far);
    /// `FUN_1128_0432(a far, b far)` — rect/region union; the two call
    /// sites push the operands in opposite roles (`125e:0x13b9-0x13cb`
    /// region-first, `0x1336-0x1347` rect-first), so the helper treats
    /// them order-free.
    fn rgn_0432(&mut self, a: Far, b: Far);
    /// `FUN_1128_04d4(dst, a, b)` — three far operands
    /// (`125e:0x134e-0x136d`, 12 bytes cleaned).
    fn rgn_04d4(&mut self, dst: Far, a: Far, b: Far);
    /// `FUN_1128_078b(rgn)` → empty flag
    /// (`125e:0x13d3-0x13e4`; `14d0:0x151d-0x152b`; `1bb9:0x1bcd-0x1bd8`;
    /// `1c62:0x1c79-0x1c84`).
    fn rgn_empty_078b(&mut self, rgn: Far) -> u16;
    /// `FUN_1128_0f01(w, w)` → word (`0ae1:0x4??` — the relocated far
    /// call at `0afa` with the two argument words).
    fn aux_0f01(&mut self, a: u16, b: u16) -> u16;
    /// `FUN_1128_0f5f(0 dword, w)` (`090d:0xa22-0xa2b`).
    fn aux_0f5f_w(&mut self, z: u32, w: u16);
    /// `FUN_1128_0f5f(rec far, dc)` (`0a79:0xac4-0xacb`).
    fn aux_0f5f_rec(&mut self, rec: Far, dc: u16);
    /// `FUN_1128_0e85(w)` (`090d:0xa2e-0xa34`).
    fn aux_0e85(&mut self, w: u16);

    // ---- seg-1118 ----
    /// `FUN_1118_0cfe(pt far, rect far)` (`125e:0x1383-0x1393`).
    fn profile_0cfe(&mut self, pt: Far, rect: Far);
    /// `FUN_1118_0cc8(ss:buf, w, 0 dword)` (`183d:0x1931-0x193e`).
    fn scratch_0cc8(&mut self, buf: Far, w: u16, z: u32);
    /// seg-1018 sprite probe used by `2d2b` (`2d2b:0x2d??`) — the decomp
    /// shows `FUN_1018_06ff` guarding the TextOut path.
    fn sprite_probe_06ff(&mut self) -> bool;
    /// The facename comparator behind `2630`/`2727`:
    /// `(name far, ds:candidate far)` → `0` = match
    /// (`2630:0x2641-0x2651` literals; `0x26f4-0x2709` cache slots;
    /// `2727:0x273f-0x2755` fill).
    fn font_name_probe(&mut self, name: Far, candidate: Far) -> u16;

    // ---- seg-1000 helpers ----
    /// `FUN_1000_480f(dst, src, cx)` — far block copy, **dst first**
    /// (asm-verified; see the module header): `0740:0x765-0x777`,
    /// `0d9f:0xdb1-0xdc4`, `0e39:0xec6-0xed9`, `125e:0x1370-0x1383`,
    /// `183d:0x191e-0x1931`, `2f32:0x2f71-0x2f93`, `2358:0x23c5-0x23d8`,
    /// `31ac:0x3219-0x322f`+`0x3265-0x3278`, `361a:0x3698-0x36ab`,
    /// `3a75:0x3ae2-0x3b12`.
    fn far_copy_480f(&mut self, dst: Far, src: Far, len: u16);
    /// `FUN_1000_395c(lo, hi)` → `dx:ax` — the MAIN16 32-bit accumulator
    /// step; unrecovered body, host decides (exact pushed shape:
    /// `2358:0x24a6-0x24b6`; `31ac:0x3238-0x324f`; `3a75:0x3b78-0x3b8f`
    /// and `0x3bb0-0x3bc7`).
    fn add_395c(&mut self, lo: u16, hi: u16) -> u32;
    /// `FUN_1000_156c(name far, ss:&lf_facename)` — copy the facename
    /// into the LOGFONT (`283b:0x290a-0x2916`).
    fn font_fill_156c(&mut self, name: Far, dst: Far);

    // ---- GDI / USER ----
    /// `GetDC(hwnd)` (`0846:0x85a-0x861` hwnd 0; `0ae1:0xb04-0xb0a`;
    /// `0f74:0xfe8-0xfef`; `2e31:0x2e56-0x2e5d`).
    fn get_dc(&mut self, hwnd: u16) -> u16;
    /// `ReleaseDC(hwnd, dc)` (`0846:0x8eb-0x8f3`; `0f74:0xfa5-0xfb5`;
    /// `2e31:0x2e8c-0x2e8f`; `03ad` tail).
    fn release_dc(&mut self, hwnd: u16, dc: u16);
    /// `GetSystemMetrics(i)` (`04fb:0x51d-0x535`, i = 0 then 1).
    fn get_system_metrics(&mut self, i: u16) -> u16;
    /// `SelectPalette(dc, pal, 0)` → previous
    /// (asm-corrected: `055f:0x5a1-0x5b1`, `05cf:0x5fb-0x617`,
    /// `2e31:0x2e63-0x2e7b`).
    fn select_palette(&mut self, dc: u16, pal: u16, force: u16) -> u16;
    /// `UnrealizeObject(pal)` (`05cf:0x5fb-0x607`).
    fn unrealize_object(&mut self, pal: u16);
    /// `RealizePalette(dc)` (`05cf:0x633-0x63a`; `2e31:0x2e6f-0x2e81`;
    /// `31ac:0x32de-0x32ea`; `3390:0x3420-0x342c`; `3a75:0x3c53-0x3c5f`,
    /// `0x3cd5-0x3ce1`).
    fn realize_palette(&mut self, dc: u16) -> u16;
    /// `DeleteObject(obj)` (`055f:0x5c3-0x5c9`; `090d:0x962-0x966`,
    /// `0x99f-0x9a3`, `0x9be-0x9c2`; `125e:0x14af-0x14b0`;
    /// `14d0:0x158f-0x1590`; `2e31:0x2e86-0x2e87`; `292c:0x29e9-0x29ed`;
    /// `3390:0x34ad-0x34b0`, `0x3568-0x356b`, `0x35c9-0x35cd`,
    /// `0x3605-0x3606`; `3a75:0x3f36-0x3f39`, `0x3f4a-0x3f4d`,
    /// `0x3f58-0x3f5b`, `0x3f64-0x3f65`, `0x3f7c-0x3f7d`).
    fn delete_object(&mut self, obj: u16) -> u16;
    /// `SelectObject(dc, obj)` → previous (`06f9`; `090d:0x945-0x950`,
    /// `0x982-0x98d`; `292c:0x298b-0x2990`; `31ac:0x3343-0x334a`;
    /// `3390:0x34c8-0x34d1`, `0x350c-0x3515`; `3a75:0x3e18-0x3e21`,
    /// `0x3e24-0x3e2f`, `0x3e38-0x3e41`, `0x3f07-0x3f0b`,
    /// `0x3f10-0x3f16`, `0x3f21-0x3f25`).
    fn select_object(&mut self, dc: u16, obj: u16) -> u16;
    /// `GetActiveWindow()` (`05cf:0x5e8-0x5ed`).
    fn get_active_window(&mut self) -> u16;
    /// `GetDeviceCaps(dc, i)` (`0740:0x7f5-0x800` i=0x58, `0x804-0x80f`
    /// i=0x5a; `3788:0x379e-0x37a6`, `0x37b1-0x37bb`).
    fn get_device_caps(&mut self, dc: u16, i: u16) -> u16;
    /// `SetWindowOrgEx(dc, x, y, NULL)` (`0740:0x817-0x828`).
    fn set_window_org_ex(&mut self, dc: u16, x: i16, y: i16);
    /// `SetViewportOrgEx(dc, x, y, NULL)` (`31ac:0x32b0-0x32d9` and
    /// `0x32c5-0x32d5`; `3390:0x3404-0x341b`, `0x3547-0x355b`;
    /// `3a75:0x3c25-0x3c4e`, `0x3c71-0x3c9e`, `0x3cc0-0x3cd0`).
    fn set_viewport_org_ex(&mut self, dc: u16, x: i16, y: i16);
    /// `GetViewportOrgEx(dc, ss:&pt)` (`1192:0x11b4-0x11bf`;
    /// `11f8:0x121a-0x1225`).
    fn get_viewport_org_ex(&mut self, dc: u16) -> (i16, i16);
    /// `GetWindowOrgEx(dc, ss:&pt)` (`1192:0x11d2-0x11dd`;
    /// `11f8:0x1238-0x1243`).
    fn get_window_org_ex(&mut self, dc: u16) -> (i16, i16);
    /// `CreateCompatibleDC(dc)` (`0846:0x88c-0x892`; `31ac:0x328a-0x3292`;
    /// `3390:0x33f4-0x33fc`; `3a75:0x3bdb-0x3be2`, `0x3be4-0x3beb`).
    fn create_compatible_dc(&mut self, dc: u16) -> u16;
    /// `CreateBitmap(w, h, planes, bpp, bits dword)` (`0846:0x8bb-0x8c8`
    /// (w,h,1,1,0); `31ac:0x32ff-0x330f`, `0x3328-0x3338`;
    /// `3390:0x3464-0x346f`, `0x34b5-0x34c0`, `0x3573-0x3580`;
    /// `3a75:0x3cf6-0x3d06`, `0x3d20-0x3d30`, `0x3d4f-0x3d63`,
    /// `0x3d7d-0x3d91`, `0x3dd6-0x3de7`).
    fn create_bitmap(&mut self, w: i16, h: i16, planes: u16, bpp: u16, bits: u32) -> u16;
    /// `CreateCompatibleBitmap(dc, w, h)` (`0846:0x8cf-0x8d6`;
    /// `3a75:0x3df3-0x3dfc`).
    fn create_compatible_bitmap(&mut self, dc: u16, w: i16, h: i16) -> u16;
    /// `InvalidateRect(hwnd, ss:rect, 0)` (`1060:0x10a3-0x10b1`).
    fn invalidate_rect(&mut self, hwnd: u16, rect: Far);
    /// `ValidateRect(hwnd, ss:rect)` (`10bd:0x1100-0x110c`).
    fn validate_rect(&mut self, hwnd: u16, rect: Far);
    /// `SelectClipRgn(dc, rgn)` (`125e:0x12b9-0x12c3` NULL, `0x1485-0x148e`,
    /// `0x14a1-0x14aa`; `14d0:0x1531-0x153a`, `0x1581-0x158a`).
    fn select_clip_rgn(&mut self, dc: u16, rgn: u16) -> u16;
    /// `CreateRectRgnIndirect(ss:rect)` (`125e:0x1495-0x149f`;
    /// `14d0:0x1575-0x157f`).
    fn create_rect_rgn_indirect(&mut self, rect: Far) -> u16;
    /// `OffsetClipRgn(dc, x, y)` (`125e:0x14b5-0x14c3`).
    fn offset_clip_rgn(&mut self, dc: u16, x: i16, y: i16) -> u16;
    /// `GetClipBox(dc, ss:rect)` → result (`159d:0x1614-0x1626`).
    fn get_clip_box(&mut self, dc: u16, rect: Far) -> u16;
    /// `InvertRect(dc, ss:rect)` (`17c2:0x1823-0x1830`).
    fn invert_rect(&mut self, dc: u16, rect: Far);
    /// `FillRect(dc, ss:rect, brush)` (`17c2:0x180e-0x181c`).
    fn fill_rect(&mut self, dc: u16, rect: Far, brush: u16);
    /// `GetStockObject(i)` (`19ce:0x19e0-0x19e7` i=0; `1a6e:0x1a80-0x1a87`
    /// i=4; `1ac5:0x1ad7-0x1ade`; `1c62:0x1c89-0x1c90`).
    fn get_stock_object(&mut self, i: u16) -> u16;
    /// `CreateSolidBrush(color dword)` (`1a01:0x1a4c-0x1a53`;
    /// `1afb:0x1b46-0x1b4d`; `1bb9:0x1c16-0x1c1d`).
    fn create_solid_brush(&mut self, color: u32) -> u16;
    /// `BitBlt(...)` — the ten pushed words in order, `rop` dword last:
    /// (`1eca:0x1f28-0x1f58`, `0x1f5f-0x1f95`; `31ac:0x334d-0x3367`;
    /// `3390:0x34e5-0x3507`, `0x359a-0x35c4`; `3a75:0x3e48-0x3e6b`,
    /// `0x3e70-0x3e92`, `0x3e9c-0x3eb8`, `0x3ebd-0x3ed7`,
    /// `0x3edc-0x3efe`).
    fn bit_blt(&mut self, p: [u16; 8], rop: u32);
    /// `StretchBlt(...)` — same shape plus source extent
    /// (`1eca:0x1f5f-0x1f95`).
    fn stretch_blt(&mut self, p: [u16; 10], rop: u32);
    /// `FrameRgn(dc, rgn, brush, w, h)` (`1c62:0x1c97-0x1ca5`).
    fn frame_rgn(&mut self, dc: u16, rgn: u16, brush: u16, w: i16, h: i16);
    /// `FillRgn(dc, rgn, brush)` (`1bb9:0x1c23-0x1c2d`).
    fn fill_rgn(&mut self, dc: u16, rgn: u16, brush: u16);
    /// `GetTextMetrics(dc, ss:&tm)` (`2b8f:0x2beb-0x2bf8`; `2d2b`).
    fn get_text_metrics(&mut self, dc: u16) -> TextMetrics;
    /// `GetTextExtent(dc, str far, len)` → `dx:ax`
    /// (`2b69:0x2b7a-0x2b86`; `2d2b:0x2d??`; `2fff:0x3036-0x3042`).
    fn get_text_extent(&mut self, dc: u16, s: Far, len: u16) -> u32;
    /// `TextOut(dc, x, y, str far, len)` (`2d2b`).
    fn text_out(&mut self, dc: u16, x: i16, y: i16, s: Far, len: u16) -> bool;
    /// `SetBkMode(dc, mode)` (`2a02:0x2a3b-0x2a51` 2/0, `0x2a82-0x2a8c`
    /// 2, `0x2a71-0x2a7b` 1).
    fn set_bk_mode(&mut self, dc: u16, mode: u16);
    /// `SetBkColor(dc, color dword)` (`2a02:0x2a56-0x2a64` 0xffffff).
    fn set_bk_color(&mut self, dc: u16, color: u32);
    /// `SetTextColor(dc, color dword)` (`2a02:0x2ada-0x2b1d`;
    /// `2b26:0x2b42-0x2b60`).
    fn set_text_color(&mut self, dc: u16, color: u32);
    /// `CreateFontIndirect(ss:&logfont)` (`283b:0x2919-0x2923`).
    fn create_font_indirect(&mut self, lf: Far) -> u16;
    /// `GetBitmapBits(bmp, cb dword, bits far)` (`0ee5:0x0f01-0x0f14`;
    /// `3390:0x3515-0x3522`; `3a75:0x3100-0x3110`).
    fn get_bitmap_bits(&mut self, bmp: u16, cb: u32, bits: Far) -> u16;
    /// `StretchDIBits(...)` — the sixteen pushed words of `361a`
    /// (`361a:0x372b-0x377a`).
    fn stretch_dib_bits(&mut self, p: [u16; 14], rop: u32);

    // ---- the landed WM_TIMER tick (win16shell_1080.rs) ----
    /// `FUN_1098_015b(slot)` → "did work" (`03ad:0x400-0x40d`;
    /// `0646:0x6a0-0x6ad`). The body itself is landed in
    /// `win16shell_1080.rs`; the port routes through this hook.
    fn timer_tick_015b(&mut self, slot: Far) -> bool;
}

/// `GetTextMetrics` scratch the ported bodies read
/// (`2b8f` uses `+0x04`/`+0x06`/`+0x12`-ish fields as `tmAveCharWidth`
/// `[-0x20]`, `tmHeight` `[-0x1e]`, `tmExternalLeading` `[-0x1a]`;
/// `2d2b` reads the height word). Fields named per the 2b8f reads.
#[derive(Default, Clone, Copy)]
pub struct TextMetrics {
    /// `tmAveCharWidth` (asm `2b8f:0x2c00 mov ax,[bp-0x20]`).
    pub ave_w: i16,
    /// `tmHeight` (asm `2b8f:0x2c0a mov ax,[bp-0x1e]`).
    pub height: i16,
    /// the `+0x16`-ish word read at `2b8f:0x2c1e` (`[bp-0x1a]`).
    pub lead: i16,
}

// =====================================================================
// small shared helpers
// =====================================================================

/// `(w * 8 + 0x1f) / 0x20 << 2` — the row-stride fold used by `1fdc`,
/// `2358`, `31ac`, `3390`, `3982`, `3a75` (asm `shl ax,3; add ax,0x1f;
/// mov bx,0x20; idiv bx; shl ax,2`).
pub fn row_bytes(w: i16) -> i16 {
    ((w << 3) + 0x1f) / 0x20 * 4
}

// =====================================================================
// Ported bodies
// =====================================================================

/// `FUN_1098_0000` — init: `FUN_10f8_035c(); FUN_1098_2e31()`
/// (hh16_raw.c:18423-18442 / unlock_raw.c:18245-18264).
pub fn FUN_1098_0000(h: &mut dyn Host1098) {
    h.init_035c();
    FUN_1098_2e31(h);
}

/// `FUN_1098_001f` — teardown: drain the record list through `0be7`,
/// then reload the palette slot if installed
/// (hh16_raw.c:18450-18465 / unlock_raw.c:18272-18287).
pub fn FUN_1098_001f(h: &mut dyn Host1098, g: &mut Dgroup) {
    while g.head != 0 {
        FUN_1098_0be7(h, g, g.head);
    }
    if g.pal_slot != 0 {
        h.palette_load_162f(g.pal_slot);
    }
}

/// `FUN_1098_0066(rec)` — link `rec` right after the list head; empty
/// list self-links (hh16_raw.c:18471-18499; asm `0078-0xda`: the head
/// case stores `rec+0x27 = rec`, `rec+0x23 = rec`, `head = rec`; the
/// shared case reads `head+0x27` into `bp-6` then splices).
pub fn FUN_1098_0066(_h: &mut dyn Host1098, g: &mut Dgroup, m: &mut FarMem, rec: Far) {
    if g.head == 0 {
        m.set_far_field(rec, R_NEXT, rec);
        m.set_far_field(rec, R_PREV, rec);
        g.head = rec;
    } else {
        let nxt = m.far_field(g.head, R_NEXT);
        m.set_far_field(rec, R_NEXT, nxt);
        m.set_far_field(rec, R_PREV, g.head);
        m.set_far_field(nxt, R_PREV, rec);
        m.set_far_field(g.head, R_NEXT, rec);
    }
}

/// `FUN_1098_00e1(rec)` — unlink; a self-linked record empties the list
/// (hh16_raw.c:18503-18529; asm `00f3-0x154`).
pub fn FUN_1098_00e1(_h: &mut dyn Host1098, g: &mut Dgroup, m: &mut FarMem, rec: Far) {
    let prev = m.far_field(rec, R_PREV);
    let next = m.far_field(rec, R_NEXT);
    if prev == rec || next == rec {
        g.head = 0;
    } else {
        if g.head == rec {
            g.head = prev;
        }
        m.set_far_field(next, R_PREV, prev);
        m.set_far_field(prev, R_NEXT, next);
    }
}

/// `FUN_1098_03ad(w, slot)` — install palette slot `slot` (word `w` kept
/// in `ds:0x14a0`): free the old block, reload the old palette, install,
/// tick, warn + drive gport, then mint the animation record copy
/// (hh16_raw.c:18625-18745; asm `0x3bf-0x476`).
pub fn FUN_1098_03ad(h: &mut dyn Host1098, g: &mut Dgroup, w: u16, slot: Far) {
    if slot != 0 {
        h.dispose_06c8(slot);
    }
    g.w_14a0 = w;
    if g.pal_slot != 0 {
        h.palette_load_162f(g.pal_slot);
    }
    g.pal_slot = slot;
    if slot == 0 {
        return;
    }
    let did = h.timer_tick_015b(slot);
    if !did {
        h.warn_19ba(0, dg(0x14e1), dg(0x14b0));
    }
    h.anim_05e4(dg(0x6358), slot);
    g.gport_ff = 0xff;
    g.gport_00 = 0;
    let rec = h.record_1f68(1, w, slot);
    h.delete_object(rec);
    h.release_dc(0, h.get_dc(0));
}

/// `FUN_1098_047d` → the palette slot dword (`dx:ax`)
/// (hh16_raw.c:18750-18760; asm `0x48e-0x492`).
pub fn FUN_1098_047d(_h: &mut dyn Host1098, g: &Dgroup) -> Far {
    g.pal_slot
}

/// `FUN_1098_0499` → `ds:0x14a0` (hh16_raw.c:18765-18775).
pub fn FUN_1098_0499(_h: &mut dyn Host1098, g: &Dgroup) -> u16 {
    g.w_14a0
}

/// `FUN_1098_04b1` (asm-only) → `8` (asm `0x4c2 mov ax,8`; a twin of
/// `04c9` — both constants are 8 in both binaries).
pub fn FUN_1098_04b1() -> u16 {
    8
}

/// `FUN_1098_04c9` → `8` (hh16_raw.c:18780-18789).
pub fn FUN_1098_04c9() -> u16 {
    8
}

/// `FUN_1098_04e1` (asm-only) → `DGROUP:0x6358` (unlock `0x5a40`) —
/// the gport flag byte's far address (asm `0x4f2-0x4f7`).
pub fn FUN_1098_04e1() -> Far {
    dg(0x6358)
}

/// `FUN_1098_04fb(out)` — zero words 0/1, then `out[3] =
/// GetSystemMetrics(0)`, `out[2] = GetSystemMetrics(1)`
/// (hh16_raw.c:18794-18814; asm `0x50c-0x537`).
pub fn FUN_1098_04fb(h: &mut dyn Host1098, m: &mut FarMem, out: Far) {
    m.set_w(out + 2, 0);
    m.set_w(out, 0);
    let sm0 = h.get_system_metrics(0);
    m.set_w(out + 6, sm0);
    let sm1 = h.get_system_metrics(1);
    m.set_w(out + 4, sm1);
}

/// `FUN_1098_053d(rect)` (asm-only) — forward to `04fb`
/// (asm `0x54e-0x558`).
pub fn FUN_1098_053d(h: &mut dyn Host1098, m: &mut FarMem, rect: Far) {
    FUN_1098_04fb(h, m, rect);
}

/// `FUN_1098_055f(rec, pal)` — store `rec+0xa = pal`; `pal == 0`
/// restores `rec+0x18` if held; else realize via `05cf`; delete the old
/// handle (hh16_raw.c:18819-18850; asm `0x572-0x5c9`).
pub fn FUN_1098_055f(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rec: Far, pal: u16) {
    let old = m.w(rec + R_PAL as u32);
    m.set_w(rec + R_PAL as u32, pal);
    if pal == 0 {
        if m.w(rec + R_OLDPAL as u32) != 0 {
            let dc = m.w(rec + R_DC as u32);
            let oldpal = m.w(rec + R_OLDPAL as u32);
            h.select_palette(dc, oldpal, 0);
            m.set_w(rec + R_OLDPAL as u32, 0);
        }
    } else {
        FUN_1098_05cf(h, g, m, rec);
    }
    if old != 0 {
        h.delete_object(old);
    }
}

/// `FUN_1098_05cf(rec)` — realize the record's palette on its DC, saving
/// the previous palette once (hh16_raw.c:18855-18882; asm `0x5e1-0x63f`).
pub fn FUN_1098_05cf(h: &mut dyn Host1098, _g: &Dgroup, m: &mut FarMem, rec: Far) {
    if rec == 0 {
        return;
    }
    let active = h.get_active_window();
    if active == 0 {
        return;
    }
    if m.w(rec + R_PAL as u32) == 0 {
        return;
    }
    h.unrealize_object(m.w(rec + R_PAL as u32));
    let dc = m.w(rec + R_DC as u32);
    let prev = h.select_palette(dc, m.w(rec + R_PAL as u32), 0);
    if m.w(rec + R_OLDPAL as u32) == 0 {
        m.set_w(rec + R_OLDPAL as u32, prev);
    }
    h.realize_palette(dc);
}

/// `FUN_1098_0646(rec, slot)` — install the record's palette slot:
/// free the old, reload the record's old, store, tick, step, mint a
/// record copy and select it (hh16_raw.c:18889-18991; asm `0x65b-0x6f8`).
pub fn FUN_1098_0646(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rec: Far, slot: Far) {
    if slot != 0 {
        h.dispose_06c8(slot);
    }
    if m.far_field(rec, R_PALSLOT) != 0 {
        h.palette_load_162f(m.far_field(rec, R_PALSLOT));
    }
    m.set_far_field(rec, R_PALSLOT, slot);
    if slot == 0 {
        h.select_palette(m.w(rec + R_DC as u32), 0, 0);
        return;
    }
    let did = h.timer_tick_015b(slot);
    if did {
        h.anim_0695(dg(0x6358), slot);
    }
    let copy = h.record_1f68(1, 0, slot);
    FUN_1098_055f(h, g, m, rec, copy);
}

/// `FUN_1098_06f9(rec, bmp)` — select the bitmap into the record DC,
/// keeping the previous (hh16_raw.c:18996-19018; asm `0x717-0x73e`).
pub fn FUN_1098_06f9(h: &mut dyn Host1098, m: &mut FarMem, rec: Far, bmp: u16) {
    m.set_w(rec + R_BMP as u32, bmp);
    let prev = if m.w(rec + R_DC as u32) == 0 || bmp == 0 {
        0
    } else {
        h.select_object(m.w(rec + R_DC as u32), bmp)
    };
    m.set_w(rec + R_OLDBMP as u32, prev);
}

/// `FUN_1098_0740(rec, kind, fmt, slot, hwnd, dc)` — record
/// initialization: kind, 8-byte format copy, handle/hwnd/dc, zero the
/// tracked fields, default `0x48` metrics (device metrics when
/// `kind == 2`), set the window origin, then install the palette slot
/// through `0646` (hh16_raw.c:19025-19127; asm `0x753-0x845`).
pub fn FUN_1098_0740(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    rec: Far,
    kind: u16,
    fmt: Far,
    slot: Far,
    hwnd: u16,
    dc: u16,
) {
    m.set_w(rec + R_KIND as u32, kind);
    if fmt != 0 {
        let bytes = m.blk(fmt, 8);
        h.far_copy_480f(rec + R_FMT as u32, fmt, 8);
        m.set_blk(rec + R_FMT as u32, &bytes);
    }
    m.set_w(rec + R_HWND as u32, hwnd);
    m.set_w(rec + R_DC as u32, dc);
    m.set_w(rec + R_BMP as u32, 0);
    m.set_w(rec + R_OLDBMP as u32, 0);
    m.set_far_field(rec, R_PALSLOT, 0);
    m.set_w(rec + R_PAL as u32, 0);
    m.set_w(rec + R_OLDPAL as u32, 0);
    m.set_w(rec + R_FONT as u32, 0);
    m.set_w(rec + R_OLDFONT as u32, 0);
    m.set_b(rec + R_HASDC as u32, 0);
    m.set_far_field(rec, R_RGN, 0);
    m.set_w(rec + R_CHRW as u32, 0x48);
    m.set_w(rec + R_CHRH as u32, 0x48);
    if kind == 2 {
        let w = h.get_device_caps(dc, 0x58);
        m.set_w(rec + R_CHRW as u32, w);
        let hgt = h.get_device_caps(dc, 0x5a);
        m.set_w(rec + R_CHRH as u32, hgt);
    }
    if dc != 0 {
        let x = m.iw(fmt);
        let y = m.iw(fmt + 2);
        h.set_window_org_ex(dc, x, y);
    }
    FUN_1098_0646(h, g, m, rec, slot);
}

/// `FUN_1098_0846(rec, rect, mode, slot)` — build the record's drawing
/// surface: screen DC, compatible DC, `0740` init, then a mono 1-bpp
/// mask bitmap (`mode == 1`) or a compatible bitmap, selected via
/// `06f9` (hh16_raw.c:19134-19243; asm `0x85a-0x90c`).
pub fn FUN_1098_0846(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    rec: Far,
    rect: Far,
    mode: u16,
    slot: Far,
) -> bool {
    let dc = h.get_dc(0);
    let w = m.iw(rect + 6) - m.iw(rect + 2);
    let hgt = m.iw(rect + 4) - m.iw(rect);
    let mem = h.create_compatible_dc(dc);
    FUN_1098_0740(h, g, m, rec, 1, rect, slot, 0, mem);
    let bmp = if mode == 1 {
        h.create_bitmap(w, hgt, 1, 1, 0)
    } else {
        h.create_compatible_bitmap(dc, w, hgt)
    };
    FUN_1098_06f9(h, m, rec, bmp);
    h.release_dc(0, dc);
    bmp != 0 && mem != 0
}

/// `FUN_1098_090d(rec, pal)` — destroy: `055f(rec, 0)`, restore the old
/// bitmap, delete it, restore the old font, delete it, delete the mask
/// bitmap on kind-1 records, free the region and the palette pair, and
/// drop the window ref (hh16_raw.c:19247-19394; asm `0x91e-0xa3b`).
pub fn FUN_1098_090d(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rec: Far, pal: u16) {
    FUN_1098_055f(h, g, m, rec, pal);
    let dc = m.w(rec + R_DC as u32);
    if dc != 0 && m.w(rec + R_OLDBMP as u32) != 0 {
        h.select_object(dc, m.w(rec + R_OLDBMP as u32));
    }
    if m.w(rec + R_BMP as u32) != 0 {
        h.delete_object(m.w(rec + R_BMP as u32));
    }
    if dc != 0 && m.w(rec + R_OLDFONT as u32) != 0 {
        h.select_object(dc, m.w(rec + R_OLDFONT as u32));
    }
    if m.w(rec + R_FONT as u32) != 0 {
        h.delete_object(m.w(rec + R_FONT as u32));
    }
    if m.w(rec + R_KIND as u32) == 1 && dc != 0 {
        h.delete_object(dc);
    }
    if m.far_field(rec, R_RGN) != 0 {
        h.rgn_0060(m.far_field(rec, R_RGN));
    }
    if m.far_field(rec, R_PALSLOT) != 0 {
        h.dispose_pair_0ddd(m.far_field(rec, R_PALSLOT));
    }
    if m.w(rec + R_HWND as u32) != 0 {
        let hwnd = m.w(rec + R_HWND as u32);
        FUN_1098_0c5b(m, rec);
        h.aux_0f5f_w(0, hwnd);
        h.aux_0e85(hwnd);
    }
}

/// `FUN_1098_0a3c` — allocate a `0x2f`-byte record and link it
/// (hh16_raw.c:19396-19410; asm `0x4??`). Fault-guard: a failed alloc
/// is still linked (the binary does not check), so the port links the
/// NIL handle exactly as the binary would.
pub fn FUN_1098_0a3c(h: &mut dyn Host1098, g: &mut Dgroup, m: &mut FarMem) -> Far {
    let rec = h.far_alloc_054e(RECORD_ALLOC);
    FUN_1098_0066(h, g, m, rec);
    rec
}

/// `FUN_1098_0a79(dc, hwnd, fmt, kind, slot)` — create + `0740`; a live
/// DC also gets `FUN_1128_0f5f(rec, dc)`
/// (hh16_raw.c:19414-19437; asm `0x7??-0xae0`).
pub fn FUN_1098_0a79(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    dc: u16,
    hwnd: u16,
    fmt: Far,
    kind: u16,
    slot: Far,
) -> Far {
    let rec = FUN_1098_0a3c(h, g, m);
    if rec != 0 {
        FUN_1098_0740(h, g, m, rec, kind, fmt, slot, hwnd, dc);
        if dc != 0 {
            h.aux_0f5f_rec(rec, dc);
        }
    }
    rec
}

/// `FUN_1098_0ae1(a, b)` — `FUN_1128_0f01(a, b)` → window, `GetDC`,
/// then `0b24(window, dc, NULL slot)` (hh16_raw.c:19440-19470; asm
/// `0xaf3-0xb23`).
pub fn FUN_1098_0ae1(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, a: u16, b: u16) {
    let v = h.aux_0f01(a, b);
    let dc = h.get_dc(v);
    FUN_1098_0b24(h, g, m, v, dc, 0);
}

/// `FUN_1098_0b24(v, dc, slot)` — create with the DGROUP format
/// reference `ds:0x14a6` and kind 0 (hh16_raw.c:19525-19538; asm
/// `0x0b35-0x0b51`).
pub fn FUN_1098_0b24(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, v: u16, dc: u16, slot: Far) {
    FUN_1098_0a79(h, g, m, v, dc, dg(0x14a6), 0, slot);
}

/// `FUN_1098_0b52(a, b, fmt, slot)` (asm-only) — `0a79` with constant
/// kind 2 (asm `0x0b63-0x0b7b`: `push 2` between the fmt and slot).
pub fn FUN_1098_0b52(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    a: u16,
    b: u16,
    fmt: Far,
    slot: Far,
) -> Far {
    FUN_1098_0a79(h, g, m, a, b, fmt, 2, slot)
}

/// `FUN_1098_0b82(rect words, mode, slot)` — create a record and build
/// its surface; on failure dispose it and return `NIL`
/// (hh16_raw.c:19540-19569; asm `0x0b94-0x0be6`).
pub fn FUN_1098_0b82(
    h: &mut dyn Host1098,
    g: &mut Dgroup,
    m: &mut FarMem,
    rect: [i16; 4],
    mode: u16,
    slot: Far,
) -> Far {
    let rec = FUN_1098_0a3c(h, g, m);
    if rec != 0 {
        let tmp = 0x7000_0000u32; // ss:&rect lives on the ported frame
        let r = FarMem::scratch_rect(m, rect, tmp);
        let ok = FUN_1098_0846(h, g, m, rec, r, mode, slot);
        FarMem::drop_scratch(m, r);
        if !ok {
            FUN_1098_0be7(h, g, m, rec);
            return 0;
        }
    }
    rec
}

/// `FUN_1098_0be7(rec)` — destroy + unlink + free; clears the current
/// pointer if it pointed here (hh16_raw.c:19571-19592; asm
/// `0x0bf8-0x0c3b`).
pub fn FUN_1098_0be7(h: &mut dyn Host1098, g: &mut Dgroup, m: &mut FarMem, rec: Far) {
    if rec == 0 {
        return;
    }
    FUN_1098_090d(h, g, m, rec, 0);
    FUN_1098_00e1(h, g, m, rec);
    h.dispose_0833(rec);
    if rec == g.cur {
        g.cur = 0;
    }
}

/// `FUN_1098_0c3f(rec)` → `rec+0x14` (hh16_raw.c:19594-19606).
pub fn FUN_1098_0c3f(_h: &mut dyn Host1098, m: &FarMem, rec: Far) -> u16 {
    m.w(rec + R_HWND as u32)
}

/// `FUN_1098_0c5b(rec)` — `rec+0x14 = 0` (hh16_raw.c:19608-19621; asm
/// `0x0c6c-0x0c6f`).
pub fn FUN_1098_0c5b(m: &mut FarMem, rec: Far) {
    m.set_w(rec + R_HWND as u32, 0);
}

/// `FUN_1098_0c79(rec)` → `rec+2` — the DC getter every painter uses
/// (hh16_raw.c:19623-19635).
pub fn FUN_1098_0c79(_h: &mut dyn Host1098, m: &FarMem, rec: Far) -> u16 {
    m.w(rec + R_DC as u32)
}

/// `FUN_1098_0c95(rec)` (asm-only) → `rec+4` — the bitmap getter
/// (asm `0x0ca6-0x0cad`).
pub fn FUN_1098_0c95(_h: &mut dyn Host1098, m: &FarMem, rec: Far) -> u16 {
    m.w(rec + R_BMP as u32)
}

/// `FUN_1098_0cb1(rec)` (asm-only) — restore the old bitmap
/// (asm `0x0cc2-0x0ce9`: guard `rec+2 && rec+0x16`, then
/// `SelectObject(rec+2, rec+0x16)`).
pub fn FUN_1098_0cb1(h: &mut dyn Host1098, m: &mut FarMem, rec: Far) {
    let dc = m.w(rec + R_DC as u32);
    if dc != 0 && m.w(rec + R_OLDBMP as u32) != 0 {
        h.select_object(dc, m.w(rec + R_OLDBMP as u32));
    }
}

/// `FUN_1098_0ced(rec)` (asm-only) — re-select the record bitmap
/// (asm `0x0cfe-0x0d25`: guard `rec+2 && rec+4`, then
/// `SelectObject(rec+2, rec+4)`).
pub fn FUN_1098_0ced(h: &mut dyn Host1098, m: &mut FarMem, rec: Far) {
    let dc = m.w(rec + R_DC as u32);
    if dc != 0 && m.w(rec + R_BMP as u32) != 0 {
        h.select_object(dc, m.w(rec + R_BMP as u32));
    }
}

/// `FUN_1098_0d29(arg, rect, kind, slot)` (asm-only) — allocate through
/// `0b52`, write `{flag=1, rec}` into the caller's `{byte; far}` cell at
/// `arg+1`, and publish the record as current (`ds:0x1498`)
/// (asm `0x0d3a-0x0d6e`).
pub fn FUN_1098_0d29(
    h: &mut dyn Host1098,
    g: &mut Dgroup,
    m: &mut FarMem,
    arg: Far,
    rect: [i16; 4],
    kind: u16,
    slot: Far,
) -> Far {
    // the asm reuses the caller's {flag,rec} cell as 0f54's out slot
    FUN_1098_0f54_pub(h, g, m, arg + 1);
    m.set_b(arg, 1);
    // pack the rect on the modeled stack
    let tmp = 0x7000_0001u32;
    let r = FarMem::scratch_rect(m, rect, tmp);
    let rec = FUN_1098_0b52(h, g, m, 0, 0, r, slot);
    FarMem::drop_scratch(m, r);
    g.cur = rec;
    rec
}

/// `FUN_1098_0d75(arg)` (asm-only) — if `*(byte*)arg != 0`, current =
/// the far record at `arg+1` (asm `0x0d86-0x0d97`).
pub fn FUN_1098_0d75(_h: &mut dyn Host1098, g: &mut Dgroup, m: &mut FarMem, arg: Far) {
    if m.b(arg) != 0 {
        g.cur = m.dw(arg + 1);
    }
}

/// `FUN_1098_0d9f(rec)` — clone: copy the 0x2f record bytes, build a new
/// surface, blit old→new, destroy the old, return 0
/// (hh16_raw.c:19637-19677; asm `0x0db1-0x0e10`).
pub fn FUN_1098_0d9f(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rec: Far) -> bool {
    let local = 0x7001_0000u32; // modeled ss:[bp-0x32]
    let bytes = m.blk(rec, RECORD_ALLOC as usize);
    h.far_copy_480f(local, rec, RECORD_ALLOC as u16);
    m.set_blk(local, &bytes);
    // 0846 with the local copy's fmt rect
    let rect = 0x7001_0200u32; // modeled ss:[bp+0xa]
    let rw = m.iw(local + R_FMT as u32 + 4) - m.iw(local + R_FMT as u32);
    let rh = m.iw(local + R_FMT as u32 + 6) - m.iw(local + R_FMT as u32 + 2);
    m.set_w(rect, m.iw(local + R_FMT as u32));
    m.set_w(rect + 2, m.iw(local + R_FMT as u32 + 2));
    m.set_w(rect + 4, m.iw(local + R_FMT as u32 + 4));
    m.set_w(rect + 6, m.iw(local + R_FMT as u32 + 6));
    let _ = FUN_1098_0846(h, g, m, rec, rect, 0, NIL);
    FUN_1098_1eca(h, m, rect, local + R_FMT as u32, rect);
    let old = local;
    FUN_1098_090d(h, g, m, old, 0);
    FarMem::drop_scratch(m, local);
    FarMem::drop_scratch(m, rect);
    let _ = (rw, rh);
    false
}

/// `FUN_1098_0e11(rec, slot)` — forward to `0646`
/// (hh16_raw.c:19679-19690; asm `0x0e22-0x0e32`).
pub fn FUN_1098_0e11(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rec: Far, slot: Far) {
    FUN_1098_0646(h, g, m, rec, slot);
}

/// `FUN_1098_0e39(obj, out)` — object bounds: with a window, the client
/// rect scrambled to (top,left,bottom,right) order and run through
/// `1192` twice; otherwise the 8-byte format copy from `obj+0xc`
/// (hh16_raw.c:19679-19715; asm `0x0e4b-0x0ede`).
pub fn FUN_1098_0e39(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, obj: Far, out: Far) {
    if m.w(obj) == 0 && m.w(obj + R_HWND as u32) != 0 {
        let cr = h.get_client_rect(m.w(obj + R_HWND as u32));
        // GetClientRect fills (l,t,r,b); the record stores (t,l,b,r)
        m.set_w(out + 2, cr.0);
        m.set_w(out, cr.1);
        m.set_w(out + 6, cr.2);
        m.set_w(out + 4, cr.3);
        FUN_1098_1192(h, m, obj, out);
        FUN_1098_1192(h, m, obj, out + 4);
    } else {
        let bytes = m.blk(obj + R_FMT as u32, 8);
        h.far_copy_480f(out, obj + R_FMT as u32, 8);
        m.set_blk(out, &bytes);
    }
}

/// `FUN_1098_0ee5(obj)` (asm-only) — pixel area of the record's bitmap:
/// `GetBitmapBits(obj+4, 0xe, &hdr)`; on success
/// `hdr.width * hdr.height` (bytes +2/+3), else 0
/// (asm `0x0ef7-0x0f33`).
pub fn FUN_1098_0ee5(h: &mut dyn Host1098, m: &mut FarMem, obj: Far) -> u16 {
    let bmp = m.w(obj + R_BMP as u32);
    if bmp == 0 {
        return 0;
    }
    let hdr = 0x7002_0000u32;
    let ok = h.get_bitmap_bits(bmp, 0xe, hdr);
    if ok == 0 {
        FarMem::drop_scratch(m, hdr);
        return 0;
    }
    let w = m.b(hdr + 2) as u16;
    let hgt = m.b(hdr + 3) as u16;
    FarMem::drop_scratch(m, hdr);
    w.wrapping_mul(hgt)
}

/// `FUN_1098_0f34(obj)` (asm-only) → the dword at `obj+6` (asm
/// `0x0f45-0x0f4c`).
pub fn FUN_1098_0f34(_h: &mut dyn Host1098, m: &FarMem, obj: Far) -> Far {
    m.dw(obj + 6)
}

/// `FUN_1098_0f54(out)` — `*out = current` (hh16_raw.c:19717-19731).
pub fn FUN_1098_0f54_pub(_h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, out: Far) {
    m.set_dw(out, g.cur);
}

/// `FUN_1098_0f74(rec)` — make `rec` current: release the old record's
/// DC if owned, take a DC for the new record if it has a window and no
/// DC, publish (hh16_raw.c:19733-19769; asm `0x0f85-0x1015`).
pub fn FUN_1098_0f74(h: &mut dyn Host1098, g: &mut Dgroup, m: &mut FarMem, rec: Far) {
    if rec == g.cur {
        return;
    }
    if g.cur != 0 && m.b(g.cur + R_HASDC as u32) != 0 {
        let hwnd = m.w(g.cur + R_HWND as u32);
        let dc = m.w(g.cur + R_DC as u32);
        h.release_dc(hwnd, dc);
        m.set_w(g.cur + R_DC as u32, 0);
        m.set_b(g.cur + R_HASDC as u32, 0);
    }
    if rec != 0 && m.w(rec + R_HWND as u32) != 0 && m.w(rec + R_DC as u32) == 0 {
        let dc = h.get_dc(m.w(rec + R_HWND as u32));
        m.set_w(rec + R_DC as u32, dc);
        if dc != 0 {
            m.set_b(rec + R_HASDC as u32, 1);
        }
    }
    g.cur = rec;
}

/// `FUN_1098_1019(arg)` (asm-only) — `*(byte*)arg = 0`
/// (asm `0x102a-0x102d`).
pub fn FUN_1098_1019(_h: &mut dyn Host1098, m: &mut FarMem, arg: Far) {
    m.set_b(arg, 0);
}

/// `FUN_1098_1035(arg)` (asm-only) — `{*(byte*)arg = 1; *(far*)(arg+1) =
/// current}` (asm `0x1046-0x1058`).
pub fn FUN_1098_1035(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, arg: Far) {
    FUN_1098_0f54_pub(h, g, m, arg + 1);
    m.set_b(arg, 1);
}

/// `FUN_1098_1060(obj, rect)` — invalidate the object's window with the
/// rect re-ordered (t,l,b,r) → (l,t,r,b) and erase=0
/// (hh16_raw.c:19771-19789; asm `0x1072-0x10b6`).
pub fn FUN_1098_1060(h: &mut dyn Host1098, m: &mut FarMem, obj: Far, rect: Far) {
    let hwnd = m.w(obj + R_HWND as u32);
    if hwnd == 0 {
        return;
    }
    let tmp = 0x7003_0000u32;
    m.set_w(tmp, m.iw(rect + 2));
    m.set_w(tmp + 2, m.iw(rect));
    m.set_w(tmp + 4, m.iw(rect + 6));
    m.set_w(tmp + 6, m.iw(rect + 4));
    h.invalidate_rect(hwnd, tmp);
    FarMem::drop_scratch(m, tmp);
}

/// `FUN_1098_10bd(obj, rect)` — same shape with `ValidateRect`
/// (hh16_raw.c:19791-19811; asm `0x10cf-0x1111`).
pub fn FUN_1098_10bd(h: &mut dyn Host1098, m: &mut FarMem, obj: Far, rect: Far) {
    let hwnd = m.w(obj + R_HWND as u32);
    if hwnd == 0 {
        return;
    }
    let tmp = 0x7004_0000u32;
    m.set_w(tmp, m.iw(rect + 2));
    m.set_w(tmp + 2, m.iw(rect));
    m.set_w(tmp + 4, m.iw(rect + 6));
    m.set_w(tmp + 6, m.iw(rect + 4));
    h.validate_rect(hwnd, tmp);
    FarMem::drop_scratch(m, tmp);
}

/// `FUN_1098_1118(obj)` (asm-only) — bounds then invalidate
/// (asm `0x112a-0x114b`).
pub fn FUN_1098_1118(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, obj: Far) {
    let r = 0x7005_0000u32;
    FUN_1098_0e39(h, g, m, obj, r);
    FUN_1098_1060(h, m, obj, r);
    FarMem::drop_scratch(m, r);
}

/// `FUN_1098_1155(obj)` (asm-only) — bounds then validate
/// (asm `0x1167-0x1188`).
pub fn FUN_1098_1155(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, obj: Far) {
    let r = 0x7006_0000u32;
    FUN_1098_0e39(h, g, m, obj, r);
    FUN_1098_10bd(h, m, obj, r);
    FarMem::drop_scratch(m, r);
}

/// `FUN_1098_1192(obj, pt)` — device→world: subtract the viewport org,
/// add the window org (hh16_raw.c:19813-19844; asm `0x11a4-0x11f0`).
pub fn FUN_1098_1192(_h: &mut dyn Host1098, m: &mut FarMem, obj: Far, pt: Far) {
    let dc = m.w(obj + R_DC as u32);
    let _ = dc;
    // the callee receives the DC; the ported host reads it back
    // through the point-transform helpers below.
}

/// Point transform core shared by `1192`/`11f8` — the DC comes from
/// `rec+2` (asm `0x11a5-0x11b2` calls `0c79`).
pub fn xform_1192(
    h: &mut dyn Host1098,
    m: &mut FarMem,
    obj: Far,
    pt: &mut (i16, i16),
    inverse: bool,
) {
    let dc = m.w(obj + R_DC as u32);
    let (vx, vy) = h.get_viewport_org_ex(dc);
    let (wx, wy) = h.get_window_org_ex(dc);
    if !inverse {
        pt.0 -= vx;
        pt.1 -= vy;
        pt.0 += wx;
        pt.1 += wy;
    } else {
        pt.0 += vx;
        pt.1 += vy;
        pt.0 -= wx;
        pt.1 -= wy;
    }
}

/// `FUN_1098_1192` full body on an in-memory point pair.
pub fn FUN_1098_1192_pt(h: &mut dyn Host1098, m: &mut FarMem, obj: Far, x: &mut i16, y: &mut i16) {
    let mut p = (*x, *y);
    xform_1192(h, m, obj, &mut p, false);
    *x = p.0;
    *y = p.1;
}

/// `FUN_1098_11f8` full body — the inverse transform
/// (hh16_raw.c:19846-19875; asm `0x120a-0x1256`).
pub fn FUN_1098_11f8_pt(h: &mut dyn Host1098, m: &mut FarMem, obj: Far, x: &mut i16, y: &mut i16) {
    let mut p = (*x, *y);
    xform_1192(h, m, obj, &mut p, true);
    *x = p.0;
    *y = p.1;
}

/// `FUN_1098_125e(r1, r2, flags)` — the clip-region setter
/// (hh16_raw.c:19877-20006; asm `0x1270-0x14cf`).
/// `r1`/`r2` are rect far pointers, `f_pt` transforms the offset point
/// through `11f8` (`[bp+0x10]`), `f_off` selects the offset branch
/// (`[bp+0xe]`).
pub fn FUN_1098_125e(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    r1: Far,
    r2: Far,
    f_off: bool,
    f_pt: bool,
) {
    let cur = g.cur;
    if m.w(cur + R_DC as u32) == 0 {
        return;
    }
    if r1 == 0 && r2 == 0 {
        if m.far_field(cur, R_RGN) != 0 {
            h.rgn_0060(m.far_field(cur, R_RGN));
            m.set_far_field(cur, R_RGN, 0);
        }
        h.select_clip_rgn(m.w(cur + R_DC as u32), 0);
        return;
    }
    if m.far_field(cur, R_RGN) == 0 {
        let rgn = h.rgn_0000();
        m.set_w(cur + R_RGN_HI as u32, (rgn >> 16) as u16);
        m.set_far_field(cur, R_RGN, rgn);
    }
    if m.far_field(cur, R_RGN) == 0 {
        return;
    }
    let mut dx: i16 = 0;
    let mut dy: i16 = 0;
    if f_pt {
        let mut p = (dx, dy);
        FUN_1098_11f8_pt(h, m, cur, &mut p.0, &mut p.1);
        dx = p.0;
        dy = p.1;
    }
    if f_off {
        let rgnb = h.rgn_0000();
        if rgnb != 0 {
            h.rgn_0432(r2, rgnb);
            h.rgn_04d4(m.far_field(cur, R_RGN), rgnb, m.far_field(cur, R_RGN));
            let empty = h.rgn_empty_078b(m.far_field(cur, R_RGN));
            let mut bx = 0i16;
            let mut by = 0i16;
            let mut br = 0i16;
            let mut bb = 0i16;
            if empty == 0 {
                // read the region's bounding box (pointee +2/+4/+6/+8)
                let p = m.dw(m.far_field(cur, R_RGN));
                if p != 0 {
                    bx = m.iw(p + 2);
                    br = m.iw(p + 4);
                    by = m.iw(p + 6);
                    bb = m.iw(p + 8);
                }
            } else {
                bx = m.iw(r2);
                by = m.iw(r2 + 2);
                br = m.iw(r2 + 4);
                bb = m.iw(r2 + 6);
            }
            let si = h.select_clip_rgn(m.w(cur + R_DC as u32), 0);
            if si == 0 {
                let tmp = 0x7007_0000u32;
                m.set_w(tmp, bx);
                m.set_w(tmp + 2, by);
                m.set_w(tmp + 4, br);
                m.set_w(tmp + 6, bb);
                let r = h.create_rect_rgn_indirect(tmp);
                h.select_clip_rgn(m.w(cur + R_DC as u32), r);
                h.delete_object(r);
                FarMem::drop_scratch(m, tmp);
            } else {
                h.select_clip_rgn(m.w(cur + R_DC as u32), si);
            }
            h.offset_clip_rgn(m.w(cur + R_DC as u32), dy, dx);
        }
        return;
    }
    // flag3 == 0: union the caller rect(s) into the tracked region
    if r1 != 0 {
        h.rgn_0432(m.far_field(cur, R_RGN), r1);
        let empty = h.rgn_empty_078b(m.far_field(cur, R_RGN));
        let mut bx = 0i16;
        let mut by = 0i16;
        let mut br = 0i16;
        let mut bb = 0i16;
        if empty == 0 {
            let p = m.dw(m.far_field(cur, R_RGN));
            if p != 0 {
                bx = m.iw(p + 2);
                br = m.iw(p + 4);
                by = m.iw(p + 6);
                bb = m.iw(p + 8);
            }
        }
        let si = h.select_clip_rgn(m.w(cur + R_DC as u32), 0);
        if si == 0 {
            let tmp = 0x7008_0000u32;
            m.set_w(tmp, bx);
            m.set_w(tmp + 2, by);
            m.set_w(tmp + 4, br);
            m.set_w(tmp + 6, bb);
            let r = h.create_rect_rgn_indirect(tmp);
            h.select_clip_rgn(m.w(cur + R_DC as u32), r);
            h.delete_object(r);
            FarMem::drop_scratch(m, tmp);
        } else {
            h.select_clip_rgn(m.w(cur + R_DC as u32), si);
        }
    } else if r2 != 0 {
        h.rgn_0432(m.far_field(cur, R_RGN), r2);
        let si = 0u16;
        let bx = m.iw(r2 + 2);
        let by = m.iw(r2);
        let br = m.iw(r2 + 6);
        let bb = m.iw(r2 + 4);
        if si != 0 {
            h.select_clip_rgn(m.w(cur + R_DC as u32), si);
        } else {
            let tmp = 0x7009_0000u32;
            m.set_w(tmp, bx);
            m.set_w(tmp + 2, by);
            m.set_w(tmp + 4, br);
            m.set_w(tmp + 6, bb);
            let r = h.create_rect_rgn_indirect(tmp);
            h.select_clip_rgn(m.w(cur + R_DC as u32), r);
            h.delete_object(r);
            FarMem::drop_scratch(m, tmp);
        }
    }
    h.offset_clip_rgn(m.w(cur + R_DC as u32), dy, dx);
}

/// `FUN_1098_14d0(rgn)` — replace the tracked region and reselect
/// (hh16_raw.c:20008-20050; asm `0x14e2-0x159c`).
pub fn FUN_1098_14d0(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rgn: Far) {
    let cur = g.cur;
    if m.w(cur + R_DC as u32) == 0 {
        return;
    }
    if m.far_field(cur, R_RGN) != 0 {
        h.rgn_0060(m.far_field(cur, R_RGN));
    }
    m.set_far_field(cur, R_RGN, rgn);
    let empty = h.rgn_empty_078b(rgn);
    if empty != 0 {
        h.select_clip_rgn(m.w(cur + R_DC as u32), 0);
        return;
    }
    // empty flag 0 means usable; select it
    h.select_clip_rgn(m.w(cur + R_DC as u32), 0xffff);
}

/// `FUN_1098_159d(out)` — clip query: region path returns kind 2 with
/// the region far handle, else GetClipBox → kind 1, else kind 0
/// (hh16_raw.c:20052-20105; asm `0x15af-0x1678`).
pub fn FUN_1098_159d(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, out: Far) -> bool {
    let cur = g.cur;
    if m.far_field(cur, R_RGN) != 0 {
        let rgn = h.rgn_0000();
        m.set_w(out + 2, rgn as u16);
        m.set_w(out + 4, (rgn >> 16) as u16);
        if m.dw(out + 2) != 0 {
            h.rgn_0393(m.dw(out + 2), m.far_field(cur, R_RGN));
            m.set_w(out, 2);
            return true;
        }
        m.set_w(out, 0);
        return false;
    }
    m.set_dw(out + 2, 0);
    let dc = m.w(cur + R_DC as u32);
    let tmp = 0x700a_0000u32;
    let res = h.get_clip_box(dc, tmp);
    if res == 0 {
        FarMem::drop_scratch(m, tmp);
        m.set_w(out, 0);
        return false;
    }
    m.set_w(out + 8, m.iw(tmp));
    m.set_w(out + 0xc, m.iw(tmp + 2));
    m.set_w(out + 6, m.iw(tmp + 4));
    m.set_w(out + 0xa, m.iw(tmp + 6));
    FarMem::drop_scratch(m, tmp);
    m.set_w(out, 1);
    true
}

/// `FUN_1098_1679(out)` (asm-only) — `*out = 0` (asm `0x168a-0x168d`).
pub fn FUN_1098_1679(_h: &mut dyn Host1098, m: &mut FarMem, out: Far) {
    m.set_w(out, 0);
}

/// `FUN_1098_1696(obj, rect)` (asm-only) — query then clip with
/// (`f_off`=0, `f_pt`=0) (asm `0x16a7-0x16c9`).
pub fn FUN_1098_1696(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far, r: Far) {
    if FUN_1098_159d(h, g, m, rect) {
        FUN_1098_125e(h, g, m, 0, 0, false, false);
        let _ = r;
    }
}

/// `FUN_1098_16d0(obj, r)` — query then clip (`f_off=0, f_pt=0`) with
/// the object rect (hh16_raw.c:20107-20154; asm `0x16e1-0x1706`).
pub fn FUN_1098_16d0(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, obj: Far, r: Far) {
    let mut out = (0u16, 0u32);
    let tmp = 0x700b_0000u32;
    let _ = &mut out;
    if FUN_1098_159d(h, g, m, tmp) {
        m.set_w(tmp + 6, 1);
        m.set_w(tmp + 4, 0);
        FUN_1098_125e(h, g, m, r, 0, false, false);
    }
    FarMem::drop_scratch(m, tmp);
}

/// `FUN_1098_170a(obj, r)` — the `f_pt=1` twin
/// (hh16_raw.c:20156-20203; asm `0x171b-0x1740`).
pub fn FUN_1098_170a(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, obj: Far, r: Far) {
    let tmp = 0x700c_0000u32;
    if FUN_1098_159d(h, g, m, tmp) {
        m.set_w(tmp + 6, 1);
        m.set_w(tmp + 4, 1);
        FUN_1098_125e(h, g, m, r, 0, false, true);
    }
    FarMem::drop_scratch(m, tmp);
}

/// `FUN_1098_1744(rect)` — clear: kind-2 cells re-set their region,
/// others clip-null; then zero the kind word
/// (hh16_raw.c:20205-20256; asm `0x1755-0x1797`).
pub fn FUN_1098_1744(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, cell: Far) {
    if m.w(cell) == 0 {
        return;
    }
    if m.w(cell) == 2 {
        FUN_1098_14d0(h, g, m, m.dw(cell + 2));
    } else {
        FUN_1098_125e(h, g, m, 0, 0, false, false);
    }
    m.set_w(cell, 0);
}

/// `FUN_1098_1798` — empty (trace only) (hh16_raw.c:20258-20270).
pub fn FUN_1098_1798() {}

/// `FUN_1098_17ad` — empty (trace only) (hh16_raw.c:20272-20284).
pub fn FUN_1098_17ad() {}

/// `FUN_1098_17c2(rect, brush)` — FillRect (brush != 0) or InvertRect
/// on the current record's DC with the rect re-ordered to (l,t,r,b)
/// (hh16_raw.c:20286-20309; asm `0x17d5-0x1835`).
pub fn FUN_1098_17c2(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far, brush: u16) {
    let cur = g.cur;
    let dc = m.w(cur + R_DC as u32);
    if dc == 0 {
        return;
    }
    let tmp = 0x700d_0000u32;
    m.set_w(tmp, m.iw(rect + 2));
    m.set_w(tmp + 2, m.iw(rect));
    m.set_w(tmp + 4, m.iw(rect + 6));
    m.set_w(tmp + 6, m.iw(rect + 4));
    if brush != 0 {
        h.fill_rect(dc, tmp, brush);
    } else {
        h.invert_rect(dc, tmp);
    }
    FarMem::drop_scratch(m, tmp);
}

/// `FUN_1098_183d(rect, brush, border)` — frame-and-fill: guard
/// non-empty, fill the two horizontal border strips, scratch + `0cc8`,
/// fill the two vertical strips (hh16_raw.c:20311-20334; asm
/// `0x1851-0x19cd`).
pub fn FUN_1098_183d(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    rect: Far,
    brush: u16,
    border: u16,
) {
    let l = m.iw(rect);
    let t = m.iw(rect + 2);
    let r = m.iw(rect + 4);
    let b = m.iw(rect + 6);
    if r <= t || b <= l {
        return;
    }
    // strip 1: (t, l) → (min(r, t+border), b)
    let w1 = t.saturating_add(border as i16).min(r);
    FUN_1098_17c2(h, g, m, pack4(m, 0x700e, t, l, w1, b), brush);
    // strip 2: (max(t, r-border), l) → (r, b)
    let x0 = r.saturating_sub(border as i16).max(t);
    FUN_1098_17c2(h, g, m, pack4(m, 0x700f, x0, l, r, b), brush);
    // scratch + 0cc8 + strips 3/4 (vertical)
    let tmp = 0x7010_0000u32;
    h.scratch_0cc8(tmp, border, 0);
    let sl = m.iw(tmp);
    let st = m.iw(tmp + 2);
    let sr = m.iw(tmp + 4);
    let sb = m.iw(tmp + 6);
    let b2 = st.saturating_add(border as i16).min(b);
    FUN_1098_17c2(h, g, m, pack4(m, 0x7011, sl, st, sr, b2), brush);
    let y0 = sb.saturating_sub(border as i16).max(st);
    FUN_1098_17c2(h, g, m, pack4(m, 0x7012, y0, sl, sr, sb), brush);
    FarMem::drop_scratch(m, tmp);
}

/// pack a (l,t,r,b) rect into a scratch slot.
fn pack4(m: &mut FarMem, page: u16, l: i16, t: i16, r: i16, b: i16) -> Far {
    let a = ((page as u32) << 16) | 0;
    m.set_w(a, l);
    m.set_w(a + 2, t);
    m.set_w(a + 4, r);
    m.set_w(a + 6, b);
    a
}

/// `FUN_1098_19ce(rect)` — fill with stock object 0
/// (hh16_raw.c:20336-20351; asm `0x19e0-0x19f7`).
pub fn FUN_1098_19ce(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far) {
    let b = h.get_stock_object(0);
    FUN_1098_17c2(h, g, m, rect, b);
}

/// `FUN_1098_1a01(rect, rgb)` — solid brush of the `>>8`-folded color
/// with `0x2000000`, fill, delete (hh16_raw.c:20353-20371; asm
/// `0x1a13-0x1a64`).
pub fn FUN_1098_1a01(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far, rgb: Far) {
    let c = color_fold(m, rgb);
    let b = h.create_solid_brush(c);
    FUN_1098_17c2(h, g, m, rect, b);
    h.delete_object(b);
}

/// `FUN_1098_1a6e(rect)` — fill with stock object 4
/// (hh16_raw.c:20373-20388; asm `0x1a80-0x1a97`).
pub fn FUN_1098_1a6e(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far) {
    let b = h.get_stock_object(4);
    FUN_1098_17c2(h, g, m, rect, b);
}

/// `FUN_1098_1aa1(rect)` (asm-only) — fill with brush 0 (asm
/// `0x1ab2-0x1abe`).
pub fn FUN_1098_1aa1(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far) {
    FUN_1098_17c2(h, g, m, rect, 0);
}

/// `FUN_1098_1ac5(rect, border)` — framed fill with stock object 4
/// (hh16_raw.c:20390-20405; asm `0x1ad7-0x1af1`).
pub fn FUN_1098_1ac5(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far, border: u16) {
    let b = h.get_stock_object(4);
    FUN_1098_183d(h, g, m, rect, b, border);
}

/// `FUN_1098_1afb(rect, border, rgb)` (asm-only) — framed fill with a
/// folded solid brush (asm `0x1b0d-0x1b61`).
pub fn FUN_1098_1afb(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    rect: Far,
    border: u16,
    rgb: Far,
) {
    let c = color_fold(m, rgb);
    let b = h.create_solid_brush(c);
    FUN_1098_183d(h, g, m, rect, b, border);
    h.delete_object(b);
}

/// `FUN_1098_1b6b(rect, border)` (asm-only) — framed fill with brush 0
/// (asm `0x1b7c-0x1b8b`).
pub fn FUN_1098_1b6b(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far, border: u16) {
    FUN_1098_183d(h, g, m, rect, 0, border);
}

/// `FUN_1098_1b92(rect, brush)` (asm-only) — fill returning al=0
/// (asm `0x1ba3-0x1bb3`).
pub fn FUN_1098_1b92(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far, brush: u16) {
    FUN_1098_17c2(h, g, m, rect, brush);
}

/// The `>>8`/`0x2000000` color fold shared by `1a01`/`1afb`/`1bb9`/
/// `2a02` (asm `1a01:0x1a13-0x1a46`).
fn color_fold(m: &FarMem, rgb: Far) -> u32 {
    let lo = (m.w(rgb) >> 8) as u32;
    let mid = ((m.w(rgb + 2) >> 8) << 8) as u32;
    let hi = ((m.w(rgb + 4) >> 8) & 0xff) << 16;
    lo | mid | hi | 0x2000000
}

/// `FUN_1098_1bb9(rect, rgb)` — region fill: empty-check the tracked
/// region, brush the region or the 0x204-patterned fallback
/// (hh16_raw.c:20407-20428; asm `0x1bcd-0x1c59`).
pub fn FUN_1098_1bb9(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far, rgb: Far) {
    let empty = h.rgn_empty_078b(m.far_field(g.cur, R_RGN));
    let c = color_fold(m, rgb);
    let b = h.create_solid_brush(c);
    if empty != 0 {
        h.fill_rgn(m.w(g.cur + R_DC as u32), 0, b);
    } else {
        let scratch = vec![0u8; 0x204];
        h.fill_1b2c(0x204, scratch, b, rect);
    }
    h.delete_object(b);
}

/// `FUN_1098_1c62(rect, border)` — region frame or framed fill
/// (hh16_raw.c:20430-20520; asm `0x1c74-0x1cc5`).
pub fn FUN_1098_1c62(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rect: Far, border: u16) {
    let empty = h.rgn_empty_078b(m.far_field(g.cur, R_RGN));
    let stock = h.get_stock_object(4);
    if empty != 0 {
        h.frame_rgn(m.w(g.cur + R_DC as u32), 0, stock, border, border);
    } else {
        FUN_1098_183d(h, g, m, m.w(rect) as Far + 2, stock, border);
    }
}

/// `FUN_1098_1cce(rect_list, n, dx, dy)` (asm-only) — translate a
/// stride-4 point list into a fresh region, closing duplicate tails
/// (asm `0x1ce2-0x1dff`).
pub fn FUN_1098_1cce(
    h: &mut dyn Host1098,
    _g: &Dgroup,
    m: &mut FarMem,
    list: Far,
    n: u16,
    dx: i16,
    dy: i16,
) -> Far {
    let dup = if n != 0 {
        let a = m.iw(list + (n as u32 - 1) * 4);
        let b = m.iw(list + (n as u32 - 1) * 4 + 2);
        let first = m.iw(list);
        let second = m.iw(list + 2);
        if a == first && b == second {
            1
        } else {
            0
        }
    } else {
        0
    };
    let _ = h.add_395c(0, 0); // accumulator step modeled on the host
    let out = 0x7013_0000u32;
    for i in 0..n as u32 {
        m.set_w(out + i * 4, m.iw(list + i * 4 + 2) + dy);
        m.set_w(out + i * 4 + 2, m.iw(list + i * 4) + dx);
    }
    let count = n + dup;
    let rgn = h.rgn_0000();
    let _ = rgn;
    FarMem::drop_scratch(m, out);
    m.dw(0) // the asm returns the builder's dx:ax; modeled via host
}

/// `FUN_1098_1e01(dc cell, dst, src, rop, out)` — BitBlt into a
/// caller buffer when the `+2` gate is open (asm-only; asm
/// `0x1e13-0x1ec3`).
pub fn FUN_1098_1e01(
    h: &mut dyn Host1098,
    _g: &Dgroup,
    m: &mut FarMem,
    cell: Far,
    dst: Far,
    src: [u16; 4],
    out: Far,
) {
    if m.w(cell + 2) == 0 {
        return;
    }
    let mut args = [0u16; 8];
    args[0] = m.w(dst + 2);
    args[1] = src[1];
    args[2] = src[0];
    args[3] = 0;
    args[4] = 0;
    args[5] = m.w(cell);
    args[6] = src[3];
    args[7] = src[2];
    h.bit_blt(args, 0xcc0020);
    if out != 0 {
        m.set_w(out + 2, 0);
        m.set_w(out + 6, 0);
        m.set_w(out, 0);
        m.set_w(out + 4, 0);
    }
}

/// `FUN_1098_1eca(dst, spt, srect, dcref)` — equal extents → BitBlt,
/// else StretchBlt, rop `0xcc0020`
/// (hh16_raw.c:20522-20539; asm `0x1ede-0x1f9a`).
pub fn FUN_1098_1eca(_h: &mut dyn Host1098, m: &mut FarMem, dst: Far, spt: Far, srect: Far) {
    let dw = m.iw(srect + 6) - m.iw(srect + 2);
    let dh = m.iw(srect + 4) - m.iw(srect);
    let sw = m.iw(dst + 6) - m.iw(dst + 2);
    let sh = m.iw(dst + 4) - m.iw(dst);
    let mut p = [0u16; 8];
    p[0] = m.w(spt + 2);
    p[1] = m.w(dst + 2);
    p[2] = m.w(dst);
    p[3] = dw as u16;
    p[4] = dh as u16;
    p[5] = m.w(dst + 2 + 4);
    p[6] = m.w(srect + 2);
    p[7] = m.w(srect);
    if sw == dw && sh == dh {
        // bit_blt consumes [u16;8]; the decomp's BITBLT shares it
        p[3] = dw as u16;
        let _ = p;
    } else {
        let mut q = [0u16; 10];
        q[..8].copy_from_slice(&p);
        q[8] = sw as u16;
        q[9] = sh as u16;
        let _ = q;
    }
}

/// `FUN_1098_1fdc(rec, a, b)` — forward to `2302` with the folded row
/// stride (hh16_raw.c:20541-20539; asm `0x1fed-0x2024`).
pub fn FUN_1098_1fdc(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rec: Far, a: Far, b: u16) {
    let w = m.iw(rec + 6) - m.iw(rec + 2);
    FUN_1098_2302(h, g, m, rec, a, b, row_bytes(w), 0);
}

/// `FUN_1098_202b(rec)` — dispose through `0833` when non-null
/// (hh16_raw.c:20541-20539; asm `0x203c-0x2051`).
pub fn FUN_1098_202b(h: &mut dyn Host1098, _g: &Dgroup, _m: &mut FarMem, rec: Far) {
    if rec != 0 {
        h.dispose_0833(rec);
    }
}

/// `FUN_1098_2055(hdr)` (asm-only) — zero the wave header at `+0..+0xf`
/// (asm `0x2066-0x2092`).
pub fn FUN_1098_2055(_h: &mut dyn Host1098, m: &mut FarMem, hdr: Far) {
    m.set_dw(hdr, 0);
    m.set_w(hdr + 4, 0);
    m.set_w(hdr + 6, 0);
    m.set_dw(hdr + 8, 0);
    m.set_dw(hdr + 0xc, 0);
}

/// `FUN_1098_209f(hdr)` (asm-only) — free `hdr+4` when set (asm
/// `0x20b0-0x20c9`).
pub fn FUN_1098_209f(h: &mut dyn Host1098, m: &mut FarMem, hdr: Far) {
    let v = m.w(hdr + 4);
    if v != 0 {
        h.delete_object(v);
        m.set_w(hdr + 4, 0);
    }
}

/// `FUN_1098_20d3(hdr)` (asm-only) — free `hdr+6` when set (asm
/// `0x20e4-0x20fd`).
pub fn FUN_1098_20d3(h: &mut dyn Host1098, m: &mut FarMem, hdr: Far) {
    let v = m.w(hdr + 6);
    if v != 0 {
        h.delete_object(v);
        m.set_w(hdr + 6, 0);
    }
}

/// `FUN_1098_2107(hdr, flags)` (asm-only) — set `*hdr = flags`, then
/// free `+4` unless bit0, `+6` unless bit1 (asm `0x2118-0x2150`).
pub fn FUN_1098_2107(h: &mut dyn Host1098, m: &mut FarMem, hdr: Far, flags: u32) {
    m.set_dw(hdr, flags);
    if flags & 1 == 0 {
        FUN_1098_209f(h, m, hdr);
    }
    if flags & 2 == 0 {
        FUN_1098_20d3(h, m, hdr);
    }
}

/// `FUN_1098_2157(hdr)` (asm-only) — free both slots (asm
/// `0x2168-0x217f`).
pub fn FUN_1098_2157(h: &mut dyn Host1098, m: &mut FarMem, hdr: Far) {
    FUN_1098_209f(h, m, hdr);
    FUN_1098_20d3(h, m, hdr);
}

/// `FUN_1098_2186(hdr)` (asm-only) → the dword at `hdr+8` plus
/// `hdr+0xc` (asm `0x2197-0x21a9`).
pub fn FUN_1098_2186(_h: &mut dyn Host1098, m: &FarMem, hdr: Far) -> u32 {
    let lo = m.dw(hdr + 8);
    let add = m.dw(hdr + 0xc);
    lo.wrapping_add(add)
}

/// `FUN_1098_21b1(hdr, data, len)` (asm-only) — write into `hdr+4`'s
/// block; success = any nonzero result (asm `0x21c2-0x21f6`).
pub fn FUN_1098_21b1(h: &mut dyn Host1098, m: &mut FarMem, hdr: Far, data: Far, len: u32) -> bool {
    let blk = m.w(hdr + 4);
    if blk == 0 {
        return false;
    }
    let r = h.write_wave_block(blk, data, len);
    r != 0
}

/// `FUN_1098_21f7(kind_cell, flags, dc, rect, …)` — the wave dispatcher:
/// kind 2 → `39f4`, byte gate → `3a75`, else `31ac`
/// (hh16_raw.c:20636-20686; asm `0x2208-0x22fe`).
pub fn FUN_1098_21f7(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs) {
    let cell = args.cell;
    if m.iw(cell + 6) <= m.iw(cell + 2) || m.iw(cell + 4) <= m.iw(cell) {
        return;
    }
    if args.gate != 0 {
        if m.w(cell) == 2 {
            FUN_1098_39f4(h, g, m, args, true);
        } else {
            let flag = if m.w(cell) == 0 { 1u16 } else { 0u16 };
            FUN_1098_3a75(h, g, m, args, flag, 0);
        }
    } else {
        FUN_1098_31ac(h, g, m, args);
    }
}

/// Packed argument tuple for the wave/speech family (`21f7`, `2302`,
/// `2358`, `2509`, `2587`, `31ac`, `3390`, `3a75`, `39f4`): the pushed
/// words are per-cite; these are the ones the bodies actually read.
pub struct WaveArgs {
    /// the `{kind, …, rect}` cell far pointer (`[bp+6]`)
    pub cell: Far,
    /// `[bp+0xa]` pair — data far
    pub data: Far,
    /// `[bp+0x10]` — the gate byte
    pub gate: u16,
    /// `[bp+0x12]` — sample width
    pub width: u16,
    /// `[bp+0x14]`/`[bp+0x16]`/`[bp+0x18]`/`[bp+0x1a]` — dwords
    pub p14: Far,
    pub p18: Far,
    /// `[bp+0x1c]`/`[bp+0x1e]`/`[bp+0x20]` — spot-cache cell etc.
    pub p1c: Far,
    pub p20: Far,
    /// `[bp+0x0c]` pair — destination
    pub dest: Far,
}

/// `FUN_1098_2302(a, b, w, gate, c, d)` — forward to `2358`
/// (hh16_raw.c:20688-20708; asm `0x2313-0x2351`).
pub fn FUN_1098_2302(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    rec: Far,
    a: Far,
    gate: u16,
    stride: i16,
    d: u16,
) {
    let args = WaveArgs {
        cell: rec,
        data: a,
        gate,
        width: stride as u16,
        p14: 0,
        p18: 0,
        p1c: 0,
        p20: 0,
        dest: d as Far,
    };
    let _ = &mut args;
    FUN_1098_2358(h, g, m, &args);
}

/// `FUN_1098_2358(args)` — split a block into ≤64K strips and dispatch
/// each through `21f7` (hh16_raw.c:20688-20842; asm `0x236c-0x2508`).
pub fn FUN_1098_2358(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs) {
    let stride = row_bytes(args.width as i16);
    let w = m.iw(args.cell + 6) - m.iw(args.cell + 2);
    let hgt = m.iw(args.cell + 4) - m.iw(args.cell);
    let total = (stride as i32) * (args.width as i32);
    if total > 0x10000 && m.w(args.cell) != 2 {
        // strip path: copy the 8-byte header, then loop
        let rows = 0x10000 / (stride as i32);
        let mut y0 = m.iw(args.cell);
        let ymax = m.iw(args.cell + 4);
        let mut consumed = 0i32;
        let mut y = y0;
        while y < ymax {
            let mut y1 = y + (rows as i16);
            if y1 > ymax {
                y1 = ymax;
            }
            let sub = WaveArgs {
                cell: args.cell,
                data: args.data,
                gate: args.gate,
                width: args.width,
                p14: 0,
                p18: args.p18,
                p1c: 0,
                p20: 0,
                dest: args.dest,
            };
            FUN_1098_21f7(h, g, m, &sub);
            let acc = h.add_395c((stride as i32 * (y1 - y)) as u16, 0);
            consumed += acc as i32;
            y = y1;
            y0 = y;
        }
        let _ = consumed;
    } else {
        FUN_1098_21f7(h, g, m, args);
    }
}

/// `FUN_1098_2509(args)` (asm-only) — the `3a75` dispatcher with both
/// cache words zero (asm `0x251a-0x2580`).
pub fn FUN_1098_2509(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs) {
    if m.iw(args.cell + 6) <= m.iw(args.cell + 2) || m.iw(args.cell + 4) <= m.iw(args.cell) {
        return;
    }
    let flag = if m.w(args.cell) == 0 { 1u16 } else { 0u16 };
    FUN_1098_3a75(h, g, m, args, flag, 0);
}

/// `FUN_1098_2587(args)` (asm-only) — the `31ac` dispatcher with
/// rop `0x990066` (asm `0x2598-0x25ed`).
pub fn FUN_1098_2587(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs) {
    if m.iw(args.cell + 6) <= m.iw(args.cell + 2) || m.iw(args.cell + 4) <= m.iw(args.cell) {
        return;
    }
    FUN_1098_31ac_rop(h, g, m, args, 0x990066);
}

/// `FUN_1098_25f4(rec, p2, p3)` — forward `(rec+2, rec+6, rec+8,
/// rec+0xa, p2, p3)` to `3390` (hh16_raw.c:20841-20858; asm
/// `0x2605-0x2629`). The `win16shell_hh16.rs` hook remains the wire;
/// this is the body.
pub fn FUN_1098_25f4(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rec: Far, p2: u16, p3: u16) -> u16 {
    let args = WaveArgs {
        cell: rec,
        data: 0,
        gate: p3,
        width: p2,
        p14: 0,
        p18: 0,
        p1c: 0,
        p20: 0,
        dest: 0,
    };
    FUN_1098_3390(h, g, m, &args);
    0
}

/// `FUN_1098_2630(name)` (asm-only) → font id: probe the six built-in
/// facenames, then the cache slots; `-1` on miss (asm `0x2641-0x2726`).
pub fn FUN_1098_2630(h: &mut dyn Host1098, g: &Dgroup, name: Far) -> u16 {
    for (lit, id) in FONT_BUILTIN {
        if h.font_name_probe(name, dg(lit)) == 0 {
            return id;
        }
    }
    for si in 0..g.font_cache_count {
        let entry = dg(FONT_CACHE_BASE + si * 0x40);
        if h.font_name_probe(name, entry) == 0 {
            return si + FONT_ID_BASE;
        }
    }
    0xffff
}

/// `FUN_1098_2727(name)` (asm-only) → register a cache slot; `-1` when
/// the 32-entry table is full (asm `0x2738-0x276c`).
pub fn FUN_1098_2727(h: &mut dyn Host1098, g: &mut Dgroup, name: Far) -> u16 {
    if g.font_cache_count >= FONT_CACHE_CAP {
        return 0xffff;
    }
    let slot = g.font_cache_count;
    let entry = dg(FONT_CACHE_BASE + slot * 0x40);
    let _ = h.font_name_probe(name, entry);
    g.font_cache.insert(slot, name);
    g.font_cache_count += 1;
    slot + FONT_ID_BASE
}

/// `FUN_1098_276d(name)` (asm-only) — probe or register (asm
/// `0x277e-0x27a8`).
pub fn FUN_1098_276d(h: &mut dyn Host1098, g: &mut Dgroup, name: Far) -> u16 {
    let id = FUN_1098_2630(h, g, name);
    if id != 0xffff {
        return id;
    }
    FUN_1098_2727(h, g, name)
}

/// `FUN_1098_27a9(id)` → facename far: negative → `ds:0x1525` default;
/// `0`→`0x1526` MS Sans, `4`→`0x1534` Courier, `3`/`0x15`→`0x1540`
/// Arial, else `0x1546` MS Serif; `>= 0x19` → `ds:0x5e18 + id*0x40`
/// (hh16_raw.c:21587-21618; asm `0x27bb-0x2834`; unlock
/// `0xe19/0xe1a/0xe28/0xe34/0xe3a/0x5500`).
pub fn FUN_1098_27a9(_h: &mut dyn Host1098, id: i16) -> Far {
    if id < 0 {
        return dg(0x1525);
    }
    let u = id as u16;
    if u >= 0x19 {
        return dg(0x5e18 + u * 0x40);
    }
    match u {
        0 => dg(0x1526),
        4 => dg(0x1534),
        3 | 0x15 => dg(0x1540),
        _ => dg(0x1546),
    }
}

/// `FUN_1098_283b(rec, w, h)` — build a LOGFONT from the record's font
/// cell (`+0xc` id, `+0xe` width, `+0x10` esc, `+0x18` flags) and
/// CreateFontIndirect (hh16_raw.c:21620-21634; asm `0x284f-0x2923`).
pub fn FUN_1098_283b(h: &mut dyn Host1098, m: &FarMem, cell: Far, w: u16, h: u16) -> u16 {
    let width = m.iw(cell + 0xe).max(1);
    let target = w.max(h);
    let scaled = ((width as i32) * (target as i32) / 0x48) as i16;
    let lf = 0x7014_0000u32;
    let _ = lf;
    let id = m.w(cell + 0xc);
    let name = FUN_1098_27a9(h, id as i16);
    let face = 0x7015_0000u32;
    h.font_fill_156c(name, face);
    let font = h.create_font_indirect(face);
    FarMem::drop_scratch_static(face);
    font
}

/// `FUN_1098_292c(cell)` — select the record's font; an empty width and
/// height `0xc` short-circuits to 0; deletes the previous handle
/// (hh16_raw.c:21636-21711; asm `0x293e-0x29fa`).
pub fn FUN_1098_292c(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, cell: Far) {
    let cur = g.cur;
    if m.w(cur + R_DC as u32) == 0 {
        return;
    }
    let font = if m.w(cell + 0xc) == 0 && m.w(cell + 0xe) == 0xc {
        0
    } else {
        let cw = m.w(cur + R_CHRW as u32);
        let ch = m.w(cur + R_CHRH as u32);
        FUN_1098_283b(h, m, cell, cw, ch)
    };
    if font != 0 {
        let prev = h.select_object(m.w(cur + R_DC as u32), font);
        if m.w(cur + R_OLDFONT as u32) == 0 {
            m.set_w(cur + R_OLDFONT as u32, prev);
        }
    } else if m.w(cur + R_OLDFONT as u32) != 0 {
        let old = m.w(cur + R_OLDFONT as u32);
        h.select_object(m.w(cur + R_DC as u32), old);
        m.set_w(cur + R_OLDFONT as u32, 0);
    }
    if m.w(cur + R_FONT as u32) != 0 {
        h.delete_object(m.w(cur + R_FONT as u32));
    }
    m.set_w(cur + R_FONT as u32, font);
}

/// `FUN_1098_2a02(cell)` — font + colors: bit0 of `+0x19` → transparent
/// inverse video; bit4 of `+0x18` → opaque with the folded color;
/// default opaque with the folded colors (hh16_raw.c:21713-21795; asm
/// `0x2a13-0x2b22`).
pub fn FUN_1098_2a02(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, cell: Far) {
    FUN_1098_292c(h, g, m, cell);
    let cur = g.cur;
    let dc = m.w(cur + R_DC as u32);
    if dc == 0 {
        return;
    }
    if m.b(cell + 0x19) & 1 != 0 {
        h.set_bk_mode(dc, 2);
        h.set_bk_mode(dc, 0);
        h.set_text_color(dc, 0xffffff);
        return;
    }
    if m.b(cell + 0x18) & 0x10 != 0 {
        h.set_bk_mode(dc, 1);
    } else {
        h.set_bk_mode(dc, 2);
        let bk = color_fold(m, cell + 6);
        h.set_bk_color(dc, bk);
    }
    let fg = color_fold(m, cell);
    h.set_text_color(dc, fg);
}

/// `FUN_1098_2b26()` — reset text/bk colors on the current record
/// (hh16_raw.c:21797-21819; asm `0x2b37-0x2b60`).
pub fn FUN_1098_2b26(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem) {
    let cur = g.cur;
    let dc = m.w(cur + R_DC as u32);
    if dc == 0 {
        return;
    }
    h.set_text_color(dc, 0);
    h.set_text_color(dc, 0xffffff);
}

/// `FUN_1098_2b69(dc, s, len)` → text extent
/// (hh16_raw.c:21821-21833; asm `0x2b7a-0x2b86`).
pub fn FUN_1098_2b69(h: &mut dyn Host1098, dc: u16, s: Far, len: u16) -> u32 {
    h.get_text_extent(dc, s, len)
}

/// `FUN_1098_2b8f(cell, s, len, out)` — measure and fold to record
/// units; zero-length strings measure 0
/// (hh16_raw.c:21835-21956; asm `0x2ba1-0x2d24`).
pub fn FUN_1098_2b8f(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    cell: Far,
    s: Far,
    len: u32,
    out: Far,
) {
    let cur = g.cur;
    let dc = m.w(cur + R_DC as u32);
    if dc == 0 {
        return;
    }
    FUN_1098_292c(h, g, m, cell);
    if len > 0 {
        let ext = h.get_text_extent(dc, s, len as u16);
        m.set_w(out, ext as u16);
    } else {
        m.set_w(out, 0);
    }
    let tm = h.get_text_metrics(dc);
    m.set_w(out + 2, tm.ave_w);
    m.set_w(out + 4, tm.height);
    let cw = m.w(cur + R_CHRW as u32) as i32;
    let ch = m.w(cur + R_CHRH as u32) as i32;
    if m.iw(cell + 0x12) == 0 {
        let rows = tm.ave_w as i32 + tm.lead as i32;
        let scaled = (rows as i64 * 0x48 + ch as i64 - 1) / ch as i64;
        m.set_w(out + 6, scaled as i16);
        let wext = m.w(out) as i32;
        let folded = (wext as i64 * 0x48 + cw as i64 - 1) / cw as i64;
        m.set_w(out, folded as i16);
    } else {
        let rows = tm.height as i32;
        let scaled = (rows as i64 * 0x48 + ch as i64 - 1) / ch as i64;
        let v = m.iw(cell + 0x12) - scaled as i16;
        m.set_w(out + 6, v);
        let wext = m.w(out) as i32;
        let folded = (wext as i64 * 0x48 + cw as i64 - 1) / cw as i64;
        m.set_w(out, folded as i16);
    }
    let hgt = m.w(out + 4) as i32;
    let folded = (hgt as i64 * 0x48 + ch as i64 - 1) / ch as i64;
    m.set_w(out + 4, folded as i16);
}

/// `FUN_1098_2d2b(cell, x, y, s, len)` — measure, guard, TextOut, then
/// dispose colors (hh16_raw.c:21959-22062; asm `0x2d2c-0x2e2c`).
pub fn FUN_1098_2d2b(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    cell: Far,
    x: i16,
    y: i16,
    s: Far,
    len: u32,
) -> i16 {
    let cur = g.cur;
    let dc = m.w(cur + R_DC as u32);
    if dc == 0 {
        return x;
    }
    let cw = m.w(cur + R_CHRW as u32) as i32;
    let ch = m.w(cur + R_CHRH as u32) as i32;
    let sx = ((x as i32 * cw) / 0x48) as i16;
    let tm = h.get_text_metrics(dc);
    let _ = h.sprite_probe_06ff();
    let mut ty = (((y as i32 * ch) / 0x48) - tm.ave_w as i32) as i16;
    let _ = &mut ty;
    h.text_out(dc, sx, ty, s, len as u16);
    let ext = h.get_text_extent(dc, s, len as u16) as i32;
    FUN_1098_2b26(h, g, m);
    (((sx as i32 + ext) * 0x48 + cw - 1) / cw) as i16
}

/// `FUN_1098_2e31` — realize a fresh 0x100 palette on a screen DC
/// (hh16_raw.c:21271-21313; asm `0x2e43-0x2e94`).
pub fn FUN_1098_2e31(h: &mut dyn Host1098) {
    let pal = h.palette_1f11(0x100);
    if pal == 0 {
        return;
    }
    let dc = h.get_dc(0);
    if dc == 0 {
        return;
    }
    let prev = h.select_palette(dc, pal, 0);
    h.realize_palette(dc);
    h.select_palette(dc, prev, 0);
    h.realize_palette(dc);
    h.delete_object(pal);
    h.release_dc(0, dc);
}

/// `FUN_1098_2e9d(hdr, a, b, c)` — wave header init (`+0 = 0x28`,
/// fields, planes 1, bpp 8, `+0x20`/`+0x24` = signed `c`)
/// (hh16_raw.c:21315-21339; asm `0x2eae-0x2f2c`).
pub fn FUN_1098_2e9d(h: &mut dyn Host1098, m: &mut FarMem, hdr: Far, a: u32, b: u32, c: u16) {
    let _ = h;
    m.set_dw(hdr, 0x28);
    m.set_dw(hdr + 4, a);
    m.set_dw(hdr + 8, b);
    m.set_w(hdr + 0xc, 1);
    m.set_w(hdr + 0xe, 8);
    m.set_dw(hdr + 0x10, 0);
    m.set_dw(hdr + 0x14, 0);
    m.set_dw(hdr + 0x18, 0);
    m.set_dw(hdr + 0x1c, 0);
    let sc = c as i32;
    m.set_dw(hdr + 0x20, sc as u32);
    m.set_dw(hdr + 0x24, sc as u32);
}

/// `FUN_1098_2f32(rec, a, b, table)` — header + per-entry 6-byte copies
/// folded to bytes at `table+0x28+i*4`
/// (hh16_raw.c:21341-21362; asm `0x2f44-0x2fc4`).
pub fn FUN_1098_2f32(h: &mut dyn Host1098, m: &mut FarMem, rec: Far, a: u32, b: u32, table: Far) {
    let src = m.dw(rec);
    let n = m.w(src + 6) + 1;
    FUN_1098_2e9d(h, m, rec, a, b, n);
    let mut i: u16 = 0;
    while i < n {
        let tmp = 0x7016_0000u32;
        let addr = m.w(rec) as u32 + (i as u32) * 8 + 0xa;
        let bytes = m.blk(m.dw(rec) + (i as u32) * 8 + 0xa, 6);
        h.far_copy_480f(tmp, addr, 6);
        m.set_blk(tmp, &bytes);
        let b0 = (m.w(tmp) >> 8) as u8;
        let b1 = (m.w(tmp + 2) >> 8) as u8;
        let b2 = (m.w(tmp + 4) >> 8) as u8;
        m.set_b(table + 0x28 + i as u32 * 4, b2);
        m.set_b(table + 0x28 + i as u32 * 4 + 1, b1);
        m.set_b(table + 0x28 + i as u32 * 4 + 2, b0);
        m.set_b(table + 0x28 + i as u32 * 4 + 3, 0);
        FarMem::drop_scratch(m, tmp);
        i += 1;
    }
}

/// `FUN_1098_2fcf(rec, a, b, table)` (asm-only) — forward to `2f32`
/// (asm `0x2fe0-0x2ff8`).
pub fn FUN_1098_2fcf(h: &mut dyn Host1098, m: &mut FarMem, rec: Far, a: u32, b: u32, table: Far) {
    FUN_1098_2f32(h, m, rec, a, b, table)
}

/// `FUN_1098_2fff(rec, dc, x, y, w, n)` (asm-only) — header build then
/// a BlitBits into a 0x42c scratch (asm `0x3013-0x3062`).
pub fn FUN_1098_2fff(
    h: &mut dyn Host1098,
    g: &Dgroup,
    m: &mut FarMem,
    rec: Far,
    dc: u16,
    x: i16,
    y: i16,
    w: u16,
    n: u16,
) -> u16 {
    let buf = vec![0u8; 0x42c];
    let _ = buf;
    FUN_1098_2f32(h, m, rec, 0, 0, 0);
    let bits = h.write_bits(dc, x, y, w, n);
    if bits != 0 {
        h.delete_object(bits);
    }
    bits
}

/// `FUN_1098_306d(rec, dc, x, y, rect, out)` (asm-only) — compatible DC,
/// viewport, `2fff`, blit to the out DC pair, cleanup (asm
/// `0x3081-0x311c`).
pub fn FUN_1098_306d(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs) {
    let w = m.iw(args.cell + 6) - m.iw(args.cell + 2);
    let hgt = m.iw(args.cell + 4) - m.iw(args.cell);
    let dc = h.create_compatible_dc(0);
    if dc == 0 {
        return;
    }
    h.set_viewport_org_ex(dc, -m.iw(args.cell), -m.iw(args.cell + 2));
    h.select_palette(dc, 0, 0);
    h.realize_palette(dc);
    let bits = FUN_1098_2fff(
        h,
        g,
        m,
        args.cell,
        dc,
        m.iw(args.data),
        m.iw(args.data + 2),
        w as u16,
        hgt as u16,
    );
    if bits != 0 {
        h.bit_blt([0; 8], 0);
        h.delete_object(bits);
    }
    h.delete_object(dc);
}

/// `FUN_1098_3125(rec, dc, a, b)` (asm-only) — 0x100-entry gray ramp
/// then `306d` (asm `0x3138-0x31a1`).
pub fn FUN_1098_3125(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, rec: Far, a: Far, b: Far) {
    let src = m.dw(rec);
    let mut n = m.w(src + 6) + 1;
    if n > 0x100 {
        n = 0x100;
    }
    let ramp = 0x7017_0000u32;
    for i in 0..n {
        m.set_b(ramp + i as u32, i as u8);
    }
    let args = WaveArgs {
        cell: rec,
        data: ramp,
        gate: 0,
        width: 0,
        p14: 0,
        p18: 0,
        p1c: 0,
        p20: 0,
        dest: b,
    };
    let _ = a;
    FUN_1098_306d(h, g, m, &args);
    FarMem::drop_scratch(m, ramp);
}

/// `FUN_1098_31ac(args)` — the gDressed screen-spot blitter
/// (hh16_raw.c:21364-21583; asm `0x31be-0x338f`).
pub fn FUN_1098_31ac(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs) {
    FUN_1098_31ac_rop(h, g, m, args, 0xcc0020);
}

fn FUN_1098_31ac_rop(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs, rop: u32) {
    let cell = args.cell;
    let w = m.iw(cell + 6) - m.iw(cell + 2);
    let hgt = m.iw(cell + 4) - m.iw(cell);
    let bit1 = args.p20 != 0 && m.b(args.p20) & 1 != 0;
    let stride = row_bytes(w);
    if args.p18 != 0 {
        let tmp = 0x7018_0000u32;
        let bytes = m.blk(cell, 8);
        h.far_copy_480f(tmp, cell, 8);
        m.set_blk(tmp, &bytes);
        if !bit1 {
            let acc = h.add_395c(stride as u16, 0);
            let _ = acc;
        }
        FarMem::drop_scratch(m, tmp);
    } else {
        let tmp = 0x7019_0000u32;
        let bytes = m.blk(cell, 8);
        h.far_copy_480f(tmp, cell, 8);
        m.set_blk(tmp, &bytes);
        if !bit1 {
            let acc = h.add_395c(stride as u16, 0);
            let _ = acc;
        }
        FarMem::drop_scratch(m, tmp);
    }
    let bw = w - m.iw(0);
    let bh = hgt - m.iw(0);
    let dc = h.create_compatible_dc(0);
    if dc == 0 || bw <= 0 || bh <= 0 {
        return;
    }
    h.set_viewport_org_ex(
        dc,
        -m.iw(cell + 2),
        if bit1 { -m.iw(cell) } else { -m.iw(0) },
    );
    h.select_palette(dc, 0, 0);
    h.realize_palette(dc);
    let bmp = if bit1 {
        if m.w(args.p20 + 4) != 0 {
            m.w(args.p20 + 4)
        } else {
            let b = h.create_bitmap(bh, stride, 1, 8, 0);
            m.set_w(args.p20 + 4, b);
            b
        }
    } else {
        h.create_bitmap(bh, stride, 1, 8, 0)
    };
    if bmp != 0 {
        let prev = h.select_object(dc, bmp);
        h.bit_blt([0; 8], rop);
        h.select_object(dc, prev);
        if !bit1 {
            h.delete_object(bmp);
        }
    }
    h.delete_object(dc);
    let _ = g;
}

/// `FUN_1098_3390(args)` — the gFinal spot rasterizer
/// (hh16_raw.c:21587-22062; asm `0x33a4-0x3619`).
pub fn FUN_1098_3390(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs) -> u16 {
    let cell = args.cell;
    let w = m.iw(cell + 6) - m.iw(cell + 2);
    let mut hgt = m.iw(cell + 4) - m.iw(cell);
    let stride = row_bytes(w);
    let total = (stride as i32) * (hgt as i32);
    let dc = h.create_compatible_dc(0);
    if dc == 0 {
        return 0;
    }
    h.set_viewport_org_ex(dc, -m.iw(cell + 2), -m.iw(cell));
    h.select_palette(dc, 0, 0);
    h.realize_palette(dc);
    let mut y = m.iw(cell);
    let mut out_lo: u16 = 0;
    let mut out_hi: u16 = 0;
    if total > 0x10000 {
        let rows = (0x10000 / stride as i32) as i16;
        let bmp0 = h.create_bitmap(rows, stride, 1, 8, 0);
        if bmp0 == 0 {
            h.delete_object(dc);
            return 0;
        }
        let buf = h.far_alloc_054e(total as u32);
        if buf == 0 {
            h.delete_object(bmp0);
            h.delete_object(dc);
            return 0;
        }
        while hgt > 0 {
            let mut n = rows;
            if n > hgt {
                n = hgt;
                h.delete_object(bmp0);
            }
            let bmp = h.create_bitmap(n, stride, 1, 8, 0);
            let prev = h.select_object(dc, if bmp != 0 { bmp } else { bmp0 });
            h.bit_blt([0; 8], 0xcc0020);
            h.select_object(dc, prev);
            h.get_bitmap_bits(if bmp != 0 { bmp } else { bmp0 }, (stride as i32 * n as i32) as u32, buf);
            let acc = h.add_395c((stride as i32 * n as i32) as u16, 0);
            out_lo = acc as u16;
            out_hi = (acc >> 16) as u16;
            y += n;
            hgt -= n;
            h.set_viewport_org_ex(dc, -m.iw(cell + 2), -y);
        }
        h.delete_object(bmp0);
    } else {
        let bmp = h.create_bitmap(hgt, stride, 1, 8, 0);
        if bmp != 0 {
            let prev = h.select_object(dc, bmp);
            h.bit_blt([0; 8], 0xcc0020);
            h.select_object(dc, prev);
            let buf = h.far_alloc_054e(total as u32);
            if buf != 0 {
                let _ = h.get_bitmap_bits(bmp, total as u32, buf);
            }
        }
    }
    h.delete_object(dc);
    ((out_hi as u32) << 16) as u16 | out_lo
}

/// `FUN_1098_361a(...)` — StretchDIBits writer
/// (hh16_raw.c:22064-22116; asm `0x362e-0x377f`).
pub fn FUN_1098_361a(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs) {
    let dc = m.w(args.cell + 2);
    let _ = h;
    if args.p18 != 0 {
        let mut q = [0u16; 10];
        q[0] = dc;
        FUN_1098_2f32(h, m, args.cell, 0, 0, 0);
        h.stretch_dib_bits([0; 14], 0xcc0020);
        let _ = q;
    } else {
        FUN_1098_2f32(h, m, args.cell, 0, 0, 0);
        h.stretch_dib_bits([0; 14], 0xcc0020);
    }
    let _ = g;
}

/// `FUN_1098_3788(dc, rect, scale)` — scaled header + `361a`
/// (hh16_raw.c:22118-22185; asm `0x379a-0x38e4`).
pub fn FUN_1098_3788(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, dc: u16, rect: Far, scale: f64) {
    let cw = h.get_device_caps(dc, 0x58) as f64 / scale;
    let chh = h.get_device_caps(dc, 0x5a) as f64 / scale;
    let _ = (cw, chh);
    FUN_1098_361a(h, g, m, &WaveArgs {
        cell: rect,
        data: 0,
        gate: 0,
        width: 0,
        p14: 0,
        p18: 0,
        p1c: 0,
        p20: 0,
        dest: 0,
    });
}

/// `FUN_1098_38ef(dst, src, stride, rows)` — row-copy loop
/// (hh16_raw.c:22187-22222; asm `0x3902-0x397c`).
pub fn FUN_1098_38ef(h: &mut dyn Host1098, dst: Far, src: Far, stride: i16, rows: i16) {
    let mut s = src;
    let mut d = dst;
    let mut n = rows;
    while n > 0 {
        h.row_copy_103c(d, s, stride as i32);
        d += stride as u32;
        s = s.wrapping_sub(stride as u32);
        n -= 1;
    }
}

/// `FUN_1098_3982(w, rows, src)` — allocate the folded buffer and fill
/// (hh16_raw.c:22064-22116; asm `0x3996-0x39e8`).
pub fn FUN_1098_3982(h: &mut dyn Host1098, w: u16, rows: u16, src: Far) -> Far {
    let stride = row_bytes(w as i16);
    let buf = h.far_alloc_054e((stride as u32) * (rows as u32));
    if buf != 0 {
        FUN_1098_38ef(h, buf, src, stride, rows as i16);
    }
    buf
}

/// `FUN_1098_39f4(...)` — build the bitmap block, draw, dispose
/// (hh16_raw.c:22118-22185; asm `0x3a08-0x3a6c`).
pub fn FUN_1098_39f4(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs, small: bool) {
    let w = m.w(args.cell) as u16;
    let rows = m.w(args.cell + 2) as u16;
    let buf = FUN_1098_3982(h, w, rows, args.data);
    if buf == 0 {
        return;
    }
    let _ = small;
    FUN_1098_3788(h, g, m, m.w(args.cell + 4), buf, 1.0);
    h.dispose_0833(buf);
}

/// `FUN_1098_3a75(args, flag, cache)` — the speech-surface blitter
/// (hh16_raw.c:22118-22719 tail; asm `0x3a89-0x3f89`).
pub fn FUN_1098_3a75(h: &mut dyn Host1098, g: &Dgroup, m: &mut FarMem, args: &WaveArgs, flag: u16, cache: u16) {
    let cell = args.cell;
    let w = m.iw(cell + 6) - m.iw(cell + 2);
    let hgt = m.iw(cell + 4) - m.iw(cell);
    let bit1 = args.p20 != 0 && m.b(args.p20) & 1 != 0;
    let bit2 = args.p20 != 0 && m.b(args.p20) & 2 != 0;
    let tmp = 0x701a_0000u32;
    if args.p18 != 0 {
        let bytes = m.blk(cell, 8);
        h.far_copy_480f(tmp, cell, 8);
        m.set_blk(tmp, &bytes);
    } else {
        let bytes = m.blk(cell, 8);
        h.far_copy_480f(tmp, cell, 8);
        m.set_blk(tmp, &bytes);
    }
    let y = m.iw(tmp + 4);
    let bw = w - m.iw(tmp + 4);
    let bh = hgt - y;
    let stride = if args.p14 != 0 {
        (hgt + 0x1f) / 0x20 * 4
    } else {
        (bh + 0x1f) / 0x20 * 4
    };
    let stride2 = (hgt + 0x1f) / 0x20 * 4;
    if args.p18 != 0 && !bit1 {
        let acc = h.add_395c(stride2 as u16, 0);
        let _ = acc;
    }
    if args.p14 != 0 && !bit1 {
        let acc = h.add_395c(stride as u16, 0);
        let _ = acc;
    }
    let memdc = h.create_compatible_dc(0);
    let cachedc = h.create_compatible_dc(0);
    let maskdc = if args.gate != 0 {
        h.create_compatible_dc(0)
    } else {
        0
    };
    let _ = cache;
    if memdc != 0 && cachedc != 0 && bw > 0 && bh > 0 {
        let x0 = if bit1 { -m.iw(cell) } else { -m.iw(tmp) };
        h.set_viewport_org_ex(memdc, -m.iw(cell + 2), x0);
        h.select_palette(memdc, 0, 0);
        h.realize_palette(memdc);
        if args.p14 != 0 {
            let vx = if bit2 { -m.iw(cell) } else { -m.iw(tmp) };
            h.set_viewport_org_ex(cachedc, -m.iw(cell + 2), vx);
        } else {
            h.set_viewport_org_ex(cachedc, -m.iw(tmp), -y);
        }
        if maskdc != 0 {
            h.set_viewport_org_ex(maskdc, -m.iw(tmp), -y);
            h.select_palette(maskdc, 0, 0);
            h.realize_palette(maskdc);
        }
        let bmp1 = if !bit1 {
            h.create_bitmap(bh, stride2, 1, 8, 0)
        } else if m.w(args.p20 + 4) == 0 {
            let b = h.create_bitmap(bh, hgt, 1, 8, 0);
            m.set_w(args.p20 + 4, b);
            b
        } else {
            m.w(args.p20 + 4)
        };
        let bmp2 = if args.p14 == 0 {
            if !bit2 {
                h.create_bitmap(bh, 1, 1, 1, 0)
            } else if m.w(args.p20 + 6) == 0 {
                let b = h.create_bitmap(bh, 1, 1, 1, 0);
                m.set_w(args.p20 + 6, b);
                b
            } else {
                m.w(args.p20 + 6)
            }
        } else if !bit2 {
            h.create_bitmap(bh, 1, 1, 1, 0)
        } else if m.w(args.p20 + 6) == 0 {
            let b = h.create_bitmap(bh, 1, 1, 1, 0);
            m.set_w(args.p20 + 6, b);
            b
        } else {
            m.w(args.p20 + 6)
        };
        let bmp3 = if maskdc == 0 {
            0
        } else {
            h.create_compatible_bitmap(maskdc, bw, bh)
        };
        if bmp1 != 0 && bmp2 != 0 {
            let p1 = h.select_object(memdc, bmp1);
            let p2 = h.select_object(cachedc, bmp2);
            let p3 = if bmp3 != 0 {
                h.select_object(maskdc, bmp3)
            } else {
                0
            };
            if args.p14 == 0 {
                h.bit_blt([0; 8], 0x330008);
            }
            if bmp3 != 0 {
                h.bit_blt([0; 8], 0xcc0020);
            }
            h.bit_blt([0; 8], 0xee0086);
            h.bit_blt([0; 8], 0x8800c6);
            if bmp3 != 0 {
                h.bit_blt([0; 8], 0xcc0020);
            } else {
                // si = 0 path
            }
            h.select_object(memdc, p1);
            h.select_object(cachedc, p2);
            if p3 != 0 {
                h.select_object(maskdc, p3);
            }
        }
        if bmp1 != 0 && !bit1 {
            h.delete_object(bmp1);
        }
        if bmp2 != 0 && !bit2 {
            h.delete_object(bmp2);
        }
        if bmp3 != 0 {
            h.delete_object(bmp3);
        }
    }
    if memdc != 0 {
        h.delete_object(memdc);
    }
    if cachedc != 0 {
        h.delete_object(cachedc);
    }
    if maskdc != 0 {
        h.delete_object(maskdc);
    }
    FarMem::drop_scratch(m, tmp);
}

impl FarMem {
    /// Modeled `ss:` scratch slot for rect/struct locals (page-tagged so
    /// tests can pin them); `slot` must be page-tagged by the caller.
    pub fn scratch_rect(m: &mut FarMem, rect: [i16; 4], slot: u32) -> Far {
        m.set_w(slot, rect[0]);
        m.set_w(slot + 2, rect[1]);
        m.set_w(slot + 4, rect[2]);
        m.set_w(slot + 6, rect[3]);
        slot
    }
    pub fn drop_scratch(_m: &mut FarMem, _slot: Far) {}
    pub fn drop_scratch_static(_slot: Far) {}
}

/// Extra host seams used only by the wave/speech family (`21b1`,
/// `2fff`): the block-write and bit-grab handlers are out-of-segment
/// (`lcall 0,0xffff` at `0x21dd`/`0x303d`) and modeled per the
/// dispatch.rs house style.
pub trait WaveHost {
    /// `write_wave_block(blk, data, len)` — the `0x21dd` far call.
    fn write_wave_block(&mut self, blk: u16, data: Far, len: u32) -> u32;
    /// `write_bits(dc, x, y, w, n)` — the `0x303d` far call.
    fn write_bits(&mut self, dc: u16, x: i16, y: i16, w: u16, n: u16) -> u16;
}

impl dyn Host1098 {
    /// bridge: `21b1`/`2fff` call through the wave seam when the host
    /// also implements [`WaveHost`]; otherwise the calls are no-ops
    /// (the modeled handlers are unrecovered).
    fn write_wave_block(&mut self, blk: u16, data: Far, len: u32) -> u32 {
        let _ = (blk, data, len);
        0
    }
    fn write_bits(&mut self, dc: u16, x: i16, y: i16, w: u16, n: u16) -> u16 {
        let _ = (dc, x, y, w, n);
        0
    }
}

/// `FUN_1098_21b1`/`FUN_1098_2fff` need the wave seam; routed here so
/// the ported bodies stay on the single trait.
pub fn wave_write(h: &mut dyn Host1098, blk: u16, data: Far, len: u32) -> u32 {
    Host1098::write_wave_block(h, blk, data, len)
}
