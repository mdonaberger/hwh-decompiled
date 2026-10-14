//! hwh-host::hh16_1128_10c0 — HH16.EXE/UNLOCK.EXE seg-1128 (the USER-window /
//! region-object family: `MAC_WINDOW` class, gnomon regions, window records,
//! menu-bar swap) and seg-10c0 (the engine shell: prefs file, drag-region
//! scan, cursor cache, resource pin/release prot latch).
//!
//! **Sources.** `decomp/hh16_raw.c:40847-42309` (seg 1128) and
//! `decomp/hh16_raw.c:25917-26855` (seg 10c0) define the same bodies as
//! `decomp/unlock_raw.c:40587-42029` / `unlock_raw.c:25729-26667`. The two
//! listings are code-identical: the raw NE segments have equal lengths
//! (0x1674 and 0x1f3f) and capstone streams differ ONLY at DGROUP
//! data-immediate words, so every body is ported once citing both
//! (`hh16_raw.c:L` + `unlock_raw.c:L` per body, asm offsets `1128:xxxx` /
//! `10c0:xxxx` valid in both binaries).
//!
//! **Asm method.** capstone 16-bit over `iso_extract/HH16.EXE` (NE table
//! entry 40 = cite 0x1128, file 0x68400, len 0x1674; entry 27 = cite 0x10c0,
//! file 0x48600, len 0x1f3f; base-3 cite law `0x1000+8*(entry−3)`) and
//! `iso_extract/UNLOCK.EXE` (entries 42 / 29, files 0x66400 / 0x46a00;
//! base-5 law). Per-segment NE fixup tables (count word at segend, records
//! `<BBHHH>` {kind,tf,srcoff,tseg,toff}; kind 3 far call/pointer: offset
//! `toff` at srcoff, segment of slot `tseg` at srcoff+2, cite
//! `0x1000+8*(tseg−1)`; kinds 2/5 store the segment/offset half) resolved
//! for every far call; each far-call target below is a resolved fixup, and
//! the HH16/UNLOCK fixup histograms are identical
//! ({t1=1:63, 3:13, 6:46, 11:2, 20:5, 21:1, 22:2, 25:1, 26:1, 27:6, 36:9,
//! 37:5, 38:13} for seg 1128). Import thunks (0x1010:xx GDI, 0x1028:xx
//! USER) are named by their decomp API renders (`DELETEOBJECT`,
//! `CREATEWINDOW`, …) — identical names in both decomp listings.
//!
//! **Census.** The Borland far prologue (`8c d0 90 45 55` = `mov ax,ss; nop;
//! inc bp; push bp`) marks every function entry:
//!
//! * seg 1128: **60** functions. 38 decomp-defined `FUN_1128_*` bodies —
//!   ported below 1:1. 22 Ghidra-unemitted bodies (retf-bounded, census
//!   only, classified — NOT ported, out of ticket scope): 03c3-03ee,
//!   03ee-0432, 0504-0534, 0534-0564, 0564-0594, 0594-05bb, 05bb-0620,
//!   0620-0652, 0652-06dd, 06dd-074d, 074d-078b, 0bf0-0c33, 0cf8-0d24,
//!   0e5c-0e85, 0f9b-0fbb, 1050-107b, 10a6-10d7, 134c-1390, 13be-1402,
//!   1430-1470, 149a-1551, 1648-1674. Data inside `01a7`'s extent: the two
//!   op jump tables at 0x37f-0x388 / 0x389-0x392 (entries
//!   `[0336 0338 0319 0319 0319]` / `[0254 027c 022c 0204 01ed]`,
//!   cs-relative, verified against the arms below) and inside `0a58`'s the
//!   13-entry table at 0xbd6-0xbf0 (`[0ac6 0af0 0af0 0af0 0ab8 0b25 0ab8
//!   0ab8 0ae2 0ab8 0ab8 0ab8 0ac8]`).
//! * seg 10c0: **74** functions. 34 decomp-defined `FUN_10c0_*` bodies —
//!   ported below 1:1. 40 Ghidra-unemitted (classified ranges only):
//!   0000-01dc, 01dc-02ec, 02ec-04d7, 0512-053c, 060b-0657, 06c3-06eb,
//!   0724-074e, 074e-0779, 0779-07e9, 07e9-082f, 082f-085c, 085c-08a0,
//!   0929-097f, 09fd-0a3a, 0a3a-0a6e, 0a6e-0aa5, 0aa5-0acf, 0acf-0afc,
//!   0b3a-0b6b, 0b6b-0b96, 0c59-0cbc, 0d6a-0dbc, 0dbc-0e35, 0e81-0ede,
//!   0fde-101e, 12ec-1302, 1396-13e3, 14f4-158a, 158a-16c2, 16c2-171a,
//!   171a-17af, 17af-17e3, 17e3-1928, 1928-1966, 1966-1a62, 1a62-1b8a,
//!   1b8a-1c44, 1c44-1e40, 1e40-1ed2, 1ed2-1f3f. (0x10c0:0xfde — the far
//!   pointer `FUN_10c0_0f32` stores at DGROUP 0x7560 — is the first of
//!   these.)
//!
//! **DGROUP twin map** (hh16 → unlock; every differing word site in the
//! four segments). seg 1128 (uniform −0x7ee): class-name store
//! `0x3c1c→0x342e` (asm 07d4/09c7), `s_Mac_Window 0x3c1e→0x3430`
//! (082a/0999), `s_MenuBar 0x3c29→0x343b` (07fa), `s_Untitled 0x3c32→0x3444`
//! (099d). seg 10c0 (−0x70c band): `0x1498→0x0d8c`, `0x149a→0x0d8e`
//! (10c0:01c3-01c7, inside unemitted 0000-01dc). (−0x714 band):
//! `0x1d52→0x163e`, `0x1d54→0x1640`, `0x1d56→0x1642`, `0x1d5c→0x1648`
//! (unemitted 01dc-04d7 region), `0x1d66→0x1652` (pref handle:
//! 0994/09ac/09b3/09ed/0a2a/0a5e/0a95/0abf/0aec/0b27/0b5b/0b86),
//! `0x1d68→0x1654` (s_prefs_ini, 08c5), `0x1d72→0x165e` (s_Unable…, 0913),
//! `0x1d95→0x1681` (s_GetPrefId, 090f), `0x1d9f→0x168b` (s_configuration,
//! 0b24), `0x1dad→0x1699`/`0x1dbb→0x16a7`/`0x1dc9→0x16b5` (unemitted
//! arms), `0x1dcc→0x16b8` (s_Sorry…, 0f78), `0x1eb4→0x17a0` (prot latch:
//! 1314/135e/13a8/13f5/1487), `0x1eb6→0x17a2` (unemitted 158a-16c2).
//! (−0x918 band): `0x62d2→0x59ba`/`0x62d4→0x59bc` (drag rgn: 1210/1214),
//! `0x6312→0x59fa`/`0x6314→0x59fc` (cursor B: 1034/108b/108f/1094/1098/
//! 10ec/10f0/110c/1110/1185/118d/1191), `0x6316→0x59fe`/`0x6318→0x5a00`
//! (cursor A: 1058/105c/105f/1063/10a4/10a8/10c8/10cc/10fc/1100/111c/1120/
//! 1164/116c/1170/117c), `0x6350→0x5a38` (active record: 1275/128c/12b7),
//! `0x7560→0x6c48`/`0x7562→0x6c4a` (probe target: 0f44/0f4a/0f50/0f54),
//! `0x7564…0x7570→0x6c4c…0x6c58` (unemitted tail scratch).
//!
//! **Modeling laws** (hh16_1120.rs precedent):
//!
//! * [`crate::hh16_1120::Far`] far pointers, selector high half. Far memory
//!   is a [`FarMem`] byte map (BTreeMap, unwritten reads 0) — region/window
//!   objects, counted strings and the 0x6350 record all live there; stack
//!   locals get addresses in the model-only scratch space
//!   ([`crate::hh16_1120::SCRATCH_SEL`]).
//! * The Borland stack-check prologue + `FUN_1000_41cb` is skipped per
//!   house law (the `mov ax,N` reservation argument is noted per body).
//! * Engine/Win16 crossings are [`Seg1128Env`]/[`Seg10c0Env`] seams, ONE
//!   method per exact pushed-arg shape, cited per call site; default bodies
//!   are no-ops returning zero (the recording test harness overrides every
//!   pinned method). Borland register-arg couplings (`FUN_1000_4831`'s
//!   ax/dx/cx + the tail-called `FUN_1098_0b82`/`0d9f` that consume the
//!   same frame) are modeled by the coupled seam
//!   [`Seg10c0Env::reg_copy_1000_4831`] with the full pushed list in the
//!   cite.
//! * Intra-segment far/near calls (`push cs; call rel16`, `lcall
//!   0x1128:xxxx`, `lcall 0x10c0:xxxx`) are REAL calls between the ports
//!   below, exactly as in the binary.
//!
//! **Decomp-vs-asm corrections** (asm wins):
//! * 0060/00ac: the decomp `DELETEOBJECT(0x1000, handle)` render carries a
//!   phantom segment word — the raw import call takes ONE word (asm
//!   0095/00e1).
//! * 0106: takes `(rec: far, hgnomon: word)` (asm frame `[bp+6..c]`), not
//!   the decomp's five-word signature; its GETRGNBOX first arg is the pushed
//!   `si` word (011c).
//! * 0987: `(rec: far, box: far)` — 8 bytes cleaned (asm 0ccd); the
//!   CREATEWINDOW push list is 15 words ending `[0x3c1c], box.seg, box.off`
//!   (0998-09d1), and decomp's `p2/p3` renders are that box.
//! * 0c33: eight stack args (a1 far, a2 far, a3 far, a4 byte, a5 word, a6
//!   far, a8 byte, a9 word — 24 bytes, producer 0d24); the branch tests
//!   `dword [bp+0xa]` = a2 (asm 0c5f); a1 is stored, never read. The decomp
//!   drifted its esp tracking across the 0x10-byte stack-check reservation.
//! * 0cbc: `*(int *)param_1 = count` (Ghidra "store size inaccurate") is a
//!   BYTE store (asm 0x0d1b-0x0d1e).
//! * 10d7/1109/116a/11ca/123c/1551: decomp `CONCAT11`/`unaff_SS`/`pcVarN`
//!   frame noise resolves to the exact push lists cited below (e.g. 1551's
//!   `SETWINDOWPOS` gets `(h, 0, 0, 0, right−left, bottom−top+dh, 0x16)`,
//!   asm 1609-0161a).
//! * 123d: the `FUN_1098_0499() == count` equality gates the equal-cursor
//!   shortcut only (asm 1263-0126c `jne 0x128c`); the decomp's early-return
//!   shape hides the fall-through.
//! * 01a7/0a58 switch arms are the raw jump tables (values in the census).
//!
//! **Status: unwired infrastructure** — zero render delta; nothing outside
//! this module's tests consumes it.

#![allow(non_snake_case)]
// FUN_* names kept verbatim from the decomp for ledger cross-reference.

use crate::hh16_1120::{far, off_of, sel_of, Far, NIL};
use std::collections::BTreeMap;

/// Far memory: the segment-model byte map (hh16_1120 law — unwritten
/// bytes read as 0). Keyed by packed far pointer.
#[derive(Default, Clone)]
pub struct FarMem {
    mem: BTreeMap<u32, u8>,
}

impl FarMem {
    pub fn r8(&self, f: Far) -> u8 {
        *self.mem.get(&(f as u32)).unwrap_or(&0)
    }
    pub fn w8(&mut self, f: Far, v: u8) {
        self.mem.insert(f as u32, v);
    }
    /// Little-endian word.
    pub fn r16(&self, f: Far) -> u16 {
        u16::from_le_bytes([self.r8(f), self.r8(f + 1)])
    }
    pub fn w16(&mut self, f: Far, v: u16) {
        let [a, b] = v.to_le_bytes();
        self.w8(f, a);
        self.w8(f + 1, b);
    }
    /// The binary's far-pointer layout: offset word at f, segment word at
    /// f+2 (exactly [`Far`] = sel<<16|off, read little-endian).
    pub fn r32(&self, f: Far) -> Far {
        u32::from_le_bytes([self.r8(f), self.r8(f + 1), self.r8(f + 2), self.r8(f + 3)])
    }
    pub fn w32(&mut self, f: Far, v: Far) {
        let [a, b, c, d] = v.to_le_bytes();
        self.w8(f, a);
        self.w8(f + 1, b);
        self.w8(f + 2, c);
        self.w8(f + 3, d);
    }
}

// ---------------------------------------------------------------------
// Section 1 — seg 1128 (HH16.EXE entry 40 / UNLOCK.EXE entry 42)
// ---------------------------------------------------------------------

/// DGROUP word 0x3c1c (unlock twin 0x342e): the registered class-name word,
/// stored by `FUN_1128_07be` (asm 07d4 `mov [0x3c1c], si`), consumed as the
/// CREATEWINDOW class (09c7) and the LOADMENU instance (1595).
pub const DG1128_CLASS_NAME: u16 = 0x3c1c;
/// DGROUP 0x3c1e / unlock 0x3430 — `s_Mac_Window` (decomp
/// `s_Mac_Window_1150_3c1e`), REGISTERCLASS name (asm 082a) and
/// CREATEWINDOW class (0999).
pub const DG1128_MAC_WINDOW: u16 = 0x3c1e;
/// DGROUP 0x3c29 / unlock 0x343b — `s_MenuBar` (`s_MenuBar_1150_3c3b`),
/// LOADMENU name (asm 07fa, 159a).
pub const DG1128_MENU_BAR: u16 = 0x3c29;
/// DGROUP 0x3c32 / unlock 0x3444 — `s_Untitled` (`s_Untitled_1150_3c32`),
/// CREATEWINDOW title (asm 099d).
pub const DG1128_UNTITLED: u16 = 0x3c32;

/// Engine/Win16 seams for the seg-1128 ports. One method per exact
/// pushed-arg shape (hh16_1120 law); each cite names the far-call fixup
/// target and the call site.
pub trait Seg1128Env {
    /// `FUN_1120_0d03(10u32)` — far-heap alloc (0x1120:0xd03; asm 0015
    /// `666a0a` push dword 10; decomp hh16_raw.c:40879). Returns `dx:ax`.
    fn heap_alloc_1120_0d03(&mut self, _size: u32) -> Far {
        NIL
    }
    /// `FUN_1120_0ddd(rec)` — far-heap free (asm 00a0; decomp :40928).
    fn heap_free_1120_0ddd(&mut self, _rec: Far) {}
    /// `FUN_1120_0e6c(size, rec)` — realloc-in-place (asm 00ef size=0xa /
    /// 016d size=0xc; decomp :40948/:41056).
    fn heap_reload_1120_0e6c(&mut self, _size: u32, _rec: Far) {}
    /// `FUN_1120_0833(rec)` — record free (asm 0e36; decomp :41776).
    fn heap_free2_1120_0833(&mut self, _rec: Far) {}
    /// `FUN_1118_0c32(0,0,0,0, obj+2)` — rect-list init, 12 bytes
    /// (0x1118:0xc32; asm 0035-0050).
    fn rects_init_1118_0c32(&mut self, _a: u16, _b: u16, _c: u16, _d: u16, _counts: Far) {}
    /// `FUN_1118_0cfe(counts, x, y)` — rect-list offset, 8 bytes
    /// (asm 04b2-04b7, 12fa-01306).
    fn rects_move_1118_0cfe(&mut self, _counts: Far, _x: u16, _y: u16) {}
    /// `FUN_1118_0de0(dst, a, b)` — rect union, 12 bytes (asm 0338-0359).
    fn rects_union_1118_0de0(&mut self, _dst: Far, _a: Far, _b: Far) {}
    /// `FUN_10d0_0655(0x60c, ss:local, p34, rgn2, rgn1)` — `01a7` op-1 arm
    /// (table@0x389[0]=0x254; asm 0204-0x227). The 0x60c is pushed as a
    /// dword (`666a0c060000`).
    fn draw_10d0_0655(&mut self, _buf: u32, _local: Far, _p34: Far, _rgn2: Far, _rgn1: Far) {}
    /// `FUN_10d0_06d1(…same shape…)` — op 2 (asm 027c-0x29f, table[1]=0x27c).
    fn draw_10d0_06d1(&mut self, _buf: u32, _local: Far, _p34: Far, _rgn2: Far, _rgn1: Far) {}
    /// `FUN_10d0_0617(…same shape…)` — op 3 (asm 022c-0x24f, table[2]=0x22c).
    fn draw_10d0_0617(&mut self, _buf: u32, _local: Far, _p34: Far, _rgn2: Far, _rgn1: Far) {}
    /// `FUN_10d0_0693(…same shape…)` — op 4 (asm 0204-0x227, table[3]=0x204).
    fn draw_10d0_0693(&mut self, _buf: u32, _local: Far, _p34: Far, _rgn2: Far, _rgn1: Far) {}
    /// `FUN_10d0_070f(p34, rgn1)` — op 5, two-far-arg form (asm 01ed-0x201,
    /// table[4]=0x1ed).
    fn draw_10d0_070f(&mut self, _p34: Far, _rgn1: Far) {}
    /// `FUN_10d0_0772(rec, x, y)` — plain-region move (asm 04be-04c6).
    fn move_10d0_0772(&mut self, _rec: Far, _x: u16, _y: u16) {}
    /// `FUN_1000_480f(dst, src, cx)` — far block copy, cx = byte count
    /// (asm 032f/0467/0b86).
    fn block_copy_1000_0480f(&mut self, _dst: Far, _src: Far, _bytes: u16) {}
    /// `DELETEOBJECT(h)` — GDI 0x1010:0x45, ONE word (asm 0095/00e1/019a).
    fn gdi_delete_object_1010_0045(&mut self, _h: u16) {}
    /// `CREATERECTRGN()` — 0x1010:0x40 after four zero words (asm 02c1-02c9).
    fn gdi_create_rect_rgn_1010_0040(&mut self) -> u16 {
        0
    }
    /// `COMBINERGN(tmp, h1, h2, op)` — 0x1010:0x2f (asm 02d0-02e6).
    fn gdi_combine_rgn_1010_002f(&mut self, _dst: u16, _a: u16, _b: u16, _op: u16) {}
    /// `GETRGNBOX(w, ss:rect)` — 0x1010:0x86 (asm 011c-0122); the harness
    /// writes the 4-word box through `rect`.
    fn gdi_get_rgn_box_1010_0086(&mut self, _w: u16, _rect: Far) -> u16 {
        0
    }
    /// `OFFSETRGN(h, x, y)` — 0x1010:0x65 (asm 049c-04a2).
    fn gdi_offset_rgn_1010_0065(&mut self, _h: u16, _x: u16, _y: u16) {}
    /// `GETSTOCKOBJECT(0)` — 0x1010:0x57 (asm 0815-0817).
    fn gdi_get_stock_object_1010_0057(&mut self, _obj: u16) -> u16 {
        0
    }
    /// `REGISTERCLASS(ss:&wndclass)` — 0x1028:0x39 (asm 082f-0834).
    fn user_register_class_1028_0039(&mut self, _wc: Far) -> u16 {
        0
    }
    /// `LOADICON(inst, ds:0x3c29)` — 0x1028:0xae (asm 07f8-07fd).
    fn user_load_icon_1028_00ae(&mut self, _inst: u16, _name: Far) -> u16 {
        0
    }
    /// `LOADCURSOR(0, 0x7f00)` — 0x1028:0xad; the 0x7f00 arg is pushed as a
    /// dword (asm 0805-080d `6668007f0000`).
    fn user_load_cursor_1028_00ad(&mut self, _hinst: u16, _name: u32) -> u16 {
        0
    }
    /// `CREATEWINDOW(…15 words…)` — 0x1028:0x29 (asm 0998-09d1). Push order
    /// (bottom→top): ds, ds:0x3c1e, ds, ds:0x3c32, dword[obj+8], obj[0],
    /// obj[2], obj[4], obj[6], 0, 0, [0x3c1c], box.seg, box.off — the two
    /// bare `ds` words are the data-segment renders (decomp `0x1000`
    /// placeholders).
    fn user_create_window_1028_0029(&mut self, _args: [u16; 15]) -> u16 {
        0
    }
    /// `DESTROYWINDOW(w)` — 0x1028:0x35 (asm 0e4e-0e4f).
    fn user_destroy_window_1028_0035(&mut self, _w: u16) {}
    /// `SETWINDOWLONG(w, 0, hwnd_far)` — 0x1028:0x88 (asm 0f2e-0f37).
    fn user_set_window_long_1028_0088(&mut self, _w: u16, _idx: u16, _hwnd: Far) {}
    /// `GETWINDOWLONG(w, 0)` — 0x1028:0x87, two-word shape (asm 0f51-0f56);
    /// returns `dx:ax`.
    fn user_get_window_long_1028_0087_2(&mut self, _w: u16) -> Far {
        NIL
    }
    /// `GETWINDOWLONG(rect.seg, rect.off, b, w, 0xfff0)` — 0x1028:0x87,
    /// five-word shape (asm 10e8-01102 push list then dx:ax → `0841`).
    fn user_get_window_long_1028_0087_5(
        &mut self,
        _rect_seg: u16,
        _rect_off: u16,
        _b: u16,
        _w: u16,
        _idx: u16,
    ) -> Far {
        NIL
    }
    /// `SETWINDOWTEXT(h, ss:text)` — 0x1028:0x25 (asm 1037-1044).
    fn user_set_window_text_1028_0025(&mut self, _h: u16, _text: Far) {}
    /// `SHOWWINDOW(h, cmd)` — 0x1028:0x2a (asm 108f-1095).
    fn user_show_window_1028_002a(&mut self, _h: u16, _cmd: u16) {}
    /// `SETWINDOWPOS(…7 words…)` — 0x1028:0xe8 (asm 11a1-11bd/121e-0122f/
    /// 1609-0161a). Push order recorded in `args`.
    fn user_set_window_pos_1028_00e8(&mut self, _args: [u16; 7]) {}
    /// `GETWINDOWRECT(h, ss:&rect)` — 0x1028:0x20 (asm 1256-0125c,
    /// 15e4-015ec); harness writes 4 words.
    fn user_get_window_rect_1028_0020(&mut self, _h: u16, _rect: Far) {}
    /// `GETMENU(h)` — 0x1028:0x9d (asm 128e-0128f, 1584-01587).
    fn user_get_menu_1028_009d(&mut self, _h: u16) -> u16 {
        0
    }
    /// `SETMENU(h, m)` — 0x1028:0x9e (asm 15ae-015b2).
    fn user_set_menu_1028_009e(&mut self, _h: u16, _m: u16) {}
    /// `LOADMENU([0x3c1c], ds:0x3c3b)` — 0x1028:0x96 (asm 1595-0159d).
    fn user_load_menu_1028_0096(&mut self, _inst: u16, _name: Far) -> u16 {
        0
    }
    /// `DESTROYMENU(m)` — 0x1028:0x98 (asm 1639-0163a).
    fn user_destroy_menu_1028_0098(&mut self, _m: u16) {}
    /// `DRAWMENUBAR(h)` — 0x1028:0xa0 (asm 162d-01630).
    fn user_draw_menu_bar_1028_00a0(&mut self, _h: u16) {}
    /// `GETSYSTEMMETRICS(idx)` — 0x1028:0xb3 (asm 0855…0950…1571…).
    fn get_system_metrics_1028_00b3(&mut self, _idx: u16) -> u16 {
        0
    }
    /// `FUN_1098_0c5b(obj)` — window-object release (asm 0e1a).
    fn win_free_1098_0c5b(&mut self, _obj: Far) {}
    /// `FUN_1098_0be7(obj)` — window-object free (asm 0e28).
    fn win_free2_1098_0be7(&mut self, _obj: Far) {}
    /// `FUN_1098_1192(dword[rec+7], rect)` — layer invalidate, 8 bytes
    /// (asm 1314-0131f, 1331-0133c).
    fn win_invalidate_1098_1192(&mut self, _a: Far, _rect: Far) {}
    /// `FUN_10c0_0e35(title, ss:buf)` — the seg-10c0 counted→NUL copy
    /// (0x10c0:0xe35; asm 100c-01101d); ported in section 2 — the test
    /// harness wires this seam to [`Seg10c0::FUN_10c0_0e35`].
    fn counted_to_nul_10c0_0e35(&mut self, _src: Far, _dst: Far) -> Far {
        NIL
    }
    /// `FUN_10c8_01b8(len, ss:buf)` — counted-length string build
    /// (0x10c8:0x1b8; asm 1028-01102f).
    fn strings_10c8_01b8(&mut self, _len: u16, _buf: Far) {}
    /// `FUN_10a8_054e(0xb u32)` — dialog-record alloc (0x10a8:0x54e;
    /// asm 0c45-0c48). Returns `dx:ax`.
    fn dialog_alloc_10a8_054e(&mut self, _size: u32) -> Far {
        NIL
    }
    /// `FUN_10a8_0c53(menu)` — menu release (0x10a8:0xc53; asm 1623-01625).
    fn dialog_release_10a8_0c53(&mut self, _menu: u16) {}
    /// `FUN_10a0_1a82(fourcc, id)` — resource find (0x10a0:0x1a82;
    /// asm 0d39-0d3f `push 0x444e4957 "WIND"`). Returns `dx:ax`.
    fn res_find_10a0_1a82(&mut self, _fourcc: u32, _id: u16) -> Far {
        NIL
    }
}

/// The seg-1128 object model: DGROUP scalars + far memory.
pub struct Seg1128<E: Seg1128Env> {
    pub env: E,
    pub mem: FarMem,
    /// DGROUP 0x3c1c (unlock 0x342e) — class-name word.
    pub dg_class_name: u16,
}

impl<E: Seg1128Env> Seg1128<E> {
    pub fn new(env: E) -> Self {
        Self { env, mem: FarMem::default(), dg_class_name: 0 }
    }

    /// Model-only scratch (hh16_1120 SCRATCH_SEL law): stack locals passed
    /// by reference to engine helpers.
    fn scratch(&self, off: u16) -> Far {
        far(crate::hh16_1120::SCRATCH_SEL, off)
    }

    /// `FUN_1128_0000` (hh16_raw.c:40847 / unlock_raw.c:40587; asm
    /// 1128:0000-005f; stack-check ax=4) — allocate a region object:
    /// `FUN_1120_0d03(10)` (0x0015), `*obj = 0xa` (0x0030), then
    /// `FUN_1118_0c32(0,0,0,0,obj+2)` (0x004b). Returns `dx:ax = obj`.
    pub fn FUN_1128_0000(&mut self) -> Far {
        let obj = self.env.heap_alloc_1120_0d03(0xa); // 0015
        if obj != NIL {
            self.mem.w16(obj, 0xa); // 0030
            self.env
                .rects_init_1118_0c32(0, 0, 0, 0, far(sel_of(obj), off_of(obj) + 2)); // 004b
        }
        obj // 0053-0056
    }

    /// `FUN_1128_0060` (hh16:40916 / unlock:40656; asm 0060-00ab; ax=0) —
    /// dispose a region object: if `*obj == 0x7fff && obj[0xa] != 0`, GDI
    /// delete the handle (ONE word, asm 0095); then `FUN_1120_0ddd(rec)`
    /// (00a0).
    pub fn FUN_1128_0060(&mut self, rec: Far) {
        let obj = self.mem.r32(rec); // 0071-0074
        if self.mem.r16(obj) == 0x7fff && self.mem.r16(obj + 0xa) != 0 {
            let h = self.mem.r16(obj + 0xa); // 0091
            self.env.gdi_delete_object_1010_0045(h); // 0095
        }
        self.env.heap_free_1120_0ddd(rec); // 00a0
    }

    /// `FUN_1128_00ac` (hh16:40934 / unlock:40674; asm 00ac-0105; ax=0) —
    /// reset to the plain state: optional GDI delete (00e1), then
    /// `FUN_1120_0e6c(0xa, rec)` (00ef) and `*obj = 0xa` (00fd).
    pub fn FUN_1128_00ac(&mut self, rec: Far) {
        let obj = self.mem.r32(rec); // 00bd-00c0
        if self.mem.r16(obj) == 0x7fff && self.mem.r16(obj + 0xa) != 0 {
            let h = self.mem.r16(obj + 0xa);
            self.env.gdi_delete_object_1010_0045(h); // 00e1
        }
        self.env.heap_reload_1120_0e6c(0xa, rec); // 00ef
        self.mem.w16(obj, 0xa); // 00fd
    }

    /// `FUN_1128_0106` (hh16:40987 / unlock:40727; asm 0106-01a6; ax=0xa) —
    /// set a region object's rect from a GDI region: `GETRGNBOX(h,
    /// ss:rect)` (0122), copy the box into obj+2..+a (012a-015a), and on
    /// result 3 (SIMPLEREGION, `cmp [bp-0xc],3` at 015e) reload via
    /// `FUN_1120_0e6c(0xc, rec)` (016d), `obj[0xa] = h`, `*obj = 0x7fff`
    /// (gnomon); else `FUN_1128_00ac(rec)` + `DELETEOBJECT(h)` (019a).
    pub fn FUN_1128_0106(&mut self, rec: Far, h: u16) {
        let rect = self.scratch(0); // ss:bp-0xa (asm 011e)
        let kind = self.env.gdi_get_rgn_box_1010_0086(h, rect); // 0122
        let obj = self.mem.r32(rec);
        self.mem.w16(obj + 4, self.mem.r16(rect)); // 0133 [bp-0xa]
        self.mem.w16(obj + 8, self.mem.r16(rect + 4)); // 0140 [bp-6]
        self.mem.w16(obj + 2, self.mem.r16(rect + 2)); // 014d [bp-8]
        self.mem.w16(obj + 6, self.mem.r16(rect + 6)); // 015a [bp-4]
        if kind == 3 {
            self.env.heap_reload_1120_0e6c(0xc, rec); // 016d
            self.mem.w16(obj + 0xa, h); // 017b
            self.mem.w16(obj, 0x7fff); // 0185
        } else {
            self.FUN_1128_00ac(rec); // 0193
            self.env.gdi_delete_object_1010_0045(h); // 019a
        }
    }

    /// `FUN_1128_01a7` (hh16:41059 / unlock:40799; asm 01a7-037e; ax=0xc20)
    /// — the region op dispatcher. Args `(rgn1: Far, rgn2: Far, p3: u16,
    /// p4: u16, op: u16)`; `p34 = far(p4, p3)` is the pair pushed at
    /// 01f0/02ec. Branch law per the raw tables (census): either object
    /// 0x7fff-gnomon → 02a7; both-gnomon → CREATERECTRGN/COMBINERGN/
    /// `FUN_1128_0106(p34, tmp)`; one-gnomon → `FUN_1128_00ac(p34)` +
    /// table@0x37f arms (op1/2 → `FUN_1118_0de0(local, obj+2, obj+2)`,
    /// op3/4/5 → `FUN_1000_480f(local, obj+2, 8)`) + `FUN_1128_0432(p34,
    /// local)`; both plain → table@0x389 arms (op1 `FUN_10d0_0655`, op2
    /// `06d1`, op3 `0617`, op4 `0693`, op5 `070f`).
    pub fn FUN_1128_01a7(&mut self, rgn1: Far, rgn2: Far, p3: u16, p4: u16, op: u16) {
        let p34 = far(p4, p3);
        let o1 = self.mem.r32(rgn1); // 01be-01c1
        let o2 = self.mem.r32(rgn2); // 01cd-01d0
        if self.mem.r16(o1) == 0x7fff || self.mem.r16(o2) == 0x7fff {
            // 01c9/01d8 je 0x2a7
            if self.mem.r16(o1) == 0x7fff && self.mem.r16(o2) == 0x7fff {
                // 02ad-02bf
                let tmp = self.env.gdi_create_rect_rgn_1010_0040(); // 02c9
                let h1 = self.mem.r16(o1 + 0xa); // 02d7
                let h2 = self.mem.r16(o2 + 0xa); // 02e1
                self.env.gdi_combine_rgn_1010_002f(tmp, h1, h2, op); // 02e6
                self.FUN_1128_0106(p34, tmp); // 02f3
            } else {
                // 02fd
                self.FUN_1128_00ac(p34); // 0304
                let local = self.scratch(0); // ss:bp-0xa (0319)
                let obj = if self.mem.r16(o1) == 0x7fff { o2 } else { o1 };
                match op {
                    // table@0x37f: [0]=0x336/[1]=0x338 → FUN_1118_0de0 arm
                    1 | 2 => {
                        self.env.rects_union_1118_0de0(
                            local,
                            far(sel_of(obj), off_of(obj) + 2),
                            far(sel_of(obj), off_of(obj) + 2),
                        ); // 0359
                    }
                    // table[2..4]=0x319 → FUN_1000_480f(local, obj+2, 8)
                    _ => {
                        self.env
                            .block_copy_1000_0480f(local, far(sel_of(obj), off_of(obj) + 2), 8); // 032f
                    }
                }
                self.FUN_1128_0432(p34, local); // 0370
            }
        } else if (1..=5).contains(&op) {
            // table@0x389 (asm 01e8); the 0x60c dword pad + ss:bp-0xc22 local
            let local = self.scratch(0x40);
            match op {
                1 => self.env.draw_10d0_0655(0x60c, local, p34, rgn2, rgn1), // 0272
                2 => self.env.draw_10d0_06d1(0x60c, local, p34, rgn2, rgn1), // 029a
                3 => self.env.draw_10d0_0617(0x60c, local, p34, rgn2, rgn1), // 024a
                4 => self.env.draw_10d0_0693(0x60c, local, p34, rgn2, rgn1), // 0222
                _ => self.env.draw_10d0_070f(p34, rgn1), // 01f9 (2-arg arm)
            }
        }
        // op outside 1..=5 with plain objects: ja 0x2a4 → jmp 0x376 (exit)
    }

    /// `FUN_1128_0393` (hh16:41204 / unlock:40943; asm 0393-03c2; ax=0) —
    /// `FUN_1128_01a7(a, b, b.off, b.seg, 5)`: pushes `5` then
    /// `[bp+0xc],[bp+0xa]` (b far → p4/p3) and `[bp+8],[bp+6]` twice
    /// (03a4-03b9) — the p34 pair IS `b`.
    pub fn FUN_1128_0393(&mut self, a: Far, b: Far) {
        self.FUN_1128_01a7(a, b, off_of(b), sel_of(b), 5);
    }

    /// `FUN_1128_0432` (hh16:41220 / unlock:40959; asm 0432-046f; ax=0) —
    /// `FUN_1128_00ac(rec)` then `FUN_1000_480f(obj+2, rect, 8)`
    /// (0450-0467).
    pub fn FUN_1128_0432(&mut self, rec: Far, rect: Far) {
        self.FUN_1128_00ac(rec); // 044a
        let obj = self.mem.r32(rec); // 0450
        self.env
            .block_copy_1000_0480f(far(sel_of(obj), off_of(obj) + 2), rect, 8); // 0459-0467
    }

    /// `FUN_1128_0470` (hh16:41236 / unlock:40975; asm 0470-04d3; ax=0) —
    /// move a region: gnomon → `OFFSETRGN(h, x, y)` + `FUN_1118_0cfe(obj+2,
    /// x, y)` (04a2/04b7); plain → `FUN_10d0_0772(rec, x, y)` (04c6).
    pub fn FUN_1128_0470(&mut self, rec: Far, x: u16, y: u16) {
        let obj = self.mem.r32(rec); // 0489
        if self.mem.r16(obj) == 0x7fff {
            let h = self.mem.r16(obj + 0xa); // 049c
            self.env.gdi_offset_rgn_1010_0065(h, x, y); // 04a2
            self.env
                .rects_move_1118_0cfe(far(sel_of(obj), off_of(obj) + 2), x, y); // 04b7
        } else {
            self.env.move_10d0_0772(rec, x, y); // 04c6
        }
    }

    /// `FUN_1128_04d4` (hh16:41259 / unlock:40998; asm 04d4-0503; ax=0) —
    /// `FUN_1128_01a7(a, b, c, d, 1)`: pushes `1` then the four words
    /// [bp+0x10],[bp+0xe],[bp+0xc],[bp+0xa],[bp+8],[bp+6] (04e5-04fa).
    pub fn FUN_1128_04d4(&mut self, a: Far, b: Far, c: u16, d: u16) {
        self.FUN_1128_01a7(a, b, c, d, 1);
    }

    /// `FUN_1128_078b` (hh16:41276 / unlock:41015; asm 078b-07b6; ax=0) —
    /// the gnomon handle query: `*obj == 0x7fff ? obj[0xa] : 0`
    /// (07a2-07af).
    pub fn FUN_1128_078b(&mut self, rec: Far) -> u16 {
        let obj = self.mem.r32(rec);
        if self.mem.r16(obj) == 0x7fff {
            self.mem.r16(obj + 0xa) // 07af
        } else {
            0 // 07a7
        }
    }

    /// `FUN_1128_07be` (hh16:41293 / unlock:41032; asm 07be-0840; ax=0x1a) —
    /// register the `MAC_WINDOW` class: `dg_class_name = w` (07d4); when
    /// `flag == 0` (07dc): `LOADICON(w, ds:0x3c29)` (07fd), `LOADCURSOR(0,
    /// 0x7f00)` (080d), `GETSTOCKOBJECT(0)` (0817), build the 10-word
    /// WNDCLASS at ss:bp-0x1c (07de-082b: style 0x2b, wndproc far, 0, 4,
    /// instance, icon, cursor, background, menu dword 0, name ds:0x3c1e)
    /// and `REGISTERCLASS(ss:&wc)` (0834).
    pub fn FUN_1128_07be(&mut self, w: u16, flag: u16, wndproc: Far) {
        self.dg_class_name = w; // 07d4
        if flag != 0 {
            return; // 07dc jne 0x839
        }
        let icon = self
            .env
            .user_load_icon_1028_00ae(w, far(0, DG1128_MENU_BAR)); // 07fd
        let cursor = self.env.user_load_cursor_1028_00ad(0, 0x7f00); // 080d
        let background = self.env.gdi_get_stock_object_1010_0057(0); // 0817
        let wc = self.scratch(0x40); // ss:bp-0x1c
        self.mem.w16(wc, 0x2b); // 07de
        self.mem.w32(wc + 2, wndproc); // 07e3
        self.mem.w16(wc + 6, 0); // 07eb
        self.mem.w16(wc + 8, 4); // 07f0
        self.mem.w16(wc + 0xa, w); // 07f5
        self.mem.w16(wc + 0xc, icon); // 0802
        self.mem.w16(wc + 0xe, cursor); // 0812
        self.mem.w16(wc + 0x10, background); // 081c
        self.mem.w32(wc + 0x12, 0); // 081f
        self.mem.w32(wc + 0x16, far(0, DG1128_MAC_WINDOW)); // 0827-082a
        self.env.user_register_class_1028_0039(wc); // 0834
    }

    /// `FUN_1128_0841` (hh16:41333 / unlock:41072; asm 0841-0986; ax=2) —
    /// adjust a screen rect by the window-decoration metrics per the style
    /// bits: `di = SM(5)` (cy border), `si = SM(6)` (cx border); bit
    /// 0xc00000 both → `left -= SM(4)−SM(6)`, changed=1; bit 0x800000
    /// alone → jump past (no latch); bit 0x400000 → the SM(8)/SM(7) four-arm
    /// WITHOUT the latch; bit 0x40000 → the SM(0x21)/SM(0x20) four-arm,
    /// changed=1; `decorate` → `left -= SM(0xf)+SM(6)`, changed=1; changed
    /// → border-pad all four (0963-097a).
    pub fn FUN_1128_0841(&mut self, style: u32, decorate: u8, rect: Far) {
        let cy = self.env.get_system_metrics_1028_00b3(5); // 0855
        let cx = self.env.get_system_metrics_1028_00b3(6); // 085e
        let mut changed = 0u8; // [bp-3] (0867)
        if style & 0xc00000 == 0xc00000 {
            let sm4 = self.env.get_system_metrics_1028_00b3(4); // 087d
            let v = self.mem.r16(rect).wrapping_sub(sm4.wrapping_sub(cx));
            self.mem.w16(rect, v); // 0889
            changed = 1; // 088c
        } else if style & 0x800000 == 0 {
            if style & 0x400000 == 0x400000 {
                let sm8 = self.env.get_system_metrics_1028_00b3(8); // 08b8
                let v = self.mem.r16(rect).wrapping_sub(sm8);
                self.mem.w16(rect, v); // 08c2
                let sm8 = self.env.get_system_metrics_1028_00b3(8); // 08c5
                let v = self.mem.r16(rect + 4).wrapping_add(sm8);
                self.mem.w16(rect + 4, v); // 08cf
                let sm7 = self.env.get_system_metrics_1028_00b3(7); // 08d3
                let v = self.mem.r16(rect + 2).wrapping_sub(sm7);
                self.mem.w16(rect + 2, v); // 08dd
                let sm7 = self.env.get_system_metrics_1028_00b3(7); // 08e1
                let v = self.mem.r16(rect + 6).wrapping_add(sm7);
                self.mem.w16(rect + 6, v); // 08eb
            }
        }
        if style & 0x40000 == 0x40000 {
            let sm21 = self.env.get_system_metrics_1028_00b3(0x21); // 0901
            let v = self.mem.r16(rect).wrapping_sub(sm21.wrapping_sub(cx));
            self.mem.w16(rect, v); // 090d
            let sm21 = self.env.get_system_metrics_1028_00b3(0x21); // 0910
            let v = self.mem.r16(rect + 4).wrapping_add(sm21.wrapping_sub(cx));
            self.mem.w16(rect + 4, v); // 091c
            let sm20 = self.env.get_system_metrics_1028_00b3(0x20); // 0920
            let v = self.mem.r16(rect + 2).wrapping_sub(sm20.wrapping_sub(cy));
            self.mem.w16(rect + 2, v); // 092c
            let sm20 = self.env.get_system_metrics_1028_00b3(0x20); // 0930
            let v = self.mem.r16(rect + 6).wrapping_add(sm20.wrapping_sub(cy));
            self.mem.w16(rect + 6, v); // 093c
            changed = 1; // 0940
        }
        if decorate != 0 {
            let smf = self.env.get_system_metrics_1028_00b3(0xf); // 094a
            let v = self.mem.r16(rect).wrapping_sub(smf.wrapping_add(cx));
            self.mem.w16(rect, v); // 0956
            changed = 1; // 0959
        }
        if changed != 0 {
            let v = self.mem.r16(rect).wrapping_sub(cx);
            self.mem.w16(rect, v); // 0966
            let v = self.mem.r16(rect + 4).wrapping_add(cx);
            self.mem.w16(rect + 4, v); // 096c
            let v = self.mem.r16(rect + 2).wrapping_sub(cy);
            self.mem.w16(rect + 2, v); // 0973
            let v = self.mem.r16(rect + 6).wrapping_add(cy);
            self.mem.w16(rect + 6, v); // 097a
        }
    }

    /// `FUN_1128_0987` (hh16:41400 / unlock:41139; asm 0987-09d9; ax=0) —
    /// create the engine window: `CREATEWINDOW` (0x1028:0x29, 24 bytes —
    /// 15-word push list cited on the seam) with the class `s_Mac_Window`,
    /// title `s_Untitled`, style dword obj+8, rect obj+0..6, the
    /// dg_class_name word, and the `box` far pair.
    pub fn FUN_1128_0987(&mut self, rec: Far, bx: Far) {
        let obj = self.mem.r32(rec);
        self.env.user_create_window_1028_0029([
            0,                      // 0998 `push ds` (segment render)
            DG1128_MAC_WINDOW,      // 0999-099c
            0,                      // 099c `push ds`
            DG1128_UNTITLED,        // 099d-099f
            self.mem.r16(obj + 8),  // 09a3 dword low
            self.mem.r16(obj + 10), // 09a3 dword high
            self.mem.r16(obj),      // 09ab
            self.mem.r16(obj + 2),  // 09b1
            self.mem.r16(obj + 4),  // 09b7
            self.mem.r16(obj + 6),  // 09bd
            0,                      // 09c3
            0,                      // 09c5
            self.dg_class_name,     // 09c7 [0x3c1c]
            sel_of(bx),             // 09cb [bp+0xc]
            off_of(bx),             // 09ce [bp+0xa]
        ]);
    }

    /// `FUN_1128_09da` (hh16:41424 / unlock:41163; asm 09da-0a18; ax=4) —
    /// store the hwnd word: `*dword[rec] + 5 = w` (09fe) then
    /// `FUN_1128_0f1d(w, dword[rec])` (0x0a09).
    pub fn FUN_1128_09da(&mut self, w: u16, rec: Far) {
        let obj = self.mem.r32(rec); // 09f3
        self.mem.w16(obj + 5, w); // 09fe
        self.FUN_1128_0f1d(w, obj); // 0a09
    }

    /// `FUN_1128_0a19` (hh16:41442 / unlock:41181; asm 0a19-0a57; ax=0) —
    /// reset to the empty-cursor state: dword obj+8 = 0xcf0000 (0a2d),
    /// words obj+6/4/2/0 = 0x8000 (0a36-0a51).
    pub fn FUN_1128_0a19(&mut self, rec: Far) {
        let obj = self.mem.r32(rec);
        self.mem.w32(obj + 8, 0xcf0000); // 0a2d
        self.mem.w16(obj + 6, 0x8000); // 0a3c
        self.mem.w16(obj + 4, 0x8000); // 0a43
        self.mem.w16(obj + 2, 0x8000); // 0a4a
        self.mem.w16(obj, 0x8000); // 0a51
    }

    /// `FUN_1128_0a58` (hh16:41465 / unlock:41204; asm 0a58-0bd5; ax=8) —
    /// build a cursor object from `(rec, rect, p3: u8, kind: u16, p5: u8)`:
    /// style dword obj+8 = 0xc40000|0x2000000 (0a71/0a7d) | 0x80000 if p5
    /// (0a8f) | 0x10000000 if p3 (0aa1); kind switch per table@0xbd6
    /// (1/3 → |0x400000|0x80000000 &0xff33ffff; 2 → |0x800000 …; 5 →
    /// |0x400000 &0xfffbffff; 8 → |0x30000; 0xc → |0x30000 &0xfffbffff;
    /// default → &0xfffbffff; 0 → none); 0x10000→|0x40000 promotion
    /// (0b42-0b50); narrow-rect demotion `right−left < 0x3c` → &0xfff4ffff
    /// (0b5c-0b6f); `FUN_1000_480f(ss:local, rect, 8)` (0b86);
    /// `FUN_1128_0841(style, 0, ss:local)` (0b9b); store the decorated box
    /// (0ba1-0bca: obj[0]=local[0], obj[2]=local[1], obj[4]=local[2]−w0,
    /// obj[6]=local[3]−w1).
    pub fn FUN_1128_0a58(&mut self, rec: Far, rect: Far, p3: u8, kind: u16, p5: u8) {
        let obj = self.mem.r32(rec);
        let mut style: u32 = 0xc40000 | 0x2000000; // 0a71/0a7d
        if p5 != 0 {
            style |= 0x80000; // 0a8f
        }
        if p3 != 0 {
            style |= 0x10000000; // 0aa1
        }
        match kind {
            1 | 3 => {
                style |= 0x400000; // 0afd (shared 0xaf0; si≠2)
                style |= 0x80000000; // 0b0e
                style &= 0xff33ffff; // 0b1a
            }
            2 => {
                style |= 0x800000; // 0af5
                style |= 0x80000000;
                style &= 0xff33ffff;
            }
            5 => {
                style |= 0x400000; // 0b28
                style &= 0xfffbffff; // 0b34
            }
            8 => {
                style |= 0x30000; // 0ae5
            }
            0xc => {
                style |= 0x30000; // 0acb
                style &= 0xfffbffff; // 0ad7
            }
            _ => {
                style &= 0xfffbffff; // 0abb
            }
        }
        self.mem.w32(obj + 8, style);
        if style & 0x10000 != 0 {
            style |= 0x40000; // 0b50
            self.mem.w32(obj + 8, style);
        }
        if self.mem.r16(rect + 6).wrapping_sub(self.mem.r16(rect + 2)) < 0x3c {
            let s = self.mem.r32(obj + 8) & 0xfff4ffff; // 0b6f
            self.mem.w32(obj + 8, s);
        }
        let local = self.scratch(0); // ss:bp-0xa (0b78)
        self.env.block_copy_1000_0480f(local, rect, 8); // 0b86
        self.FUN_1128_0841(self.mem.r32(obj + 8), 0, local); // 0b9b
        self.mem.w16(obj, self.mem.r16(local)); // 0ba7
        self.mem.w16(obj + 2, self.mem.r16(local + 2)); // 0bb0
        let v = self.mem.r16(local + 4).wrapping_sub(self.mem.r16(local));
        self.mem.w16(obj + 4, v); // 0bba
        let v = self.mem.r16(local + 6).wrapping_sub(self.mem.r16(local + 2));
        self.mem.w16(obj + 6, v); // 0bc7
    }

    /// `FUN_1128_0c33` (hh16:41542 / unlock:41281; asm 0c33-0cf7; ax=0x10) —
    /// create a window record: `FUN_10a8_054e(0xb)` (0c48); on success:
    /// object build via `FUN_1128_0a58`/`FUN_1128_0a19` (branch on a2,
    /// 0c5f), record init (dword +7 = 0 at 0c96, byte +4 = a4 at 0ca5),
    /// `FUN_1128_0fbb(alloc, movsx a9)` (0cb6), `FUN_1128_0987(alloc,
    /// ss:local)` (0cca), and `FUN_1128_0ffa(alloc, a3)` when a3 ≠ 0
    /// (0ce3). Args per the 24-byte push list (producer 0d24): `(a1: Far,
    /// a2: Far, a3: Far, a4: u8, a5: u16, a6: Far, a8: u8, a9: u16)`.
    pub fn FUN_1128_0c33(
        &mut self,
        _a1: Far,
        a2: Far,
        a3: Far,
        a4: u8,
        a5: u16,
        _a6: Far,
        a8: u8,
        a9: u16,
    ) -> Far {
        let alloc = self.env.dialog_alloc_10a8_054e(0xb); // 0c48
        if alloc == NIL {
            return NIL; // 0c5b → 0ceb
        }
        let local = self.scratch(0x60); // ss:bp-0x12 (0c7a)
        if a2 == NIL {
            self.FUN_1128_0a19(alloc); // 0c8d
        } else {
            self.FUN_1128_0a58(alloc, a2, a4, a5, a8); // 0c7f
        }
        self.mem.w32(alloc + 7, 0); // 0c96
        self.mem.w8(alloc + 4, a4); // 0ca5
        self.FUN_1128_0fbb(alloc, (a9 as i16) as i32 as u32 as Far); // 0cb6 (movsx dword)
        self.FUN_1128_0987(alloc, local); // 0cca
        if a3 != NIL {
            self.FUN_1128_0ffa(alloc, a3); // 0ce3
        }
        alloc // 0ceb-0cee
    }

    /// `FUN_1128_0d24` (hh16:41636 / unlock:41375; asm 0d24-0daf; ax=4) —
    /// create a window from a `WIND` resource: `FUN_10a0_1a82(0x444e4957
    /// "WIND", w)` (0d3f); deref `res→obj` and forward the seven-word arg
    /// block to `FUN_1128_0c33` (0da3, 24 bytes: res, res+0x12,
    /// obj[0xa]byte, obj[8], p3, obj[0xc]byte, obj[0xe]).
    pub fn FUN_1128_0d24(&mut self, w: u16, p2: Far, p3: Far) {
        let res = self.env.res_find_10a0_1a82(0x444e4957, w); // 0d3f
        if res == NIL {
            return; // 0d52
        }
        let obj = self.mem.r32(res); // 0d54-0d57
        let style = self.mem.r8(obj + 0xa); // 0d7f
        let kind = self.mem.r16(obj + 8); // 0d75
        let b6 = self.mem.r8(obj + 0xc); // 0d64
        let a9 = self.mem.r16(obj + 0xe); // 0d5a
        self.FUN_1128_0c33(
            p2,
            res,
            far(sel_of(res), off_of(res) + 0x12),
            style,
            kind,
            p3,
            b6,
            a9,
        ); // 0da3
    }

    /// `FUN_1128_0dcf` (hh16:41718 / unlock:41457; asm 0dcf-0e5b; ax=4) —
    /// close a window: clear `rec[5]` (0def), take and free the stored
    /// object dword at rec+7 via `FUN_1098_0c5b`/`FUN_1098_0be7`
    /// (0e1a/0e28), `FUN_1120_0833(rec)` (0e36); then when `w != 0`:
    /// `FUN_1128_0f1d(w, 0)` (0e46) and `DESTROYWINDOW(w)` (0e4f).
    pub fn FUN_1128_0dcf(&mut self, rec: Far, w: u16) {
        if rec != NIL {
            self.mem.w16(rec + 5, 0); // 0def
            let obj = self.mem.r32(rec + 7); // 0df8
            if obj != NIL {
                self.mem.w32(rec + 7, 0); // 0e0b
                self.env.win_free_1098_0c5b(obj); // 0e1a
                self.env.win_free2_1098_0be7(obj); // 0e28
            }
            self.env.heap_free2_1120_0833(rec); // 0e36
        }
        if w != 0 {
            self.FUN_1128_0f1d(w, NIL); // 0e42-0e46 (push 0 dword, si)
            self.env.user_destroy_window_1028_0035(w); // 0e4f
        }
    }

    /// `FUN_1128_0e85` (hh16:41803 / unlock:41542; asm 0e85-0eb1; ax=0) —
    /// `FUN_1128_0dcf(FUN_1128_0f40(w), 0)`: fetch the window's stored
    /// record far (0e9c) and close it (0ea7; a2 = the pushed dword 0).
    pub fn FUN_1128_0e85(&mut self, w: u16) {
        let rec = self.FUN_1128_0f40(w); // 0e9c
        self.FUN_1128_0dcf(rec, 0);
    }

    /// `FUN_1128_0eb2` (hh16:41821 / unlock:41560; asm 0eb2-0f00; ax=4) —
    /// the WM_DESTROY twin: fetch the record (0ec9); non-null → clear it
    /// (`FUN_1128_0f1d(w, 0)`, 0ee2) and `FUN_1128_0dcf(rec, 0)` (0ef3).
    pub fn FUN_1128_0eb2(&mut self, w: u16) {
        let rec = self.FUN_1128_0f40(w); // 0ec9
        if rec != NIL {
            self.FUN_1128_0f1d(w, NIL); // 0ee2
            self.FUN_1128_0dcf(rec, 0); // 0ef3
        }
    }

    /// `FUN_1128_0f01` (hh16:41881 / unlock:41620; asm 0f01-0f1c; ax=0) —
    /// `rec[5]` word (0f15).
    pub fn FUN_1128_0f01(&mut self, rec: Far) -> u16 {
        self.mem.r16(rec + 5)
    }

    /// `FUN_1128_0f1d` (hh16:41895 / unlock:41634; asm 0f1d-0f3e; ax=0) —
    /// `SETWINDOWLONG(w, 0, hwnd_far)` (0x1028:0x88; 8 bytes: push w, 0,
    /// dword hwnd).
    pub fn FUN_1128_0f1d(&mut self, w: u16, hwnd: Far) {
        self.env.user_set_window_long_1028_0088(w, 0, hwnd); // 0f37
    }

    /// `FUN_1128_0f40` (hh16:41910 / unlock:41649; asm 0f40-0f5e; ax=0) —
    /// `GETWINDOWLONG(w, 0)` → `dx:ax` far (0x1028:0x87, two-word shape,
    /// 0f51-0f56).
    pub fn FUN_1128_0f40(&mut self, w: u16) -> Far {
        self.env.user_get_window_long_1028_0087_2(w)
    }

    /// `FUN_1128_0f5f` (hh16:41925 / unlock:41664; asm 0f5f-0f9a; ax=4) —
    /// store the dword v into the record fetched by `FUN_1128_0f40(w)`
    /// (0f75), guarded on non-null (0f81): `rec[7] = v` (0f8f).
    pub fn FUN_1128_0f5f(&mut self, w: u16, v: Far) {
        let rec = self.FUN_1128_0f40(w);
        if rec != NIL {
            self.mem.w32(rec + 7, v); // 0f8f
        }
    }

    /// `FUN_1128_0fbb` (hh16:41945 / unlock:41684; asm 0fbb-0fda; ax=0) —
    /// `*rec = dword` (0fd3).
    pub fn FUN_1128_0fbb(&mut self, rec: Far, v: Far) {
        self.mem.w32(rec, v);
    }

    /// `FUN_1128_0fdb` (hh16:41960 / unlock:41699; asm 0fdb-0ff9; ax=0) —
    /// `dx:ax = *rec` (0fef/0ff3).
    pub fn FUN_1128_0fdb(&mut self, rec: Far) -> Far {
        self.mem.r32(rec)
    }

    /// `FUN_1128_0ffa` (hh16:41974 / unlock:41713; asm 0ffa-104f; ax=0x100)
    /// — set the window title: `FUN_10c0_0e35(title, ss:buf)` (1018), the
    /// title's counted length byte → `FUN_10c8_01b8(len, ss:buf)` (102f),
    /// then `SETWINDOWTEXT(rec[5], ss:buf)` (0x1028:0x25, 1044).
    pub fn FUN_1128_0ffa(&mut self, rec: Far, title: Far) {
        let buf = self.scratch(0x80); // ss:bp-0x102 (asm 100d)
        self.env.counted_to_nul_10c0_0e35(title, buf); // 1018
        let len = self.mem.r8(title) as u16; // 1020-011028 (byte es:[bx])
        self.env.strings_10c8_01b8(len, buf); // 102f
        let h = self.mem.r16(rec + 5); // 103a
        self.env.user_set_window_text_1028_0025(h, buf); // 1044
    }

    /// `FUN_1128_107b` (hh16:42005 / unlock:41744; asm 107b-10a5; ax=0) —
    /// `SHOWWINDOW(rec[5], 4)` (1095) and `rec[4] = 1` (109d).
    pub fn FUN_1128_107b(&mut self, rec: Far) {
        let h = self.mem.r16(rec + 5); // 108f
        self.env.user_show_window_1028_002a(h, 4); // 1095
        self.mem.w8(rec + 4, 1); // 109d
    }

    /// `FUN_1128_10d7` (hh16:42021 / unlock:41760; asm 10d7-1108; ax=0) —
    /// `FUN_1128_0841(GETWINDOWLONG(rect.seg, rect.off, b, w, 0xfff0), b,
    /// rect)`: five-word push list 10e8-01102 (push [bp+0xc], [bp+0xa],
    /// byte [bp+8], [bp+6], 0xfff0), then the style dword + byte b + rect
    /// far into `0841` (10fc-01102).
    pub fn FUN_1128_10d7(&mut self, w: u16, b: u8, rect: Far) {
        let style =
            self.env
                .user_get_window_long_1028_0087_5(sel_of(rect), off_of(rect), b as u16, w, 0xfff0);
        self.FUN_1128_0841(style, b, rect); // 10ff
    }

    /// `FUN_1128_1109` (hh16:42042 / unlock:41781; asm 1109-1169; ax=8) —
    /// client adjust: zero the 8-byte local (111b-01126), run
    /// `FUN_1128_10d7(w, b, ss:local)` (1136), then subtract the decorated
    /// local from `*rect` word-wise (113c-0115f: rect[2]−=local[2],
    /// rect[0]−=local[0], rect[6]−=local[3], rect[4]−=local[1] — the raw
    /// order).
    pub fn FUN_1128_1109(&mut self, w: u16, b: u8, rect: Far) {
        let local = self.scratch(0x10); // ss:bp-0xa (its own frame slot)
        for i in 0..4u32 {
            self.mem.w16(local + i * 2, 0);
        }
        self.FUN_1128_10d7(w, b, local); // 1136
        for (i, l) in [(2u32, 2u32), (0, 0), (6, 6), (4, 4)] {
            let v = self.mem.r16(rect + i).wrapping_sub(self.mem.r16(local + l));
            self.mem.w16(rect + i, v);
        }
    }

    /// `FUN_1128_116a` (hh16:42072 / unlock:41811; asm 116a-11c8; ax=8) —
    /// `si = rec[5]` (1180); local (bp-8)=x, (bp-0xa)=y (1184-0118d);
    /// `FUN_1128_10d7(si, b, ss:local)` (119b); `SETWINDOWPOS(si, 0,
    /// local[bp-8], local[bp-0xa], 0, 0, flag ? 1 : 0x15)` (0x1028:0xe8,
    /// 11bd) — the x/y are the 10d7-decorated local words.
    pub fn FUN_1128_116a(&mut self, rec: Far, x: u16, y: u16, flag: u8, b: u8) {
        let h = self.mem.r16(rec + 5);
        let local = self.scratch(0x20); // ss:bp-0xa (its own frame slot)
        self.mem.w16(local + 2, x); // [bp-8]
        self.mem.w16(local, y); // [bp-0xa]
        self.FUN_1128_10d7(h, b, local); // 119b
        let cmd: u16 = if flag != 0 { 1 } else { 0x15 }; // 11ae-011bc
        self.env.user_set_window_pos_1028_00e8([
            h,
            0,
            self.mem.r16(local + 2),
            self.mem.r16(local),
            0,
            0,
            cmd,
        ]); // 11bd
    }

    /// `FUN_1128_11ca` (hh16:42102 / unlock:41841; asm 11ca-123b; ax=8) —
    /// `si = rec[5]` (11e0); local zeros + (bp-4)=x, (bp-6)=y
    /// (11e4-011f5); `FUN_1128_10d7(si, b, ss:local)` (1203);
    /// `SETWINDOWPOS(si, 0, 0, 0, x−local[bp-8], y−local[bp-0xa], flag ?
    /// 0x16 : 0x1e)` (0x1028:0xe8, 122f).
    pub fn FUN_1128_11ca(&mut self, rec: Far, x: u16, y: u16, flag: u8, b: u8) {
        let h = self.mem.r16(rec + 5);
        let local = self.scratch(0x30); // ss:bp-0xa (its own frame slot)
        self.mem.w16(local, 0); // [bp-0xa]
        self.mem.w16(local + 2, 0); // [bp-8]
        self.mem.w16(local + 6, x); // [bp-4]
        self.mem.w16(local + 4, y); // [bp-6]
        self.FUN_1128_10d7(h, b, local); // 1203
        let dx = x.wrapping_sub(self.mem.r16(local + 2)); // 1213
        let dy = y.wrapping_sub(self.mem.r16(local)); // 121a
        let cmd: u16 = if flag != 0 { 0x16 } else { 0x16 | 8 }; // 121e-0122e
        self.env.user_set_window_pos_1028_00e8([h, 0, 0, 0, dx, dy, cmd]); // 122f
    }

    /// `FUN_1128_123c` (hh16:42134 / unlock:41873; asm 123c-134b; ax=0xc) —
    /// menu-bar move: `si = rec[5]` (1252); `GETWINDOWRECT(si, ss:local)`
    /// (0x1028:0x20, 125c); copy to `*rect` (1261-01284: rect+2=local[0],
    /// rect+6=local[2], rect+0=local[1], rect+4=local[3]);
    /// `FUN_1128_1109(si, GETMENU(si) != 0, rect)` (12a2); save left=rect+2
    /// and top=rect+0 (12ab/12b5); refill rect from local (12c1-012de);
    /// `FUN_1128_1109(si, b, rect)` (12ee); `FUN_1118_0cfe(rect, −left,
    /// −top)` (1306); two `FUN_1098_1192(dword[rec+7], rect[+4])`
    /// invalidations (131f, 133c).
    pub fn FUN_1128_123c(&mut self, rec: Far, b: u8, rect: Far) {
        let h = self.mem.r16(rec + 5); // 1252
        let local = self.scratch(0); // ss:bp-0xa
        self.env.user_get_window_rect_1028_0020(h, local); // 125c
        self.mem.w16(rect + 2, self.mem.r16(local)); // 1267
        self.mem.w16(rect + 6, self.mem.r16(local + 4)); // 01271
        self.mem.w16(rect, self.mem.r16(local + 2)); // 127b
        self.mem.w16(rect + 4, self.mem.r16(local + 6)); // 01284
        let has_menu = self.env.user_get_menu_1028_009d(h); // 128f
        self.FUN_1128_1109(h, u8::from(has_menu != 0), rect); // 12a2
        let left = self.mem.r16(rect + 2); // 12ab
        let top = self.mem.r16(rect); // 12b5
        self.mem.w16(rect + 2, self.mem.r16(local)); // 12c1
        self.mem.w16(rect + 6, self.mem.r16(local + 4)); // 012cb
        self.mem.w16(rect, self.mem.r16(local + 2)); // 012d5
        self.mem.w16(rect + 4, self.mem.r16(local + 6)); // 012de
        self.FUN_1128_1109(h, b, rect); // 12ee
        self.env.rects_move_1118_0cfe(
            rect,
            (left as i16).wrapping_neg() as u16,
            (top as i16).wrapping_neg() as u16,
        ); // 1306
        let dword7 = self.mem.r32(rec + 7); // 1314-0131b
        self.env.win_invalidate_1098_1192(dword7, rect); // 131f
        self.env.win_invalidate_1098_1192(dword7, rect + 4); // 133c ([bp+0xc]+4)
    }

    /// `FUN_1128_1390` (hh16:42185 / unlock:41924; asm 1390-13bd; ax=0) —
    /// `FUN_1128_116a(a, b, c, d, e)` (push 0 then the five words,
    /// 13a1-013b7).
    pub fn FUN_1128_1390(&mut self, a: Far, b: u16, c: u16, d: u8, e: u8) {
        self.FUN_1128_116a(a, b, c, d, e);
    }

    /// `FUN_1128_1402` (hh16:42203 / unlock:41942; asm 1402-142f; ax=0) —
    /// `FUN_1128_11ca(a, b, c, d, e)` (1413-01429).
    pub fn FUN_1128_1402(&mut self, a: Far, b: u16, c: u16, d: u8, e: u8) {
        self.FUN_1128_11ca(a, b, c, d, e);
    }

    /// `FUN_1128_1470` (hh16:42221 / unlock:41960; asm 1470-1499; ax=0) —
    /// `FUN_1128_123c(a, 0, far(d, c))` (push [bp+0xc],[bp+0xa], 0,
    /// [bp+8], [bp+6]; 1481-01493).
    pub fn FUN_1128_1470(&mut self, a: Far, c: u16, d: u16) {
        self.FUN_1128_123c(a, 0, far(d, c));
    }

    /// `FUN_1128_1551` (hh16:42237 / unlock:41976; asm 1551-1647; ax=0x12) —
    /// the menu-bar swap: `h = rec[5]` (1568); `delta = SM(0xf) + SM(6)`
    /// (1571-01581); `old = GETMENU(h)` (1587); `new = new_menu != 0 ?
    /// LOADMENU(dg_class_name, ds:0x3c3b) : 0` (158e-015a6); when
    /// `new != old` (15a8): `SETMENU(h, new)` (15b2); the delta law
    /// (15b7-015de: `+delta` when old==0 && new!=0, `−delta` when new==0 &&
    /// old!=0, else 0); when non-zero: `GETWINDOWRECT(h, ss:local)`
    /// (15ec), `SETWINDOWPOS(h, 0, 0, 0, local.right−local.left,
    /// local.bottom−local.top+dh, 0x16)` (0x1028:0xe8, 161a); then
    /// `FUN_10a8_0c53(new)` + `DRAWMENUBAR(h)` when new (1625/1630) and
    /// `DESTROYMENU(old)` when old (163a).
    pub fn FUN_1128_1551(&mut self, rec: Far, new_menu: Far) {
        let h = self.mem.r16(rec + 5); // 1568
        let smf = self.env.get_system_metrics_1028_00b3(0xf); // 1571
        let sm6 = self.env.get_system_metrics_1028_00b3(6); // 1579
        let delta = smf.wrapping_add(sm6); // 157f
        let old = self.env.user_get_menu_1028_009d(h); // 1587
        let new = if new_menu != NIL {
            self.env
                .user_load_menu_1028_0096(self.dg_class_name, far(0, DG1128_MENU_BAR)) // 1595-0159d
        } else {
            0 // 15a4
        };
        if new != old {
            self.env.user_set_menu_1028_009e(h, new); // 15b2
            let dh: i16 = if old == 0 && new != 0 {
                delta as i16 // 15bf-015c5
            } else if new == 0 && old != 0 {
                -(delta as i16) // 15cf-015d7
            } else {
                0 // 15d9
            };
            if dh != 0 {
                let local = self.scratch(0xa0); // ss:bp-0x10 (15e8)
                self.env.user_get_window_rect_1028_0020(h, local); // 15ec
                let width = self.mem.r16(local + 4).wrapping_sub(self.mem.r16(local)); // 15f1 ([bp-0xc]-[bp-0x10])
                let height = self
                    .mem
                    .r16(local + 6)
                    .wrapping_sub(self.mem.r16(local + 2))
                    .wrapping_add(dh as u16); // 15fa-01606
                self.env
                    .user_set_window_pos_1028_00e8([h, 0, 0, 0, width, height, 0x16]); // 161a
            }
            if new != 0 {
                self.env.dialog_release_10a8_0c53(new); // 1625
                self.env.user_draw_menu_bar_1028_00a0(h); // 1630
            }
            if old != 0 {
                self.env.user_destroy_menu_1028_0098(old); // 163a
            }
        }
    }
}

// ---------------------------------------------------------------------
// Section 2 — seg 10c0 (HH16.EXE entry 27 / UNLOCK.EXE entry 29)
// ---------------------------------------------------------------------

/// DGROUP word 0x1d66 (unlock 0x1652) — the open prefs-file handle
/// (0xffff = none). Sites: 0994/09ac/09b3/09ed/0a2a/0a5e/0a95/0abf/0aec/0b27.
pub const DG10C0_PREF_HANDLE: u16 = 0x1d66;
/// DGROUP 0x1d68 / unlock 0x1654 — `s_prefs_ini` (asm 08c5).
pub const DG10C0_S_PREFS_INI: u16 = 0x1d68;
/// DGROUP 0x1d72 / unlock 0x165e — `s_Unable_to_create_or_open_pref_fi_`
/// (asm 0913).
pub const DG10C0_S_UNABLE: u16 = 0x1d72;
/// DGROUP 0x1d95 / unlock 0x1681 — `s_GetPrefId_` (asm 090f).
pub const DG10C0_S_GETPREFID: u16 = 0x1d95;
/// DGROUP 0x1d9f / unlock 0x168b — `s_configuration_` (asm 0b24).
pub const DG10C0_S_CONFIGURATION: u16 = 0x1d9f;
/// DGROUP 0x1dcc / unlock 0x16b8 — `s_Sorry__a_file_needed_for_the_ope_`
/// (asm 0f78).
pub const DG10C0_S_SORRY: u16 = 0x1dcc;
/// DGROUP byte 0x1eb4 (unlock 0x17a0) — the resource-prot latch
/// (`FUN_10c0_1473` write, asm 1487; reads 1314/135e/13a8/13f5/1487).
pub const DG10C0_PROT_LATCH: u16 = 0x1eb4;
/// DGROUP 0x62d2/0x62d4 (unlock 0x59ba/bc) — the drag-region far pointer
/// read by `FUN_10c0_11ff` (asm 1210/1214).
pub const DG10C0_DRAG_RGN: u16 = 0x62d2;
/// DGROUP 0x6312/0x6314 (unlock 0x59fa/fc) — cursor-cache slot B
/// (101e/1153).
pub const DG10C0_CURSOR_B: u16 = 0x6312;
/// DGROUP 0x6316/0x6318 (unlock 0x59fe/5a00) — cursor-cache slot A.
pub const DG10C0_CURSOR_A: u16 = 0x6316;
/// DGROUP 0x6350 (unlock 0x5a38) — the active drag-window record far
/// pointer (123d reads record words +6/+8, asm 1275/128c/12b7).
pub const DG10C0_ACTIVE_REC: u16 = 0x6350;
/// DGROUP 0x7560/0x7562 (unlock 0x6c48/a) — the `FUN_1120_0419` probe
/// target written by `FUN_10c0_0f32` (asm 0f44/0f4a).
pub const DG10C0_PROBE_TGT: u16 = 0x7560;
/// The far pointer stored by `FUN_10c0_0f32` (asm 0f44 kind-2 segment
/// fixup + 0f4a kind-5 offset fixup → 0x10c0:0xfde; the Ghidra render is
/// `*(undefined2 *)0x7562 = 0x10c0; *(undefined2 *)0x7560 = 0xfde`).
pub const PROBE_TARGET: Far = far(0x10c0, 0xfde);

/// Engine/Win16 seams for the seg-10c0 ports.
pub trait Seg10c0Env {
    /// `DESTROYWINDOW(h)` — 0x1028:0x35 (asm 04f6-0500).
    fn user_destroy_window_1028_0035(&mut self, _h: u16) {}
    /// `FUN_1120_0833(rec)` — record free (asm 0500-0506).
    fn heap_free2_1120_0833(&mut self, _rec: Far) {}
    /// `GETWINDOWWORD(h, 0xfff4)` — 0x1028:0x85 (asm 0550-0557).
    fn user_get_window_word_1028_0085(&mut self, _h: u16, _idx: u16) -> u16 {
        0
    }
    /// `FUN_1000_480f(dst, src, cx=8)` (asm 0593-05a6).
    fn block_copy_1000_0480f(&mut self, _dst: Far, _src: Far, _bytes: u16) {}
    /// The `lcall es:[bx+0x10d]` indirect popup callback (asm 05ff). Push
    /// order (bottom→top): far(rec+0x100), far(rec), 0x21, dword[rec+0x115],
    /// [rec+0x113], [rec+0x111] — 0x12 bytes; `fp` is the far pointer read
    /// from rec+0x10d.
    #[allow(clippy::too_many_arguments)]
    fn record_callback_10c0_05af(
        &mut self,
        _fp: Far,
        _rec_lo: Far,
        _rec: Far,
        _tag: u16,
        _far115: Far,
        _w113: u16,
        _w111: u16,
    ) {
    }
    /// `FUN_10a0_02a4()` — script-shown probe (asm 0663-0668/0699-069e).
    fn script_probe_10a0_02a4(&mut self) -> u8 {
        0
    }
    /// `SHOWWINDOW(h, cmd)` — 0x1028:0x2a (asm 0671-067b/06a7-06b1).
    fn user_show_window_1028_002a(&mut self, _h: u16, _cmd: u16) {}
    /// `FUN_1118_00d6(buf, file, 0u32, 7)` — ini read, 14 bytes
    /// (0x1118:0xd6; asm 08d0-08e1). Returns `dx:ax`.
    fn ini_get_1118_00d6(&mut self, _buf: Far, _file: Far, _zero: u32, _seven: u16) -> Far {
        NIL
    }
    /// `FUN_1050_129e(ss:&flag, ss:&handle, 1u32, 1u32, ss:name)` — prefs
    /// open (0x1050:0x129e; asm 08e9-08ff, 20 bytes). Returns
    /// `(ax, handle_word)`: ax is the result code, the second element folds
    /// the word the binary writes through `ss:bp-4` (model out-param fold).
    fn prefs_open_1050_129e(
        &mut self,
        _flag_out: Far,
        _handle_out: Far,
        _a: u32,
        _b: u32,
        _name: Far,
    ) -> (u16, u16) {
        (0, 0)
    }
    /// `FUN_1050_19ba(handle, ds:0x1d95, ds:0x1d72)` — fatal report
    /// (asm 090d-0916, 10 bytes).
    fn fatal_1050_19ba(&mut self, _h: u16, _title: Far, _msg: Far) {}
    /// `FUN_1050_13d9(h)` — prefs close (asm 09b3-09b7).
    fn prefs_close_1050_13d9(&mut self, _h: u16) {}
    /// `FUN_1050_179c(h, p1..p5, p6far, p7, p8)` — prefs write, 20 bytes
    /// (asm 09d4-09f1).
    #[allow(clippy::too_many_arguments)]
    fn prefs_write_1050_179c(
        &mut self,
        _h: u16,
        _p1: u16,
        _p2: u16,
        _p3: u16,
        _p4: u16,
        _p5: u16,
        _p6: Far,
        _p7: u16,
        _p8: u16,
    ) {
    }
    /// `FUN_1050_18ec(h, ds:0x1d9f, a, b, c, d, e_far, ss:&out)` — prefs
    /// section write, 22 bytes (asm 0b0e-0b2b). Returns ax.
    #[allow(clippy::too_many_arguments)]
    fn prefs_write_section_1050_18ec(
        &mut self,
        _h: u16,
        _name: Far,
        _a: u16,
        _b: u16,
        _c: u16,
        _d: u16,
        _e: Far,
        _out: Far,
    ) -> u16 {
        0
    }
    /// `FUN_1000_12cc(w1, w2, str_far)` — list alloc, first shape: pushes
    /// str.seg, str.off, [bp+0xe], [bp+0xc] (asm 0bd4-0be0). Returns
    /// `dx:ax`.
    fn alloc_1000_12cc(&mut self, _w1: u16, _w2: u16, _str: Far) -> Far {
        NIL
    }
    /// `FUN_1000_12cc(0u32, str_far)` — list alloc, second shape: pushes
    /// str.seg, str.off, dword 0 (asm 0c2f-0c38).
    fn alloc_1000_12cc_0(&mut self, _zero: u32, _str: Far) -> Far {
        NIL
    }
    /// `FUN_1000_15dc(node)` — list lock/next (asm 0c02-0c08); returns ax.
    fn lock_next_1000_15dc(&mut self, _node: Far) -> u16 {
        0
    }
    /// `FUN_1120_103c(src, dst, len u32)` — far copy (asm 0c17-0c23,
    /// 0d4a-0d58, 0e55-0e65, and 0cbc's 0cf4-0d10).
    fn far_copy_1120_103c(&mut self, _src: Far, _dst: Far, _len: u32) {}
    /// `FUN_1120_0419(far)` — the far-target probe, 4 bytes (asm 0f50-0f58:
    /// push [0x7562], [0x7560]).
    fn heap_probe_1120_0419_far(&mut self, _tgt: Far) {}
    /// `FUN_1120_0419(0u32)` — the zero form, 4 bytes (asm 0fac-0faf
    /// `666a00`).
    fn heap_probe_1120_0419_zero(&mut self) {}
    /// `FUN_10a0_102a()` — script release (asm 0fa7).
    fn script_release_10a0_102a(&mut self) {}
    /// `FUN_10a0_0f5a()` — script find (asm 0f60).
    fn script_find_10a0_0f5a(&mut self) {}
    /// `FUN_10b0_0bc6()` — file-present check (asm 0f65); returns `dx:ax`.
    fn file_check_10b0_0bc6(&mut self) -> Far {
        NIL
    }
    /// `FUN_10a8_0e38(msg)` — error dialog (asm 0f77-0f7b).
    fn error_10a8_0e38(&mut self, _msg: Far) {}
    /// `FUN_1110_0974()` — shell launch (asm 0f6e); returns ax.
    fn shell_run_1110_0974(&mut self) -> u16 {
        0
    }
    /// `FUN_1110_07ed()` — shell exit path (asm 0fd5).
    fn shell_07ed_1110_07ed(&mut self) {}
    /// `FUN_1000_4831(dst, w; ax=src_off dx=src_seg cx=bytes)` — the
    /// register-arg far copy (asm 1042-01104b, 1076-01107e, 10bb-0110c3,
    /// 10d8-0110e7, 12c4-012cc). Stack pushes (dst.seg, dst.off, w) plus
    /// ax/dx/cx registers carrying (src, bytes).
    fn reg_copy_1000_4831(&mut self, _dst: Far, _w: u16, _src: Far, _bytes: u16) {}
    /// `FUN_1098_0b82()` — cursor create, register-arg tail call (asm
    /// 1050/1083; consumes the `reg_copy_1000_4831` handoff); returns
    /// `dx:ax`.
    fn cursor_create_1098_0b82(&mut self) -> Far {
        NIL
    }
    /// `FUN_1098_0d9f(h, w, c)` — cursor load (asm 10c8-0110d0 pushes
    /// [0x6318],[0x6316] / 10ec-0110f4 pushes [0x6314],[0x6312]; the callee
    /// frame also consumes the coupled 4831 pushes).
    fn cursor_load_1098_0d9f(&mut self, _h: Far, _w: u16, _c: Far) {}
    /// `FUN_1098_17ad(h)` — cursor free (asm 109c/10a1).
    fn cursor_free_1098_17ad(&mut self, _h: Far) {}
    /// `FUN_1098_1798(h)` — cursor store (asm 105f-011067, 1100-011104,
    /// 1120-011114).
    fn cursor_store_1098_1798(&mut self, _h: Far) {}
    /// `FUN_1090_0000(rect, h)` — erase (asm 111c-011129: push [0x6318],
    /// [0x6316], ss:&local).
    fn erase_1090_0000(&mut self, _rect: Far, _h: Far) {}
    /// `FUN_1098_19ce(rect)` — move (asm 1131-011136).
    fn move_1098_19ce(&mut self, _rect: Far) {}
    /// `FUN_1090_003a(rect)` — draw (asm 113e-011143).
    fn draw_1090_003a(&mut self, _rect: Far) {}
    /// `FUN_1098_0be7(obj)` — window-object free (asm 1174/1195).
    fn win_free2_1098_0be7(&mut self, _obj: Far) {}
    /// `FUN_1098_04c9()` — scan count (asm 1256); returns ax.
    fn scan_count_1098_04c9(&mut self) -> u16 {
        0
    }
    /// `FUN_1098_0499()` — scan line (asm 1265); returns ax.
    fn scan_line_1098_0499(&mut self) -> u16 {
        0
    }
    /// `FUN_1098_047d()` — scan cursor (asm 126e); returns `dx:ax`.
    fn scan_cur_1098_047d(&mut self) -> Far {
        NIL
    }
    /// `FUN_1098_03ad(rgn, idx, 0u32)` — scan emit, 10 bytes (asm 128c-0129c).
    fn scan_emit_1098_03ad(&mut self, _rgn: Far, _idx: u16, _zero: u32) {}
    /// `FUN_1098_0e39(h, ss:&rect)` — scan rect (asm 12a4-012af).
    fn scan_rect_1098_0e39(&mut self, _h: Far, _rect: Far) {}
    /// `FUN_10a0_1d2d(b)` — prot latch set (asm 1314/135e/13ac/13f9/14a2/
    /// 14c3).
    fn res_prot_set_10a0_1d2d(&mut self, _b: u8) {}
    /// `FUN_10a0_1a82(fourcc, id)` — resource find (asm 1320-01327/14ad-014b3).
    fn res_find_10a0_1a82(&mut self, _fourcc: u32, _id: u16) -> Far {
        NIL
    }
    /// `FUN_10a0_1ab9(fourcc, id)` — resource load (asm 136a-01371).
    fn res_load_10a0_1ab9(&mut self, _fourcc: u32, _id: u16) -> Far {
        NIL
    }
    /// `FUN_10a0_1b9b(fourcc, id)` — resource load 2 (asm 1401-01408).
    fn res_load2_10a0_1b9b(&mut self, _fourcc: u32, _id: u16) -> Far {
        NIL
    }
    /// `FUN_10a0_1c7d(res)` — resource pin (asm 143e-01444).
    fn res_pin_10a0_1c7d(&mut self, _res: Far) {}
    /// `FUN_10a0_1caf(res)` — resource release (asm 1461-01467).
    fn res_release_10a0_1caf(&mut self, _res: Far) {}
    /// `FUN_10c8_01b8(len, ss:buf)` (asm 102f) — shared with section 1.
    fn strings_10c8_01b8(&mut self, _len: u16, _buf: Far) {}
    /// `SETWINDOWTEXT(h, ss:buf)` — 0x1028:0x25 (asm 1044) — shared.
    fn user_set_window_text_1028_0025(&mut self, _h: u16, _text: Far) {}
}

/// The seg-10c0 object model: DGROUP scalars + far memory.
pub struct Seg10c0<E: Seg10c0Env> {
    pub env: E,
    pub mem: FarMem,
    /// DGROUP 0x1d66 (unlock 0x1652) — prefs handle; the binary leaves it
    /// whatever the BSS/init state is; 097f seeds it.
    pub dg_pref_handle: u16,
    /// DGROUP byte 0x1eb4 (unlock 0x17a0) — prot latch.
    pub dg_res_prot: u8,
    /// DGROUP far 0x62d2/4 (unlock 0x59ba/bc).
    pub dg_drag_rgn: Far,
    /// DGROUP far 0x6312/4 (unlock 0x59fa/fc).
    pub dg_cursor_b: Far,
    /// DGROUP far 0x6316/8 (unlock 0x59fe/5a00).
    pub dg_cursor_a: Far,
    /// DGROUP far 0x6350 (unlock 0x5a38).
    pub dg_active_rec: Far,
    /// DGROUP far 0x7560/2 (unlock 0x6c48/a).
    pub dg_probe_tgt: Far,
}

impl<E: Seg10c0Env> Seg10c0<E> {
    pub fn new(env: E) -> Self {
        Self {
            env,
            mem: FarMem::default(),
            dg_pref_handle: 0,
            dg_res_prot: 0,
            dg_drag_rgn: NIL,
            dg_cursor_b: NIL,
            dg_cursor_a: NIL,
            dg_active_rec: NIL,
            dg_probe_tgt: NIL,
        }
    }

    fn scratch(&self, off: u16) -> Far {
        far(crate::hh16_1120::SCRATCH_SEL, off)
    }

    /// `FUN_10c0_04d7` (hh16:25917 / unlock:25729; asm 04d7-0511; ax=0) —
    /// destroy the scene window: `DESTROYWINDOW(rec[0x119])` when set
    /// (0x1028:0x35, 04fb), then `FUN_1120_0833(rec)` (0506).
    pub fn FUN_10c0_04d7(&mut self, rec: Far) {
        let h = self.mem.r16(rec + 0x119); // 04eb
        if h != 0 {
            self.env.user_destroy_window_1028_0035(h); // 04fb
        }
        self.env.heap_free2_1120_0833(rec); // 0506
    }

    /// `FUN_10c0_053c` (hh16:25939 / unlock:25751; asm 053c-055f; ax=0) —
    /// `GETWINDOWWORD(rec[0x119], 0xfff4)` (0x1028:0x85, 0557).
    pub fn FUN_10c0_053c(&mut self, rec: Far) -> u16 {
        let h = self.mem.r16(rec + 0x119); // 0550
        self.env.user_get_window_word_1028_0085(h, 0xfff4) // 0557
    }

    /// `FUN_10c0_0560` (hh16:25954 / unlock:25766; asm 0560-0581; ax=0) —
    /// the scene origin dword at rec+0x108 (0574/0579).
    pub fn FUN_10c0_0560(&mut self, rec: Far) -> Far {
        self.mem.r32(rec + 0x108)
    }

    /// `FUN_10c0_0582` (hh16:25968 / unlock:25780; asm 0582-05ae; ax=0) —
    /// install the 8-byte scene rect: `FUN_1000_480f(far(rec.seg,
    /// rec.off+0x100), p2, 8)` (05a6).
    pub fn FUN_10c0_0582(&mut self, rec: Far, p2: Far) {
        let dst = far(sel_of(rec), off_of(rec) + 0x100); // 0599-05a2
        self.env.block_copy_1000_0480f(dst, p2, 8); // 05a6
    }

    /// `FUN_10c0_05af` (hh16:25984 / unlock:25796; asm 05af-060a; ax=0) —
    /// the popup draw gate: when `rec[0x10c] != 0 && rec[0] != 0` (05c9/
    /// 05d2), the indirect `lcall es:[bx+0x10d]` with the 0x12-byte push
    /// list cited on the seam (05d4-05ff).
    pub fn FUN_10c0_05af(&mut self, rec: Far) {
        if self.mem.r8(rec + 0x10c) == 0 || self.mem.r8(rec) == 0 {
            return; // 05c9/05d2
        }
        let fp = self.mem.r32(rec + 0x10d); // 05ff operand
        let rec_lo = far(sel_of(rec), off_of(rec) + 0x100); // 05d4-05dd
        let far115 = self.mem.r32(rec + 0x115); // 05e6-05f1
        let w113 = self.mem.r16(rec + 0x113); // 05f2
        let w111 = self.mem.r16(rec + 0x111); // 05f7
        self.env
            .record_callback_10c0_05af(fp, rec_lo, rec, 0x21, far115, w113, w111); // 05ff
    }

    /// `FUN_10c0_0657` (hh16:26008 / unlock:25820; asm 0657-068c; ax=0) —
    /// show: when `FUN_10a0_02a4()` is non-zero (066d), `SHOWWINDOW(
    /// rec[0x119], 4)` (067b); always `rec[0x10c] = 1` (0683).
    pub fn FUN_10c0_0657(&mut self, rec: Far) {
        if self.env.script_probe_10a0_02a4() != 0 {
            let h = self.mem.r16(rec + 0x119); // 0674
            self.env.user_show_window_1028_002a(h, 4); // 067b
        }
        self.mem.w8(rec + 0x10c, 1); // 0683
    }

    /// `FUN_10c0_068d` (hh16:26028 / unlock:25840; asm 068d-06c2; ax=0) —
    /// hide: probe-gated `SHOWWINDOW(rec[0x119], 0)` (06b1), `rec[0x10c] =
    /// 0` (06b9).
    pub fn FUN_10c0_068d(&mut self, rec: Far) {
        if self.env.script_probe_10a0_02a4() != 0 {
            let h = self.mem.r16(rec + 0x119); // 06aa
            self.env.user_show_window_1028_002a(h, 0); // 06b1
        }
        self.mem.w8(rec + 0x10c, 0); // 06b9
    }

    /// `FUN_10c0_06eb` (hh16:26048 / unlock:25860; asm 06eb-0723; ax=0) —
    /// toggle: dispatches on `rec[0x10c]` to `FUN_10c0_0657`/`FUN_10c0_068d`
    /// (070e/071a).
    pub fn FUN_10c0_06eb(&mut self, rec: Far) {
        if self.mem.r8(rec + 0x10c) == 0 {
            self.FUN_10c0_068d(rec); // 071a
        } else {
            self.FUN_10c0_0657(rec); // 070e
        }
    }

    /// `FUN_10c0_08a0` (hh16:26072 / unlock:25884; asm 08a0-0928; ax=0x12a)
    /// — open the prefs file: `FUN_10c0_0ede(ds:0x1d68, ss:name)` (08c8),
    /// si=0 (08b8), byte flag=0 (08ba), `FUN_1118_00d6(ss:buf, ss:name, 0,
    /// 7)` (08e1), `FUN_1050_129e(ss:&flag, ss:&handle, 1, 1, ss:buf)`
    /// (08ff); on non-zero result the fatal pair `FUN_1050_19ba(handle,
    /// ds:0x1d95, ds:0x1d72)` (0916). Returns the handle word (091e).
    pub fn FUN_10c0_08a0(&mut self) -> u16 {
        let name = self.scratch(0x20); // ss:bp-0x12c (08bf)
        let buf = self.scratch(0x40); // ss:bp-0x10c (08d1)
        self.FUN_10c0_0ede(far(0, DG10C0_S_PREFS_INI), name); // 08c8
        self.env.ini_get_1118_00d6(buf, name, 0, 7); // 08e1
        let flag_out = self.scratch(0x60); // ss:bp-5 (08ea)
        let handle_out = self.scratch(0x62); // ss:bp-4 (08ef)
        self.mem.w16(handle_out, 0xffff); // 08b3
        self.mem.w8(flag_out, 0); // 08ba
        let (rc, h) = self
            .env
            .prefs_open_1050_129e(flag_out, handle_out, 1, 1, buf); // 08ff
        self.mem.w16(handle_out, h); // the ss:bp-4 store the callee performs
        if rc != 0 {
            let h = self.mem.r16(handle_out); // si = ax (0907)
            self.env
                .fatal_1050_19ba(h, far(0, DG10C0_S_GETPREFID), far(0, DG10C0_S_UNABLE)); // 0916
        }
        self.mem.r16(handle_out) // 091e
    }

    /// `FUN_10c0_097f` (hh16:26157 / unlock:25969; asm 097f-099a; ax=0) —
    /// cache the prefs handle: `dg_pref_handle = FUN_10c0_08a0()`
    /// (0991/0994 `mov [0x1d66], ax`).
    pub fn FUN_10c0_097f(&mut self) {
        let h = self.FUN_10c0_08a0(); // 0991
        self.dg_pref_handle = h; // 0994
    }

    /// `FUN_10c0_099b` (hh16:26175 / unlock:25987; asm 099b-09c2; ax=0) —
    /// close: when the cached handle != −1 (09ac), `FUN_1050_13d9(handle)`
    /// (09b7).
    pub fn FUN_10c0_099b(&mut self) {
        if self.dg_pref_handle != 0xffff {
            self.env.prefs_close_1050_13d9(self.dg_pref_handle); // 09b7
        }
    }

    /// `FUN_10c0_09c3` (hh16:26193 / unlock:26005; asm 09c3-09fc; ax=0) —
    /// forward a prefs write: `FUN_1050_179c(dg_pref_handle, p1..p5, p6,
    /// p7, p8)` (09f1, 20 bytes).
    #[allow(clippy::too_many_arguments)]
    pub fn FUN_10c0_09c3(
        &mut self,
        p1: u16,
        p2: u16,
        p3: u16,
        p4: u16,
        p5: u16,
        p6: Far,
        p7: u16,
        p8: u16,
    ) {
        self.env
            .prefs_write_1050_179c(self.dg_pref_handle, p1, p2, p3, p4, p5, p6, p7, p8); // 09f1
    }

    /// `FUN_10c0_0afc` (hh16:26212 / unlock:26024; asm 0afc-0b39; ax=4) —
    /// write the configuration section: `FUN_1050_18ec(dg_pref_handle,
    /// ds:0x1d9f, p1..p4, p5, ss:&local6)` (0b2b, 22 bytes); returns ax.
    pub fn FUN_10c0_0afc(&mut self, p1: u16, p2: u16, p3: u16, p4: u16, p5: Far) -> u16 {
        let out = self.scratch(0x64); // ss:bp-6 (0b0f)
        self.env.prefs_write_section_1050_18ec(
            self.dg_pref_handle,
            far(0, DG10C0_S_CONFIGURATION),
            p1,
            p2,
            p3,
            p4,
            p5,
            out,
        ) // 0b2b
    }

    /// `FUN_10c0_0b96` (hh16:26230 / unlock:26042; asm 0b96-0c58; ax=8) —
    /// the pref-list lookup, args `(p1: Far, p2: u16, p3: Far, p4: Far)`
    /// (frame `[bp+6..0x12]`):
    /// `FUN_10c0_0afc(p1.off, p1.seg, p3.off, p3.seg, p4)` (0bbe);
    /// non-zero → return it (0bc8); else walk the `FUN_1000_12cc` list
    /// seeded from DGROUP 0x1dc9 (0be0, then 0c38 with the zero form):
    /// when `p2 == 1` and the node differs from p3, `FUN_1120_103c(node,
    /// p3, FUN_1000_15dc(node)+1)` (0c23) and return 0; exhausted →
    /// 0xffd9 (0bee/0c4e).
    pub fn FUN_10c0_0b96(&mut self, p1: Far, p2: u16, p3: Far, p4: Far) -> u16 {
        let rc = self.FUN_10c0_0afc(off_of(p1), sel_of(p1), off_of(p3), sel_of(p3), p4); // 0bbe
        if rc != 0 {
            return rc; // 0bc8
        }
        let list_str = far(0, 0x1dc9); // unlock 0x16b5 (asm 0bcf)
        let mut node = self.env.alloc_1000_12cc(off_of(p3), sel_of(p3), list_str); // 0be0
        let mut si = p2; // 0baa
        let mut di: u16 = 0xffd9; // 0bee
        while node != NIL {
            // 0c47
            if si == 1 {
                // 0bf3
                if node != p3 {
                    // 0bfc
                    let len = self.env.lock_next_1000_15dc(node).wrapping_add(1); // 0c08/0c10
                    self.env.far_copy_1120_103c(node, p3, len as u32); // 0c23
                }
                di = 0; // 0c2b
                break;
            }
            node = self.env.alloc_1000_12cc_0(0, list_str); // 0c38
            si -= 1; // 0c46
        }
        di // 0c4e
    }

    /// `FUN_10c0_0cbc` (hh16:26335 / unlock:26147; asm 0cbc-0d2d; ax=2) —
    /// counted concat: `dst[0] = min(0xff, dst[0]+src[0])` (0cce-0cea),
    /// `FUN_1120_103c(src+1, dst+dst[0]+1, new)` (0d10), the BYTE count
    /// store (0d1b-0d1e). Returns `dx:ax = dst`.
    pub fn FUN_10c0_0cbc(&mut self, dst: Far, src: Far) -> Far {
        let n = self.mem.r8(dst) as u16 + self.mem.r8(src) as u16; // 0cce-0cde
        let n = n.min(0xff); // 0ce3-0cea
        let d = off_of(dst) + self.mem.r8(dst) as u16 + 1; // 0cfe-0d07
        self.env.far_copy_1120_103c(
            far(sel_of(src), off_of(src) + 1),
            far(sel_of(dst), d),
            n as u32,
        ); // 0d10
        self.mem.w8(dst, n as u8); // 0d1b (BYTE store — asm wins)
        dst // 0d21-0d26
    }

    /// `FUN_10c0_0d2e` (hh16:26357 / unlock:26169; asm 0d2e-0d69; ax=0) —
    /// counted-string body copy: `FUN_1120_103c(src, dst+1, src[0]+1)`
    /// (0d58). Returns `dx:ax = dst`.
    pub fn FUN_10c0_0d2e(&mut self, dst: Far, src: Far) -> Far {
        let n = self.mem.r8(src) as u16 + 1; // 0d3f-0d48
        self.env
            .far_copy_1120_103c(src, far(sel_of(dst), off_of(dst) + 1), n as u32); // 0d58
        dst // 0d60-0d63
    }

    /// `FUN_10c0_0e35` (hh16:26372 / unlock:26184; asm 0e35-0e80; ax=0) —
    /// counted → NUL string: `FUN_1120_103c(src+1, dst, src[0])` (0e65),
    /// NUL at `dst[src[0]]` (0e70-0e72). Returns `dx:ax = dst`.
    pub fn FUN_10c0_0e35(&mut self, src: Far, dst: Far) -> Far {
        let n = self.mem.r8(src) as u16; // 0e4a
        self.env
            .far_copy_1120_103c(far(sel_of(src), off_of(src) + 1), dst, n as u32); // 0e65
        self.mem.w8(far(sel_of(dst), off_of(dst) + n), 0); // 0e70
        dst // 0e76-0e79
    }

    /// `FUN_10c0_0ede` (hh16:26390 / unlock:26202; asm 0ede-0f31; ax=6) —
    /// C → counted string: copy up to 0xff bytes until NUL (0efc-0f1d),
    /// store the count (0f22). Returns `dx:ax = dst`.
    pub fn FUN_10c0_0ede(&mut self, src: Far, dst: Far) -> Far {
        let mut cx: u16 = 0; // 0ef8
        let mut sp = src;
        let mut dp = far(sel_of(dst), off_of(dst) + 1);
        while cx < 0xff {
            // 0f09
            let c = self.mem.r8(sp); // 0f15
            sp = far(sel_of(sp), off_of(sp) + 1); // 0f12
            if c == 0 {
                break; // 0f1b
            }
            self.mem.w8(dp, c); // 0f05
            dp = far(sel_of(dp), off_of(dp) + 1);
            cx += 1; // 0f08
        }
        self.mem.w8(dst, cx as u8); // 0f22
        dst // 0f25-0f28
    }

    /// `FUN_10c0_0f32` (hh16:26415 / unlock:26227; asm 0f32-0f95; ax=0) —
    /// the engine probe: store far 0x10c0:0xfde at DGROUP 0x7560/2
    /// (0f44/0f4a), `FUN_1120_0419(far)` (0f58), `FUN_10a0_0f5a()` (0f60);
    /// `FUN_10b0_0bc6()` (0f65) — zero → `FUN_10a8_0e38(ds:0x1dcc)` + 0
    /// (0f7b), else `FUN_1110_0974()` (0f6e); tail `FUN_10c0_0f96(1)`
    /// (0f87).
    pub fn FUN_10c0_0f32(&mut self) -> u16 {
        self.dg_probe_tgt = PROBE_TARGET; // 0f44/0f4a
        self.env.heap_probe_1120_0419_far(PROBE_TARGET); // 0f58
        self.env.script_find_10a0_0f5a(); // 0f60
        let ok = self.env.file_check_10b0_0bc6(); // 0f65 (or ax,dx)
        let si = if ok != NIL {
            self.env.shell_run_1110_0974() // 0f6e
        } else {
            self.env.error_10a8_0e38(far(0, DG10C0_S_SORRY)); // 0f7b
            0 // 0f83
        };
        self.FUN_10c0_0f96(1); // 0f87
        si
    }

    /// `FUN_10c0_0f96` (hh16:26446 / unlock:26258; asm 0f96-0fba; ax=0) —
    /// `FUN_10a0_102a()` (0fa7) then `FUN_1120_0419(0u32)` (0faf).
    pub fn FUN_10c0_0f96(&mut self, _a: u16) {
        self.env.script_release_10a0_102a(); // 0fa7
        self.env.heap_probe_1120_0419_zero(); // 0faf
    }

    /// `FUN_10c0_0fbb` (hh16:26484 / unlock:26296; asm 0fbb-0fdd; ax=0) —
    /// `FUN_10c0_0f96(0)` (0fcf) + `FUN_1110_07ed()` (0fd5).
    pub fn FUN_10c0_0fbb(&mut self) {
        self.FUN_10c0_0f96(0); // 0fcf
        self.env.shell_07ed_1110_07ed(); // 0fd5
    }

    /// `FUN_10c0_101e` (hh16:26500 / unlock:26312; asm 101e-1152; ax=6) —
    /// the drag-cursor cache: slot B (DGROUP 0x6312) empty (1034) → create
    /// A/B via the coupled `reg_copy_1000_4831` + `cursor_create_1098_0b82`
    /// pairs (104b/1050, 107e/1083), storing to slot A (1058/105c) then
    /// slot B (108b/108f); else free both (`FUN_1098_17ad`, 109c/10a1) and
    /// reload through `cursor_load_1098_0d9f` (10d0 with A, 10f4 with B).
    /// Common tail: `cursor_store_1098_1798` (create arm: A at 1067; reload
    /// arm: A at 1104), B at 1114, `FUN_1090_0000(local, A)` (1129),
    /// `FUN_1098_19ce(a1)` (1136), `FUN_1090_003a(local)` (1143). Args
    /// `(a1: Far, a2: Far, w: u16, a4: Far)` — the reg_copy dst pair is
    /// a4, w rides si, src is a1.
    pub fn FUN_10c0_101e(&mut self, a1: Far, _a2: Far, w: u16, a4: Far) {
        let local = self.scratch(0x70); // ss:bp-8 (1125)
        if self.dg_cursor_b == NIL {
            // 1034
            self.env.reg_copy_1000_4831(a4, w, a1, 8); // 104b
            let a = self.env.cursor_create_1098_0b82(); // 1050
            self.dg_cursor_a = a; // 1058/105c
            self.env.cursor_store_1098_1798(a); // 1067
            self.env.reg_copy_1000_4831(a4, w, a1, 8); // 107e
            let b = self.env.cursor_create_1098_0b82(); // 1083
            self.dg_cursor_b = b; // 108b/108f
        } else {
            // 1094
            self.env.cursor_free_1098_17ad(self.dg_cursor_b); // 109c
            self.env.cursor_free_1098_17ad(self.dg_cursor_a); // 10a1
            self.env.reg_copy_1000_4831(a4, w, a1, 8); // 10c3
            self.env
                .cursor_load_1098_0d9f(self.dg_cursor_a, w, a1); // 10d0
            self.env.reg_copy_1000_4831(a4, w, a1, 8); // 10e7
            self.env
                .cursor_load_1098_0d9f(self.dg_cursor_b, w, a1); // 10f4
            self.env.cursor_store_1098_1798(self.dg_cursor_a); // 1104
        }
        self.env.cursor_store_1098_1798(self.dg_cursor_b); // 1114
        self.env.erase_1090_0000(local, self.dg_cursor_a); // 1129
        self.env.move_1098_19ce(a1); // 1136
        self.env.draw_1090_003a(local); // 1143
    }

    /// `FUN_10c0_1153` (hh16:26543 / unlock:26355; asm 1153-11a9; ax=0) —
    /// free the cursor cache: slot A then B via `FUN_1098_0be7`
    /// (1174/1195), zeroing each (117c/119d).
    pub fn FUN_10c0_1153(&mut self) {
        if self.dg_cursor_a != NIL {
            self.env.win_free2_1098_0be7(self.dg_cursor_a); // 1174
            self.dg_cursor_a = NIL; // 117c
        }
        if self.dg_cursor_b != NIL {
            self.env.win_free2_1098_0be7(self.dg_cursor_b); // 1195
            self.dg_cursor_b = NIL; // 119d
        }
    }

    /// `FUN_10c0_11aa` (hh16:26566 / unlock:26378; asm 11aa-11de; ax=0) —
    /// deref compare: both non-null → `*a == *b` (11bb-011d1); else pointer
    /// equality (11c9-011d8).
    pub fn FUN_10c0_11aa(&mut self, a: Far, b: Far) -> bool {
        if a != NIL && b != NIL {
            return self.mem.r32(a) == self.mem.r32(b);
        }
        a == b
    }

    /// `FUN_10c0_11ff` (hh16:26583 / unlock:26395; asm 11ff-1223; ax=0) —
    /// `FUN_10c0_123d(DGROUP far 0x62d2)` (1218).
    pub fn FUN_10c0_11ff(&mut self) {
        let drag = self.dg_drag_rgn; // 1210/1214
        self.FUN_10c0_123d(drag);
    }

    /// `FUN_10c0_1224` (hh16:26599 / unlock:26411; asm 1224-123c; ax=0) —
    /// `FUN_10c0_1153()` (1236).
    pub fn FUN_10c0_1224(&mut self) {
        self.FUN_10c0_1153(); // 1236
    }

    /// `FUN_10c0_123d` (hh16:26614 / unlock:26426; asm 123d-12e1; ax=8) —
    /// the drag scan: `si = FUN_1098_04c9()` (1256); when `si <= 8` and
    /// `FUN_1098_0499() == si` (1263-0126c), the equal-cursor shortcut:
    /// `cur = FUN_1098_047d()` (126e), `FUN_10c0_11aa(cur, record[+6])`
    /// (1282) → return 0 when equal. Then (from 128c, also the fall-through
    /// when the line check fails): `FUN_1098_03ad(record[+6], si, 0)`
    /// (129c), `FUN_1098_0e39(drag, ss:&local)` (12af), the coupled
    /// `reg_copy_1000_4831(record[+6], si, ss:local, 8)` (12cc),
    /// `FUN_10c0_101e(drag, record[+6], si, ss:local)` (12d2) → return 1.
    /// `record` = DGROUP far 0x6350 deref (asm 1275/128c/12b7).
    pub fn FUN_10c0_123d(&mut self, drag: Far) -> u16 {
        let si = self.env.scan_count_1098_04c9(); // 1256
        let rec = self.dg_active_rec; // 1275
        let rec_rgn = self.mem.r32(rec + 6); // record words +6/+8
        if si <= 8 && self.env.scan_line_1098_0499() == si {
            // 1263-0126c
            let cur = self.env.scan_cur_1098_047d(); // 126e
            if self.FUN_10c0_11aa(cur, rec_rgn) {
                return 0; // 128a
            }
        }
        self.env.scan_emit_1098_03ad(rec_rgn, si, 0); // 129c
        let local = self.scratch(0x70); // ss:bp-0xa (12a5)
        self.env.scan_rect_1098_0e39(drag, local); // 12af
        self.env.reg_copy_1000_4831(rec_rgn, si, local, 8); // 12cc
        self.FUN_10c0_101e(drag, rec_rgn, si, local); // 12d2
        1 // 12d8
    }

    /// `FUN_10c0_1302` (hh16:26726 / unlock:26538; asm 1302-134b; ax=4) —
    /// resource find under the prot latch: `FUN_10a0_1d2d(dg_res_prot)`
    /// (1318), `FUN_10a0_1a82(fourcc, id)` (1327), `FUN_10a0_1d2d(1)`
    /// (1337); returns the find result.
    pub fn FUN_10c0_1302(&mut self, fourcc: u32, id: u16) -> Far {
        self.env.res_prot_set_10a0_1d2d(self.dg_res_prot); // 1318
        let r = self.env.res_find_10a0_1a82(fourcc, id); // 1327
        self.env.res_prot_set_10a0_1d2d(1); // 1337
        r
    }

    /// `FUN_10c0_134c` (hh16:26747 / unlock:26559; asm 134c-1395; ax=4) —
    /// the load twin: latch swap around `FUN_10a0_1ab9(fourcc, id)`
    /// (1362/1371/1381).
    pub fn FUN_10c0_134c(&mut self, fourcc: u32, id: u16) -> Far {
        self.env.res_prot_set_10a0_1d2d(self.dg_res_prot); // 1362
        let r = self.env.res_load_10a0_1ab9(fourcc, id); // 1371
        self.env.res_prot_set_10a0_1d2d(1); // 1381
        r
    }

    /// `FUN_10c0_13e3` (hh16:26768 / unlock:26580; asm 13e3-142c; ax=4) —
    /// the load-2 twin: latch swap around `FUN_10a0_1b9b(fourcc, id)`
    /// (13f9/1408/1418).
    pub fn FUN_10c0_13e3(&mut self, fourcc: u32, id: u16) -> Far {
        self.env.res_prot_set_10a0_1d2d(self.dg_res_prot); // 13f9
        let r = self.env.res_load2_10a0_1b9b(fourcc, id); // 1408
        self.env.res_prot_set_10a0_1d2d(1); // 1418
        r
    }

    /// `FUN_10c0_142d` (hh16:26789 / unlock:26601; asm 142d-144f; ax=0) —
    /// `FUN_10a0_1c7d(res)` pin (1444).
    pub fn FUN_10c0_142d(&mut self, res: Far) {
        self.env.res_pin_10a0_1c7d(res); // 1444
    }

    /// `FUN_10c0_1450` (hh16:26804 / unlock:26616; asm 1450-1472; ax=0) —
    /// `FUN_10a0_1caf(res)` release (1467).
    pub fn FUN_10c0_1450(&mut self, res: Far) {
        self.env.res_release_10a0_1caf(res); // 1467
    }

    /// `FUN_10c0_1473` (hh16:26819 / unlock:26631; asm 1473-148d; ax=0) —
    /// set the prot latch byte DGROUP 0x1eb4 (1487).
    pub fn FUN_10c0_1473(&mut self, on: u8) {
        self.dg_res_prot = on; // 1487
    }

    /// `FUN_10c0_148e` (hh16:26835 / unlock:26647; asm 148e-14f3; ax=4) —
    /// the profile probe: `FUN_10a0_1d2d(0)` (14a2), `FUN_10a0_1a82(
    /// 0x67616c46 "Flag", mode)` (14b3), `FUN_10a0_1d2d(1)` (14c3); non-null
    /// → `FUN_10c0_1450(res)` (14d9); returns non-null.
    pub fn FUN_10c0_148e(&mut self, mode: u16) -> bool {
        self.env.res_prot_set_10a0_1d2d(0); // 14a2
        let r = self.env.res_find_10a0_1a82(0x67616c46, mode); // 14b3
        self.env.res_prot_set_10a0_1d2d(1); // 14c3
        if r != NIL {
            self.FUN_10c0_1450(r); // 14d9
        }
        r != NIL // 14df-014eb
    }
}

// ---------------------------------------------------------------------
// Tests — hand-computed fixtures over the FarMem model + recording envs.
// Seam-managed transfers (FUN_1000_480f/FUN_1120_103c/GETWINDOWRECT-armed
// buffers) stay unwritten in the model unless the port itself writes them
// or the test pre-seeds the deterministic scratch address; unwritten
// bytes read 0 (hh16_1120 law).
// ---------------------------------------------------------------------
#[cfg(test)]
mod tests {
    use super::*;

    const SCR: Far = far(crate::hh16_1120::SCRATCH_SEL, 0);

    #[derive(Default)]
    struct R1128 {
        log: Vec<String>,
        sm: BTreeMap<u16, u16>,
        res_ret: Far,
    }
    impl Seg1128Env for R1128 {
        fn heap_alloc_1120_0d03(&mut self, size: u32) -> Far {
            self.log.push(format!("alloc1120 {size}"));
            far(0x2e01, 0x10)
        }
        fn heap_free_1120_0ddd(&mut self, r: Far) {
            self.log.push(format!("free1120 {r:#x}"));
        }
        fn heap_reload_1120_0e6c(&mut self, size: u32, r: Far) {
            self.log.push(format!("reload1120 {size} {r:#x}"));
        }
        fn heap_free2_1120_0833(&mut self, r: Far) {
            self.log.push(format!("free2_1120 {r:#x}"));
        }
        fn rects_init_1118_0c32(&mut self, a: u16, b: u16, c: u16, d: u16, counts: Far) {
            self.log.push(format!("rects_init {a} {b} {c} {d} {counts:#x}"));
        }
        fn rects_move_1118_0cfe(&mut self, counts: Far, x: u16, y: u16) {
            self.log.push(format!("rects_move {counts:#x} {x} {y}"));
        }
        fn rects_union_1118_0de0(&mut self, dst: Far, a: Far, b: Far) {
            self.log.push(format!("rects_union {dst:#x} {a:#x} {b:#x}"));
        }
        fn draw_10d0_0655(&mut self, buf: u32, l: Far, p34: Far, r2: Far, r1: Far) {
            self.log
                .push(format!("draw655 {buf:#x} {l:#x} {p34:#x} {r2:#x} {r1:#x}"));
        }
        fn draw_10d0_070f(&mut self, p34: Far, r1: Far) {
            self.log.push(format!("draw70f {p34:#x} {r1:#x}"));
        }
        fn move_10d0_0772(&mut self, r: Far, x: u16, y: u16) {
            self.log.push(format!("move772 {r:#x} {x} {y}"));
        }
        fn block_copy_1000_0480f(&mut self, d: Far, s: Far, n: u16) {
            self.log.push(format!("copy480f {d:#x} {s:#x} {n}"));
        }
        fn gdi_delete_object_1010_0045(&mut self, h: u16) {
            self.log.push(format!("delobj {h}"));
        }
        fn gdi_create_rect_rgn_1010_0040(&mut self) -> u16 {
            self.log.push("creatergn".into());
            7
        }
        fn gdi_combine_rgn_1010_002f(&mut self, d: u16, a: u16, b: u16, op: u16) {
            self.log.push(format!("combine {d} {a} {b} {op}"));
        }
        fn gdi_get_rgn_box_1010_0086(&mut self, w: u16, rect: Far) -> u16 {
            self.log.push(format!("rgnbox {w} {rect:#x}"));
            3
        }
        fn gdi_offset_rgn_1010_0065(&mut self, h: u16, x: u16, y: u16) {
            self.log.push(format!("offsetrgn {h} {x} {y}"));
        }
        fn user_load_icon_1028_00ae(&mut self, i: u16, n: Far) -> u16 {
            self.log.push(format!("loadicon {i} {n:#x}"));
            0x11
        }
        fn user_load_cursor_1028_00ad(&mut self, i: u16, n: u32) -> u16 {
            self.log.push(format!("loadcursor {i} {n:#x}"));
            0x22
        }
        fn gdi_get_stock_object_1010_0057(&mut self, o: u16) -> u16 {
            self.log.push(format!("stockobj {o}"));
            0x33
        }
        fn user_register_class_1028_0039(&mut self, wc: Far) -> u16 {
            self.log.push(format!("regclass {wc:#x}"));
            1
        }
        fn user_create_window_1028_0029(&mut self, args: [u16; 15]) -> u16 {
            self.log.push(format!("createwin {args:?}"));
            0x1234
        }
        fn user_destroy_window_1028_0035(&mut self, h: u16) {
            self.log.push(format!("destroywin {h}"));
        }
        fn user_set_window_long_1028_0088(&mut self, w: u16, i: u16, h: Far) {
            self.log.push(format!("setwlong {w} {i} {h:#x}"));
        }
        fn user_set_window_text_1028_0025(&mut self, h: u16, t: Far) {
            self.log.push(format!("setwtext {h} {t:#x}"));
        }
        fn user_show_window_1028_002a(&mut self, h: u16, c: u16) {
            self.log.push(format!("showwin {h} {c}"));
        }
        fn user_set_window_pos_1028_00e8(&mut self, a: [u16; 7]) {
            self.log.push(format!("setwpos {a:?}"));
        }
        fn user_get_window_rect_1028_0020(&mut self, h: u16, _r: Far) {
            self.log.push(format!("getwrect {h}"));
        }
        fn user_get_menu_1028_009d(&mut self, h: u16) -> u16 {
            self.log.push(format!("getmenu {h}"));
            0
        }
        fn user_set_menu_1028_009e(&mut self, h: u16, m: u16) {
            self.log.push(format!("setmenu {h} {m}"));
        }
        fn user_load_menu_1028_0096(&mut self, i: u16, n: Far) -> u16 {
            self.log.push(format!("loadmenu {i} {n:#x}"));
            5
        }
        fn user_destroy_menu_1028_0098(&mut self, m: u16) {
            self.log.push(format!("destroymenu {m}"));
        }
        fn user_draw_menu_bar_1028_00a0(&mut self, h: u16) {
            self.log.push(format!("drawmenubar {h}"));
        }
        fn get_system_metrics_1028_00b3(&mut self, i: u16) -> u16 {
            self.log.push(format!("sm {i}"));
            *self.sm.get(&i).unwrap_or(&0)
        }
        fn win_free_1098_0c5b(&mut self, o: Far) {
            self.log.push(format!("freec5b {o:#x}"));
        }
        fn win_free2_1098_0be7(&mut self, o: Far) {
            self.log.push(format!("freebe7 {o:#x}"));
        }
        fn win_invalidate_1098_1192(&mut self, a: Far, b: Far) {
            self.log.push(format!("inv1192 {a:#x} {b:#x}"));
        }
        fn counted_to_nul_10c0_0e35(&mut self, s: Far, d: Far) -> Far {
            self.log.push(format!("e35 {s:#x} {d:#x}"));
            d
        }
        fn strings_10c8_01b8(&mut self, l: u16, b: Far) {
            self.log.push(format!("c8_1b8 {l} {b:#x}"));
        }
        fn dialog_alloc_10a8_054e(&mut self, s: u32) -> Far {
            self.log.push(format!("dialog54e {s}"));
            far(0x2e01, 0x80)
        }
        fn dialog_release_10a8_0c53(&mut self, m: u16) {
            self.log.push(format!("dialogc53 {m}"));
        }
        fn res_find_10a0_1a82(&mut self, f: u32, i: u16) -> Far {
            self.log.push(format!("res1a82 {f:#x} {i}"));
            self.res_ret
        }
    }

    #[derive(Default)]
    struct R10c0 {
        log: Vec<String>,
        chain: Vec<Far>,
        chain_at: usize,
        next_len: u16,
        scan: Option<(u16, u16, Far)>, // (count, line, cur)
        handle: u16,
        file_ok: Far,
        res_ret: Far,
    }
    impl Seg10c0Env for R10c0 {
        fn user_destroy_window_1028_0035(&mut self, h: u16) {
            self.log.push(format!("destroywin {h}"));
        }
        fn heap_free2_1120_0833(&mut self, r: Far) {
            self.log.push(format!("free2_1120 {r:#x}"));
        }
        fn user_get_window_word_1028_0085(&mut self, h: u16, i: u16) -> u16 {
            self.log.push(format!("getwword {h} {i:#x}"));
            0xbeef
        }
        fn block_copy_1000_0480f(&mut self, d: Far, s: Far, n: u16) {
            self.log.push(format!("copy480f {d:#x} {s:#x} {n}"));
        }
        fn record_callback_10c0_05af(
            &mut self,
            fp: Far,
            rl: Far,
            r: Far,
            t: u16,
            f: Far,
            w: u16,
            v: u16,
        ) {
            self.log
                .push(format!("cb {fp:#x} {rl:#x} {r:#x} {t:#x} {f:#x} {w} {v}"));
        }
        fn script_probe_10a0_02a4(&mut self) -> u8 {
            self.log.push("probe2a4".into());
            1
        }
        fn user_show_window_1028_002a(&mut self, h: u16, c: u16) {
            self.log.push(format!("showwin {h} {c}"));
        }
        fn ini_get_1118_00d6(&mut self, b: Far, f: Far, z: u32, s: u16) -> Far {
            self.log.push(format!("iniget {b:#x} {f:#x} {z} {s}"));
            NIL
        }
        fn prefs_open_1050_129e(
            &mut self,
            fl: Far,
            ho: Far,
            a: u32,
            b: u32,
            n: Far,
        ) -> (u16, u16) {
            self.log
                .push(format!("prefsopen {fl:#x} {ho:#x} {a} {b} {n:#x}"));
            (0, self.handle)
        }
        fn fatal_1050_19ba(&mut self, h: u16, t: Far, m: Far) {
            self.log.push(format!("fatal {h} {t:#x} {m:#x}"));
        }
        fn prefs_close_1050_13d9(&mut self, h: u16) {
            self.log.push(format!("prefsclose {h}"));
        }
        fn prefs_write_1050_179c(
            &mut self,
            h: u16,
            p1: u16,
            p2: u16,
            p3: u16,
            p4: u16,
            p5: u16,
            p6: Far,
            p7: u16,
            p8: u16,
        ) {
            self.log
                .push(format!("prefswrite {h} {p1} {p2} {p3} {p4} {p5} {p6:#x} {p7} {p8}"));
        }
        fn prefs_write_section_1050_18ec(
            &mut self,
            h: u16,
            n: Far,
            a: u16,
            b: u16,
            c: u16,
            d: u16,
            e: Far,
            o: Far,
        ) -> u16 {
            self.log
                .push(format!("prefsec {h} {n:#x} {a} {b} {c} {d} {e:#x} {o:#x}"));
            0
        }
        fn alloc_1000_12cc(&mut self, w1: u16, w2: u16, s: Far) -> Far {
            self.log.push(format!("alloc12cc {w1} {w2} {s:#x}"));
            let v = self.chain.get(self.chain_at).copied().unwrap_or(NIL);
            self.chain_at += 1;
            v
        }
        fn alloc_1000_12cc_0(&mut self, z: u32, s: Far) -> Far {
            self.log.push(format!("alloc12cc0 {z} {s:#x}"));
            let v = self.chain.get(self.chain_at).copied().unwrap_or(NIL);
            self.chain_at += 1;
            v
        }
        fn lock_next_1000_15dc(&mut self, n: Far) -> u16 {
            self.log.push(format!("lock15dc {n:#x}"));
            self.next_len
        }
        fn far_copy_1120_103c(&mut self, s: Far, d: Far, l: u32) {
            self.log.push(format!("copy103c {s:#x} {d:#x} {l}"));
        }
        fn heap_probe_1120_0419_far(&mut self, t: Far) {
            self.log.push(format!("probe419f {t:#x}"));
        }
        fn heap_probe_1120_0419_zero(&mut self) {
            self.log.push("probe419z".into());
        }
        fn script_release_10a0_102a(&mut self) {
            self.log.push("release102a".into());
        }
        fn script_find_10a0_0f5a(&mut self) {
            self.log.push("find0f5a".into());
        }
        fn file_check_10b0_0bc6(&mut self) -> Far {
            self.log.push("filebc6".into());
            self.file_ok
        }
        fn error_10a8_0e38(&mut self, m: Far) {
            self.log.push(format!("err38 {m:#x}"));
        }
        fn shell_run_1110_0974(&mut self) -> u16 {
            self.log.push("shell974".into());
            0x42
        }
        fn shell_07ed_1110_07ed(&mut self) {
            self.log.push("shell7ed".into());
        }
        fn reg_copy_1000_4831(&mut self, d: Far, w: u16, s: Far, n: u16) {
            self.log.push(format!("copy4831 {d:#x} {w} {s:#x} {n}"));
        }
        fn cursor_create_1098_0b82(&mut self) -> Far {
            self.log.push("cursorb82".into());
            far(0x1098, 0x50 + self.log.len() as u16)
        }
        fn cursor_load_1098_0d9f(&mut self, h: Far, w: u16, c: Far) {
            self.log.push(format!("cursord9f {h:#x} {w} {c:#x}"));
        }
        fn cursor_free_1098_17ad(&mut self, h: Far) {
            self.log.push(format!("cursor17ad {h:#x}"));
        }
        fn cursor_store_1098_1798(&mut self, h: Far) {
            self.log.push(format!("cursor1798 {h:#x}"));
        }
        fn erase_1090_0000(&mut self, r: Far, h: Far) {
            self.log.push(format!("erase0000 {r:#x} {h:#x}"));
        }
        fn move_1098_19ce(&mut self, r: Far) {
            self.log.push(format!("move19ce {r:#x}"));
        }
        fn draw_1090_003a(&mut self, r: Far) {
            self.log.push(format!("draw003a {r:#x}"));
        }
        fn win_free2_1098_0be7(&mut self, o: Far) {
            self.log.push(format!("freebe7 {o:#x}"));
        }
        fn scan_count_1098_04c9(&mut self) -> u16 {
            self.log.push("scan4c9".into());
            self.scan.map(|s| s.0).unwrap_or(0)
        }
        fn scan_line_1098_0499(&mut self) -> u16 {
            self.log.push("scan499".into());
            self.scan.map(|s| s.1).unwrap_or(0)
        }
        fn scan_cur_1098_047d(&mut self) -> Far {
            self.log.push("scan47d".into());
            self.scan.map(|s| s.2).unwrap_or(NIL)
        }
        fn scan_emit_1098_03ad(&mut self, r: Far, i: u16, z: u32) {
            self.log.push(format!("scan03ad {r:#x} {i} {z}"));
        }
        fn scan_rect_1098_0e39(&mut self, h: Far, r: Far) {
            self.log.push(format!("scane39 {h:#x} {r:#x}"));
        }
        fn res_prot_set_10a0_1d2d(&mut self, b: u8) {
            self.log.push(format!("prot1d2d {b}"));
        }
        fn res_find_10a0_1a82(&mut self, f: u32, i: u16) -> Far {
            self.log.push(format!("res1a82 {f:#x} {i}"));
            self.res_ret
        }
        fn res_load_10a0_1ab9(&mut self, f: u32, i: u16) -> Far {
            self.log.push(format!("res1ab9 {f:#x} {i}"));
            far(0x50, 0x60)
        }
        fn res_load2_10a0_1b9b(&mut self, f: u32, i: u16) -> Far {
            self.log.push(format!("res1b9b {f:#x} {i}"));
            far(0x50, 0x70)
        }
        fn res_pin_10a0_1c7d(&mut self, r: Far) {
            self.log.push(format!("pin1c7d {r:#x}"));
        }
        fn res_release_10a0_1caf(&mut self, r: Far) {
            self.log.push(format!("rel1caf {r:#x}"));
        }
        fn strings_10c8_01b8(&mut self, l: u16, b: Far) {
            self.log.push(format!("c8_1b8 {l} {b:#x}"));
        }
        fn user_set_window_text_1028_0025(&mut self, h: u16, t: Far) {
            self.log.push(format!("setwtext {h} {t:#x}"));
        }
    }

    // ---- seg 1128 ----

    #[test]
    fn fun_1128_078b_gnomon_handle() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w32(far(1, 0), far(2, 0x40));
        st.mem.w16(far(2, 0x40), 0x7fff);
        st.mem.w16(far(2, 0x4a), 0x1234);
        assert_eq!(st.FUN_1128_078b(far(1, 0)), 0x1234); // asm 07af
        st.mem.w16(far(2, 0x40), 0xa);
        assert_eq!(st.FUN_1128_078b(far(1, 0)), 0); // asm 07a7
    }

    #[test]
    fn fun_1128_0000_and_0a19_object_layout() {
        let mut st = Seg1128::new(R1128::default());
        let obj = st.FUN_1128_0000();
        assert_eq!(obj, far(0x2e01, 0x10));
        assert_eq!(st.mem.r16(obj), 0xa); // asm 0030
        assert_eq!(st.env.log[0], "alloc1120 10"); // asm 0015
        assert_eq!(
            st.env.log[1],
            format!("rects_init 0 0 0 0 {:#x}", far(0x2e01, 0x12)) // asm 004b
        );
        let mut st2 = Seg1128::new(R1128::default());
        st2.mem.w32(far(1, 0), far(2, 0x40));
        st2.FUN_1128_0a19(far(1, 0));
        let o = far(2, 0x40);
        assert_eq!(st2.mem.r32(o + 8), 0xcf0000); // asm 0a2d
        for k in [0u32, 2, 4, 6] {
            assert_eq!(st2.mem.r16(o + k), 0x8000); // asm 0a36-0a51
        }
    }

    #[test]
    fn fun_1128_0060_deletes_gnomon_then_frees() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w32(far(1, 0), far(2, 0x40));
        st.mem.w16(far(2, 0x40), 0x7fff);
        st.mem.w16(far(2, 0x4a), 9);
        st.FUN_1128_0060(far(1, 0));
        assert_eq!(
            st.env.log,
            vec!["delobj 9".to_string(), "free1120 0x10000".to_string()]
        );
        st.env.log.clear();
        st.mem.w16(far(2, 0x40), 0xa);
        st.FUN_1128_0060(far(1, 0));
        assert_eq!(st.env.log, vec!["free1120 0x10000".to_string()]);
    }

    #[test]
    fn fun_1128_0106_simple_region_becomes_gnomon() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w32(far(1, 0), far(2, 0x40));
        // pre-seed the box the GETRGNBOX harness would write into ss:rect
        for (i, v) in [10u16, 20, 30, 40].iter().enumerate() {
            st.mem.w16(SCR + i as u32 * 2, *v);
        }
        st.FUN_1128_0106(far(1, 0), 0x77); // harness → kind 3
        let o = far(2, 0x40);
        assert_eq!(st.mem.r16(o), 0x7fff); // asm 0185
        assert_eq!(st.mem.r16(o + 0xa), 0x77); // asm 017b
        assert_eq!(st.mem.r16(o + 4), 10); // asm 0133 ([bp-0xa])
        assert_eq!(st.mem.r16(o + 2), 20); // asm 014d ([bp-8])
        assert_eq!(st.mem.r16(o + 8), 30); // asm 0140 ([bp-6])
        assert_eq!(st.mem.r16(o + 6), 40); // asm 015a ([bp-4])
        assert_eq!(st.env.log[0], format!("rgnbox 119 {SCR:#x}")); // asm 0122
        assert_eq!(st.env.log[1], "reload1120 12 0x10000"); // asm 016d
    }

    #[test]
    fn fun_1128_01a7_both_plain_op1_draws() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w32(far(1, 0), far(2, 0x40));
        st.mem.w32(far(3, 0), far(4, 0x80));
        st.mem.w16(far(2, 0x40), 0xa);
        st.mem.w16(far(4, 0x80), 0xa);
        st.FUN_1128_01a7(far(1, 0), far(3, 0), 0x33, 0x44, 1);
        assert_eq!(
            st.env.log[0],
            format!(
                "draw655 0x60c {:#x} {:#x} 0x30000 0x10000",
                SCR + 0x40,
                far(0x44, 0x33)
            )
        ); // asm 0272 (table@0x389[0])
    }

    #[test]
    fn fun_1128_01a7_one_gnomon_op5_union_and_0432() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w32(far(1, 0), far(2, 0x40));
        st.mem.w32(far(3, 0), far(4, 0x80));
        st.mem.w16(far(2, 0x40), 0x7fff);
        st.mem.w16(far(4, 0x80), 0xa);
        let p34 = far(0x44, 0x33);
        st.FUN_1128_01a7(far(1, 0), far(3, 0), 0x33, 0x44, 5);
        // 02fd: FUN_1128_00ac(p34); op5 → table@0x37f[4]=0x319 →
        // FUN_1000_480f(local, obj+2, 8); then FUN_1128_0432(p34, local).
        assert_eq!(st.env.log[0], format!("reload1120 10 {p34:#x}"));
        assert_eq!(st.env.log[1], format!("copy480f {SCR:#x} 0x40082 8")); // asm 032f
        assert_eq!(st.env.log[2], format!("reload1120 10 {p34:#x}")); // 044a
        assert_eq!(st.env.log[3], format!("copy480f 0x2 {SCR:#x} 8")); // asm 0459 (p34 deref unseeded → obj 0)
    }

    #[test]
    fn fun_1128_01a7_both_gnomon_creates_and_combines() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w32(far(1, 0), far(2, 0x40));
        st.mem.w32(far(3, 0), far(4, 0x80));
        st.mem.w16(far(2, 0x40), 0x7fff);
        st.mem.w16(far(4, 0x80), 0x7fff);
        st.mem.w16(far(2, 0x4a), 11);
        st.mem.w16(far(4, 0x8a), 12);
        st.FUN_1128_01a7(far(1, 0), far(3, 0), 0x33, 0x44, 3);
        assert_eq!(st.env.log[0], "creatergn"); // asm 02c9
        assert_eq!(st.env.log[1], "combine 7 11 12 3"); // asm 02e6
    }

    #[test]
    fn fun_1128_0841_decoration_math() {
        let mut st = Seg1128::new(R1128::default());
        st.env.sm.insert(5, 40);
        st.env.sm.insert(6, 4);
        st.env.sm.insert(4, 8);
        st.mem.w32(far(1, 0), far(2, 0x40));
        for (i, v) in [100u16, 100, 200, 200].iter().enumerate() {
            st.mem.w16(far(2, 0x40) + i as u32 * 2, *v);
        }
        st.FUN_1128_0841(0xc00000, 1, far(2, 0x40));
        // 0xc00000 arm: left = 100 − (SM4−SM6 = 4) = 96, changed=1;
        // decorate: left = 96 − (SM(0xf)=0 + 4) = 92, changed=1;
        // changed pad: left 92−4=88, right 200+4=204, top 100−40=60,
        // bottom 200+40=240.
        assert_eq!(st.mem.r16(far(2, 0x40)), 88);
        assert_eq!(st.mem.r16(far(2, 0x42)), 60);
        assert_eq!(st.mem.r16(far(2, 0x44)), 204);
        assert_eq!(st.mem.r16(far(2, 0x46)), 240);
        assert_eq!(st.env.log[0], "sm 5"); // 0855
        assert_eq!(st.env.log[1], "sm 6"); // 085e
        assert_eq!(st.env.log[2], "sm 4"); // 087d
    }

    #[test]
    fn fun_1128_0a58_kind_table_and_promotion() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w32(far(1, 0), far(2, 0x40));
        for (i, v) in [0u16, 0, 100, 100].iter().enumerate() {
            st.mem.w16(far(9, 0) + i as u32 * 2, *v);
        }
        let o = far(2, 0x40);
        st.FUN_1128_0a58(far(1, 0), far(9, 0), 0, 8, 0);
        assert_eq!(st.mem.r32(o + 8), 0xc40000 | 0x2000000 | 0x30000); // table[8]=0xae2
        st.FUN_1128_0a58(far(1, 0), far(9, 0), 0, 8, 0);
        assert_eq!(st.mem.r32(o + 8) & 0x40000, 0x40000); // 0b50 promotion (0x30000 arms set 0x10000)
        // kind 2: |0x800000 then the 0xff33ffff mask (0b1a) clears the base
        // bits 23/22 — the decomp's case-2 shape
        st.FUN_1128_0a58(far(1, 0), far(9, 0), 0, 2, 0);
        assert_eq!(st.mem.r32(o + 8) & 0xc00000, 0);
        // narrow demotion (0b5c-0b6f, &0xfff4ffff): [+6]−[+2] = 10 < 0x3c
        // strips the promoted 0x40000 from the kind-8 style
        for (i, v) in [0u16, 0, 100, 10].iter().enumerate() {
            st.mem.w16(far(9, 0) + i as u32 * 2, *v);
        }
        st.FUN_1128_0a58(far(1, 0), far(9, 0), 0, 8, 0);
        assert_eq!(st.mem.r32(o + 8) & 0x30000, 0); // 0b6f &0xfff4ffff clears bits 16/17
        assert_eq!(st.mem.r32(o + 8) & 0x40000, 0x40000); // …but keeps the promoted bit 18
    }

    #[test]
    fn fun_1128_0c33_builds_record() {
        let mut st = Seg1128::new(R1128::default());
        let alloc = st.FUN_1128_0c33(far(1, 0), NIL, NIL, 5, 0, NIL, 0, 0x1234);
        assert_eq!(alloc, far(0x2e01, 0x80));
        assert_eq!(st.mem.r8(alloc + 4), 5); // asm 0ca5
        assert_eq!(st.mem.r32(alloc + 7), 0); // asm 0c96
        assert_eq!(st.mem.r32(alloc), 0x1234); // asm 0cb6 movsx(a9)
        assert_eq!(st.env.log[0], "dialog54e 11"); // asm 0c48 (dword 0xb)
    }

    #[test]
    fn fun_1128_0d24_winds_resource() {
        let mut st = Seg1128::new(R1128::default());
        st.env.res_ret = far(7, 0x30);
        st.mem.w32(far(7, 0x30), far(8, 0x90)); // res → obj
        st.mem.w8(far(8, 0x90) + 0xa, 6); // style byte
        st.mem.w16(far(8, 0x90) + 8, 77); // kind word
        st.mem.w8(far(8, 0x90) + 0xc, 3); // a8 byte
        st.mem.w16(far(8, 0x90) + 0xe, 0x999); // a9 word
        st.FUN_1128_0d24(4, far(0x10c0, 0x88), far(0x10c0, 0x90));
        assert_eq!(st.env.log[0], "res1a82 0x444e4957 4"); // asm 0d3f
        let alloc = far(0x2e01, 0x80);
        assert_eq!(st.mem.r8(alloc + 4), 6); // asm 0ca5 via 0c33
        assert_eq!(st.mem.r32(alloc), 0x999); // a9 passthrough
    }

    #[test]
    fn fun_1128_0dcf_destroys() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w16(far(1, 5), 0x5a5a); // rec[5]
        st.mem.w32(far(1, 7), far(3, 9)); // rec+7 object
        st.FUN_1128_0dcf(far(1, 0), 0x77);
        assert_eq!(
            st.env.log,
            vec![
                "freec5b 0x30009".to_string(),    // asm 0e1a
                "freebe7 0x30009".to_string(),    // asm 0e28
                "free2_1120 0x10000".to_string(), // asm 0e36
                "setwlong 119 0 0x0".to_string(), // asm 0e46 → 0f1d(0x77, 0)
                "destroywin 119".to_string(),     // asm 0e4f
            ]
        );
        assert_eq!(st.mem.r16(far(2, 0x45)), 0); // asm 0def
        assert_eq!(st.mem.r32(far(2, 0x47)), 0); // asm 0e0b
    }

    #[test]
    fn fun_1128_0ffa_title_chain() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w16(far(1, 5), 0x3344); // rec[5] hwnd
        st.FUN_1128_0ffa(far(1, 0), far(5, 0x10));
        assert_eq!(
            st.env.log[0],
            format!("e35 0x50010 {:#x}", SCR + 0x80)
        ); // asm 1018
        assert_eq!(
            st.env.log[1],
            format!("c8_1b8 0 {:#x}", SCR + 0x80)
        ); // asm 102f (len = title[0] = 0)
        assert_eq!(
            st.env.log[2],
            format!("setwtext 13124 {:#x}", SCR + 0x80)
        ); // asm 1044
    }

    #[test]
    fn fun_1128_1551_menu_swap_math() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w16(far(1, 5), 0x11); // rec[5]
        st.env.sm.insert(0xf, 30);
        st.env.sm.insert(6, 4);
        // pre-seed the GETWINDOWRECT box (0,0,320,40) at ss:bp-0x10
        for (i, v) in [0u16, 0, 320, 40].iter().enumerate() {
            st.mem.w16(SCR + 0xa0 + i as u32 * 2, *v);
        }
        st.FUN_1128_1551(far(1, 0), far(0, 1));
        assert_eq!(st.env.log[0], "sm 15"); // 1571
        assert_eq!(st.env.log[1], "sm 6"); // 1579
        assert_eq!(st.env.log[2], "getmenu 17"); // 1587
        assert_eq!(
            st.env.log[3],
            format!("loadmenu 0 {:#x}", far(0, DG1128_MENU_BAR)) // 159d (dg_class_name still 0)
        );
        assert_eq!(st.env.log[4], "setmenu 17 5"); // 15b2
        assert_eq!(st.env.log[5], "getwrect 17"); // 15ec
        assert_eq!(st.env.log[6], "setwpos [17, 0, 0, 0, 320, 74, 22]"); // 161a (40 + delta 34)
        assert_eq!(st.env.log[7], "dialogc53 5"); // 1625
        assert_eq!(st.env.log[8], "drawmenubar 17"); // 1630
    }

    #[test]
    fn fun_1128_123c_move_and_invalidate() {
        let mut st = Seg1128::new(R1128::default());
        st.mem.w16(far(1, 5), 0x21); // rec[5] hwnd
        st.mem.w32(far(1, 7), far(7, 0x77)); // rec+7
        st.mem.w32(far(9, 0), far(9, 0x10)); // rect target
        // pre-seed the GETWINDOWRECT box at ss:bp-0xa
        for (i, v) in [10u16, 20, 30, 40].iter().enumerate() {
            st.mem.w16(SCR + i as u32 * 2, *v);
        }
        st.FUN_1128_123c(far(1, 0), 1, far(9, 0));
        assert_eq!(st.env.log[0], "getwrect 33"); // asm 125c
        assert_eq!(st.env.log[1], "getmenu 33"); // asm 128f
        // the two FUN_1128_1109 passes log sm 5/sm 6 each (style 0 → no arms)
        assert_eq!(st.env.log[8], "inv1192 0x70077 0x90000"); // asm 131f
        assert_eq!(st.env.log[9], "inv1192 0x70077 0x90004"); // asm 133c ([bp+0xc]+4)
        // after the two 1109 passes (getwlong default 0 → no-op style) the
        // rect holds the GETWINDOWRECT box: +2=local[0], +6=local[2],
        // +0=local[1], +4=local[3]
        assert_eq!(st.mem.r16(far(9, 2)), 10); // 12c1 (rect+2 = local[0])
        assert_eq!(st.mem.r16(far(9, 6)), 30); // 12cb (rect+6 = local[2])
        assert_eq!(st.mem.r16(far(9, 0)), 20); // 12d5 (rect+0 = local[1])
        assert_eq!(st.mem.r16(far(9, 4)), 40); // 12de (rect+4 = local[3])
    }

    #[test]
    fn fun_1128_07be_registers_class() {
        let mut st = Seg1128::new(R1128::default());
        st.FUN_1128_07be(0x2a, 0, far(0x1000, 0x1234));
        assert_eq!(st.dg_class_name, 0x2a); // asm 07d4
        assert_eq!(
            st.env.log[0],
            format!("loadicon 42 {:#x}", far(0, DG1128_MENU_BAR)) // 07fd
        );
        assert_eq!(st.env.log[1], "loadcursor 0 0x7f00"); // 080d
        assert_eq!(st.env.log[2], "stockobj 0"); // 0817
        assert!(st.env.log[3].starts_with("regclass")); // 0834
        let mut st2 = Seg1128::new(R1128::default());
        st2.FUN_1128_07be(0x2a, 1, NIL);
        assert_eq!(st2.dg_class_name, 0x2a);
        assert!(st2.env.log.is_empty()); // asm 07dc
    }

    // ---- seg 10c0 ----

    fn seg10() -> Seg10c0<R10c0> {
        Seg10c0::new(R10c0::default())
    }

    #[test]
    fn fun_10c0_04d7_destroys_window() {
        let mut st = seg10();
        st.mem.w16(far(1, 0) + 0x119, 0x77);
        st.FUN_10c0_04d7(far(1, 0));
        assert_eq!(
            st.env.log,
            vec!["destroywin 119".to_string(), "free2_1120 0x10000".to_string()]
        );
        st.env.log.clear();
        st.mem.w16(far(1, 0) + 0x119, 0);
        st.FUN_10c0_04d7(far(1, 0));
        assert_eq!(st.env.log, vec!["free2_1120 0x10000".to_string()]);
    }

    #[test]
    fn fun_10c0_053c_0560_0582() {
        let mut st = seg10();
        st.mem.w16(far(1, 0) + 0x119, 0x55);
        assert_eq!(st.FUN_10c0_053c(far(1, 0)), 0xbeef); // asm 0557
        assert_eq!(st.env.log[0], "getwword 85 0xfff4");
        st.mem.w32(far(1, 0) + 0x108, far(9, 8));
        assert_eq!(st.FUN_10c0_0560(far(1, 0)), far(9, 8)); // asm 0574
        st.FUN_10c0_0582(far(1, 0), far(3, 0x20));
        assert_eq!(st.env.log[1], "copy480f 0x10100 0x30020 8"); // asm 05a6
    }

    #[test]
    fn fun_10c0_05af_indirect_callback() {
        let mut st = seg10();
        st.mem.w8(far(1, 0), 1); // rec[0]
        st.mem.w8(far(1, 0) + 0x10c, 1);
        st.mem.w32(far(1, 0) + 0x10d, far(6, 0x500));
        st.mem.w16(far(1, 0) + 0x111, 0x111);
        st.mem.w16(far(1, 0) + 0x113, 0x113);
        st.mem.w32(far(1, 0) + 0x115, far(8, 0x600));
        st.FUN_10c0_05af(far(1, 0));
        assert_eq!(
            st.env.log[0],
            format!("cb 0x60500 {:#x} 0x10000 0x21 0x80600 275 273", far(1, 0x100))
        ); // asm 05ff (w111=0x111, w113=0x113)
        st.env.log.clear();
        st.mem.w8(far(1, 0) + 0x10c, 0);
        st.FUN_10c0_05af(far(1, 0));
        assert!(st.env.log.is_empty()); // asm 05c9
    }

    #[test]
    fn fun_10c0_0657_068d_06eb_toggle() {
        let mut st = seg10();
        st.mem.w16(far(1, 0) + 0x119, 0x44);
        st.FUN_10c0_0657(far(1, 0));
        assert_eq!(st.env.log[0], "probe2a4"); // asm 0668
        assert_eq!(st.env.log[1], "showwin 68 4"); // asm 067b
        assert_eq!(st.mem.r8(far(1, 0) + 0x10c), 1); // asm 0683
        st.env.log.clear();
        st.FUN_10c0_06eb(far(1, 0)); // flag set → 0657 path (asm 070e)
        assert_eq!(st.env.log[1], "showwin 68 4");
        st.FUN_10c0_068d(far(1, 0));
        assert_eq!(st.env.log[3], "showwin 68 0"); // asm 06b1
        assert_eq!(st.mem.r8(far(1, 0) + 0x10c), 0); // asm 06b9
        st.env.log.clear();
        st.FUN_10c0_06eb(far(1, 0)); // flag clear → 068d path (asm 071a)
        assert_eq!(st.env.log[1], "showwin 68 0");
    }

    #[test]
    fn fun_10c0_08a0_097f_099b_prefs() {
        let mut st = seg10();
        st.env.handle = 0x77;
        st.FUN_10c0_08a0();
        assert_eq!(
            st.env.log[0],
            format!("iniget {:#x} {:#x} 0 7", SCR + 0x40, SCR + 0x20)
        ); // asm 08e1
        assert_eq!(
            st.env.log[1],
            format!(
                "prefsopen {:#x} {:#x} 1 1 {:#x}",
                SCR + 0x60,
                SCR + 0x62,
                SCR + 0x40
            )
        ); // asm 08ff
        st.FUN_10c0_097f();
        assert_eq!(st.dg_pref_handle, 0x77); // asm 0994
        st.env.log.clear();
        st.FUN_10c0_099b();
        assert_eq!(st.env.log, vec!["prefsclose 119".to_string()]); // asm 09b7
    }

    #[test]
    fn fun_10c0_0b96_chain_walk() {
        let mut st = seg10();
        st.env.chain = vec![far(0x1000, 0x10), far(0x1000, 0x20)];
        // p2(si)=2, p3 = node2: iter1 si=2 → alloc0 → node2, si=1;
        // iter2 si=1: node == p3 → no copy → 0
        assert_eq!(st.FUN_10c0_0b96(far(0, 1), 2, far(0x1000, 0x20), NIL), 0); // asm 0c4e
        assert_eq!(st.env.log[1], "alloc12cc 32 4096 0x1dc9"); // asm 0be0 (w1=p3.off, w2=p3.seg)
        assert_eq!(st.env.log[2], "alloc12cc0 0 0x1dc9"); // asm 0c38
        // node != p3 with si==1 → lock15dc + copy103c(node, p3, len+1)
        st.env.log.clear();
        st.env.chain_at = 0;
        st.env.chain = vec![far(0x1000, 0x10)];
        st.env.next_len = 0x10;
        assert_eq!(st.FUN_10c0_0b96(far(0, 1), 1, far(0x1000, 0x20), NIL), 0);
        assert_eq!(st.env.log[2], "lock15dc 0x10000010"); // asm 0c08
        assert_eq!(
            st.env.log[3],
            format!("copy103c 0x10000010 {:#x} 17", far(0x1000, 0x20)) // asm 0c23
        );
        // exhausted → 0xffd9
        st.env.chain_at = 0;
        st.env.chain.clear();
        assert_eq!(st.FUN_10c0_0b96(far(0, 1), 3, far(0x1000, 0x20), NIL), 0xffd9); // asm 0bee
    }

    #[test]
    fn fun_10c0_counted_strings() {
        let mut st = seg10();
        // 0ede: C "abc" → counted [3]'abc' (the body's own byte writes)
        st.mem.w8(far(5, 0), b'a');
        st.mem.w8(far(5, 1), b'b');
        st.mem.w8(far(5, 2), b'c');
        assert_eq!(st.FUN_10c0_0ede(far(5, 0), far(6, 0)), far(6, 0));
        assert_eq!(st.mem.r8(far(6, 0)), 3); // asm 0f22
        assert_eq!(st.mem.r8(far(6, 1)), b'a'); // asm 0f05
        // 0e35: counted [2]'AB' → NUL placed at dst[2]; the copy itself is
        // the FUN_1120_103c seam (opaque in the model)
        st.mem.w8(far(7, 0), 2);
        st.mem.w8(far(7, 1), b'A');
        st.mem.w8(far(7, 2), b'B');
        assert_eq!(st.FUN_10c0_0e35(far(7, 0), far(8, 0)), far(8, 0));
        assert_eq!(st.mem.r8(far(8, 2)), 0); // asm 0e70
        // 0cbc: [3]+[2] → count 5, byte store
        st.mem.w8(far(9, 0), 3);
        st.mem.w8(far(4, 0), 2);
        assert_eq!(st.FUN_10c0_0cbc(far(9, 0), far(4, 0)), far(9, 0));
        assert_eq!(st.mem.r8(far(9, 0)), 5); // asm 0d1b byte store
        // 0d2e: returns dst; length = src[0]+1 pushed as a dword
        st.mem.w8(far(3, 0), 0);
        assert_eq!(st.FUN_10c0_0d2e(far(3, 0), far(4, 0)), far(3, 0));
        assert_eq!(st.env.log.last().unwrap(), "copy103c 0x40000 0x30001 3"); // asm 0d58
    }

    #[test]
    fn fun_10c0_0f32_probe_paths() {
        let mut st = seg10();
        st.env.file_ok = far(1, 1);
        assert_eq!(st.FUN_10c0_0f32(), 0x42); // asm 0f6e
        assert_eq!(st.dg_probe_tgt, PROBE_TARGET); // asm 0f44/0f4a
        assert_eq!(st.env.log[0], "probe419f 0x10c00fde"); // asm 0f58
        assert_eq!(st.env.log[1], "find0f5a"); // asm 0f60
        assert_eq!(st.env.log[2], "filebc6"); // asm 0f65
        assert_eq!(st.env.log[3], "shell974"); // asm 0f6e
        assert_eq!(st.env.log[4], "release102a"); // 0f96 asm 0fa7
        assert_eq!(st.env.log[5], "probe419z"); // asm 0faf
        let mut st2 = seg10();
        st2.env.file_ok = NIL;
        assert_eq!(st2.FUN_10c0_0f32(), 0); // asm 0f83
        assert_eq!(
            st2.env.log[3],
            format!("err38 {:#x}", far(0, DG10C0_S_SORRY)) // asm 0f7b
        );
    }

    #[test]
    fn fun_10c0_101e_cursor_cache() {
        let mut st = seg10();
        st.FUN_10c0_101e(far(5, 0), far(6, 0), 9, far(7, 0));
        assert_eq!(st.env.log[0], "copy4831 0x70000 9 0x50000 8"); // asm 104b
        assert_eq!(st.env.log[1], "cursorb82"); // asm 1050
        assert!(st.dg_cursor_a != NIL && st.dg_cursor_b != NIL);
        assert_eq!(st.env.log[2], format!("cursor1798 {:#x}", st.dg_cursor_a)); // asm 1067
        assert_eq!(st.env.log.last().unwrap(), "draw003a 0xf0010070"); // asm 1143
        st.env.log.clear();
        st.FUN_10c0_101e(far(5, 0), far(6, 0), 9, far(7, 0));
        assert_eq!(st.env.log[0], format!("cursor17ad {:#x}", st.dg_cursor_b)); // asm 109c
        assert_eq!(st.env.log[1], format!("cursor17ad {:#x}", st.dg_cursor_a)); // asm 10a1
        assert_eq!(
            st.env.log[3],
            format!("cursord9f {:#x} 9 0x50000", st.dg_cursor_a) // asm 10d0
        );
        assert_eq!(
            st.env.log[5],
            format!("cursord9f {:#x} 9 0x50000", st.dg_cursor_b) // asm 10f4
        );
    }

    #[test]
    fn fun_10c0_1153_and_11aa() {
        let mut st = seg10();
        st.dg_cursor_a = far(9, 1);
        st.dg_cursor_b = far(9, 2);
        st.FUN_10c0_1153();
        assert_eq!(
            st.env.log,
            vec!["freebe7 0x90001".to_string(), "freebe7 0x90002".to_string()]
        );
        assert_eq!(st.dg_cursor_a, NIL); // asm 117c
        assert_eq!(st.dg_cursor_b, NIL); // asm 119d
        st.mem.w32(far(3, 0), 0x11223344);
        st.mem.w32(far(4, 0), 0x11223344);
        assert!(st.FUN_10c0_11aa(far(3, 0), far(4, 0))); // asm 11bb
        assert!(!st.FUN_10c0_11aa(far(3, 0), NIL)); // asm 11c9
        assert!(st.FUN_10c0_11aa(NIL, NIL));
    }

    #[test]
    fn fun_10c0_123d_scan() {
        let mut st = seg10();
        st.env.scan = Some((3, 3, far(0x10a0, 0x77)));
        st.dg_active_rec = far(0x10b0, 0);
        st.mem.w32(far(0x10b0, 0) + 6, far(0x10a0, 0x88));
        st.mem.w32(far(0x10a0, 0x77), 1); // cur deref
        st.mem.w32(far(0x10a0, 0x88), 2); // record rgn deref
        assert_eq!(st.FUN_10c0_123d(far(0x10c0, 1)), 1); // asm 12d8
        assert_eq!(st.env.log[0], "scan4c9"); // asm 1256
        assert_eq!(st.env.log[1], "scan499"); // asm 1265
        assert_eq!(st.env.log[2], "scan47d"); // asm 126e
        // equal cursor → 0
        st.env.log.clear();
        st.env.scan = Some((3, 3, far(0x10a0, 0x88)));
        assert_eq!(st.FUN_10c0_123d(far(0x10c0, 1)), 0); // asm 128a
        // line check fails → straight to the scan arm (asm 126c jne 128c)
        st.env.log.clear();
        st.env.scan = Some((3, 9, far(0x10a0, 0x77)));
        assert_eq!(st.FUN_10c0_123d(far(0x10c0, 1)), 1);
        assert_eq!(
            st.env.log[2],
            format!("scan03ad {:#x} 3 0", far(0x10a0, 0x88)) // asm 129c
        );
    }

    #[test]
    fn fun_10c0_res_trio_and_flag() {
        let mut st = seg10();
        st.dg_res_prot = 7;
        st.env.res_ret = far(0x50, 0x99);
        assert_eq!(st.FUN_10c0_1302(0x444e4957, 3), far(0x50, 0x99));
        assert_eq!(
            st.env.log,
            vec![
                "prot1d2d 7".to_string(),           // asm 1318
                "res1a82 0x444e4957 3".to_string(), // asm 1327
                "prot1d2d 1".to_string(),           // asm 1337
            ]
        );
        st.FUN_10c0_1473(0); // asm 1487
        assert_eq!(st.dg_res_prot, 0);
        st.env.res_ret = NIL;
        assert!(!st.FUN_10c0_148e(5)); // asm 14df
        assert_eq!(st.env.log.last().unwrap(), "prot1d2d 1"); // asm 14c3
        st.env.res_ret = far(1, 2);
        assert!(st.FUN_10c0_148e(5));
        assert_eq!(st.env.log.last().unwrap(), "rel1caf 0x10002"); // asm 14d9
    }

    #[test]
    fn fun_10c0_11ff_1224_and_pin_release() {
        let mut st = seg10();
        st.dg_drag_rgn = far(0x10c0, 0x40);
        st.FUN_10c0_11ff(); // asm 1210/1214 → 123d
        assert_eq!(st.env.log[0], "scan4c9");
        st.FUN_10c0_142d(far(1, 2)); // asm 1444
        st.FUN_10c0_1450(far(1, 2)); // asm 1467
        assert_eq!(st.env.log[3], "pin1c7d 0x10002");
        assert_eq!(st.env.log[4], "rel1caf 0x10002");
    }
}
