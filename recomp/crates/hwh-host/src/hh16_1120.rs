//! hwh-host::hh16_1120 — HH16.EXE/UNLOCK.EXE seg-1120: the far-heap-adjacent
//! services NOT covered by the landed [`crate::heap`] port (wave 29).
//!
//! **Sources.** `decomp/hh16_raw.c:39336-40846` and
//! `decomp/unlock_raw.c:39076-40586` define the same 54 `FUN_1120_*` bodies;
//! the two listings are code-identical (diff = DGROUP absolute addresses and
//! string-symbol renderings only; hh16 line = unlock line + 260), so every
//! body is ported once citing both. Verified against capstone 16-bit
//! disassembly of the raw segments (wave-27 method, `tools/dis_ne.py`):
//! HH16.EXE NE table entry 39 (file `0x65e00`, len `0x1fcc`) and
//! UNLOCK.EXE entry 41 (file `0x63e00`, len `0x1fcc`) — 140 far-call fixups
//! each, identical site-for-site.
//!
//! **Census.** The raw segment holds **87** functions (Borland far prologue
//! `mov ax,ss; nop; inc bp; push bp` + `FUN_1000_41cb` stack check, skipped
//! per house law; `1a24`/`147c` start one byte into their disassembly
//! window — a stray `00` byte after the previous `retf`):
//!
//! * 15 already modeled by [`crate::heap`] (0000, 0098, 00e6, 02ed, 0486,
//!   0833, 0951, 0c7a, 0ddd, 0e33, 0e6c, 0fe6, 103c, 153d, 15d9) — reused
//!   here, never re-modeled;
//! * 39 uncovered decomp-defined bodies — ported below 1:1;
//! * 33 Ghidra-unemitted bodies (01e3, 0365, 03b3, 03e8, 0404, 0436, 062a,
//!   0672, 0696, 0902, 0be8, 0c33, 0cea, 0d47, 0d60, 0d82, 0ee0, 0f70, 0fbc,
//!   11f8, 13d1, 142c, 147c, 14e8, 15ff, 1652, 1691, 16ba, 17a7, 19ae, 1aed,
//!   1bfb, 1eb7) — ported from the disassembly (most are one-line thunks;
//!   the substantive ones are the Macintosh PackBits pair 16ba/17a7, the
//!   row-unpack driver 19ae, and the palette family 1aed/1bfb/1eb7; the far
//!   memset 11f8's two arms both reduce to a byte fill and its only caller
//!   is itself — see the inline note).
//!
//! **DGROUP map** (hh16 → unlock, from the identical instruction streams):
//! error word `0x3be6→0x33f8`, compaction cb `0x3be8→0x33fa`, saved handle
//! `0x3bec→0x33fe`, table base `0x3bf0/2→0x3402/4`, unique-id
//! `0x3bf4/6→0x3406/8`, `0x3bf8→0x340a`, `0x3bfc→0x340c`, sentinels
//! `0x8da0/8/aa/ac/ae→0x8488/90/92/94/96`, walk end `0x8db0/2→0x8498/a`,
//! cursor `0x8db4/6→0x849c/e`, stats `0x3bd6→0x33e8`, `0x3bda→0x33ec`,
//! `0x3bde→0x33f0`, `0x3be2→0x33f4`. Segment cite map: 1000→0fe0, 1010→0ff0,
//! 1018→0ff8, 1028→1008, 1098→1078, 10a0→1080, 10a8→1088, 10c0→10a0,
//! 1100→10e0.
//!
//! **Modeling laws** (heap.rs/rope.rs/win16shell precedent):
//!
//! * Far pointers are `(selector, offset)` packed into a [`Far`] u32
//!   (selector in the high half, exactly the binary's memory layout —
//!   `070f` compares the selector half against the table base selector,
//!   `07aa`/`012f` push the selector half to GLOBALHANDLE).
//! * Handle-table slots live in the landed [`crate::heap::FarHeap::slots`];
//!   slot *i* is the far pointer `far(table_sel, 8*i)` — `FUN_1120_0000`
//!   stores the GLOBALLOCK base at DGROUP `0x3bf0` with offset 0 and walks
//!   `offset < base_off - 8` (Borland 16-bit wrap = `0xfff8`), i.e. 8191
//!   8-byte slots from the segment base.
//! * Heap blocks: user pointer `far(BLOCK_SEL, 0x10*(idx+1))`, header at
//!   `far(BLOCK_SEL, 0x10*idx)` — `07aa`'s `ptr-0x10` tag probe and
//!   `0951`'s `+0x10` return offset land exactly on the landed
//!   [`crate::heap::BlockHeader`] fields. `BLOCK_SEL` is the model's pooled
//!   suballocation selector; the binary's per-GLOBALALLOC selectors are not
//!   modeled (heap.rs landed abstraction) but every selector crossing an
//!   engine/Win16 boundary is recorded through [`Seg1120Env`].
//! * Slot states observable to `0752`: the binary reads only the first
//!   slot dword — `-1` (never used: the 0000 fill, or disposed by `0ddd`
//!   with the +4 size left stale) → error `0xff91`; `0` (cleared by the
//!   unemitted `0c33`, both dwords zeroed) → error `0xff93`. The model
//!   distinguishes them by the stale size dword (`u32::MAX`/stale ≠ 0 vs 0).
//! * Payload bytes (palette blocks, clut records, RLE streams) live in a
//!   [`Seg1120::mem`] BTreeMap keyed `(selector, offset)`; unwritten bytes
//!   read as 0. Locals passed by reference to engine helpers get addresses
//!   in the model-only scratch space ([`SCRATCH_SEL`]).
//! * Huge-model arithmetic: offsets wrapping past `0xffff` bump the
//!   selector by `0x8000` (`adc` carry → `shl bx,cl(0xffff)` → `sel +=
//!   0x8000`; asm `0x1323-0x1331`, `0x195c-0x1966`, `0x1a05-0x1a11`) —
//!   [`far_add`].
//! * `FUN_1120_103c` is `(src, dst, len)`: the forward branch reads
//!   param_1 and writes param_2, and the overlap guard forward-copies when
//!   `dst <= src` — used by 1349 (`103c(old, new, size)`) and 13d1/142c
//!   (`103c(src, new, size)`).
//!
//! **Decomp-vs-asm corrections** (asm wins, standing directive): `0452`'s
//! callback takes ONE dword arg and returns a bool (`or ax,dx`; the decomp
//! `(0x1000,param)` pair and CONCAT11 return are Ghidra noise, asm
//! `0x046b-0x0480`); `070f` returns a plain bool (CONCAT31 artifact, asm
//! `0x0731-0x074d`); `03cc`/`03e8`/`147c` return the KERNEL `dx:ax`
//! (decomp `void`); `1a24` sign-extends its word arg before `*4+8`
//! (`movsx`, asm `0x1a3a`); `1c4d` forwards its word arg (decomp body
//! dropped it); `1c90` passes the CONSTANT `0x100` to `1a24` (asm
//! `0x1ca2`); `1cd9` allocates via `1a24(0x100)` (asm `0x1cfa`; the decomp
//! scattered it into `local_e` string-render noise) and its per-entry flag
//! law splits on `1bae(block)/2` — the CONSTANT 1, since `1bae` returns
//! the constant 2 (`j < 1 ? 0 : j < 0xff ? 4 : 0`, asm `0x1d6d-0x1d82`);
//! `1bae` is `GetSystemPaletteEntries(hdc, 0, pal->count, pal+4)` in PASCAL
//! order returning the CONSTANT 2 (asm `0x1bca`, `0x1bf0`); `1498` calls
//! `FUN_1000_32f7(src, ds:0x3bf8, dst+1)` then `FUN_1000_15dc(dst+1)`→
//! `*dst` (decomp garbled the args, asm `0x14b7-0x14de`); `1f68` takes
//! `(far*, byte, far)` — the decomp split the dwords into five words;
//! `1f11`/`1eb7` save CREATEPALETTE's AX before freeing the block and
//! return it (decomp's `return in_DX` artifact, asm `0x1f40-0x1f55`);
//! `15b5` is `FATALAPPEXIT(ds:0x3c00, 0)` as three word pushes (asm
//! `0x15ca-0x15d0`). Landed-file note (NOT edited here):
//! [`crate::heap::FarHeap::unique_id`] models `FUN_1120_15d9` as
//! pre-increment, while the asm (`0x15ea-0x15f7`) returns the
//! POST-increment dword (`dx:ax`).
//!
//! **Status: unwired infrastructure** — zero render delta; nothing outside
//! this module's tests consumes it.

#![allow(non_snake_case)]
// FUN_* names kept verbatim from the decomp for ledger cross-reference.

use crate::heap::{FarHeap, HandleSlot, TAG_FREED, TAG_OWN, TAG_REALLOC, TAG_SUBALLOC};
use std::collections::BTreeMap;

/// A 16-bit far pointer: selector in the high half, offset in the low half
/// (the binary's `seg:off` memory layout).
pub type Far = u32;

/// NIL far pointer (`xor ax,ax / xor dx,dx` returns).
pub const NIL: Far = 0;

/// Build a far pointer from its halves.
pub const fn far(sel: u16, off: u16) -> Far {
    ((sel as u32) << 16) | off as u32
}
/// Selector half (`push word ptr es:[bx+2]`).
pub const fn sel_of(f: Far) -> u16 {
    (f >> 16) as u16
}
/// Offset half (`push word ptr es:[bx]`).
pub const fn off_of(f: Far) -> u16 {
    f as u16
}

/// The model's pooled heap-block selector (module header law).
pub const BLOCK_SEL: u16 = 0x2e01;
/// Model-only scratch selector for stack locals passed to engine helpers.
pub const SCRATCH_SEL: u16 = 0xf001;
/// The `"clut"` fourcc pushed by `FUN_1120_15ff` (asm `0x1613`).
pub const FOURCC_CLUT: u32 = 0x7475_6c63;
/// Slot stride in the handle table (`0098`/`02ed` walk step 8).
pub const SLOT_STRIDE: u16 = 8;
/// Heap-full error word (`02cf` → `0269(0xff94)`, asm `0x02e0`).
pub const ERR_NO_MEM: u16 = 0xff94;
/// Invalid-pointer error word (`06ba`/`0752`/`07aa`, asm `0x06de`, `0x077e`,
/// `0x07f8`).
pub const ERR_BAD_PTR: u16 = 0xff91;
/// Unlocked/never-locked handle error word (`0752`, asm `0x0793`).
pub const ERR_BAD_HANDLE: u16 = 0xff93;

/// Far-pointer add with the Borland huge-model carry: every `0x10000`
/// offset wrap bumps the selector by `0x8000`; `delta` is sign-extended
/// like the binary's `movsx` (`0x1a00`).
pub fn far_add(f: Far, delta: i32) -> Far {
    let off = off_of(f) as i64 + delta as i64;
    let wraps = off.div_euclid(0x1_0000);
    let new_off = off.rem_euclid(0x1_0000) as u16;
    let sel = (sel_of(f) as i64 + wraps * 0x8000).rem_euclid(0x1_0000) as u16;
    far(sel, new_off)
}

/// Engine/Win16 API seams. ONE method per exact pushed-arg shape, cited per
/// call site. Default bodies are no-ops returning zero (the recording test
/// impl overrides every method it pins).
pub trait Seg1120Env {
    /// KERNEL GLOBALHANDLE (thunk 1018:0015; sites `0x0190`, `0x01a4`,
    /// `0x0812`) — recover the GLOBAL handle of a locked selector.
    fn global_handle_1018_0015(&mut self, sel: u16) -> u16 {
        let _ = sel;
        0
    }
    /// KERNEL GLOBALUNLOCK (thunk 1018:0013; sites `0x0196`, `0x08f0`).
    fn global_unlock_1018_0013(&mut self, handle: u16) {
        let _ = handle;
    }
    /// KERNEL GLOBALFREE (thunk 1018:0011; sites `0x01aa`, `0x08f6`).
    fn global_free_1018_0011(&mut self, handle: u16) {
        let _ = handle;
    }
    /// KERNEL GetFreeSpace(0) (thunk 1018:00a9; sites `0x03e0`, `0x03fc`) —
    /// `dx:ax` passthrough (decomp rendered `void`; asm wins).
    fn get_free_space_1018_00a9(&mut self) -> u32 {
        0
    }
    /// KERNEL FATALAPPEXIT (thunk 1018:0089; site `0x15d1`) — three word
    /// pushes `(ds:0x3c00 string, 0)`; the unlock decomp names the string
    /// `s_ExitToShell_1150_3412`.
    fn fatal_app_exit_1018_0089(&mut self, msg_off: u16, msg_seg: u16, code: u16) {
        let _ = (msg_off, msg_seg, code);
    }
    /// KERNEL import via thunk 1028:0068 (site `0x1490`) — one word arg,
    /// `dx:ax` result; export name not recoverable from the decomp (the
    /// body is Ghidra-unemitted).
    fn kernel_1028_0068(&mut self, arg: u16) -> u32 {
        let _ = arg;
        0
    }
    /// USER GetDC(0) (thunk 1028:0042; site `0x1bc4`).
    fn get_dc_1028_0042(&mut self, reserved: u16) -> u16 {
        let _ = reserved;
        0
    }
    /// USER ReleaseDC(hwnd, hdc) (thunk 1028:0044; site `0x1bec`).
    fn release_dc_1028_0044(&mut self, hwnd: u16, hdc: u16) {
        let _ = (hwnd, hdc);
    }
    /// GDI GetSystemPaletteEntries — PASCAL order
    /// `(hdc, iStart=0, cEntries, lppe)` (thunk 1010:0177; site `0x1be4`).
    fn get_system_palette_entries_1010_0177(
        &mut self,
        hdc: u16,
        start: u16,
        count: u16,
        entries: Far,
    ) -> u16 {
        let _ = (hdc, start, count, entries);
        0
    }
    /// GDI CreatePalette(LOGPALETTE far*) (thunk 1010:0168; sites `0x1eea`,
    /// `0x1f41`, `0x1fa5`).
    fn create_palette_1010_0168(&mut self, logpal: Far) -> u16 {
        let _ = logpal;
        0
    }
    /// The compaction callback invoked through DGROUP `0x3be8`
    /// (`lcall [0x3be8]`, ONE dword arg, `or ax,dx` bool result — asm
    /// `0x046b-0x0478`).
    fn compact_proc(&mut self, target: Far, arg: u32) -> u32 {
        let _ = (target, arg);
        0
    }
    /// `FUN_10a8_054e(size)` — engine cell/table allocator (fixup
    /// 10a8:054e; site `0x1a49`); `size` is the sign-extended `n*4+8`.
    fn fun_10a8_054e(&mut self, size: i32) -> Far {
        let _ = size;
        NIL
    }
    /// `FUN_1000_480f(src, dst)` with CX = byte count (sites `0x1b2a`,
    /// `0x1d64`, `0x1e18`) — far struct copy; the model copies bytes
    /// through far memory and records the shape.
    fn fun_1000_480f(&mut self, src: Far, dst: Far, len: u16) {
        let _ = (src, dst, len);
    }
    /// `FUN_1000_32f7(a, b, c)` — three far args (site `0x14c6`).
    fn fun_1000_32f7(&mut self, a: Far, b: Far, c: Far) {
        let _ = (a, b, c);
    }
    /// `FUN_1000_15dc(p)` — byte probe (site `0x14d4`).
    fn fun_1000_15dc(&mut self, p: Far) -> u8 {
        let _ = p;
        0
    }
    /// `FUN_10c0_0e35(src, ss:dst)` — two far args, `dx:ax` result (sites
    /// `0x1507`, `0x1673`).
    fn fun_10c0_0e35(&mut self, src: Far, dst: Far) -> Far {
        let _ = (src, dst);
        NIL
    }
    /// `FUN_1000_337d(local, ds:0x3bfc, out)` — three far args, word result
    /// (site `0x151f`); the caller keeps going only when the result is 1.
    fn fun_1000_337d(&mut self, local: Far, template: Far, out: Far) -> u16 {
        let _ = (local, template, out);
        0
    }
    /// KERNEL import via thunk 1028:0001, 4-word shape `(0x10, 0, far)`
    /// (site `0x1682`).
    fn kernel_1028_0001_w3(&mut self, a: u16, b: u16, c: Far) {
        let _ = (a, b, c);
    }
    /// KERNEL import via thunk 1028:0001, 5-word shape `(0x10, 0, far, 0)`
    /// (site `0x16ae`).
    fn kernel_1028_0001_w4(&mut self, a: u16, b: u16, c: Far, d: u16) {
        let _ = (a, b, c, d);
    }
    /// `FUN_10a0_1a82(id, fourcc)` — resource load, `dx:ax` far result
    /// (site `0x161a`; the fourcc is a dword push, asm `0x1613`).
    fn fun_10a0_1a82(&mut self, id: u16, fourcc: u32) -> Far {
        let _ = (id, fourcc);
        NIL
    }
    /// `FUN_1100_05fc(p)` — one far arg, `dx:ax` passthrough (site
    /// `0x1624`).
    fn fun_1100_05fc(&mut self, p: Far) -> u32 {
        let _ = p;
        0
    }
    /// `FUN_1000_148f(dst, src, len)` — far block copy, 5 word pushes
    /// (site `0x18f8` inside `17a7`'s fast path).
    fn fun_1000_148f(&mut self, dst: Far, src: Far, len: u16) {
        let _ = (dst, src, len);
    }
    /// `FUN_1000_1410(dst, byte, len)` — far byte fill, 4 word pushes
    /// (site `0x1924` inside `17a7`'s fast path).
    fn fun_1000_1410(&mut self, dst: Far, byte: u16, len: u16) {
        let _ = (dst, byte, len);
    }
    /// `FUN_1098_04e1()` — no pushed args, far result (site `0x19cd`,
    /// inside `19ae`).
    fn fun_1098_04e1(&mut self) -> Far {
        NIL
    }
}

/// The seg-1120 services: the landed far-heap model plus the DGROUP scalars
/// and far memory the uncovered bodies touch.
pub struct Seg1120<E: Seg1120Env> {
    pub env: E,
    /// The landed seg-1120 far-heap model (slots, blocks, sentinel list,
    /// stats, next-fit cursor, unique ids).
    pub heap: FarHeap,
    /// DGROUP `0x3bf0`/`0x3402` — the GLOBALLOCK'd handle-table base
    /// (`FUN_1120_0000`); offset half 0, selector half the table selector.
    /// `NIL` = never initialized (`012f`'s `cmp dword,0` guard, asm
    /// `0x0141`).
    pub heap_base: Far,
    /// DGROUP `0x3be6`/`0x33f8` — the error word.
    pub error: u16,
    /// DGROUP `0x3be8`/`0x33fa` — compaction callback far pointer.
    pub compact: Far,
    /// DGROUP `0x3bec`/`0x33fe` — saved handle slot (`0ee0` parks it,
    /// clears on exit; `0436` reads it back).
    pub last_handle: Far,
    /// The DGROUP selector (pushed as the sentinel/string segment; decomp
    /// renders it `unaff_SS`).
    pub ds_sel: u16,
    /// Far memory (payload bytes: palette blocks, clut records, RLE
    /// streams, scratch locals). Unwritten bytes read 0.
    pub mem: BTreeMap<(u16, u16), u8>,
    /// Bump allocator for model scratch locals.
    scratch_next: u16,
}

impl<E: Seg1120Env> Seg1120<E> {
    /// The observable DGROUP effect of `FUN_1120_0000` (covered): table
    /// base locked at `far(sel, 0)`, walk end `0-8` wrapped (asm
    /// `0x002c-0x0039`), sentinel empty, stats zero.
    pub fn new(env: E, ds_sel: u16, table_sel: u16) -> Self {
        Seg1120 {
            env,
            heap: FarHeap::new(),
            heap_base: far(table_sel, 0),
            error: 0,
            compact: NIL,
            last_handle: NIL,
            ds_sel,
            mem: BTreeMap::new(),
            scratch_next: 0,
        }
    }

    // ---- far memory ----

    pub fn read8(&self, at: Far) -> u8 {
        self.mem.get(&(sel_of(at), off_of(at))).copied().unwrap_or(0)
    }
    pub fn read16(&self, at: Far) -> u16 {
        u16::from_le_bytes([self.read8(at), self.read8(at + 1)])
    }
    pub fn read32(&self, at: Far) -> u32 {
        u32::from_le_bytes([
            self.read8(at),
            self.read8(at + 1),
            self.read8(at + 2),
            self.read8(at + 3),
        ])
    }
    pub fn write8(&mut self, at: Far, v: u8) {
        self.mem.insert((sel_of(at), off_of(at)), v);
    }
    pub fn write16(&mut self, at: Far, v: u16) {
        let b = v.to_le_bytes();
        self.write8(at, b[0]);
        self.write8(at + 1, b[1]);
    }
    pub fn write32(&mut self, at: Far, v: u32) {
        let b = v.to_le_bytes();
        for (i, byte) in b.iter().enumerate() {
            self.write8(at + i as u32, *byte);
        }
    }
    /// Read `len` bytes (unwritten far bytes read 0).
    pub fn read_range(&self, at: Far, len: u16) -> Vec<u8> {
        (0..len).map(|i| self.read8(at + i as u32)).collect()
    }
    pub fn write_range(&mut self, at: Far, bytes: &[u8]) {
        for (i, b) in bytes.iter().enumerate() {
            self.write8(at + i as u32, *b);
        }
    }
    /// Allocate a zeroed model scratch local (ss-addressed in the binary).
    fn scratch(&mut self, len: u16) -> Far {
        let at = far(SCRATCH_SEL, self.scratch_next);
        self.scratch_next = self.scratch_next.wrapping_add(len);
        for i in 0..len {
            self.write8(at + i as u32, 0);
        }
        at
    }

    // ---- pointer laws ----

    /// User pointer of heap block `idx` (module header law).
    pub fn block_user_far(idx: usize) -> Far {
        far(BLOCK_SEL, (0x10 * (idx as u32 + 1)) as u16)
    }
    /// Inverse of [`Self::block_user_far`]: the heap block a USER pointer
    /// designates (offset `0x10*(idx+1)`).
    pub fn block_idx(ptr: Far) -> Option<usize> {
        if sel_of(ptr) != BLOCK_SEL || off_of(ptr) < 0x10 || off_of(ptr) % 0x10 != 0 {
            return None;
        }
        Some(off_of(ptr) as usize / 0x10 - 1)
    }
    /// The heap block a HEADER pointer (`user - 0x10`, offset `0x10*idx`)
    /// designates — block 0's header lives at offset 0 (`07aa`'s
    /// `ptr-0x10` probe, `0902`, `0951`).
    fn block_idx_from_header(header: Far) -> Option<usize> {
        if sel_of(header) != BLOCK_SEL || header == NIL || off_of(header) % 0x10 != 0 {
            return None;
        }
        Some(off_of(header) as usize / 0x10)
    }
    /// Read a slot's content (the far pointer stored at `*slot`): the ASM
    /// dereferences through the table; the model reads
    /// [`crate::heap::FarHeap::slots`].
    fn slot_content(&self, slot: Far) -> Far {
        match self.slot_idx(slot).and_then(|i| self.heap.slots[i].ptr) {
            Some(p) => Self::block_user_far(p),
            None => NIL,
        }
    }
    /// Handle-table slot far pointer (slot law in the module header).
    pub fn slot_far(&self, idx: usize) -> Far {
        far(sel_of(self.heap_base), idx as u16 * SLOT_STRIDE)
    }
    /// Slot index for a handle-table pointer: `None` when the table is not
    /// locked, the selector does not match (`070f`'s `cmp ax,dx`, asm
    /// `0x0731-0x0744`), or the offset is not a slot boundary (fault-guard:
    /// the binary would read past the table).
    pub fn slot_idx(&self, handle: Far) -> Option<usize> {
        if self.heap_base == NIL || sel_of(handle) != sel_of(self.heap_base) {
            return None;
        }
        let off = off_of(handle);
        if off % SLOT_STRIDE != 0 {
            return None;
        }
        let idx = (off / SLOT_STRIDE) as usize;
        if idx >= self.heap.slots.len() {
            return None;
        }
        Some(idx)
    }

    // ---- FUN_1120_0269 @ 1120:0269 (asm 0x0269-0x0283; hh16 :39471 /
    // unlock :39211) — set the error word (mov [0x3be6], ax, 0x027d).
    pub fn set_error_0269(&mut self, code: u16) {
        self.error = code;
    }
    // ---- FUN_1120_0284 @ 1120:0284 (asm 0x0284-0x029b; hh16 :39487 /
    // unlock :39227) — read the error word.
    pub fn get_error_0284(&self) -> u16 {
        self.error
    }
    // ---- FUN_1120_029c @ 1120:029c (asm 0x029c-0x02b3; hh16 :39502 /
    // unlock :39242) — byte-identical twin of 0284.
    pub fn get_error_029c(&self) -> u16 {
        self.error
    }
    // ---- FUN_1120_02b4 @ 1120:02b4 (asm 0x02b4-0x02ce; hh16 :39517 /
    // unlock :39257) — clear the error word (0x02c5).
    pub fn clear_error_02b4(&mut self) {
        self.error = 0;
    }
    // ---- FUN_1120_02cf @ 1120:02cf (asm 0x02cf-0x02ec; hh16 :39533 /
    // unlock :39273) — out-of-memory: set_error_0269(0xff94) (0x02e0).
    pub fn oom_02cf(&mut self) {
        self.set_error_0269(ERR_NO_MEM);
    }
    // ---- FUN_1120_03b3 (unemitted; asm 0x03b3-0x03cb) — clear-error
    // thunk (call 02b4, asm 0x03c5).
    pub fn clear_error_thunk_03b3(&mut self) {
        self.clear_error_02b4();
    }

    // ---- FUN_1120_01e3 (unemitted; asm 0x01e3-0x0268) — heap stats: walk
    // the table summing live-slot sizes into *count_out/*bytes_out (far
    // out-pointers at [bp+6]/[bp+0xa], asm 0x024c-0x025e).
    pub fn heap_stats_01e3(&mut self, count_out: Far, bytes_out: Far) {
        let mut count: u32 = 0; // [bp-0xa]
        let mut bytes: u32 = 0; // [bp-0xe]
        if self.heap_base != NIL {
            let mut cur = 0u16; // walk from the base offset 0
            while cur < table_end_off() {
                let i = (cur / SLOT_STRIDE) as usize;
                if self.heap.slots[i].ptr.is_some() {
                    count += 1; // inc dword [bp-0xa] (0x022b)
                    bytes = bytes.wrapping_add(self.heap.slots[i].size); // 0x0232
                }
                cur = cur.wrapping_add(SLOT_STRIDE);
            }
        }
        self.write32(count_out, count); // es:[bx] = eax (0x0253)
        self.write32(bytes_out, bytes); // es:[bx] = eax (0x025e)
    }

    // ---- FUN_1120_012f @ 1120:012f (asm 0x012f-0x01e2; hh16 :39436 /
    // unlock :39176) — teardown: free every live table slot, then
    // GLOBALHANDLE+GLOBALUNLOCK+GLOBALHANDLE+GLOBALFREE the table, then
    // free blocks off the sentinel until it reads {DS, 0x8da0}.
    pub fn teardown_012f(&mut self) {
        if self.heap_base != NIL {
            // slot walk (asm 0x0153-0x0184): *slot != -1 && != 0 → free
            let mut cur = 0u16;
            while cur < table_end_off() {
                let i = (cur / SLOT_STRIDE) as usize;
                if let Some(idx) = self.heap.slots[i].ptr {
                    self.free_0833(Self::block_user_far(idx)); // 0x0173
                }
                cur = cur.wrapping_add(SLOT_STRIDE);
            }
            // GLOBALHANDLE(sel) → GLOBALUNLOCK(h) → GLOBALHANDLE(sel) →
            // GLOBALFREE(h) (asm 0x0186-0x01a9)
            let sel = sel_of(self.heap_base);
            let h = self.env.global_handle_1018_0015(sel);
            self.env.global_unlock_1018_0013(h);
            let h = self.env.global_handle_1018_0015(sel);
            self.env.global_free_1018_0011(h);
            self.heap_base = NIL; // mov dword [0x3bf0], 0 (0x01ae)
        }
        // sentinel drain (asm 0x01b9-0x01da): while next != {DS, 0x8da0}
        // free(first block's user pointer)
        while let Some(first) = self.heap.head {
            let freed = self.free_0833(Self::block_user_far(first));
            debug_assert!(freed, "sentinel block already stamped");
        }
    }

    // ---- FUN_1120_0365 (unemitted; asm 0x0365-0x03b2) — find the table
    // slot whose content equals `ptr`; returns the slot far pointer (asm
    // 0x038e) or NIL.
    pub fn find_slot_0365(&self, ptr: Far) -> Far {
        if self.heap_base == NIL {
            return NIL;
        }
        let mut cur = 0u16;
        while cur < table_end_off() {
            let i = (cur / SLOT_STRIDE) as usize;
            // sentinel slots (-1 fill and 0c33's zeros) hold no block; the
            // binary's arg-0 match is unreachable (0f70 gates NIL)
            if let Some(p) = self.heap.slots[i].ptr {
                let content = Self::block_user_far(p);
                if content == ptr {
                    // cmp eax, [bp+6] (0x0388); return dx:ax = slot (0x038e)
                    return self.slot_far(i);
                }
            }
            cur = cur.wrapping_add(SLOT_STRIDE);
        }
        NIL
    }

    // ---- FUN_1120_03cc @ 1120:03cc (asm 0x03cc-0x03e7; hh16 :39579 /
    // unlock :39319) — GetFreeSpace(0), dx:ax passthrough.
    pub fn get_free_space_03cc(&mut self) -> u32 {
        self.env.get_free_space_1018_00a9() // push 0; lcall (0x03dd)
    }
    // ---- FUN_1120_03e8 (unemitted; asm 0x03e8-0x0403) — byte-identical
    // GetFreeSpace(0) twin (fixup site 0x03fc → 1018:00a9).
    pub fn get_free_space_03e8(&mut self) -> u32 {
        self.env.get_free_space_1018_00a9()
    }
    // ---- FUN_1120_147c (unemitted; asm 0x147c-0x1497) — GetFreeSpace-like
    // twin through KERNEL thunk 1028:0068 (fixup site 0x1490).
    pub fn kernel_get_free_147c(&mut self) -> u32 {
        self.env.kernel_1028_0068(0) // push 0; lcall (0x148d)
    }
    // ---- FUN_1120_0404 (unemitted; asm 0x0404-0x0418) — empty body.
    pub fn stub_0404(&mut self) {}
    // ---- FUN_1120_0fbc (unemitted; asm 0x0fbc-0x0fd0) — empty body.
    pub fn stub_0fbc(&mut self) {}

    // ---- FUN_1120_0419 @ 1120:0419 (asm 0x0419-0x0435; hh16 :39594 /
    // unlock :39334) — store the compaction callback (mov [0x3be8], eax).
    pub fn set_compact_0419(&mut self, f: Far) {
        self.compact = f;
    }
    // ---- FUN_1120_0436 (unemitted; asm 0x0436-0x0451) — read the saved
    // handle dword (mov dx,[0x3bee]; mov ax,[0x3bec], 0x0447).
    pub fn get_last_handle_0436(&self) -> Far {
        self.last_handle
    }
    // ---- FUN_1120_0452 @ 1120:0452 (asm 0x0452-0x0485; hh16 :39610 /
    // unlock :39350) — invoke the compaction callback with ONE dword arg;
    // bool. ASM CORRECTION: the decomp's `(0x1000, param_1)` pair and
    // CONCAT11 return are Ghidra noise (`or ax,dx`, 0x0476).
    pub fn compact_0452(&mut self, arg: u32) -> bool {
        if self.compact != NIL {
            let r = self.env.compact_proc(self.compact, arg);
            r != 0 // or ax,dx (0x0476)
        } else {
            false
        }
    }

    /// The covered `FUN_1120_0486` under the landed heap model (heap.rs
    /// abstracts the suballoc/GLOBALALLOC split, the 0452 retry loop and
    /// the 0x11111111/0x33333333 tag choice into TAG_SUBALLOC); returns
    /// the +0x10 user pointer (asm `add [bp-6], 0x10`, 0x05d0); failure →
    /// `02cf` (asm 0x054d) + NIL.
    fn malloc_via_0486(&mut self, size: u32) -> Far {
        match self.heap.malloc(size) {
            Some(idx) => Self::block_user_far(idx),
            None => {
                self.oom_02cf();
                NIL
            }
        }
    }
    // ---- FUN_1120_05e2 @ 1120:05e2 (asm 0x05e2-0x0605; hh16 :39746 /
    // unlock :39486) — malloc(size, 0, 0) (pushes (0, 0, size), asm
    // 0x05f3-0x05fc).
    pub fn malloc_05e2(&mut self, size: u32) -> Far {
        self.malloc_via_0486(size)
    }
    // ---- FUN_1120_0606 @ 1120:0606 (asm 0x0606-0x0629; hh16 :39761 /
    // unlock :39501) — malloc(size, 1, 0) (pushes (0, 1, size), asm
    // 0x0617-0x0620).
    pub fn malloc_0606(&mut self, size: u32) -> Far {
        self.malloc_via_0486(size)
    }
    // ---- FUN_1120_062a (unemitted; asm 0x062a-0x064d) — malloc(size, 0, 0)
    // duplicate of 05e2 (asm 0x063b-0x0644).
    pub fn malloc_062a(&mut self, size: u32) -> Far {
        self.malloc_via_0486(size)
    }
    // ---- FUN_1120_064e @ 1120:064e (asm 0x064e-0x0671; hh16 :39776 /
    // unlock :39515) — malloc(size, 1, 0) (asm 0x065f-0x0668).
    pub fn malloc_064e(&mut self, size: u32) -> Far {
        self.malloc_via_0486(size)
    }
    // ---- FUN_1120_0672 (unemitted; asm 0x0672-0x0695) — malloc(size, 0, 1)
    // — the own-GLOBALALLOC flag variant (pushes (1, 0, size), asm
    // 0x0683-0x068c).
    pub fn malloc_0672(&mut self, size: u32) -> Far {
        self.malloc_via_0486(size)
    }
    // ---- FUN_1120_0696 (unemitted; asm 0x0696-0x06b9) — malloc(size, 1, 1)
    // (pushes (1, 1, size), asm 0x06a7-0x06b0).
    pub fn malloc_0696(&mut self, size: u32) -> Far {
        self.malloc_via_0486(size)
    }

    // ---- FUN_1120_06ba @ 1120:06ba (asm 0x06ba-0x06ec; hh16 :39791 /
    // unlock :39530) — pointer gate: NIL → error 0xff91 + false; else
    // clear the error word + true.
    pub fn validate_ptr_06ba(&mut self, ptr: Far) -> bool {
        if ptr == NIL {
            self.set_error_0269(ERR_BAD_PTR); // push 0xff91 (0x06de)
            false
        } else {
            self.clear_error_02b4(); // call 02b4 (0x06d3)
            true
        }
    }
    // ---- FUN_1120_06ed @ 1120:06ed (asm 0x06ed-0x070e; hh16 :39810 /
    // unlock :39549) — thunk of 06ba.
    pub fn validate_ptr_06ed(&mut self, ptr: Far) -> bool {
        self.validate_ptr_06ba(ptr)
    }
    // ---- FUN_1120_070f @ 1120:070f (asm 0x070f-0x0751; hh16 :39825 /
    // unlock :39564) — 06ba gate + selector law: the pointer's selector
    // half must equal the table base selector. ASM CORRECTION: plain bool
    // (decomp CONCAT31 artifact; `mov al,1` 0x0746).
    pub fn validate_table_ptr_070f(&mut self, ptr: Far) -> bool {
        if !self.validate_ptr_06ba(ptr) {
            return false; // or al,al; je (0x072d)
        }
        sel_of(ptr) == sel_of(self.heap_base) // cmp ax, dx (0x0742)
    }
    // ---- FUN_1120_0752 @ 1120:0752 (asm 0x0752-0x07a9; hh16 :39848 /
    // unlock :39587) — 070f + slot-content law: *slot == -1 → 0xff91,
    // *slot == 0 → 0xff93, else true. Out-of-table slot: fault-guard
    // (the binary reads past the table).
    pub fn validate_handle_0752(&mut self, handle: Far) -> bool {
        if !self.validate_table_ptr_070f(handle) {
            return false; // or al,al; je (0x0770)
        }
        let Some(i) = self.slot_idx(handle) else {
            return false;
        };
        match self.heap.slots[i].ptr {
            // *slot == 0: the unemitted 0c33 cleared BOTH dwords
            None if self.heap.slots[i].size == 0 => {
                self.set_error_0269(ERR_BAD_HANDLE); // 0x0793
                false
            }
            // *slot == -1: the 0000 fill, or 0ddd disposed (size stale)
            None => {
                self.set_error_0269(ERR_BAD_PTR); // 0x077e
                false
            }
            Some(_) => true, // mov al,1 (0x079e)
        }
    }
    // ---- FUN_1120_07aa @ 1120:07aa (asm 0x07aa-0x0832; hh16 :39875 /
    // unlock :39614) — GLOBAL handle of a block pointer: 06ed gate; the
    // `ptr-0x10` header tag must be 0x11111111/0x22222222/0x33333333
    // (0x07d4-0x07f6) else 0xff91; then GLOBALHANDLE(selector half of the
    // header) — nonzero handle in AX (0x0816-0x081c), 0 → 0xff91.
    pub fn global_handle_of_07aa(&mut self, ptr: Far) -> u16 {
        if !self.validate_ptr_06ed(ptr) {
            return 0;
        }
        let header = ptr.wrapping_sub(0x10); // sub word [bp+6], 0x10 (0x07cd)
        let Some(idx) = Self::block_idx_from_header(header) else {
            self.set_error_0269(ERR_BAD_PTR);
            return 0;
        };
        let tag = self.heap.blocks[idx].tag;
        if tag != TAG_SUBALLOC && tag != TAG_REALLOC && tag != TAG_OWN {
            self.set_error_0269(ERR_BAD_PTR);
            return 0;
        }
        let h = self.env.global_handle_1018_0015(sel_of(header)); // 0x0812
        if h != 0 {
            h
        } else {
            self.set_error_0269(ERR_BAD_PTR); // 0x0823
            0
        }
    }

    /// The covered `FUN_1120_0833` keyed on the user pointer — the free
    /// this module's bodies call.
    pub fn free_0833(&mut self, ptr: Far) -> bool {
        match Self::block_idx(ptr) {
            Some(idx) => {
                if self.heap.blocks.get(idx).map(|b| b.tag) == Some(TAG_FREED) {
                    return false;
                }
                self.heap.free(idx)
            }
            None => false,
        }
    }

    // ---- FUN_1120_0902 (unemitted; asm 0x0902-0x0950) — raw block size:
    // 06ed gate, then header[+4] (asm 0x0937-0x093b), 0 on gate failure.
    pub fn block_size_0902(&mut self, ptr: Far) -> u32 {
        if !self.validate_ptr_06ed(ptr) {
            return 0;
        }
        let Some(idx) = Self::block_idx_from_header(ptr.wrapping_sub(0x10)) else {
            return 0;
        };
        self.heap.blocks[idx].size
    }

    /// The covered `FUN_1120_0951` keyed on raw user pointers (for the
    /// unemitted `0be8` caller): shrink-in-place for suballocated blocks
    /// (the binary's FUN_1000_4598 path, asm `0x0a79`), otherwise the
    /// slot-linked move via [`FarHeap::realloc`]. NIL (+ error set) on
    /// failure.
    fn realloc_0951(&mut self, ptr: Far, size: u32) -> Far {
        if !self.validate_ptr_06ed(ptr) {
            return NIL;
        }
        let Some(idx) = Self::block_idx_from_header(ptr.wrapping_sub(0x10)) else {
            self.set_error_0269(ERR_BAD_PTR);
            return NIL;
        };
        let Some(total) = size.checked_add(0x10) else {
            self.oom_02cf();
            return NIL;
        };
        if self.heap.blocks[idx].tag == TAG_SUBALLOC && total <= self.heap.blocks[idx].size {
            // in-place shrink: header[+4] = new total, stats adjust
            let old = self.heap.blocks[idx].size;
            self.heap.blocks[idx].size = total;
            self.heap.bytes = self.heap.bytes.wrapping_sub(old).wrapping_add(total);
            return ptr;
        }
        let slot = self.heap.slots.iter().position(|s| s.ptr == Some(idx));
        let Some(slot) = slot else {
            self.set_error_0269(ERR_BAD_PTR);
            return NIL;
        };
        match self.heap.realloc(slot, size) {
            Some(_) => Self::block_user_far(self.heap.slots[slot].ptr.unwrap()),
            None => {
                self.oom_02cf(); // asm 0x0b61
                NIL
            }
        }
    }

    // ---- FUN_1120_0be8 (unemitted; asm 0x0be8-0x0c32) — no-move realloc
    // check: `new = 0951(ptr, size)`; if the block moved, free the new
    // block and raise the out-of-memory error (asm 0x0c11-0x0c29). Void.
    pub fn realloc_check_0be8(&mut self, ptr: Far, size: u32) {
        let new = self.realloc_0951(ptr, size);
        if new != ptr {
            self.free_0833(new); // call 0833 (0x0c22)
            self.oom_02cf(); // call 02cf (0x0c29)
        }
    }

    /// The covered `FUN_1120_02ed` scan with the binary's error side
    /// effect: full table → `02cf` (asm 0x0356) + NIL.
    fn slot_scan_02ed(&mut self) -> Option<usize> {
        for step in 0..self.heap.slots.len() {
            let idx = (self.heap.cursor + step) % self.heap.slots.len();
            if self.heap.slots[idx].ptr.is_none() {
                self.heap.cursor = (idx + 1) % self.heap.slots.len();
                return Some(idx);
            }
        }
        self.oom_02cf();
        None
    }

    // ---- FUN_1120_0c33 (unemitted; asm 0x0c33-0x0c79) — claim a slot and
    // clear BOTH dwords to 0 (asm 0x0c59/0x0c64), returning the slot far
    // pointer (NIL when the scan failed, error word already 0xff94).
    pub fn alloc_cleared_slot_0c33(&mut self) -> Far {
        let Some(i) = self.slot_scan_02ed() else {
            return NIL;
        };
        self.heap.slots[i] = HandleSlot { ptr: None, size: 0 };
        self.slot_far(i)
    }
    // ---- FUN_1120_0cea (unemitted; asm 0x0cea-0x0d02) — thunk → 0c33
    // (call site 0x0cfc).
    pub fn alloc_cleared_slot_0cea(&mut self) -> Far {
        self.alloc_cleared_slot_0c33()
    }
    // ---- FUN_1120_0d47 (unemitted; asm 0x0d47-0x0d5f) — thunk → 0c33
    // (call site 0x0d59).
    pub fn alloc_cleared_slot_0d47(&mut self) -> Far {
        self.alloc_cleared_slot_0c33()
    }

    /// The covered `FUN_1120_0c7a` keyed on raw sizes — returns the SLOT
    /// far pointer, as the binary does (asm 0x0cdd: `mov dx,[bp-4];
    /// mov ax,[bp-6]` — the 02ed slot address); failure → `02cf` (asm
    /// 0x0b61 law inside the family) + NIL.
    fn alloc_handle_via_0c7a(&mut self, size: u32, _flag: u8) -> Far {
        if self.heap_base == NIL {
            // fault-guard: no table locked (0000 never ran)
            return NIL;
        }
        match self.heap.alloc_handle(size) {
            Some(i) => self.slot_far(i),
            None => {
                self.oom_02cf();
                NIL
            }
        }
    }
    // ---- FUN_1120_0d03 @ 1120:0d03 (asm 0x0d03-0x0d24; hh16 :40124 /
    // unlock :39864) — alloc-handle, flag 0 (pushes (0, size) → 0c7a,
    // asm 0x0d14-0x0d1b).
    pub fn alloc_handle_0d03(&mut self, size: u32) -> Far {
        self.alloc_handle_via_0c7a(size, 0)
    }
    // ---- FUN_1120_0d25 @ 1120:0d25 (asm 0x0d25-0x0d46; hh16 :40139 /
    // unlock :39879) — alloc-handle, flag 1 (asm 0x0d36-0x0d3d).
    pub fn alloc_handle_0d25(&mut self, size: u32) -> Far {
        self.alloc_handle_via_0c7a(size, 1)
    }
    // ---- FUN_1120_0d60 (unemitted; asm 0x0d60-0x0d81) — 0d03 duplicate
    // (asm 0x0d71-0x0d78).
    pub fn alloc_handle_0d60(&mut self, size: u32) -> Far {
        self.alloc_handle_0d03(size)
    }
    // ---- FUN_1120_0d82 (unemitted; asm 0x0d82-0x0da3) — 0d25 duplicate
    // (asm 0x0d93-0x0d9a).
    pub fn alloc_handle_0d82(&mut self, size: u32) -> Far {
        self.alloc_handle_0d25(size)
    }
    // ---- FUN_1120_0da4 @ 1120:0da4 (asm 0x0da4-0x0ddc; hh16 :40154 /
    // unlock :39894) — alloc-handle + copy the error word through the far
    // out-pointer (asm 0x0dc7-0x0dcd), returning the handle.
    pub fn alloc_handle_report_0da4(&mut self, size: u32, err_out: Far) -> Far {
        let h = self.alloc_handle_0d03(size); // call 0d03 (0x0dbb)
        self.write16(err_out, self.error); // mov es:[bx], [0x3be6] (0x0dcd)
        h
    }

    /// The covered `FUN_1120_0ddd` keyed on the slot far pointer, with
    /// 070f's gate; frees the block through the slot then stores -1 (the
    /// +4 size dword is left stale, as in the binary).
    pub fn dispose_handle_0ddd(&mut self, handle: Far) -> bool {
        if !self.validate_table_ptr_070f(handle) {
            return false;
        }
        let Some(i) = self.slot_idx(handle) else {
            return false;
        };
        if let Some(p) = self.heap.slots[i].ptr {
            let pf = Self::block_user_far(p);
            if pf != NIL {
                // *slot != -1 && != 0 → free (asm 0x0e0b area)
                self.free_0833(pf);
            }
        }
        self.heap.slots[i].ptr = None; // *slot = -1 (asm 0x0e1f)
        true
    }
    // ---- FUN_1120_162f @ 1120:162f (asm 0x162f-0x1651; hh16 :40541 /
    // unlock :40281) — dispose thunk → 0ddd (call site 0x1648).
    pub fn dispose_handle_162f(&mut self, handle: Far) -> bool {
        self.dispose_handle_0ddd(handle)
    }

    /// The covered `FUN_1120_0e33` keyed on the slot far pointer, 0752
    /// gate. Returns (ax, 0): the binary leaves DX inherited (no dx write);
    /// every live size fits 16 bits so the model pins dx = 0 (noted at the
    /// 1349 call site).
    pub fn size_of_0e33(&mut self, handle: Far) -> u32 {
        if !self.validate_handle_0752(handle) {
            return 0;
        }
        let Some(i) = self.slot_idx(handle) else {
            return 0;
        };
        self.heap.slots[i].size // mov ax, es:[bx+4]
    }

    /// The covered `FUN_1120_0e6c` keyed on the slot far pointer: park the
    /// slot in `last_handle` (asm 0x0ef5), 0752 gate, 0951 the block, and
    /// store {new ptr, size} only on success (the landed realloc keeps the
    /// slot untouched on failure, matching asm 0x0f4a `cmp [0x3be6], 0`);
    /// clear `last_handle` unconditionally (asm 0x0f63).
    pub fn realloc_handle_0e6c(&mut self, handle: Far, size: u32) {
        self.last_handle = handle;
        if self.validate_handle_0752(handle) {
            if let Some(i) = self.slot_idx(handle) {
                if self.heap.realloc(i, size).is_none() {
                    self.oom_02cf(); // 0951 failure path (asm 0x0b61)
                }
            }
        }
        self.last_handle = NIL;
    }

    // ---- FUN_1120_0ee0 (unemitted; asm 0x0ee0-0x0f6f) — set-handle-size:
    // park the slot in 0x3bec (0x0ef5), 070f gate, free the old block,
    // fresh 0486 malloc (0,0,size — asm 0x0f2f-0x0f3b), store {new ptr,
    // size-or-0} (asm 0x0f3e-0x0f5e), clear 0x3bec unconditionally.
    pub fn resize_handle_0ee0(&mut self, handle: Far, size: u32) {
        self.last_handle = handle;
        if self.validate_table_ptr_070f(handle) {
            let Some(i) = self.slot_idx(handle) else {
                self.last_handle = NIL;
                return;
            };
            let old = match self.heap.slots[i].ptr {
                Some(p) => Self::block_user_far(p),
                None => NIL,
            };
            if old != NIL {
                // *slot != -1 && != 0 → free (asm 0x0f0d-0x0f29)
                self.free_0833(old);
            }
            let new = self.malloc_via_0486(size);
            if let Some(slot) = self.slot_idx(handle) {
                self.heap.slots[slot] = HandleSlot {
                    ptr: Self::block_idx(new),
                    size: if new != NIL { size } else { 0 },
                };
            }
        }
        self.last_handle = NIL;
    }

    // ---- FUN_1120_0f70 (unemitted; asm 0x0f70-0x0fbb) — slot lookup:
    // find_slot_0365 (or NIL for a NIL pointer), then validate_table_ptr_
    // 070f whose BOOLEAN IS DISCARDED (no `or al,al` test — asm 0x0fa2-
    // 0x0fac: the call happens for the error-word side effect only);
    // returns the slot far pointer.
    pub fn slot_of_ptr_0f70(&mut self, ptr: Far) -> Far {
        let slot = if ptr != NIL { self.find_slot_0365(ptr) } else { NIL };
        let _ = self.validate_table_ptr_070f(slot);
        slot
    }

    // ---- FUN_1120_0fd1 @ 1120:0fd1 (asm 0x0fd1-0x0fe5; hh16 :40242 /
    // unlock :39982) — NDEBUG trace stub (stack check + retf).
    pub fn stub_0fd1(&mut self) {}
    // ---- FUN_1120_0ffb @ 1120:0ffb (asm 0x0ffb-0x100f; hh16 :40270 /
    // unlock :40010) — empty stub.
    pub fn stub_0ffb(&mut self) {}
    // ---- FUN_1120_1010 @ 1120:1010 (asm 0x1010-0x1026; hh16 :40284 /
    // unlock :40024) — returns AL = 0 (mov al,0, 0x1021).
    pub fn stub_false_1010(&mut self) -> bool {
        false
    }
    // ---- FUN_1120_1027 @ 1120:1027 (asm 0x1027-0x103b; hh16 :40298 /
    // unlock :40038) — empty stub.
    pub fn stub_1027(&mut self) {}
    // ---- FUN_1120_15a0 @ 1120:15a0 (asm 0x15a0-0x15b4; hh16 :40487 /
    // unlock :40227) — empty stub.
    pub fn stub_15a0(&mut self) {}
    // ---- FUN_1120_15b5 @ 1120:15b5 (asm 0x15b5-0x15d8; hh16 :40501 /
    // unlock :40241) — stub 15a0 then FATALAPPEXIT(ds:0x3c00, 0) (three
    // word pushes, asm 0x15ca-0x15d0; thunk 1018:0089).
    pub fn fatal_exit_15b5(&mut self) {
        self.stub_15a0(); // call 0x15a0 (0x15c7)
        self.env.fatal_app_exit_1018_0089(0x3c00, self.ds_sel, 0);
    }

    /// The covered `FUN_1120_103c` far memmove, `(src, dst, len)` order
    /// (module header law); payload copies go through far memory.
    fn far_copy_103c(&mut self, src: Far, dst: Far, len: u32) {
        if len == 0 {
            return;
        }
        let bytes = self.read_range(src, len as u16);
        self.write_range(dst, &bytes);
    }

    // ---- FUN_1120_1349 @ 1120:1349 (asm 0x1349-0x13d0; hh16 :40408 /
    // unlock :40148) — duplicate handle: size = 0e33(*holder) (dx pinned
    // 0 — see size_of_0e33), new = 0d03(size), 103c(old, new, size)
    // (asm 0x1391-0x13ad pushes old first → (src,dst)), *holder = new
    // slot (0x13ba); 0xff94 when the alloc failed (0x13c7).
    pub fn dup_handle_1349(&mut self, holder: Far) -> u16 {
        let h = self.read32(holder); // les bx,[bp+6]; *holder (0x135b)
        let size = self.size_of_0e33(h); // call 0e33 (0x1366)
        let new = self.alloc_handle_0d03(size); // call 0d03 (0x137e)
        if new == NIL {
            return 0xff94;
        }
        let old = self.slot_content(h); // **holder → old slot content (0x13a2)
        let dst = self.slot_content(new); // *new slot → new block user ptr
        self.far_copy_103c(old, dst, size);
        self.write32(holder, new);
        0 // xor ax,ax (0x13be)
    }
    // ---- FUN_1120_13d1 (unemitted; asm 0x13d1-0x142b) — new handle from
    // bytes: h = 0d03(size); *out_holder = h (written even on failure, asm
    // 0x13ed-0x13f4); on success 103c(src, *h, size); 0xff94 on failure.
    pub fn new_handle_from_13d1(&mut self, src: Far, out_holder: Far, size: u32) -> u16 {
        let h = self.alloc_handle_0d03(size); // call 0d03 (0x13e7)
        self.write32(out_holder, h); // es:[bx+2],dx / es:[bx],ax (0x13f0)
        if h != NIL {
            let block = self.slot_content(h); // *h = block user ptr (0x1408)
            self.far_copy_103c(src, block, size); // 0x1419
            0
        } else {
            0xff94 // 0x1425
        }
    }
    // ---- FUN_1120_142c (unemitted; asm 0x142c-0x147a) — realloc+copy:
    // 0e6c(handle, size), si = error word (call 029c, asm 0x1450); when it
    // stayed 0, 103c(src, *handle, size); returns the error word.
    pub fn realloc_copy_142c(&mut self, src: Far, handle: Far, size: u32) -> u16 {
        self.realloc_handle_0e6c(handle, size); // call 0e6c (0x1449)
        let err = self.get_error_029c();
        if err == 0 {
            let block = self.slot_content(handle); // *handle (0x145d)
            self.far_copy_103c(src, block, size); // 0x146e
        }
        err // mov ax, si (0x1474)
    }

    // ---- FUN_1120_1498 @ 1120:1498 (asm 0x1498-0x14e7; hh16 :40442 /
    // unlock :40182) — probe byte: FUN_1000_32f7(src, ds:0x3bf8, dst+1)
    // then FUN_1000_15dc(dst+1) → *dst. ASM CORRECTION: the decomp lost
    // the arg split (asm 0x14aa-0x14de).
    pub fn probe_byte_1498(&mut self, src: Far, dst: Far) {
        let dst1 = far(sel_of(dst), off_of(dst).wrapping_add(1)); // inc dx (0x14b0)
        self.env.fun_1000_32f7(src, far(self.ds_sel, 0x3bf8), dst1); // 0x14c6
        let b = self.env.fun_1000_15dc(dst1); // 0x14d4
        self.write8(dst, b); // mov es:[bx], al (0x14de)
    }
    // ---- FUN_1120_14e8 (unemitted; asm 0x14e8-0x153c) — format scan:
    // FUN_10c0_0e35(arg, ss:local0x100) (dx:ax unused), then
    // FUN_1000_337d(local, ds:0x3bfc, out); when the result != 1 the out
    // dword is cleared (asm 0x1526-0x152e).
    pub fn format_scan_14e8(&mut self, arg: Far, out: Far) {
        let local = self.scratch(0x100); // lea ax,[bp-0x102] (0x14fb)
        let _ = self.env.fun_10c0_0e35(arg, local); // 0x1507
        let r = self.env.fun_1000_337d(local, far(self.ds_sel, 0x3bfc), out); // 0x151f
        if r != 1 {
            self.write32(out, 0); // mov dword es:[bx], 0 (0x152e)
        }
    }

    // ---- FUN_1120_15ff (unemitted; asm 0x15ff-0x162e) — clut load:
    // FUN_10a0_1a82(id, "clut") then FUN_1100_05fc(result); returns the
    // dx:ax passthrough of the second call.
    pub fn load_clut_15ff(&mut self, id: u16) -> u32 {
        let p = self.env.fun_10a0_1a82(id, FOURCC_CLUT); // 0x161a
        self.env.fun_1100_05fc(p) // 0x1624
    }

    // ---- FUN_1120_1652 (unemitted; asm 0x1652-0x1690) — render thunk:
    // FUN_10c0_0e35(arg, ss:local0x100) → dx:ax, KERNEL 1028:0001
    // (0x10, 0, result), stub 15a0. Void.
    pub fn render_thunk_1652(&mut self, arg: Far) {
        let local = self.scratch(0x100); // 0x166b
        let res = self.env.fun_10c0_0e35(arg, local); // 0x1673
        self.env.kernel_1028_0001_w3(0x10, 0, res); // 0x1682
        self.stub_15a0(); // call 0x15a0 (0x1687)
    }
    // ---- FUN_1120_1691 (unemitted; asm 0x1691-0x16b9) — KERNEL 1028:0001
    // (0x10, 0, ds:0x3c0c, 0) then stub 15a0. Void.
    pub fn kernel_msg_1691(&mut self) {
        self.env.kernel_1028_0001_w4(0x10, 0, far(self.ds_sel, 0x3c0c), 0); // 0x16ae
        self.stub_15a0(); // 0x16b3
    }

    // ---- FUN_1120_16ba (unemitted; asm 0x16ba-0x17a6) — PackBits decode
    // (source-budgeted): *a_ctl/*b_ctl are far cursors; per signed count
    // byte n: n >= 0 → copy n+1 literal bytes, n < 0 → repeat the next
    // byte 1-n times; consume until the budget runs out; write the updated
    // cursors back (asm 0x1789-0x179b).
    pub fn packbits_decode_16ba(&mut self, a_ctl: Far, b_ctl: Far, budget: u16) {
        let mut a = self.read32(a_ctl); // 0x16d3
        let mut b = self.read32(b_ctl); // 0x16de
        let mut left = budget as i32; // si (0x16cd)
        while left > 0 {
            // or si,si; jg (0x1783)
            let n = self.read8(a) as i8 as i32; // cwde (0x16ec-0x16ef)
            a = far_add(a, 1); // huge-carry step (0x16f4-0x1700)
            if n >= 0 {
                left -= n + 1; // sub si, ax (0x170a)
                let mut k = n;
                while k >= 0 {
                    // 0x173c-0x1741
                    let byte = self.read8(a);
                    self.write8(b, byte);
                    a = far_add(a, 1);
                    b = far_add(b, 1);
                    k -= 1;
                }
            } else {
                left -= 1 - n; // 0x1748
                let byte = self.read8(a);
                let mut k = n;
                while k <= 0 {
                    // 0x176b-0x1770
                    self.write8(b, byte);
                    b = far_add(b, 1);
                    k += 1;
                }
                a = far_add(a, 1); // consume the run byte (0x1774)
            }
        }
        self.write32(a_ctl, a); // 0x178c
        self.write32(b_ctl, b); // 0x1794
    }

    // ---- FUN_1120_17a7 (unemitted; asm 0x17a7-0x19ad) — PackBits decode
    // output-counted: decodes exactly `n` output bytes; when both cursors'
    // 64K remainders fit `max = n + (n+0x7e)/0x7f` and `n` (asm 0x17d4-
    // 0x180f) the run bodies go through FUN_1000_148f (far copy) /
    // FUN_1000_1410 (far fill), else byte-by-byte inline; a final offset of
    // exactly 0 bumps the selector by 0x8000 (huge law, asm 0x1943-0x198c);
    // cursors written back.
    pub fn packbits_decode_17a7(&mut self, a_ctl: Far, b_ctl: Far, n: u16) {
        let a0 = self.read32(a_ctl); // 0x17be
        let b0 = self.read32(b_ctl); // 0x17c9
        let max: i64 = n as i64 + (n as i64 + 0x7e) / 0x7f; // 0x17d4-0x17dd
        let fast = (0x1_0000i64 - off_of(a0) as i64 >= max)
            && (0x1_0000i64 - off_of(b0) as i64 >= n as i64); // 0x17f0-0x180f
        let mut a = a0;
        let mut b = b0;
        let mut left = n as i32; // di
        while left > 0 {
            let cnt = self.read8(a) as i8 as i32;
            a = far_add(a, 1);
            if cnt >= 0 {
                left -= cnt + 1;
                let len = (cnt + 1) as u16;
                if fast {
                    let bytes = self.read_range(a, len);
                    self.env.fun_1000_148f(b, a, len); // 0x18f8
                    self.write_range(b, &bytes);
                } else {
                    for i in 0..len {
                        self.write8(b + i as u32, self.read8(a + i as u32));
                    }
                }
                a = far_add(a, len as i32);
                b = far_add(b, len as i32);
            } else {
                left -= 1 - cnt;
                let len = (1 - cnt) as u16;
                let byte = self.read8(a);
                a = far_add(a, 1); // 0x1884
                if fast {
                    self.env.fun_1000_1410(b, byte as u16, len); // 0x1924
                }
                for i in 0..len {
                    self.write8(b + i as u32, byte);
                }
                b = far_add(b, len as i32);
            }
        }
        // huge-law normalization of the returned cursors (0x1943-0x198c):
        // a final offset of exactly 0 bumps the selector by 0x8000
        if fast {
            if off_of(b) == 0 {
                b = far(sel_of(b).wrapping_add(0x8000), 0);
            }
            if off_of(a) == 0 {
                a = far(sel_of(a).wrapping_add(0x8000), 0);
            }
        }
        self.write32(a_ctl, a); // 0x1992
        self.write32(b_ctl, b); // 0x199d
    }

    // ---- FUN_1120_19ae (unemitted; asm 0x19ae-0x1a22) — row unpack:
    // probe = FUN_1098_04e1() (recorded; pushed ahead of each 17a7 call as
    // callee-invisible spill, asm 0x19e4-0x19e7); [bp+6] is the PACK
    // STREAM cursor holder (persistently advanced by 17a7 across rows —
    // asm 0x19c5 seeds [bp-6] from [bp+0xa], the per-row DESTINATION base,
    // and 0x19fc advances it by `width`), so each of `rows` rows decodes
    // `width` bytes from the stream into dst_base + row*width.
    pub fn unpack_rows_19ae(&mut self, stream_ctl: Far, dst_base: Far, rows: u16, width: u16) {
        let probe = self.env.fun_1098_04e1(); // 0x19cd
        let mut row = dst_base;
        for _ in 0..rows {
            let row_local = self.scratch(4); // the rebuilt [bp+0xa] local
            self.write32(row_local, row);
            let _ = probe;
            self.packbits_decode_17a7(stream_ctl, row_local, width);
            row = far_add(row, width as i16 as i32); // 0x19fc
        }
    }

    // ---- FUN_1120_1a24 @ 1120:1a24 (asm 0x1a24-0x1a79; hh16 :40556 /
    // unlock :40296) — palette-block alloc: FUN_10a8_054e(movsx(n)*4+8)
    // (asm 0x1a3a-0x1a48); on success {+0: 0x0300, +2: n}; returns the
    // block far pointer. ASM CORRECTION: sign-extend n (decomp hid it).
    pub fn palette_alloc_1a24(&mut self, n: u16) -> Far {
        let size = (n as i16 as i32) * 4 + 8;
        let block = self.env.fun_10a8_054e(size); // 0x1a49
        if block != NIL {
            self.write16(block, 0x300); // word 0x0300 (0x1a60)
            self.write16(block + 2, n); // +2 = si (0x1a68)
        }
        block
    }
    // ---- FUN_1120_1a7a @ 1120:1a7a (asm 0x1a7a-0x1a9c; hh16 :40577 /
    // unlock :40317) — free thunk → 0833 (call site 0x1a93).
    pub fn free_1a7a(&mut self, ptr: Far) {
        self.free_0833(ptr);
    }
    // ---- FUN_1120_1a9d @ 1120:1a9d (asm 0x1a9d-0x1aec; hh16 :40592 /
    // unlock :40332) — palette entry pack: {w0>>8, w1>>8, w2>>8, flags}
    // (asm 0x1aae-0x1ae5).
    pub fn pack_entry_1a9d(&mut self, src: Far, flags: u8, dst: Far) {
        for i in 0..3u32 {
            let w = self.read16(src + i * 2);
            self.write8(dst + i, (w >> 8) as u8); // shr ax,8 (0x1ab4)
        }
        self.write8(dst + 3, flags); // mov al,[bp+0xa] (0x1ae2)
    }
    // ---- FUN_1120_1aed (unemitted; asm 0x1aed-0x1b61) — clut → palette
    // entries: for each of pal->count entries copy 6 bytes from
    // clut_base + 8i + 0xa (FUN_1000_480f with CX=6, asm 0x1b2a) and pack
    // them with flags 0 into pal+4+4i (asm 0x1b3b-0x1b4f).
    pub fn clut_to_palette_1aed(&mut self, pal: Far, clut_ctl: Far) {
        let count = self.read16(pal + 2); // di (0x1b04)
        let base = self.read32(clut_ctl); // {off, seg} pair (0x1b14)
        for i in 0..count {
            let src = far(sel_of(base), off_of(base).wrapping_add(i * 8 + 0xa));
            let local6 = self.scratch(6); // lea ax,[bp-0xc] (0x1b0c)
            self.env.fun_1000_480f(src, local6, 6); // cx = 6 (0x1b29)
            let bytes = self.read_range(src, 6); // the copy's observable effect
            self.write_range(local6, &bytes);
            let local4 = self.scratch(4); // lea ax,[bp-6] (0x1b2f)
            self.pack_entry_1a9d(local6, 0, local4); // flags 0 (0x1b33)
            let entry = self.read32(local4);
            self.write32(pal + 4 + i as u32 * 4, entry); // 0x1b4f
        }
    }
    // ---- FUN_1120_1b62 @ 1120:1b62 (asm 0x1b62-0x1bad; hh16 :40616 /
    // unlock :40356) — init entries: pal->count dwords of 0x04000000
    // ({0,0,0,flags=4}) at pal+4 (asm 0x1b74-0x1b9d).
    pub fn palette_init_1b62(&mut self, pal: Far) {
        let count = self.read16(pal + 2); // mov cx, es:[bx+2] (0x1b77)
        for i in 0..count {
            self.write32(pal + 4 + i as u32 * 4, 0x0400_0000);
        }
    }
    // ---- FUN_1120_1bae @ 1120:1bae (asm 0x1bae-0x1bfa; hh16 :40638 /
    // unlock :40378) — system palette read: GetDC(0), GetSystemPalette
    // Entries(hdc, 0, pal->count, pal+4) [PASCAL order, asm 0x1bcf-0x1be3],
    // ReleaseDC(0, hdc); returns the CONSTANT 2 (asm 0x1bca).
    pub fn read_system_palette_1bae(&mut self, pal: Far) -> u16 {
        let hdc = self.env.get_dc_1028_0042(0); // 0x1bc4
        let count = self.read16(pal + 2);
        let entries = far(sel_of(pal), off_of(pal).wrapping_add(4));
        let _ = self.env.get_system_palette_entries_1010_0177(hdc, 0, count, entries); // 0x1be4
        self.env.release_dc_1028_0044(0, hdc); // 0x1bec
        2 // mov ax,[bp-4], [bp-4] preset 2 (0x1bf0)
    }
    // ---- FUN_1120_1bfb (unemitted; asm 0x1bfb-0x1c4c) — palette from cel
    // clut: count = (*clut_ctl)->[+6] + 1 (asm 0x1c0d-0x1c18); block =
    // 1a24(count); on success clut_to_palette_1aed(block, clut_ctl)
    // (0x1c3a); returns the block.
    pub fn palette_from_clut_1bfb(&mut self, clut_ctl: Far) -> Far {
        let base = self.read32(clut_ctl); // les bx, es:[bx] (0x1c10)
        let count = self.read16(base + 6).wrapping_add(1);
        let block = self.palette_alloc_1a24(count); // 0x1c1a
        if block != NIL {
            self.clut_to_palette_1aed(block, clut_ctl);
        }
        block
    }
    // ---- FUN_1120_1c4d @ 1120:1c4d (asm 0x1c4d-0x1c8f; hh16 :40662 /
    // unlock :40402) — alloc + init: 1a24(n) (push [bp+6], 0x1c5f) then
    // 1b62(block) (0x1c7d). ASM CORRECTION: the word arg IS forwarded
    // (decomp body dropped it).
    pub fn palette_new_1c4d(&mut self, n: u16) -> Far {
        let block = self.palette_alloc_1a24(n);
        if block != NIL {
            self.palette_init_1b62(block);
        }
        block
    }
    // ---- FUN_1120_1c90 @ 1120:1c90 (asm 0x1c90-0x1cd8; hh16 :40682 /
    // unlock :40422) — 256-entry system palette snapshot: 1a24(0x100
    // CONSTANT — asm 0x1ca2), 1bae(block) → *out (0x1cc9), return the
    // block.
    pub fn snapshot_palette_1c90(&mut self, out: Far) -> Far {
        let block = self.palette_alloc_1a24(0x100);
        if block != NIL {
            let n = self.read_system_palette_1bae(block); // 0x1cc0
            self.write16(out, n);
        }
        block
    }
    // ---- FUN_1120_1cd9 @ 1120:1cd9 (asm 0x1cd9-0x1eb6; hh16 :40704 /
    // unlock :40444) — build a 256-entry palette from a clut with the
    // system-split law: count = (*clut_ctl)->[+6]+1; block = 1a24(0x100);
    // split = 1bae(block)/2 — 1bae returns the CONSTANT 2 (asm 0x1bca), so
    // the split is always 1 (asm 0x1d2b/0x1dbe divide the saved return);
    // mode != 0 → copy count entries (clamped to 0x100) with flag
    // (j < split ? 0 : j < 0x100-split ? 4 : 0) (asm 0x1d13-0x1dab); mode
    // == 0 → clear the flag of entry 0, copy count entries (clamped to
    // 0x100-split) with flag 4, flag 4 up to 0x100-split, flag 0 to 0x100
    // (asm 0x1dae-0x1e84); identity index mapping through `mapping` when
    // non-NIL (asm 0x1e94-0x1ea3).
    pub fn palette_from_clut_split_1cd9(&mut self, clut_ctl: Far, mode: u8, mapping: Far) -> Far {
        let base = self.read32(clut_ctl); // les bx,[bp+6]; les bx,es:[bx]
        let mut count = self.read16(base + 6).wrapping_add(1); // si (0x1cf3)
        let block = self.palette_alloc_1a24(0x100); // push 0x100 (0x1cfa)
        if block == NIL {
            return NIL;
        }
        let entries = far(sel_of(base), off_of(base).wrapping_add(0xa));
        if mode != 0 {
            let u = self.read_system_palette_1bae(block) as i32; // 0x1d22
            let split = u / 2; // cdq; sub; sar 1 (0x1d2b)
            if count > 0x100 {
                count = 0x100; // 0x1d35
            }
            for j in 0..count {
                let src = far(sel_of(entries), off_of(entries).wrapping_add(j * 8));
                let local6 = self.scratch(6);
                self.env.fun_1000_480f(src, local6, 6); // 0x1d63
                let bytes = self.read_range(src, 6);
                self.write_range(local6, &bytes);
                let flag: u8 = if (j as i32) < split {
                    0 // jl 0x1d7c
                } else if 0x100 - split > j as i32 {
                    4 // jg 0x1d80
                } else {
                    0
                };
                let local4 = self.scratch(4);
                self.pack_entry_1a9d(local6, flag, local4); // 0x1d89
                let entry = self.read32(local4);
                self.write32(block + 4 + j as u32 * 4, entry); // 0x1d9e
            }
        } else {
            let u = self.read_system_palette_1bae(block) as i32; // 0x1db5
            let split = u / 2; // 0x1dbe
            for j in 0..split {
                self.write8(block + 7 + j as u32 * 4, 0); // flags 0 (0x1dda)
            }
            if 0x100 - split < count as i32 {
                count = (0x100 - split) as u16; // 0x1de7-0x1df5
            }
            for j in 0..count {
                let src = far(sel_of(entries), off_of(entries).wrapping_add(j * 8));
                let local6 = self.scratch(6);
                self.env.fun_1000_480f(src, local6, 6); // 0x1e18
                let bytes = self.read_range(src, 6);
                self.write_range(local6, &bytes);
                let local4 = self.scratch(4);
                self.pack_entry_1a9d(local6, 4, local4); // flag 4 (0x1e21)
                let entry = self.read32(local4);
                self.write32(block + 4 + j as u32 * 4, entry); // 0x1e3e
            }
            let mut j = count as i32;
            while 0x100 - split > j {
                self.write8(block + 7 + j as u32 * 4, 4); // flags 4 (0x1e58)
                j += 1;
            }
            while j < 0x100 {
                self.write8(block + 7 + j as u32 * 4, 0); // flags 0 (0x1e77)
                j += 1;
            }
        }
        if mapping != NIL {
            for j in 0..count {
                self.write8(mapping + j as u32, j as u8); // identity map
            }
        }
        block
    }
    // ---- FUN_1120_1eb7 (unemitted; asm 0x1eb7-0x1f10) — HPALETTE from a
    // cel clut: block = 1bfb(clut_ctl) (0x1ed0); CreatePalette(block)
    // (0x1ee9); free block (0x1ef8); return the handle (AX saved before
    // the free — decomp `return in_DX` artifact); 0 when the build failed.
    pub fn hpalette_from_clut_1eb7(&mut self, clut_ctl: Far) -> u16 {
        let block = self.palette_from_clut_1bfb(clut_ctl);
        if block == NIL {
            return 0;
        }
        let hpal = self.env.create_palette_1010_0168(block);
        self.free_1a7a(block);
        hpal
    }
    // ---- FUN_1120_1f11 @ 1120:1f11 (asm 0x1f11-0x1f67; hh16 :40801 /
    // unlock :40541) — HPALETTE from a plain palette: 1c4d(n) (word arg
    // forwarded, 0x1f23), CreatePalette (0x1f40), free (0x1f4e), return
    // the handle.
    pub fn hpalette_new_1f11(&mut self, n: u16) -> u16 {
        let block = self.palette_new_1c4d(n);
        if block == NIL {
            return 0;
        }
        let hpal = self.env.create_palette_1010_0168(block);
        self.free_1a7a(block);
        hpal
    }
    // ---- FUN_1120_1f68 @ 1120:1f68 (asm 0x1f68-0x1fcb; hh16 :40823 /
    // unlock :40563) — HPALETTE from a clut with the split law:
    // 1cd9(clut_ctl, mode, mapping) (0x1f8b; ASM CORRECTION: three logical
    // args — (far, byte, far); the decomp split the dwords into five
    // words), CreatePalette (0x1fa4), free (0x1fb3), return the handle.
    pub fn hpalette_from_clut_split_1f68(&mut self, clut_ctl: Far, mode: u8, mapping: Far) -> u16 {
        let block = self.palette_from_clut_split_1cd9(clut_ctl, mode, mapping);
        if block == NIL {
            return 0;
        }
        let hpal = self.env.create_palette_1010_0168(block);
        self.free_1a7a(block);
        hpal
    }
}

/// The table walk end: `FUN_1120_0000` stores `base_off - 8` (asm `0x0036`:
/// `iVar2 + -8`); with the base at offset 0 the Borland 16-bit wrap yields
/// `0xfff8` = 8191 slots.
const fn table_end_off() -> u16 {
    0xfff8
}

#[cfg(test)]
mod tests {
    use super::*;

    const DS: u16 = 0x0d50;
    const TBL: u16 = 0x2001;

    /// Recording env: every override appends to `calls` and returns
    /// programmable values, so fixtures pin exact call sequences AND
    /// computed values.
    #[derive(Default)]
    struct Rec {
        calls: Vec<&'static str>,
        sels: Vec<u16>,
        global_handle: u16,
        free_space: u32,
        gspc: u16,
        create_palette: u16,
        cell_block: Option<Far>,
        probe_15dc: u8,
        scan_337d: u16,
        fmt_0e35: Far,
        kernel_free: u32,
        compact_target: Far,
        last_pal: Option<Far>,
        last_size: Option<i32>,
        last_copy: Option<(Far, Far, u16)>,
        last_gspc: Option<(u16, u16, u16, Far)>,
        last_32f7: Option<(Far, Far)>,
        last_w3: Option<(u16, u16, Far)>,
        last_148f_len: Option<u16>,
        last_1410: Option<(u16, u16)>,
    }
    impl Seg1120Env for Rec {
        fn global_handle_1018_0015(&mut self, sel: u16) -> u16 {
            self.calls.push("global_handle");
            self.sels.push(sel);
            self.global_handle
        }
        fn global_unlock_1018_0013(&mut self, h: u16) {
            self.calls.push("global_unlock");
            assert_eq!(h, self.global_handle);
        }
        fn global_free_1018_0011(&mut self, h: u16) {
            self.calls.push("global_free");
            assert_eq!(h, self.global_handle);
        }
        fn get_free_space_1018_00a9(&mut self) -> u32 {
            self.calls.push("get_free_space");
            self.free_space
        }
        fn fatal_app_exit_1018_0089(&mut self, msg_off: u16, msg_seg: u16, code: u16) {
            self.calls.push("fatal_app_exit");
            assert_eq!((msg_off, code), (0x3c00, 0), "15b5 pushes (0x3c00, ds, 0)");
            assert_eq!(msg_seg, DS);
        }
        fn kernel_1028_0068(&mut self, arg: u16) -> u32 {
            self.calls.push("kernel_0068");
            assert_eq!(arg, 0);
            self.kernel_free
        }
        fn get_dc_1028_0042(&mut self, r: u16) -> u16 {
            self.calls.push("get_dc");
            assert_eq!(r, 0);
            0x1111
        }
        fn release_dc_1028_0044(&mut self, hwnd: u16, hdc: u16) {
            self.calls.push("release_dc");
            assert_eq!((hwnd, hdc), (0, 0x1111));
        }
        fn get_system_palette_entries_1010_0177(
            &mut self,
            hdc: u16,
            start: u16,
            count: u16,
            entries: Far,
        ) -> u16 {
            self.calls.push("get_system_palette_entries");
            self.last_gspc = Some((hdc, start, count, entries));
            self.gspc
        }
        fn create_palette_1010_0168(&mut self, logpal: Far) -> u16 {
            self.calls.push("create_palette");
            self.last_pal = Some(logpal);
            self.create_palette
        }
        fn compact_proc(&mut self, target: Far, arg: u32) -> u32 {
            self.calls.push("compact");
            assert_eq!(target, self.compact_target);
            arg.wrapping_mul(2)
        }
        fn fun_10a8_054e(&mut self, size: i32) -> Far {
            self.calls.push("alloc_054e");
            self.last_size = Some(size);
            self.cell_block.unwrap_or(NIL)
        }
        fn fun_1000_480f(&mut self, src: Far, dst: Far, len: u16) {
            self.calls.push("copy_480f");
            self.last_copy = Some((src, dst, len));
        }
        fn fun_1000_32f7(&mut self, a: Far, _b: Far, c: Far) {
            self.calls.push("call_32f7");
            self.last_32f7 = Some((a, c));
        }
        fn fun_1000_15dc(&mut self, _p: Far) -> u8 {
            self.calls.push("probe_15dc");
            self.probe_15dc
        }
        fn fun_10c0_0e35(&mut self, _src: Far, _dst: Far) -> Far {
            self.calls.push("fmt_0e35");
            self.fmt_0e35
        }
        fn fun_1000_337d(&mut self, _l: Far, _t: Far, _o: Far) -> u16 {
            self.calls.push("scan_337d");
            self.scan_337d
        }
        fn kernel_1028_0001_w3(&mut self, a: u16, b: u16, c: Far) {
            self.calls.push("kernel_w3");
            self.last_w3 = Some((a, b, c));
        }
        fn kernel_1028_0001_w4(&mut self, a: u16, b: u16, c: Far, d: u16) {
            self.calls.push("kernel_w4");
            assert_eq!((a, b, d), (0x10, 0, 0));
            assert_eq!(c, far(DS, 0x3c0c), "1691 passes ds:0x3c0c");
        }
        fn fun_10a0_1a82(&mut self, id: u16, fourcc: u32) -> Far {
            self.calls.push("load_clut");
            assert_eq!(fourcc, FOURCC_CLUT, "15ff pushes the clut fourcc");
            far(0x4001, id.wrapping_mul(2))
        }
        fn fun_1100_05fc(&mut self, p: Far) -> u32 {
            self.calls.push("post_1100");
            p as u32
        }
        fn fun_1000_148f(&mut self, _dst: Far, _src: Far, len: u16) {
            self.calls.push("copy_148f");
            self.last_148f_len = Some(len);
        }
        fn fun_1000_1410(&mut self, _dst: Far, byte: u16, len: u16) {
            self.calls.push("fill_1410");
            self.last_1410 = Some((byte, len));
        }
        fn fun_1098_04e1(&mut self) -> Far {
            self.calls.push("probe_04e1");
            far(0x5001, 0x40)
        }
    }

    fn svc(env: Rec) -> Seg1120<Rec> {
        Seg1120::new(env, DS, TBL)
    }

    // ---- error word family ----

    #[test]
    fn error_word_set_get_clear_roundtrip() {
        let mut s = svc(Rec::default());
        s.set_error_0269(0x1234); // mov [0x3be6], ax
        assert_eq!(s.get_error_0284(), 0x1234);
        assert_eq!(s.get_error_029c(), 0x1234, "029c is a byte-identical twin");
        s.clear_error_02b4();
        assert_eq!(s.get_error_0284(), 0);
        s.oom_02cf();
        assert_eq!(s.error, ERR_NO_MEM, "02cf pushes 0xff94 through 0269");
        s.clear_error_thunk_03b3();
        assert_eq!(s.error, 0, "03b3 is a 02b4 thunk");
    }

    // ---- pointer gates ----

    #[test]
    fn validate_ptr_gate_sets_ff91_only_on_nil() {
        let mut s = svc(Rec::default());
        assert!(!s.validate_ptr_06ba(NIL));
        assert_eq!(s.error, ERR_BAD_PTR);
        assert!(s.validate_ptr_06ed(far(1, 2)), "06ed is a 06ba thunk");
        assert_eq!(s.error, 0, "success path clears the error word first");
    }

    #[test]
    fn table_ptr_law_requires_the_table_selector() {
        let mut s = svc(Rec::default());
        assert!(s.validate_table_ptr_070f(s.slot_far(3)), "table selector matches");
        assert!(!s.validate_table_ptr_070f(far(TBL + 8, 0)), "foreign selector");
        assert!(!s.validate_table_ptr_070f(NIL), "06ba gate first");
        assert_eq!(s.error, ERR_BAD_PTR);
    }

    #[test]
    fn handle_law_distinguishes_minus1_from_zeroed_slots() {
        let mut s = svc(Rec::default());
        let h = s.alloc_handle_0d03(0x40);
        assert_eq!(sel_of(h), TBL);
        assert!(s.validate_handle_0752(h));
        assert!(s.dispose_handle_0ddd(h), "0ddd stores -1, size stays stale");
        assert!(!s.validate_handle_0752(h), "-1 → error 0xff91");
        assert_eq!(s.error, ERR_BAD_PTR);
        let h2 = s.alloc_cleared_slot_0c33();
        assert!(!s.validate_handle_0752(h2), "cleared 0 slot → error 0xff93");
        assert_eq!(s.error, ERR_BAD_HANDLE);
        assert!(s.dispose_handle_162f(h2), "162f is a 0ddd thunk (gate passes, nothing to free)");
    }

    #[test]
    fn global_handle_of_validates_the_three_tags() {
        let mut s = svc(Rec::default());
        s.env.global_handle = 0xbeef;
        let h = s.alloc_handle_0d03(0x20);
        let block = s.heap.slots[s.slot_idx(h).unwrap()].ptr.unwrap();
        let ptr = Seg1120::<Rec>::block_user_far(block);
        assert_eq!(s.global_handle_of_07aa(ptr), 0xbeef, "SUBALLOC tag passes");
        assert_eq!(s.env.sels.last(), Some(&BLOCK_SEL), "07aa pushes the header selector");
        // stamp an illegal tag: the header probe must reject it
        s.heap.blocks[block].tag = 0x9999_9999;
        assert_eq!(s.global_handle_of_07aa(ptr), 0);
        assert_eq!(s.error, ERR_BAD_PTR, "illegal header tag → 0xff91");
    }

    // ---- allocators ----

    #[test]
    fn malloc_thunks_share_the_covered_0486_body() {
        let mut s = svc(Rec::default());
        let a = s.malloc_05e2(0x30);
        assert_eq!(
            s.heap.blocks[Seg1120::<Rec>::block_idx(a).unwrap()].size,
            0x40,
            "size + 0x10 header; the user pointer is returned"
        );
        let b = s.malloc_062a(8); // duplicate of 05e2
        let c = s.malloc_0672(8); // (0,1): own-GLOBALALLOC flag variant
        let d = s.malloc_0696(8); // (1,1)
        assert_eq!(Seg1120::<Rec>::block_idx(b).unwrap() + 1, Seg1120::<Rec>::block_idx(c).unwrap());
        assert_eq!(Seg1120::<Rec>::block_idx(c).unwrap() + 1, Seg1120::<Rec>::block_idx(d).unwrap());
        assert_eq!(s.heap.count, 4);
        assert!(s.malloc_0606(8) != NIL && s.malloc_064e(8) != NIL);
    }

    #[test]
    fn malloc_failure_raises_ff94_and_returns_nil() {
        let mut s = svc(Rec::default());
        assert_eq!(s.malloc_0606(u32::MAX), NIL, "size + 0x10 must not wrap");
        assert_eq!(s.error, ERR_NO_MEM, "0486's failure path calls 02cf");
    }

    #[test]
    fn alloc_handle_returns_slot_pointers_and_reports_ff94() {
        let mut s = svc(Rec::default());
        let h0 = s.alloc_handle_0d03(0x10);
        let h1 = s.alloc_handle_0d25(0x10);
        assert_eq!(h1, h0 + SLOT_STRIDE as u32, "next-fit scan order");
        assert_eq!(s.error, 0);
        for _ in 0..s.heap.slots.len() - 2 {
            assert!(s.alloc_handle_0d60(8) != NIL, "0d60 is a 0d03 twin");
        }
        assert_eq!(s.alloc_handle_0d82(8), NIL, "0d82: table full");
        assert_eq!(s.error, ERR_NO_MEM, "0c7a's scan failure raises 0xff94");
    }

    #[test]
    fn cleared_slot_claim_zeroes_both_dwords() {
        let mut s = svc(Rec::default());
        let h = s.alloc_handle_0d03(0x20);
        assert!(s.dispose_handle_0ddd(h));
        // next-fit: the cursor sits past slot 0, so the freed slot is NOT
        // revisited until the scan wraps (heap.rs 02ed law)
        let cleared = s.alloc_cleared_slot_0c33();
        assert_eq!(cleared, h + SLOT_STRIDE as u32, "scan continues forward");
        let i = s.slot_idx(cleared).unwrap();
        assert_eq!(
            s.heap.slots[i],
            HandleSlot { ptr: None, size: 0 },
            "0c33 clears BOTH dwords (0ddd leaves size stale)"
        );
        assert_eq!(s.alloc_cleared_slot_0cea(), cleared + SLOT_STRIDE as u32,
            "0cea is a 0c33 thunk");
        assert_eq!(s.alloc_cleared_slot_0d47(), cleared + 2 * SLOT_STRIDE as u32,
            "0d47 is a 0c33 thunk");
    }

    #[test]
    fn alloc_handle_report_copies_the_error_word() {
        let mut s = svc(Rec::default());
        let out = far(0x6001, 0x100);
        let h = s.alloc_handle_report_0da4(0x10, out);
        assert_ne!(h, NIL);
        assert_eq!(s.read16(out), 0, "clean alloc reports error 0");
        for _ in 0..s.heap.slots.len() {
            s.alloc_handle_0d03(8);
        }
        s.clear_error_02b4();
        assert_eq!(s.alloc_handle_report_0da4(8, out), NIL);
        assert_eq!(s.read16(out), ERR_NO_MEM, "0da4 copies [0x3be6] after the call");
    }

    // ---- teardown / stats / find ----

    #[test]
    fn teardown_frees_slots_then_the_table_then_the_blocks() {
        let mut env = Rec { global_handle: 0x77, ..Rec::default() };
        env.calls.push("init"); // sentinel so the vector reads in call order
        let mut s = svc(env);
        let h = s.alloc_handle_0d03(0x20);
        let orphan = s.malloc_05e2(0x10);
        let hb = s.heap.slots[s.slot_idx(h).unwrap()].ptr.unwrap();
        let ob = Seg1120::<Rec>::block_idx(orphan).unwrap();
        s.teardown_012f();
        assert_eq!(s.heap_base, NIL, "[0x3bf0] = 0 after the GLOBALFREE pair");
        assert_eq!(
            s.env.calls,
            vec!["init", "global_handle", "global_unlock", "global_handle", "global_free"],
            "exactly the 1018:0015/0013/0015/0011 sequence"
        );
        assert_eq!(s.env.sels, vec![TBL, TBL], "the table selector both times");
        assert_eq!(s.heap.blocks[hb].tag, TAG_FREED);
        assert_eq!(
            s.heap.blocks[ob].tag,
            TAG_FREED,
            "the sentinel drain frees every live block"
        );
        assert_eq!((s.heap.head, s.heap.tail, s.heap.count, s.heap.bytes), (None, None, 0, 0));
        // second teardown takes the uninit guard: no kernel calls at all
        s.env.calls.clear();
        s.teardown_012f();
        assert!(s.env.calls.is_empty(), "cmp dword [0x3bf0], 0 skips the walk");
    }

    #[test]
    fn heap_stats_counts_live_slots_and_bytes() {
        let mut s = svc(Rec::default());
        let out_c = far(0x6001, 0x0);
        let out_b = far(0x6001, 0x8);
        s.heap_stats_01e3(out_c, out_b);
        assert_eq!((s.read32(out_c), s.read32(out_b)), (0, 0));
        s.alloc_handle_0d03(0x100);
        s.alloc_handle_0d03(0x20);
        s.heap_stats_01e3(out_c, out_b);
        assert_eq!(s.read32(out_c), 2);
        assert_eq!(s.read32(out_b), (0x100 + 0x20) as u32,
            "slot[+4] holds the RAW requested size (0c7a stores [bp+6])");
    }

    #[test]
    fn find_slot_scans_for_the_block_pointer() {
        let mut s = svc(Rec::default());
        let h = s.alloc_handle_0d03(0x10);
        let block = s.heap.slots[s.slot_idx(h).unwrap()].ptr.unwrap();
        let ptr = Seg1120::<Rec>::block_user_far(block);
        assert_eq!(s.find_slot_0365(ptr), h, "slot content match → slot address");
        assert_eq!(s.find_slot_0365(NIL), NIL, "no slot stores NIL");
        assert_eq!(s.slot_of_ptr_0f70(ptr), h, "0f70 returns the slot");
        assert_eq!(s.slot_of_ptr_0f70(NIL), NIL, "0f70's NIL fast path");
    }

    // ---- block services ----

    #[test]
    fn block_size_reads_the_header_size_field() {
        let mut s = svc(Rec::default());
        let a = s.malloc_05e2(0x50);
        assert_eq!(s.block_size_0902(a), 0x60, "header[+4] = size incl header");
        assert_eq!(s.block_size_0902(NIL), 0, "06ed gate");
        assert_eq!(s.error, ERR_BAD_PTR);
    }

    #[test]
    fn realloc_check_accepts_in_place_and_rejects_moves() {
        let mut s = svc(Rec::default());
        let h = s.alloc_handle_0d03(0x100);
        let block = s.heap.slots[s.slot_idx(h).unwrap()].ptr.unwrap();
        let ptr = Seg1120::<Rec>::block_user_far(block);
        s.realloc_check_0be8(ptr, 0x80); // 0x90 <= 0x110 → in-place
        assert_eq!(s.error, 0, "no-move shrink succeeds silently");
        assert_eq!(s.heap.blocks[block].size, 0x90, "header[+4] resized");
        s.realloc_check_0be8(ptr, 0x200); // grow → moves → free(new) + 02cf
        assert_eq!(s.error, ERR_NO_MEM, "moved block is rejected with 0xff94");
        assert_eq!(
            s.heap.blocks[s.heap.slots[s.slot_idx(h).unwrap()].ptr.unwrap()].tag,
            TAG_FREED,
            "the moved block is stamped freed by the rejection"
        );
    }

    // ---- compaction callback ----

    #[test]
    fn compact_callback_single_dword_arg_bool_result() {
        let mut s = svc(Rec::default());
        assert!(!s.compact_0452(0x1234), "no callback registered → false");
        s.set_compact_0419(far(0x3001, 0x800));
        s.env.compact_target = far(0x3001, 0x800);
        assert!(s.compact_0452(0x2468), "or ax,dx: nonzero dword → true");
        assert!(!s.compact_0452(0), "zero dword → false");
        assert_eq!(s.get_last_handle_0436(), NIL, "0436 reads the 0x3bec dword");
    }

    // ---- free space / stubs ----

    #[test]
    fn free_space_passthrough_and_kernel_twin() {
        let mut s = svc(Rec::default());
        s.env.free_space = 0x000a_1234;
        assert_eq!(s.get_free_space_03cc(), 0x000a_1234, "dx:ax passthrough");
        assert_eq!(s.get_free_space_03e8(), 0x000a_1234, "03e8 twin");
        s.env.kernel_free = 0x777;
        assert_eq!(s.kernel_get_free_147c(), 0x777, "147c goes through 1028:0068");
        assert_eq!(
            s.env.calls,
            vec!["get_free_space", "get_free_space", "kernel_0068"]
        );
        assert!(!s.stub_false_1010(), "1010 returns AL=0");
        s.stub_0404();
        s.stub_0fbc();
        s.stub_0fd1();
        s.stub_0ffb();
        s.stub_1027();
        s.stub_15a0();
        assert_eq!(s.env.calls.len(), 3, "stubs make no calls");
    }

    #[test]
    fn fatal_exit_orders_stub_then_kernel() {
        let mut s = svc(Rec::default());
        s.fatal_exit_15b5();
        assert_eq!(s.env.calls, vec!["fatal_app_exit"], "15a0 is silent, then 1018:0089");
    }

    // ---- handle copy family ----

    #[test]
    fn dup_handle_copies_old_payload_into_a_fresh_slot() {
        let mut s = svc(Rec::default());
        let h = s.alloc_handle_0d03(8);
        let slot = s.slot_idx(h).unwrap();
        let old_block = Seg1120::<Rec>::block_user_far(s.heap.slots[slot].ptr.unwrap());
        s.write_range(old_block, b"HEAPDDD");
        let holder = far(0x6001, 0x40);
        s.write32(holder, h); // *holder = the old slot pointer
        assert_eq!(s.dup_handle_1349(holder), 0);
        let new_h = s.read32(holder);
        assert_ne!(new_h, h);
        let new_block = Seg1120::<Rec>::block_user_far(
            s.heap.slots[s.slot_idx(new_h).unwrap()].ptr.unwrap(),
        );
        assert_eq!(s.read_range(new_block, 7), b"HEAPDDD", "103c(old, new, size)");
        assert_eq!(s.size_of_0e33(new_h), 8);
    }

    #[test]
    fn dup_handle_reports_ff94_when_allocation_fails() {
        let mut s = svc(Rec::default());
        let holder = far(0x6001, 0x40);
        for _ in 0..s.heap.slots.len() {
            s.alloc_handle_0d03(8);
        }
        s.clear_error_02b4();
        assert_eq!(s.dup_handle_1349(holder), 0xff94);
    }

    #[test]
    fn new_handle_from_writes_the_holder_even_on_failure() {
        let mut s = svc(Rec::default());
        let src = far(0x6001, 0x0);
        s.write_range(src, b"abcdef");
        let holder = far(0x6001, 0x40);
        assert_eq!(s.new_handle_from_13d1(src, holder, 6), 0);
        let h = s.read32(holder);
        assert_ne!(h, NIL, "written before the zero check (asm 0x13ed)");
        let block = Seg1120::<Rec>::block_user_far(
            s.heap.slots[s.slot_idx(h).unwrap()].ptr.unwrap(),
        );
        assert_eq!(s.read_range(block, 6), b"abcdef", "103c(src, *h, size)");
        // failure path
        for _ in 0..s.heap.slots.len() {
            s.alloc_handle_0d03(8);
        }
        s.clear_error_02b4();
        assert_eq!(s.new_handle_from_13d1(src, holder, 6), 0xff94);
        assert_eq!(s.read32(holder), NIL, "NIL stored on failure");
    }

    #[test]
    fn realloc_copy_propagates_the_error_word() {
        let mut s = svc(Rec::default());
        let h = s.alloc_handle_0d03(0x20);
        let src = far(0x6001, 0x0);
        s.write_range(src, &[7u8; 0x10]);
        assert_eq!(s.realloc_copy_142c(src, h, 0x10), 0, "clean realloc → 0");
        let block = Seg1120::<Rec>::block_user_far(
            s.heap.slots[s.slot_idx(h).unwrap()].ptr.unwrap(),
        );
        assert_eq!(s.read_range(block, 0x10), vec![7u8; 0x10]);
        assert_eq!(s.size_of_0e33(h), 0x10);
    }

    // ---- resize / last_handle ----

    #[test]
    fn resize_handle_parks_and_clears_the_saved_slot() {
        let mut s = svc(Rec::default());
        let h = s.alloc_handle_0d03(0x20);
        s.resize_handle_0ee0(h, 0x40);
        assert_eq!(s.last_handle, NIL, "0x3bec cleared unconditionally");
        let i = s.slot_idx(h).unwrap();
        assert_eq!(s.heap.slots[i].size, 0x40, "fresh 0486 malloc of 0x40");
        assert_eq!(
            s.heap.slots[i].ptr,
            Some(s.heap.blocks.len() - 1),
            "the fresh block is the newest carve"
        );
        // NIL handle: gate fails, park/clear still observable
        s.resize_handle_0ee0(NIL, 8);
        assert_eq!(s.last_handle, NIL);
    }

    // ---- 1498 / 14e8 / 15ff / render thunks ----

    #[test]
    fn probe_byte_calls_32f7_then_15dc_with_dst_plus_one() {
        let mut s = svc(Rec::default());
        s.env.probe_15dc = 0x5a;
        let src = far(0x6001, 0x0);
        let dst = far(0x6001, 0x80);
        s.probe_byte_1498(src, dst);
        assert_eq!(s.read8(dst), 0x5a, "*dst = FUN_1000_15dc(dst+1)");
        let (a, c) = s.env.last_32f7.unwrap();
        assert_eq!(a, src);
        assert_eq!(c, far(0x6001, 0x81), "third arg = dst+1");
        assert_eq!(s.env.calls, vec!["call_32f7", "probe_15dc"]);
    }

    #[test]
    fn format_scan_clears_out_when_scan_is_not_one() {
        let mut s = svc(Rec::default());
        let out = far(0x6001, 0x200);
        s.write32(out, 0xdead_beef);
        s.env.scan_337d = 1;
        s.format_scan_14e8(far(0x6001, 0x0), out);
        assert_eq!(s.read32(out), 0xdead_beef, "result 1 keeps the out dword");
        s.env.scan_337d = 0;
        s.format_scan_14e8(far(0x6001, 0x0), out);
        assert_eq!(s.read32(out), 0, "result != 1 → *out = 0 (asm 0x1526)");
        assert_eq!(s.env.calls, vec!["fmt_0e35", "scan_337d", "fmt_0e35", "scan_337d"]);
    }

    #[test]
    fn load_clut_chain_records_both_calls() {
        let mut s = svc(Rec::default());
        assert_eq!(s.load_clut_15ff(7), far(0x4001, 14) as u32, "dx:ax passthrough");
        assert_eq!(s.env.calls, vec!["load_clut", "post_1100"]);
    }

    #[test]
    fn render_thunks_call_the_kernel_shapes_then_15a0() {
        let mut s = svc(Rec::default());
        s.env.fmt_0e35 = far(0x8001, 0x20);
        s.render_thunk_1652(far(0x6001, 0x0));
        assert_eq!(s.env.last_w3, Some((0x10, 0, far(0x8001, 0x20))), "w3 shape (0x10, 0, far)");
        assert_eq!(s.env.calls, vec!["fmt_0e35", "kernel_w3"]);
        s.kernel_msg_1691();
        assert_eq!(s.env.calls, vec!["fmt_0e35", "kernel_w3", "kernel_w4"], "then 15a0 (silent)");
    }

    // ---- packbits ----

    #[test]
    fn packbits_decode_literal_and_repeat_runs() {
        let mut s = svc(Rec::default());
        let a = far(0x6001, 0x0);
        let b = far(0x6001, 0x100);
        // MacPackBits: 0x02 'A' 'B' 'C' (literal 3), 0xFE 'x' (repeat 3),
        // 0xFF 'z' (repeat 2)
        s.write_range(a, &[0x02, b'A', b'B', b'C', 0xFE, b'x', 0xFF, b'z']);
        let a_ctl = far(0x6001, 0x40);
        let b_ctl = far(0x6001, 0x50);
        s.write32(a_ctl, a);
        s.write32(b_ctl, b);
        s.packbits_decode_16ba(a_ctl, b_ctl, 8);
        assert_eq!(s.read_range(b, 8), b"ABCxxxzz");
        assert_eq!(s.read32(a_ctl), a + 8, "cursor consumed 8 source bytes");
        assert_eq!(s.read32(b_ctl), b + 8);
    }

    #[test]
    fn packbits_output_counted_matches_the_bulk_law() {
        let mut s = svc(Rec::default());
        let a = far(0x6001, 0x0);
        let b = far(0x6001, 0x100);
        // MacPackBits: 0x02 '1' '2' '3' (literal 3), 0xFF 'q' (repeat 2)
        s.write_range(a, &[0x02, b'1', b'2', b'3', 0xFF, b'q']);
        let a_ctl = far(0x6001, 0x40);
        let b_ctl = far(0x6001, 0x50);
        s.write32(a_ctl, a);
        s.write32(b_ctl, b);
        s.packbits_decode_17a7(a_ctl, b_ctl, 5);
        assert_eq!(s.read_range(b, 5), b"123qq");
        assert_eq!(s.read32(a_ctl), a + 6, "consumed 4+2 source bytes");
        assert_eq!(
            s.env.calls,
            vec!["copy_148f", "fill_1410"],
            "fast path: literal via FUN_1000_148f, run via FUN_1000_1410"
        );
        assert_eq!(s.env.last_148f_len, Some(3));
        assert_eq!(s.env.last_1410, Some((b'q' as u16, 2)));
    }

    #[test]
    fn row_unpack_advances_the_stream_across_rows() {
        let mut s = svc(Rec::default());
        let stream_ctl = far(0x6001, 0x200);
        let a = far(0x6001, 0x0);
        let dst = far(0x7001, 0x0);
        s.write32(stream_ctl, a);
        // row1 = literal "abc" (4 bytes), row2 = repeat 'z' (2 bytes) — the
        // driver advances the DESTINATION by width per row while 17a7 keeps
        // consuming the stream
        s.write_range(a, &[0x02, b'a', b'b', b'c', 0xFE, b'z']);
        s.unpack_rows_19ae(stream_ctl, dst, 2, 3);
        assert_eq!(s.read_range(dst, 6), b"abczzz", "rows land back to back");
        assert_eq!(s.read32(stream_ctl), a + 6, "stream cursor persists across rows");
        assert_eq!(
            s.env.calls,
            vec!["probe_04e1", "copy_148f", "fill_1410"],
            "one probe before the loop, then per-row bulk ops"
        );
    }

    // ---- palette family ----

    #[test]
    fn palette_alloc_sign_extends_and_stamps_the_header() {
        let mut s = svc(Rec::default());
        s.env.cell_block = Some(far(0x7001, 0x0));
        let block = s.palette_alloc_1a24(0x10);
        assert_eq!(s.env.last_size, Some(0x10 * 4 + 8), "movsx(n)*4+8");
        assert_eq!(s.read16(block), 0x300);
        assert_eq!(s.read16(block + 2), 0x10);
        s.env.cell_block = None;
        assert_eq!(s.palette_alloc_1a24(4), NIL, "allocator failure → NIL");
    }

    #[test]
    fn pack_entry_takes_the_high_bytes_and_flags() {
        let mut s = svc(Rec::default());
        let src = far(0x6001, 0x0);
        // words 0x1122, 0x3344, 0x5566 → {0x11, 0x33, 0x55, flags}
        s.write_range(src, &[0x22, 0x11, 0x44, 0x33, 0x66, 0x55]);
        let dst = far(0x6001, 0x10);
        s.pack_entry_1a9d(src, 4, dst);
        assert_eq!(s.read_range(dst, 4), &[0x11, 0x33, 0x55, 4]);
    }

    #[test]
    fn palette_init_writes_explicit_black_entries() {
        let mut s = svc(Rec::default());
        s.env.cell_block = Some(far(0x7001, 0x0));
        let pal = s.palette_new_1c4d(3); // 1a24(3) + 1b62
        assert_eq!(s.env.last_size, Some(3 * 4 + 8), "1c4d forwards its word arg");
        for i in 0..3u32 {
            assert_eq!(s.read32(pal + 4 + i * 4), 0x0400_0000, "entry {i}");
        }
    }

    #[test]
    fn system_palette_snapshot_returns_the_constant_two() {
        let mut s = svc(Rec::default());
        s.env.cell_block = Some(far(0x7001, 0x0));
        s.env.gspc = 42;
        let out = far(0x6001, 0x300);
        let pal = s.snapshot_palette_1c90(out);
        assert_eq!(s.env.last_size, Some(0x100 * 4 + 8), "1c90 passes the 0x100 constant");
        assert_eq!(s.read16(out), 2, "*out = 1bae's CONSTANT 2 return");
        assert_eq!(
            s.env.calls,
            vec!["alloc_054e", "get_dc", "get_system_palette_entries", "release_dc"]
        );
        let (hdc, start, count, entries) = s.env.last_gspc.unwrap();
        assert_eq!((hdc, start, count), (0x1111, 0, 0x100), "PASCAL (hdc, 0, pal->count)");
        assert_eq!(entries, pal + 4, "lppe = pal+4");
    }

    #[test]
    fn palette_from_clut_reads_count_and_copies_six_byte_records() {
        let mut s = svc(Rec::default());
        s.env.cell_block = Some(far(0x7001, 0x0));
        // clut file: {far base} at ctl, base+6 = count-1, entries at base+8i+0xa
        let ctl = far(0x6001, 0x0);
        let base = far(0x6001, 0x40);
        s.write32(ctl, base);
        s.write16(base + 6, 1); // count = 2
        for i in 0..2u32 {
            let e = far(0x6001, (0x40 + 8 * i + 0xa) as u16);
            s.write_range(e, &[0x00, 0x11, 0x00, 0x22, 0x00, 0x33]);
        }
        let pal = s.palette_from_clut_1bfb(ctl);
        assert_eq!(s.env.last_size, Some(2 * 4 + 8), "count = base[+6]+1");
        assert_eq!(s.read16(pal + 2), 2);
        // 1aed copies with CX=6 through 480f then packs with flags 0
        let (src, _dst, len) = s.env.last_copy.unwrap();
        assert_eq!(len, 6);
        assert_eq!(src, far(0x6001, 0x40 + 8 + 0xa), "last record = base+8+0xa");
        assert_eq!(s.read32(pal + 4), 0x0033_2211, "packed entry bytes 11 22 33 with flags 0");
        assert_eq!(s.read32(pal + 8), 0x0033_2211);
    }

    #[test]
    fn split_palette_mode1_law_pins_flags_by_split() {
        let mut s = svc(Rec::default());
        s.env.cell_block = Some(far(0x7001, 0x0));
        s.env.gspc = 20; // recorded but unused: 1bae returns the constant 2
        let ctl = far(0x6001, 0x0);
        let base = far(0x6001, 0x40);
        s.write32(ctl, base);
        s.write16(base + 6, 2); // count = 3
        for i in 0..3u32 {
            let e = far(0x6001, (0x40 + 8 * i + 0xa) as u16);
            s.write_range(e, &[0x00, 0x40, 0x00, 0x50, 0x00, 0x60]);
        }
        let pal = s.palette_from_clut_split_1cd9(ctl, 1, NIL);
        // split = 1bae/2 = 1: flags = j < 1 ? 0 : j < 0xff ? 4 : 0 (entries
        // ≥ count are never written by this body — uninitialized in the
        // binary as well)
        assert_eq!(s.read8(pal + 7), 0, "j=0 < split");
        assert_eq!(s.read8(pal + 4 + 4 * 2 + 3), 4, "j=2 ≥ split, < 0xff");
        // mapping: identity through the far out-buffer
        let mapping = far(0x6001, 0x400);
        s.palette_from_clut_split_1cd9(ctl, 1, mapping);
        assert_eq!(s.read_range(mapping, 3), &[0, 1, 2], "identity indices");
    }

    #[test]
    fn split_palette_mode0_law_clears_then_copies_with_flag4() {
        let mut s = svc(Rec::default());
        s.env.cell_block = Some(far(0x7001, 0x0));
        s.env.gspc = 20; // recorded but unused: 1bae returns the constant 2
        let ctl = far(0x6001, 0x0);
        let base = far(0x6001, 0x40);
        s.write32(ctl, base);
        s.write16(base + 6, 1); // count = 2
        for i in 0..2u32 {
            let e = far(0x6001, (0x40 + 8 * i + 0xa) as u16);
            s.write_range(e, &[0x00, 0x70, 0x00, 0x80, 0x00, 0x90]);
        }
        let pal = s.palette_from_clut_split_1cd9(ctl, 0, NIL);
        // split = 1: entry 0's flag is cleared then overwritten by the copy
        assert_eq!(s.read8(pal + 7), 4, "copied entries get flag 4");
        assert_eq!(s.read32(pal + 4), 0x0490_8070, "entry bytes 70 80 90 with flags 4");
        assert_eq!(s.read8(pal + 4 + 4 * 5 + 3), 4, "j=5: count ≤ j < 0x100-split");
        assert_eq!(s.read8(pal + 4 + 4 * 15 + 3), 4, "j=15: still < 0x100-split (0xff)");
        assert_eq!(s.read8(pal + 4 + 4 * 255 + 3), 0, "tail entry 255 cleared to 0");
    }

    #[test]
    fn hpalette_wrappers_save_the_handle_then_free_the_block() {
        let mut s = svc(Rec::default());
        // FUN_10a8_054e carves from this same heap in the binary; the test
        // stand-in is a real block so the 1a7a free is observable
        let cell = s.malloc_05e2(0x420);
        s.env.cell_block = Some(cell);
        s.env.create_palette = 0xcafe;
        assert_eq!(s.hpalette_new_1f11(4), 0xcafe);
        // the block handed to CreatePalette was freed right after
        assert_eq!(s.env.last_pal, Some(cell));
        assert_eq!(s.heap.blocks[Seg1120::<Rec>::block_idx(cell).unwrap()].tag, TAG_FREED,
            "1f11 frees the block after CreatePalette");
        s.env.cell_block = None; // next build fails → 0 without CreatePalette
        s.env.calls.clear();
        assert_eq!(s.hpalette_from_clut_1eb7(far(0x6001, 0x0)), 0);
        assert!(!s.env.calls.contains(&"create_palette"));
    }

    #[test]
    fn hpalette_from_clut_split_passes_three_args() {
        let mut s = svc(Rec::default());
        let cell = s.malloc_05e2(0x420);
        s.env.cell_block = Some(cell);
        s.env.create_palette = 0xbead;
        let ctl = far(0x6001, 0x0);
        let base = far(0x6001, 0x40);
        s.write32(ctl, base);
        s.write16(base + 6, 0); // count = 1
        let e = far(0x6001, 0x4a);
        s.write_range(e, &[0, 1, 2, 3, 4, 5]);
        assert_eq!(s.hpalette_from_clut_split_1f68(ctl, 0, NIL), 0xbead);
        assert_eq!(s.env.last_size, Some(0x100 * 4 + 8), "1f68 → 1cd9 → 1a24(0x100)");
        assert_eq!(s.env.last_pal, Some(cell));
    }
}
