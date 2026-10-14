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
// MAIN16 cite 0x1150. Defined seven (0362/045b/04ed/057f/071a/07bc/091e);
// the 0x045b/0x04ed pair is landed-cited elsewhere; the 0x0e19+ tail is
// Ghidra-unemitted. All four ported bodies read their args through
// [bp+6..]; [bp+6/8] travel together as the record far in every callee.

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
    /// `push flag:0; lcall 1160:047c` (asm 0x0782..0x0790 / 0x0894..0x08a2).
    fn merge_1160_047c(&mut self, obj: Far, val: u32);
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
    mem.put_dword(slot, 4, a); // asm 1816..181d
    mem.put_dword(slot, 8, b); // asm 1822..1829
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
    mem.put_dword(slot, 8, pack(buf)); // asm 1b92..1b9f (+8/+0xa)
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
// MAIN16 cite 0x1168. Defined three. The record: +0 tag 0x894, +2
// selector, +0x18 tag 0x8f0 (second vptr pair), +0x1a selector, +0x44
// key word, +0x46 the 1108 string. The 072d/0761/0786+ neighbors (0cb3
// wrappers and 0x56-byte ctor twins) are Ghidra-unemitted: classified.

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
    let _r_placeholder = 0u16; // (0cb3 returns void; the local feeds the far walk)
    // asm 0304..030b: far2 = [local2]; src = [far2+8]. local2's base is
    // the 0cb3 result — the raw body reads it from the stack residue; the
    // modeled 0cb3 (void) leaves the residue 0 → far2 = [0:0] walk is
    // modeled through the api event below.
    let src = api.pick_residue_10b8_07a5(); // see trait note
    let at46b = Far { off: slot.off.wrapping_add(0x46), seg: slot.seg };
    api.str_copy_1108_10a6(at46b, src); // asm 0304..031e
    api.bump_instance_tally(1); // asm 0321..0326
    slot // asm 0327..0333
}

// ===========================================================================
// SECTION seg-1160 — character-set class (DGROUP-load prologues)
// ===========================================================================
//
// MAIN16 cite 0x1160. Defined six (025c/02ca/0389/047c/0536/0961).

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
