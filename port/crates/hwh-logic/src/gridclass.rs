//! law: THE GRID-CLASS BAND — HH16.EXE gid **0x1040** (ord 9, file
//! 0x18000, len 0x2e7f = 11903B), ported function-for-function from
//! the HH16.EXE bytes (DECODE-DRIVEN: the segment is decomp-skipped in
//! `decomp/hh16_raw.c` and has NO src2/app render — the round-73 fx62
//! pointer-grid decode (SRC2-FORMS-4) cites 33 of the grid's 60 far
//! fn pointers into this segment; those 33 fns + the near-called id
//! helper are this module; the segment's remaining 18 walk spans and
//! the 0x2d22..0x2e7f data island stay gap-cited, not grid targets).
//!
//! Segment census (fndump7 ord 9, 51 walk spans): the grid targets 33
//! fn starts (8099B over the walk frames). Eight fns own flow tails
//! the forward walk files under "gaps"/the segment tail — the TRUE
//! spans used here: 0x0514 (+0x0568..0x05b2), 0x05e9 (+0x061a..0x0622),
//! 0x114e (+0x11a5..0x11ae), 0x1241 (+0x12a2..0x12d2), 0x231a
//! (+0x239d..0x23a8), 0x23a8 (+0x242e..0x2439), 0x2439 (+0x24bc..0x24c7),
//! 0x2c24 (+0x2cf1..0x2d22; its je 0x2d18 lands in the tail). Every
//! grid fn opens with the uniform prologue `8c d0 90 45 55 8b ec 1e`
//! (mov ss,sp; nop; inc bp; push bp; mov bp,sp; push ds) and closes
//! `1f 5d 4d cb` (pop ds; pop bp; dec bp; retf) — verified on all 33.
//!
//! THE GRID ROW: the record class's vtable row is the DI0000 pointer
//! grid [0x0aa1,0x0b95) from cell 2 (`0x0aa9` — the literal the
//! DI0000 ctor stamps at record +0, its +2 carrying the segment
//! fixup; `forms::FormsSys::ptr_table_run`). Row byte offset X = cell
//! `0x0aa9 + X`; [`GRID_ROW_TARGETS`] pins all 59 targets (33 seg-9
//! fns — this module — + 26 DI0000 fns, two the census SIB twins
//! 0x0f94/0x1173). The vtable DISPATCH call path is BYTE-RESOLVED
//! (round 86: the dispatcher loads the row ptr from *this then
//! far-calls the row cell — `les bx,[bp+6]; les bx,es:[bx];
//! lcall es:[bx+0x3c]` byte-verbatim at 0x02dc-0x02e2, and the row
//! cells are fixup-pinned, e.g. DI0000 cell 0x0aa9+0xd8 = 0x0b81 →
//! seg9:0x28a2); every row target and every `lcall es:[bx+off]` site
//! here is byte-resolved.
//!
//! THE 0x11c RECORD (allocated by DI0000 fn 0x0352, FarAlloc(0x11c)):
//! +0 dword = the vtable row far ptr; +4 dword BE = the seek BASE
//! (bswap-read everywhere); +8 dword BE = the seek POSITION; +0xc
//! dword BE = the SIZE (written by [`ord9_save`]); +0x10 dword = the
//! chain LINK ([`ord9_set_next`]/[`ord9_get_next`]/the
//! [`ord9_find_by_id`] walk); +0x10c dword = THE SUB-RECORD far ptr
//! (0 = closed); +0x110 dword = the optional flush CALLBACK fn ptr
//! ([`ord9_flush_entry`] calls es:[this+0x110] — a record field, not
//! the vtable); +0x114 byte = the master HANDLE flag
//! ([`ord9_ensure_handle`]'s gate); +0x118 dword = the DI0000 setter
//! target.
//!
//! THE 0x28 SUB-RECORD (built by [`ord9_open`]): +0/+4 dwords = the
//! 0x10000 pair (the null-sub fallback stamps both); +8/+0xc dwords;
//! +0x14 word = the id ([`ord9_id_take`]); +0x16 word = flags
//! (0x2000 = DIRTY, set by [`ord9_delete_entry`], cleared with the
//! 0xdfff mask by [`ord9_free_all`]/[`ord9_open`]); +0x18 dword =
//! the ITEM ARRAY block (0xe-byte items); +0x1c dword = the array's
//! BASE (the block's header dword — L); +0x20 dword = the BYTE POOL
//! block; +0x24 dword = the pool's BASE. ITEM (0xe bytes, the array
//! at L+2, stride 0xe): +0 dword = the list-head key
//! ([`ord9_find_item`] matches it; [`ord9_new_item`] stamps the arg),
//! +4 word BE = the entry count stored n-1 (readers do swap+1), +6
//! dword = the ENTRY block (0xc-byte entries), +0xa dword = the
//! entry block's BASE. ENTRY (0xc bytes): +0 dword, +4 byte = flags
//! (bit 2 gates [`ord9_release_entries`]' vcall; bit 1 gates
//! [`ord9_flush_entry`]), +5..+7 = the 24-bit COLOR (0xffffff =
//! unset → [`ord9_seek_color`]), +8 dword = the HANDLE.
//!
//! BIG-ENDIAN LAW: every count/position field is byteswapped on
//! access — `(w & 0xff) << 8 | ((w sar|shr 8) & 0xff)` ([`be16`]) and
//! the four-step dword form ([`be32`]); the C splits into shl/sar or
//! shl/shr (identical after `& 0xff`) — one law here.
//!
//! THE HUGE LAW: block handles are (off, seg) words (the seg half a
//! real selector, so a handle also derefs as a plain far ptr to the
//! block's header dword — every base read in the band is exactly
//! that). `+n` carries into the segment via `KERNEL.113 __AHSHIFT`
//! (the repo-proven st5 import law, `src2/skel27/S1REAL.ASM` 0x3a1d:
//! `mov cx,imm16` thunk, 286 PM value 3): off += n; seg += carry << 3
//! ([`HugePtr::add`]). Linear address = ((seg >> 3) << 16) | off —
//! the 0x20a7 index math (`shr bx,3`, then a 32-bit diff + `idiv`).
//!
//! The extern surface rides ONE [`GridClassSys`] trait: seg 1 (the
//! CRT band — ChkN 0x41cb, the far copy 0x480f, LMUL 0x395c), seg 22
//! (gid 0x10b0 — the allocators 0x054e/0x03dd), seg 37 (gid 0x1128 —
//! the huge-memory manager 0x0e33/0x0fe6/0x0e6c/0x0fd1/0x029c/0x103c,
//! the frees 0x0ddd/0x0833, and the handle allocator 0x0cea), seg 8
//! (DI0000 — the direct 0x0ea1/0x0f03 calls and the virtual-di rows
//! 0x0f68/0x109b/0x1173/0x0997/0x0a26/0x0486/0x0501/0x0581), the
//! far/huge memory the bytes address, and the record's own +0x110
//! callback. Import names resolve against the in-tree Win3.1 export
//! tables (round 86: the `tmp/import_names.py` law decides every
//! `MODULE.N` gloss — the census [INFERENCE] is retired); residual
//! [VERIFY-decode] markers carry their address. Porting law
//! (SRC2-PORT.md): same field offsets, same arithmetic, u16 wrap is
//! behavior.
#![allow(dead_code)]

use crate::actor::FarPtr;

// ---------------------------------------------------------------------------
// Constants (byte-cited).
// ---------------------------------------------------------------------------

/// The vtable ROW base: grid cell 2 (DI0000 0x0aa9 — the record +0
/// literal; the ctor's +2 fixup carries the segment half).
pub const GRID_ROW: u16 = 0x0aa9;
/// The grid run base (cell 0, the descriptor-tail slot; cell 1 NULL).
pub const GRID_BASE: u16 = 0x0aa1;
/// KERNEL.113 `__AHSHIFT` — the segment-carry shift (286 PM = 3).
pub const AHSHIFT: u16 = 3;
/// The DIRTY flag in the sub-record +0x16 ([`ord9_delete_entry`]
/// 0x230f `or word es:[bx+0x16], 0x2000`; cleared by the 0xdfff mask,
/// 0x02fb 0x0431 / 0x063e 0x07b2).
pub const DIRTY_0X2000: u16 = 0x2000;
/// The save-descriptor flag: sub+0x17 byte bit 0x20 (0x02fb 0x0325
/// `test byte ptr es:[bx+0x17], 0x20`).
pub const SAVE_FLAG_0X20: u8 = 0x20;
/// The unset COLOR sentinel (0x1dc9 0x1e34 `cmp dword [bp-6],
/// 0xffffff`).
pub const COLOR_UNSET: u32 = 0x00ff_ffff;
/// [`ord9_seek_color`]'s null-handle error (0x26a0 0x273a `mov si,
/// 0xff91` — si as i16 = -111).
pub const ERR_NO_HANDLE: u16 = 0xff91;
/// [`ord9_add`]'s failure code (0x2b5a 0x2c1a `mov ax, 0xff94` = -108).
pub const ERR_ADD: u16 = 0xff94;
/// The sub-record fallback head stamps (0x063e 0x0ae0/0x0aeb).
pub const SUB_HEAD_10000: u32 = 0x0001_0000;
/// The DGROUP ticket counter cell [`ord9_id_take`] post-increments
/// (0x0622 0x0633 `mov ax, [0x1230]` / 0x0636 `inc word [0x1230]`;
/// ds = ss = DGROUP on every fn entry).
pub const DGROUP_TICKET_1230: u32 = 0x1230;

// Record (0x11c) field offsets — the `es:[bx+off]` law (u32 so the
// `(ptr & 0xffff) + off` decomposes stay cast-free).
pub const REC_BASE: u32 = 0x04; // dword BE
pub const REC_POS: u32 = 0x08; // dword BE
pub const REC_SIZE: u32 = 0x0c; // dword BE
pub const REC_LINK: u32 = 0x10; // dword
pub const REC_SUB: u32 = 0x10c; // dword far ptr
pub const REC_CB: u32 = 0x110; // dword fn ptr
pub const REC_MASTER: u32 = 0x114; // byte
// Sub-record (0x28) field offsets.
pub const SUB_ID: u32 = 0x14; // word
pub const SUB_FLAGS: u32 = 0x16; // word (0x2000 dirty)
pub const SUB_ITEMS: u32 = 0x18; // dword (block handle)
pub const SUB_ITEMS_BASE: u32 = 0x1c; // dword far (= L)
pub const SUB_POOL: u32 = 0x20; // dword (block handle)
pub const SUB_POOL_BASE: u32 = 0x24; // dword far
// Item (0xe) field offsets (the array at L+2, stride 0xe).
pub const ITEM_COUNT: u32 = 0x04; // word BE, stored n-1
pub const ITEM_BLOCK: u32 = 0x06; // dword (block handle)
pub const ITEM_BASE: u32 = 0x0a; // dword far (the block base)
// Entry (0xc) field offsets.
pub const ENTRY_FLAGS: u32 = 0x04; // byte
pub const ENTRY_COLOR: u32 = 0x05; // 3 bytes b5/b6/b7
pub const ENTRY_HANDLE: u32 = 0x08; // dword

// ---------------------------------------------------------------------------
// THE GRID ROW — all 59 row targets (round-75 decode: the seg-8 fixup
// records over cells 0x0aa9..0x0b91; (row offset, target seg, off)).
// ---------------------------------------------------------------------------

/// The vtable row, cell-exact. Seg 9 rows are this module's fns; seg 8
/// rows are the DI0000 band (0x0f94/0x1173 the census SIB twins). The
/// class dispatches through `*(far*)this` + the offset — BYTE-RESOLVED
/// (round 86: the dispatcher `les bx,[this]; les bx,es:[bx];
/// lcall es:[bx+off]` byte-verbatim at 0x02dc-0x02e2; the row cells
/// carry fixups, e.g. cell 0x0aa9+0xd8 = DI0000 0x0b81 → seg9:0x28a2).
pub const GRID_ROW_TARGETS: &[(u16, u16, u16)] = &[
    (0x00, 8, 0x0bd9),
    (0x04, 8, 0x03da),
    (0x08, 8, 0x0e43),
    (0x0c, 9, 0x026c),
    (0x10, 9, 0x02c3),
    (0x14, 8, 0x1251),
    (0x18, 8, 0x1295),
    (0x1c, 8, 0x12d4),
    (0x20, 8, 0x0f3d),
    (0x24, 8, 0x0f68),
    (0x28, 8, 0x0f94),
    (0x2c, 8, 0x0fbf),
    (0x30, 8, 0x109b),
    (0x34, 8, 0x10cb),
    (0x38, 8, 0x1173),
    (0x3c, 9, 0x02fb),
    (0x40, 9, 0x0453),
    (0x44, 9, 0x049f),
    (0x48, 9, 0x04e2),
    (0x4c, 9, 0x0514),
    (0x50, 9, 0x05b2),
    (0x54, 9, 0x05e9),
    (0x58, 9, 0x063e),
    (0x5c, 9, 0x0bce),
    (0x60, 9, 0x1057),
    (0x64, 9, 0x114e),
    (0x68, 9, 0x11ae),
    (0x6c, 9, 0x1241),
    (0x70, 8, 0x0428),
    (0x74, 8, 0x0486),
    (0x78, 8, 0x0501),
    (0x7c, 8, 0x0581),
    (0x80, 8, 0x0610),
    (0x84, 8, 0x0695),
    (0x88, 8, 0x072a),
    (0x8c, 9, 0x192d),
    (0x90, 9, 0x194c),
    (0x94, 9, 0x196a),
    (0x98, 8, 0x07ce),
    (0x9c, 8, 0x0862),
    (0xa0, 8, 0x08eb),
    (0xa4, 8, 0x0997),
    (0xa8, 9, 0x1d11),
    (0xac, 8, 0x0a26),
    (0xb0, 9, 0x1dc9),
    (0xb4, 9, 0x2047),
    (0xb8, 9, 0x2068),
    (0xbc, 9, 0x20a7),
    (0xc0, 9, 0x231a),
    (0xc4, 9, 0x23a8),
    (0xc8, 9, 0x2439),
    (0xcc, 9, 0x24c7),
    (0xd0, 9, 0x26a0),
    (0xd4, 9, 0x2747),
    (0xd8, 9, 0x28a2),
    (0xdc, 9, 0x29bd),
    (0xe0, 9, 0x2b5a),
    (0xe4, 9, 0x2c24),
    (0xe8, 8, 0x03b8),
];

// ---------------------------------------------------------------------------
// Laws (arithmetic the bytes pin).
// ---------------------------------------------------------------------------

/// The big-endian WORD read idiom (26 sites: `(w & 0xff) << 8 |
/// ((w sar|shr 8) & 0xff)`).
#[inline]
pub fn be16(w: u16) -> u16 {
    w.rotate_left(8)
}

/// The big-endian DWORD read idiom (the four-step shl/sar form, e.g.
/// 0x069e-0x06ea) — the full byte reversal.
#[inline]
pub fn be32(d: u32) -> u32 {
    d.swap_bytes()
}

/// A HUGE block handle: (off, seg) words exactly as the bytes carry
/// them (the +0x18/+0x20 sub-record cells, the item +6, entry runs).
/// `add` is the AHSHIFT-carry increment; `linear` the
/// ((seg>>3)<<16)|off form the 0x20a7 index math rides.
#[derive(Clone, Copy, PartialEq, Eq, Debug, Default)]
pub struct HugePtr {
    pub off: u16,
    pub seg: u16,
}

impl HugePtr {
    /// `p += n` with the KERNEL.113 carry (0x03ce `add word [bp-0x10],
    /// 0xc; adc ax,0; shl ax,cl; add [bp-0xe], ax` — the canonical
    /// form; 0x0210e/0x2142/0x2a92/0x2caf ride the same law).
    pub fn add(&mut self, n: u16) {
        let (v, carry) = self.off.overflowing_add(n);
        self.off = v;
        if carry {
            self.seg = self.seg.wrapping_add(1 << AHSHIFT);
        }
    }
    /// The linear form: ((seg >> AHSHIFT) << 16) | off (0x2102 `shr
    /// bx, 3` / 0x2108 `shr ax, 3` then the 32-bit subtract).
    pub fn linear(self) -> u32 {
        (((self.seg >> AHSHIFT) as u32) << 16) | self.off as u32
    }
    /// The far deref the base reads ride: the handle (off, seg) IS a
    /// far pointer to the block's header dword (0x0373 `les bx, ptr
    /// [bp-0xc]; mov eax, es:[bx+0xa]`-class sites).
    pub fn far(self) -> FarPtr {
        FarPtr(((self.seg as u32) << 16) | self.off as u32)
    }
    pub fn from_far(p: FarPtr) -> HugePtr {
        HugePtr { off: p.0 as u16, seg: (p.0 >> 16) as u16 }
    }
    pub fn zero(self) -> bool {
        self.off == 0 && self.seg == 0
    }
}

// ---------------------------------------------------------------------------
// The extern seam (one trait, the gid-band convention).
// ---------------------------------------------------------------------------

/// The gid-0x1040 extern surface. Every method cites the segment:off
/// it stands for; the fns below ride it exactly as the bytes do.
pub trait GridClassSys {
    // -- far memory (ds = ss = DGROUP per the entry law, so seg 0
    //    cells are DGROUP; reads/writes otherwise through es:[bx+off]).
    //    seg/off ride u32 so the `(p.0 >> 16, p.0 & 0xffff)` decomposes
    //    stay cast-free --
    fn rd8(&mut self, seg: u32, off: u32) -> u8;
    fn rd16(&mut self, seg: u32, off: u32) -> u16;
    fn rd32(&mut self, seg: u32, off: u32) -> u32;
    fn wr8(&mut self, seg: u32, off: u32, v: u8);
    fn wr16(&mut self, seg: u32, off: u32, v: u16);
    fn wr32(&mut self, seg: u32, off: u32, v: u32);
    /// The ss:[bp-x] stack cells (`lea ax,[bp-x]; push ss; push ax` —
    /// the vt30/vt38 buffer args): materialize `len` bytes keyed by
    /// the frame-slot tag; the mock backs them so staged bytes read
    /// back through rd*/wr*.
    fn stack_cell(&mut self, tag: u16, len: u16) -> FarPtr;
    // -- seg 1 (the CRT band) --
    /// 0x41cb ChkN: reserves the ax-byte frame, otherwise inert (the
    /// roster/forms law). Doc-cited per fn; the port omits the call.
    fn chk(&mut self, frame: u16);
    /// 0x480f the far copy (cx = bytes; callee pops — 0x0825/0x0f1b
    /// have no `add sp`): fcopy(src, dst, n).
    fn fcopy(&mut self, src: FarPtr, dst: FarPtr, n: u16);
    /// 0x395c LMUL: dx:ax = ax * bx (0x2a7d-0x2a80: ax = 0xc, bx =
    /// count).
    fn lmul(&mut self, ax: u16, bx: u16) -> u32;
    // -- seg 22 (gid 0x10b0) --
    /// 0x054e: alloc(dword) → block handle (0x06f2 `push dword
    /// [bp-6]`; the 0x28/size sites).
    fn halloc_a(&mut self, size: u32) -> HugePtr;
    /// 0x03dd: alloc(dword) → block handle (the 0x10/(n+1)*14+2/0L
    /// sites).
    fn halloc_b(&mut self, size: u32) -> HugePtr;
    // -- seg 37 (gid 0x1128, the huge-memory manager; all ops take the
    //    block handle BY VALUE — the callers push the cell contents,
    //    4 bytes each) --
    /// 0x0e33: the block's byte length (dword).
    fn hlen(&mut self, p: HugePtr) -> u32;
    /// 0x0fe6: flush/commit the block.
    fn hflush(&mut self, p: HugePtr);
    /// 0x0e6c: resize the block to `size` bytes.
    fn hresize(&mut self, p: HugePtr, size: u32);
    /// 0x0fd1: lock/refresh the block (the callers re-deref the
    /// handle's first dword for the base afterwards).
    fn hlock(&mut self, p: HugePtr);
    /// 0x029c: the memory status (0 = ok; 0x27cf/0x2a27/0x2924 gate
    /// the failure paths).
    fn hstatus(&mut self) -> u16;
    /// 0x103c: huge copy(src, dst, size) (0x2149/0x226d push order:
    /// dst, src, size — see the fn docs; 12 bytes).
    fn hcopy(&mut self, src: HugePtr, dst: HugePtr, size: u32);
    /// 0x0ddd: free the block (0x03b4/0x2090/0x2200).
    fn hfree_d(&mut self, p: HugePtr);
    /// 0x0833: free the block (0x07c0/0x0aa8 — the ord9_open data
    /// release).
    fn hfree_8(&mut self, p: HugePtr);
    /// 0x0cea: the handle allocator (0x1d7e — no args, dx:ax out).
    fn halloc_handle(&mut self) -> u32;
    // -- seg 8 (DI0000): direct calls --
    /// 0x0ea1 (this, byte) → ax (0x0288; add sp,6).
    fn win_0ea1(&mut self, this: FarPtr, b: u8) -> u16;
    /// 0x0f03 (this) (0x02ef; add sp,4).
    fn win_0f03(&mut self, this: FarPtr);
    // -- seg 8: the virtual-di rows the decode resolves --
    /// vt+0x24 → 0x0f68 (this, dword, byte) (0x0671; add sp,0xa).
    fn vt24(&mut self, this: FarPtr, key: u32, b: u8);
    /// vt+0x30 → 0x109b (this, buf, count dword) → ax (0x068c; add
    /// sp,0xc).
    fn vt30(&mut self, this: FarPtr, buf: FarPtr, count: u32) -> u16;
    /// vt+0x38 → 0x1173 (this, p, n dword) → ax (0x0c92; add sp,0xc).
    fn vt38(&mut self, this: FarPtr, p: FarPtr, n: u32) -> u16;
    /// vt+0xa4 → 0x0997 (this, entry, arg dword, &entry->+8) (0x1d69;
    /// add sp,0x10).
    fn vt_a4(&mut self, this: FarPtr, entry: FarPtr, arg: u32, cell: FarPtr);
    /// vt+0xac → 0x0a26 (this, entry) (0x2c06; add sp,8).
    fn vt_ac(&mut self, this: FarPtr, entry: FarPtr);
    /// vt+0x74 → 0x0486 (this, dword, word) → dx:ax (0x233f; add
    /// sp,0xa).
    fn vt74(&mut self, this: FarPtr, a: u32, b: u16) -> u32;
    /// vt+0x78 → 0x0501 (this, dword, word, word) → dx:ax (0x23d0;
    /// add sp,0xc).
    fn vt78(&mut self, this: FarPtr, a: u32, b: u16, c: u16) -> u32;
    /// vt+0x7c → 0x0581 (this, dword, word) → dx:ax (0x245e; add
    /// sp,0xa).
    fn vt7c(&mut self, this: FarPtr, a: u32, b: u16) -> u32;
    // -- the record's own +0x110 callback (es:[this+0x110] — a RECORD
    //    FIELD call, not the vtable: 0x1f24/0x202d; add sp,0xa; the
    //    args are (ctx dword, entry->+8 handle, mode word) → al) --
    fn rec110(&mut self, ctx: u32, block: HugePtr, mode: u16) -> u8;
}

// seam helpers ---------------------------------------------------------------

fn rd16s<S: GridClassSys>(s: &mut S, p: FarPtr) -> u16 {
    s.rd16(p.0 >> 16, p.0 & 0xffff)
}
fn rd32s<S: GridClassSys>(s: &mut S, p: FarPtr) -> u32 {
    s.rd32(p.0 >> 16, p.0 & 0xffff)
}
fn wr16s<S: GridClassSys>(s: &mut S, p: FarPtr, v: u16) {
    s.wr16(p.0 >> 16, p.0 & 0xffff, v);
}
fn wr32s<S: GridClassSys>(s: &mut S, p: FarPtr, v: u32) {
    s.wr32(p.0 >> 16, p.0 & 0xffff, v);
}
/// the far ptr stored in a dword cell at (seg, off).
fn fptr_at<S: GridClassSys>(s: &mut S, seg: u32, off: u32) -> FarPtr {
    FarPtr(((s.rd16(seg, off + 2) as u32) << 16) | s.rd16(seg, off) as u32)
}
fn set_fptr_at<S: GridClassSys>(s: &mut S, seg: u32, off: u32, p: FarPtr) {
    s.wr16(seg, off, p.0 as u16);
    s.wr16(seg, off + 2, (p.0 >> 16) as u16);
}
fn huge_at<S: GridClassSys>(s: &mut S, seg: u32, off: u32) -> HugePtr {
    HugePtr { off: s.rd16(seg, off), seg: s.rd16(seg, off + 2) }
}
fn set_huge_at<S: GridClassSys>(s: &mut S, seg: u32, off: u32, p: HugePtr) {
    s.wr16(seg, off, p.off);
    s.wr16(seg, off + 2, p.seg);
}

// HugePtr-offset reads/writes (the `es:[bx+off]` sites over handles).
fn rd8h<S: GridClassSys>(s: &mut S, h: HugePtr, off: u32) -> u8 {
    s.rd8(h.seg as u32, h.off as u32 + off)
}
fn rd16h<S: GridClassSys>(s: &mut S, h: HugePtr, off: u32) -> u16 {
    s.rd16(h.seg as u32, h.off as u32 + off)
}
fn rd32h<S: GridClassSys>(s: &mut S, h: HugePtr, off: u32) -> u32 {
    s.rd32(h.seg as u32, h.off as u32 + off)
}
fn wr8h<S: GridClassSys>(s: &mut S, h: HugePtr, off: u32, v: u8) {
    s.wr8(h.seg as u32, h.off as u32 + off, v)
}
fn wr16h<S: GridClassSys>(s: &mut S, h: HugePtr, off: u32, v: u16) {
    s.wr16(h.seg as u32, h.off as u32 + off, v)
}
fn wr32h<S: GridClassSys>(s: &mut S, h: HugePtr, off: u32, v: u32) {
    s.wr32(h.seg as u32, h.off as u32 + off, v)
}

fn sub_of<S: GridClassSys>(s: &mut S, this: FarPtr) -> FarPtr {
    fptr_at(s, this.0 >> 16, (this.0 & 0xffff) + REC_SUB)
}

// ---------------------------------------------------------------------------
// The band: fn-for-fn, grid-row order (the row offset heads each doc).
// ---------------------------------------------------------------------------

/// vt+0x0c — fn [0x026c,0x02c3) 87B fx2, `ord9_ensure`: chk(0) (0x0278
/// fixup → seg1:0x41cb); b = [bp+0xa] byte (0x027e `mov al, [bp+0xa]`);
/// ax = seg8:0x0ea1(this, b) (0x0288 fixup, add sp,6); si = ax; if si
/// == 0 (0x0292 `or si,si` / `jne 0x2bc`): this->vt+0x58 (0x02a2 →
/// [`ord9_open`]) then this->vt+0x60 (0x02b5 →
/// [`ord9_release_entries`]), both method(this), add sp,4 each;
/// return si (0x02bc `mov ax, si`).
pub fn ord9_ensure<S: GridClassSys>(s: &mut S, this: FarPtr, b: u8) -> u16 {
    s.chk(0); // 0x0278
    let ax = s.win_0ea1(this, b); // 0x0288
    if ax == 0 {
        ord9_open(s, this); // 0x02a2 vt+0x58
        ord9_release_entries(s, this); // 0x02b5 vt+0x60
    }
    ax
}

/// vt+0x10 — fn [0x02c3,0x02fb) 56B fx2, `ord9_close_tail`: chk(0)
/// (0x02cf); this->vt+0x3c (0x02e2 → [`ord9_free_all`]) with the
/// literal 1 (0x02d4 `6a01`, add sp,6); seg8:0x0f03(this) (0x02ef
/// fixup, add sp,4). The C is void; the return ax rides the last
/// callee's — BYTE LAW round 86: the tail after the 0x02f4 `add sp,4`
/// is `pop ds; pop bp; dec bp; retf` (0x02f7-0x02fa) with NO ax write
/// (the [VERIFY-decode 0x02f7] retires; ax unmodelled here is exact).
pub fn ord9_close_tail<S: GridClassSys>(s: &mut S, this: FarPtr) {
    s.chk(0); // 0x02cf
    ord9_free_all(s, this, 1); // 0x02e2 vt+0x3c, literal 1
    s.win_0f03(this); // 0x02ef
}

/// vt+0x3c — fn [0x02fb,0x0453) 344B fx3, `ord9_free_all`: THE ENTRY
/// FREE WALK. chk(0x10) (0x0308); sub = this->+0x10c; sub == 0 → exit
/// (0x0319 je epilogue). save_flag = (sub byte +0x17 & 0x20) != 0
/// (0x0325); if !save_flag && b == 0 (arg [bp+0xa] byte, 0x033c) →
/// exit. L = *(far*)(sub+0x1c) ([`SUB_ITEMS_BASE`], 0x034c); di = 0;
/// A = L + 2 (0x0362 — the OFFSET half +2). Outer loop (test
/// 0x0401-0x041f: bound = be16(word L)+1, `ja` body): inner si loop
/// (test 0x03da-0x03fa: bound = be16(word A+4)+1): E = *(dword)(A+0xa)
/// (0x0373); if *(dword)(E+8) != 0 (0x03a1): seg37:0x0ddd(E->+8)
/// (0x03b4) and E->+8 = 0 (0x03bf); E += 0xc HUGE (0x03ce-0x03d7, the
/// KERNEL.113 carry form); si += 1; A += 0xe (0x03fd). After: if
/// save_flag: sub->+0x16 &= 0xdfff (0x0431 — clears [`DIRTY_0X2000`]);
/// this->vt+0x5c (0x0443 → [`ord9_save`]), add sp,4.
pub fn ord9_free_all<S: GridClassSys>(s: &mut S, this: FarPtr, b: u8) {
    s.chk(0x10); // 0x0308
    let sub = sub_of(s, this);
    if sub.0 == 0 {
        return; // 0x0319
    }
    let sseg = sub.0 >> 16;
    let soff = sub.0 & 0xffff;
    let save_flag = s.rd8(sseg, soff + 0x17) & SAVE_FLAG_0X20 != 0;
    if !save_flag && b == 0 {
        return; // 0x033c/0x0340
    }
    let l = fptr_at(s, sseg, soff + SUB_ITEMS_BASE);
    let bound = be16(rd16s(s, l)).wrapping_add(1); // 0x0401 inc-then-ja (0xffff wraps empty)
    let mut a = FarPtr(l.0 + 2); // 0x0362
    let mut di: u16 = 0;
    while di != bound {
        let n = be16(s.rd16(a.0 >> 16, (a.0 & 0xffff) + ITEM_COUNT)); // 0x03da
        let mut e = HugePtr::from_far(fptr_at(s, a.0 >> 16, (a.0 & 0xffff) + ITEM_BASE)); // 0x0373
        let mut si: u16 = 0;
        while si <= n {
            let hcell = FarPtr(e.far().0 + 8);
            if rd32s(s, hcell) != 0 {
                let hv = huge_at(s, hcell.0 >> 16, hcell.0 & 0xffff);
                s.hfree_d(hv); // 0x03b4
                wr32s(s, hcell, 0); // 0x03bf
            }
            si += 1;
            e.add(0xc); // 0x03ce-0x03d7
        }
        di += 1;
        a.0 = a.0.wrapping_add(0xe); // 0x03fd
    }
    if save_flag {
        let f = s.rd16(sseg, soff + SUB_FLAGS) & 0xdfff; // 0x0431
        s.wr16(sseg, soff + SUB_FLAGS, f);
        ord9_save(s, this); // 0x0443 vt+0x5c
    }
}

/// vt+0x40 — fn [0x0453,0x049f) 76B fx1, `ord9_get_flags_be`: chk(0);
/// sub == 0 → ax = 0 (0x0499 `xor ax,ax`); else ax = be16(word
/// sub+0x16) (0x0478-0x0495, the shl/sar form).
pub fn ord9_get_flags_be<S: GridClassSys>(s: &mut S, this: FarPtr) -> u16 {
    s.chk(0); // 0x045f
    let sub = sub_of(s, this);
    if sub.0 == 0 {
        return 0; // 0x0499
    }
    be16(s.rd16(sub.0 >> 16, (sub.0 & 0xffff) + SUB_FLAGS))
}

/// vt+0x44 — fn [0x049f,0x04e2) 67B fx1, `ord9_set_flags_be`: chk(0);
/// cx = [bp+0xa]; sub != 0 → word sub+0x16 = be16(cx) (0x04c1-0x04da,
/// the shl/sar form). void.
pub fn ord9_set_flags_be<S: GridClassSys>(s: &mut S, this: FarPtr, v: u16) {
    s.chk(0); // 0x04ab
    let sub = sub_of(s, this);
    if sub.0 != 0 {
        s.wr16(sub.0 >> 16, (sub.0 & 0xffff) + SUB_FLAGS, be16(v));
    }
}

/// vt+0x48 — fn [0x04e2,0x0514) 50B fx1, `ord9_get_id`: chk(0); sub ==
/// 0 → ax = 0xffff (0x050d `mov ax, 0xffff`); else ax = word sub+0x14
/// (0x0507) — the RAW id [`ord9_id_take`] stamped (not BE-swapped).
pub fn ord9_get_id<S: GridClassSys>(s: &mut S, this: FarPtr) -> u16 {
    s.chk(0); // 0x04ee
    let sub = sub_of(s, this);
    if sub.0 == 0 {
        return 0xffff; // 0x050d
    }
    s.rd16(sub.0 >> 16, (sub.0 & 0xffff) + SUB_ID)
}

/// vt+0x4c — fn [0x0514,0x05b2) 158B fx1 (walk 84B + the 0x0568..0x05b2
/// loop tail), `ord9_find_by_id`: THE CHAIN WALK. chk(8) (0x0521); cx = [bp+0xa] (id); prev = 0 ([bp-6]); p = this ([bp-0xa]); jmp test.
/// body (0x053b): sub = p->+0x10c; if sub->+0x14 == cx (0x0543): if
/// the out arg [bp+0xc] != 0 → *out = prev (0x0553, dword); return p
/// (dx:ax). tail (0x0568): sub = p->+0x10c; if sub != 0: prev = p
/// (0x0576); p = *(dword)(sub+0x10) (0x0586 — the [`REC_LINK`] lives
/// in the SUB). test (0x0594): p == 0 → 0; sub == 0 → 0 (0x05a5 `jne
/// body` else 0x05a7 `xor dx,ax`).
pub fn ord9_find_by_id<S: GridClassSys>(s: &mut S, this: FarPtr, id: u16, out: FarPtr) -> FarPtr {
    s.chk(8); // 0x0521
    let mut prev = FarPtr(0);
    let mut p = this;
    loop {
        // test 0x0594
        if p.0 == 0 {
            return FarPtr(0);
        }
        let sub = sub_of(s, p);
        if sub.0 == 0 {
            return FarPtr(0); // 0x05a7
        }
        // body 0x053b
        if s.rd16(sub.0 >> 16, (sub.0 & 0xffff) + SUB_ID) == id {
            if out.0 != 0 {
                wr32s(s, out, prev.0); // 0x0553
            }
            return p;
        }
        // tail 0x0568
        prev = p;
        p = fptr_at(s, sub.0 >> 16, (sub.0 & 0xffff) + REC_LINK); // 0x0586
    }
}

/// vt+0x50 — fn [0x05b2,0x05e9) 55B fx1, `ord9_set_next`: chk(0); sub
/// != 0 → *(dword)(sub+0x10) = [bp+0xa] (0x05dd/0x05e1). void.
pub fn ord9_set_next<S: GridClassSys>(s: &mut S, this: FarPtr, link: FarPtr) {
    s.chk(0); // 0x05be
    let sub = sub_of(s, this);
    if sub.0 != 0 {
        set_fptr_at(s, sub.0 >> 16, (sub.0 & 0xffff) + REC_LINK, link);
    }
}

/// vt+0x54 — fn [0x05e9,0x0622) 57B fx1 (walk 49B + the 0x061a..0x0622
/// ret-0 tail), `ord9_get_next`: chk(0); sub == 0 → dx:ax = 0 (0x061a
/// `xor dx,dx; xor ax,ax` — the gap tail); else dx:ax =
/// *(dword)(sub+0x10) (0x060e/0x0612).
pub fn ord9_get_next<S: GridClassSys>(s: &mut S, this: FarPtr) -> FarPtr {
    s.chk(0); // 0x05f5
    let sub = sub_of(s, this);
    if sub.0 == 0 {
        return FarPtr(0);
    }
    fptr_at(s, sub.0 >> 16, (sub.0 & 0xffff) + REC_LINK)
}

/// the near-called helper fn [0x0622,0x063e) 28B fx1 (NOT a grid
/// target — [`ord9_open`] calls it at 0x07a4 `push cs; call 0x0622`):
/// chk(0) (0x062e); ax = word ds:[0x1230]; word ds:[0x1230] += 1
/// (0x0633/0x0636 — the DGROUP ticket counter, post-increment read).
pub fn ord9_id_take<S: GridClassSys>(s: &mut S) -> u16 {
    s.chk(0); // 0x062e
    let v = s.rd16(0, DGROUP_TICKET_1230); // ds = DGROUP
    s.wr16(0, DGROUP_TICKET_1230, v.wrapping_add(1)); // 0x0636
    v
}

/// vt+0x58 — fn [0x063e,0x0bce) 1424B fx4, `ord9_open`: THE SUB-RECORD
/// OPENER. chk(0x46) (0x064b); sub = this->+0x10c; sub != 0 → return
/// (0x065c `jne` epilogue). PATH A — the descriptor read (0x0660):
/// this->vt+0x24 (0x0671 → 0x0f68) with (this, 0L, 1); buf[0x10] at
/// [bp-0x48]; this->vt+0x30 (0x068c → 0x109b) with (this, &buf,
/// 0x10L) → r = ax ([bp-8]); r != 0 → 0x0ac4: if r != 0xffd9 (0x0ac4
/// `cmp word [bp-8], 0xffd9` / `jne`) → return; else THE NULL-SUB
/// FALLBACK (0x0acc): sub = seg22:0x054e(0x28L) (0x0acf); sub+0 = 0x10000
/// (0x0ae0), sub+4 = 0x10000 (0x0aeb), sub+8 = 0 (0x0af7), sub+0xc =
/// 0 (0x0b00), sub+0x10 = 0 (0x0b0f); id = push cs; call 0x0622
/// (0x0b19 — [`ord9_id_take`]) → sub+0x14 (0x0b1f); sub+0x16 = 0
/// (0x0b26); items = seg22:0x03dd(0x10L) (0x0b2f) → sub+0x18
/// (0x0b83/0x0b8d); seg37:0x0fd1(items) (0x0b43) → sub+0x1c =
/// *(dword)items (0x0b8f); pool = seg22:0x03dd(0L) (0x0b59) → sub+0x20
/// (0x0b9b/0x0ba7 via [bp-0x1c]); seg37:0x0fd1(pool) (0x0b6d) →
/// sub+0x24 = *(dword)pool (0x0b9f); *(word)items_base = 0xffff
/// (0x0bb3); this->+0x10c = sub (0x0bbf); return. PATH B — the real
/// open (r == 0): size = be32(dword buf+0xc) (0x069e-0x06ea); data =
/// seg22:0x054e(sizeL) (0x06f2); data == 0 → return (0x0705 je —
/// leak-free); this->vt+0x24 with (this, be32(dword buf+4), 1)
/// (0x0765 — the file KEY seek); this->vt+0x30 with (this, data,
/// sizeL) (0x0782) → r2; r2 != 0 → seg37:0x0833(data) (0x07c0), data = 0 (0x07c8), this->+0x10c = 0 (0x0ab7 — the je 0x0ab4 fallthrough) + return; new = seg22:0x054e(0x28L) (0x07dc); delta = size -
/// be16(word data+0x1a) (0x07ed-0x0812); seg1:0x480f(src = data, dst = new, cx = 0x10) (0x0825 — the head copy, callee-pops); new+0x10 = 0 (0x082d); new+0x14 = word data+0x14 (0x0840); new+0x16 = word
/// data+0x16 (0x084e); P = data + be16(word data+0x18) (0x0859-0x0878 —
/// the plain word add, no carry form — BYTE LAW round 86: `add ax,
/// [bp-0xc]` @0x0872 (`03 46 f4`), the dx segment half passed through
/// UNCHANGED @0x086f, result stored [bp-0x12]:[bp-0x14] @0x0875/0x0878);
/// cnt =
/// be16(word P) (0x087e); items = seg22:0x03dd(((cnt+1) as u32)*0xe + 2) (0x089b); seg37:0x0fd1(items) (0x08b9) → ibase = *(dword)items
/// (0x08c8); Q = data + be16(word data+0x1a) HUGE (0x08e9-0x08f9 —
/// the full KERNEL.113 carry form); tail = seg22:0x03dd(deltaL)
/// (0x0903); seg37:0x0fd1(tail) (0x0917) → tbase = *(dword)tail
/// (0x0926); new+0x18 = items (0x0931); new+0x1c = ibase (0x093d);
/// new+0x20 = tail (0x0949); new+0x24 = tbase (0x0955); *(word)ibase = word P (0x095d-0x0963 — the count stamp); si = 0; A = P + 2
/// (0x096e); B = ibase + 2 (0x097d); the copy loop (test 0x0a5b-0x0a79,
/// bound be16(word P)+1 `ja` body): n = be16(word A+4) (0x098c);
/// *(dword)B = *(dword)A (0x09b6-0x09bd); word B+4 = word A+4
/// (0x09c4-0x09cb); blk = seg22:0x03dd(((n+1) as u32)*0xc) (0x09d3);
/// B->+6 = blk (0x09de); seg37:0x0fd1(blk) (0x09f1) → B->+0xa =
/// *(dword)blk (0x09fc-0x0a07); seg37:0x103c(src = P + be16(word
/// A+6) HUGE (0x0a1e-0x0a48), dst = B->+0xa, size = blkL?? — pushes:
/// delta?? — the 12 bytes are (src, dst, size) with size = the
/// [bp-0x38] ((n+1)*0xc) dword pushed FIRST (0x09cf cell) — see the
/// arg law on [`GridClassSys::hcopy`]) (0x0a4a); si += 1; A += 8
/// (0x0a53); B += 0xe (0x0a57). After: seg37:0x103c(src = Q, dst =
/// tbase, size = deltaL) (0x0a8d — the tail copy); this->+0x10c = new
/// (0x0a9c); seg37:0x0833(data) (0x0aa8); return.
pub fn ord9_open<S: GridClassSys>(s: &mut S, this: FarPtr) {
    s.chk(0x46); // 0x064b
    let tseg = this.0 >> 16;
    let toff = this.0 & 0xffff;
    if sub_of(s, this).0 != 0 {
        return; // 0x065c
    }
    // PATH A — the descriptor read.
    s.vt24(this, 0, 1); // 0x0671
    let buf = s.stack_cell(0x48, 0x10); // 0x067c lea ax,[bp-0x48]
    let r = s.vt30(this, buf, 0x10); // 0x068c
    if r != 0 {
        if r != 0xffd9 {
            return; // 0x0ac4/0x0ac8
        }
        // THE NULL-SUB FALLBACK 0x0acc
        let sub = s.halloc_a(0x28); // 0x0acf
        let sseg = sub.seg as u32;
        let soff = sub.off as u32;
        s.wr32(sseg, soff, SUB_HEAD_10000); // 0x0ae0
        s.wr32(sseg, soff + 4, SUB_HEAD_10000); // 0x0aeb
        s.wr32(sseg, soff + 8, 0); // 0x0af7
        s.wr32(sseg, soff + 0xc, 0); // 0x0b00
        s.wr32(sseg, soff + 0x10, 0); // 0x0b0f
        let id = ord9_id_take(s); // 0x0b19
        s.wr16(sseg, soff + SUB_ID, id); // 0x0b1f
        s.wr16(sseg, soff + SUB_FLAGS, 0); // 0x0b26
        let items = s.halloc_b(0x10); // 0x0b2f
        set_huge_at(s, sseg, soff + SUB_ITEMS, items);
        s.hlock(items); // 0x0b43
        let ibase = rd32s(s, items.far()); // 0x0b4e
        set_fptr_at(s, sseg, soff + SUB_ITEMS_BASE, FarPtr(ibase)); // 0x0b8f
        let pool = s.halloc_b(0); // 0x0b59
        set_huge_at(s, sseg, soff + SUB_POOL, pool);
        s.hlock(pool); // 0x0b6d
        let pbase = rd32s(s, pool.far()); // 0x0b78
        set_fptr_at(s, sseg, soff + SUB_POOL_BASE, FarPtr(pbase)); // 0x0b9f
        wr16s(s, FarPtr(ibase), 0xffff); // 0x0bb3
        set_fptr_at(s, tseg, toff + REC_SUB, sub.far()); // 0x0bbf
        return;
    }
    // PATH B — the real open.
    let size = be32(s.rd32(buf.0 >> 16, (buf.0 & 0xffff) + 0xc)); // 0x069e
    let data = s.halloc_a(size); // 0x06f2
    if data.zero() {
        return; // 0x0705
    }
    let key = be32(s.rd32(buf.0 >> 16, (buf.0 & 0xffff) + 4)); // 0x070b
    s.vt24(this, key, 1); // 0x0765
    let r2 = s.vt30(this, data.far(), size); // 0x0782
    if r2 != 0 {
        s.hfree_8(data); // 0x07c0
        set_fptr_at(s, tseg, toff + REC_SUB, FarPtr(0)); // 0x0ab7
        return;
    }
    let new = s.halloc_a(0x28); // 0x07dc
    let nseg = new.seg as u32;
    let noff = new.off as u32;
    let hdr_cnt = be16(rd16h(s, data, 0x1a)); // 0x07ed
    let delta = size.wrapping_sub(hdr_cnt as u32); // 0x080f
    s.fcopy(data.far(), new.far(), 0x10); // 0x0825
    s.wr32(nseg, noff + 0x10, 0); // 0x082d
    let d14 = rd16h(s, data, 0x14);
    s.wr16(nseg, noff + 0x14, d14); // 0x0840
    let d16 = rd16h(s, data, 0x16);
    s.wr16(nseg, noff + 0x16, d16); // 0x084e
    // P = data + be16(word data+0x18) — the plain word add (0x0872).
    let p = HugePtr {
        off: data.off.wrapping_add(be16(rd16h(s, data, 0x18))),
        seg: data.seg,
    };
    let cnt = be16(rd16h(s, p, 0)); // 0x087e
    let items = s.halloc_b((cnt as u32 + 1) * 0xe + 2); // 0x089b
    s.hlock(items); // 0x08b9
    let ibase = rd32s(s, items.far()); // 0x08c8
    let mut q = HugePtr { off: data.off, seg: data.seg };
    q.add(be16(rd16h(s, data, 0x1a))); // 0x08e9-0x08f9 AHSHIFT
    let tail = s.halloc_b(delta); // 0x0903
    s.hlock(tail); // 0x0917
    let tbase = rd32s(s, tail.far()); // 0x0926
    set_huge_at(s, nseg, noff + SUB_ITEMS, items); // 0x0931
    set_fptr_at(s, nseg, noff + SUB_ITEMS_BASE, FarPtr(ibase)); // 0x093d
    set_huge_at(s, nseg, noff + SUB_POOL, tail); // 0x0949
    set_fptr_at(s, nseg, noff + SUB_POOL_BASE, FarPtr(tbase)); // 0x0955
    wr16s(s, FarPtr(ibase), p.off); // 0x095d *(word)ibase = word P
    let mut a = HugePtr { off: p.off.wrapping_add(2), seg: p.seg }; // 0x096e
    let mut b = HugePtr { off: (ibase as u16).wrapping_add(2), seg: (ibase >> 16) as u16 }; // 0x097d
    let mut si: u16 = 0;
    loop {
        // test 0x0a5b
        if be16(rd16h(s, p, 0)).wrapping_add(1) <= si {
            break;
        }
        let n = be16(rd16h(s, a, ITEM_COUNT)); // 0x098c
        let av = rd32s(s, a.far()); // 0x09b6
        wr32s(s, b.far(), av); // 0x09bd
        let aw = rd16h(s, a, ITEM_COUNT); // 0x09c4
        wr16h(s, b, ITEM_COUNT, aw); // 0x09cb
        let blk = s.halloc_b((n as u32 + 1) * 0xc); // 0x09d3
        set_huge_at(s, b.seg as u32, b.off as u32 + ITEM_BLOCK, blk); // 0x09de
        s.hlock(blk); // 0x09f1
        let bb = rd32s(s, blk.far()); // 0x0a00
        set_fptr_at(s, b.seg as u32, b.off as u32 + ITEM_BASE, FarPtr(bb)); // 0x0a07
        let mut src = HugePtr { off: p.off, seg: p.seg };
        src.add(be16(rd16h(s, a, 6))); // 0x0a1e-0x0a48
        s.hcopy(src, HugePtr::from_far(FarPtr(bb)), (n as u32 + 1) * 0xc); // 0x0a4a
        si += 1;
        a.add(8); // 0x0a53
        b.add(0xe); // 0x0a57
    }
    s.hcopy(q, HugePtr::from_far(FarPtr(tbase)), delta); // 0x0a8d
    set_fptr_at(s, tseg, toff + REC_SUB, new.far()); // 0x0a9c
    s.hfree_8(data); // 0x0aa8
}

/// vt+0x5c — fn [0x0bce,0x1057) 1161B fx3, `ord9_save`: THE SUB-RECORD
/// WRITER (the [`ord9_open`] mirror). chk(0x42) (0x0bdb); sub == 0 →
/// return (0x0beb je). total = 0 ([bp-0x18]); this->vt+0x24 with
/// (this, be32(dword sub+4), 1) (0x0c77); hdr[0x1c] at [bp-0x44]:
/// this->vt+0x38 with (this, &hdr, 0x1cL) (0x0c92); total += 0x1c
/// (0x0c99); base = total ([bp-0x1c], 0x0c9e); L = *(far*)(sub+0x1c)
/// (0x0cae); w = word L → [bp-8] (0x0cbf); this->vt+0x38 with (this,
/// &w, 2L) (0x0cd9); total += 2 (0x0ce0); total += (be16(word L)+1)
/// << 3 (0x0ce5-0x0d09); loop 1 — the item headers (A = L+2, stride
/// 0xe, bound be16(word L)+1, test 0x0dab-0x0dc9): n = be16(word A+4)
/// (0x0d24); sz = ((n+1) as u32)*0xc (0x0d3e); head[8] = { *(dword)A,
/// word A+4 RAW, be16(low word (total - base)) } (0x0d4b-0x0d80 — the
/// third word the item's file OFFSET); this->vt+0x38 with (this,
/// &head, 8L) (0x0d97); total += sz (0x0d9e). loop 2 — the entries
/// (test 0x0e31-0x0e4d): this->vt+0x38 with (this, *(far*)(A+0xa),
/// szL) (0x0e25). final = total ([bp-0x20], 0x0e51); pool_len =
/// seg37:0x0e33(sub->+0x20) (0x0e69); this->vt+0x38 with (this,
/// *(far*)(sub+0x24), pool_lenL) (0x0e9e); total += pool_len (0x0ea9);
/// sub+0xc = be32(total) (0x0ead-0x0f01 — the BE size stamp);
/// seg1:0x480f(src = sub, dst = &hdr, cx = 0x10) (0x0f1b — the head
/// staging); the stamp cells [bp-0x34..-0x28) computed and dead (0x0f20-0x0f6f:
/// dword 0, word 0xffff, word sub->+0x16, word be16(low base), word
/// be16(low final) — no consumer, a compiler artifact);
/// this->vt+0x24 with (this, be32(dword sub+4), 1) (0x0ff2);
/// this->vt+0x38 with (this, &hdr, 0x1cL) (0x100d — the WRITE-back);
/// this->vt+0x24 with (this, 0L, 1) (0x1025 — the rewind);
/// this->vt+0x38 with (this, sub, 0x10L) (0x1048 — the staged head
/// streamed into the SUB); return.
pub fn ord9_save<S: GridClassSys>(s: &mut S, this: FarPtr) {
    s.chk(0x42); // 0x0bdb
    let sub = sub_of(s, this);
    if sub.0 == 0 {
        return; // 0x0beb
    }
    let sseg = sub.0 >> 16;
    let soff = sub.0 & 0xffff;
    let mut total: u32 = 0;
    let key = be32(s.rd32(sseg, soff + REC_BASE));
    s.vt24(this, key, 1); // 0x0c77
    let hdr = s.stack_cell(0x44, 0x1c); // 0x0c82 lea ax,[bp-0x44]
    s.vt38(this, hdr, 0x1c); // 0x0c92
    total += 0x1c; // 0x0c99
    let base = total; // [bp-0x1c]
    let l = fptr_at(s, sseg, soff + SUB_ITEMS_BASE); // 0x0cae
    let cnt = be16(rd16s(s, l));
    let wcell = s.stack_cell(0x08, 2); // 0x0cc9 lea ax,[bp-0x08]
    s.vt38(this, wcell, 2); // 0x0cd9
    total += 2; // 0x0ce0
    total += (cnt as u32 + 1) << 3; // 0x0ce5-0x0d09
    // loop 1 — the item headers
    let mut a = FarPtr(l.0 + 2);
    let bound = cnt.wrapping_add(1); // the inc-then-ja law (0xffff wraps empty)
    let mut si: u16 = 0;
    while si != bound {
        let n = be16(s.rd16(a.0 >> 16, (a.0 & 0xffff) + ITEM_COUNT)); // 0x0d24
        let sz = (n as u32 + 1) * 0xc; // 0x0d3e
        let list = rd32s(s, a); // 0x0d4e
        let cw = s.rd16(a.0 >> 16, (a.0 & 0xffff) + ITEM_COUNT); // 0x0d59 RAW
        let off_be = be16((total - base) as u16); // 0x0d60-0x0d80
        let head = s.stack_cell(0x14, 8); // 0x0d87 lea ax,[bp-0x14]
        s.wr32(head.0 >> 16, head.0 & 0xffff, list);
        s.wr16(head.0 >> 16, (head.0 & 0xffff) + 4, cw);
        s.wr16(head.0 >> 16, (head.0 & 0xffff) + 6, off_be);
        s.vt38(this, head, 8); // 0x0d97
        total += sz; // 0x0d9e
        si += 1;
        a.0 = a.0.wrapping_add(0xe);
    }
    // loop 2 — the entries
    let mut a = FarPtr(l.0 + 2);
    let mut si: u16 = 0;
    while si != bound {
        let n = be16(s.rd16(a.0 >> 16, (a.0 & 0xffff) + ITEM_COUNT)); // 0x0de3
        let sz = (n as u32 + 1) * 0xc; // 0x0dfd
        let eb = fptr_at(s, a.0 >> 16, (a.0 & 0xffff) + ITEM_BASE);
        s.vt38(this, eb, sz); // 0x0e25
        si += 1;
        a.0 = a.0.wrapping_add(0xe);
    }
    let final_ = total; // [bp-0x20]
    let pool = huge_at(s, sseg, soff + SUB_POOL);
    let pool_len = s.hlen(pool); // 0x0e69
    let pb = fptr_at(s, sseg, soff + SUB_POOL_BASE);
    s.vt38(this, pb, pool_len); // 0x0e9e
    total += pool_len; // 0x0ea9
    s.wr32(sseg, soff + REC_SIZE, be32(total)); // 0x0ead-0x0f01
    s.fcopy(sub, hdr, 0x10); // 0x0f1b
    // the dead stamp cells 0x0f20-0x0f6f: dword 0 / word 0xffff /
    // word sub->+0x16 / word be16(low base) / word be16(low final).
    let _ = (base, final_, final_ as u16, s.rd16(sseg, soff + SUB_FLAGS));
    let key = be32(s.rd32(sseg, soff + REC_BASE));
    s.vt24(this, key, 1); // 0x0ff2
    s.vt38(this, hdr, 0x1c); // 0x100d
    s.vt24(this, 0, 1); // 0x1025
    s.vt38(this, sub, 0x10); // 0x1048
}

/// vt+0x60 — fn [0x1057,0x114e) 247B fx2, `ord9_release_entries`: THE
/// ENTRY RELEASE WALK. chk(0xc) (0x1064); sub == 0 → return (0x1075
/// je). L = *(far*)(sub+0x1c); di = 0; A = L + 2. Outer loop (test
/// 0x1123-0x1141, bound be16(word L)+1): inner si loop (test
/// 0x10fc-0x111a, bound be16(word A+4)+1): E = *(dword)(A+0xa)
/// (0x10a8); *(dword)(E+8) = 0 (0x10b6); if (byte E+4 & 4) != 0
/// (0x10c2 `test byte ptr es:[bx+4], 4`): this->vt+0xa8 (0x10e2 →
/// [`ord9_ensure_handle`]) with (this, E, *(dword)A — the ITEM's list
/// key); E += 0xc HUGE (0x10f0-0x10f9, the KERNEL.113 carry); si += 1;
/// A += 0xe (0x111f).
pub fn ord9_release_entries<S: GridClassSys>(s: &mut S, this: FarPtr) {
    s.chk(0xc); // 0x1064
    let sub = sub_of(s, this);
    if sub.0 == 0 {
        return;
    }
    let l = fptr_at(s, sub.0 >> 16, (sub.0 & 0xffff) + SUB_ITEMS_BASE);
    let bound = be16(rd16s(s, l)).wrapping_add(1); // the inc-then-ja law (0xffff wraps empty)
    let mut di: u16 = 0;
    let mut a = FarPtr(l.0 + 2);
    while di != bound {
        let n = be16(s.rd16(a.0 >> 16, (a.0 & 0xffff) + ITEM_COUNT));
        let nbound = n.wrapping_add(1);
        let mut e = HugePtr::from_far(fptr_at(s, a.0 >> 16, (a.0 & 0xffff) + ITEM_BASE)); // 0x10a8
        let key = rd32s(s, a); // 0x10cc
        let mut si: u16 = 0;
        while si != nbound {
            wr32s(s, FarPtr(e.far().0 + 8), 0); // 0x10b6
            if rd8h(s, e, ENTRY_FLAGS) & 4 != 0 {
                ord9_ensure_handle(s, this, e.far(), key); // 0x10e2
            }
            si += 1;
            e.add(0xc); // 0x10f0-0x10f9
        }
        di += 1;
        a.0 = a.0.wrapping_add(0xe); // 0x111f
    }
}

/// vt+0x64 — fn [0x114e,0x11ae) 96B fx1 (walk 87B + the 0x11a5 ret-0
/// tail), `ord9_item_count`: chk(4); sub == 0 → 0 (0x116a je the gap
/// tail `xor ax,ax`); else ax = be16(word *(far*)(sub+0x1c)) + 1
/// (0x1185-0x119d).
pub fn ord9_item_count<S: GridClassSys>(s: &mut S, this: FarPtr) -> u16 {
    s.chk(4); // 0x115b
    let sub = sub_of(s, this);
    if sub.0 == 0 {
        return 0;
    }
    let l = fptr_at(s, sub.0 >> 16, (sub.0 & 0xffff) + SUB_ITEMS_BASE);
    be16(rd16s(s, l)).wrapping_add(1) // 0x119d
}

/// vt+0x68 — fn [0x11ae,0x1241) 147B fx1, `ord9_item_list`: chk(4);
/// cx = [bp+0xe] (the 1-BASED index); sub == 0 → *out = 0 (0x122f);
/// cx < 1 (0x11e8 `jl`, signed) → *out = 0; be16(word L)+1 < cx
/// (0x1208 `jb`) → *out = 0; else *out = *(dword)(L + cx*0xe - 0xc)
/// (0x120c `imul ax, ax, 0xe` / 0x1214 `es:[bx-0xc]` — item cx's +0
/// dword).
pub fn ord9_item_list<S: GridClassSys>(s: &mut S, this: FarPtr, out: FarPtr, idx: u16) {
    s.chk(4); // 0x11bb
    let sub = sub_of(s, this);
    if sub.0 == 0 {
        wr32s(s, out, 0); // 0x122f
        return;
    }
    let l = fptr_at(s, sub.0 >> 16, (sub.0 & 0xffff) + SUB_ITEMS_BASE);
    let count = be16(rd16s(s, l));
    if (idx as i32) < 1 || count.wrapping_add(1) < idx {
        wr32s(s, out, 0); // 0x1222
        return;
    }
    let v = s.rd32(l.0 >> 16, (l.0 & 0xffff).wrapping_add(idx as u32 * 0xe).wrapping_sub(0xc));
    wr32s(s, out, v); // 0x121c
}

/// vt+0x6c — fn [0x1241,0x12d2) 145B fx1 (walk 97B + the 0x12a2 loop
/// tail), `ord9_find_item`: chk(8) (0x124e); sub == 0 → dx:ax = 0
/// (0x12c7); A = L + 2; cx = 0; loop (test 0x12a7-0x12c5, bound
/// be16(word L)+1 `ja` body): if *(dword)A == [bp+0xa] (0x128f) →
/// return A; cx += 1 (0x12a2); A += 0xe (0x12a3); exhausted → 0
/// (0x12c7 `xor dx,ax`).
pub fn ord9_find_item<S: GridClassSys>(s: &mut S, this: FarPtr, key: u32) -> FarPtr {
    s.chk(8); // 0x124e
    let sub = sub_of(s, this);
    if sub.0 == 0 {
        return FarPtr(0);
    }
    let l = fptr_at(s, sub.0 >> 16, (sub.0 & 0xffff) + SUB_ITEMS_BASE);
    let bound = be16(rd16s(s, l)).wrapping_add(1); // the inc-then-ja law (0xffff wraps empty)
    let mut a = FarPtr(l.0 + 2);
    for _ in 0..bound {
        if rd32s(s, a) == key {
            return a;
        }
        a.0 = a.0.wrapping_add(0xe); // 0x12a3
    }
    FarPtr(0) // 0x12c7
}

/// vt+0x8c — fn [0x192d,0x194c) 31B fx1, `ord9_get_q`: chk(0); return
/// *(dword)[bp+0xa] (0x1941/0x1945 — NO this arg; a pure reader of
/// the caller's far ptr).
pub fn ord9_get_q<S: GridClassSys>(s: &mut S, p: FarPtr) -> u32 {
    s.chk(0); // 0x1939
    rd32s(s, p)
}

/// vt+0x90 — fn [0x194c,0x196a) 30B fx1, `ord9_get_type`: chk(0);
/// return byte [bp+0xa]->+4 (0x1960-0x1964, `mov ah, 0`).
pub fn ord9_get_type<S: GridClassSys>(s: &mut S, p: FarPtr) -> u8 {
    s.chk(0); // 0x1958
    s.rd8(p.0 >> 16, (p.0 & 0xffff) + 4)
}

/// vt+0x94 — fn [0x196a,0x1989) 31B fx1, `ord9_set_type`: chk(0);
/// byte [bp+0xa]->+4 = [bp+0xe] (0x197e-0x1981).
pub fn ord9_set_type<S: GridClassSys>(s: &mut S, p: FarPtr, b: u8) {
    s.chk(0); // 0x1976
    s.wr8(p.0 >> 16, (p.0 & 0xffff) + 4, b);
}

/// vt+0xa8 — fn [0x1d11,0x1d92) 129B fx1, `ord9_ensure_handle`: chk(0)
/// (0x1d1d); byte this->+0x114 == 0 → return (0x1d2a — the
/// [`REC_MASTER`] gate). h = *(dword)(entry+8); h == 0 → 0x1d73; else
/// if *(dword)h == 0 (0x1d42): this->vt+0xa4 (0x1d69 → 0x0997) with
/// (this, entry, arg [bp+0xe], &entry->+8) (16 bytes); return. The
/// alloc path (0x1d73): entry->+8 != 0 → return (0x1d7c `jne`);
/// ax:dx = seg37:0x0cea() (0x1d7e — no args) → entry->+8 = dx:ax
/// (0x1d86).
pub fn ord9_ensure_handle<S: GridClassSys>(s: &mut S, this: FarPtr, entry: FarPtr, arg: u32) {
    s.chk(0); // 0x1d1d
    if s.rd8(this.0 >> 16, (this.0 & 0xffff) + REC_MASTER) == 0 {
        return; // 0x1d2e
    }
    let hcell = FarPtr(entry.0 + ENTRY_HANDLE);
    let h = rd32s(s, hcell);
    if h != 0 {
        if rd32s(s, FarPtr(h)) == 0 {
            s.vt_a4(this, entry, arg, hcell); // 0x1d69
        }
        return; // 0x1d71
    }
    // 0x1d73-0x1d7c re-tests the same cell (h == 0 here, vacuously
    // true) — the alloc path:
    let nh = s.halloc_handle(); // 0x1d7e seg37:0x0cea()
    wr32s(s, hcell, nh); // 0x1d86
}

/// vt+0xb0 — fn [0x1dc9,0x2047) 638B fx2, `ord9_flush_entry`: THE
/// ENTRY FLUSH. chk(0x12) (0x1dd6); si = 0; entry = [bp+0xa], ctx =
/// [bp+0xe] (far). Gates: byte entry+4 & 2 == 0 → return si (0x2039);
/// entry->+8 == 0 → return (0x1df3); *(dword)entry->+8 == 0 → return
/// (0x1e03). color = (byte entry+5 << 16) | (byte entry+6 << 8) |
/// byte entry+7 (0x1e0a-0x1e30); if color == 0xffffff (0x1e34): si =
/// this->vt+0xd0 (0x1e50 → [`ord9_seek_color`]) with (this, entry);
/// color re-read (0x1e5a-0x1e83). if si == 0 → return si (0x1e8d
/// jne 0x2031). base = be32(dword sub+0) (0x1e91-0x1efd); ok = 0; if
/// this->+0x110 != 0 (0x1f04): ok = es:[this+0x110](ctx, entry->+8, 2) (0x1f24 — the RECORD FIELD callback, add sp,0xa) → byte
/// [bp-0xf]. size = seg37:0x0e33(entry->+8) (0x1f3a); this->vt+0x24
/// with (this, base + color, 1) (0x1f67 — the seek past the 4-byte
/// length prefix); len_be = be32(size) at [bp-0xe]; this->vt+0x38
/// with (this, &len_be, 4L) (0x1fd2); si = ax (0x1fd9); si == 0 →
/// this->vt+0x38 with (this, *(dword)entry->+8 (the block far —
/// 0x1fe3-0x1fea), sizeL) (0x1ffd — the data write); if this->+0x110
/// != 0 (0x2007) && ok != 0 (0x2010): es:[this+0x110](ctx, entry->+8, 1) (0x202d); entry byte +4 &= 0xfd (0x2038 — clears bit 1).
/// return si.
pub fn ord9_flush_entry<S: GridClassSys>(s: &mut S, this: FarPtr, entry: FarPtr, ctx: FarPtr) -> u16 {
    s.chk(0x12); // 0x1dd6
    let mut si: u16 = 0;
    if s.rd8(entry.0 >> 16, (entry.0 & 0xffff) + ENTRY_FLAGS) & 2 == 0 {
        return si; // 0x2039
    }
    let hcell = FarPtr(entry.0 + ENTRY_HANDLE);
    let h = rd32s(s, hcell);
    if h == 0 || rd32s(s, FarPtr(h)) == 0 {
        return si; // 0x1df3/0x1e03
    }
    let e = entry.0 & 0xffff;
    let eseg = entry.0 >> 16;
    let color_of = |s: &mut S| -> u32 {
        ((s.rd8(eseg, e + 5) as u32) << 16)
            | ((s.rd8(eseg, e + 6) as u32) << 8)
            | (s.rd8(eseg, e + 7) as u32)
    };
    let mut color = color_of(s); // 0x1e0a
    if color == COLOR_UNSET {
        si = ord9_seek_color(s, this, entry); // 0x1e50 vt+0xd0
        color = color_of(s); // 0x1e5a
    }
    if si == 0 {
        return si; // 0x1e8d
    }
    let sub = sub_of(s, this);
    let base = be32(s.rd32(sub.0 >> 16, sub.0 & 0xffff)); // 0x1e91 sub+0
    let mut ok: u8 = 0;
    let cb = rd32s(s, FarPtr(this.0 + REC_CB));
    if cb != 0 {
        let blk2 = huge_at(s, eseg, e + ENTRY_HANDLE);
        ok = s.rec110(ctx.0, blk2, 2); // 0x1f24
    }
    let block = huge_at(s, eseg, e + ENTRY_HANDLE);
    let size = s.hlen(block); // 0x1f3a
    s.vt24(this, base.wrapping_add(color), 1); // 0x1f67
    let lcell = s.stack_cell(0x0e, 4); // 0x1fc2 lea ax,[bp-0x0e]
    s.wr32(lcell.0 >> 16, lcell.0 & 0xffff, be32(size)); // 0x1fba
    si = s.vt38(this, lcell, 4); // 0x1fd2; si = ax (0x1fd9)
    if si == 0 {
        s.vt38(this, block.far(), size); // 0x1ffd — the data write
    }
    if cb != 0 && ok != 0 {
        s.rec110(ctx.0, block, 1); // 0x202d
        let f = s.rd8(eseg, e + ENTRY_FLAGS) & 0xfd; // 0x2038
        s.wr8(eseg, e + ENTRY_FLAGS, f);
    }
    si
}

/// vt+0xb4 — fn [0x2047,0x2068) 33B fx1, `ord9_clear_handle`: chk(0);
/// *(dword)(entry+8) = 0 (0x205b). void.
pub fn ord9_clear_handle<S: GridClassSys>(s: &mut S, entry: FarPtr) {
    s.chk(0); // 0x2053
    wr32s(s, FarPtr(entry.0 + ENTRY_HANDLE), 0);
}

/// vt+0xb8 — fn [0x2068,0x20a7) 63B fx1, `ord9_free_block`: chk(0); if
/// *(dword)(entry+8) != 0: seg37:0x0ddd(entry->+8) (0x2090); entry->+8 = 0 (0x209a). void.
pub fn ord9_free_block<S: GridClassSys>(s: &mut S, entry: FarPtr) {
    s.chk(0); // 0x2074
    let hcell = FarPtr(entry.0 + ENTRY_HANDLE);
    let h = rd32s(s, hcell);
    if h != 0 {
        s.hfree_d(HugePtr::from_far(FarPtr(h))); // 0x2090
        wr32s(s, hcell, 0); // 0x209a
    }
}

/// vt+0xbc — fn [0x20a7,0x231a) 627B fx16, `ord9_delete_entry`: THE
/// ENTRY DELETER. chk(0); entry = [bp+0xa] (the handle INTO the
/// chunk's entry block), chunk = [bp+0xe]. n = be16(word chunk+4) + 1
/// (0x20d7); len = seg37:0x0e33(chunk->+6) (0x20e4); idx = ((linear
/// of chunk->+0xa base) - (linear of entry)) / 12 — the bytes compute
/// ((base.seg>>3 - entry.seg):(base.off - entry.off)) then `idiv 0xc`
/// (0x2102-0x2127) — SIGNED, so the direction rides the caller — BYTE
/// LAW round 86: `cdq; idiv ebx` @0x2122-0x2126 (`66 99 66 f7 fb`),
/// the [VERIFY-decode 0x2127] retires; rem = len - idx (0x2129 `66 2b d0`);
/// seg37:0x103c(src = entry, dst = entry + 0xc HUGE (0x2134-0x2148, the
/// AHSHIFT form — BYTE LAW round 86 byte-exact: `xor ax,ax; mov dx,0xc;
/// add dx,[bp+0xa]; adc ax,0; mov cx,0xffff; shl ax,cl; add ax,[bp+0xc]`
/// — the 0xc offset carry captured by adc, hoisted into the segment
/// half),
/// size = rem) (0x2149 — THE DELETE shift); seg37:0x0fe6(chunk->+6)
/// (0x215c); seg37:0x0e6c(chunk->+6, seg37:0x0e33(chunk->+6) - 0xc)
/// (0x216f-0x2191 — the shrink); seg37:0x0fd1(chunk->+6) (0x21a4) →
/// chunk->+0xa = *(dword)blk (0x21ac-0x21ba — the base refresh); si
/// -= 1; word chunk+4 = be16(si - 1) (0x21bf-0x21d8 — the stored n-1
/// count); if si < 0 (0x21de `jge` — the chunk emptied):
/// seg37:0x0fe6(chunk->+6) (0x21ed); seg37:0x0ddd(chunk->+6) (0x2200
/// — THE CHUNK FREE). The outer list (this->sub+0x18): len2 =
/// seg37:0x0e33(sub->+0x18) (0x2218); idx2 = (word sub+0x1c + 2 -
/// word chunk) / 0xe (0x2233-0x2253 — the plain offsets, `idiv`);
/// rem2 = len2 - idx2 (0x2258); seg37:0x103c(src = chunk, dst = chunk + 0xe (the plain word add — BYTE LAW round 86:
/// `mov ax,[bp+0xe]; add ax,0xe` @0x2263-0x2268 (`05 0e 00`), no adc,
/// no carry form — the [VERIFY-decode 0x2266] retires),
/// size = rem2) (0x226d — THE ITEM shift);
/// seg37:0x0fe6(sub->+0x18) (0x2285); seg37:0x0e6c(sub->+0x18,
/// seg37:0x0e33(sub->+0x18) - 0xe) (0x229d-0x22c4); seg37:0x0fd1(sub->+0x18)
/// (0x22dc) → sub+0x1c = *(dword)(*(dword)sub+0x18) (0x22ec-0x2303 —
/// the L refresh); sub->+0x16 |= 0x2000 (0x230f — THE DIRTY stamp).
/// void (no ax set — 0x2315 pop si; retf).
pub fn ord9_delete_entry<S: GridClassSys>(s: &mut S, this: FarPtr, entry: HugePtr, chunk: FarPtr) {
    s.chk(0); // 0x20b3
    let cseg = chunk.0 >> 16;
    let coff = chunk.0 & 0xffff;
    let n = be16(s.rd16(cseg, coff + ITEM_COUNT)).wrapping_add(1); // 0x20d7
    let blk = huge_at(s, cseg, coff + ITEM_BLOCK);
    let len = s.hlen(blk); // 0x20e4
    let base = fptr_at(s, cseg, coff + ITEM_BASE); // 0x2102-0x2110 reads
    // idx = ((base.seg>>3 - entry.seg):(base.off - entry.off)) / 12 —
    // the signed 32-bit idiv (0x2119-0x2127).
    let hi = (base.0 >> 16) >> AHSHIFT;
    let hi = (hi as i32).wrapping_sub(entry.seg as i32);
    let lo = (base.0 & 0xffff).wrapping_sub(entry.off as u32);
    let packed = ((hi as u32) << 16) | lo;
    let idx = (packed as i32) / 12; // 0x2124 idiv
    let rem = len.wrapping_sub(idx as u32); // 0x2129
    let mut dst = entry;
    dst.add(0xc); // 0x2134-0x2148
    s.hcopy(entry, dst, rem); // 0x2149
    s.hflush(blk); // 0x215c
    let l2 = s.hlen(blk);
    s.hresize(blk, l2.wrapping_sub(0xc)); // 0x2191
    s.hlock(blk); // 0x21a4
    let nb = rd32s(s, blk.far());
    set_fptr_at(s, cseg, coff + ITEM_BASE, FarPtr(nb)); // 0x21ac-0x21ba
    let si = n.wrapping_sub(1); // 0x21bf
    s.wr16(cseg, coff + ITEM_COUNT, be16(si.wrapping_sub(1))); // 0x21d8
    if (si as i32) < 0 {
        s.hflush(blk); // 0x21ed
        let bv = huge_at(s, cseg, coff + ITEM_BLOCK);
        s.hfree_d(bv); // 0x2200
    }
    let sub = sub_of(s, this);
    let sseg = sub.0 >> 16;
    let soff = sub.0 & 0xffff;
    let arr = huge_at(s, sseg, soff + SUB_ITEMS);
    let len2 = s.hlen(arr); // 0x2218
    let l_off = s.rd16(sseg, soff + SUB_ITEMS_BASE); // 0x2233
    let idx2 = ((l_off as u32).wrapping_add(2).wrapping_sub(coff)) / 0xe; // 0x2253
    let rem2 = len2.wrapping_sub(idx2); // 0x2258
    let d2 = HugePtr { off: (coff as u16).wrapping_add(0xe), seg: cseg as u16 }; // 0x2266 plain
    s.hcopy(HugePtr { off: coff as u16, seg: cseg as u16 }, d2, rem2); // 0x226d
    s.hflush(arr); // 0x2285
    let l3 = s.hlen(arr);
    s.hresize(arr, l3.wrapping_sub(0xe)); // 0x22c4
    s.hlock(arr); // 0x22dc
    let nl = rd32s(s, arr.far()); // 0x22f0
    set_fptr_at(s, sseg, soff + SUB_ITEMS_BASE, FarPtr(nl)); // 0x22ec-0x2303
    let f = s.rd16(sseg, soff + SUB_FLAGS) | DIRTY_0X2000; // 0x230f
    s.wr16(sseg, soff + SUB_FLAGS, f);
}

/// vt+0xc0 — fn [0x231a,0x23a8) 142B fx1 (walk 131B + the 0x239d ret-0
/// tail), `ord9_find_a`: chk(4); dx:ax = this->vt+0x74 (0x233f →
/// 0x0486) with (this, [bp+0xa] dword, [bp+0xe] word); ret == 0 → 0
/// (0x239d); chunk->+8 == 0 → the vt+0xa8 walk (0x236d via the je
/// 0x235d fallthrough); *(dword)chunk->+8 != 0 → return chunk (0x236b
/// jne); else this->vt+0xa8 (0x2383 → [`ord9_ensure_handle`]) with
/// (this, chunk, [bp+0xa]); return chunk->+8 (0x238e-0x2392 — re-read
/// from memory).
pub fn ord9_find_a<S: GridClassSys>(s: &mut S, this: FarPtr, key: u32, w: u16) -> u32 {
    s.chk(4); // 0x2327
    let c = s.vt74(this, key, w); // 0x233f
    if c == 0 {
        return 0; // 0x239d
    }
    let hcell = FarPtr(c + ENTRY_HANDLE);
    let h = rd32s(s, hcell);
    if h != 0 && rd32s(s, FarPtr(h)) != 0 {
        return c; // 0x236b jne — the handle chain already live
    }
    ord9_ensure_handle(s, this, FarPtr(c), key); // 0x2383 (h == 0 OR *h == 0)
    rd32s(s, hcell) // 0x238e
}

/// vt+0xc4 — fn [0x23a8,0x2439) 145B fx1 (walk 134B + the 0x242e ret-0
/// tail), `ord9_find_b`: the [`ord9_find_a`] shape over vt+0x78
/// (0x23d0 → 0x0501) with an extra word arg (add sp,0xc).
pub fn ord9_find_b<S: GridClassSys>(s: &mut S, this: FarPtr, key: u32, w: u16, w2: u16) -> u32 {
    s.chk(4); // 0x23b5
    let c = s.vt78(this, key, w, w2); // 0x23d0
    if c == 0 {
        return 0; // 0x242e
    }
    let hcell = FarPtr(c + ENTRY_HANDLE);
    let h = rd32s(s, hcell);
    if h != 0 && rd32s(s, FarPtr(h)) != 0 {
        return c;
    }
    ord9_ensure_handle(s, this, FarPtr(c), key); // 0x2414
    rd32s(s, hcell)
}

/// vt+0xc8 — fn [0x2439,0x24c7) 142B fx1 (walk 131B + the 0x24bc ret-0
/// tail), `ord9_find_c`: the [`ord9_find_a`] shape over vt+0x7c
/// (0x245e → 0x0581).
pub fn ord9_find_c<S: GridClassSys>(s: &mut S, this: FarPtr, key: u32, w: u16) -> u32 {
    s.chk(4); // 0x2446
    let c = s.vt7c(this, key, w); // 0x245e
    if c == 0 {
        return 0; // 0x24bc
    }
    let hcell = FarPtr(c + ENTRY_HANDLE);
    let h = rd32s(s, hcell);
    if h != 0 && rd32s(s, FarPtr(h)) != 0 {
        return c;
    }
    ord9_ensure_handle(s, this, FarPtr(c), key); // 0x24a2
    rd32s(s, hcell)
}

/// vt+0xcc — fn [0x24c7,0x26a0) 473B fx1, `ord9_seek`: THE BE SEEK.
/// chk(8) (0x24d4); sub = this->+0x10c; cur = be32(dword sub+8)
/// (0x24e1-0x2549); base = be32(dword sub+4) (0x2555-0x25bd); sub+8 =
/// be32(cur + [bp+0xa]) (0x2625); sub+4 = be32(base + [bp+0xa])
/// (0x268e); return dx:ax = [bp-4]:[bp-6] — the LOW word is the old
/// cur; the dx half reads the UNSET frame slot [bp-4] — BYTE LAW round
/// 86: a byte scan of the whole fn [0x24c7,0x26a0) finds NO store to
/// [bp-4] (the [VERIFY-decode 0x2693] retires: the epilogue `mov dx,
/// [bp-4]` @0x2693 reads the never-written slot; the port returns the
/// old cur as u32 and docs the quirk).
pub fn ord9_seek<S: GridClassSys>(s: &mut S, this: FarPtr, delta: u32) -> u32 {
    s.chk(8); // 0x24d4
    let sub = sub_of(s, this);
    let sseg = sub.0 >> 16;
    let soff = sub.0 & 0xffff;
    let cur = be32(s.rd32(sseg, soff + REC_POS)); // 0x2549
    let base = be32(s.rd32(sseg, soff + REC_BASE)); // 0x25bd
    s.wr32(sseg, soff + REC_POS, be32(cur.wrapping_add(delta))); // 0x2625
    s.wr32(sseg, soff + REC_BASE, be32(base.wrapping_add(delta))); // 0x268e
    cur // ax = [bp-6]; dx = [bp-4] unset (see doc)
}

/// vt+0xd0 — fn [0x26a0,0x2747) 167B fx1, `ord9_seek_color`: chk(4);
/// entry->+8 == 0 → si = 0xff91 (0x273a); *(dword)entry->+8 == 0 → si = 0xff91; size = seg37:0x0e33(entry->+8) + 4 (0x26d7-0x26e8); this->
/// vt+0xcc (0x26fa → [`ord9_seek`]) with (this, sizeL) (add sp,8 —
/// the dx:ax result); entry byte +5 = (ret >> 16) & 0xff, byte +6 =
/// (ret sar 8) & 0xff, byte +7 = ret & 0xff (0x2708-0x2730 — the new
/// position packed into the color); si = 0; return si.
pub fn ord9_seek_color<S: GridClassSys>(s: &mut S, this: FarPtr, entry: FarPtr) -> u16 {
    s.chk(4); // 0x26ad
    let hcell = FarPtr(entry.0 + ENTRY_HANDLE);
    let h = rd32s(s, hcell);
    if h == 0 || rd32s(s, FarPtr(h)) == 0 {
        return ERR_NO_HANDLE; // 0x273a
    }
    let size = s.hlen(HugePtr::from_far(FarPtr(h))).wrapping_add(4); // 0x26e8
    let ret = ord9_seek(s, this, size); // 0x26fa
    let e = entry.0 & 0xffff;
    let eseg = entry.0 >> 16;
    s.wr8(eseg, e + 5, ((ret >> 16) & 0xff) as u8); // 0x2715
    s.wr8(eseg, e + 6, ((ret >> 8) & 0xff) as u8); // 0x2724
    s.wr8(eseg, e + 7, (ret & 0xff) as u8); // 0x2730
    0 // si = 0 (0x2734)
}

/// vt+0xd4 — fn [0x2747,0x28a2) 347B fx2, `ord9_new_item`: THE ITEM
/// PUSH. chk(0xa) (0x2754); L = *(far*)(sub+0x1c); si = be16(word L) + 1 (0x278c); seg37:0x0fe6(sub->+0x18) (0x279e); seg37:0x0e6c(sub->+0x18,
/// ((si+1) as u32)*0xe + 2) (0x27ad-0x27c7 — the grow); h =
/// seg37:0x029c() (0x27cf) → [bp-4]; seg37:0x0fd1(sub->+0x18) (0x27e7)
/// → L = *(dword)(sub->+0x18) (0x27fb-0x2814 — the refresh); if h !=
/// 0 → return 0 (0x288c); word L = be16(si) (0x2834 — the count
/// stamp); item = L + si*0xe + 2 (0x2837-0x284a); item->+0 = [bp+0xa]
/// (0x2854); item->+4 = 0xffff (0x285b); blk = seg22:0x03dd(0xcL)
/// (0x2864); item->+6 = blk (0x286f-0x2873); *(dword)blk (direct far
/// deref — 0x287a-0x287e, NO 0x0fd1 call on this path) → item->+0xa
/// (0x2885); return dx:ax = item, 0 on the h path.
pub fn ord9_new_item<S: GridClassSys>(s: &mut S, this: FarPtr, key: u32) -> FarPtr {
    s.chk(0xa); // 0x2754
    let sub = sub_of(s, this);
    let sseg = sub.0 >> 16;
    let soff = sub.0 & 0xffff;
    let l0 = fptr_at(s, sseg, soff + SUB_ITEMS_BASE);
    let si = be16(rd16s(s, l0)).wrapping_add(1); // 0x278c
    let arr = huge_at(s, sseg, soff + SUB_ITEMS);
    s.hflush(arr); // 0x279e
    s.hresize(arr, (si as u32 + 1) * 0xe + 2); // 0x27c7
    let h = s.hstatus(); // 0x27cf
    s.hlock(arr); // 0x27e7
    let l = fptr_at(s, sseg, soff + SUB_ITEMS); // 0x27fb-0x2814
    if h != 0 {
        return FarPtr(0); // 0x288c
    }
    wr16s(s, l, be16(si)); // 0x2834
    let item = FarPtr(l.0 + (si as u32) * 0xe + 2); // 0x2837-0x284a
    wr32s(s, item, key); // 0x2854
    s.wr16(item.0 >> 16, (item.0 & 0xffff) + ITEM_COUNT, 0xffff); // 0x285b
    let blk = s.halloc_b(0xc); // 0x2864
    set_huge_at(s, item.0 >> 16, (item.0 & 0xffff) + ITEM_BLOCK, blk); // 0x286f
    let bb = rd32s(s, blk.far()); // 0x287e — the direct deref
    set_fptr_at(s, item.0 >> 16, (item.0 & 0xffff) + ITEM_BASE, FarPtr(bb)); // 0x2885
    item
}

/// vt+0xd8 — fn [0x28a2,0x29bd) 283B fx1, `ord9_pool_append`: THE BYTE
/// POOL APPEND. chk(6) (0x28af); src = [bp+0xa]; b = byte *src (0x28b7
/// `26 80 3f 00` cmp byte ptr es:[bx], 0 — BYTE LAW round 86: the
/// COUNT byte lives IN the source data, no separate arg — the marker
/// retires; the frame reads stop at src ([bp+0xa]) and the tail is a
/// bare `retf` @0x29bc (caller-cleans, dispatch via the vt rows —
/// the row cell 0x0aa9+0xd8 = DI0000 0x0b81 fixups to 0x28a2));
/// b == 0 → return 0xffffffff
/// (0x29a8). oldlen = seg37:0x0e33(sub->+0x20) (0x28cf);
/// seg37:0x0fe6(sub->+0x20) (0x28f4); seg37:0x0e6c(sub->+0x20, oldlen + b + 1) (0x290a-0x291c — the grow by b+1); h = seg37:0x029c()
/// (0x2924); seg37:0x0fd1(sub->+0x20) (0x293c) → sub+0x24 = *(dword)(sub->+0x20)
/// (0x294c-0x2963); if h != 0 → return 0xffffffff (0x299e);
/// seg37:0x103c(src, dst = sub+0x24 + oldlen (0x2982-0x298d — the
/// plain word add on the OFFSET half), size = (b+1) as u32 (0x2976
/// cwde)) (0x2994); return oldlen (dx:ax = [bp-4]:[bp-6]).
pub fn ord9_pool_append<S: GridClassSys>(s: &mut S, this: FarPtr, src: FarPtr) -> u32 {
    s.chk(6); // 0x28af
    let b = s.rd8(src.0 >> 16, src.0 & 0xffff); // 0x28b7
    if b == 0 {
        return 0xffff_ffff; // 0x29a8
    }
    let sub = sub_of(s, this);
    let sseg = sub.0 >> 16;
    let soff = sub.0 & 0xffff;
    let pool = huge_at(s, sseg, soff + SUB_POOL);
    let oldlen = s.hlen(pool); // 0x28cf
    s.hflush(pool); // 0x28f4
    s.hresize(pool, oldlen + b as u32 + 1); // 0x291c
    let h = s.hstatus(); // 0x2924
    s.hlock(pool); // 0x293c
    let pb = rd32s(s, pool.far());
    set_fptr_at(s, sseg, soff + SUB_POOL_BASE, FarPtr(pb)); // 0x294c-0x2963
    if h != 0 {
        return 0xffff_ffff; // 0x299e
    }
    let dst = HugePtr { off: (pb as u16).wrapping_add(oldlen as u16), seg: (pb >> 16) as u16 };
    s.hcopy(HugePtr::from_far(src), dst, b as u32 + 1); // 0x2994
    oldlen // 0x29b0-0x29b3
}

/// vt+0xdc — fn [0x29bd,0x2b5a) 413B fx1, `ord9_new_entry`: THE ENTRY
/// PUSH. chk(6) (0x29ca); di = [bp+0x12]; si = be16(word chunk+4) + 1
/// (0x29f2); seg37:0x0fe6(chunk->+6) (0x29ff); seg37:0x0e6c(chunk->+6,
/// ((si+1) as u32)*0xc) (0x2a0e-0x2a1f); h = seg37:0x029c() (0x2a27);
/// seg37:0x0fd1(chunk->+6) (0x2a3a) → chunk+0xa = *(dword)(chunk->+6)
/// (0x2a45-0x2a50); if h != 0 → return 0 (0x2b43); word chunk+4 =
/// be16(si) (0x2a70-0x2a73 — the count stamp); E = chunk_base +
/// seg1:0x395c(ax = 0xc, bx = si) HUGE (0x2a77-0x2a9b — the AHSHIFT
/// carry); word E = be16(di) (0x2a9e-0x2ab4 — the entry's count
/// field); r1 = this->vt+0xd8 (0x2ac9 → [`ord9_pool_append`]) with
/// (this, [bp+0x14] far); b1 = (r1 & 0xff) << 8 (0x2ada-0x2add); r2 =
/// vt+0xd8 again (0x2af3); word E+2 = b1 | ((r2 >> 8) & 0xff)
/// (0x2b04-0x2b11 — the 2-byte BE value via two appends); byte E+4 =
/// 0 (0x2b18); byte E+5 = 0xff (0x2b20); byte E+6 = 0xff (0x2b28);
/// byte E+7 = 0xff (0x2b30 — the [`COLOR_UNSET`] stamp); E->+8 =
/// [bp+0xa] (0x2b3c); return dx:ax = E ([bp-6]:[bp-8]), 0 on the h
/// path.
pub fn ord9_new_entry<S: GridClassSys>(
    s: &mut S,
    this: FarPtr,
    data: u32,
    chunk: FarPtr,
    w: u16,
    src: FarPtr,
) -> u32 {
    s.chk(6); // 0x29ca
    let cseg = chunk.0 >> 16;
    let coff = chunk.0 & 0xffff;
    let si = be16(s.rd16(cseg, coff + ITEM_COUNT)).wrapping_add(1); // 0x29f2
    let blk = huge_at(s, cseg, coff + ITEM_BLOCK);
    s.hflush(blk); // 0x29ff
    s.hresize(blk, (si as u32 + 1) * 0xc); // 0x2a1f
    let h = s.hstatus(); // 0x2a27
    s.hlock(blk); // 0x2a3a
    let base = rd32s(s, blk.far()); // 0x2a49
    if h != 0 {
        return 0; // 0x2b43
    }
    s.wr16(cseg, coff + ITEM_COUNT, be16(si)); // 0x2a73
    let prod = s.lmul(0xc, si); // 0x2a80 seg1:0x395c
    let mut e = HugePtr { off: base as u16, seg: (base >> 16) as u16 };
    e.off = e.off.wrapping_add(prod as u16); // 0x2a88
    e.seg = e
        .seg
        .wrapping_add(((prod >> 16) as u16).wrapping_mul(1 << AHSHIFT)); // 0x2a8c-0x2a97
    wr16h(s, e, 0, be16(w)); // 0x2ab4
    let r1 = ord9_pool_append(s, this, src); // 0x2ac9
    let b1 = ((r1 & 0xff) as u16) << 8; // 0x2ada
    let r2 = ord9_pool_append(s, this, src); // 0x2af3
    let w2 = b1 | (((r2 >> 8) as u16) & 0xff); // 0x2b0b
    wr16h(s, e, 2, w2); // 0x2b11
    wr8h(s, e, ENTRY_FLAGS, 0); // 0x2b18
    wr8h(s, e, 5, 0xff); // 0x2b20
    wr8h(s, e, 6, 0xff); // 0x2b28
    wr8h(s, e, 7, 0xff); // 0x2b30
    wr32h(s, e, ENTRY_HANDLE, data); // 0x2b3c
    ((e.seg as u32) << 16) | e.off as u32
}

/// vt+0xe0 — fn [0x2b5a,0x2c24) 202B fx1, `ord9_add`: THE ADD
/// ORCHESTRATOR. chk(8) (0x2b67); item = this->vt+0x6c (0x2b7c →
/// [`ord9_find_item`]) with (this, [bp+0xe]); if item == 0: item =
/// this->vt+0xd4 (0x2ba8 → [`ord9_new_item`]) with (this, [bp+0xe]);
/// item == 0 → ax = 0xff94 ([`ERR_ADD`], 0x2c1a); entry =
/// this->vt+0xdc (0x2bde → [`ord9_new_entry`]) with (this, [bp+0xa],
/// item, [bp+0x12], [bp+0x14] far) (18 bytes); entry == 0 → 0xff94;
/// this->vt+0xac (0x2c06 → 0x0a26) with (this, entry); entry == 0 →
/// 0xff94 else ax = 0.
pub fn ord9_add<S: GridClassSys>(
    s: &mut S,
    this: FarPtr,
    data: u32,
    list: u32,
    w: u16,
    src: FarPtr,
) -> u16 {
    s.chk(8); // 0x2b67
    let mut item = ord9_find_item(s, this, list); // 0x2b7c
    if item.0 == 0 {
        item = ord9_new_item(s, this, list); // 0x2ba8
        if item.0 == 0 {
            return ERR_ADD; // 0x2c1a
        }
    }
    let entry = ord9_new_entry(s, this, data, item, w, src); // 0x2bde
    if entry == 0 {
        return ERR_ADD;
    }
    s.vt_ac(this, FarPtr(entry)); // 0x2c06
    if entry == 0 {
        ERR_ADD
    } else {
        0
    }
}

/// vt+0xe4 — fn [0x2c24,0x2d22) 254B fx1 (walk 205B + the 0x2cf1..0x2d22
/// loop tail/exit), `ord9_pos_in_item`: THE RANGE TEST. chk(0x10)
/// (0x2c31); sub == 0 → al = 0 (0x2d18); L = *(far*)(sub+0x1c); di =
/// 0; A = L + 2. Loop (test 0x2cf6-0x2d14, bound be16(word L)+1 `ja`):
/// E = *(dword)(A+0xa) (0x2c73); n = be16(word A+4) (0x2c7f); end = E + seg1:0x395c(ax = 0xc, bx = n+1) HUGE (0x2c9e-0x2cb4 — the
/// AHSHIFT carry); p = [bp+0xa]; the PAIRWISE compare (0x2cc6-0x2ce4:
/// segs first, then offs) — if p >= E and p < end → al = 1 (0x2ce6);
/// di += 1 (0x2cf1); A += 0xe (0x2cf2); exhausted → al = 0 (0x2d18).
pub fn ord9_pos_in_item<S: GridClassSys>(s: &mut S, this: FarPtr, p: FarPtr) -> bool {
    s.chk(0x10); // 0x2c31
    let sub = sub_of(s, this);
    if sub.0 == 0 {
        return false; // 0x2d18
    }
    let l = fptr_at(s, sub.0 >> 16, (sub.0 & 0xffff) + SUB_ITEMS_BASE);
    let bound = be16(rd16s(s, l)).wrapping_add(1); // the inc-then-ja law (0xffff wraps empty)
    let mut a = FarPtr(l.0 + 2);
    let pkey = (p.0 >> 16, p.0 & 0xffff);
    for _ in 0..bound {
        let e = HugePtr::from_far(fptr_at(s, a.0 >> 16, (a.0 & 0xffff) + ITEM_BASE)); // 0x2c73
        let n = be16(s.rd16(a.0 >> 16, (a.0 & 0xffff) + ITEM_COUNT)); // 0x2c7f
        let prod = s.lmul(0xc, n.wrapping_add(1)); // 0x2ca1
        let mut end = e;
        end.off = end.off.wrapping_add(prod as u16);
        end.seg = end
            .seg
            .wrapping_add(((prod >> 16) as u16).wrapping_mul(1 << AHSHIFT)); // 0x2ca9-0x2cb4
        let ek = (e.seg as u32, e.off as u32);
        let nk = (end.seg as u32, end.off as u32);
        if pkey >= ek && pkey < nk {
            return true; // 0x2ce6
        }
        a.0 = a.0.wrapping_add(0xe); // 0x2cf2
    }
    false // 0x2d18
}
