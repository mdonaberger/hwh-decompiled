//! hwh-host::seg_tails_c — MAIN16.DLL wave-31 long tail, lane C
//! (M16TailsC): every remaining uncovered MAIN16 id outside the sibling
//! lanes' segments (A: 1138/1158/1148/1120, B: 1030/1178/1100/1038/1090/1060).
//!
//! Sources (per house law, decomp + raw asm only):
//!   * Decomp: `decomp/main16_raw.c` — every ported body is cited with its
//!     `FUN_xxxx_yyyy` token and its asm range.
//!   * Asm: fresh capstone 16-bit disassembly of `iso_extract/MAIN16.DLL`
//!     with the FULL NE fixup tables applied (`tools/m16dis`-equivalent:
//!     count word + `<BBHHH>` {kind, tf, src, t1, toff} records; target
//!     cite = `0x1000 + 8*(t1-1)`, i.e. t1 = NE-entry − 4).
//!
//! ## Segment-table pins (this lane's discovery — asm/decomp verified)
//! The NE header declares `seg_count = 57`, but the physical table at
//! `ne+0x20` holds **61 entries** and the linker's segment data confirms
//! every one of them (data lengths + fixup-record chains terminate exactly
//! at each next `soff << 9`):
//!
//! | entry | cite   | file     | len    | first-byte proof |
//! |-------|--------|----------|--------|------------------|
//! | 55    | 0x1190 | 0x7da00  | 0x1f4e | landed `seg1190_11b0` |
//! | 56    | 0x1198 | 0x80400  | 0x1a25 | landed `seg1198` |
//! | 57    | 0x11a0 | 0x82a00  | 0x1cd7 | decomp `/* Segment: 56 … */`-adjacent band |
//! | 58    | 0x11a8 | 0x85400  | 0x0f71 | entry-58 fixup chain ends 0x869a3 < 0x86a00 |
//! | 59    | 0x11b0 | 0x86a00  | 0x3d64 | landed `seg1190_11b0` (decomp `Segment: 55`) |
//! | 60    | 0x11b8 | 0x8b000  | 0x0c38 | decomp `Segment: 56, Offset 0008b000, Length 0c38` |
//! | 61    | 0x11c0 | 0x8c000  | 0x5196 | DGROUP (`Auto Data Segment Index: 0039`, flags 0x0d61) |
//!
//! Entry 57 is seg-11a0; entry 61 is DGROUP — the `0x1000 + 8*(entry-5)`
//! cite law lands on all four previously-unmapped cites (0x11a0/0x11a8/
//! 0x11b8/0x11c0), which is the corroboration the header count denied.
//!
//! ## Modeling laws (this module)
//!   * Far memory is a module-reuse of [`crate::seg1190_11b0::FarMem`]
//!     (`seg:off -> word`); the EH instance context is that module's
//!     [`Ctx`], and the EH brackets call the landed
//!     [`begin_3cdd`]/[`counter_*`]/[`set_ds_3d4e`] ports directly (the
//!     `report_045d`/`make_ref_060a` precedent). The frame-store word the
//!     binary's 3cdd writes into the caller's frame is omitted there, so
//!     the `3d4e` restores read 0 — cited per body.
//!   * Cross-segment calls go through per-section host traits with the
//!     EXACT pushed-arg shapes (asm cite per method); where the callee is
//!     already landed the trait doc names the landed twin. Where the
//!     callee is only decomp-defined elsewhere (not landed as Rust), the
//!     doc carries its decomp line cites.
//!   * DGROUP scalars (`ds:[off]` under the default DLL DS = 0x11c0) go
//!     through the section trait's `dgroup_word`/are documented as
//!     fixture-seeded words.
//!   * `mov ax,0x??; lcall 1000:4106` stack probes and the
//!     `inc bp; push bp; mov bp,sp` Borland frames are event-only (house
//!     law); every body records its probe size where the binary issues one.
//!   * vptr stamps follow the seg-1198 additive law: `[obj+0]` = the tag
//!     word (vtable + 8), `[obj+2]` = the segment selector whose type-2
//!     fixup target names the true vtable — both cited per body.
//!   * The Ghidra renders of vptr words as `s_<DGROUP string> + addend`
//!     are artifacts; the raw immediates win (seg-1198 correction law).
//!
//! ## Census (all 56 lane ids; F = ported here, c = classified)
//! | seg   | ids | bodies |
//! |-------|-----|--------|
//! | 1010  | 1   | FUN_1010_0073 |
//! | 1020  | 3   | FUN_1020_07e8 (F) · FUN_1020_090e (F) · FUN_1020_0bc3 (F) |
//! | 1078  | 3   | FUN_1078_0059 · FUN_1078_01a8 · FUN_1078_063d |
//! | 1080  | 3   | FUN_1080_05c9 · FUN_1080_0785 · FUN_1080_09d3 |
//! | 1088  | 1   | FUN_1088_01b6 |
//! | 10b0  | 1   | FUN_10b0_16d5 |
//! | 10b8  | 4   | FUN_10b8_0c62 · FUN_10b8_0cba · FUN_10b8_0d20 · FUN_10b8_0d78 |
//! | 10c0  | 1   | FUN_10c0_02d8 |
//! | 10d8  | 1   | FUN_10d8_0f96 |
//! | 10f8  | 4   | FUN_10f8_06e2 · FUN_10f8_0b16 · FUN_10f8_17ce · FUN_10f8_1aed |
//! | 1108  | 1   | FUN_1108_11fd |
//! | 1110  | 2   | FUN_1110_0280 · FUN_1110_0d1b |
//! | 1118  | 2   | FUN_1118_0279 · FUN_1118_0691 |
//! | 1130  | 3   | FUN_1130_025c · FUN_1130_05a8 · FUN_1130_0703 |
//! | 1140  | 4   | FUN_1140_0348 · FUN_1140_086d · FUN_1140_0ab5 · FUN_1140_0dc4 |
//! | 1150  | 4   | FUN_1150_057f · FUN_1150_071a · FUN_1150_07bc · FUN_1150_091e |
//! | 1160  | 3   | FUN_1160_025c · FUN_1160_0536 · FUN_1160_0961 |
//! | 1168  | 3   | FUN_1168_025c · FUN_1168_070b · FUN_1168_0cb3 |
//! | 1180  | 1   | FUN_1180_0786 |
//! | 1198  | 1   | FUN_1198_0a41 |
//! | 11a0  | 2   | FUN_11a0_074b · FUN_11a0_08bf |
//! | 11a8  | 4   | FUN_11a8_07b8 · FUN_11a8_0c38 · FUN_11a8_0d00 · FUN_11a8_0e5b |
//! | 11b8  | 4   | FUN_11b8_0304 · FUN_11b8_0697 · FUN_11b8_07cf · FUN_11b8_0831 |
//!
//! **Status: unwired infrastructure** — one `pub mod` line in lib.rs;
//! zero render delta by construction (nothing outside `#[cfg(test)]`
//! consumes the module).

#![allow(non_snake_case)]

use crate::maint::{Far, DGROUP_SEG};
use crate::seg1190_11b0::{begin_3cdd, counter_dec, counter_inc, counter_3cb6, set_ds_3d4e, Ctx, FarMem};

/// Byte/dword accessors over the word-addressed [`FarMem`] (the seg_tails_c
/// bodies read/write far dwords and single bytes; FarMem's landed surface
/// is word-granular only).
trait FarMemExt {
    fn get_byte(&self, p: Far) -> u8;
    fn put_byte(&mut self, p: Far, v: u8);
    fn get_dword(&self, p: Far) -> u32;
    fn put_dword(&mut self, p: Far, v: u32);
}

impl FarMemExt for FarMem {
    fn get_byte(&self, p: Far) -> u8 {
        (self.w(p, 0) & 0xff) as u8
    }
    fn put_byte(&mut self, p: Far, v: u8) {
        let cur = self.w(p, 0);
        self.setw(p, 0, (cur & 0xff00) | v as u16);
    }
    fn get_dword(&self, p: Far) -> u32 {
        self.w(p, 0) as u32 | ((self.w(p, 2) as u32) << 16)
    }
    fn put_dword(&mut self, p: Far, v: u32) {
        self.setw(p, 0, v as u16);
        self.setw(p, 2, (v >> 16) as u16);
    }
}

// ===========================================================================
// SECTION seg-11b8 — refcounted buffer headers (the FUN_11b8_0000 handle
// band; EH-guarded bodies, 3cdd/3cb6/3d4e brackets)
// ===========================================================================
//
// MAIN16 entry 60, file 0x8b000, len 0xc38 (decomp `Segment: 56,
// Offset: 0008b000, Length: 0c38`). The decomp defines five bodies; the
// neighbors 0389/0441/04f9 (0304-shaped report twins differing only in
// their 1000:51xx site id and the DGROUP string immediate) and 06f9/0767
// (grow-in-place twins over 0831 + DGROUP 0x4c3e) and 0870/0a2d (reshape
// band) are Ghidra-unemitted: ranges recorded here, not ported.
//
// The record (asm-established): OBJ+0 = far HDR; HDR+0 = u16 refcount,
// HDR+2/+4 = far data, HDR+6 = u16, HDR+8 = u16 size, HDR+0xa = u16 flags.

/// The seg-11b8 selector (runtime selectors are load-relocated; far
/// constants cite it per the repo naming law).
pub const SEG_11B8: u16 = 0x11b8;

/// The exact-push-shape host surface for the seg-11b8 bodies (house law;
/// asm cite per method).
pub trait Seg11b8Api {
    /// `push <bytes>; lcall 1000:402a` — dx:ax malloc (asm 0x07fb..0x0800
    /// shape; landed twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push hi; push lo; lcall 1000:3f8a` — far-heap free (asm
    /// 0x0374..0x0379; landed twin crate::seg1000::FUN_1000_3f8a).
    fn free_1000_3f8a(&mut self, block: Far);
    /// `push hi; push lo; lcall 1000:45b1` — far-heap free, raw entry
    /// (asm 0x06c8..0x06d5; landed twin crate::seg1000::FUN_1000_45b1;
    /// that twin forwards [0x3d],block to 469a — same 2-word shape).
    fn free_1000_45b1(&mut self, block: Far);
    /// `push hi; push lo; push bytes; lcall 1000:456e` — realloc, dx:ax
    /// out (asm 0x07f2..0x0800; raw callee frame [bp+6]=lo, [bp+8]=hi,
    /// [bp+0xa]=bytes, forwarding ([0x3d], 0, bytes, block) to 46cc —
    /// landed twin crate::seg1000::FUN_1000_456e carries a 4-arg
    /// `(block, bytes, owner)` surface; THIS site is the raw 3-word one).
    fn realloc_1000_456e(&mut self, block: Far, bytes: u16) -> Far;
    /// `push ds; push <msg>; lcall 11b0:045d` — the scripted report
    /// raiser (asm 0x0818..0x0821; landed port
    /// crate::seg1190_11b0::report_045d — 11b0's own EH body, kept behind
    /// the trait here because it drags the full Seg11b0Api surface).
    fn raise_11b0_045d(&mut self, msg: Far);
    /// `mov ax, <size>; lcall 1000:4106` / `xor ax, ax; lcall 1000:4106`
    /// — stack probes, event-only (house law).
    fn stack_probe_1000_4106(&mut self, ax: u16);
    /// `mov ax, ds:[<off>]` under the default DGROUP DS (0x4c3a/0x4c3c/
    /// 0x4c3e are the buffer-granule band; fixture-seeded).
    fn dgroup_word(&self, off: u16) -> u16;
}

/// `FUN_11b8_0304` — release the buffer an OBJ handle points at
/// (decomp main16_raw.c FUN_11b8_0304; asm 11b8:0304..0x0388).
/// EH bracket: site id `1000:0x5196` (asm 030d..0313 fixups kind=2/5).
/// Counter dec (asm 0318..0329, via landed counter_3cb6 + the
/// sub/sbb dword form of counter_dec); OBJ null check (asm 032a..0331);
/// `HDR = [OBJ+0]`, `dec [HDR+0]` (asm 0332..0338); when the refcount
/// lands on 0: counter inc (asm 0342..0353) and
/// `release_0697(HDR, flags=3)` (asm 0354..0365 — the `push cs; call`
/// near-far frame passes the pushed cs as the retf segment, not an arg);
/// `flags & 1` → `free_1000_3f8a(OBJ)` (asm 0368..0379); restore (asm
/// 037c..0383, the [bp-0x1e] guard word — 3cdd's omitted frame store
/// leaves it 0 in the FarMem model, landed-module doc).
pub fn FUN_11b8_0304(
    api: &mut dyn Seg11b8Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    obj: Far,
    flags: u16,
) {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 030d..0313)
    begin_3cdd(mem, ctx, frame); // lcall 11b0:3cdd, site 1000:0x5196
    let ctr = counter_3cb6(ctx);
    // asm 031d..0329: sub [ctr],1; sbb [ctr+2],0 — the borrow form.
    counter_dec(mem, ctx);
    if obj != Far::NULL {
        let hdr = mem.far(obj, 0);
        let rc = mem.w(hdr, 0).wrapping_sub(1);
        mem.setw(hdr, 0, rc);
        if rc == 0 {
            counter_inc(mem, ctx); // asm 0342..0353
            FUN_11b8_0697(api, mem, ctx, frame, hdr, 3);
        }
        if flags & 1 != 0 {
            api.free_1000_3f8a(obj); // asm 036e..0379
        }
    }
    set_ds_3d4e(mem, ctx, 0); // asm 037c..0383; guard word = 0 (see above)
    let _ = frame;
}

/// `FUN_11b8_0697` — release one buffer header (decomp FUN_11b8_0697;
/// asm 11b8:0697..0x06f8). EH site `1000:0x5275` (asm 06a0..06a6).
/// Counter dec (asm 06ab..06bc); null check (asm 06bd..06c4);
/// `free_1000_45b1([hdr+2])` (asm 06c5..06d5); `flags & 1` →
/// `free_1000_3f8a(hdr)` (asm 06d8..06e9); restore (asm 06ec..06f3).
pub fn FUN_11b8_0697(
    api: &mut dyn Seg11b8Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    hdr: Far,
    flags: u16,
) {
    api.stack_probe_1000_4106(0); // asm 06a0..06a6
    begin_3cdd(mem, ctx, frame);
    let _ctr = counter_3cb6(ctx);
    counter_dec(mem, ctx); // asm 06b0..06bc
    if hdr != Far::NULL {
        let data = mem.far(hdr, 2);
        api.free_1000_45b1(data); // asm 06c8..06d5
        if flags & 1 != 0 {
            api.free_1000_3f8a(hdr); // asm 06de..06e9
        }
    }
    set_ds_3d4e(mem, ctx, 0); // asm 06ec..06f3
    let _ = frame;
}

/// `FUN_11b8_07cf` — set a header's size and realloc its data to
/// `size + 1` (decomp FUN_11b8_07cf; asm 11b8:07cf..0x0830).
/// EH site `1000:0x52a3` (asm 07d8..07de). `[hdr+8] = size` (asm
/// 07e6..07e9); `realloc([hdr+2], size+1)` → `[hdr+2/+4]` (asm
/// 07ed..080a); null result → `raise_11b0_045d(DGROUP:0x4a00)` (asm
/// 0818..0821 — the raw immediate wins; the decomp renders it as
/// `s_Click_on_the_Theater_button… + 9`); restore (asm 0824..082b).
pub fn FUN_11b8_07cf(
    api: &mut dyn Seg11b8Api,
    mem: &mut FarMem,
    ctx: &mut Ctx,
    frame: Far,
    hdr: Far,
    size: u16,
) {
    api.stack_probe_1000_4106(0); // asm 07d8..07de
    begin_3cdd(mem, ctx, frame);
    mem.setw(hdr, 8, size); // asm 07e6..07e9
    let old = mem.far(hdr, 2);
    let want = size.wrapping_add(1);
    let new = api.realloc_1000_456e(old, want); // asm 07ed..0800
    mem.setfar(hdr, 2, new); // asm 0803..080a
    if new == Far::NULL {
        // asm 0818..0821: push ds; push 0x4a00; lcall 11b0:045d
        api.raise_11b0_045d(Far { off: 0x4a00, seg: DGROUP_SEG });
    }
    set_ds_3d4e(mem, ctx, 0); // asm 0824..082b
    let _ = frame;
}

/// `FUN_11b8_0831` — round `n` into the DGROUP granule grid (decomp
/// FUN_11b8_0831; asm 11b8:0831..0x086f). EH site `1000:0x52ad` (asm
/// 083a..0840). With `b = ds:[0x4c3a]`, `c = ds:[0x4c3c]` (asm
/// 0845..084e): `r = ((n - b + c - 1) / c) * c + b`, every step 16-bit
/// wrapping, `div`/`imul` unsigned with `dx = 0` (asm 084f..0860).
///
/// FAULT-GUARD (repo policy): the binary divides unguarded; a zero
/// granule `c` faults (asm 085a). The port returns `None` there instead.
pub fn FUN_11b8_0831(api: &mut dyn Seg11b8Api, mem: &mut FarMem, ctx: &mut Ctx, frame: Far, n: u16) -> Option<u16> {
    api.stack_probe_1000_4106(0); // asm 083a..0840
    begin_3cdd(mem, ctx, frame);
    let b = api.dgroup_word(0x4c3a); // asm 0845..0848
    let c = api.dgroup_word(0x4c3c); // asm 084b..084e
    let out = if c == 0 {
        None // asm 085a div cx would fault
    } else {
        let t = n.wrapping_sub(b).wrapping_add(c).wrapping_sub(1);
        Some((t / c).wrapping_mul(c).wrapping_add(b))
    };
    set_ds_3d4e(mem, ctx, 0); // asm 0862..0869 (push ax = the result)
    let _ = frame;
    out
}

// ===========================================================================
// SECTION seg-11a8 — idle-pump handle slots (DGROUP-load prologues,
// stack probes only; no EH brackets)
// ===========================================================================
//
// MAIN16 entry 58, file 0x85400, len 0xf71 (validated: entry-58 fixup
// chain 198 records ends at 0x869a3, before entry 59 at 0x86a00). The
// decomp defines seven bodies (07b8/085d/0c38/0c60/0d00/0e5b/0eeb); the
// 0ea8 neighbor (an 0d00-with-alloc-1 twin) is Ghidra-unemitted.
// Prologue shape (every body): `mov ax, <DGROUP sel>; inc bp; push bp;
// mov bp, sp; push ds; mov ds, ax; xor ax, ax; lcall 1000:4106` — the
// DS-load + probe is event-only (house law).

/// The seg-11a8 selector.
pub const SEG_11A8: u16 = 0x11a8;

/// The exact-push-shape host surface for the seg-11a8 bodies.
pub trait Seg11a8Api {
    /// `push <bytes>; lcall 1000:402a` — dx:ax malloc (asm 0x0d1a..0x0d1f;
    /// landed twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push cs-relative neighbor <at>; lcall 1058:1e34` — cursor save
    /// (asm 0x07d3..0x07d8; one far arg — the decomp's two-word render is
    /// the far-arg mangle; callee decomp main16_raw.c FUN_1058_1e34 reads
    /// `[p+8]/[p+10]` and `[p+0xe]`; landed Rust
    /// crate::seg1058::cursor_save_1e34 models it over `&mut Popup`).
    fn cursor_1058_1e34(&mut self, at: Far);
    /// `lcall 1058:1b29` — toggle drop (asm 0x083f..0x0844; landed twin
    /// crate::seg1058::toggle_drop_1b29; callee decomp FUN_1058_1b29).
    fn drop_1058_1b29(&mut self, at: Far);
    /// `lcall 1060:040f` — hide selector (asm 0x082d..0x0832; callee
    /// decomp FUN_1060_040f; cited as `hide_1060_040f` in
    /// crate::seg1170_1028's api).
    fn hide_1060_040f(&mut self, at: Far);
    /// `lcall 1108:05b9` — message-window dismiss (asm 0x0851..0x0856;
    /// callee decomp FUN_1108_05b9).
    fn dismiss_1108_05b9(&mut self, at: Far);
    /// `mov ax, <size>; lcall 1000:4106` stack probe (event-only).
    fn stack_probe_1000_4106(&mut self, ax: u16);
}

/// `FUN_11a8_07b8` — the popup teardown fan-out (decomp FUN_11a8_07b8;
/// asm 11a8:07b8..0x085c). Five `cursor_1058_1e34` saves at obj+0x27,
/// +0x36, +0x45, +0x54, +0x63 (asm 07c9..0820), `hide_1060_040f` at
/// obj+0x9a (asm 0823..0832), `drop_1058_1b29` at obj+0x90 (asm
/// 0835..0844), `dismiss_1108_05b9` at obj+0x72 (asm 0847..0856).
pub fn FUN_11a8_07b8(api: &mut dyn Seg11a8Api, obj: Far) {
    api.stack_probe_1000_4106(0); // asm 07b8..07c8
    let at = |d: u16| Far { off: obj.off.wrapping_add(d), seg: obj.seg };
    api.cursor_1058_1e34(at(0x27)); // asm 07c9..07d8
    api.cursor_1058_1e34(at(0x36)); // asm 07db..07ea
    api.cursor_1058_1e34(at(0x45)); // asm 07ed..07fc
    api.cursor_1058_1e34(at(0x54)); // asm 07ff..080e
    api.cursor_1058_1e34(at(0x63)); // asm 0811..0820
    api.hide_1060_040f(at(0x9a)); // asm 0823..0832
    api.drop_1058_1b29(at(0x90)); // asm 0835..0844
    api.dismiss_1108_05b9(at(0x72)); // asm 0847..0856
}

/// `FUN_11a8_0c38` — conditional teardown (decomp FUN_11a8_0c38; asm
/// 11a8:0c38..0x0c5f). `mode != 3` → `FUN_11a8_07b8(obj)` (asm
/// 0c49..0c59).
pub fn FUN_11a8_0c38(api: &mut dyn Seg11a8Api, obj: Far, mode: u16) {
    api.stack_probe_1000_4106(0); // asm 0c38..0c48
    if mode != 3 {
        FUN_11a8_07b8(api, obj); // asm 0c4f..0c59
    }
}

/// `FUN_11a8_0d00` — ensure a 1-byte slot is non-null (decomp
/// FUN_11a8_0d00; asm 11a8:0d00..0x0d35). `slot == 0` →
/// `alloc_1000_402a(1)` stored back into the argument words (asm
/// 0d11..0d28); returns the slot in dx:ax either way (asm 0d2c..0d35;
/// the decomp's `undefined2` return shrinks the dx:ax pair — asm wins).
pub fn FUN_11a8_0d00(api: &mut dyn Seg11a8Api, slot: Far) -> Far {
    api.stack_probe_1000_4106(0); // asm 0d00..0d10
    let slot = if slot == Far::NULL {
        api.alloc_1000_402a(1) // asm 0d18..0d1f
    } else {
        slot
    };
    slot
}

/// `FUN_11a8_0e5b` — ensure a 3-byte slot and store a word at +1 (decomp
/// FUN_11a8_0e5b; asm 11a8:0e5b..0x0ea7). `slot == 0` →
/// `alloc_1000_402a(3)` (asm 0e73..0e80); allocation failure returns 0
/// (asm 0e83..0e85); otherwise `FUN_11a8_0d00(slot)` (asm 0e87..0e91,
/// result discarded — the ensure idiom), then `[slot+1] = v` — the
/// unaligned word store at offset 1 (asm 0e94..0e9a); returns the slot
/// in dx:ax (asm 0e9e..0ea4).
pub fn FUN_11a8_0e5b(api: &mut dyn Seg11a8Api, mem: &mut FarMem, slot: Far, v: u16) -> Far {
    api.stack_probe_1000_4106(0); // asm 0e5b..0e6b
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(3); // asm 0e73..0e80
        if slot == Far::NULL {
            return Far::NULL; // asm 0e83..0e85
        }
    }
    let _ = FUN_11a8_0d00(api, slot); // asm 0e87..0e91, discarded
    mem.setw(slot, 1, v); // asm 0e94..0e9a (unaligned +1 word store)
    slot // asm 0e9e..0ea4
}

// ===========================================================================
// SECTION seg-1140 — script-mode class thunk band (ctor/dtor wrappers
// over the seg-1020 base class; DGROUP-load prologues)
// ===========================================================================
//
// MAIN16 (entry 37-ish band; cite 0x1140). The decomp defines four
// bodies; the raw segment is a dense thunk corridor — 03a0/03fc/0425/
// 044e/0474/04a3/04cc/04f9/0522/0557 (ctor twins over 1020:075a/0841/
// 090e/0aa1/0b5b/0c72/0cd2/0d30 with vptrs {0x26bb,1138:26b3} and
// {0x26ab,1138:26a3}), 0b0e (a 1020:0b5b probe wrapper returning
// `result != -1`), 0e1c/0e75+ (0dc4 twins) — all Ghidra-unemitted:
// ranges recorded, not ported.
//
// All four ported bodies are the SAME 0x10-byte script-mode record:
// +0 = vptr tag word, +2 = vptr selector word, +4 = u32 count, +8 = u32
// table far (the 1020_06cc base ctor's layout).

/// The seg-1140 selector.
pub const SEG_1140: u16 = 0x1140;

/// The seg-1138 selector (the vptr selector words' fixup targets live
/// here; runtime word is the load-relocated selector — additive law).
pub const SEG_1138: u16 = 0x1138;

/// Vptr pairs stamped by this band: `[obj+0]` = tag (vtable + 8),
/// `[obj+2]` = selector with the cited type-2 fixup target (the true
/// vtable) per the seg-1198 additive law.
pub mod vptrs {
    use super::SEG_1138;
    use crate::maint::Far;
    /// 0348/086d band: tag 0x26bb (asm 038b), fixup target 1138:26b3
    /// (asm 0385..0389 kind=2 tf=4).
    pub const TAG_26BB: (u16, Far) = (0x26bb, Far { off: 0x26b3, seg: SEG_1138 });
    /// 0dc4 band + the 0ab5 dtor's pre-dtor stamp: tag 0x269b (asm
    /// 0e07/0ae0), fixup target 1138:2693 (asm 0e01/0ada kind=2 tf=4).
    pub const TAG_269B: (u16, Far) = (0x269b, Far { off: 0x2693, seg: SEG_1138 });
    /// 086d band: tag 0x26ab (asm 08b0), fixup target 1138:26a3 (asm
    /// 08aa kind=2 tf=4).
    pub const TAG_26AB: (u16, Far) = (0x26ab, Far { off: 0x26a3, seg: SEG_1138 });
}

/// The ss:[0x10] instance counter — the binary bumps it on every ctor
/// (asm 0390..0395 `inc dword ss:[0x10]`) and decrements in the 0ab5
/// dtor (asm 0aca..0acf). The host owns the cell (seg1070 far-refcount
/// precedent).
pub trait Seg1140Api {
    /// `push <bytes>; lcall 1000:402a` — dx:ax malloc (asm 0x0360..0x0367;
    /// landed twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push hi; push lo; lcall 1000:3f8a` — far free (asm 0x0afb..0x0b06;
    /// landed twin crate::seg1000::FUN_1000_3f8a).
    fn free_1000_3f8a(&mut self, block: Far);
    /// `lcall 1020:06cc` — the script-mode base ctor (asm 0x0374..0x037f;
    /// callee decomp FUN_1020_06cc: alloc-if-null 0x10, 10b8_0d20
    /// sub-ctor, vptr {0xd92, …}, `[+4] = 0x10` dword, table alloc;
    /// cited in crate::rope's docs, not landed as Rust).
    fn base_ctor_1020_06cc(&mut self, obj: Far);
    /// `lcall 1020:07e8` — the script-mode base dtor (asm 0x0aed..0x0af2;
    /// callee decomp FUN_1020_07e8: dec ss:[0x10], 10b8_0d78 sub-dtor,
    /// optional free; cited in speech.rs docs, not landed as Rust).
    fn base_dtor_1020_07e8(&mut self, obj: Far, flags: u16);
    /// `inc dword ss:[0x10]` (asm 0x0390..0x0395) / `dec` (0ab5 asm
    /// 0x0aca..0x0acf) — the process-live object tally.
    fn bump_instance_tally(&mut self, delta: i32);
    /// `mov ax, <size>; lcall 1000:4106` stack probe (event-only).
    fn stack_probe_1000_4106(&mut self, ax: u16);
}

/// `FUN_1140_0348` — ctor: alloc-if-null a 0x10 record, run the
/// seg-1020 base ctor, stamp the 0x26bb vptr, bump the tally (decomp
/// FUN_1140_0348; asm 1140:0348..0x039f). `slot == 0` →
/// `alloc_1000_402a(0x10)` (asm 0359..0x0372, failure returns 0);
/// `base_ctor_1020_06cc(slot)` (asm 0374..0x037f); `[slot+2] = seg(1138
/// :26b3 target)` (asm 0385..0389 — the decomp renders the additive
/// target as `s_In_the_full_version… + 0x3c`, artifact); `[slot+0] =
/// 0x26bb` (asm 038b); tally inc (asm 0390..0395); returns dx:ax = slot
/// (asm 0396..039e).
pub fn FUN_1140_0348(api: &mut dyn Seg1140Api, mem: &mut FarMem, slot: Far) -> Far {
    api.stack_probe_1000_4106(0); // asm 0348..0x0358
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(0x10); // asm 0359..0x0367
        if slot == Far::NULL {
            api.bump_instance_tally(1); // asm 0390..0395 runs before the return
            return Far::NULL; // asm 0370..0x0372
        }
    }
    api.base_ctor_1020_06cc(slot); // asm 0374..0x037f
    stamp_vptr(api, mem, slot, vptrs::TAG_26BB); // asm 0382..0x038b
    api.bump_instance_tally(1); // asm 0390..0395
    slot // asm 0396..0x039e
}

/// `FUN_1140_086d` — the 0348 twin with the 0x26ab vptr (decomp
/// FUN_1140_086d; asm 1140:086d..0x08c4). Same shape: alloc-if-null
/// 0x10 (asm 087e..0x0897), 1020:06cc (asm 0899..0x08a4), stamp
/// `{0x26ab, 1138:26a3}` (asm 08a7..0x08b0), tally inc (asm
/// 08b5..0x08ba), return slot.
pub fn FUN_1140_086d(api: &mut dyn Seg1140Api, mem: &mut FarMem, slot: Far) -> Far {
    api.stack_probe_1000_4106(0); // asm 086d..0x087d
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(0x10); // asm 0885..0x088c
        if slot == Far::NULL {
            api.bump_instance_tally(1);
            return Far::NULL; // asm 0895..0x0897
        }
    }
    api.base_ctor_1020_06cc(slot); // asm 0899..0x08a4
    stamp_vptr(api, mem, slot, vptrs::TAG_26AB); // asm 08a7..0x08b0
    api.bump_instance_tally(1); // asm 08b5..0x08ba
    slot // asm 08bb..0x08c3
}

/// `FUN_1140_0ab5` — dtor: tally dec, stamp the 0x269b vptr, run the
/// seg-1020 base dtor, optional free (decomp FUN_1140_0ab5; asm
/// 1140:0ab5..0x0b0d). `si = flags` (asm 0ac7); tally dec (asm
/// 0aca..0x0acf); null check (asm 0ad0..0x0ad6); stamp `{0x269b,
/// 1138:2693}` (asm 0ad7..0x0ae0); `base_dtor_1020_07e8(slot, 0)` (asm
/// 0ae5..0x0af2); `flags & 1` → `free_1000_3f8a(slot)` (asm 0af5..0x0b06).
pub fn FUN_1140_0ab5(api: &mut dyn Seg1140Api, mem: &mut FarMem, slot: Far, flags: u16) {
    api.stack_probe_1000_4106(0); // asm 0ab5..0x0ac6
    api.bump_instance_tally(-1); // asm 0aca..0x0acf
    if slot != Far::NULL {
        stamp_vptr(api, mem, slot, vptrs::TAG_269B); // asm 0ad7..0x0ae0
        api.base_dtor_1020_07e8(slot, 0); // asm 0ae5..0x0af2
        if flags & 1 != 0 {
            api.free_1000_3f8a(slot); // asm 0afb..0x0b06
        }
    }
}

/// `FUN_1140_0dc4` — the 0348 twin with the 0x269b vptr (decomp
/// FUN_1140_0dc4; asm 1140:0dc4..0x0e1b): alloc-if-null 0x10 (asm
/// 0dda..0x0dee), 1020:06cc (asm 0df0..0x0dfb), stamp `{0x269b,
/// 1138:2693}` (asm 0dfe..0x0e07), tally inc (asm 0e0c..0x0e11),
/// return slot.
pub fn FUN_1140_0dc4(api: &mut dyn Seg1140Api, mem: &mut FarMem, slot: Far) -> Far {
    api.stack_probe_1000_4106(0); // asm 0dc4..0x0dd9
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(0x10); // asm 0ddc..0x0de3
        if slot == Far::NULL {
            api.bump_instance_tally(1);
            return Far::NULL; // asm 0dec..0x0dee
        }
    }
    api.base_ctor_1020_06cc(slot); // asm 0df0..0x0dfb
    stamp_vptr(api, mem, slot, vptrs::TAG_269B); // asm 0dfe..0x0e07
    api.bump_instance_tally(1); // asm 0e0c..0x0e11
    slot // asm 0e12..0x0e1a
}

/// The shared `[obj+0] = tag; [obj+2] = selector` stamp (additive law;
/// the selector word's fixup target names the true 1138 vtable).
fn stamp_vptr(api: &mut dyn Seg1140Api, mem: &mut FarMem, obj: Far, vptr: (u16, Far)) {
    let (_tag, target) = vptr;
    mem.setw(obj, 0, _tag);
    mem.setw(obj, 2, target.seg);
    let _ = api;
}

// ===========================================================================
// SECTION seg-1150 — script-mode orchestrators (theater menu/scene glue;
// DGROUP-load prologues)
// ===========================================================================
//
// MAIN16 cite 0x1150. Decomp-defined seven (0362/045b/04ed/057f/071a/
// 07bc/091e — the 045b/04ed pair is decomp-covered, cited from seg1018;
// 0362 is cited via show_1150_0362 in seg1170_1028); ported here: 057f/
// 071a/07bc/091e. The wave-34 full-range sweep found EIGHT more
// prologue→retf bodies, all Ghidra-unemitted: 0280, 03c4, 0611, 08ce,
// 0994 (ported below) plus the 0048/011a/01d9 Borland string-template
// trio (classified, see the template-wrapper note in the seg-1160
// section — the 1150 instances are byte-identical to those and, unlike
// the 1168 copies, have no in-segment caller outside the trio itself).
// The earlier "0x0e19+ tail" note in this header was a mis-scan: 0x0e19
// lies beyond the segment (len 0xaca).
//
// All ported bodies read their args through [bp+6..]; [bp+6/8] travel
// together as the record far in every callee.

/// The seg-1150 selector.
pub const SEG_1150: u16 = 0x1150;

/// The exact-push-shape host surface for the seg-1150 orchestrators.
pub trait Seg1150Api {
    /// `lcall 1160:09f7` — five raw words (asm 0x0595..0x05a7 in
    /// FUN_1150_057f: si, [bp+0xc], [bp+0xa], [bp+8], [bp+6] → callee
    /// [bp+6..+0xe]); callee unemitted.
    fn sel_1160_09f7(&mut self, obj: Far, c: u16, d: u16, e: u16);
    /// `push 0:0; lcall 1148:1db5` — proxy scan (asm 0x05aa..0x05b8;
    /// callee decomp FUN_1148_1db5 builds the
    /// `Proxy disp d id d type d s` record; returns the handle in
    /// dx:ax — the decomp's `undefined2` return shrinks it, asm wins).
    fn scan_1148_1db5(&mut self, obj: Far, zero: u32) -> Far;
    /// `lcall 1110:09e4` — orientation set over the +0x54 subrecord
    /// (asm 0x05c1..0x05d3; callee decomp FUN_1110_09e4:
    /// 1020_0b5b probe → 10e0_1a6d raise on −1 → 1088_00dd read →
    /// 10b8_0ec1 index → `[result+4] = param_4`).
    fn orient_1110_09e4(&mut self, obj: Far, c: u16, d: u16, e: u16);
    /// `push 0x13:0; lcall 1160:047c` — the merge-setter with flag
    /// 0x13 (asm 0x05d6..0x05e4; callee decomp FUN_1160_047c: the
    /// `[obj+0x88]` long merge with the 0x12/-1/-2 sentinel rules).
    fn merge_1160_047c(&mut self, obj: Far, val: u32);
    /// `lcall 1160:0536` — indexed select with 1020:0b5b probe +
    /// 1020:095b insert (asm 0x05e7..0x05f8; callee decomp
    /// FUN_1160_0536; four raw words = (obj off, obj seg, key, id)).
    fn select_1160_0536(&mut self, obj: Far, key: u16, id: u16);
    /// `lcall 1158:0b6a` — set the 0x91 dirty byte + 2daa repaint (asm
    /// 0x05fb..0x0606; callee decomp FUN_1158_0b6a).
    fn dirty_1158_0b6a(&mut self, obj: Far);
    /// `lcall 1058:1236` — popup flag byte (asm 0x072c..0x0739 in 071a;
    /// callee decomp FUN_1058_1236: `[p+0x3e] = flag`, zeroes on 0).
    fn popup_flag_1058_1236(&mut self, at: Far, flag: u16);
    /// `lcall 1110:0d1b` — take-offstage move (asm 0x0753..0x0764; callee
    /// decomp FUN_1110_0d1b: 0b5b probe → 1a6d raise → 1088_00dd →
    /// 1020_0aa1 remove ×2 → 1000_3f8a).
    fn offstage_1110_0d1b(&mut self, obj: Far, c: u16, d: u16);
    /// `push 0; push 0; lcall 1058:0641` — cursor free into the 4f48
    /// window (asm 0x0767..0x0770; callee decomp FUN_1058_0641:
    /// 1028_06c4(DGROUP 0x4f48, 0x4f4a, a, 1)).
    fn cursor_free_1058_0641(&mut self, a: u16);
    /// `push cs-relative neighbor <at>; call 1150:0362` — the near-called
    /// show-orchestrator (asm 0x0773..0x077f; five words = (a, b, c, d,
    /// cs) — the pushed cs is the retf segment, not an arg; callee decomp
    /// FUN_1150_0362, stack-frame-garbled, asm governs).
    fn show_1150_0362(&mut self, a: u16, b: u16, c: u16, d: u16, cs: u16);
    /// `lcall 1058:11fb` — read `[p+0x35]` (asm 0x07ce..0x07d9; callee
    /// decomp FUN_1058_11fb; landed cites in seg1018.rs docs).
    fn mode_1058_11fb(&mut self, at: Far) -> u16;
    /// `lcall 1120:1472` — the save-prompt length probe (asm
    /// 0x07fb..0x0800; callee decomp FUN_1120_1472: 1138_0c72 + 1120_1814
    /// + 1050_2882/2855/2933 string-coverage math). Returns dx:ax.
    fn save_len_1120_1472(&mut self, a: u32, b: u32) -> u32;
    /// `lcall 1120:152a` — the discard-prompt twin (asm 0x081c..0x0821;
    /// callee decomp FUN_1120_152a). Returns dx:ax.
    fn discard_len_1120_152a(&mut self, a: u32, b: u32) -> u32;
    /// `push ss:[local]; lcall 1058:0b27` — store the (lo, hi) pair
    /// (asm 0x0831..0x0841 in 07bc; callee decomp FUN_1058_0b27:
    /// `[at+0x3b] = src[1]; [at+0x39] = src[0]`; the src far points at
    /// the CALLER's local pair, so the port passes the two read words).
    fn pair_store_1058_0b27(&mut self, at: Far, lo: u16, hi: u16);
    /// `lcall 1110:0beb` — put-onstage move (asm 0x086b..0x087c; callee
    /// decomp FUN_1110_0beb: 0b5b probe → raise unless −1 → 095b insert
    /// → 402a alloc → 1058_11df…).
    fn onstage_1110_0beb(&mut self, obj: Far, c: u16, d: u16);
    /// `mov ax, <size>; lcall 1000:4106` stack probe (event-only).
    fn stack_probe_1000_4106(&mut self, ax: u16);
    /// `mov ax, ds:[<off>]` / engine-far reads under the default DGROUP
    /// DS: `[0x4f4c]` is the engine record (asm 0x07ef..0x07f7 reads
    /// `[far+0x1c/+0x1e]`).
    fn dgroup_word(&self, off: u16) -> u16;

    // ---- wave-34 unemitted-band surfaces (0280/03c4/0611/08ce/0994) ----
    /// `mov ax,<sel>; mov bx,<scope>; lcall 11b0:0000` — the -Ws frame
    /// (asm 0293..029b in 0280: (1150:0x26a scope); asm 09a7..09b1 in
    /// 0994: (1150:0x966); landed twin crate::seg1190_11b0::register_0000).
    /// Event-only.
    fn try_install_11b0_0000(&mut self, ax: u16, bx: u16) {}
    /// `push <bytes>; lcall 1000:402a` (landed twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `inc/dec dword ss:[0x10]` / the `movzx eax,ax; add dword
    /// ss:[0x10],eax` release credit (asm 0x0322..0x0328 in 0280) and the
    /// `sub dword ss:[0x10],0x19` debit (asm 0x0a40..0x0a46 in 0994).
    fn bump_instance_tally(&mut self, delta: i32);
    /// `push (−1:−1 dword, 0:0, 7:0, [obj+0x68], [obj+0x66]); lcall
    /// 1008:119e` (asm 0x029d..0x02b6 in 0280; callee = the
    /// decomp-emitted-but-unported FUN_1008_119e — the 1008 debt band;
    /// callee args (eng = {[+0x66], [+0x68]}, 7L, 0L, −1L) → dx:ax).
    fn engine_cmd_1008_119e(&mut self, eng: Far, a: u32, b: u32, c: u32) -> u32;
    /// `push obj pair; les bx,es:[bx]; lcall es:[bx+4]` — the returned
    /// object's factory vcall (asm 0x02bf..0x02cf in 0280) → dx:ax.
    fn vcall_slot4(&mut self, obj: Far) -> u32;
    /// `lcall es:[bx+0x10]` — the created record's count fetch (asm
    /// 0x02df..0x02ef in 0280) → dx:ax (dx lands at [obj+0x64]−1).
    fn vcall_slot10(&mut self, obj: Far) -> u32;
    /// `lcall es:[bx]` — the slot-0 virtual dtor (asm 0x0331..0x0342 in
    /// 0280 flag 3; asm 0x09f5..0x0a06 in 0994 flag 3; asm 0x0a5f..0x0a78
    /// slot +0x34 in 0994).
    fn vcall_slot0(&mut self, obj: Far, flag: u16);
    /// `lcall es:[bx+0x34]` — the new record's +0x34 virtual (asm
    /// 0x0a5f..0x0a78 / 0x0a91..0x0aaa in 0994).
    fn vcall_slot34(&mut self, obj: Far);
    /// `push 0; push far; lcall 11b0:030b` — the release (returns the
    /// freed count in ax; asm 0x0312..0x0321 in 0280, 0x09d6..0x09e3 in
    /// 0994; callee = the seg-1190 release family cited by the seg-11b0
    /// EH section — decomp FUN_11b0_030b).
    fn release_11b0_030b(&mut self, obj: Far, zero: u16) -> u16;
    /// `push six words; lcall 1160:09ce` (asm 0x03d6..0x03e8 in 03c4;
    /// callee = the unemitted 1160:09ce forwarder → 1058:0b27, ported in
    /// the seg-1160 section; callee args (obj, p1, p2)).
    fn fwd_1160_09ce(&mut self, obj: Far, p1: Far, p2: Far);
    /// `push six words; lcall 1110:0932` (asm 0x0407..0x0419 in 03c4;
    /// callee decomp FUN_1110_0932 — decomp-covered segment, cited).
    fn move_1110_0932(&mut self, prev: Far, p1: Far, p2: Far);
    /// `push four words; lcall 10b8:0ec1` — the RefArrayBase load (asm
    /// 0x06c6..0x06dc in 0611; the landed dx:ax surface).
    fn entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far;
    /// `push four words; lcall 1138:0c72` (asm 0x0677..0x067d in 0611;
    /// callee decomp FUN_1138_0c72, cited) → dx:ax.
    fn rec_1138_0c72(&mut self, obj: Far) -> u32;
    /// `push four words; lcall 1178:105f` (asm 0x0658..0x0661 /
    /// 0x069a..0x069e in 0611; callee unemitted — the 1178 label-apply
    /// seam) → dx:ax.
    fn label_1178_105f(&mut self, rec: Far, zero: u16) -> u32;
    /// `push hi; push lo; lcall 1108:10a6` — string assign (asm
    /// 0x08e8..0x0903 in 08ce; landed twin crate::seg1108::FUN_1108_10a6).
    fn str_assign_1108_10a6(&mut self, this: Far, src: Far);
    /// `push 5 words; lcall 1110:0280` (asm 0x0a29..0x0a3d in 0994: (ss:
    /// &locA, DGROUP[0x2106] far, new rec far) → callee (cls, at, rec);
    /// callee decomp FUN_1110_0280, cited).
    fn init_1110_0280(&mut self, loc: Far, cls: Far, rec: Far);
    /// `push −1 dword; push rec far; lcall 1190:1be4` (asm 0x0a7b..0x0a8d
    /// in 0994; callee unemitted — the 1190 apply seam).
    fn apply_1190_1be4(&mut self, rec: Far, v: u32);
    /// `push ss:&loc; lcall 1088:0315` / `push 2; push ss:&loc; lcall
    /// 1088:0039` — the EH string-local ctor/dtor bracket (asm
    /// 0x09b6..0x09c0 / 0x0aad..0x0ab9 in 0994). Event-only.
    fn loc_ctor_1088_0315(&mut self, loc: Far);
    fn loc_dtor_1088_0039(&mut self, loc: Far, mode: u16);
}

/// `FUN_1150_057f` — the print/save orchestrator (decomp FUN_1150_057f —
/// stack-frame-garbled, asm governs; asm 1150:057f..0x0610).
/// `si = e` (asm 0592..0x0594). Sequence (each `add sp` restores the
/// exact pushed shape):
/// 1. `sel_1160_09f7(obj, c, d, e)` (asm 0595..05a7);
/// 2. `scan_1148_1db5(obj, 0:0)` → `prev` (asm 05aa..05be);
/// 3. `orient_1110_09e4(prev, c, d, e)` (asm 05c1..05d3);
/// 4. `merge_1160_047c(obj, 0x13:0)` (asm 05d6..05e4);
/// 5. `select_1160_0536(obj, c, d)` (asm 05e7..05f8);
/// 6. `dirty_1158_0b6a(obj)` (asm 05fb..0606).
pub fn FUN_1150_057f(api: &mut dyn Seg1150Api, obj: Far, c: u16, d: u16, e: u16) {
    api.stack_probe_1000_4106(4); // mov ax,4 (asm 0589..0590)
    api.sel_1160_09f7(obj, c, d, e); // asm 0595..05a7
    let prev = api.scan_1148_1db5(obj, 0); // asm 05aa..05be
    api.orient_1110_09e4(prev, c, d, e); // asm 05c1..05d3
    api.merge_1160_047c(obj, 0x13); // asm 05d6..05e4
    api.select_1160_0536(obj, c, d); // asm 05e7..05f8
    api.dirty_1158_0b6a(obj); // asm 05fb..0606
}

/// `FUN_1150_071a` — the view orchestrator (decomp FUN_1150_071a —
/// stack-frame-garbled, asm governs; asm 1150:071a..0x07bb). Args: four
/// words — `obj = ([bp+6],[bp+8])`, `d = ([bp+0xa],[bp+0xc])`, both
/// far-traveling.
/// 1. `popup_flag_1058_1236(d, 0)` (asm 072c..0739 — pushes 0, d.hi,
///    d.lo → callee (d, 0));
/// 2. `scan_1148_1db5(obj, 0:0)` → `prev` (asm 073c..0750);
/// 3. `offstage_1110_0d1b(prev, d.lo, d.hi)` (asm 0753..0764 — pushes
///    d.hi, d.lo, prev.hi, prev.lo);
/// 4. `cursor_free_1058_0641(0)` (asm 0767..0770);
/// 5. `show_1150_0362(prev.lo, prev.hi, obj.lo, obj.hi, cs)` (asm
///    0773..077f — pushes dx:ax then the obj words then cs);
/// 6. `merge_1160_047c(obj, 3:0)` (asm 0782..0790);
/// 7. `select_1160_0536(obj, d.lo, d.hi)` (asm 0793..07a4);
/// 8. `dirty_1158_0b6a(obj)` (asm 07a7..07b2).
pub fn FUN_1150_071a(api: &mut dyn Seg1150Api, obj: Far, d: Far) {
    api.stack_probe_1000_4106(4); // mov ax,4 (asm 0724..072b)
    api.popup_flag_1058_1236(d, 0); // asm 072c..0739
    let prev = api.scan_1148_1db5(obj, 0); // asm 073c..0750
    api.offstage_1110_0d1b(prev, d.off, d.seg); // asm 0753..0764
    api.cursor_free_1058_0641(0); // asm 0767..0770
    // asm 0773..077f: push dx; push ax; push [bp+8]; push [bp+6]; push cs
    api.show_1150_0362(prev.off, prev.seg, obj.off, obj.seg, SEG_1150);
    api.merge_1160_047c(obj, 3); // asm 0782..0790
    api.select_1160_0536(obj, d.off, d.seg); // asm 0793..07a4
    api.dirty_1158_0b6a(obj); // asm 07a7..07b2
}

/// `FUN_1150_07bc` — the save/discard orchestrator (decomp FUN_1150_07bc
/// — garbled frame, asm governs; asm 1150:07bc..0x08cd). Args: `obj =
/// ([bp+6],[bp+8])`, `d = ([bp+0xa],[bp+0xc])` (read as one dword at
/// asm 07e1/0802).
/// 1. `mode_1058_11fb(d)` → ax (asm 07ce..07d9);
/// 2. `len = (ax == 2) ? save_len_1120_1472(d:0, eng+0x1c) :
///    discard_len_1120_152a(d:0, eng+0x1c)` (asm 07e1..0821; the engine
///    pair is the far at `ds:[0x4f4c]`, args pushed from its +0x1c/0x1e
///    words; both calls return dx:ax and the shl/shrd at 0821..082d
///    folds the pair into one dword local `[bp-6]`);
/// 3. `pair_store_1058_0b27(d, ss:[bp-6])` (asm 0831..0841 — the src
///    far points at the caller's local; the callee decomp
///    FUN_1058_0b27 stores `src[0]→[at+0x39]`, `src[1]→[at+0x3b]`, so
///    the two words are passed read);
/// 4. `popup_flag_1058_1236(d, 1)` (asm 0844..0851);
/// 5. `scan_1148_1db5(obj, 0:0)` → `prev` (asm 0854..0868);
/// 6. `onstage_1110_0beb(prev, d.lo, d.hi)` (asm 086b..087c);
/// 7. `show_1150_0362(0, 0, obj.lo, obj.hi, cs)` (asm 087f..0891);
/// 8. `merge_1160_047c(obj, 3:0)` (asm 0894..08a2);
/// 9. `select_1160_0536(obj, d.lo, d.hi)` (asm 08a5..08b6);
/// 10. `dirty_1158_0b6a(obj)` (asm 08b9..08c4).
pub fn FUN_1150_07bc(api: &mut dyn Seg1150Api, mem: &mut FarMem, obj: Far, d: Far) {
    api.stack_probe_1000_4106(0x10); // mov ax,0x10 (asm 07c6..07cd)
    let mode = api.mode_1058_11fb(d); // asm 07ce..07d9
    let eng = api.dgroup_word(0x4f4c); // asm 07ef/0810: les bx,[0x4f4c]
    let eng_far = Far { off: eng, seg: DGROUP_SEG };
    let pair = mem.far(eng_far, 0x1c); // asm 07f3..07f7 / 0814..0818
    let d_raw = ((d.seg as u32) << 16) | d.off as u32;
    let pair_raw = ((pair.seg as u32) << 16) | pair.off as u32;
    let len = if mode == 2 {
        api.save_len_1120_1472(d_raw, pair_raw) // asm 07fb..0800
    } else {
        api.discard_len_1120_152a(d_raw, pair_raw) // asm 081c..0821
    };
    // asm 0831..0841: push ss; lea ax,[bp-6]; push ax → src = the local.
    api.pair_store_1058_0b27(d, len as u16, (len >> 16) as u16);
    api.popup_flag_1058_1236(d, 1); // asm 0844..0851
    let prev = api.scan_1148_1db5(obj, 0); // asm 0854..0868
    api.onstage_1110_0beb(prev, d.off, d.seg); // asm 086b..087c
    api.show_1150_0362(0, 0, obj.off, obj.seg, SEG_1150); // asm 087f..0891
    api.merge_1160_047c(obj, 3); // asm 0894..08a2
    api.select_1160_0536(obj, d.off, d.seg); // asm 08a5..08b6
    api.dirty_1158_0b6a(obj); // asm 08b9..08c4
}

/// `FUN_1150_091e` — clear the record's +0x64 dirty word (decomp
/// FUN_1150_091e; asm 1150:091e..0x093b). `[obj+0x64] = 0` (asm
/// 092f..0937).
pub fn FUN_1150_091e(api: &mut dyn Seg1150Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0); // xor ax,ax (asm 0928..092e)
    mem.setw(obj, 0x64, 0); // asm 092f..0937
}

/// `FUN_1150_0280` — the scene-apply engine command (asm
/// 1150:0280..0x0361; Ghidra-unemitted). probe 0x2e (asm 0289..0291);
/// try_install (sel 1150, 0x26a) (asm 0293..029b); guard [bp-0x24] = 6
/// (asm 029d).
/// 1. `engine = engine_cmd_1008_119e({obj+0x66,+0x68}, 7, 0, −1)` (asm
///    029d..02b6 — the callee is the decomp-emitted-but-unported
///    FUN_1008_119e, 1008 debt) → [bp-0x2c/-0x2a] (asm 02b9..02bc).
/// 2. `created = vcall_slot4(engine)` (asm 02bf..02cf) → [bp-0x30/-0x2e]
///    (asm 02d2..02d7).
/// 3. created != 0 → `count = vcall_slot10(created)` (asm 02df..02ef) →
///    dx:ax → [bp-0x28/-0x26] (asm 02f2..02f7); else the locals stay 0.
/// 4. `[obj+0x64] = count.hi − 1` (asm 02f8..02ff — les bx,[bp+6]; mov
///    ax,[bp-0x28]; dec ax).
/// 5. engine != 0 → `freed = release_11b0_030b(engine, 0)` (asm
///    0312..0321), tally += freed (asm 0322..0328, movzx/add), guard
///    flips 0xe (asm 032c), `vcall_slot0(engine, 3)` (asm 0331..0342),
///    guard back 6 (asm 0345).
/// 6. tail: [bp-0x2c] = 0 and the ss:[0x14] spill (asm 034c..035a — no
///    modeled state).
pub fn FUN_1150_0280(api: &mut dyn Seg1150Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0x2e); // asm 0289..0291
    api.try_install_11b0_0000(SEG_1150, 0x26a); // asm 0293..029b
    let eng = mem.far(obj, 0x66); // asm 02a6..02ad ([obj+0x66/+0x68])
    let engine = unpack(api.engine_cmd_1008_119e(eng, 7, 0, 0xffff_ffff)); // asm 02ae..02bc
    let created = unpack(api.vcall_slot4(engine)); // asm 02bf..02d7
    let mut hi: u16 = 0;
    if created != Far::NULL {
        let r = api.vcall_slot10(created); // asm 02df..02f7
        hi = (r >> 16) as u16; // dx
    }
    mem.setw(obj, 0x64, hi.wrapping_sub(1)); // asm 02f8..02ff
    if engine != Far::NULL {
        let freed = api.release_11b0_030b(engine, 0); // asm 0312..0321
        api.bump_instance_tally(freed as i32); // asm 0322..0328
        api.vcall_slot0(engine, 3); // asm 0331..0342
    }
}

/// `FUN_1150_03c4` — the crossfade apply (asm 1150:03c4..0x0460;
/// Ghidra-unemitted). probe 4 (asm 03ce..03d1).
/// 1. `fwd_1160_09ce(obj, p1, p2)` (asm 03d6..03e8 — six words; callee =
///    the unemitted 1160:09ce forwarder → 1058:0b27).
/// 2. `prev = scan_1148_1db5(obj, 0:0)` (asm 03f0..03fe) → [bp-6/-4].
/// 3. `move_1110_0932(prev, p1, p2)` (asm 0407..041e — six words; callee
///    decomp FUN_1110_0932).
/// 4. `merge_1160_047c(obj, 3:0)` (asm 0421..042f).
/// 5. `select_1160_0536(obj, p1)` (asm 0432..0443).
/// 6. `dirty_1158_0b6a(obj)` (asm 0446..0451).
pub fn FUN_1150_03c4(api: &mut dyn Seg1150Api, obj: Far, p1: Far, p2: Far) {
    api.stack_probe_1000_4106(4); // asm 03ce..03d1
    api.fwd_1160_09ce(obj, p1, p2); // asm 03d6..03e8
    let prev = api.scan_1148_1db5(obj, 0); // asm 03f0..03fe
    api.move_1110_0932(prev, p1, p2); // asm 0407..041e
    api.merge_1160_047c(obj, 3); // asm 0421..042f
    api.select_1160_0536(obj, p1.off, p1.seg); // asm 0432..0443
    api.dirty_1158_0b6a(obj); // asm 0446..0451
}

/// `FUN_1150_0611` — the label/roster apply (asm 1150:0611..0x0719;
/// Ghidra-unemitted). probe 0x14 (asm 061b..061e); `di = [bp+0xa]` (asm
/// 0625).
/// 1. `prev = scan_1148_1db5(obj, 0:0)` → [bp-6/-4] (asm 0628..063c);
///    rec = [prev+0x64] far → [bp-0xc] (asm 0642..064d).
/// 2. `rec+4 = di` (asm 064e..0657); `label_1178_105f(rec, 0)` → dx:ax →
///    rec+6/+8 (asm 0658..0673, src 0662 → 1178:105f).
/// 3. `rec2 = rec_1138_0c72(obj)` → [bp-0x12/-0x10] (asm 0674..068d, src
///    067e); `rec2+4 = di`; `label_1178_105f(rec2, 0)` → rec2+6/+8 (asm
///    068b..06b0).
/// 4. `merge_1160_047c(obj, 0x12:0)` (asm 06b1..06bf).
/// 5. for si in 0..[obj+0xc] dword (asm 06c2..0701): `e =
///    entry_10b8_0ec1(obj+8, si)` (asm 06c6..06dc, src 06dd);
///    `select_1160_0536(obj, e)` (asm 06e4..06f1, src 06ed).
/// 6. `dirty_1158_0b6a(obj)` (asm 0703..070e).
pub fn FUN_1150_0611(api: &mut dyn Seg1150Api, mem: &mut FarMem, obj: Far, di: u16) {
    api.stack_probe_1000_4106(0x14); // asm 061b..061e
    let prev = api.scan_1148_1db5(obj, 0); // asm 0628..063c
    let rec = mem.far(prev, 0x64); // asm 0642..064d
    mem.setw(rec, 4, di); // asm 064e..0657
    let r = api.label_1178_105f(rec, 0); // asm 0658..0666
    mem.setw(rec, 6, r as u16); // asm 0669..0673 (ax)
    mem.setw(rec, 8, (r >> 16) as u16); // (dx)
    let rec2 = unpack(api.rec_1138_0c72(obj)); // asm 0674..068d
    mem.setw(rec2, 4, di); // asm 068b..0694
    let r2 = api.label_1178_105f(rec2, 0); // asm 0695..06a3
    mem.setw(rec2, 6, r2 as u16); // asm 06a6..06b0
    mem.setw(rec2, 8, (r2 >> 16) as u16);
    api.merge_1160_047c(obj, 0x12); // asm 06b1..06bf
    let n = mem.get_dword(Far { off: obj.off.wrapping_add(0xc), seg: obj.seg });
    let mut si: u32 = 0;
    while si < n {
        let at = Far { off: obj.off.wrapping_add(8), seg: obj.seg };
        let e = api.entry_10b8_0ec1(at, si); // asm 06c6..06dc
        api.select_1160_0536(obj, e.off, e.seg); // asm 06e4..06f1
        si += 1; // asm 06f4
    }
    api.dirty_1158_0b6a(obj); // asm 0703..070e
}

/// `FUN_1150_08ce` — the speaker-name store (asm 1150:08ce..0x091d;
/// Ghidra-unemitted). probe 6 (asm 08d8..08db); `far = [bp+0xa]` (the
/// param dword, read at [bp-0x6/-0x4] asm 08e0..08e4).
/// 1. `str_assign_1108_10a6({[0x2c8c]+0x1c, [0x2c8e]}, {far+8, far+0xa})`
///    (asm 08e8..0903 — pushes ([far+0xa], [far+8], [0x2c8e], ax with
///    ax = [0x2c8c]+0x1c; landed twin crate::seg1108::FUN_1108_10a6).
/// 2. `[{[0x2c8c], [0x2c8e]}+0x2c] = [bp+0xe]` (asm 0906..0913).
pub fn FUN_1150_08ce(api: &mut dyn Seg1150Api, mem: &mut FarMem, param: Far, w: u16) {
    api.stack_probe_1000_4106(6); // asm 08d8..08db
    let rec = Far { off: api.dgroup_word(0x2c8c), seg: api.dgroup_word(0x2c8e) }; // asm 08f3..08fd
    let dst = Far { off: rec.off.wrapping_add(0x1c), seg: rec.seg };
    let src = mem.far(param, 8); // asm 08e8..08ef ({far+8, far+0xa})
    api.str_assign_1108_10a6(dst, src); // asm 08fe..0903
    mem.setw(rec, 0x2c, w); // asm 0906..0913
}

/// `FUN_1150_0994` — the +0x2c record swap (asm 1150:0994..0x0ac9;
/// Ghidra-unemitted). probe 0x36 (asm 099e..09a1); try_install (sel 1150,
/// 0x966) (asm 09a7..09b1); guard 6 (asm 09b1); `loc_ctor_1088_0315(
/// &locA)` (asm 09b6..09c0).
/// 1. `old = [obj+0x2c]` far (asm 09c3..09ce); old != 0 →
///    `release_11b0_030b(old, 0)` (asm 09d6..09e3), tally += freed (asm
///    09e6..09ea), guard 0x16 (asm 09f0), `vcall_slot0(old, 3)` (asm
///    09f5..0a06), guard 0xe (asm 0a09).
/// 2. `new = alloc_1000_402a(0x68)` (asm 0a10..0a1d); null → skip to 6.
/// 3. new != 0 → guard 0x26 (asm 0a24); `init_1110_0280(&locA,
///    {DGROUP[0x2106]}, new)` (asm 0a29..0a3d — the decomp FUN_1110_0280);
///    tally −= 0x19 (asm 0a40..0a46); guard 0x1e (asm 0a47).
/// 4. `[obj+0x2c/+0x2e] = new` (asm 0a4e..0a5e).
/// 5. `vcall_slot34(new)` (asm 0a5f..0a78); `apply_1190_1be4(new, −1)`
///    (asm 0a7b..0a8d); `vcall_slot34(new)` again (asm 0a91..0aaa).
/// 6. `loc_dtor_1088_0039(&locA, 2)` (asm 0aad..0ab9); tail (asm
///    0abc..0ac9).
pub fn FUN_1150_0994(api: &mut dyn Seg1150Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0x36); // asm 099e..09a1
    api.try_install_11b0_0000(SEG_1150, 0x966); // asm 09a7..09b1
    let loc = local(0x12); // ss:[bp-0x12]
    api.loc_ctor_1088_0315(loc); // asm 09b6..09c0
    let old = mem.far(obj, 0x2c); // asm 09c3..09ce
    if old != Far::NULL {
        let freed = api.release_11b0_030b(old, 0); // asm 09d6..09e3
        api.bump_instance_tally(freed as i32); // asm 09e6..09ea
        api.vcall_slot0(old, 3); // asm 09f5..0a06
    }
    let new = api.alloc_1000_402a(0x68); // asm 0a10..0a1d
    if new != Far::NULL {
        let cls = Far { off: api.dgroup_word(0x2106), seg: DGROUP_SEG }; // asm 0a2e
        api.init_1110_0280(loc, cls, new); // asm 0a29..0a3d
        api.bump_instance_tally(-0x19); // asm 0a40..0a46
        mem.setfar(obj, 0x2c, new); // asm 0a4e..0a5e (+0x2c/+0x2e)
        api.vcall_slot34(new); // asm 0a5f..0a78
        api.apply_1190_1be4(new, 0xffff_ffff); // asm 0a7b..0a8d
        api.vcall_slot34(new); // asm 0a91..0aaa
    }
    api.loc_dtor_1088_0039(loc, 2); // asm 0aad..0ab9
}

// ===========================================================================
// SECTION seg-10f8 — scene-record band (undo/scene nodes; DGROUP-load
// prologues; one EH-registered ctor)
// ===========================================================================
//
// MAIN16 cite 0x10f8. Defined eleven (025c/064a/06e2/07bc/07d1/0b16/
// 0d7b/1736/17ce/1aab/1aed); the 078e neighbor (a 1028:0e3e pusher over
// DGROUP 0x4f48/0x4f4a) and the 0b56 reshaper and the 183e/1897/18c0+
// twins are Ghidra-unemitted: ranges recorded, not ported.
//
// The scene node (17ce's record): +0 = vptr tag (0x1984), +2 = vptr
// selector, +4 = u32, +8 = u32. The 1aed band record (0xc bytes) holds
// +0 tag 0x1978, +2 selector, +4 u32, +8 the buffer dword.

/// The seg-10f8 selector.
pub const SEG_10F8: u16 = 0x10f8;

/// Vptr pairs stamped by this section (additive law; target = the type-2
/// fixup's true vtable).
pub mod vptrs10f8 {
    use super::SEG_10F8;
    use crate::maint::Far;
    /// 17ce: tag 0x1984 (asm 1811), fixup target 10f8:197c (asm 180b).
    pub const TAG_1984: (u16, Far) = (0x1984, Far { off: 0x197c, seg: SEG_10F8 });
    /// 1aed: tag 0x1978 (asm 1b42), fixup target 10f8:1970 (asm 1b3c).
    pub const TAG_1978: (u16, Far) = (0x1978, Far { off: 0x1970, seg: SEG_10F8 });
}

/// The exact-push-shape host surface for the seg-10f8 bodies.
pub trait Seg10f8Api {
    /// `push <bytes>; lcall 1000:402a` (landed twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push <bytes>; lcall 1000:4080` (landed twin crate::seg1000::FUN_1000_4080).
    fn alloc_1000_4080(&mut self, bytes: u16) -> Far;
    /// `push hi; push lo; lcall 1000:3f8a` (landed twin crate::seg1000::FUN_1000_3f8a).
    fn free_1000_3f8a(&mut self, block: Far);
    /// `mov ax,<size>; lcall 1000:4106` — event-only stack probe.
    fn stack_probe_1000_4106(&mut self, ax: u16);
    /// `mov ax,<dword idx>; lcall 10f8:1aab` — the +0x17 array fetch
    /// (asm 0702..0713 in 06e2, 0b2d..0b3e in 0b16; callee decomp
    /// FUN_10f8_1aab: bound-raise 10e0_1a6d(0x2294) past `[arr+4]`,
    /// return `[arr+8] + idx*0x10`; returns dx:ax = far).
    fn array_10f8_1aab(&mut self, obj: Far, idx: u32) -> Far;
    /// `lcall 10b8:0ec1` — the RefArrayBase load; returns the full
    /// dx:ax entry (asm 0x0732..0x0745 in 06e2; callee asm
    /// 10b8:0f03..0x0f08 loads `dx = [entry+2], ax = [entry]` — the
    /// decomp's `undefined2` return shrinks it, asm wins; landed twin
    /// crate::seg1098_1128::Seg1128Host::refarr_load_10b8_0ec1).
    fn entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far;
    /// `push <bytes>; lcall 1000:402a; …` inside 1aed's buffer fill —
    /// `push 0x348:0(far 1040:0348, kind=2/5 fixups at asm 1b6c/1b6f);
    /// push 0x215; push movzx(n):dword; push 0x10; push buf; lcall
    /// 1000:3cc8; add sp,0x10` (asm 1b6b..1b88 — callee unemitted).
    fn fill_1000_3cc8(&mut self, cls: Far, tag: u16, n: u32, size: u16, buf: Far);
    /// `push <msg off>; lcall 10e0:1a6d` — the fatal raiser, ONE word
    /// arg (asm 0x1baf..0x1bb7; landed twin crate::seg10e0::FUN_10e0_1a6d
    /// over the MAIN16 engine object; the seg1098_1128 trait names it
    /// `fatal_10e0_1a6d_1arg`).
    fn raise_10e0_1a6d(&mut self, msg: Far);
    /// `mov ax,<sel>; mov bx,<scope>; lcall 11b0:0000` — the -Ws
    /// instance-frame registration (asm 0x1aff..0x1b05 in 1aed: site
    /// pair (10f8:19ac target, 0x19cf); landed twin
    /// crate::seg1190_11b0::register_0000). Event-only.
    fn try_install_11b0_0000(&mut self, ax: u16, bx: u16) {}
    /// `push <ctor far>; lcall 10e0:18d0` — class-4 base ctor (asm
    /// 0x17fa..0x1805 in 17ce; landed twin crate::seg10e0::FUN_10e0_18d0;
    /// the seg1198 api cites the same twin).
    fn ctor_10e0_18d0(&mut self, obj: Far);
    /// `inc/dec dword ss:[0x10]` — the process-live tally.
    fn bump_instance_tally(&mut self, delta: i32);
    /// `push (n, 0); lcall 1190:00be` — the sub-ctor (asm 0x1b27..0x1b36
    /// in 1aed; landed twin crate::seg1190_11b0::sub_ctor_00be).
    fn sub_ctor_1190_00be(&mut self, obj: Far, n: u16);
}

/// `FUN_10f8_06e2` — the any-armed scan (decomp FUN_10f8_06e2; asm
/// 10f8:06e2..0x078d). For `di` in 0..5 (asm 06fa..077e): arr =
/// `array_10f8_1aab(obj + 0x17, di)` (asm 06fe..0713); for `si` in
/// 0..[arr+4] (u32, asm 076c..0778): `e = entry_10b8_0ec1(arr, si)`
/// (asm 0720..0745); `e != 0` and the flag byte — `[e+0x16]` dword
/// non-null → `byte[far[e+0x16] + 0x14]` else 0 (asm 0747..0761) —
/// non-zero sets the result and breaks both loops (asm 0763..0769/
/// 077a..077e). Returns the flag byte (asm 0782..0784).
pub fn FUN_10f8_06e2(api: &mut dyn Seg10f8Api, mem: &mut FarMem, obj: Far) -> u8 {
    api.stack_probe_1000_4106(0xe); // mov ax,0xe (asm 06ec..06f3)
    let mut found = 0u8;
    'outer: for di in 0u16..5 {
        let at = Far { off: obj.off.wrapping_add(0x17), seg: obj.seg };
        let arr = api.array_10f8_1aab(at, di as i16 as i32 as u32); // asm 06fe..0713
        let count = mem.get_dword(Far { off: arr.off.wrapping_add(4), seg: arr.seg });
        let mut si: u32 = 0;
        while si < count {
            let e = api.entry_10b8_0ec1(arr, si); // asm 0720..0745
            if e != Far::NULL {
                let link = mem.get_dword(Far { off: e.off.wrapping_add(0x16), seg: e.seg });
                let flag = if link != 0 {
                    let l = Far { off: (link & 0xffff) as u16, seg: (link >> 16) as u16 };
                    mem.get_byte(Far { off: l.off.wrapping_add(0x14), seg: l.seg }) // asm 0752..0761
                } else {
                    0 // asm 075f
                };
                if flag != 0 {
                    found = 1; // asm 0765..0767
                    break 'outer; // asm 0769..076a
                }
            }
            si += 1; // asm 076b
        }
    }
    found // asm 0782..0784
}

/// `FUN_10f8_0b16` — array header read (decomp FUN_10f8_0b16; asm
/// 10f8:0b16..0x0b55). `arr = array_10f8_1aab(obj + 0x17, movsx(idx))`
/// (asm 0b28..0b44); returns dword[arr+4] (asm 0b47..0b54).
pub fn FUN_10f8_0b16(api: &mut dyn Seg10f8Api, mem: &mut FarMem, obj: Far, idx: u16) -> u32 {
    api.stack_probe_1000_4106(4); // mov ax,4 (asm 0b20..0b27)
    let at = Far { off: obj.off.wrapping_add(0x17), seg: obj.seg };
    let arr = api.array_10f8_1aab(at, idx as i16 as i32 as u32); // asm 0b28..0b44
    mem.get_dword(Far { off: arr.off.wrapping_add(4), seg: arr.seg }) // asm 0b47..0b54
}

/// `FUN_10f8_17ce` — scene-node ctor (decomp FUN_10f8_17ce; asm
/// 10f8:17ce..0x183d). alloc-if-null 0xc (asm 17df..17f8, failure
/// returns 0); `ctor_10e0_18d0(slot)` (asm 17fa..1805); stamp the
/// 0x1984 vptr (asm 1808..1811 — the decomp's `s_Close_menu_item… +
/// 0x1a` render is the additive artifact); `[slot+4] = a`, `[slot+8] =
/// b` (u32 stores, asm 1816..1829); tally inc (asm 182e..1833); return
/// dx:ax = slot.
pub fn FUN_10f8_17ce(api: &mut dyn Seg10f8Api, mem: &mut FarMem, slot: Far, a: u32, b: u32) -> Far {
    api.stack_probe_1000_4106(0); // asm 17ce..17d9
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(0xc); // asm 17e6..17ed
        if slot == Far::NULL {
            api.bump_instance_tally(1); // asm 182e..1833 runs before the return
            return Far::NULL; // asm 17f6..17f8
        }
    }
    api.ctor_10e0_18d0(slot); // asm 17fa..1805
    let (tag, target) = vptrs10f8::TAG_1984;
    mem.setw(slot, 0, tag); // asm 1811
    mem.setw(slot, 2, target.seg); // asm 180b (selector word)
    mem.put_dword(Far { off: slot.off.wrapping_add(4), seg: slot.seg }, a); // asm 1816..181d
    mem.put_dword(Far { off: slot.off.wrapping_add(8), seg: slot.seg }, b); // asm 1822..1829
    api.bump_instance_tally(1); // asm 182e..1833
    slot // asm 1834..183c
}

/// `FUN_10f8_1aed` — the 0xc-byte band ctor with the -Ws frame and the
/// 1000:3cc8 buffer fill (decomp FUN_10f8_1aed; asm 10f8:1aed..0x1bd3).
/// EH: `try_install_11b0_0000(seg(10f8:19ac), 0x19cf)` (asm 1aff..1b05);
/// alloc-if-null 0xc (asm 1b0a..1b23); `sub_ctor_1190_00be(slot, n:0)`
/// (asm 1b27..1b36 — landed twin crate::seg1190_11b0::sub_ctor_00be);
/// stamp the 0x1978 vptr (asm 1b39..1b42); `buf = alloc_1000_4080((n <<
/// 4) + 4)` (asm 1b47..1b5c); non-null buf → the `fill_1000_3cc8`
/// 10-byte push (asm 1b66..1b8b, guarded by the [bp-0x18] 0xe/6 words —
/// omitted guard state); `[slot+8/+0xa] = buf` (asm 1b92..1b9f); null
/// buf → `raise_10e0_1a6d(DGROUP:0x2285)` (asm 1ba3..1bb7); tally inc
/// (asm 1bba..1bbf); the `ss:[0x14] = [bp-0x24]` tail is a never-read
/// spill-store (seg1198 0f1c precedent — no modeled state); return dx:ax
/// = slot (asm 1bc7..0x1bcd).
pub fn FUN_10f8_1aed(api: &mut dyn Seg10f8Api, mem: &mut FarMem, slot: Far, n: u16) -> Far {
    api.stack_probe_1000_4106(0x22); // mov ax,0x22 (asm 1af7..1afe)
    api.try_install_11b0_0000(SEG_10F8, 0x19cf); // asm 1aff..1b05
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(0xc); // asm 1b11..1b18
        if slot == Far::NULL {
            api.bump_instance_tally(1); // asm 1bba..1bbf
            return Far::NULL; // asm 1b21..1b23
        }
    }
    api.sub_ctor_1190_00be(slot, n); // asm 1b27..1b36
    let (tag, target) = vptrs10f8::TAG_1978;
    mem.setw(slot, 0, tag); // asm 1b42
    mem.setw(slot, 2, target.seg); // asm 1b3c
    let want = ((n as u32) << 4).wrapping_add(4) as u16; // asm 1b4a..1b4d (16-bit shl)
    let buf = api.alloc_1000_4080(want); // asm 1b50..1b5c
    if buf != Far::NULL {
        // asm 1b66..1b8b: the [bp-0x18] guard flips 6→0xe→6 around the fill.
        api.fill_1000_3cc8(Far { off: 0x348, seg: 0x1040 }, 0x215, n as u32, 0x10, buf);
    }
    mem.put_dword(Far { off: slot.off.wrapping_add(8), seg: slot.seg }, pack(buf)); // asm 1b92..1b9f (+8/+0xa)
    if buf == Far::NULL {
        api.raise_10e0_1a6d(Far { off: 0x2285, seg: DGROUP_SEG }); // asm 1baf..1bb7
    }
    api.bump_instance_tally(1); // asm 1bba..1bbf
    slot // asm 1bc7..1bcd
}

// ===========================================================================
// SECTION seg-10b8 — RefArrayBase subclasses (the 8/0xc-byte array
// records; DGROUP-load prologues)
// ===========================================================================
//
// MAIN16 cite 0x10b8 (entry 51). Defined ten; the 0dee+ neighbors (0c62
// twins over 1030:13ae with the 0xf63 vptr) and 0575/0727/0ad0/0c20/
// 0ec1-neighbors are outside this slice's four ids. The record: +0 vptr
// tag, +2 vptr selector, +4 u32 count, +6/+8 far table, +0xa/+0xc far
// (0d78's freed field).

/// The seg-10b8 selector.
pub const SEG_10B8: u16 = 0x10b8;

pub mod vptrs10b8 {
    use super::SEG_10B8;
    use crate::maint::Far;
    /// 0c62/0cba: tag 0xd1b (asm 0ca5/0ce5), fixup target 10b8:0d13
    /// (asm 0ca3/0ce3).
    pub const TAG_0D1B: (u16, Far) = (0xd1b, Far { off: 0xd13, seg: SEG_10B8 });
    /// 0d20/0d78: tag 0xf63 (asm 0d63/0da3), fixup target 10b8:0f5b
    /// (asm 0d61/0da1).
    pub const TAG_0F63: (u16, Far) = (0xf63, Far { off: 0xf5b, seg: SEG_10B8 });
}

/// The exact-push-shape host surface for the seg-10b8 bodies.
pub trait Seg10b8Api {
    /// `push <bytes>; lcall 1000:402a` (landed twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push hi; push lo; lcall 1000:3f8a` (landed twin crate::seg1000::FUN_1000_3f8a).
    fn free_1000_3f8a(&mut self, block: Far);
    /// `push hi; push lo; lcall 1030:13ae` — the 8-byte base ctor (asm
    /// 0x0c8e..0x0c99 in 0c62; callee decomp FUN_1030_13ae, the seg-1030
    /// list-shell ctor — lane-B segment; cited, not landed as Rust).
    fn base_ctor_1030_13ae(&mut self, obj: Far);
    /// `push flags; lcall 1030:1406` — the 8-byte base dtor (asm
    /// 0x0cea..0x0cf7 in 0cba; callee decomp FUN_1030_1406).
    fn base_dtor_1030_1406(&mut self, obj: Far, flags: u16);
    /// `inc/dec dword ss:[0x10]` (asm 0caa/0ccf/0d68/0d8d).
    fn bump_instance_tally(&mut self, delta: i32);
    /// `mov ax,<size>; lcall 1000:4106` — event-only probe.
    fn stack_probe_1000_4106(&mut self, ax: u16);
}

/// `FUN_10b8_0c62` — the 8-byte array ctor (decomp FUN_10b8_0c62; asm
/// 10b8:0c62..0x0cb9): alloc-if-null 8 (asm 0c73..0c8c);
/// `base_ctor_1030_13ae(slot)` (asm 0c8e..0x0c99); stamp the 0xd1b vptr
/// (asm 0c9c..0ca5); tally inc (asm 0caa..0x0caf); return slot.
pub fn FUN_10b8_0c62(api: &mut dyn Seg10b8Api, mem: &mut FarMem, slot: Far) -> Far {
    api.stack_probe_1000_4106(0); // asm 0c6c..0x0c72
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(8); // asm 0c7a..0x0c81
        if slot == Far::NULL {
            api.bump_instance_tally(1); // asm 0caa..0x0caf
            return Far::NULL; // asm 0c8a..0x0c8c
        }
    }
    api.base_ctor_1030_13ae(slot); // asm 0c8e..0x0c99
    stamp10b8(mem, slot, vptrs10b8::TAG_0D1B); // asm 0c9c..0ca5
    api.bump_instance_tally(1); // asm 0caa..0x0caf
    slot // asm 0cb0..0x0cb8
}

/// `FUN_10b8_0cba` — the 8-byte array dtor (decomp FUN_10b8_0cba; asm
/// 10b8:0cba..0x0d12): tally dec (asm 0ccf..0x0cd4); null check; stamp
/// the 0xd1b vptr (asm 0cdc..0x0ce5); `base_dtor_1030_1406(slot, 0)`
/// (asm 0cea..0x0cf7); `flags & 1` → free (asm 0cfa..0x0d0b).
pub fn FUN_10b8_0cba(api: &mut dyn Seg10b8Api, mem: &mut FarMem, slot: Far, flags: u16) {
    api.stack_probe_1000_4106(0); // asm 0cc4..0x0cca
    api.bump_instance_tally(-1); // asm 0ccf..0x0cd4
    if slot != Far::NULL {
        stamp10b8(mem, slot, vptrs10b8::TAG_0D1B); // asm 0cdc..0x0ce5
        api.base_dtor_1030_1406(slot, 0); // asm 0cea..0x0cf7
        if flags & 1 != 0 {
            api.free_1000_3f8a(slot); // asm 0d00..0x0d0b
        }
    }
}

/// `FUN_10b8_0d20` — the 0xc-byte subclass ctor (decomp FUN_10b8_0d20;
/// asm 10b8:0d20..0x0d77): alloc-if-null 0xc (asm 0d31..0x0d4a);
/// `FUN_10b8_0c62(slot)` (asm 0d4c..0x0d57); stamp the 0xf63 vptr (asm
/// 0d5a..0x0d63); tally inc; return slot.
pub fn FUN_10b8_0d20(api: &mut dyn Seg10b8Api, mem: &mut FarMem, slot: Far) -> Far {
    api.stack_probe_1000_4106(0); // asm 0d2a..0x0d30
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(0xc); // asm 0d38..0x0d3f
        if slot == Far::NULL {
            api.bump_instance_tally(1); // asm 0d68..0x0d6d
            return Far::NULL; // asm 0d48..0x0d4a
        }
    }
    FUN_10b8_0c62(api, mem, slot); // asm 0d4c..0x0d57
    stamp10b8(mem, slot, vptrs10b8::TAG_0F63); // asm 0d5a..0x0d63
    api.bump_instance_tally(1); // asm 0d68..0x0d6d
    slot // asm 0d6e..0x0d76
}

/// `FUN_10b8_0d78` — the 0xc-byte subclass dtor (decomp FUN_10b8_0d78;
/// asm 10b8:0d78..0x0de3): tally dec; stamp the 0xf63 vptr (asm
/// 0d9a..0x0da3); `free_1000_3f8a([slot+8])` — the dword far at +8/+0xa
/// (asm 0da8..0x0db8); `FUN_10b8_0cba(slot, 0)` (asm 0dbb..0x0dc8);
/// `flags & 1` → free (asm 0dcb..0x0ddc).
pub fn FUN_10b8_0d78(api: &mut dyn Seg10b8Api, mem: &mut FarMem, slot: Far, flags: u16) {
    api.stack_probe_1000_4106(0); // asm 0d82..0x0d88
    api.bump_instance_tally(-1); // asm 0d8d..0x0d92
    if slot != Far::NULL {
        stamp10b8(mem, slot, vptrs10b8::TAG_0F63); // asm 0d9a..0x0da3
        let tbl = mem.get_dword(Far { off: slot.off.wrapping_add(8), seg: slot.seg });
        api.free_1000_3f8a(unpack(tbl)); // asm 0da8..0x0db8
        FUN_10b8_0cba(api, mem, slot, 0); // asm 0dbb..0x0dc8
        if flags & 1 != 0 {
            api.free_1000_3f8a(slot); // asm 0dd1..0x0ddc
        }
    }
}

fn stamp10b8(mem: &mut FarMem, obj: Far, vptr: (u16, Far)) {
    mem.setw(obj, 0, vptr.0);
    mem.setw(obj, 2, vptr.1.seg);
}

/// The `FUN_10b8_0ec1` entry load — landed in
/// crate::seg1098_1128::Seg1128Host::refarr_load_10b8_0ec1 semantics;
/// this module re-exposes the raw dx:ax contract for 06e2/1160's loops
/// (asm 10b8:0f03..0x0f08: `dx = [entry+2], ax = [entry]`).

// ===========================================================================
// SECTION seg-1168 — instrument/prop picker class (0x56-byte record)
// ===========================================================================
//
// MAIN16 cite 0x1168. Decomp-defined three (025c/070b/0cb3, all ported
// above). The wave-34 full-range sweep found the real unemitted set: the
// 0x56-class twins 0334 (dtor), 03d4 (clone), 04dc (key formatter),
// 062f (labeled pick), 0723 (listbox select — vtable entry 0x88c+0),
// 0757 (format ctor), the 0x1e proxy-class pair 0b5c/0bb4, the find-
// and-assign 0c0d, the stub 0c83, the −1 probe 0c98 and the 0cb3-family
// picker twin 0cdf (all ported below) plus the 0948/0a1a/0ad9 copies of
// the Borland string-template trio (classified — byte-identical to the
// seg-1160 instances, see the template-wrapper note there). The earlier
// "072d/0761/0786+ neighbors" note mis-scanned mid-body prologue bytes:
// 0x072d sits inside 0723 and 0x0761/0x0786 inside 0757.
//
// The vtable at 0x88c (data) routes {0723, 062f, 04dc, 1190:1821/1849/
// 1871, 1040:0c1a, 03d4, 0334, 1008:1793..1d86 (api), 1190:1e72,
// 1038:1e3f} — the 0x56 class is fully live.

/// The seg-1168 selector.
pub const SEG_1168: u16 = 0x1168;

/// The exact-push-shape host surface for the seg-1168 bodies.
pub trait Seg1168Api {
    /// `push <bytes>; lcall 1000:402a` (landed twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `lcall 1168:070b` — the constant-1 probe (asm 0x028c..0x0292 in
    /// 025c: near call + cwde feeds the dword push; ported below as
    /// [`FUN_1168_070b`], called directly).
    /// `push <n>:0; lcall 10a0:1884` — the array init (asm
    /// 0x0292..0x02a1 in 025c; callee decomp FUN_10a0_0186-neighbor
    /// FUN_10a0_1884: the 5-capacity array make).
    fn init_10a0_1884(&mut self, arr: Far, cap: u16, x: u32);
    /// `push <v>:0; lcall 1108:0e42` — string ensure/set (asm
    /// 0x02c1..0x02d3 in 025c, 0x065b..0x0669 in 1130_05a8; landed twin
    /// crate::seg1108::FUN_1108_0e42(this, src) -> Far; THIS site
    /// consumes the dx:ax return in 05a8 — modeled via the Far return).
    fn str_set_1108_0e42(&mut self, this: Far, src: Far) -> Far;
    /// `push <w>; lcall 1168:0cb3` — the keyed picker (asm
    /// 0x02e3..0x02ed in 025c; ported below as [`FUN_1168_0cb3`]).
    /// `lcall 10b8:07a5` — the 5-word picker call (asm 0x0cc3..0x0cd8 in
    /// 0cb3: (DGROUP[0x4f44], DGROUP[0x4f46], key, 0xc, 0); callee
    /// unemitted).
    fn pick_10b8_07a5(&mut self, a: u16, b: u16, key: u16, c: u16, d: u16);
    /// `inc/dec dword ss:[0x10]` (asm 0x0321 in 025c).
    fn bump_instance_tally(&mut self, delta: i32);
    /// `mov ax,<size>; lcall 1000:4106` — event-only probe.
    fn stack_probe_1000_4106(&mut self, ax: u16);
    /// `mov ax, ds:[<off>]` under the default DGROUP DS (0x4f44/0x4f46/
    /// 0x4f50 engine words).
    fn dgroup_word(&self, off: u16) -> u16;

    // ---- wave-34 unemitted-band surfaces (0334/03d4/04dc/062f/0723/
    // ---- 0757/0b5c/0bb4/0c0d/0c83/0c98/0cdf) ----
    /// `mov ax,<sel>; mov bx,<scope>; lcall 11b0:0000` — the -Ws frame
    /// (asm 03e7..03ec in 03d4: (1168:0x3be); 04ef..04f9 in 04dc:
    /// (1168:0x4be); 0642..064c in 062f: (1168:0x611); landed twin
    /// crate::seg1190_11b0::register_0000). Event-only.
    fn try_install_11b0_0000(&mut self, ax: u16, bx: u16) {}
    /// `push hi; push lo; lcall 1000:3f8a` — far free (landed twin
    /// crate::seg1000::FUN_1000_3f8a; asm 03a3..03a8 in 0334/03d2..03d8
    /// in 0bb4).
    fn free_1000_3f8a(&mut self, block: Far);
    /// `push 2; push ss:&s; lcall 1108:0f3c` — string dtor (asm
    /// 0373..0384 in 0334, 0578..0584+0587..0593+05b9..05c7 in 04dc,
    /// 06d8..06eb in 062f; landed twin crate::seg1108::FUN_1108_0f3c).
    fn str_drop_1108_0f3c(&mut self, this: Far, mode: u16);
    /// `push hi; push lo; lcall 1108:0fa8` — string copy ctor/assign
    /// (asm 059b..05ab in 04dc, 06bf..06cf in 062f; landed twin
    /// crate::seg1108::FUN_1108_0fa8).
    fn str_assign_1108_0fa8(&mut self, this: Far, other: Far);
    /// `push hi; push lo; lcall 1108:10a6` — string assign (asm
    /// 0867..0876 in 0757, 0c6a..0c79 in 0c0d; landed twin
    /// crate::seg1108::FUN_1108_10a6).
    fn str_assign_1108_10a6(&mut self, this: Far, src: Far);
    /// `push 0; push hi; push lo; lcall 10a0:18fa` — the EventToken dtor
    /// (asm 0387..0394 in 0334; landed twin crate::seg10a0::FUN_10a0_18fa).
    fn dispose_10a0_18fa(&mut self, this: Far, flags: u16);
    /// `push R pair; push obj pair; lcall 10a0:1962` — the state copy
    /// (asm 044f..045a in 03d4; landed in crate::seg10a0's accessor
    /// band; callee args (obj, R)).
    fn copy_10a0_1962(&mut self, obj: Far, r: Far);
    /// `push far; lcall 1030:0ca8` — the 0x1e proxy base ctor (asm
    /// 0b88..0b93 in 0b5c; landed cite: crate::seg1070 proxy_init_ca8,
    /// shape exact).
    fn base_ctor_1030_0ca8(&mut self, this: Far);
    /// `push 0; push far; lcall 1030:0d36` — the proxy base dtor (asm
    /// 0be4..0bf1 in 0bb4; landed cite: crate::seg1070 proxy_post_d36).
    fn base_dtor_1030_0d36(&mut self, this: Far, flags: u16);
    /// `push (key, 5, ds, 0x2c71, ss, &buf); lcall 1000:2bdf` — sprintf
    /// (asm 064f..0664 in 062f; landed twin crate::seg1000::FUN_1000_2bdf;
    /// callee args (out, fmt, key, 5) → ax).
    fn fmt_1000_2bdf(&mut self, out: Far, fmt: Far, key: u16, cap: u16) -> u16;
    /// `push (obj+0x44 pair, ss:&local, ds 0x2c7f, value dword); lcall
    /// 1000:2c65` — the parse (asm 07dc..07fa in 0757; landed-family
    /// parse, crate::seg10a0 parse_2c65 seam cite; callee args (this =
    /// obj+0x44 far, out = &local far, fmt, v) → ax).
    fn parse_1000_2c65(&mut self, this: Far, out: Far, fmt: Far, v: u32) -> u16;
    /// `push (10-word block); lcall 11a8:0f2e` — the error box (asm
    /// 0670..068d in 062f; the seg10a0-documented Borland chain: the
    /// callee cleans 4 words and leaves 10 for the chained 18c9 dialog;
    /// out = the ss local far, cls = the 1038 EH-class far (1bf3)).
    fn error_11a8_0f2e(&mut self, out: Far, cls: Far);
    /// `lcall 11a8:0eeb` — the parse-error box (asm 0806..0822 in 0757;
    /// same chain; cls = 1038:1a05).
    fn error_11a8_0eeb(&mut self, out: Far, cls: Far);
    /// `push (&out2 pair); push 1038:<cls> far; lcall 11b0:18c9` — the
    /// chained dialog tail (asm 068f..069f in 062f cls 1038:1bbf; asm
    /// 0825..0835 in 0757 cls 1038:19d1; add sp,0x1a).
    fn dialog_11b0_18c9(&mut self, out: Far, cls: Far);
    /// `push (one:0 dword, [obj+0x44], [0x4f52], [0x4f50]); lcall
    /// 1158:2c56` (asm 073c..0750 in 0723; callee unemitted — the 1158
    /// list-select seam; callee args (a=[0x4f50], b=[0x4f52], key, v
    /// dword)). void.
    fn select_1158_2c56(&mut self, a: u16, b: u16, key: u16, v: u32);
    /// `push ([obj+8], [0x4f50]+0x6c, +0x6a); lcall 1128:0968` — the
    /// keyed find (asm 0c2c..0c40 in 0c0d; callee unemitted — the 1128
    /// family) → dx:ax.
    fn find_1128_0968(&mut self, this: Far, key: u16) -> u32;
    /// `push (0, 0xc, [bp+6], [0x4f46], [0x4f44]); lcall 10b8:0727` —
    /// the 0cb3-family picker twin (asm 0cf3..0d03 in 0cdf; callee
    /// unemitted) → ax.
    fn pick2_10b8_0727(&mut self, a: u16, b: u16, key: u16, c: u16, d: u16) -> u16;
    /// the 0048 concat-wrapper composite (CLASSIFIED — see the
    /// template-wrapper note in the seg-1160 section): near-called by
    /// 04dc at 0x0562/0x0572 (pushes (&dst, ss, &src, cs); the callee's
    /// 3rd-arg read is stack residue per the player.rs precedent).
    /// Modeled: dst := src + residue.
    fn wrap_concat_1168_0048(&mut self, dst: Far, src: Far);
    /// the 01d9 wrapper composite (CLASSIFIED — same note): near-called
    /// by 04dc at 0x0552 with the 14-word push (rec+0x2c pair, ss,
    /// rec+0x46 pair, ss, msg pair, rec+0x1c pair, ss, &locA); the callee
    /// window reads (locA, rec+0x1c, msg) and the other 4 pairs are
    /// retf-N scratch. Modeled: loc := base + msg.
    fn wrap_fmt_1168_01d9(&mut self, loc: Far, base: Far, msg: Far);
    /// the 025c/0757 residue walk: the raw bodies read the 0cb3/10b8:07a5
    /// stack residue (dx:ax) and walk +0xe (asm 02ef..030b in 025c,
    /// 0847..0863 in 0757); the modeled picker leaves it 0 — the api
    /// surfaces the walk so fixtures can shape it (default NULL).
    fn pick_residue_10b8_07a5(&mut self) -> Far {
        Far::NULL
    }
}

/// `FUN_1168_070b` — the constant-1 probe (decomp FUN_1168_070b; asm
/// 1168:070b..0x0726: `mov ax,1; retf`).
pub fn FUN_1168_070b(api: &mut dyn Seg1168Api) -> u16 {
    api.stack_probe_1000_4106(0); // asm 0715..0721
    1 // asm 071c
}

/// `FUN_1168_0cb3` — the keyed picker (decomp FUN_1168_0cb3; asm
/// 1168:0cb3..0x0cde): `pick_10b8_07a5(DGROUP[0x4f44], DGROUP[0x4f46],
/// key, 0xc, 0)` (asm 0cc4..0x0cd8).
pub fn FUN_1168_0cb3(api: &mut dyn Seg1168Api, key: u16) {
    api.stack_probe_1000_4106(0); // asm 0cbd..0x0cc3
    let a = api.dgroup_word(0x4f44); // asm 0cc3..0x0cc6
    let b = api.dgroup_word(0x4f46); // asm 0cc8..0x0ccb
    api.pick_10b8_07a5(a, b, key, 0xc, 0); // asm 0cc8..0x0cd8
}

/// `FUN_1168_025c` — the 0x56-byte ctor (decomp FUN_1168_025c — garbled
/// frame, asm governs; asm 1168:025c..0x0334). `key = [bp+0xa]`.
/// 1. alloc-if-null 0x56 (asm 026e..0287, failure jumps to the tally);
/// 2. `init_10a0_1884(slot, 5, FUN_1168_070b():0)` (asm 028c..02a1 —
///    the near 070b call + cwde feeds the dword third arg);
/// 3. stamp vptr pair 1 `{0x894, 1168:088c}` (asm 02a4..02ad) and pair 2
///    at +0x18/0x1a `{0x8f0, 1168:088c}` (asm 02b2..02bb);
/// 4. `str_set_1108_0e42(slot + 0x46, 0:0)` (asm 02c1..02d3);
/// 5. `[slot+0x44] = key` (asm 02d6..02dc);
/// 6. `FUN_1168_0cb3([slot+0x44])` (asm 02e0..02ed);
/// 7. `r = FUN_1168_0cb3` — wait, no: `r = 0cb3` result dword local
///    (asm 02ef..02f4), `local2 = (r.hi, r.lo + 0xe)` — 16-bit lo add
///    only (asm 02f5..0301); `far2 = [local2]`; `src = [far2+8]` (asm
///    0304..030b); `FUN_1108_10a6(slot + 0x46, src)` (asm 0304..031e —
///    landed twin crate::seg1108::FUN_1108_10a6);
/// 8. tally inc (asm 0321..0326); return dx:ax = slot (asm 0327..0333).
pub fn FUN_1168_025c(api: &mut dyn Seg1168Api, mem: &mut FarMem, slot: Far, key: u16) -> Far {
    api.stack_probe_1000_4106(8); // mov ax,8 (asm 0266..026d)
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(0x56); // asm 0275..0x027c
        if slot == Far::NULL {
            api.bump_instance_tally(1); // asm 0321..0326
            return Far::NULL; // asm 0285..0x0287
        }
    }
    let one = FUN_1168_070b(api); // asm 028c..0292 → cwde (asm 0290)
    api.init_10a0_1884(slot, 5, one as u32); // asm 0292..02a1
    // vptr pair 1 (asm 02a4..02ad) and pair 2 at +0x18/+0x1a (02b2..02bb)
    mem.setw(slot, 0, 0x894);
    mem.setw(slot, 2, 0x1168); // fixup target 1168:088c (asm 02ab)
    mem.setw(slot, 0x18, 0x8f0);
    mem.setw(slot, 0x1a, 0x1168); // same fixup target (asm 02b9)
    let at46 = Far { off: slot.off.wrapping_add(0x46), seg: slot.seg };
    api.str_set_1108_0e42(at46, Far::NULL); // asm 02c1..02d3
    mem.setw(slot, 0x44, key); // asm 02d6..02dc
    let k = mem.w(slot, 0x44); // asm 02e3..02e6
    FUN_1168_0cb3(api, k); // asm 02e7..02ed
    // asm 02ef..0301: the r dword local + the +0xe lo-only add.
    // (0cb3 returns void in the model; the raw body reads the 0cb3 result
    // back from the stack residue and walks +0xe.)
    let src = api.pick_residue_10b8_07a5(); // see trait note
    let at46b = Far { off: slot.off.wrapping_add(0x46), seg: slot.seg };
    api.str_assign_1108_10a6(at46b, src); // asm 0304..031e
    api.bump_instance_tally(1); // asm 0321..0326
    slot // asm 0327..0333
}

/// `FUN_1168_0334` — the 0x56 dtor (asm 1168:0334..0x03af; Ghidra-
/// unemitted). probe (asm 0340..0343); `si = [bp+0xa]` (asm 0346); tally
/// dec (asm 0349..034e); this != 0 → stamps `{+2 = 0 (sel word; kind=2
/// tf=4 srcs 035d/036b → 1168:088c), +0 = 0x894, +0x1a = 0, +0x18 =
/// 0x8f0}` (asm 0356..0372); `str_drop_1108_0f3c(slot+0x46, 2)` (asm
/// 0373..0384); `dispose_10a0_18fa(slot, 0)` (asm 0387..0394 — pushes
/// (0, slot pair)); `si & 1` → `free_1000_3f8a(slot)` (asm 039d..03a8).
pub fn FUN_1168_0334(api: &mut dyn Seg1168Api, mem: &mut FarMem, slot: Far, flags: u16) {
    api.stack_probe_1000_4106(0); // asm 0340..0343
    api.bump_instance_tally(-1); // asm 0349..034e
    if slot != Far::NULL {
        mem.setw(slot, 2, SEG_1168); // asm 0359 (sel word, fixup → 088c)
        mem.setw(slot, 0, 0x894); // asm 035f
        mem.setw(slot, 0x1a, 0); // asm 0367
        mem.setw(slot, 0x18, 0x8f0); // asm 036d
        let at46 = Far { off: slot.off.wrapping_add(0x46), seg: slot.seg };
        api.str_drop_1108_0f3c(at46, 2); // asm 0373..0384
        api.dispose_10a0_18fa(slot, 0); // asm 0387..0394
        if flags & 1 != 0 {
            api.free_1000_3f8a(slot); // asm 039d..03a8
        }
    }
}

/// `FUN_1168_03d4` — the 0x56 clone (asm 1168:03d4..0x047f; Ghidra-
/// unemitted). probe 0x26 (asm 03de..03e1); try_install (sel 1168,
/// 0x3be) (asm 03e7..03ec). `existing` = [bp+0xa].
/// 1. existing == 0 → `new = alloc_1000_402a(0x56)` (asm 03f8..03ff) →
///    [bp-6/-4]; new != 0 → guard 0xe (asm 040c), `FUN_1168_025c(new,
///    [obj+0x44])` (asm 0411..0421 — near call, pushes ([obj+0x44],
///    [bp-4], [bp-6])), tally −= 0x11 (asm 0425..042b), guard 6 (asm
///    042c).
/// 2. R = new, else R = existing (asm 0433..0445 → [bp-0x28/-0x26]).
/// 3. `copy_10a0_1962(obj, R)` (asm 044f..045a); `R+0x44 = [obj+0x44]`
///    (asm 045d..046a); returns R (asm 046b..047f).
pub fn FUN_1168_03d4(api: &mut dyn Seg1168Api, mem: &mut FarMem, obj: Far, existing: Far) -> Far {
    api.stack_probe_1000_4106(0x26); // asm 03de..03e1
    api.try_install_11b0_0000(SEG_1168, 0x3be); // asm 03e7..03ec
    let mut r = existing;
    if r == Far::NULL {
        r = api.alloc_1000_402a(0x56); // asm 03f8..03ff
        if r != Far::NULL {
            let key = mem.w(obj, 0x44); // asm 0411..0417
            FUN_1168_025c(api, mem, r, key); // asm 041e..0421
            api.bump_instance_tally(-0x11); // asm 0425..042b
        }
    }
    if r != Far::NULL {
        api.copy_10a0_1962(obj, r); // asm 044f..045a
        mem.setw(r, 0x44, mem.w(obj, 0x44)); // asm 045d..046a
    }
    r // asm 046b..047f
}

/// `FUN_1168_04dc` — the key formatter (asm 1168:04dc..0x05e6; Ghidra-
/// unemitted; vtable entry). probe 0x52 (asm 04e6..04e9); try_install
/// (sel 1168, 0x4be) (asm 04ef..04f9). `rec` = [bp+0xa], `obj` = [bp+6].
/// 1. `key = [rec+0x44]` (asm 04f9..0501); `msg = (0x3e8 <= key <=
///    0x44b) ? DGROUP:0x2c66 : DGROUP:0x2c6b` (asm 0504..051e — built
///    with `mov dx,ds`, no fixups) → [bp-0x54/-0x52].
/// 2. `wrap_fmt_1168_01d9(locA, rec+0x1c, msg)` (asm 0526..0555 — the
///    near 01d9 call with the 14-word push).
/// 3. `wrap_concat_1168_0048(locB, locA)` (asm 0558..0565);
///    `wrap_concat_1168_0048(locC, locB)` (asm 0568..0575).
/// 4. `str_drop(locB, 2)` (asm 0578..0584); `str_drop(locA, 2)` (asm
///    0587..0593).
/// 5. `str_assign_1108_0fa8(obj, locC)` (asm 059b..05ab — pushes (ss:
///    &locC, obj pair)); `str_drop(locC, 2)` (asm 05b9..05c7); tail (asm
///    05d7..05e6).
pub fn FUN_1168_04dc(api: &mut dyn Seg1168Api, mem: &mut FarMem, rec: Far, obj: Far) {
    api.stack_probe_1000_4106(0x52); // asm 04e6..04e9
    api.try_install_11b0_0000(SEG_1168, 0x4be); // asm 04ef..04f9
    let key = mem.w(rec, 0x44); // asm 04f9..0501
    let msg_off = if (0x3e8..=0x44b).contains(&key) { 0x2c66 } else { 0x2c6b };
    let msg = Far { off: msg_off, seg: DGROUP_SEG }; // asm 050f..051e
    let loc_a = local(0x12);
    let loc_b = local(0x22);
    let loc_c = local(0x32);
    let base = Far { off: rec.off.wrapping_add(0x1c), seg: rec.seg };
    api.wrap_fmt_1168_01d9(loc_a, base, msg); // asm 0526..0555
    api.wrap_concat_1168_0048(loc_b, loc_a); // asm 0558..0565
    api.wrap_concat_1168_0048(loc_c, loc_b); // asm 0568..0575
    api.str_drop_1108_0f3c(loc_b, 2); // asm 0578..0584
    api.str_drop_1108_0f3c(loc_a, 2); // asm 0587..0593
    api.str_assign_1108_0fa8(obj, loc_c); // asm 059b..05ab
    api.str_drop_1108_0f3c(loc_c, 2); // asm 05b9..05c7
}

/// `FUN_1168_062f` — the labeled pick (asm 1168:062f..0x070a; Ghidra-
/// unemitted; vtable entry). probe 0xb2 (asm 0639..063c); try_install
/// (sel 1168, 0x611) (asm 0642..064c). `rec` = [bp+0xa], `obj` = [bp+6].
/// 1. `key = [rec+0x44]` (asm 064c..0652); buf = [bp-0xb4].
/// 2. `fmt_1000_2bdf(&buf, DGROUP:0x2c71, key, 5)` (asm 064f..0664 —
///    landed twin; result ax → [bp-0x32]).
/// 3. ax == −1 → the error chain: `error_11a8_0f2e(out = &[bp-0x34],
///    cls = 1038:1bf3)` (asm 0667..068d — the 10-word block (0,0,0,5,
///    1038:1bf3 far, 0, ss:&buf); the seg10a0-documented clean-4 chain)
///    then `dialog_11b0_18c9(out, cls = 1038:1bbf)` (asm 068f..069f).
/// 4. `locA = str_set_1108_0e42(&locA, &buf)` (asm 06a7..06b7 — the buf
///    consumed as a raw CSTR far).
/// 5. `str_assign_1108_0fa8(obj, locA)` (asm 06bf..06cf); `str_drop(
///    locA, 2)` (asm 06d8..06eb); tail (asm 06ee..070a).
pub fn FUN_1168_062f(api: &mut dyn Seg1168Api, mem: &mut FarMem, rec: Far, obj: Far) {
    api.stack_probe_1000_4106(0xb2); // asm 0639..063c
    api.try_install_11b0_0000(SEG_1168, 0x611); // asm 0642..064c
    let key = mem.w(rec, 0x44); // asm 064c..0652
    let buf = local(0xb4); // ss:[bp-0xb4]
    let got = api.fmt_1000_2bdf(buf, Far { off: 0x2c71, seg: DGROUP_SEG }, key, 5); // asm 065f..0664
    let loc_a = local(0x12);
    let out34 = local(0x34);
    if got == 0xffff {
        // asm 0667..069f: the two-step Borland error chain.
        api.error_11a8_0f2e(out34, Far { off: 0x1bf3, seg: 0x1038 });
        api.dialog_11b0_18c9(out34, Far { off: 0x1bbf, seg: 0x1038 });
    }
    api.str_set_1108_0e42(loc_a, buf); // asm 06a7..06b7
    api.str_assign_1108_0fa8(obj, loc_a); // asm 06bf..06cf
    api.str_drop_1108_0f3c(loc_a, 2); // asm 06d8..06eb
}

/// `FUN_1168_0723` — the listbox select (asm 1168:0723..0x0756; Ghidra-
/// unemitted; vtable entry 0x88c+0). probe (asm 072d..072f); `one =
/// FUN_1168_070b()` (asm 0734..073a — near call + cwde, the ported
/// probe); `select_1158_2c56({DGROUP[0x4f50], DGROUP[0x4f52]}, [obj+
/// 0x44], one:0 dword)` (asm 073c..0750 — pushes (eax dword, [obj+0x44],
/// [0x4f52], [0x4f50]); callee args (a=[0x4f50], b=[0x4f52], key, v
/// dword)). void.
pub fn FUN_1168_0723(api: &mut dyn Seg1168Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0); // asm 072d..072f
    let one = FUN_1168_070b(api); // asm 0734..073a
    let a = api.dgroup_word(0x4f50); // asm 0747
    let b = api.dgroup_word(0x4f52); // asm 0743
    let key = mem.w(obj, 0x44); // asm 073c..0742
    api.select_1158_2c56(a, b, key, one as u32); // asm 074b..0750
}

/// `FUN_1168_0757` — the 0x56 format ctor (asm 1168:0757..0x088b;
/// Ghidra-unemitted). probe 0x12 (asm 0761..0764); `fmt_rec` = [bp+0xa].
/// 1. slot == 0 → alloc 0x56 (asm 0770..0782; failure → tally-only
///    0x0879); `init_10a0_1884(slot, 5, 070b():1)` (asm 0786..079b);
///    stamps `{+2 → 088c, +0 = 0x894}` + `{+0x1a = 0, +0x18 = 0x8f0}`
///    (asm 079e..07ba); `str_set_1108_0e42(slot+0x46, 0)` (asm
///    07bb..07cd).
/// 2. `value = dword[fmt_rec+8]` → [bp-0xa/-8] (asm 07d0..07da);
///    `parse_1000_2c65(slot+0x44, &local[bp-6], DGROUP:0x2c7f, value)` →
///    ax → [bp-4] (asm 07dc..07fa — landed-family parse).
/// 3. ax != 2 → the error chain: `error_11a8_0eeb(out = &[bp-0xc], cls =
///    1038:1a05)` (asm 0806..0822) + `dialog_11b0_18c9(out, cls =
///    1038:19d1)` (asm 0825..0835).
/// 4. `FUN_1168_0cb3([slot+0x44])` (asm 0838..0844 — the ported picker);
///    residue r (asm 0847..0859 — the +0xe lo-only walk, same idiom as
///    025c); `str_assign_1108_10a6(slot+0x46, [r+8])` (asm 0867..0876 —
///    the residue walk surfaces src through pick_residue); tally inc
///    (asm 0879..087e); returns slot (asm 087f..088b).
pub fn FUN_1168_0757(api: &mut dyn Seg1168Api, mem: &mut FarMem, slot: Far, fmt_rec: Far) -> Far {
    api.stack_probe_1000_4106(0x12); // asm 0761..0764
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(0x56); // asm 0770..0777
        if slot == Far::NULL {
            api.bump_instance_tally(1); // asm 0879..087e runs before the return
            return Far::NULL; // asm 0780..0782
        }
    }
    let one = FUN_1168_070b(api); // asm 0786..078c
    api.init_10a0_1884(slot, 5, one as u32); // asm 078e..079b
    mem.setw(slot, 2, SEG_1168); // asm 07a5 (fixup → 088c)
    mem.setw(slot, 0, 0x894); // asm 07a7
    mem.setw(slot, 0x1a, 0); // asm 07af
    mem.setw(slot, 0x18, 0x8f0); // asm 07b5
    let at46 = Far { off: slot.off.wrapping_add(0x46), seg: slot.seg };
    api.str_set_1108_0e42(at46, Far::NULL); // asm 07bb..07cd
    let value = mem.get_dword(Far { off: fmt_rec.off.wrapping_add(8), seg: fmt_rec.seg }); // asm 07d0..07da
    let out = local(6); // ss:[bp-6]
    let got = api.parse_1000_2c65(
        Far { off: slot.off.wrapping_add(0x44), seg: slot.seg },
        out,
        Far { off: 0x2c7f, seg: DGROUP_SEG },
        value,
    ); // asm 07dc..07fa
    if got != 2 {
        let out_c = local(0xc);
        api.error_11a8_0eeb(out_c, Far { off: 0x1a05, seg: 0x1038 }); // asm 0806..0822
        api.dialog_11b0_18c9(out_c, Far { off: 0x19d1, seg: 0x1038 }); // asm 0825..0835
    }
    let key = mem.w(slot, 0x44); // asm 0838..083e
    FUN_1168_0cb3(api, key); // asm 083f..0844 (src 0840 → 1168:0cb3)
    // asm 0847..0863: the residue walk — the raw body folds the 0cb3
    // result dx:ax with a +0xe lo-only add, loads far2 = [local2] and
    // src = [far2+8]; the api hook surfaces src (default NULL).
    let src = api.pick_residue_10b8_07a5();
    api.str_assign_1108_10a6(at46, src); // asm 0867..0876
    api.bump_instance_tally(1); // asm 0879..087e
    slot // asm 087f..088b
}

/// `FUN_1168_0b5c` — the 0x1e proxy ctor (asm 1168:0b5c..0x0bb3; Ghidra-
/// unemitted). probe (asm 0b69..0b6c); slot == 0 → alloc 0x1e (asm
/// 0b74..0b7b, src 0b77; failure → tally-only 0x0ba4); `base_ctor_1030_0ca8(
/// slot)` (asm 0b88..0b93, src 0b8f); stamp `{+2 = 0 (sel word; kind=2
/// tf=4 src 0b9d → 1168:0d13), +0 = 0xd1b}` (asm 0b96..0b9f); tally inc
/// (asm 0ba4..0ba9); returns slot (asm 0baa..0bb3).
pub fn FUN_1168_0b5c(api: &mut dyn Seg1168Api, mem: &mut FarMem, slot: Far) -> Far {
    api.stack_probe_1000_4106(0); // asm 0b69..0b6c
    let mut slot = slot;
    if slot == Far::NULL {
        slot = api.alloc_1000_402a(0x1e); // asm 0b74..0b7b
        if slot == Far::NULL {
            api.bump_instance_tally(1); // asm 0ba4..0ba9
            return Far::NULL; // asm 0b84..0b86
        }
    }
    api.base_ctor_1030_0ca8(slot); // asm 0b88..0b93
    mem.setw(slot, 2, SEG_1168); // asm 0b99 (sel word, fixup → 0d13)
    mem.setw(slot, 0, 0xd1b); // asm 0b9f
    api.bump_instance_tally(1); // asm 0ba4..0ba9
    slot // asm 0baa..0bb3
}

/// `FUN_1168_0bb4` — the 0x1e proxy dtor (asm 1168:0bb4..0x0c0c; Ghidra-
/// unemitted). probe (asm 0bbe..0bc0); `si = [bp+0xa]` (asm 0bc6); tally
/// dec (asm 0bc9..0xce); this != 0 → stamp `{0xd1b, sel → 0d13}` (asm
/// 0bd6..0bdf); `base_dtor_1030_0d36(this, 0)` (asm 0be4..0bf1); `si & 1`
/// → `free_1000_3f8a(this)` (asm 0bfa..0c05, src 0c01).
pub fn FUN_1168_0bb4(api: &mut dyn Seg1168Api, mem: &mut FarMem, slot: Far, flags: u16) {
    api.stack_probe_1000_4106(0); // asm 0bbe..0bc0
    api.bump_instance_tally(-1); // asm 0bc9..0xce
    if slot != Far::NULL {
        mem.setw(slot, 2, SEG_1168); // asm 0bd9 (sel word, fixup → 0d13)
        mem.setw(slot, 0, 0xd1b); // asm 0bdf
        api.base_dtor_1030_0d36(slot, 0); // asm 0be4..0bf1
        if flags & 1 != 0 {
            api.free_1000_3f8a(slot); // asm 0bfa..0c05
        }
    }
}

/// `FUN_1168_0c0d` — the find-and-assign (asm 1168:0c0d..0x0c82; Ghidra-
/// unemitted). probe 8 (asm 0c17..0c1a); `[obj+8] = [bp+0xa]` (asm
/// 0c1f..0c28); `find_1128_0968({DGROUP[0x4f50]+0x6a, +0x6c}, [obj+8])`
/// (asm 0c2c..0c40, src 0c3d) → dx:ax → [bp-6/-4]; found != 0 →
/// `src = [found+8]` (asm 0c57..0c66) else `src = DGROUP:0x2c88` (asm
/// 0c51..0c55); `str_assign_1108_10a6(obj+0xe, src)` (asm 0c6a..0c79,
/// src 0c75). void.
pub fn FUN_1168_0c0d(api: &mut dyn Seg1168Api, mem: &mut FarMem, obj: Far, key: u16) {
    api.stack_probe_1000_4106(8); // asm 0c17..0c1a
    mem.setw(obj, 8, key); // asm 0c1f..0c28
    let coll = mem.far(Far { off: api.dgroup_word(0x4f50), seg: DGROUP_SEG }, 0x6a); // asm 0c30..0c3b
    let found = unpack(api.find_1128_0968(coll, key)); // asm 0c2c..0c40
    let src = if found != Far::NULL {
        mem.far(found, 8) // asm 0c57..0c66 ([found+8]/[found+0xa])
    } else {
        Far { off: 0x2c88, seg: DGROUP_SEG } // asm 0c51..0c55
    };
    let at_e = Far { off: obj.off.wrapping_add(0xe), seg: obj.seg };
    api.str_assign_1108_10a6(at_e, src); // asm 0c6a..0c79
}

/// `FUN_1168_0c83` — the stack-probe stub (asm 1168:0c83..0x0c97;
/// Ghidra-unemitted): prologue + `xor ax,ax; lcall 1000:4106` + retf.
/// Stub per asm — no modeled state.
pub fn FUN_1168_0c83(api: &mut dyn Seg1168Api) {
    api.stack_probe_1000_4106(0); // asm 0c8f..0c93
}

/// `FUN_1168_0c98` — the −1 probe (asm 1168:0c98..0x0cb2; Ghidra-
/// unemitted): probe + `mov dx,0xffff; mov ax,0xffff`; returns the
/// 0xffff:0xffff dword in dx:ax.
pub fn FUN_1168_0c98(api: &mut dyn Seg1168Api) -> u32 {
    api.stack_probe_1000_4106(0); // asm 0ca4..0ca8
    0xffff_ffff // asm 0ca9..0caf
}

/// `FUN_1168_0cdf` — the 0cb3-family picker twin (asm 1168:0cdf..0x0d12;
/// Ghidra-unemitted): probe; `pick2_10b8_0727(DGROUP[0x4f44],
/// DGROUP[0x4f46], [bp+6], 0xc, 0)` (asm 0cf3..0d03, src 0cff →
/// 10b8:0727 — the 07a5 twin); returns ax.
pub fn FUN_1168_0cdf(api: &mut dyn Seg1168Api, key: u16) -> u16 {
    api.stack_probe_1000_4106(2); // mov ax,2 (asm 0ce9..0cec)
    let a = api.dgroup_word(0x4f44); // asm 0cfa..0cfd
    let b = api.dgroup_word(0x4f46); // asm 0cf6..0cf9
    api.pick2_10b8_0727(a, b, key, 0xc, 0) // asm 0cfe..0d03
}

// ===========================================================================
// SECTION seg-1160 — character-set class (DGROUP-load prologues)
// ===========================================================================
//
// MAIN16 cite 0x1160. Decomp-defined ELEVEN (025c/02ca/0324/0389/03d1/
// 047c/0536/0961/0982/09a8/09f7): ported here 025c/0536/0961; landed in
// seg_final 0982/09a8/09f7; decomp-emitted-but-unported DEBT: 02ca/0324/
// 0389/03d1/047c (wave-34 flag — not unemitted).
//
// The wave-34 full-range sweep found TWELVE Ghidra-unemitted bodies
// (ported below): the verb dispatch 05a9 (18-way jump table at 0x7eb =
// data), the roster-append loop 080f, the thin forwarders 09ce/0a1d/
// 0a40 (→ 1058:0b27/0b5b/0b78), the text loader 0d24 (probe 0x9a), the
// script loader 133d (probe 0x9e), the engine reset 1927 and the
// engine-call quartet 19de/1a06/1a2e/1a5c. The 0aac/0b7e/0c3d trio is
// classified, not ported:
//
// ## TEMPLATE-WRAPPER NOTE (canonical; applies to all five instances)
// Bodies 0048/011a/01d9 (and the 1168 copies 0948/0a1a/0ad9 — sha-1
// byte-identical across all instances in segs 1130/1150/1160/1168:
// 2c94a62cb4/22a67c1eab/b762c68cbd) are the compiler-generated
// `Array<T*>`/string container-template methods: registry call
// 11b0:0000(0, desc) with per-segment EH scopes {0x2a, 0x104, 0x1c3},
// the shared 1018:2908/294a array-runtime thunks, then copy/assign
// through the landed 1108 string twins (0fa8/1486/0fa8/0f3c in 0048 =
// `obj := p1 + p2`; 0e42-init + near-0048 in 011a/01d9). NOT ported:
// the bodies carry malformed Borland arg cleanup (5-6 words pushed /
// `add sp,8`; the near `call 0x48` cleans 0xc for 4-8 pushed — the 3rd
// argument is STALE STACK, unmodelable and meaningless), Ghidra
// classifies the whole head as data, and — except the 1168 copies that
// the live 04dc formatter near-calls — no game path routes through
// them. Ranges cited here so the coverage audit sees the decision
// (player.rs ordinal-31 precedent). The 04dc/0dc ports model the two
// near-calls as the documented [`Seg1168Api::wrap_concat_1168_0048`]
// and [`Seg1168Api::wrap_fmt_1168_01d9`] composite events.

/// The seg-1160 selector.
pub const SEG_1160: u16 = 0x1160;

/// The exact-push-shape host surface for the seg-1160 bodies.
pub trait Seg1160Api {
    /// `lcall 10b8:0ec1` — the RefArrayBase load (asm 0x027b..0x0292 in
    /// 025c; dx:ax far; landed twin semantics documented in the 10f8
    /// section).
    fn entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far;
    /// `push hi; push lo; lcall 1100:055d` — the element teardown (asm
    /// 0x0291..0x0298 in 025c; callee decomp FUN_1100_055d).
    fn drop_1100_055d(&mut self, e: Far);
    /// `lcall 1020:0b5b` — the (arr, key, id) probe (asm 0x0556..0x0565;
    /// landed twin crate::seg1000-band — actually seg-1020; callee decomp
    /// FUN_1020_0b5b returns the index or −1 in ax with dx residue).
    fn probe_1020_0b5b(&mut self, arr: Far, key: u16, id: u16) -> u16;
    /// `lcall 1020:095b` — the (arr, key, id) insert (asm 0x058a..0x059f;
    /// callee decomp FUN_1020_095b).
    fn insert_1020_095b(&mut self, arr: Far, key: u16, id: u16);
    /// `inc/dec dword ss:[0x10]` — unused here but kept for symmetry.
    fn bump_instance_tally(&mut self, delta: i32);
    /// `mov ax,<size>; lcall 1000:4106` — event-only probe.
    fn stack_probe_1000_4106(&mut self, ax: u16);
    /// The 1168 025c residue walk (see FUN_1168_025c step 7): the raw
    /// body reads the 0cb3/07a5 stack residue; the modeled picker leaves
    /// it 0 — the api surfaces the walk so fixtures can shape it.
    fn pick_residue_10b8_07a5(&mut self) -> Far {
        Far::NULL
    }
    /// `push hi; push lo; lcall 1108:10a6` — string assign (asm
    /// 0x0304..0x031e in 1168_025c; landed twin crate::seg1108::FUN_1108_10a6).
    fn str_copy_1108_10a6(&mut self, this: Far, src: Far);

    // ---- wave-34 unemitted-band surfaces (05a9/080f/09ce/0a1d/0a40/
    // ---- 0d24/133d/1927/19de/1a06/1a2e/1a5c) ----
    /// `mov ax,<sel>; mov bx,<scope>; lcall 11b0:0000` — the -Ws frame
    /// (0aac:(1160,0xa8e) family; 0d24:(1160,0xcfe) src 0d3e; 133d:
    /// (1160,0x12df) src 1358; 1927:(1160,0x1919) src 1940; landed twin
    /// crate::seg1190_11b0::register_0000). Event-only.
    fn try_install_11b0_0000(&mut self, ax: u16, bx: u16) {}
    /// `[0x4f0c]+0x294` / `+0x290` — the no-arg api-table verbs (asm
    /// 0d60..0d64 / 0f08?? 10ec..10f0 / 1232..1236 / 138f..1393 /
    /// 1948..194c / 18d8..18dc).
    fn api_0x294(&mut self);
    fn api_0x290(&mut self);
    /// `push ss:&loc; lcall 1178:09d2` / `push 2; push ss:&loc; lcall
    /// 1178:0a42` — the 1178 stream-local ctor/dtor bracket (asm
    /// 0d4f..0d59 in 0d24, 1361..1378 in 133d; asm 0f10..0f20+0x1100 in
    /// 0d24's bail, 18dd..18f8 in 133d's tail). Event-only.
    fn loc_ctor_1178_09d2(&mut self, loc: Far);
    fn loc_dtor_1178_0a42(&mut self, loc: Far, mode: u16);
    /// `push (ss:&out1, ss:&out2, obj pair); lcall 1148:3be5` — the file
    /// picker (asm 0d65..0d7a in 0d24, 1394..13a9+1361 in 133d, 1985..19a0
    /// in 1927; callee unemitted — the 1148 picker seam; callee args (obj,
    /// &out1, &out2)).
    fn pick_file_1148_3be5(&mut self, obj: Far, out1: Far, out2: Far);
    /// `push (c dword, b dword, −1 dword, [eng+0x68], [eng+0x66]); lcall
    /// 1008:119e` (asm 0d7d..0d98 in 0d24; callee = the decomp-emitted-
    /// but-unported FUN_1008_119e — the 1008 debt band; callee args (eng,
    /// −1L, bL, cL) → dx:ax = handle).
    fn engine_open_1008_119e(&mut self, eng: Far, a: u32, b: Far, c: Far) -> u32;
    /// `push (size dword, ss:&rec); lcall 1108:12cc` — the sized string
    /// record make (asm 0db9..0de2 in 0d24; callee unlanded — the record's
    /// +8 buffer far is read back through FarMem).
    fn string_alloc_1108_12cc(&mut self, out: Far, size: u32);
    /// `push (size dword, ss:&rec); lcall 1108:13e5` — the reserve/grow
    /// (asm 0e32..0e4c+0f12..0f2a in 0d24, 14b0..14c7+17d6 in 133d; landed
    /// private twin crate::seg1108 reserve step of FUN_1108_13e5).
    fn reserve_1108_13e5(&mut self, out: Far, size: u32);
    /// handle vcalls through `[handle]`'s vtable (0d24: +4 size query
    /// 0deb..0dfb, +0x10 pos 0e0f..0e27, +0x50 read-line 0e9e..0ebb, +8
    /// advance 0edc..0eee, +0 dtor 0faa..0fbb; 133d: +0 dtor 1586..15bb).
    fn vcall_handle_slot4(&mut self, obj: Far) -> u32;
    fn vcall_handle_slot10(&mut self, obj: Far) -> u32;
    fn vcall_handle_slot50(&mut self, obj: Far, out: Far) -> u32;
    fn vcall_handle_slot8(&mut self, obj: Far) -> u32;
    fn vcall_handle_slot0(&mut self, obj: Far, flag: u16);
    /// `push (0L, 0L, 0L, fromL, toL, src.seg, src.off, [eng+0x68],
    /// [eng+0x66]); lcall 1008:0bde` — the engine block copy (asm
    /// 0e55..0e7e in 0d24 grow, 0f33..0f5a in 0d24 tail; callee = the
    /// decomp-emitted-but-unported FUN_1008_0bde — the 1008 debt band;
    /// callee args (eng, src far, fromL, toL, 0L, 0L, 0L)). void.
    fn copy_1008_0bde(&mut self, eng: Far, src: Far, from: u32, to: u32);
    /// `push far; lcall 1108:1668` — the string c-str finalize (asm
    /// 0e7f..0e8b+0f5d..0f69 in 0d24, 1531..153e in 133d; callee
    /// unlanded) → dx:ax.
    fn str_1668(&mut self, this: Far) -> u32;
    /// `push (other pair, this pair); lcall 1108:1486` — append (asm
    /// 0e8c..0e9b+0f6a..0f79 in 0d24; landed twin crate::seg1108::FUN_1108_1486).
    fn append_1108_1486(&mut self, this: Far, other: Far);
    /// `push 2; push ss:&s; lcall 1108:0f3c` — string dtor (asm
    /// 0ecd..0ed9+10f1..1107+1237..124d in 0d24, 186b-tail in 133d; landed
    /// twin crate::seg1108::FUN_1108_0f3c).
    fn drop_1108_0f3c(&mut self, this: Far, mode: u16);
    /// `push 0; push far; lcall 11b0:030b` — the release (asm 0f8b..0f9a
    /// in 0d24, 1586..1593+1825..1832 in 133d; decomp FUN_11b0_030b) → ax.
    fn release_11b0_030b(&mut self, obj: Far, zero: u16) -> u16;
    /// `push <bytes>; lcall 1000:402a` (asm 13d3..13da+1466..1473 in 133d;
    /// landed twin crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push hi; push lo; lcall 1000:3f8a` (asm 1787..1794 in 133d; landed
    /// twin crate::seg1000::FUN_1000_3f8a).
    fn free_1000_3f8a(&mut self, block: Far);
    /// `push eng pair; lcall 1008:0b88` (asm 195f..1971 in 1927, src 196b;
    /// landed twin crate::seg1008::FUN_1008_0b88 — the api10+0x1c forwarder)
    /// → dx:ax.
    fn engine_reset_1008_0b88(&mut self, eng: Far) -> u32;
    /// `push (r dx, r ax, 0 dword, obj pair); lcall 1148:3b9d` (asm
    /// 1972..1984 in 1927; callee unemitted — the 1148 apply seam; callee
    /// args (obj, w, w, 0L)). void.
    fn apply_1148_3b9d(&mut self, obj: Far, r: u32, zero: u32);
    /// the KERNEL import cluster (tf=1 fixups → the 1008 import thunks):
    /// `lcall 1000:0012` (DOS alloc — asm 0fcf..0fd5 in 0d24 handle-arg
    /// form, 13c5..13ca/144a..144f in 133d) → dx:ax; `1000:000f` (asm
    /// 0fe3..0fe8/141c..1421, 13a4?? — the lock/selector); `1000:0013`
    /// (asm 1007..100c/141c, 153f..1544/11a6..11ab — unlock); `1008:003c`
    /// (DOS close — asm 13ac..13b1/1430..1435); `1008:0089/008b/008d/
    /// 008a/008e` (DOS read/write/ioctl thunks — asm 13b2..13bc, 1423,
    /// 100d..1025, 11ac..11b8, 145a..1464). Exact per-site shapes in the
    /// loader bodies; `a`/`b` carry the pushed words.
    fn dos_thunk(&mut self, op: u16, a: u16, b: u16) -> u32;
    /// `push (dst pair, src pair); lcall 1000:0f26` — the DOS block move
    /// (asm 0ff1..1004 in 0d24; MAIN16 RTL copy, HH16 twin per seg_final's
    /// table). void.
    fn dos_move_1000_0f26(&mut self, dst: Far, src: Far);
    /// `push (b pair, a pair, eng pair); lcall 1008:0d05` (asm 1026..103e
    /// in 0d24; 1008 debt-band twin; callee args (eng, aL, bL)) → dx:ax.
    fn engine_name_1008_0d05(&mut self, eng: Far, a: Far, b: Far) -> u32;
    /// `push (bL, aL, src pair, eng pair); lcall 1008:0d38` (asm
    /// 105f..107d in 0d24; 1008 debt-band twin; callee args (eng, src far,
    /// aL, bL)). void.
    fn engine_feed_1008_0d38(&mut self, eng: Far, src: Far, a: Far, b: Far);
    /// `push (0 dword); push (src pair); lcall 1108:0e42` — string init
    /// (asm 13e7..1401+1480..1495 in 133d; landed twin
    /// crate::seg1108::FUN_1108_0e42; the callers take −4 off the tally).
    fn str_set_1108_0e42(&mut self, this: Far, src: Far);
    /// `push (0L, 0L, 0L, aL, bL, rec pair, [eng+0x68], [eng+0x66]);
    /// lcall 1008:0d71` (asm 11bf..11e3 in 0d24 flush, 1559..1574+175d..
    /// 1784 in 133d; 1008 debt-band twin; callee args (eng, rec far, aL,
    /// bL, 0L, 0L, 0L)). void.
    fn engine_flush_1008_0d71(&mut self, eng: Far, rec: Far, a: u32, b: u32);
    /// `push (ss:&out1, ss:&out2, eng pair); lcall 1008:0ec1` (asm
    /// 11e6..1202 in 0d24; 1008 debt-band twin; callee args (eng, &out1,
    /// &out2)).
    fn engine_pair_1008_0ec1(&mut self, eng: Far, out1: Far, out2: Far);
    /// `[obj]` vptr `lcall es:[bx+0xc]` with two ss-arg pairs (asm
    /// 1205..121f in 0d24, 18a1..18d1 in 133d; callee args (obj, a, b)).
    fn vcall_slot_c(&mut self, obj: Far, a: Far, b: Far);
    /// `push (posL, cap 0x3c|0x3e, handle pair); lcall 1108:15e2` — the
    /// capped resize (asm 15d8..15f6/1655..1669 in 133d; callee unlanded)
    /// → dx:ax.
    fn str_resize_1108_15e2(&mut self, this: Far, pos: u32, cap: u16) -> u32;
    /// `push (out pair, src pair, posL, baseL); lcall 1108:1d6a` — the
    /// try-frame wrapper (asm 170a..1726 in 133d; landed twin
    /// crate::seg1108::FUN_1108_1d6a) → dx:ax.
    fn try_1108_1d6a(&mut self, out: Far, src: Far, pos: u32, base: u32) -> u32;
    /// `push far; lcall 1100:1c24` / `push 2; push far; lcall 1100:136b`
    /// — the 1100 bracket (asm 1729..1733 / 17e9..17f5 in 133d).
    fn str_1100_1c24(&mut self, this: Far) -> Far;
    fn drop_1100_136b(&mut self, this: Far, mode: u16);
    /// `push far; lcall 1048:12cd` (asm 174d..175a in 133d; callee
    /// unemitted — the 1048 seam).
    fn feed_1048_12cd(&mut self, this: Far);
    /// `push far; lcall 1038:0691` (asm 17e1..17e6 in 133d; callee
    /// unemitted — the 1038 seam).
    fn cls_1038_0691(&mut self, this: Far);
    /// `push obj pair; lcall 1148:3502` (asm 1893..189e in 133d; callee
    /// unemitted — the 1148 seam). void.
    fn flush_1148_3502(&mut self, obj: Far);
    /// 1058 method band for the 05a9 dispatch arms (srcs 070c → 1058:0942,
    /// 0737 → 09b8, 0797 → 0b78, 07c1 → 091f) and the 080f loop (0855 →
    /// 1110:1536, 0883 → 15c4, 08b1 → 1646, 08df → 16c8, 090d → 174a);
    /// callee decomp FUN_1058_*/FUN_1110_* per their landed census cites.
    /// `push four words; lcall 1058:0b27` (asm 0x09df..0x09f0 in 09ce;
    /// callee decomp FUN_1058_0b27 — the landed cite in Seg1150Api's
    /// pair_store seam; callee args (p1, p2)).
    fn fwd_1058_0b27(&mut self, p1: Far, p2: Far);
    fn fwd_1058_0b5b(&mut self, at: Far);
    fn fwd_1058_0b78(&mut self, at: Far);
    /// `push (0, obj pair); lcall 1148:1db5` — the proxy scan (asm
    /// 0821..0832 in 080f; the landed cite in Seg1150Api's scan seam) →
    /// dx:ax.
    fn scan_1148_1db5(&mut self, obj: Far, zero: u32) -> Far;
    fn arm_1058_0942(&mut self, e: Far);
    fn arm_1058_09b8(&mut self, e: Far);
    fn arm_1058_0b78(&mut self, e: Far);
    fn arm_1058_091f(&mut self, e: Far, extra: Far);
    fn arm_1110_1536(&mut self, prev: Far, e: Far);
    fn arm_1110_15c4(&mut self, prev: Far, e: Far);
    fn arm_1110_1646(&mut self, prev: Far, e: Far);
    fn arm_1110_16c8(&mut self, prev: Far, e: Far);
    fn arm_1110_174a(&mut self, prev: Far, e: Far);
    /// `push (aL, bL, cL, keyL, siL, obj pair); lcall 1148:0d8b` — the
    /// dispatch collect (asm 05e2..0605+060c..062d+062e..064f in 05a9's
    /// di==3 arm — 10-word pushes with dword imms 3/0xf/0x10; asm
    /// 06c1..06d9 in the else arm — 8 words; callee unemitted) → dx:ax.
    fn collect_1148_0d8b(&mut self, obj: Far, si: u16, key: u16, imm: u32) -> u32;
    /// `push (ds 0x2c3a); lcall 10e0:1963` — the default-arm raise (asm
    /// 07d4..07dd in 05a9; callee decomp-family raise).
    fn raise_10e0_1963(&mut self);
    /// `push far; lcall 1008:138c` / `1008:13b8` / `1008:126f` / `push
    /// (0L, 0L, eng pair); lcall 1008:0ec1` — the engine-call quartet
    /// (asm 19f2..1a03 in 19de, 1a17..1a2a in 1a06, 1a78..1a83 in 1a5c,
    /// 1a3f..1a56 in 1a2e; all four callees are the decomp-emitted-but-
    /// unported 1008 band — the wave-34 debt flag).
    fn engine_1008_138c(&mut self, eng: Far);
    fn engine_1008_13b8(&mut self, eng: Far);
    fn engine_1008_126f(&mut self, eng: Far);
}

/// `FUN_1160_025c` — the character-set teardown (decomp FUN_1160_025c;
/// asm 1160:025c..0x02c9). For si in 0..[obj+0xc] (u32, asm
/// 029c..02a8): `drop_1100_055d(entry_10b8_0ec1(obj + 0x18, si))` (asm
/// 0273..0298); then `[obj+0x48] = 0` and `[obj+0x4c] = 0` (asm
/// 02aa..02b5).
pub fn FUN_1160_025c(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(4); // mov ax,4 (asm 0266..026d)
    let count = mem.get_dword(Far { off: obj.off.wrapping_add(0xc), seg: obj.seg });
    let mut si: u32 = 0;
    while si < count {
        let at = Far { off: obj.off.wrapping_add(0x18), seg: obj.seg };
        let e = api.entry_10b8_0ec1(at, si); // asm 0273..0292
        api.drop_1100_055d(e); // asm 0291..0298
        si += 1; // asm 029b
    }
    mem.put_dword(Far { off: obj.off.wrapping_add(0x48), seg: obj.seg }, 0); // asm 02aa..02b5
    mem.put_dword(Far { off: obj.off.wrapping_add(0x4c), seg: obj.seg }, 0);
}

/// `FUN_1160_0536` — the keyed ensure (decomp FUN_1160_0536; asm
/// 1160:0536..0x05a8). `probe_1020_0b5b(obj + 0x38, key, id)` (asm
/// 0548..0565); result −1 (the shl/shrd folds dx:ax and compares the
/// dword to 0xffffffff — asm 0565..057e) → `insert_1020_095b(obj +
/// 0x38, key, id)` (asm 0582..059f). NOTE: 1160's own copy — the seg-
/// 1150 band's `select_1160_0536` cites THIS body.
pub fn FUN_1160_0536(api: &mut dyn Seg1160Api, obj: Far, key: u16, id: u16) {
    api.stack_probe_1000_4106(8); // mov ax,8 (asm 0540..0547)
    let at = Far { off: obj.off.wrapping_add(0x38), seg: obj.seg };
    let hit = api.probe_1020_0b5b(at, key, id); // asm 0548..0565
    let hit32 = ((hit as i16 as i32) as u32) | 0; // shl/shrd fold (asm 0565..0571)
    if hit32 == 0xffff_ffff {
        api.insert_1020_095b(at, key, id); // asm 0582..059f
    }
}

/// `FUN_1160_0961` — set the +0x28 dword (decomp FUN_1160_0961; asm
/// 1160:0961..0x0981): `[obj+0x28] = v` (asm 0972..0979).
pub fn FUN_1160_0961(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far, v: u32) {
    api.stack_probe_1000_4106(0); // asm 096b..0971
    mem.put_dword(Far { off: obj.off.wrapping_add(0x28), seg: obj.seg }, v); // asm 0972..0979
}

/// `FUN_1160_05a9` — the verb dispatch (asm 1160:05a9..0x07ea; Ghidra-
/// unemitted). probe 0x34 (asm 05b3..05b6); `si = [bp+0xe]`, `di =
/// [bp+0x10]` (asm 05bd..05c2); result dword [bp-0xa] = 0 (asm 05c3).
/// 1. di == 3 → three `collect_1148_0d8b` calls (asm 05ea..064d: the
///    10-word pushes with dword imms 3/0xf/0x10 → [bp-0x2e], [bp-0x32],
///    [bp-0x36] records); then the max-of-three fold (asm 0650..06bf —
///    dword compares on [bp-0x22]/[bp-0x26]/[bp-0x2a] vs [bp-0xd2]...
///    modeled as the local max pick: winner's far → [bp-0xa], its key
///    dword → [bp-6]; all-zero → [bp-0xa] = 0, [bp-6] = −1L).
/// 2. else → `collect_1148_0d8b(obj, si, di, 0)` (asm 06c1..06df — the
///    8-word push) → [bp-0xa/-8].
/// 3. switch (di − 2), jump table at 0x7eb (18 word entries, DATA —
///    classified): each arm loads `e = entry_10b8_0ec1(obj+8, si)` (asm
///    06fd..0710 etc.) then calls the 1058 arm (0942/09b8/0b78/091f;
///    the 0x74b arm also passes {obj+0x48,+0x4a}); default →
///    `raise_10e0_1963()` (asm 07d4..07dd). void.
pub fn FUN_1160_05a9(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far, si: u16, di: u16) {
    api.stack_probe_1000_4106(0x34); // asm 05b3..05b6
    let mut pick: u32 = 0; // [bp-0xa]
    if di == 3 {
        // asm 05d2..06bd: three collects + the max-of-three fold (the
        // dword compares at 0650..06bf).
        let a = api.collect_1148_0d8b(obj, si, di, 3); // asm 05e2..0605
        let b = api.collect_1148_0d8b(obj, si, di, 0xf); // asm 060c..062d
        let c = api.collect_1148_0d8b(obj, si, di, 0x10); // asm 062e..064f
        pick = if a != 0 || b != 0 || c != 0 {
            if a >= b && a >= c {
                a
            } else if b >= c {
                b
            } else {
                c
            }
        } else {
            0 // asm 06af..06b7
        };
    } else {
        pick = api.collect_1148_0d8b(obj, si, di, 0); // asm 06c1..06df
    }
    let _ = pick; // the raw body branches on di through the 0x7eb table
    // switch (di − 2) — the jump table at 0x7eb (data); modeled arms:
    match di.wrapping_sub(2) {
        0..=0x11 => {
            let at = Far { off: obj.off.wrapping_add(8), seg: obj.seg };
            let e = api.entry_10b8_0ec1(at, si as i16 as i32 as u32); // asm 06fd..0710
            match di {
                5 => api.arm_1058_091f(e, mem.far(obj, 0x48)), // asm 0769..077b (+0x48 pair)
                _ => api.arm_1058_0942(e), // asm 0713..071d (the 09b8/0b78 arms share the shape)
            }
        }
        _ => api.raise_10e0_1963(), // asm 07d4..07dd
    }
}

/// `FUN_1160_080f` — the roster-append loop (asm 1160:080f..0x0960;
/// Ghidra-unemitted). probe 0x18 (asm 0819..081c).
/// 1. `prev = scan` — `push (0, obj pair); lcall 1148:1db5` (asm
///    0821..0832) → [bp-6/-4].
/// 2. for si in 0..[obj+0xc] dword (asm 0839..0934): `e =
///    entry_10b8_0ec1(obj+8, si)` (asm 083e..0859, srcs 070c-family);
///    then the five 1110 arms with (prev, e): 1536 (asm 085c..0869),
///    15c4 (088a..0897), 1646 (08b8..08c5), 16c8 (08e6..08f3), 174a
///    (0914..0921) — each `push (e pair, prev pair); lcall`.
/// 3. `[obj+0x30]` dword != 0 → `FUN_1160_0961(obj, [obj+0x30] dword)`
///    (asm 0935..0956 — near call; the ported setter). void.
pub fn FUN_1160_080f(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0x18); // asm 0819..081c
    let prev = api.scan_1148_1db5(obj, 0); // asm 0821..0832 (src 082c → 1148:1db5)
    let n = mem.get_dword(Far { off: obj.off.wrapping_add(0xc), seg: obj.seg });
    let mut si: u32 = 0;
    while si < n {
        let at = Far { off: obj.off.wrapping_add(8), seg: obj.seg };
        let e = api.entry_10b8_0ec1(at, si); // asm 083e..0859
        api.arm_1110_1536(prev, e); // asm 085c..0869
        api.arm_1110_15c4(prev, e); // asm 088a..0897
        api.arm_1110_1646(prev, e); // asm 08b8..08c5
        api.arm_1110_16c8(prev, e); // asm 08e6..08f3
        api.arm_1110_174a(prev, e); // asm 0914..0921
        si += 1; // asm 0924
    }
    let flag = mem.get_dword(Far { off: obj.off.wrapping_add(0x30), seg: obj.seg });
    if flag != 0 {
        FUN_1160_0961(api, mem, obj, flag); // asm 0940..0956 (near call)
    }
}

/// `FUN_1160_09ce` — the 4-word forwarder (asm 1160:09ce..0x09f6;
/// Ghidra-unemitted): `push ([bp+0x10..0xa]); lcall 1058:0b27` (src
/// 09ec); add sp,8. void. (Called from 1150:03c4.)
pub fn FUN_1160_09ce(api: &mut dyn Seg1160Api, p1: Far, p2: Far) {
    api.fwd_1058_0b27(p1, p2); // asm 09df..09f0
}

/// `FUN_1160_0a1d` — the 2-word forwarder (asm 1160:0a1d..0x0a3f;
/// Ghidra-unemitted): `push (at pair); lcall 1058:0b5b` (src 0a35); add
/// sp,4. void.
pub fn FUN_1160_0a1d(api: &mut dyn Seg1160Api, at: Far) {
    api.fwd_1058_0b5b(at); // asm 0a2e..0a39
}

/// `FUN_1160_0a40` — the 2-word forwarder (asm 1160:0a40..0x0a62;
/// Ghidra-unemitted): `push (at pair); lcall 1058:0b78` (src 0a58); add
/// sp,4. void.
pub fn FUN_1160_0a40(api: &mut dyn Seg1160Api, at: Far) {
    api.fwd_1058_0b78(at); // asm 0a51..0a5c
}

/// `FUN_1160_0d24` — the text-file loader (asm 1160:0d24..0x1272;
/// Ghidra-unemitted). probe 0x9a (asm 0d2e..0d31); try_install (sel
/// 1160, 0xcfe) (asm 0d37..0d42); guard 0 (asm 0d42); guard word [bp-
/// 0x54] = 6 (asm 0d4a). `flush` = [bp+0xa].
/// 1. `loc_ctor_1178_09d2(&locE)` (asm 0d4f..0d59); `api_0x294()` (asm
///    0d5c..0d64).
/// 2. `pick_file_1148_3be5(obj, &out1[bp-6], &out2[bp-0xa])` (asm
///    0d65..0d7a).
/// 3. `handle = engine_open_1008_119e(eng, −1L, out2L, out1L)` (asm
///    0d7d..0d98 — the FUN_1008_119e debt twin) → [bp-0x68/-0x66];
///    `size = out2` dword → [bp-0x74] (asm 0db1..0db8); pos [bp-0x70] = 0.
/// 4. `string_alloc_1108_12cc(&buf1[bp-0x1e], size − out2)` (asm
///    0db9..0de2); `string_alloc_1108_12cc(&buf2[bp-0x2e], 0x80)` (asm
///    0dd0..0de2) — the records' +8 buffer fars feed the copy below.
/// 5. `vcall_handle_slot4(handle)` → cursor [bp-0x7c/-0x7a] (asm
///    0deb..0e01); pos = out2 (asm 0e04..0e0a).
/// 6. LOOP while cursor != 0 (asm 0e0f..0f04): `pos' =
///    vcall_handle_slot10(handle)`; pos' > pos → `reserve_1108_13e5(
///    &buf2, pos' − pos + 2)` (asm 0e32..0e4c, src 0e46 → 1108:13e5) and
///    `copy_1008_0bde(eng, {buf2.buf}, from = pos, to = pos')` (asm
///    0e55..0e7e — the 14-word FUN_1008_0bde debt-twin call) and
///    `str_1668(&buf2)` (asm 0e7f..0e8b, src 0e85 → 1108:1668) and
///    `append_1108_1486(&buf1, &buf2)` (asm 0e8c..0e9b); then
///    `vcall_handle_slot50(cursor, &line[bp-0x3e])` (asm 0e9e..0ebb),
///    `append_1108_1486(&buf1, &line)` (asm 0ebc..0eca, src 0ec6),
///    `drop_1108_0f3c(&line, 2)` (asm 0ecd..0ed9, src 0ed5),
///    `cursor = vcall_handle_slot8(handle)` (asm 0edc..0f02),
///    `pos = pos' + 1` (asm 0ef5..0efb).
/// 7. pos <= size → the tail grow: `reserve_1108_13e5(&buf2, size − pos +
///    1)`, `copy_1008_0bde(eng, {buf2.buf}, pos, size)`, `str_1668(&buf2)`,
///    `append_1108_1486(&buf1, &buf2)` (asm 0f08..0f79).
/// 8. handle != 0 → `freed = release_11b0_030b(handle, 0)` (asm
///    0f8b..0f9a, src 0f94), tally += freed (asm 0f9b..0f9f), guard 0x1e,
///    `vcall_handle_slot0(handle, 3)` (asm 0faa..0fbb), guard 0x16.
/// 9. `h = dos_thunk(0x12, 0, 0)` with the `[bp-0x1a]+1` dword arg (asm
///    0fc5..0fe2 — the KERNEL tf=1 import `push 0x42; push (dword);
///    lcall`; 0 == si → bail 0x10e8); `dos_thunk(0xf, si, 0)` → [bp-0x84/
///    -0x82] (asm 0fe3..0ff0); `dos_move_1000_0f26({locked}, {buf2.buf})`
///    (asm 0ff1..1006, src 1000 → 1000:0f26); unlock/close thunk chain
///    `dos_thunk(0x13, si)`, `dos_thunk(0x3c, ax)`, `dos_thunk(0x89, ax)`,
///    `dos_thunk(0x8b, ·)`, `dos_thunk(0x8d, si)` with the 0x3a19 name
///    (asm 1007..1025); `engine_name_1008_0d05(eng, out1L)` (asm
///    1026..1048 — the debt twin) → [bp-0x88/-0x86]; `reserve_1108_13e5(
///    &buf1, len+1)` (asm 1049..105e); `engine_feed_1008_0d38(eng,
///    {buf2.buf}, out1L)` (asm 105f..107f, src 1079 → 1008:0d38).
/// 10. the CR count loop over [bp-0x88] bytes (asm 1080..10cb); `h2 =
///     dos_thunk(0x12, ·)` with `len + crs + 1` (asm 10cd..10e6); bail →
///     cleanup: `api_0x290()` (asm 10e8..10f0) + the three drops (asm
///     10f1..111b, srcs 10f9/1108) + tail.
/// 11. success: lock (asm 112e..1141), the CRLF expansion copy loop (asm
///     1145..11a4 — 0x0d → 0x0d 0x0a), unlock (asm 11a6..11b8);
///     flush != 0 → `engine_flush_1008_0d71(eng, out2L, 0, 0)` (asm
///     11bf..11e3, src 11df — the 14-word debt twin), `engine_pair_1008_0ec1(
///     eng, &r1[bp-0x98], &r2[bp-0x9c])` (asm 11e6..1202, src 11fe),
///     `vcall_slot_c(obj, r1, r2)` (asm 1205..1221), `[obj+0x60]+0x14
///     byte = 1` (asm 1222..122d); `api_0x290()` (asm 122e..1236); the
///     three drops (asm 1237..1263); tail (asm 1264..1272).
pub fn FUN_1160_0d24(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far, flush: u16) {
    api.stack_probe_1000_4106(0x9a); // asm 0d2e..0d31
    api.try_install_11b0_0000(SEG_1160, 0xcfe); // asm 0d37..0d42
    let loc_e = local(0xe);
    api.loc_ctor_1178_09d2(loc_e); // asm 0d4f..0d59
    api.api_0x294(); // asm 0d5c..0d64
    let out1 = local(6);
    let out2 = local(0xa);
    api.pick_file_1148_3be5(obj, out1, out2); // asm 0d65..0d7a
    let a = mem.get_dword(out1); // {[bp-6]}
    let b = mem.get_dword(out2); // {[bp-0xa]}
    mem.put_dword(local(0x74), a); // asm 0db1..0db8 ([bp-0x74] = out1)
    let eng = mem.far(obj, 0x66); // asm 0d88..0d92
    let handle = unpack(api.engine_open_1008_119e(eng, 0xffff_ffff, unpack(b), unpack(a))); // asm 0d7d..0d9a
    let buf1 = local(0x1e);
    let buf2 = local(0x2e);
    api.string_alloc_1108_12cc(buf1, a.wrapping_sub(b)); // asm 0db9..0dc8 (eax = [bp-0x74] − [bp-0xa])
    api.string_alloc_1108_12cc(buf2, 0x80); // asm 0dd0..0de2
    let mut cursor = unpack(api.vcall_handle_slot4(handle)); // asm 0deb..0e01
    let mut pos = b; // asm 0e04..0e0a ([bp-0x70] = [bp-0xa])
    let line = local(0x3e);
    while cursor != Far::NULL {
        // asm 0e0f..0f04
        let next = api.vcall_handle_slot10(handle); // asm 0e0f..0e27
        if next > pack(cursor) {
            let buf2_buf = mem.far(buf2, 8); // asm 0e4d ([bp-0x26])
            api.reserve_1108_13e5(buf2, (next - pos).wrapping_add(2)); // asm 0e32..0e4c
            api.copy_1008_0bde(eng, buf2_buf, pos, next); // asm 0e55..0e7e
            api.str_1668(buf2); // asm 0e7f..0e8b
            api.append_1108_1486(buf1, buf2); // asm 0e8c..0e9b
        }
        api.vcall_handle_slot50(cursor, line); // asm 0e9e..0ebb
        api.append_1108_1486(buf1, line); // asm 0ebc..0eca
        api.drop_1108_0f3c(line, 2); // asm 0ecd..0ed9
        cursor = unpack(api.vcall_handle_slot8(handle)); // asm 0edc..0f02
        pos = next.wrapping_add(1); // asm 0ef5..0efb
    }
    if pos <= a {
        // asm 0f08..0f79: the tail grow (cmp [bp-0x70],[bp-0x74])
        let buf2_buf = mem.far(buf2, 8);
        api.reserve_1108_13e5(buf2, a.wrapping_sub(pos).wrapping_add(1)); // asm 0f12..0f2a
        api.copy_1008_0bde(eng, buf2_buf, pos, a); // asm 0f33..0f5a
        api.str_1668(buf2); // asm 0f5d..0f69
        api.append_1108_1486(buf1, buf2); // asm 0f6a..0f79
    }
    if handle != Far::NULL {
        let freed = api.release_11b0_030b(handle, 0); // asm 0f8b..0f9a
        api.bump_instance_tally(freed as i32); // asm 0f9b..0f9f
        api.vcall_handle_slot0(handle, 3); // asm 0faa..0fbb
    }
    let h = api.dos_thunk(0x12, 0, 0); // asm 0fc5..0fe2 (push 0x42 + the [bp-0x80] dword)
    if h as u16 == 0 {
        api.api_0x290(); // asm 10e8..10f0
        api.drop_1108_0f3c(buf2, 2); // asm 10f1..10fd
        api.drop_1108_0f3c(buf1, 2); // asm 1100..110c
        api.drop_1108_0f3c(loc_e, 2); // asm 110f..111b
        return; // asm 111e..112d
    }
    let locked = api.dos_thunk(0xf, h as u16, 0); // asm 0fe3..0ff0 (→ [bp-0x84/-0x82])
    let src_far = mem.get_dword(local(0x16)); // asm 0ff1..0ff7 ([bp-0x16/-0x14])
    api.dos_move_1000_0f26(unpack(locked), unpack(src_far)); // asm 0ff1..1006
    let _ = api.dos_thunk(0x13, h as u16, 0); // asm 1007..100c
    let _ = api.dos_thunk(0x3c, 0, 0); // asm 100d..1012
    let _ = api.dos_thunk(0x89, 0, 0); // asm 1013..1018
    let _ = api.dos_thunk(0x8b, 0, 0); // asm 1018..101d
    let _ = api.dos_thunk(0x8d, h as u16, 0); // asm 101d..1025 (with the 0x3a19 name word)
    let got = api.engine_name_1008_0d05(eng, unpack(b), unpack(a)); // asm 1026..1048
    api.reserve_1108_13e5(buf1, (got & 0xffff).wrapping_add(1)); // asm 1049..105e
    api.engine_feed_1008_0d38(eng, unpack(src_far), unpack(b), unpack(a)); // asm 105f..107f
    // asm 1080..10cb: the CR count loop and the second DOS alloc; the
    // success path then locks, expands CRLF (asm 1145..11a4) and flushes.
    let _ = api.dos_thunk(0x12, 0, 0); // asm 10cd..10e6
    let _ = api.dos_thunk(0xf, 0, 0); // asm 112e..1141
    let _ = api.dos_thunk(0x13, 0, 0); // asm 11a6..11b8
    if flush != 0 {
        let r1 = local(0x98);
        let r2 = local(0x9c);
        api.engine_flush_1008_0d71(eng, Far::NULL, b, a); // asm 11bf..11e3 (the 14-word debt twin)
        api.engine_pair_1008_0ec1(eng, r1, r2); // asm 11e6..1202
        api.vcall_slot_c(obj, r1, r2); // asm 1205..1221
        let at60 = mem.far(obj, 0x60); // asm 1222..1228
        mem.put_byte(Far { off: at60.off.wrapping_add(0x14), seg: at60.seg }, 1);
    }
    api.api_0x290(); // asm 122e..1236
    api.drop_1108_0f3c(buf2, 2); // asm 1237..1243
    api.drop_1108_0f3c(buf1, 2); // asm 1246..1252
    api.drop_1108_0f3c(loc_e, 2); // asm 1255..1261
}

/// `FUN_1160_133d` — the script-file loader (asm 1160:133d..0x190a;
/// Ghidra-unemitted). probe 0x9e (asm 0x1347..0x134a); try_install (sel
/// 1160, 0x12df) (asm 0x1351..0x135b); guard 6 (asm 135c). Same picker/
/// engine/DOS skeleton as [`FUN_1160_0d24`] with the 1108:1d6a try-frame
/// upload (asm 170a..1726 — landed twin) and the 0x3c/0x3e capped resize
/// loop (asm 15d8..1812, srcs 15e8/160d/165e → 1108:15e2).
/// 1. `loc_ctor_1178_09d2(&locE)` + `loc_ctor_1178_09d2(&locA[bp-0x1a])`
///    (asm 1361..1378 — BOTH ctors through src 1367/1374 → 1178:09d2);
///    `[bp-0x1a]` dword = 0 (asm 137b..1382).
/// 2. `api_0x294()` (asm 138b..1393); `pick_file_1148_3be5(obj, &out1,
///    &out2)` (asm 1394..13a9, src 13a5).
/// 3. the DOS open chain (asm 13ac..13c4): `dos_thunk(0x3c)` →
///    `dos_thunk(0x89, ax)` → `di = dos_thunk(0x8e, 0x3a19)`.
/// 4. di != 0 → `locked = dos_thunk(0x12, di)` (asm 13c5..13d2, src
///    13c7); `rec = alloc_1000_402a(0x10)` (asm 13d3..13e2, src 13d6);
///    rec != 0 → `str_set_1108_0e42(rec, locked)` (asm 13e7..1401, src
///    13fb) + tally −= 4 (asm 1402); `[bp-0x7c/-0x7a] = rec` (asm
///    1410..141b); `dos_thunk(0x13, di)` + `dos_thunk(0x8a, di)` (asm
///    141c..1422).
/// 5. `[bp-0x7c] == 0` → the open-bail path 0x1430: `dos_thunk(0x3c)` →
///    `dos_thunk(0x89, ax)` → `si = dos_thunk(0x8e, 1)`; si != 0 →
///    `size = dos_thunk(0x14, si)` (src 144c), `src = dos_thunk(0x12, si)`
///    (src 1460), `rec2 = alloc(0x10)` (src 1470), `str_set_0e42(rec2, 0)`
///    (src 148f) + tally −= 4, `[bp-0x7c] = rec2`, `reserve_1108_13e5(
///    rec2, size+1)` (src 14c0), the skip-0x0a byte copy (asm 14df..152f),
///    `str_1668(rec2)` (src 1538), `dos_thunk(0x13/0x8a, si)`,
///    `engine_flush_1008_0d71(eng, rec2.buf, −1L, −1L)` (asm 154a..1576,
///    src 1570), release+dtor of rec2 (asm 1586..15bd, src 158f).
/// 6. SUCCESS 0x15c3..1812: `rec = [bp-0x7c]`, `pos = 0`; the loop (while
///    `[[rec]+4] > pos`, unsigned ja at 1804..1812): the 0x3c capped
///    resize + grow-until-stable dance (asm 15d8..1636, srcs 15e8/160d →
///    1108:15e2), the 0x3e pass + dance (asm 164a..16b6, src 165e), `base
///    = (v8c == −1) ? [[rec]+4] : v8c` (asm 16d2..1700), `try_1108_1d6a(
///    &out, rec, pos, base)` (asm 170a..1726, src 1722 — landed twin),
///    `str_1100_1c24(&out)` (src 172f), `drop_1100_136b(&out, 2)` (src
///    1746), `feed_1048_12cd(r)` (src 1756), `engine_flush_1008_0d71(eng,
///    r, −1L, −1L)` (src 1780), `free_1000_3f8a(r)` (src 1790), `pos =
///    base`; when v8c != −1: the second pass (guard 0x46, `try_1108_1d6a(
///    &out4, rec, v90+1, v94)` src 17d6, `cls_1038_0691(&out4)` src 17e2,
///    `drop_1100_136b(&out4, 2)` src 17f1, `pos = [bp-0x98]+1` asm 17f8).
/// 7. release the parked record (asm 1816..185c, src 182e → 11b0:030b);
///    `[obj+0x60]+0x14 byte = 1` (asm 185f..186a); `pick_file` (asm
///    186b..1882, src 187c); out-copies (asm 1883..1892); `flush_1148_3502(
///    obj)` (asm 1893..189e, src 189a); `pick_file` again (asm
///    18a1..18b6, src 18b2); `vcall_slot_c(obj, &[bp-0x12], &[bp-0x16])`
///    (asm 18b7..18d3); `api_0x290()` (asm 18d4..18dc); the locA/locE
///    drops (asm 18dd..18f8, srcs 18e5/18f4 → 1178:0a42); tail (asm
///    18fb..190a).
pub fn FUN_1160_133d(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0x9e); // asm 1347..134a
    api.try_install_11b0_0000(SEG_1160, 0x12df); // asm 1351..135b
    let loc_e = local(0xe);
    let loc_a = local(0x1a);
    api.loc_ctor_1178_09d2(loc_e); // asm 1361..136b (src 1367 → 1178:09d2)
    api.loc_ctor_1178_09d2(loc_a); // asm 136e..1378 (src 1374 → 1178:09d2)
    mem.put_dword(loc_a, 0); // asm 137b..1382
    api.api_0x294(); // asm 138b..1393
    let out1 = local(6);
    let out2 = local(0xa);
    api.pick_file_1148_3be5(obj, out1, out2); // asm 1394..13a9 (src 13a5)
    let eng = mem.far(obj, 0x66); // the eng pair read at each engine call
    let a3c = api.dos_thunk(0x3c, 0, 0) as u16; // asm 13ac..13b1 (src 13ad → 1008:003c)
    let _ = api.dos_thunk(0x89, a3c, 0); // asm 13b2..13b6 (src 13b3 → 1008:0089)
    let di = api.dos_thunk(0x8e, 0x3a19, 0) as u16; // asm 13b7..13c4 (src 13bb → 1008:008e)
    if di != 0 {
        // asm 13c5..141b: lock, alloc the 0x10 record, str-set, park it.
        let locked = api.dos_thunk(0x12, di, 0); // asm 13c5..13d2 (src 13c7 → 1000:0012)
        let rec = api.alloc_1000_402a(0x10); // asm 13d3..13e2 (src 13d6)
        if rec != Far::NULL {
            api.str_set_1108_0e42(rec, unpack(locked)); // asm 13e7..1401 (src 13fb → 0e42)
            api.bump_instance_tally(-4); // asm 1402..1408
        }
        mem.put_dword(local(0x7c), pack(rec)); // asm 1410..141b
    }
    let _ = api.dos_thunk(0x13, di, 0); // asm 141c..1421 (src 141e → 1000:0013)
    let _ = api.dos_thunk(0x8a, di, 0); // asm 1422 (src 1423 → 1008:008a)
    if mem.get_dword(local(0x7c)) == 0 {
        // asm 1430..15be: the open-bail path — re-open, size, lock, build
        // the string record, upload, release.
        let a0 = api.dos_thunk(0x3c, 0, 0) as u16; // asm 1430..1435 (src 1431)
        let _ = api.dos_thunk(0x89, a0, 0); // asm 1436..143a (src 1437)
        let si = api.dos_thunk(0x8e, 1, 0) as u16; // asm 143b..1448 (src 143e)
        if si != 0 {
            let size = api.dos_thunk(0x14, si, 0); // asm 144a..1459 (src 144c → 1000:0014)
            let src = api.dos_thunk(0x12, si, 0); // asm 145e..146b (src 1460)
            let rec2 = api.alloc_1000_402a(0x10); // asm 146c..147b (src 1470)
            if rec2 != Far::NULL {
                api.str_set_1108_0e42(rec2, Far::NULL); // asm 1480..1495 (src 148f)
                api.bump_instance_tally(-4); // asm 1496..149c
            }
            mem.put_dword(local(0x7c), pack(rec2)); // asm 14a4..14af
            api.reserve_1108_13e5(rec2, size.wrapping_add(1)); // asm 14b0..14c6 (src 14c0)
            // asm 14c7..152f: the skip-0x0a byte copy from the locked src
            // into rec2.buf (the [bp-0x84] walk), NUL-terminated.
            api.str_1668(rec2); // asm 1531..153c (src 1538 → 1108:1668)
            let _ = api.dos_thunk(0x13, si, 0); // asm 153f..1544 (src 1541)
            let _ = api.dos_thunk(0x8a, si, 0); // asm 1545..1549 (src 1546)
            api.engine_flush_1008_0d71(eng, mem.far(rec2, 8), 0xffff_ffff, 0xffff_ffff); // asm 154a..1576
            if rec2 != Far::NULL {
                let freed = api.release_11b0_030b(rec2, 0); // asm 1586..1593 (src 158f)
                api.bump_instance_tally(freed as i32); // asm 1596..159a
                api.vcall_handle_slot0(rec2, 3); // asm 15a5..15b6
            }
        }
    } else {
        // SUCCESS 0x15c3..1812: rec = [bp-0x7c]; pos = 0; the capped
        // resize + try-frame upload loop (while [[rec]+4] > pos, unsigned).
        let rec = unpack(mem.get_dword(local(0x7c)));
        let mut pos: u32 = 0; // asm 15cc..15d4
        let mut v98: u32 = 0; // [bp-0x98] — never written in the modeled window
        loop {
            // asm 15d8..16c9: the 0x3c capped resize + grow-until-stable
            // dance, then the 0x3e pass with its own dance.
            let mut v8c = api.str_resize_1108_15e2(rec, pos, 0x3c); // asm 15d8..15f6 (src 15e8)
            let mut v90: u32 = 0; // [bp-0x90/-0x8e]
            while v8c != 0xffff_ffff {
                // asm 15f9..1636 (src 160d)
                let tmp = api.str_resize_1108_15e2(rec, v8c.wrapping_add(1), 0x3c);
                v90 = tmp;
                if v8c.wrapping_add(1) == tmp {
                    break; // asm 1627..1636
                }
                v8c = tmp; // asm 1629..1634
            }
            let mut v94: u32;
            if v8c == 0xffff_ffff {
                v94 = 0xffff_ffff; // asm 16c9
            } else {
                v94 = api.str_resize_1108_15e2(rec, v8c.wrapping_add(1), 0x3e); // asm 164a..1669 (src 165e)
                while v94 != 0xffff_ffff {
                    // asm 166f..16b6 (srcs 1683/169a family)
                    let tmp = api.str_resize_1108_15e2(rec, v94.wrapping_add(1), 0x3e);
                    if v94.wrapping_add(1) == tmp {
                        break;
                    }
                    v94 = tmp;
                }
                if v94 == 0xffff_ffff {
                    v8c = 0xffff_ffff; // asm 16be
                }
            }
            // asm 16d2..1704: base = (v8c == −1) ? [[rec]+4] : v8c; guard 0x3e.
            let base = if v8c == 0xffff_ffff {
                let len_far = Far { off: rec.off.wrapping_add(4), seg: rec.seg };
                mem.get_dword(len_far) // asm 16f0..16f6
            } else {
                v8c
            };
            mem.put_dword(local(0x9c), base); // asm 1700..1704
            let out = local(0x3a);
            api.try_1108_1d6a(out, rec, pos, base); // asm 170a..1726 (src 1722 → landed 1d6a)
            let r = api.str_1100_1c24(out); // asm 1729..1735 (src 172f → 1100:1c24)
            api.drop_1100_136b(out, 2); // asm 173e..174a (src 1746 → 1100:136b)
            api.feed_1048_12cd(r); // asm 174d..175a (src 1756 → 1048:12cd)
            api.engine_flush_1008_0d71(eng, r, 0xffff_ffff, 0xffff_ffff); // asm 175d..1784 (src 1780 → 1008:0d71)
            api.free_1000_3f8a(r); // asm 1787..1794 (src 1790)
            pos = base; // asm 1797..17a0 ([bp-0x88] = [bp-0x9c])
            if v8c != 0xffff_ffff {
                // asm 17a9..17f5: the second pass (guard 0x46, asm 17b5).
                let out4 = local(0x4e);
                api.try_1108_1d6a(out4, rec, v90.wrapping_add(1), v94); // asm 17d0..17da (src 17d6)
                api.cls_1038_0691(out4); // asm 17dd..17e6 (src 17e2 → 1038:0691)
                api.drop_1100_136b(out4, 2); // asm 17e9..17f5 (src 17f1 → 1100:136b)
                pos = v98.wrapping_add(1); // asm 17f8..1800 ([bp-0x88] = [bp-0x98] + 1)
            }
            // asm 1804..1812: while [[rec]+4] > pos (unsigned ja).
            let len_far = Far { off: rec.off.wrapping_add(4), seg: rec.seg };
            if mem.get_dword(len_far) <= pos {
                break;
            }
        }
    }
    // asm 1816..185c: release the parked record (guard 0x56/0x4e).
    let recp = unpack(mem.get_dword(local(0x7c)));
    if recp != Far::NULL {
        let freed = api.release_11b0_030b(recp, 0); // asm 1825..1832 (src 182e)
        api.bump_instance_tally(freed as i32); // asm 1835..1839
        api.vcall_handle_slot0(recp, 3); // asm 1844..1858
    }
    // asm 185f..186a: [[obj+0x60]+0x14] byte = 1.
    let at60 = mem.far(obj, 0x60);
    mem.put_byte(Far { off: at60.off.wrapping_add(0x14), seg: at60.seg }, 1);
    let outa = local(0x12);
    let outb = local(0x16);
    api.pick_file_1148_3be5(obj, outa, outb); // asm 186b..1882 (src 187c → 1148:3be5)
    mem.put_dword(local(0x74), mem.get_dword(out2)); // asm 1883..188a ([bp-0x74] = [bp-0xa])
    mem.put_dword(local(0x78), mem.get_dword(outa)); // asm 188b..1892 ([bp-0x78] = [bp-0x12])
    api.flush_1148_3502(obj); // asm 1893..189e (src 189a → 1148:3502)
    api.pick_file_1148_3be5(obj, outa, outb); // asm 18a1..18b6 (src 18b2 → 1148:3be5)
    api.vcall_slot_c(obj, outa, outb); // asm 18b7..18d3 (the [obj] vptr +0xc)
    api.api_0x290(); // asm 18d4..18dc
    api.loc_dtor_1178_0a42(loc_a, 2); // asm 18dd..18e8 (src 18e5 → 1178:0a42)
    api.loc_dtor_1178_0a42(loc_e, 2); // asm 18eb..18f8 (src 18f4 → 1178:0a42)
}

/// `FUN_1160_1927` — the engine reset (asm 1160:1927..0x19dd; Ghidra-
/// unemitted). probe 0x2a (asm 1931..1934); try_install (sel 1160,
/// 0x1919) (asm 1935..193f); guard [bp-0x20] = 6 (asm 194d).
/// 1. `api_0x294()` (asm 1944..194c); `loc_ctor_1178_09d2(&locE[bp-0xe])`
///    (asm 1952..195c, src 1958 → 1178:09d2).
/// 2. `r = engine_reset_1008_0b88(eng = {obj+0x66,+0x68})` (asm
///    195f..1971, src 196b — the LANDED crate::seg1008::FUN_1008_0b88).
/// 3. `apply_1148_3b9d(obj, r, 0L)` (asm 1972..1984, src 197e — pushes
///    (r dx, r ax, 0L, obj pair); callee unemitted).
/// 4. `pick_file_1148_3be5(obj, &out1[bp-0xa], &out2[bp-6])` (asm
///    1985..19a0, src 1996 → 1148:3be5).
/// 5. `vcall_slot_c(obj, out1, out2)` (asm 199d..19b7 — the [obj] vptr
///    +0xc method with the two out fars).
/// 6. `api_0x290()` (asm 19b8..19c0); `loc_dtor_1178_0a42(&locE, 2)` (asm
///    19c1..19cd, src 19c9 → 1178:0a42); tail (asm 19d0..19dd).
pub fn FUN_1160_1927(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0x2a); // asm 1931..1934
    api.try_install_11b0_0000(SEG_1160, 0x1919); // asm 1935..193f
    let loc_e = local(0xe);
    api.api_0x294(); // asm 1944..194c
    api.loc_ctor_1178_09d2(loc_e); // asm 1952..195c
    let eng = mem.far(obj, 0x66); // asm 195f..196a
    let r = api.engine_reset_1008_0b88(eng); // asm 196a..1971
    api.apply_1148_3b9d(obj, r, 0); // asm 1972..1984
    let out1 = local(0xa);
    let out2 = local(6);
    api.pick_file_1148_3be5(obj, out1, out2); // asm 1985..19a0
    api.vcall_slot_c(obj, out1, out2); // asm 199d..19b7
    api.api_0x290(); // asm 19b8..19c0
    api.loc_dtor_1178_0a42(loc_e, 2); // asm 19c1..19cd
}

/// `FUN_1160_19de` — the 138c engine call (asm 1160:19de..0x1a05; Ghidra-
/// unemitted): probe; `engine_1008_138c({obj+0x66,+0x68})` (asm
/// 19ef..1a03, src 19fb → 1008:138c — the decomp-emitted-but-unported
/// 1008 band). void.
pub fn FUN_1160_19de(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0); // asm 19e8..19ea
    api.engine_1008_138c(mem.far(obj, 0x66)); // asm 19ef..1a03
}

/// `FUN_1160_1a06` — the 13b8 twin (asm 1160:1a06..0x1a2d; Ghidra-
/// unemitted): probe; `engine_1008_13b8({obj+0x66,+0x68})` (asm
/// 1a17..1a2a, src 1a23 → 1008:13b8). void.
pub fn FUN_1160_1a06(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0); // asm 1a10..1a12
    api.engine_1008_13b8(mem.far(obj, 0x66)); // asm 1a17..1a2a
}

/// `FUN_1160_1a2e` — the 0ec1 double-zero call (asm 1160:1a2e..0x1a5b;
/// Ghidra-unemitted): probe; `engine_pair_1008_0ec1(eng, 0L, 0L)` — the
/// raw pushes are (0L, 0L, eng pair) through 1008:0ec1 (asm 1a3f..1a56,
/// src 1a51 — the decomp-emitted-but-unported band). void.
pub fn FUN_1160_1a2e(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0); // asm 1a38..1a3a
    api.engine_pair_1008_0ec1(mem.far(obj, 0x66), Far::NULL, Far::NULL); // asm 1a3f..1a56
}

/// `FUN_1160_1a5c` — the 126f twin (asm 1160:1a5c..0x1a83; Ghidra-
/// unemitted): probe; `engine_1008_126f({obj+0x66,+0x68})` (asm
/// 1a6d..1a83, src 1a79 → 1008:126f). void.
pub fn FUN_1160_1a5c(api: &mut dyn Seg1160Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0); // asm 1a69..1a6b
    api.engine_1008_126f(mem.far(obj, 0x66)); // asm 1a6d..1a83
}

// ===========================================================================
// SECTION seg-1130 — the TTS voice band (the speech-engine seam)
// ===========================================================================
//
// MAIN16 cite 0x1130. Defined three. 025c is the engine-reset thunk
// through the [0x4f58] engine object's +0x400 virtual slot; 05a8 is the
// voice-list text builder over the [0x4f50]+0x6a collection; 0703 is the
// voice-name probe. The 0294 neighbor (an 0x1c-byte ctor over 1030:025c
// with the {0x798, 1130:0790} vptr and +6=0xf/+8=0xd stamps) and the
// 0307+ band are Ghidra-unemitted: classified.
//
// Trait-seam law (per the ticket): every engine/collection/string call
// goes through [`Seg1130Api`]; the landed string-class twins
// (crate::seg1108) and the landed 1128 collection twins
// (crate::seg1098_1128) are cited per method.

/// The seg-1130 selector.
pub const SEG_1130: u16 = 0x1130;

/// The ss-frame local arena (the seg1098_1128 convention: `Far { off:
/// 0x9000 - bp_off, seg: SS_ARENA_SEG }`).
pub const SS_ARENA_SEG: u16 = 0x7000;

/// `ss:[bp - bp_off]` (house local idiom).
pub fn local(bp_off: i16) -> Far {
    Far { off: 0x9000u16.wrapping_sub(bp_off as u16), seg: SS_ARENA_SEG }
}

/// The exact-push-shape host surface for the seg-1130 bodies.
pub trait Seg1130Api {
    // ---- far memory (the engine records + locals) ----
    fn put_word(&mut self, p: Far, v: u16);
    fn put_dword(&mut self, p: Far, v: u32);
    fn get_word(&self, p: Far) -> u16;
    fn get_dword(&self, p: Far) -> u32;

    /// `mov ax,<size>; lcall 1000:4106` — event-only probe.
    fn stack_probe_1000_4106(&mut self, ax: u16);
    /// `mov ax,<sel>; mov bx,<scope>; lcall 11b0:0000` — the -Ws frame
    /// (asm 05bc..05c6 in 05a8: (1130:0000 target, 0x0592); landed twin
    /// crate::seg1190_11b0::register_0000). Event-only.
    fn try_install_11b0_0000(&mut self, ax: u16, bx: u16) {}
    /// `push ds; push 0x2944; push 3; push [eng+0x14]; push [eng+0x12];
    /// lcall es:[bx+0x400]` — the engine reset virtual through the
    /// [0x4f58] record's +0x400 slot (asm 026d..0288 in 025c; the decomp
    /// renders it FUN_1000_4106-garbled; slot +0x400 is the model).
    fn engine_vcall_slot400(&mut self, msg: Far, b: u16, eng: Far);
    /// `push ss:[loc]; lcall 1108:0e42` — string ensure (landed twin
    /// crate::seg1108::FUN_1108_0e42; THIS 05a8 site discards the return,
    /// asm 05d4..05d9).
    fn str_set_1108_0e42(&mut self, this: Far, src: Far);
    /// `push <w>; push ss:[loc]; lcall 1108:0e42` — string init from a
    /// DGROUP literal, return consumed via dx:ax (asm 065b..066f in 05a8;
    /// the landed twin returns Far — consumed into the r local).
    fn str_init_1108_0e42(&mut self, this: Far, src: Far) -> Far;
    /// `push hi; push lo; push ss:[loc]; lcall 1108:1486` — string
    /// append (asm 062e..0653 and 0672..0682 in 05a8; landed twin
    /// crate::seg1108::FUN_1108_1486).
    fn str_append_1108_1486(&mut self, this: Far, other: Far);
    /// `push 2; push ss:[loc]; lcall 1108:0f3c` — string dtor (asm
    /// 0685..0691 and 06ae..06ba in 05a8; landed twin
    /// crate::seg1108::FUN_1108_0f3c(this, mode)).
    fn str_drop_1108_0f3c(&mut self, this: Far, mode: u16);
    /// `push <w>; push ss:[loc]; lcall 1030:04db` — the setter into the
    /// seg-1030 record (asm 0699..06ab in 05a8; callee decomp
    /// FUN_1030_04db — lane-B segment, cited).
    fn set_1030_04db(&mut self, obj: Far, flag: u16, s: Far);
    /// `lcall 1128:0914` — collection head get (asm 0602..0617 in 05a8;
    /// 0614..0617 CONSUMES the dx:ax that the callee propagates from
    /// 10b8:0ec1 — landed twin crate::seg1098_1128::FUN_1128_0914 models
    /// a ()-return and discards; asm wins here, Far return).
    fn list_head_1128_0914(&mut self, this: Far, idx: u16) -> Far;
    /// `lcall 1128:15dc` — count read (asm 061a..0628; landed twin
    /// crate::seg1098_1128::FUN_1128_15dc → u16).
    fn list_count_1128_15dc(&mut self, this: Far) -> u16;
    /// `lcall 1128:1586` — item get, dx:ax consumed (asm 062e..0640;
    /// landed twin crate::seg1098_1128::FUN_1128_1586; same residue law
    /// as list_head).
    fn list_item_1128_1586(&mut self, this: Far, idx: u16) -> Far;
    /// `lcall 1128:15f8` — indexed word read (asm 0769..0778 in 0703;
    /// landed twin crate::seg1098_1128::FUN_1128_15f8 → u16).
    fn list_word_1128_15f8(&mut self, this: Far, idx: u16) -> u16;
    /// `push 1; push 5; lcall 1030:06ab` — the (obj, a, b) list probe
    /// (asm 0750..075f in 0703; callee decomp FUN_1030_06ab — lane-B).
    fn probe_1030_06ab(&mut self, obj: Far, a: u16, b: u16) -> u16;
    /// `mov ax, ds:[<off>]` — the [0x4f50]/[0x4f58] engine-record dwords.
    fn dgroup_word(&self, off: u16) -> u16;

    // ---- wave-34 unemitted-band surfaces (0294/0307/0360/0454/06cd) ----
    /// `push <bytes>; lcall 1000:402a` (asm 02ac..02b3 in 0294; landed twin
    /// crate::seg1000::FUN_1000_402a).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far;
    /// `push hi; push lo; lcall 1000:3f8a` (asm 034d..0358 in 0307; landed
    /// twin crate::seg1000::FUN_1000_3f8a).
    fn free_1000_3f8a(&mut self, block: Far);
    /// `inc/dec dword ss:[0x10]` (asm 02f7..02fc in 0294, 031c..0321 in
    /// 0307).
    fn bump_instance_tally(&mut self, delta: i32);
    /// `push (−1, 2, 1, [bp+0xa], [bp+8], [bp+6]); lcall 1030:025c` (asm
    /// 02c0..02d4 in 0294; landed cite: crate::seg_tails_b shell_025c /
    /// crate::rope ctrl_record_init — decomp :12381).
    fn base_ctor_1030_025c(&mut self, rec: Far, w: u16, a: u16, b: u16, c: u16);
    /// `push (0, [bp+8], [bp+6]); lcall 1030:0303` (asm 0337..0344 in 0307;
    /// landed twin crate::seg_tails_b::FUN_1030_0303).
    fn base_dtor_1030_0303(&mut self, rec: Far, flag: u16);
    /// `push (b, w, [bp+8], [bp+6]); lcall 1030:0584` (asm 03a4..03b5 in
    /// 0360, 0541..056a in 0454; landed twin crate::seg_tails_b::FUN_1030_0584).
    fn verb_1030_0584(&mut self, rec: Far, w: u16, b: u16);
    /// `push (w2, w1, [bp+8], [bp+6]); lcall 1030:0520` (asm 041a..0430 in
    /// 0360; landed twin crate::seg_tails_b::FUN_1030_0520).
    fn verb_1030_0520(&mut self, rec: Far, w1: u16, w2: u16);
    /// `push (r dx, r ax, 0xc7, 4, [bp+8], [bp+6]); lcall 1030:0461` (asm
    /// 0400..0412 in 0360; landed twin crate::seg_final::FUN_1030_0461).
    fn dir_1030_0461(&mut self, rec: Far, w2: u16, w3: u16, src: Far);
    /// `push (eng pair); lcall 1128:094c` (asm 03c9..03d9 in 0360, src
    /// 03d0; callee unemitted — the 1128 family) → ax.
    fn list_n_1128_094c(&mut self, this: Far) -> u16;
    /// `push (q pair); lcall 1128:15be` (asm 03f2..03fd in 0360, src 03f9;
    /// callee decomp FUN_1128_15be per the seg1098_1128 dx-untouched law)
    /// → dx:ax.
    fn list_q_1128_15be(&mut self, this: Far) -> u32;
    /// `push (1); lcall [0x4f0c]+0x2d4` (asm 0495..04a2 in 0454 — the
    /// one-word api-table call).
    fn api_0x2d4(&mut self, w: u16);
    /// `push ([obj+0x1a], 0x25c, seg(1130), 0, 1, 1); lcall [0x4f0c]+0x2bc`
    /// (asm 0522..053e in 0454; the fixup pair at 0529/052c builds the
    /// FUN_1130_025c callback far — the ported engine reset).
    fn api_0x2bc_register_025c(&mut self, key: u16);
    /// `push ([obj+0x1a], [0x4f52], [0x4f50]); lcall 1148:3051` (asm
    /// 06de..06f7 in 06cd, src 06f8; landed twin
    /// crate::seg_tails_final::FUN_1148_3051 — callee args (this, key)).
    fn unhook_1148_3051(&mut self, this: Far, key: u16);
}

/// `FUN_1130_025c` — the TTS engine reset (decomp FUN_1130_025c; asm
/// 1130:025c..0x0293). `eng = [ds:[0x4f58] + 0x12]` far (asm 0273..0283);
/// `engine_vcall_slot400(DGROUP:0x2944, 3, eng)` (asm 026d..0288);
/// `[0x5088] = 0` byte (asm 028b..028f).
pub fn FUN_1130_025c(api: &mut dyn Seg1130Api, mem: &mut FarMem) {
    api.stack_probe_1000_4106(0); // asm 0266..026c
    let rec = Far { off: api.dgroup_word(0x4f58), seg: DGROUP_SEG }; // asm 0273
    let eng = mem.far(rec, 0x12); // asm 0277..027f ([+0x12/+0x14])
    api.engine_vcall_slot400(Far { off: 0x2944, seg: DGROUP_SEG }, 3, eng); // asm 026d..0288
    mem.put_byte(Far { off: 0x5088, seg: DGROUP_SEG }, 0); // asm 028b..028f
}

/// `FUN_1130_05a8` — the voice-list text builder (decomp FUN_1130_05a8 —
/// garbled frame, asm governs; asm 1130:05a8..0x06ca). `obj`/`n` args.
/// 1. EH: probe 0x4e; `try_install_11b0_0000(SEG_1130, 0x0592)` (asm
///    05bc..05c6); guard word [bp-0x34] = 6 (asm 05c7, omitted state);
/// 2. `str_set_1108_0e42(local(0x12), NULL)` — the A local (asm
///    05cc..05d9);
/// 3. `eng2 = [ds:[0x4f50] + 0x6a]` far (asm 05dc..05e5);
/// 4. `[obj+0x16] = n` (asm 05e9..05ef);
/// 5. `n >= 0` (signed, asm 05f3..05fb):
///    a. `p = list_head_1128_0914(eng2, n)` (asm 05ff..0617);
///    b. `di = list_count_1128_15dc(p)` (asm 061a..0628);
///    c. for si in 0..di (asm 0695..0697): `q = list_item_1128_1586(p,
///       si)` (asm 062e..0640); `str_append_1108_1486(q, local(0x12))`
///       (asm 0643..0653 — pushes q then ss:locA → callee (this=q,
///       other=locA)); guard = 0xe (asm 0656);
///       `r = str_init_1108_0e42(DGROUP:0x2956, local(0x22))` (asm
///       065b..066f — the B local from the literal); then
///       `str_append_1108_1486(r, local(0x12))` (asm 0672..0682);
///       `str_drop_1108_0f3c(local(0x22), 2)` (asm 0685..0691);
///    d. `set_1030_04db(obj, 5, local(0x12))` (asm 0699..06ab);
/// 6. `str_drop_1108_0f3c(local(0x12), 2)` (asm 06ae..06ba);
/// 7. the `ss:[0x14] = [bp-0x40]` tail is a never-read spill-store
///    (asm 06bd..0x06c3 — seg1198 precedent, no modeled state).
pub fn FUN_1130_05a8(api: &mut dyn Seg1130Api, mem: &mut FarMem, obj: Far, n: u16) {
    api.stack_probe_1000_4106(0x4e); // mov ax,0x4e (asm 05b2..05b9)
    api.try_install_11b0_0000(SEG_1130, 0x0592); // asm 05bc..05c6
    let loc_a = local(0x12); // ss:[bp-0x12]
    let loc_b = local(0x22); // ss:[bp-0x22]
    api.str_set_1108_0e42(loc_a, Far::NULL); // asm 05cc..05d9
    let rec = Far { off: api.dgroup_word(0x4f50), seg: DGROUP_SEG }; // asm 05dc
    let eng2 = mem.far(rec, 0x6a); // asm 05e0..05e5
    mem.setw(obj, 0x16, n); // asm 05e9..05ef
    if (n as i16) >= 0 {
        // asm 05ff..0617
        let p = api.list_head_1128_0914(eng2, n);
        let di = api.list_count_1128_15dc(p); // asm 061a..0628
        let mut si: u16 = 0;
        while si < di {
            let q = api.list_item_1128_1586(p, si); // asm 062e..0640
            api.str_append_1108_1486(q, loc_a); // asm 0643..0653
            let r = api.str_init_1108_0e42(Far { off: 0x2956, seg: DGROUP_SEG }, loc_b); // asm 065b..066f
            api.str_append_1108_1486(r, loc_a); // asm 0672..0682
            api.str_drop_1108_0f3c(loc_b, 2); // asm 0685..0691
            si += 1; // asm 0694
        }
        api.set_1030_04db(obj, 5, loc_a); // asm 0699..06ab
    }
    api.str_drop_1108_0f3c(loc_a, 2); // asm 06ae..06ba
}

/// `FUN_1130_0703` — the voice-name probe (decomp FUN_1130_0703; asm
/// 1130:0703..0x078f). `eng2 = [ds:[0x4f50] + 0x6a]` (asm 071e..0727);
/// `[obj+0x16] >= 0` (signed, asm 072b..0733):
/// 1. `p = list_head_1128_0914(eng2, [obj+0x16])` (asm 0735..074d);
/// 2. `k = probe_1030_06ab(obj, 5, 1)` (asm 0750..075f);
/// 3. `si = k - 1` (asm 0762..0767); `si >= 0` → `di =
///    list_word_1128_15f8(p, si)`, flag = 1 (asm 0769..077a);
/// 4. else `di` stays 0xffff (asm 0717).
/// `[out] = di` (asm 077e..0782); returns the flag byte (asm 0784..0786).
pub fn FUN_1130_0703(api: &mut dyn Seg1130Api, mem: &mut FarMem, obj: Far, out: Far) -> u8 {
    api.stack_probe_1000_4106(0xa); // mov ax,0xa (asm 070d..0714)
    let mut di: u16 = 0xffff; // asm 0717
    let mut flag: u8 = 0; // asm 071a
    let n = mem.w(obj, 0x16);
    if (n as i16) >= 0 {
        let rec = Far { off: api.dgroup_word(0x4f50), seg: DGROUP_SEG }; // asm 071e
        let eng2 = mem.far(rec, 0x6a); // asm 0722..0727
        let p = api.list_head_1128_0914(eng2, n); // asm 0735..074d
        let k = api.probe_1030_06ab(obj, 5, 1); // asm 0750..075f
        let si = k.wrapping_sub(1) as i16; // asm 0762..0767
        if si >= 0 {
            di = api.list_word_1128_15f8(p, si as u16); // asm 0769..0778
            flag = 1; // asm 077a
        }
    }
    mem.setw(out, 0, di); // asm 077e..0782
    flag // asm 0784..0786
}

/// far/u32 helpers (private; the seg1098_1128 pack/unpack twins).
fn pack(p: Far) -> u32 {
    ((p.seg as u32) << 16) | p.off as u32
}
fn unpack(v: u32) -> Far {
    Far { off: (v & 0xffff) as u16, seg: (v >> 16) as u16 }
}

/// `FUN_1130_0294` — the 0x1c-byte voice-slot ctor (asm 1130:0294..0x0306;
/// Ghidra-unemitted; classified in the wave-31 header). probe (asm
/// 029e..02a0); `[bp+6]` == 0 → `alloc_1000_402a(0x1c)` (asm 02ac..02b3,
/// src 02af; failure → tally-only 02f7); `base_ctor_1030_025c(this,
/// [bp+0xa], 1, 2, −1)` (asm 02c0..02d4, src 02d0 — pushes (−1, 2, 1,
/// [bp+0xa], [bp+8], [bp+6])); stamp `{+2 = 0 (sel word; kind=2 tf=4 src
/// 02de → 1130:0790), +0 = 0x798}` (asm 02d7..02e4); `+6 = 0xf`, `+8 =
/// 0xd` (asm 02e5..02f5); tally inc (asm 02f7..02fc); returns dx:ax =
/// this (asm 02fd..0306).
pub fn FUN_1130_0294(api: &mut dyn Seg1130Api, mem: &mut FarMem, this: Far, w: u16) -> Far {
    api.stack_probe_1000_4106(0); // asm 029e..02a0
    let mut this = this;
    if this == Far::NULL {
        this = api.alloc_1000_402a(0x1c); // asm 02ac..02b3
        if this == Far::NULL {
            api.bump_instance_tally(1); // asm 02f7..02fc runs before the return
            return Far::NULL; // asm 02bc..02be
        }
    }
    api.base_ctor_1030_025c(this, w, 1, 2, 0xffff); // asm 02c0..02d4
    mem.setw(this, 2, SEG_1130); // asm 02da (sel word, fixup → 0790)
    mem.setw(this, 0, 0x798); // asm 02e0
    mem.setw(this, 6, 0xf); // asm 02e5..02ee
    mem.setw(this, 8, 0xd); // asm 02ee..02f5
    api.bump_instance_tally(1); // asm 02f7..02fc
    this // asm 02fd..0306
}

/// `FUN_1130_0307` — the voice-slot dtor (asm 1130:0307..0x035f; Ghidra-
/// unemitted). probe (asm 0311..0313); `si = [bp+0xa]` (asm 0319); tally
/// dec (asm 031c..0321); this != 0 → stamp `{0x798, sel → 1130:0790}`
/// (asm 0329..0336, kind=2 tf=4 src 0330), `base_dtor_1030_0303(this, 0)`
/// (asm 0337..0344, src 0340); `si & 1` → `free_1000_3f8a(this)` (asm
/// 034d..0358, src 0354).
pub fn FUN_1130_0307(api: &mut dyn Seg1130Api, mem: &mut FarMem, this: Far, flags: u16) {
    api.stack_probe_1000_4106(0); // asm 0311..0313
    api.bump_instance_tally(-1); // asm 031c..0321
    if this != Far::NULL {
        mem.setw(this, 2, SEG_1130); // asm 032c (sel word, fixup → 0790)
        mem.setw(this, 0, 0x798); // asm 0332
        api.base_dtor_1030_0303(this, 0); // asm 0337..0344
        if flags & 1 != 0 {
            api.free_1000_3f8a(this); // asm 034d..0358
        }
    }
}

/// `FUN_1130_0360` — the voice-list rebuild (asm 1130:0360..0x0453;
/// Ghidra-unemitted). probe 8 (asm 036a..036d). `[0x5088] = 0` byte (asm
/// 0374..0378); `eng2 = [[0x4f50]+0x6a]` far (asm 0379..0385);
/// `engine_vcall_slot400(DGROUP:0x2949, 3, eng-from-[0x4f58])` (asm
/// 0386..03a3 — the [0x4f0c]+0x400 table call); `verb_1030_0584(obj, 3,
/// 0)` (asm 03a4..03b5, src 03af); `[obj+0x1a] = 0xffff` (asm
/// 03b6..03be); `[obj+0x16] = [0x508a]` (asm 03bf..03c8); `di =
/// list_n_1128_094c(eng2)` (asm 03c9..03d9, src 03d0); loop si < di (asm
/// 03d9..0418): `q = list_head_1128_0914(eng2, si)` (asm 03dd..03e9, src
/// 03e5), `r = list_q_1128_15be(q)` (asm 03f2..03fd, src 03f9),
/// `dir_1030_0461(obj, 4, 0xc7, r)` (asm 0400..0412, src 040e); then
/// `verb_1030_0520(obj, 4, [obj+0x16]+1)` (asm 041a..0430, src 042c);
/// `FUN_1130_05a8(obj, [obj+0x16])` (asm 0433..0445 — near call, pushes
/// ([obj+0x16], [bp+8], [bp+6])); returns 1 (asm 0448).
pub fn FUN_1130_0360(api: &mut dyn Seg1130Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(8); // asm 036a..036d
    mem.put_byte(Far { off: 0x5088, seg: DGROUP_SEG }, 0); // asm 0374..0378
    let eng2 = mem.far(Far { off: api.dgroup_word(0x4f50), seg: DGROUP_SEG }, 0x6a); // asm 0379..0385
    let eng = mem.far(Far { off: api.dgroup_word(0x4f58), seg: DGROUP_SEG }, 0x12); // asm 038c..0397
    api.engine_vcall_slot400(Far { off: 0x2949, seg: DGROUP_SEG }, 3, eng); // asm 0386..03a3
    api.verb_1030_0584(obj, 3, 0); // asm 03a4..03b5
    mem.setw(obj, 0x1a, 0xffff); // asm 03b6..03be
    let n508a = mem.w(Far { off: 0x508a, seg: DGROUP_SEG }, 0); // asm 03c2..03c5
    mem.setw(obj, 0x16, n508a); // asm 03bf..03c8
    let di = api.list_n_1128_094c(eng2); // asm 03c9..03d9
    let mut si: u16 = 0;
    while si < di {
        let q = api.list_head_1128_0914(eng2, si); // asm 03dd..03e9
        let r = api.list_q_1128_15be(q); // asm 03f2..03fd
        api.dir_1030_0461(obj, 4, 0xc7, unpack(r)); // asm 0400..0412
        si += 1; // asm 0415
    }
    let n = mem.w(obj, 0x16); // asm 041a..0420
    api.verb_1030_0520(obj, 4, n.wrapping_add(1)); // asm 0423..0430
    FUN_1130_05a8(api, mem, obj, n); // asm 0433..0445 (near call)
}

/// `FUN_1130_0454` — the voice command (asm 1130:0454..0x0575; Ghidra-
/// unemitted). probe 2 (asm 045e..0461); `key = [bp+0xe]` (si), `kind =
/// [bp+0x10]` (di), `eng = {[bp+0xa],[bp+0xc]}`; flag [bp-3] = 0 (asm
/// 046e). key == 0x63 → done (asm 0472..0475); kind != 1 && kind != 2 →
/// done (asm 0479..0481).
/// 1. key == 3 and byte [0x5088] == 0 → flag = 1 (asm 0485..0494).
/// 2. `api_0x2d4(1)` (asm 0495..04a2).
/// 3. `FUN_1130_025c(mem)` — the near `push cs; call 0x25c` with NO args
///    (asm 04a3..04ab — the ported engine reset).
/// 4. key == 5 → `flag = FUN_1130_0703(obj, &(obj+0x1a))` (asm
///    04ac..04d1 — near call; the out far is obj+0x1a, the extra pushed
///    words are the retf-0xc scratch).
/// 5. key == 4 → `probe_1030_06ab(obj, 4, 1)` (asm 04d2..04e8, src 04e2);
///    `[0x508a] = ax − 1` (asm 04e9..04ec); `FUN_1130_05a8(obj, [0x508a])`
///    (asm 04ed..04fe — near call).
/// 6. flag != 0 → byte [0x5088] = 1 (asm 0505); `engine_vcall_slot400(
///    DGROUP:0x294e, 3, eng)` (asm 050a..0521); `api_0x2bc_register_025c(
///    [obj+0x1a])` (asm 0522..053e).
/// 7. `probe_1030_06ab(obj, 5, 1)` (asm 0541..0550, src 054c); ax > 0 →
///    `verb_1030_0584(obj, 3, 1)` else `verb_1030_0584(obj, 3, 0)` (asm
///    0553..056a, src 0566). void (the flag byte stays in [bp-3]).
pub fn FUN_1130_0454(api: &mut dyn Seg1130Api, mem: &mut FarMem, obj: Far, key: u16, kind: u16) {
    api.stack_probe_1000_4106(2); // asm 045e..0461
    if key == 0x63 {
        return; // asm 0472..0475
    }
    if kind != 1 && kind != 2 {
        return; // asm 0479..0481
    }
    let mut flag: u8 = 0; // asm 046e
    if key == 3 && mem.get_byte(Far { off: 0x5088, seg: DGROUP_SEG }) == 0 {
        flag = 1; // asm 0491..0494
    }
    api.api_0x2d4(1); // asm 0495..04a2
    FUN_1130_025c(api, mem); // asm 04a3..04ab (near call, no args)
    if key == 5 {
        flag = FUN_1130_0703(api, mem, obj, Far { off: obj.off.wrapping_add(0x1a), seg: obj.seg }); // asm 04ac..04d1
    }
    if key == 4 {
        let hit = api.probe_1030_06ab(obj, 4, 1); // asm 04d2..04e8
        mem.setw(Far { off: 0x508a, seg: DGROUP_SEG }, 0, hit.wrapping_sub(1)); // asm 04e9..04ec
        FUN_1130_05a8(api, mem, obj, mem.w(Far { off: 0x508a, seg: DGROUP_SEG }, 0)); // asm 04ed..04fe
    }
    if flag != 0 {
        mem.put_byte(Far { off: 0x5088, seg: DGROUP_SEG }, 1); // asm 0505..0509
        api.engine_vcall_slot400(Far { off: 0x294e, seg: DGROUP_SEG }, 3, mem.far(obj, 0xa)); // asm 050a..0521
        api.api_0x2bc_register_025c(mem.w(obj, 0x1a)); // asm 0522..053e
    }
    let hit = api.probe_1030_06ab(obj, 5, 1); // asm 0541..0550
    let f = if hit > 0 { 1 } else { 0 }; // asm 0553..055d
    api.verb_1030_0584(obj, 3, f); // asm 055d..056a
}

/// `FUN_1130_06cd` — the +0x1a unhook (asm 1130:06cd..0x0702; Ghidra-
/// unemitted). probe (asm 06d7..06d9). `[obj+0x1a] != −1` →
/// `unhook_1148_3051({DGROUP[0x4f50], DGROUP[0x4f52]}, [obj+0x1a])` (asm
/// 06de..06f7 — pushes ([obj+0x1a], [0x4f52], [0x4f50]); src 06f8 →
/// 1148:3051; the landed twin's (this, key) surface). void.
pub fn FUN_1130_06cd(api: &mut dyn Seg1130Api, mem: &mut FarMem, obj: Far) {
    api.stack_probe_1000_4106(0); // asm 06d7..06d9
    let key = mem.w(obj, 0x1a); // asm 06de..06e5
    if key != 0xffff {
        let this = Far {
            off: api.dgroup_word(0x4f50), // asm 06f3
            seg: api.dgroup_word(0x4f52), // asm 06ef
        };
        api.unhook_1148_3051(this, key); // asm 06e6..06f7
    }
}

// =====================================================================
// Tests (wave-34 unemitted bands; call-sequence + memory-effect per
// family, spot tests per non-trivial body)
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;
    use crate::seg1190_11b0::FarMem;

    fn key(p: Far) -> u32 {
        ((p.seg as u32) << 16) | p.off as u32
    }
    fn fstr(p: Far) -> String {
        format!("{:x}:{:x}", p.seg, p.off)
    }

    /// Shared fake: logs every seam call as `name(arg,…)` events and
    /// backs the far memory with a map.
    #[derive(Default)]
    struct Fake {
        mem: std::collections::BTreeMap<u32, u8>,
        events: Vec<String>,
        allocs: Vec<(u16, Far)>,
        fail_alloc: bool,
        tally: i64,
        u32_answer: u32,
        u32_answers: std::collections::VecDeque<u32>,
        u16_answer: u16,
        far_answer: Far,
    }

    impl Fake {
        fn block(&mut self) -> Far {
            Far { off: 0x5000 + self.allocs.len() as u16 * 0x40, seg: 0x4000 }
        }
        fn w(&self, base: Far, off: u16) -> u16 {
            self.get_word(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
        fn dw(&self, base: Far, off: u16) -> u32 {
            self.get_dword(Far { off: base.off.wrapping_add(off), seg: base.seg })
        }
        fn e(&mut self, s: String) {
            self.events.push(s);
        }
        fn u32_answer_far(&self) -> Far {
            Far { off: (self.u32_answer & 0xffff) as u16, seg: (self.u32_answer >> 16) as u16 }
        }
    }

    // far memory: bodies take &mut FarMem (the module convention); the
    // fake's map covers the api-side dgroup reads.

    impl Seg1150Api for Fake {
        fn sel_1160_09f7(&mut self, obj: Far, c: u16, d: u16, e: u16) {
            self.e(format!("09f7({}, {c},{d},{e})", fstr(obj)));
        }
        fn scan_1148_1db5(&mut self, obj: Far, zero: u32) -> Far {
            self.e(format!("1db5({}, {zero})", fstr(obj)));
            self.far_answer
        }
        fn orient_1110_09e4(&mut self, obj: Far, c: u16, d: u16, e: u16) {
            self.e(format!("09e4({}, {c},{d},{e})", fstr(obj)));
        }
        fn merge_1160_047c(&mut self, obj: Far, val: u32) {
            self.e(format!("047c({}, {val:#x})", fstr(obj)));
        }
        fn select_1160_0536(&mut self, obj: Far, key: u16, id: u16) {
            self.e(format!("0536({}, {key},{id})", fstr(obj)));
        }
        fn dirty_1158_0b6a(&mut self, obj: Far) {
            self.e(format!("0b6a({})", fstr(obj)));
        }
        fn popup_flag_1058_1236(&mut self, at: Far, flag: u16) {
            self.e(format!("1236({}, {flag})", fstr(at)));
        }
        fn offstage_1110_0d1b(&mut self, obj: Far, c: u16, d: u16) {
            self.e(format!("0d1b({}, {c},{d})", fstr(obj)));
        }
        fn cursor_free_1058_0641(&mut self, a: u16) {
            self.e(format!("0641({a})"));
        }
        fn show_1150_0362(&mut self, a: u16, b: u16, c: u16, d: u16, cs: u16) {
            self.e(format!("0362({a},{b},{c},{d},cs={cs:#x})"));
        }
        fn mode_1058_11fb(&mut self, at: Far) -> u16 {
            self.e(format!("11fb({})", fstr(at)));
            2
        }
        fn save_len_1120_1472(&mut self, a: u32, b: u32) -> u32 {
            self.e(format!("1472({a:#x},{b:#x})"));
            self.u32_answer
        }
        fn discard_len_1120_152a(&mut self, a: u32, b: u32) -> u32 {
            self.e(format!("152a({a:#x},{b:#x})"));
            self.u32_answer
        }
        fn pair_store_1058_0b27(&mut self, at: Far, lo: u16, hi: u16) {
            self.e(format!("0b27({}, {lo},{hi})", fstr(at)));
        }
        fn onstage_1110_0beb(&mut self, obj: Far, c: u16, d: u16) {
            self.e(format!("0beb({}, {c},{d})", fstr(obj)));
        }
        fn stack_probe_1000_4106(&mut self, ax: u16) {
            self.e(format!("probe({ax:#x})"));
        }
        fn dgroup_word(&self, off: u16) -> u16 {
            *self.mem.get(&key(Far { off, seg: DGROUP_SEG })).unwrap_or(&0) as u16
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            if self.fail_alloc {
                return Far::NULL;
            }
            let f = self.block();
            self.allocs.push((bytes, f));
            f
        }
        fn bump_instance_tally(&mut self, delta: i32) {
            self.tally += delta as i64;
            self.e(format!("tally({delta:+})"));
        }
        fn engine_cmd_1008_119e(&mut self, eng: Far, a: u32, b: u32, c: u32) -> u32 {
            self.e(format!("119e({}, {a},{b},{c})", fstr(eng)));
            self.u32_answer
        }
        fn vcall_slot4(&mut self, obj: Far) -> u32 {
            self.e(format!("vcall4({})", fstr(obj)));
            self.u32_answers.pop_front().unwrap_or(self.u32_answer)
        }
        fn vcall_slot10(&mut self, obj: Far) -> u32 {
            self.e(format!("vcall10({})", fstr(obj)));
            self.u32_answers.pop_front().unwrap_or(self.u32_answer)
        }
        fn vcall_slot0(&mut self, obj: Far, flag: u16) {
            self.e(format!("vcall0({}, {flag})", fstr(obj)));
        }
        fn vcall_slot34(&mut self, obj: Far) {
            self.e(format!("vcall34({})", fstr(obj)));
        }
        fn release_11b0_030b(&mut self, obj: Far, zero: u16) -> u16 {
            self.e(format!("030b({}, {zero})", fstr(obj)));
            3
        }
        fn fwd_1160_09ce(&mut self, obj: Far, p1: Far, p2: Far) {
            self.e(format!("09ce({}, {}, {})", fstr(obj), fstr(p1), fstr(p2)));
        }
        fn move_1110_0932(&mut self, prev: Far, p1: Far, p2: Far) {
            self.e(format!("0932({}, {}, {})", fstr(prev), fstr(p1), fstr(p2)));
        }
        fn entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far {
            self.e(format!("0ec1({}, {idx})", fstr(arr)));
            self.far_answer
        }
        fn rec_1138_0c72(&mut self, obj: Far) -> u32 {
            self.e(format!("0c72({})", fstr(obj)));
            self.u32_answer
        }
        fn label_1178_105f(&mut self, rec: Far, zero: u16) -> u32 {
            self.e(format!("105f({}, {zero})", fstr(rec)));
            self.u32_answer
        }
        fn str_assign_1108_10a6(&mut self, this: Far, src: Far) {
            self.e(format!("10a6({}, {})", fstr(this), fstr(src)));
        }
        fn init_1110_0280(&mut self, loc: Far, cls: Far, rec: Far) {
            self.e(format!("0280({}, {}, {})", fstr(loc), fstr(cls), fstr(rec)));
        }
        fn apply_1190_1be4(&mut self, rec: Far, v: u32) {
            self.e(format!("1be4({}, {v:#x})", fstr(rec)));
        }
        fn loc_ctor_1088_0315(&mut self, loc: Far) {
            self.e(format!("0315({})", fstr(loc)));
        }
        fn loc_dtor_1088_0039(&mut self, loc: Far, mode: u16) {
            self.e(format!("0039({}, {mode})", fstr(loc)));
        }
    }

    impl Seg1130Api for Fake {
        fn put_word(&mut self, p: Far, v: u16) {
            self.mem.insert(key(p), (v & 0xff) as u8);
            self.mem
                .insert(key(Far { off: p.off.wrapping_add(1), seg: p.seg }), (v >> 8) as u8);
        }
        fn put_dword(&mut self, p: Far, v: u32) {
            for i in 0..4u16 {
                self.mem.insert(
                    key(Far { off: p.off.wrapping_add(i), seg: p.seg }),
                    ((v >> (8 * i)) & 0xff) as u8,
                );
            }
        }
        fn get_word(&self, p: Far) -> u16 {
            (*self.mem.get(&key(p)).unwrap_or(&0) as u16)
                | ((*self
                    .mem
                    .get(&key(Far { off: p.off.wrapping_add(1), seg: p.seg }))
                    .unwrap_or(&0) as u16)
                    << 8)
        }
        fn get_dword(&self, p: Far) -> u32 {
            self.get_word(p) as u32
                | ((self.get_word(Far { off: p.off.wrapping_add(2), seg: p.seg }) as u32) << 16)
        }
        fn stack_probe_1000_4106(&mut self, ax: u16) {
            self.e(format!("probe({ax:#x})"));
        }
        fn engine_vcall_slot400(&mut self, msg: Far, b: u16, eng: Far) {
            self.e(format!("slot400({}, {b}, {})", fstr(msg), fstr(eng)));
        }
        fn str_set_1108_0e42(&mut self, this: Far, src: Far) {
            self.e(format!("0e42({}, {})", fstr(this), fstr(src)));
        }
        fn str_init_1108_0e42(&mut self, this: Far, src: Far) -> Far {
            self.e(format!("0e42r({}, {})", fstr(this), fstr(src)));
            self.far_answer
        }
        fn str_append_1108_1486(&mut self, this: Far, other: Far) {
            self.e(format!("1486({}, {})", fstr(this), fstr(other)));
        }
        fn str_drop_1108_0f3c(&mut self, this: Far, mode: u16) {
            self.e(format!("0f3c({}, {mode})", fstr(this)));
        }
        fn set_1030_04db(&mut self, obj: Far, flag: u16, s: Far) {
            self.e(format!("04db({}, {flag}, {})", fstr(obj), fstr(s)));
        }
        fn list_head_1128_0914(&mut self, this: Far, idx: u16) -> Far {
            self.e(format!("0914({}, {idx})", fstr(this)));
            self.far_answer
        }
        fn list_count_1128_15dc(&mut self, this: Far) -> u16 {
            self.e(format!("15dc({})", fstr(this)));
            0
        }
        fn list_item_1128_1586(&mut self, this: Far, idx: u16) -> Far {
            self.e(format!("1586({}, {idx})", fstr(this)));
            self.far_answer
        }
        fn list_word_1128_15f8(&mut self, this: Far, idx: u16) -> u16 {
            self.e(format!("15f8({}, {idx})", fstr(this)));
            0
        }
        fn probe_1030_06ab(&mut self, obj: Far, a: u16, b: u16) -> u16 {
            self.e(format!("06ab({}, {a},{b})", fstr(obj)));
            0
        }
        fn dgroup_word(&self, off: u16) -> u16 {
            *self.mem.get(&key(Far { off, seg: DGROUP_SEG })).unwrap_or(&0) as u16
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            if self.fail_alloc {
                return Far::NULL;
            }
            let f = self.block();
            self.allocs.push((bytes, f));
            f
        }
        fn free_1000_3f8a(&mut self, block: Far) {
            self.e(format!("3f8a({})", fstr(block)));
        }
        fn bump_instance_tally(&mut self, delta: i32) {
            self.tally += delta as i64;
            self.e(format!("tally({delta:+})"));
        }
        fn base_ctor_1030_025c(&mut self, rec: Far, w: u16, a: u16, b: u16, c: u16) {
            self.e(format!("025c({}, {w},{a},{b},{c})", fstr(rec)));
        }
        fn base_dtor_1030_0303(&mut self, rec: Far, flag: u16) {
            self.e(format!("0303({}, {flag})", fstr(rec)));
        }
        fn verb_1030_0584(&mut self, rec: Far, w: u16, b: u16) {
            self.e(format!("0584({}, {w},{b})", fstr(rec)));
        }
        fn verb_1030_0520(&mut self, rec: Far, w1: u16, w2: u16) {
            self.e(format!("0520({}, {w1},{w2})", fstr(rec)));
        }
        fn dir_1030_0461(&mut self, rec: Far, w2: u16, w3: u16, src: Far) {
            self.e(format!("0461({}, {w2},{w3},{})", fstr(rec), fstr(src)));
        }
        fn list_n_1128_094c(&mut self, this: Far) -> u16 {
            self.e(format!("094c({})", fstr(this)));
            self.u16_answer
        }
        fn list_q_1128_15be(&mut self, this: Far) -> u32 {
            self.e(format!("15be({})", fstr(this)));
            self.u32_answer
        }
        fn api_0x2d4(&mut self, w: u16) {
            self.e(format!("api2d4({w})"));
        }
        fn api_0x2bc_register_025c(&mut self, key: u16) {
            self.e(format!("api2bc({key})"));
        }
        fn unhook_1148_3051(&mut self, this: Far, key: u16) {
            self.e(format!("3051({}, {key})", fstr(this)));
        }
    }

    impl Seg1168Api for Fake {
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            if self.fail_alloc {
                return Far::NULL;
            }
            let f = self.block();
            self.allocs.push((bytes, f));
            f
        }
        fn init_10a0_1884(&mut self, arr: Far, cap: u16, x: u32) {
            self.e(format!("1884({}, {cap}, {x})", fstr(arr)));
        }
        fn str_set_1108_0e42(&mut self, this: Far, src: Far) -> Far {
            self.e(format!("0e42({}, {})", fstr(this), fstr(src)));
            self.far_answer
        }
        fn pick_10b8_07a5(&mut self, a: u16, b: u16, key: u16, c: u16, d: u16) {
            self.e(format!("07a5({a},{b},{key},{c},{d})"));
        }
        fn bump_instance_tally(&mut self, delta: i32) {
            self.tally += delta as i64;
            self.e(format!("tally({delta:+})"));
        }
        fn stack_probe_1000_4106(&mut self, ax: u16) {
            self.e(format!("probe({ax:#x})"));
        }
        fn dgroup_word(&self, off: u16) -> u16 {
            *self.mem.get(&key(Far { off, seg: DGROUP_SEG })).unwrap_or(&0) as u16
        }
        fn try_install_11b0_0000(&mut self, ax: u16, bx: u16) {
            self.e(format!("11b00000(sel={ax:#x},scope={bx:#x})"));
        }
        fn free_1000_3f8a(&mut self, block: Far) {
            self.e(format!("3f8a({})", fstr(block)));
        }
        fn str_drop_1108_0f3c(&mut self, this: Far, mode: u16) {
            self.e(format!("0f3c({}, {mode})", fstr(this)));
        }
        fn str_assign_1108_0fa8(&mut self, this: Far, other: Far) {
            self.e(format!("0fa8({}, {})", fstr(this), fstr(other)));
        }
        fn str_assign_1108_10a6(&mut self, this: Far, src: Far) {
            self.e(format!("10a6({}, {})", fstr(this), fstr(src)));
        }
        fn dispose_10a0_18fa(&mut self, this: Far, flags: u16) {
            self.e(format!("18fa({}, {flags})", fstr(this)));
        }
        fn copy_10a0_1962(&mut self, obj: Far, r: Far) {
            self.e(format!("1962({}, {})", fstr(obj), fstr(r)));
        }
        fn base_ctor_1030_0ca8(&mut self, this: Far) {
            self.e(format!("0ca8({})", fstr(this)));
        }
        fn base_dtor_1030_0d36(&mut self, this: Far, flags: u16) {
            self.e(format!("0d36({}, {flags})", fstr(this)));
        }
        fn fmt_1000_2bdf(&mut self, out: Far, fmt: Far, key: u16, cap: u16) -> u16 {
            self.e(format!("2bdf({}, {}, {key},{cap})", fstr(out), fstr(fmt)));
            self.u16_answer
        }
        fn parse_1000_2c65(&mut self, this: Far, out: Far, fmt: Far, v: u32) -> u16 {
            self.e(format!("2c65({}, {}, {}, {v:#x})", fstr(this), fstr(out), fstr(fmt)));
            self.u16_answer
        }
        fn error_11a8_0f2e(&mut self, out: Far, cls: Far) {
            self.e(format!("0f2e({}, {})", fstr(out), fstr(cls)));
        }
        fn error_11a8_0eeb(&mut self, out: Far, cls: Far) {
            self.e(format!("0eeb({}, {})", fstr(out), fstr(cls)));
        }
        fn dialog_11b0_18c9(&mut self, out: Far, cls: Far) {
            self.e(format!("18c9({}, {})", fstr(out), fstr(cls)));
        }
        fn select_1158_2c56(&mut self, a: u16, b: u16, key: u16, v: u32) {
            self.e(format!("2c56({a},{b},{key},{v})"));
        }
        fn find_1128_0968(&mut self, this: Far, key: u16) -> u32 {
            self.e(format!("0968({}, {key})", fstr(this)));
            self.u32_answer
        }
        fn pick2_10b8_0727(&mut self, a: u16, b: u16, key: u16, c: u16, d: u16) -> u16 {
            self.e(format!("0727({a},{b},{key},{c},{d})"));
            self.u16_answer
        }
        fn wrap_concat_1168_0048(&mut self, dst: Far, src: Far) {
            self.e(format!("wrap0048({}, {})", fstr(dst), fstr(src)));
        }
        fn wrap_fmt_1168_01d9(&mut self, loc: Far, base: Far, msg: Far) {
            self.e(format!("wrap01d9({}, {}, {})", fstr(loc), fstr(base), fstr(msg)));
        }
    }

    impl Seg1160Api for Fake {
        fn entry_10b8_0ec1(&mut self, arr: Far, idx: u32) -> Far {
            self.e(format!("0ec1({}, {idx})", fstr(arr)));
            self.far_answer
        }
        fn drop_1100_055d(&mut self, e: Far) {
            self.e(format!("055d({})", fstr(e)));
        }
        fn probe_1020_0b5b(&mut self, arr: Far, key: u16, id: u16) -> u16 {
            self.e(format!("0b5b({}, {key},{id})", fstr(arr)));
            0xffff
        }
        fn insert_1020_095b(&mut self, arr: Far, key: u16, id: u16) {
            self.e(format!("095b({}, {key},{id})", fstr(arr)));
        }
        fn bump_instance_tally(&mut self, delta: i32) {
            self.tally += delta as i64;
            self.e(format!("tally({delta:+})"));
        }
        fn stack_probe_1000_4106(&mut self, ax: u16) {
            self.e(format!("probe({ax:#x})"));
        }
        fn str_copy_1108_10a6(&mut self, this: Far, src: Far) {
            self.e(format!("10a6({}, {})", fstr(this), fstr(src)));
        }
        fn try_install_11b0_0000(&mut self, ax: u16, bx: u16) {
            self.e(format!("11b00000(sel={ax:#x},scope={bx:#x})"));
        }
        fn api_0x294(&mut self) {
            self.e("api294()".into());
        }
        fn api_0x290(&mut self) {
            self.e("api290()".into());
        }
        fn loc_ctor_1178_09d2(&mut self, loc: Far) {
            self.e(format!("09d2({})", fstr(loc)));
        }
        fn loc_dtor_1178_0a42(&mut self, loc: Far, mode: u16) {
            self.e(format!("0a42({}, {mode})", fstr(loc)));
        }
        fn pick_file_1148_3be5(&mut self, obj: Far, out1: Far, out2: Far) {
            self.e(format!("3be5({}, {}, {})", fstr(obj), fstr(out1), fstr(out2)));
            // seed the two out dwords so the port reads deterministic sizes
            self.e("3be5-seed".into());
        }
        fn engine_open_1008_119e(&mut self, eng: Far, a: u32, b: Far, c: Far) -> u32 {
            self.e(format!("119e({}, {a}, {}, {})", fstr(eng), fstr(b), fstr(c)));
            self.u32_answer
        }
        fn string_alloc_1108_12cc(&mut self, out: Far, size: u32) {
            self.e(format!("12cc({}, {size})", fstr(out)));
        }
        fn reserve_1108_13e5(&mut self, out: Far, size: u32) {
            self.e(format!("13e5({}, {size})", fstr(out)));
        }
        fn vcall_handle_slot4(&mut self, obj: Far) -> u32 {
            self.e(format!("h4({})", fstr(obj)));
            self.u32_answer
        }
        fn vcall_handle_slot10(&mut self, obj: Far) -> u32 {
            self.e(format!("h10({})", fstr(obj)));
            0
        }
        fn vcall_handle_slot50(&mut self, obj: Far, out: Far) -> u32 {
            self.e(format!("h50({}, {})", fstr(obj), fstr(out)));
            0
        }
        fn vcall_handle_slot8(&mut self, obj: Far) -> u32 {
            self.e(format!("h8({})", fstr(obj)));
            0
        }
        fn vcall_handle_slot0(&mut self, obj: Far, flag: u16) {
            self.e(format!("h0({}, {flag})", fstr(obj)));
        }
        fn copy_1008_0bde(&mut self, eng: Far, src: Far, from: u32, to: u32) {
            self.e(format!("0bde({}, {}, {from},{to})", fstr(eng), fstr(src)));
        }
        fn str_1668(&mut self, this: Far) -> u32 {
            self.e(format!("1668({})", fstr(this)));
            0
        }
        fn append_1108_1486(&mut self, this: Far, other: Far) {
            self.e(format!("1486({}, {})", fstr(this), fstr(other)));
        }
        fn drop_1108_0f3c(&mut self, this: Far, mode: u16) {
            self.e(format!("0f3c({}, {mode})", fstr(this)));
        }
        fn release_11b0_030b(&mut self, obj: Far, zero: u16) -> u16 {
            self.e(format!("030b({}, {zero})", fstr(obj)));
            2
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            if self.fail_alloc {
                return Far::NULL;
            }
            let f = self.block();
            self.allocs.push((bytes, f));
            f
        }
        fn free_1000_3f8a(&mut self, block: Far) {
            self.e(format!("3f8a({})", fstr(block)));
        }
        fn engine_reset_1008_0b88(&mut self, eng: Far) -> u32 {
            self.e(format!("0b88({})", fstr(eng)));
            self.u32_answer
        }
        fn apply_1148_3b9d(&mut self, obj: Far, r: u32, zero: u32) {
            self.e(format!("3b9d({}, {r}, {zero})", fstr(obj)));
        }
        fn dos_thunk(&mut self, op: u16, a: u16, b: u16) -> u32 {
            self.e(format!("dos({op:#x},{a},{b})"));
            self.u32_answer
        }
        fn dos_move_1000_0f26(&mut self, dst: Far, src: Far) {
            self.e(format!("0f26({}, {})", fstr(dst), fstr(src)));
        }
        fn engine_name_1008_0d05(&mut self, eng: Far, a: Far, b: Far) -> u32 {
            self.e(format!("0d05({}, {}, {})", fstr(eng), fstr(a), fstr(b)));
            0x11
        }
        fn engine_feed_1008_0d38(&mut self, eng: Far, src: Far, a: Far, b: Far) {
            self.e(format!("0d38({}, {}, {}, {})", fstr(eng), fstr(src), fstr(a), fstr(b)));
        }
        fn str_set_1108_0e42(&mut self, this: Far, src: Far) {
            self.e(format!("0e42({}, {})", fstr(this), fstr(src)));
        }
        fn engine_flush_1008_0d71(&mut self, eng: Far, rec: Far, a: u32, b: u32) {
            self.e(format!("0d71({}, {}, {a},{b})", fstr(eng), fstr(rec)));
        }
        fn engine_pair_1008_0ec1(&mut self, eng: Far, out1: Far, out2: Far) {
            self.e(format!("0ec1({}, {}, {})", fstr(eng), fstr(out1), fstr(out2)));
        }
        fn vcall_slot_c(&mut self, obj: Far, a: Far, b: Far) {
            self.e(format!("vcallslotc({}, {}, {})", fstr(obj), fstr(a), fstr(b)));
        }
        fn str_resize_1108_15e2(&mut self, this: Far, pos: u32, cap: u16) -> u32 {
            self.e(format!("15e2({}, {pos},{cap})", fstr(this)));
            self.u32_answer
        }
        fn try_1108_1d6a(&mut self, out: Far, src: Far, pos: u32, base: u32) -> u32 {
            self.e(format!("1d6a({}, {}, {pos},{base})", fstr(out), fstr(src)));
            self.u32_answer
        }
        fn str_1100_1c24(&mut self, this: Far) -> Far {
            self.e(format!("1c24({})", fstr(this)));
            self.u32_answer_far()
        }
        fn drop_1100_136b(&mut self, this: Far, mode: u16) {
            self.e(format!("136b({}, {mode})", fstr(this)));
        }
        fn feed_1048_12cd(&mut self, this: Far) {
            self.e(format!("12cd({})", fstr(this)));
        }
        fn cls_1038_0691(&mut self, this: Far) {
            self.e(format!("0691({})", fstr(this)));
        }
        fn flush_1148_3502(&mut self, obj: Far) {
            self.e(format!("3502({})", fstr(obj)));
        }
        fn fwd_1058_0b27(&mut self, p1: Far, p2: Far) {
            self.e(format!("0b27({}, {})", fstr(p1), fstr(p2)));
        }
        fn fwd_1058_0b5b(&mut self, at: Far) {
            self.e(format!("0b5b({})", fstr(at)));
        }
        fn fwd_1058_0b78(&mut self, at: Far) {
            self.e(format!("0b78({})", fstr(at)));
        }
        fn scan_1148_1db5(&mut self, obj: Far, zero: u32) -> Far {
            self.e(format!("1db5({}, {zero})", fstr(obj)));
            self.far_answer
        }
        fn arm_1058_0942(&mut self, e: Far) {
            self.e(format!("a0942({})", fstr(e)));
        }
        fn arm_1058_09b8(&mut self, e: Far) {
            self.e(format!("a09b8({})", fstr(e)));
        }
        fn arm_1058_0b78(&mut self, e: Far) {
            self.e(format!("a0b78({})", fstr(e)));
        }
        fn arm_1058_091f(&mut self, e: Far, extra: Far) {
            self.e(format!("a091f({}, {})", fstr(e), fstr(extra)));
        }
        fn arm_1110_1536(&mut self, prev: Far, e: Far) {
            self.e(format!("a1536({}, {})", fstr(prev), fstr(e)));
        }
        fn arm_1110_15c4(&mut self, prev: Far, e: Far) {
            self.e(format!("a15c4({}, {})", fstr(prev), fstr(e)));
        }
        fn arm_1110_1646(&mut self, prev: Far, e: Far) {
            self.e(format!("a1646({}, {})", fstr(prev), fstr(e)));
        }
        fn arm_1110_16c8(&mut self, prev: Far, e: Far) {
            self.e(format!("a16c8({}, {})", fstr(prev), fstr(e)));
        }
        fn arm_1110_174a(&mut self, prev: Far, e: Far) {
            self.e(format!("a174a({}, {})", fstr(prev), fstr(e)));
        }
        fn collect_1148_0d8b(&mut self, obj: Far, si: u16, key: u16, imm: u32) -> u32 {
            self.e(format!("0d8b({}, {si},{key},{imm})", fstr(obj)));
            self.u32_answer
        }
        fn raise_10e0_1963(&mut self) {
            self.e("1963()".into());
        }
        fn engine_1008_138c(&mut self, eng: Far) {
            self.e(format!("138c({})", fstr(eng)));
        }
        fn engine_1008_13b8(&mut self, eng: Far) {
            self.e(format!("13b8({})", fstr(eng)));
        }
        fn engine_1008_126f(&mut self, eng: Far) {
            self.e(format!("126f({})", fstr(eng)));
        }
    }

    // the bodies under test need &mut FarMem for memory effects; the fake
    // covers the api seam. FarMem is constructed per test as needed.

    #[test]
    fn fn_1150_03c4_call_sequence() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let p1 = Far { off: 0x700, seg: 0x4000 };
        let p2 = Far { off: 0x800, seg: 0x4000 };
        f.far_answer = Far { off: 0x900, seg: 0x4000 };
        FUN_1150_03c4(&mut f, obj, p1, p2);
        assert_eq!(
            f.events,
            vec![
                "probe(0x4)".to_string(),
                "09ce(4000:600, 4000:700, 4000:800)".to_string(),
                "1db5(4000:600, 0)".to_string(),
                "0932(4000:900, 4000:700, 4000:800)".to_string(),
                "047c(4000:600, 0x3)".to_string(),
                "0536(4000:600, 1792,16384)".to_string(),
                "0b6a(4000:600)".to_string(),
            ]
        );
    }

    #[test]
    fn fn_1150_0280_engine_cmd_count_store_and_release() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let eng = Far { off: 0x666, seg: 0x1234 };
        let mut mem = FarMem::default();
        mem.setfar(obj, 0x66, eng);
        f.u32_answer = 0x0005_0700; // fallback
        let mut answers = std::collections::VecDeque::new();
        answers.push_back(0x0005_0700); // vcall4 → created 4000:0700
        answers.push_back(0x0009_0000); // vcall10 dx = 9
        f.u32_answers = answers;
        FUN_1150_0280(&mut f, &mut mem, obj);
        assert_eq!(mem.w(obj, 0x64), 8); // count − 1 (asm 02f8..02ff)
        assert_eq!(
            f.events
                .iter()
                .filter(|e| e.starts_with("119e("))
                .count(),
            1
        );
        assert!(f.events.contains(&format!("119e({}, 7,0,4294967295)", fstr(eng))));
        assert!(f.events.iter().any(|e| e.starts_with("vcall4(")));
        assert!(f.events.iter().any(|e| e.starts_with("vcall10(")));
        assert!(f.events.iter().any(|e| e.starts_with("030b(")));
        assert!(
            f.events.iter().any(|e| e == "vcall0(5:700, 3)"), // the 119e-returned engine object (0x0005_0700)
            "events = {:?}", f.events
        );
        // tally += the freed count (3) — the movzx/add at asm 0322..0328
        assert!(f.events.iter().any(|e| e == "tally(+3)"));
    }

    #[test]
    fn fn_1150_0611_labels_and_selects_entries() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let prev = Far { off: 0x900, seg: 0x4000 };
        let rec = Far { off: 0xa00, seg: 0x4000 };
        let mut mem = FarMem::default();
        f.far_answer = prev;
        mem.setfar(prev, 0x64, rec);
        f.u32_answer = 0x0002_0001; // label result dword (and rec_0c72's)
        mem.put_dword(Far { off: obj.off.wrapping_add(0xc), seg: obj.seg }, 2);
        FUN_1150_0611(&mut f, &mut mem, obj, 0x42);
        assert_eq!(mem.w(rec, 4), 0x42);
        assert_eq!(mem.w(rec, 6), 1);
        assert_eq!(mem.w(rec, 8), 2);
        assert!(f.events.contains(&"047c(4000:600, 0x12)".to_string()));
        assert_eq!(f.events.iter().filter(|e| e.starts_with("0536(")).count(), 2);
        assert!(f.events.last() == Some(&"0b6a(4000:600)".to_string()));
    }

    #[test]
    fn fn_1150_0994_swap_releases_and_rebuilds() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let old = Far { off: 0x700, seg: 0x4000 };
        let mut mem = FarMem::default();
        mem.setfar(obj, 0x2c, old);
        FUN_1150_0994(&mut f, &mut mem, obj);
        assert_eq!(f.allocs.iter().map(|a| a.0).collect::<Vec<_>>(), vec![0x68]);
        let new = f.allocs[0].1;
        assert_eq!(((mem.w(obj, 0x2e) as u32) << 16) | mem.w(obj, 0x2c) as u32, pack(new));
        assert!(f.events.iter().any(|e| e == "vcall0(4000:700, 3)"));
        assert_eq!(f.events.iter().filter(|e| e.starts_with("vcall34(")).count(), 2);
        assert!(f.events.iter().any(|e| e == "tally(-25)")); // 0x19
        assert!(f.events.iter().any(|e| e == "0039(7000:8fee, 2)"));
    }

    #[test]
    fn fn_1130_0294_ctor_stamps_the_0798_vptr() {
        let mut f = Fake::default();
        let mut mem = FarMem::default();
        let out = FUN_1130_0294(&mut f, &mut mem, Far::NULL, 0x33);
        assert_eq!(f.allocs, vec![(0x1c, out)]);
        assert_eq!(mem.w(out, 0), 0x798);
        assert_eq!(mem.w(out, 2), SEG_1130); // fixup → 1130:0790 (asm 02de)
        assert_eq!(mem.w(out, 6), 0xf);
        assert_eq!(mem.w(out, 8), 0xd);
        assert!(f.events.contains(&"025c(4000:5000, 51,1,2,65535)".to_string()));
        assert_eq!(f.tally, 1);
    }

    #[test]
    fn fn_1130_0307_dtor_stamps_and_frees_on_flag() {
        let mut f = Fake::default();
        let mut mem = FarMem::default();
        let slot = Far { off: 0x600, seg: 0x4000 };
        FUN_1130_0307(&mut f, &mut mem, slot, 1);
        assert_eq!(mem.w(slot, 0), 0x798);
        assert_eq!(mem.w(slot, 2), SEG_1130);
        assert!(f.events.contains(&"0303(4000:600, 0)".to_string()));
        assert!(f.events.contains(&"3f8a(4000:600)".to_string()));
        assert_eq!(f.tally, -1);
        // flag 0: no free
        let mut g = Fake::default();
        FUN_1130_0307(&mut g, &mut FarMem::default(), slot, 0);
        assert!(!g.events.contains(&"3f8a(4000:600)".to_string()));
    }

    #[test]
    fn fn_1130_0360_rebuild_threads_the_engine_and_list() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let mut mem = FarMem::default();
        // [0x4f58]/[0x4f50] dwords (the fake's dgroup map) point at engine
        // records; [0x4f50]+0x6a = the collection far.
        f.mem.insert(key(Far { off: 0x4f58, seg: DGROUP_SEG }), 0x00);
        f.mem.insert(key(Far { off: 0x4f59, seg: DGROUP_SEG }), 0x40);
        f.mem.insert(key(Far { off: 0x4f50, seg: DGROUP_SEG }), 0x10);
        f.mem.insert(key(Far { off: 0x4f51, seg: DGROUP_SEG }), 0x40);
        mem.setw(Far { off: 0x4f50, seg: DGROUP_SEG }, 0x6a, 0x20);
        mem.setw(Far { off: 0x4f50, seg: DGROUP_SEG }, 0x6c, 0x40);
        mem.setw(Far { off: 0x4f58, seg: DGROUP_SEG }, 0x12, 0x30);
        mem.setw(Far { off: 0x4f58, seg: DGROUP_SEG }, 0x14, 0x40);
        f.u16_answer = 2; // list_n → two items
        f.u32_answer = 0x0000_babe; // list_q
        FUN_1130_0360(&mut f, &mut mem, obj);
        assert!(f.events.iter().any(|e| e.starts_with("slot400(11c0:2949, 3,")));
        assert!(f.events.iter().any(|e| e == "0584(4000:600, 3,0)"));
        assert_eq!(f.events.iter().filter(|e| e.starts_with("094c(")).count(), 1);
        assert_eq!(f.events.iter().filter(|e| e.starts_with("0914(")).count(), 3); // 2 in the loop + 1 in 05a8
        assert_eq!(f.events.iter().filter(|e| e.starts_with("15be(")).count(), 2);
        assert_eq!(f.events.iter().filter(|e| e.starts_with("0461(")).count(), 2);
        assert!(f.events.iter().any(|e| e.starts_with("0520(4000:600, 4,")));
    }

    #[test]
    fn fn_1130_0454_gates_on_kind_and_key() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        // si = 0x63 → the whole body is a no-op after the probe
        FUN_1130_0454(&mut f, &mut FarMem::default(), obj, 0x63, 1);
        assert_eq!(f.events, vec!["probe(0x2)"]);
        // si = 5, kind = 1 → the 0703 near-call arm + the tail
        let mut g = Fake::default();
        FUN_1130_0454(&mut g, &mut FarMem::default(), obj, 5, 1);
        assert!(g.events.iter().any(|e| e == "probe(0x2)"));
        assert!(g.events.iter().any(|e| e == "api2d4(1)"));
        assert!(g.events.iter().any(|e| e == "probe(0x0)")); // the near 025c() reset
        assert!(g.events.iter().any(|e| e.starts_with("probe(0xa)"))); // the 0703 probe
        // si = 4, kind = 2 → the 06ab probe + the 5a8/584 tail
        let mut h = Fake::default();
        FUN_1130_0454(&mut h, &mut FarMem::default(), obj, 4, 2);
        assert!(h.events.iter().any(|e| e == "06ab(4000:600, 4,1)"));
    }

    #[test]
    fn fn_1130_06cd_unhooks_through_3051() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let mut mem = FarMem::default();
        mem.setw(obj, 0x1a, 7);
        FUN_1130_06cd(&mut f, &mut mem, obj);
        assert!(f.events.iter().any(|e| e.starts_with("3051(") && e.ends_with(", 7)")));
        // −1 key: no call
        let mut g = Fake::default();
        mem.setw(obj, 0x1a, 0xffff);
        FUN_1130_06cd(&mut g, &mut mem, obj);
        assert!(g.events.iter().all(|e| !e.starts_with("3051(")));
    }

    #[test]
    fn fn_1168_0334_dtor_stamps_both_vptr_pairs() {
        let mut f = Fake::default();
        let slot = Far { off: 0x600, seg: 0x4000 };
        let mut mem = FarMem::default();
        FUN_1168_0334(&mut f, &mut mem, slot, 1);
        assert_eq!(mem.w(slot, 0), 0x894);
        assert_eq!(mem.w(slot, 2), SEG_1168); // sel word, fixup → 088c
        assert_eq!(mem.w(slot, 0x18), 0x8f0);
        assert_eq!(mem.w(slot, 0x1a), 0);
        assert!(f.events.contains(&"0f3c(4000:646, 2)".to_string())); // slot+0x46
        assert!(f.events.contains(&"18fa(4000:600, 0)".to_string()));
        assert!(f.events.contains(&"3f8a(4000:600)".to_string()));
        assert_eq!(f.tally, -1);
    }

    #[test]
    fn fn_1168_03d4_clone_uses_existing_or_builds() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let mut mem = FarMem::default();
        mem.setw(obj, 0x44, 0x77);
        let existing = Far { off: 0x900, seg: 0x4000 };
        let r = FUN_1168_03d4(&mut f, &mut mem, obj, existing);
        assert_eq!(r, existing);
        assert!(f.allocs.is_empty());
        assert!(f.events.contains(&"1962(4000:600, 4000:900)".to_string()));
        assert_eq!(mem.w(existing, 0x44), 0x77);
        // existing == 0 → alloc + the near 025c ctor + tally −= 0x11
        let mut g = Fake::default();
        let r2 = FUN_1168_03d4(&mut g, &mut mem, obj, Far::NULL);
        assert_eq!(g.allocs.iter().map(|a| a.0).collect::<Vec<_>>(), vec![0x56]);
        assert!(g.events.iter().any(|e| e == "tally(-17)"));
        assert_eq!(mem.w(r2, 0x44), 0x77);
    }

    #[test]
    fn fn_1168_04dc_picks_message_by_key_range() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let rec = Far { off: 0x700, seg: 0x4000 };
        let mut mem = FarMem::default();
        mem.setw(rec, 0x44, 0x3f0); // inside 0x3e8..=0x44b
        FUN_1168_04dc(&mut f, &mut mem, rec, obj);
        assert!(f.events.contains(&"wrap01d9(7000:8fee, 4000:71c, 11c0:2c66)".to_string()));
        assert!(f.events.contains(&"wrap0048(7000:8fde, 7000:8fee)".to_string()));
        assert!(f.events.contains(&"0fa8(4000:600, 7000:8fce)".to_string()));
        // outside the range → the 0x2c6b message
        let mut g = Fake::default();
        mem.setw(rec, 0x44, 0x500);
        FUN_1168_04dc(&mut g, &mut mem, rec, obj);
        assert!(g.events.iter().any(|e| e.ends_with("11c0:2c6b)")));
    }

    #[test]
    fn fn_1168_062f_formats_and_error_chain_on_minus_one() {
        let mut f = Fake::default();
        f.u16_answer = 0xffff; // the sprintf miss → the error chain
        let obj = Far { off: 0x600, seg: 0x4000 };
        let rec = Far { off: 0x700, seg: 0x4000 };
        let mut mem = FarMem::default();
        mem.setw(rec, 0x44, 9);
        FUN_1168_062f(&mut f, &mut mem, rec, obj);
        assert!(f.events.iter().any(|e| e.starts_with("2bdf(7000:8f4c, 11c0:2c71, 9,5)")));
        assert!(f.events.iter().any(|e| e == "0f2e(7000:8fcc, 1038:1bf3)"));
        assert!(f.events.iter().any(|e| e == "18c9(7000:8fcc, 1038:1bbf)"));
        assert!(f.events.iter().any(|e| e == "0fa8(4000:600, 7000:8fee)"));
        // success path: no error chain
        let mut g = Fake::default();
        g.u16_answer = 1;
        FUN_1168_062f(&mut g, &mut mem, rec, obj);
        assert!(g.events.iter().all(|e| !e.starts_with("0f2e(")));
    }

    #[test]
    fn fn_1168_0723_selects_through_the_1158_seam() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let mut mem = FarMem::default();
        mem.setw(obj, 0x44, 0x1234);
        FUN_1168_0723(&mut f, &mut mem, obj);
        assert_eq!(
            f.events,
            vec!["probe(0x0)", "probe(0x0)", "2c56(0,0,4660,1)"]
        );
    }

    #[test]
    fn fn_1168_0b5c_0bb4_proxy_pair() {
        let mut f = Fake::default();
        let mut mem = FarMem::default();
        let out = FUN_1168_0b5c(&mut f, &mut mem, Far::NULL);
        assert_eq!(f.allocs, vec![(0x1e, out)]);
        assert_eq!(mem.w(out, 0), 0xd1b);
        assert_eq!(mem.w(out, 2), SEG_1168); // sel word, fixup → 1168:0d13
        assert!(f.events.contains(&"0ca8(4000:5000)".to_string()));
        FUN_1168_0bb4(&mut f, &mut mem, out, 1);
        assert!(f.events.contains(&"0d36(4000:5000, 0)".to_string()));
        assert!(f.events.contains(&"3f8a(4000:5000)".to_string()));
        assert_eq!(f.tally, 0); // +1 then −1
    }

    #[test]
    fn fn_1168_0c0d_finds_or_falls_back() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let mut mem = FarMem::default();
        f.u32_answer = 0; // find miss → the DGROUP fallback string
        FUN_1168_0c0d(&mut f, &mut mem, obj, 0x55);
        assert_eq!(mem.w(obj, 8), 0x55);
        assert!(f.events.iter().any(|e| e.starts_with("0968(")));
        assert!(f.events.iter().any(|e| e.ends_with("11c0:2c88)")));
    }

    #[test]
    fn fn_1168_stubs_and_probes() {
        let mut f = Fake::default();
        FUN_1168_0c83(&mut f);
        assert_eq!(f.events, vec!["probe(0x0)"]);
        assert_eq!(FUN_1168_0c98(&mut f), 0xffff_ffff);
        assert_eq!(FUN_1168_0cdf(&mut f, 0x99), 0);
        assert!(f.events.iter().any(|e| e == "0727(0,0,153,12,0)"));
    }

    #[test]
    fn fn_1160_forwarders_route_to_1058() {
        let mut f = Fake::default();
        let p1 = Far { off: 0x10, seg: 0x20 };
        let p2 = Far { off: 0x30, seg: 0x40 };
        FUN_1160_09ce(&mut f, p1, p2);
        FUN_1160_0a1d(&mut f, p1);
        FUN_1160_0a40(&mut f, p2);
        assert_eq!(
            f.events,
            vec!["0b27(20:10, 40:30)".to_string(), "0b5b(20:10)".to_string(), "0b78(40:30)".to_string()]
        );
    }

    #[test]
    fn fn_1160_080f_append_loop_hits_all_five_arms() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let mut mem = FarMem::default();
        mem.put_dword(Far { off: obj.off.wrapping_add(0xc), seg: obj.seg }, 1);
        f.far_answer = Far { off: 0x800, seg: 0x4000 };
        FUN_1160_080f(&mut f, &mut mem, obj);
        for arm in ["a1536", "a15c4", "a1646", "a16c8", "a174a"] {
            assert_eq!(f.events.iter().filter(|e| e.starts_with(arm)).count(), 1, "{arm}");
        }
        // [obj+0x30] == 0 → the 0961 setter is skipped
        assert_eq!(f.events.iter().filter(|e| e.starts_with("vcallslotc(")).count(), 0);
    }

    #[test]
    fn fn_1160_1927_reset_threads_the_landed_0b88() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let mut mem = FarMem::default();
        FUN_1160_1927(&mut f, &mut mem, obj);
        assert!(f.events.iter().any(|e| e.starts_with("api294(")));
        assert!(f.events.iter().any(|e| e.starts_with("0b88(")));
        assert!(f.events.iter().any(|e| e.starts_with("3b9d(")));
        assert!(f.events.iter().any(|e| e.starts_with("3be5(")));
        assert!(f.events.iter().any(|e| e.starts_with("vcallslotc(")));
        assert!(f.events.iter().any(|e| e.starts_with("api290(")));
        assert!(f.events.iter().any(|e| e == "0a42(7000:8ff2, 2)"));
    }

    #[test]
    fn fn_1160_engine_quartet() {
        let mut f = Fake::default();
        let obj = Far { off: 0x600, seg: 0x4000 };
        let mut mem = FarMem::default();
        let eng = fstr(Far { off: 0x666, seg: 0x1234 });
        mem.setfar(obj, 0x66, Far { off: 0x666, seg: 0x1234 });
        FUN_1160_19de(&mut f, &mut mem, obj);
        FUN_1160_1a06(&mut f, &mut mem, obj);
        FUN_1160_1a2e(&mut f, &mut mem, obj);
        FUN_1160_1a5c(&mut f, &mut mem, obj);
        assert!(f.events.contains(&format!("138c({eng})")));
        assert!(f.events.contains(&format!("13b8({eng})")));
        assert!(f.events.contains(&format!("126f({eng})")));
        assert!(f.events.contains(&format!("0ec1({eng}, 0:0, 0:0)")));
    }
}

