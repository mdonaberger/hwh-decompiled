//! hwh-host::hh16_10f8 — HH16.EXE + UNLOCK.EXE seg-10f8 (NE table entry
//! 34 / 36): the roster engine (grow-by-value dword rosters on seg-10a8
//! handles), the roster dispose, the nearest-free-slot finder, the
//! 256-entry LUT inverter and slot reorderer, the 49-entry animation
//! record/far-handler table builder, and the image-free wrapper.
//!
//! # Provenance (both binaries, ported once citing both)
//!
//! HH16 seg = NE table entry 34, file `0x5b800`, len `0x18ab` (the
//! decomp's own annotation `Segment: 32 / Offset: 0005b800 / Length:
//! 18ab` in hh16_raw.c:34495-34508; dis_ne law: `--base 3`, cite 10f8 =
//! `0x1000 + 8*(34−1)`). UNLOCK seg = NE table entry 36, file
//! `0x59a00`, len `0x18ab` (annotation `Offset: 00059a00` in
//! unlock_raw.c:34288-34301; `--base 5`, row 36 = `0x1000 + 8*35`).
//! Same length in both binaries.
//!
//! The two segments are **byte-identical on every decomp-defined body**:
//! the full-segment raw diff is 76 bytes, all of them DGROUP immediate
//! words inside bodies this module does NOT port — `048c`'s two string
//! words (asm 0x4b6/0x4c3, HH 0x31f6/0x2f32 vs UN 0x2ae2/0x281e, twin
//! −0x714) and the unemitted 0x6d7-0x92d band (−0x714) plus the
//! 0x1527/0x152b pair (−0x70c). Every body below is raw-byte identical
//! between the binaries, so all cites are shared offsets.
//!
//! # Fixup law (262 records in each binary, identical streams)
//!
//! `word count` after the segment data, then `<BBHHH>` records
//! {kind, tf, src, tseg, toff}; target cite = `0x1000 + 8*(t1−1)`
//! (HH16 physical = fixup row here: 10f8 is entry 34 with t1=34 in its
//! own records' targets tseg=32 → cite 10f8; UNLOCK physical row =
//! t1 + 4). Per this segment's bytes: kind 3 = far call/pointer, src =
//! call address + 1 (the `9a` offset operand); kind 5 = a 16-bit
//! immediate OFFSET word at src (patched to `toff`); kind 2 = a 16-bit
//! immediate SELECTOR word at src (patched to the tseg runtime
//! selector; `toff` is a linker-carried dummy — every kind-2 record
//! into this segment carries toff=0x94a), tf=4 on the vtable/self
//! variants. The only binary deltas are call targets inside the
//! unemitted region (10b0:0c3b↔0c32 @0x7e9; 10f0:501b↔4f2b @0x0bae,
//! 31ed↔315a @0x0b7f, 6b4e↔6a5e @0x0829, 6b6f↔6a7f @0x094a/0x0a14/
//! 0x0ab3) — none inside a ported body.
//!
//! # Census — decomp-defined FUN_10f8_* bodies (14 in each binary,
//! same ids in both: hh16_raw.c:34491-34949 / unlock_raw.c:34284-34742)
//!
//! * SKIPPED, already referenced in-repo (6): `FUN_10f8_02b6` (roster
//!   free — seam `Seg1018Host::roster_02b6`,
//!   hh16_1020_1018.rs:400-402), `FUN_10f8_035c`/`FUN_10f8_05e4`/
//!   `FUN_10f8_0695` (palette-slot pack/activate/reorder —
//!   hh16_1098.rs:293-297 cites + the palette.rs:11-72 law),
//!   `FUN_10f8_0371` (color Manhattan distance — palette.rs:64 +
//!   player.rs:511 nearest-match law), `FUN_10f8_048c` (palette-slot
//!   swap — palette.rs:40).
//! * PORTED here (8, from decomp + raw asm): `FUN_10f8_0000 FUN_10f8_0021
//!   FUN_10f8_0324 FUN_10f8_03f4 FUN_10f8_0521 FUN_10f8_0553
//!   FUN_10f8_1555 FUN_10f8_1888`. (`03f4` is missing from the wave's
//!   /tmp/defs_hh16.txt census file — the decomp defines it at
//!   hh16_raw.c:34633 / unlock_raw.c:34426 and nothing in-tree
//!   referenced it, so it is an eighth uncovered body, ported here.)
//!
//! # Census — Ghidra-unemitted bodies (54 prologue starts, classified
//! from raw asm, NOT ported here — no decomp body; 68 total prologues
//! per binary, byte-identical lists)
//!
//! * Roster trio inside the 0021-02b6 decomp gap (the roster family's
//!   working set, all reachable through the same cell/block layout as
//!   [`roster_new_0021`]): `0088` (find by value: walk `count` entries,
//!   entry `i` dword at block+4i+4 == arg → i, else 0xffff), `00f1`
//!   (append: find; if absent and count==capacity → di=capacity+0xa,
//!   resize via 10a8:03b1(cell, 0000(di)), error-gate via 1120:0284,
//!   capacity=di, zero the first new entry, 0xffff sentinel at entry
//!   di; then entries[count]=value, count++), `01ec` (remove by value:
//!   find, zero entry, shift the tail down, count−−).
//! * The 0x06be-0x1554 dispatch region (51 starts): `06be 07bf 08f5`
//!   (install/refresh pair + the callback-table body at 08f5 whose
//!   far-word stores target 10f8:094a/0958/0a14/0a22/0ab3/0ac1 and
//!   10f0:6b6f) and the 48 handler bodies `096e 0a38 0ad7 0b64 0b8a
//!   0bba 0be8 0c16 0c4a 0c7f 0cc7 0d01 0dbb 0df7 0e32 0e6e 0ea6 0eee
//!   0f26 0f61 0f98 0fc3 0ff3 1031 1063 109f 10d6 110a 113e 1172 11a8
//!   11d6 1207 123b 1269 129d 12d1 1316 1359 1389 13bb 13ed 141f 1451
//!   1481 14ab 14dd 150d` — exactly the 48 offsets
//!   [`anim_record_table_1555`] stores into the table (each entry's
//!   kind-5/kind-2 fixup pair patches its handler offset + the 10f8
//!   selector). All addressed by exact range in this census; a
//!   follow-up wave ports them from asm.
//!
//! # Laws (asm wins; the decomp renders are Ghidra artifacts)
//!
//! * Every body opens `mov ax,ss; nop; inc bp; push bp; mov bp,sp;
//!   push ds; mov ds,ax` + the `FUN_1000_41cb` `__stkchk` prologue
//!   (fixup t1=1 → 1000:41cb) with the Borland trace-tag pushes Ghidra
//!   folds into its args (`s_AnimateIdle…_1150_114b+5`, `unaff_BP+1`)
//!   — dropped everywhere per the hh16_10a8.rs/hh16_10d0.rs law.
//! * Roster cell/block layout (0021 + the unemitted trio): the arg is
//!   a FAR TO A CELL; `les bx,[bp+6]; les bx,es:[bx]` double-derefs to
//!   the block. Block: +0 count word, +2 capacity word, entries at
//!   +4, 4-byte stride, entry value = dword.
//! * `FUN_10f8_1555`'s table: 49 far entries, 0xc4 bytes on a
//!   seg-10a8 handle. Entry i (0..47) = {OFFS[i], SEL_10F8}; entry 48
//!   = {0x6b, SEL_1090}. The file bytes store 0xffff in every word
//!   (asm `26 c7 47 xx ff ff` / `26 c7 07 ff ff`); the kind-5 records
//!   patch the offset words to the handler offsets and the kind-2
//!   (tf=4 for the 1090 pair) patch the selector words to the runtime
//!   selectors — the decomp's `s_No_room_for_animation_record…+0xc`
//!   odd-word renders are Ghidra folding the loaded selector 0x10f8
//!   into a DGROUP string address (0x10ec+0xc). Raw immediates win.
//! * `FUN_10f8_03f4`'s signed compares: the count clamp (`cmp di,0x100;
//!   jl`) and the loop bound (`cmp si,di; jl`) and the distance gate
//!   (`jge` after `cwde`) are all SIGNED 16/32-bit.
//! * `FUN_10f8_0553`'s 0x600-byte ss local (`mov ax,0x600` stkchk
//!   reservation, `lea dx,[bp-0x602]`) is a host-owned frame cell.
//! * Ghidra's `undefined2` renders on far returns carry the low word
//!   only; `FUN_10f8_03f4`'s `uVar6`/`FUN_10f8_1555`'s handle return
//!   dx:ax as modeled below.
//!
//! **Status: unwired infrastructure** — zero render delta (nothing
//! outside this module's tests consumes it).

use crate::maint::Far;

/// Runtime selector of the seg-10f8 NE entry (cite label; the value the
/// kind-2 tf=4 fixups store into the 1555 table's odd words at load).
pub const SEL_10F8: u16 = 0x10f8;

/// Runtime selector of the seg-1090 NE entry (cite label; the 1555
/// table's 49th entry dispatches into 1090:0x6b).
pub const SEL_1090: u16 = 0x1090;

/// The 48 handler offsets [`anim_record_table_1555`] stores as entries
/// 0..47 (raw asm order; each is a kind-5 fixup `toff` into this
/// segment, byte-identical in both binaries).
pub const ANIM_HANDLERS: [u16; 48] = [
    0x096e, 0x0a38, 0x0ad7, 0x0b64, 0x0b8a, 0x0bba, 0x0be8, 0x0c16, 0x0c4a, 0x0c7f, 0x0cc7,
    0x0d01, 0x0dbb, 0x0df7, 0x0e32, 0x0e6e, 0x0ea6, 0x0eee, 0x0f26, 0x0f61, 0x0f98, 0x0fc3,
    0x0ff3, 0x1031, 0x1063, 0x109f, 0x10d6, 0x110a, 0x113e, 0x1172, 0x11a8, 0x11d6, 0x1207,
    0x123b, 0x1269, 0x129d, 0x12d1, 0x1316, 0x1359, 0x1389, 0x13bb, 0x13ed, 0x141f, 0x1451,
    0x1481, 0x14ab, 0x14dd, 0x150d,
];

/// Host seam for the ported bodies: far memory plus the exact
/// pushed-arg shapes the bodies call out to (one method per frame).
pub trait Seg10f8Api {
    // ── far memory (LE) ──
    fn ld8(&mut self, p: Far) -> u8;
    fn st8(&mut self, p: Far, v: u8);

    // ── ss-frame locals ──
    /// The bodies' ss-frame cells (0553's 0x600-byte [bp-0x602]
    /// buffer): the host owns addressable backing; calls within one
    /// body must return distinct cells (the binary's frame slots).
    fn frame_local(&mut self, bytes: u16) -> Far;

    // ── seg-10a8 allocator ──
    /// `FUN_10a8_04ae(size: dword) -> dx:ax` — the flag-1 far alloc
    /// (hh16_10a8.rs:678 law; asm 0x0049). `None` = the 0:0 failure.
    fn alloc_a8_04ae(&mut self, size: u32) -> Option<Far>;
    /// `FUN_10a8_060b(size: dword) -> dx:ax` — the far alloc
    /// (hh16_10a8.rs:723 law; asm 0x156d). `None` = the 0:0 failure.
    fn alloc_a8_060b(&mut self, size: u32) -> Option<Far>;
    /// `FUN_10a8_03b1(cell: far, size: dword)` — in-place realloc
    /// (hh16_10a8.rs:631 law; unemitted 00f1's asm 0x0154).
    fn realloc_a8_03b1(&mut self, cell: Far, size: u32);

    // ── seg-1120 memory family ──
    /// `FUN_1120_0284() -> ax` — read the memory-error word
    /// (hh16_1120.rs:459 `get_error_0284`; unemitted 00f1 asm 0x015c).
    fn mem_error_0284(&mut self) -> u16;
    /// `FUN_1120_0ddd(h: far)` — dispose (hh16_10d0.rs:181 law; asm
    /// 0x034f).
    fn mem_free_0ddd(&mut self, h: Far);
    /// `FUN_1120_0833(ptr: far)` — far free (hh16_10e0.rs:839 law;
    /// asm 0x189f).
    fn free_1120_0833(&mut self, p: Far);

    // ── landed seg-10f8 siblings (seam law, hh16_1020_1018.rs:400) ──
    /// `FUN_10f8_02b6(ptr far)` — roster/array free (asm 0x0342 near
    /// call).
    fn roster_free_02b6(&mut self, ptr: Far);

    // ── landed palette family (palette.rs law) ──
    /// `FUN_10f8_0371(a: far, b: far) -> ax` — the color Manhattan
    /// distance (palette.rs:64; asm 0x045a near call, `add sp,8`).
    fn color_dist_0371(&mut self, a: Far, b: Far) -> u16;

    // ── seg-1000 RTL ──
    /// `FUN_1000_480f(dst: far, src: far; cx = count)` — far copy
    /// (hh16_10d0.rs:187 law; asm 0x058f dst←src, 0x05d0 dst←ss buf).
    fn rtl_copy_480f(&mut self, dst: Far, src: Far, count: u16);
}

// ── helpers (the binary's byte order / 16-bit offset arithmetic) ──

/// Same-segment 16-bit offset add (`add ax,dx` / `add bx,ax`; the
/// `add word …` never carries into the segment).
fn plus(f: Far, delta: u16) -> Far {
    Far { off: f.off.wrapping_add(delta), seg: f.seg }
}

fn ld16(api: &mut dyn Seg10f8Api, p: Far) -> u16 {
    u16::from_le_bytes([api.ld8(p), api.ld8(plus(p, 1))])
}
fn st16(api: &mut dyn Seg10f8Api, p: Far, v: u16) {
    api.st8(p, v as u8);
    api.st8(plus(p, 1), (v >> 8) as u8);
}

/// Read a stored far word-pair ({off, seg}) as a [`Far`].
fn far_ptr(api: &mut dyn Seg10f8Api, p: Far) -> Far {
    Far { off: ld16(api, p), seg: ld16(api, plus(p, 2)) }
}

/// `FUN_10f8_0000` — the roster block size in bytes
/// (hh16_raw.c:34491-34514; asm 0x0000-0x0020; UNLOCK
/// unlock_raw.c:34284): `mov ax,[bp+6]; inc ax; shl ax,2; add ax,4;
/// xor dx,dx` — all 16-bit ops with the high word zeroed, so the
/// result is the u16 wrap of `(n+1)*4+4` as a u32.
pub fn roster_size_0000(_api: &mut dyn Seg10f8Api, n: u16) -> u32 {
    let v = n.wrapping_add(1).wrapping_shl(2).wrapping_add(4);
    v as u32
}

/// `FUN_10f8_0021` — make a roster of `n` slots
/// (hh16_raw.c:34516-34539; asm 0x0021-0x0087; UNLOCK :34309):
/// allocate the cell with 10a8:04ae(roster_size_0000(n)) (asm 0x002f
/// near call + 0x0049 lcall, 2+4-byte cleanups), store the block far
/// through the cell, block+2 = n (capacity; count untouched), entry n
/// (block+4n+4) = 0xffff sentinel dword, return the cell.
pub fn roster_new_0021(api: &mut dyn Seg10f8Api, n: u16) -> Far {
    let size = roster_size_0000(api, n); // push n; call 0000 (asm 0x0037-0x003c)
    let cell = api.alloc_a8_04ae(size).unwrap_or(Far::NULL); // asm 0x0045-0x004e
    if cell == Far::NULL {
        // fault-guard: the binary stores through the null cell here
        // (les bx,[bp-0xa]; les bx,es:[bx] would fault) — marked per
        // the hh16_1098.rs:53 law.
        return cell;
    }
    let block = far_ptr(api, cell); // les bx,[bp-0xa]; les bx,es:[bx] (asm 0x0057-0x005c)
    st16(api, plus(block, 2), n); // mov word es:[bx+2], si (asm 0x005d)
    // entry n = the dword at block+4n+4 (asm 0x0061-0x0079)
    let tail = plus(plus(block, n.wrapping_shl(2)), 4);
    st16(api, tail, 0xffff); // mov word es:[bx+4], 0xffff (asm 0x0074)
    st16(api, plus(tail, 2), 0xffff); // mov word es:[bx+6], 0xffff (asm 0x006e)
    cell
}

/// `FUN_10f8_0324` — dispose a roster
/// (hh16_raw.c:34571-34587; asm 0x0324-0x035a; UNLOCK :34364): if the
/// far is non-zero, free the block (`roster_free_02b6`, asm 0x0342
/// near call) then dispose the handle (`mem_free_0ddd`, asm 0x034f
/// lcall → 1120:0ddd, fixup src 0x0350).
pub fn roster_dispose_0324(api: &mut dyn Seg10f8Api, p: Far) {
    if (p.off | p.seg) != 0 {
        // cmp dword [bp+6],0 / je 0x357 (asm 0x0335-0x033a)
        api.roster_free_02b6(p); // asm 0x033c-0x0346
        api.mem_free_0ddd(p); // asm 0x0349-0x0354
    }
}

/// `FUN_10f8_03f4` — nearest free slot
/// (hh16_raw.c:34633-34670; asm 0x03f4-0x048b; UNLOCK :34426): `cell`
/// → block = the far stored at the cell (asm 0x0408-0x040d); the
/// ENTRIES ARRAY is the far stored at block+0/+2 (asm 0x0447-0x0458
/// pushes `{block[0]+8i+0xa, block[2]}`) and the count word sits at
/// block+6 (asm 0x040e). bound = min(count+1, 0xff) (signed); walk i
/// in 1..bound, and when `order[i] == i` (byte == word), score the
/// entry with 0371; a strictly smaller signed distance (cwde + `jge`)
/// takes the slot. Returns 0xffff when nothing qualified.
pub fn nearest_slot_03f4(api: &mut dyn Seg10f8Api, cell: Far, color: Far, order: Far) -> u16 {
    let block = far_ptr(api, cell); // les bx,[bp+6]; les bx,es:[bx] (asm 0x0408-0x040d)
    let array = far_ptr(api, block); // mov ax,es:[bx] / push es:[bx+2] (asm 0x0444-0x0458)
    let mut bound = (ld16(api, plus(block, 6)).wrapping_add(1)) as i16; // asm 0x040e-0x0413
    let mut best_dist: i32 = 0x7d00; // mov dword [bp-8], 0x7d00 (asm 0x0415)
    let mut best_idx: u16 = 0xffff; // mov word [bp-4], 0xffff (asm 0x041d)
    if bound >= 0x100 {
        bound = 0xff; // cmp di,0x100 / jl / mov di,0xff (asm 0x0422-0x0428)
    }
    let mut i: u16 = 1; // mov si,1 (asm 0x042b)
    while (i as i16) < bound {
        // cmp si,di / jl (asm 0x047c-0x047e)
        if (api.ld8(plus(order, i)) as u16) == i {
            // mov al,es:[bx]; mov ah,0; cmp ax,si (asm 0x0430-0x043c)
            let entry = plus(plus(array, i.wrapping_shl(3)), 0xa); // asm 0x0447-0x0458
            let d = api.color_dist_0371(entry, color) as i16 as i32; // cwde (asm 0x0459-0x0462)
            if d < best_dist {
                // cmp eax,[bp-8] / jge (asm 0x0466-0x046e)
                best_dist = d; // asm 0x0470-0x0474
                best_idx = i; // mov [bp-4], si (asm 0x0478)
            }
        }
        i = i.wrapping_add(1); // inc si (asm 0x047b)
    }
    best_idx // mov ax,[bp-4] (asm 0x0480)
}

/// `FUN_10f8_0521` — invert a 256-byte LUT
/// (hh16_raw.c:34707-34723; asm 0x0521-0x0552; UNLOCK :34500): for i in
/// 0..0x100 (signed `jl`, dx is the counter): `dst[src[i]] = i`.
pub fn invert_lut_0521(api: &mut dyn Seg10f8Api, src: Far, dst: Far) {
    let mut i: u16 = 0; // xor dx,dx (asm 0x0532)
    while (i as i16) < 0x100 {
        // cmp dx,0x100 / jl (asm 0x0549-0x054d)
        let v = api.ld8(plus(src, i)); // mov al,es:[bx] (asm 0x0536-0x053e)
        api.st8(plus(dst, v as u16), i as u8); // mov byte es:[bx], dl (asm 0x0540-0x0545)
        i = i.wrapping_add(1); // inc dx (asm 0x0548)
    }
}

/// `FUN_10f8_0553` — reorder the palette slots
/// (hh16_raw.c:34725-34753; asm 0x0553-0x05e3; UNLOCK :34518): the
/// ENTRIES ARRAY is the far stored at `block`+0/+2 (asm 0x0577-0x058b
/// pushes `{block[0]+8i+0xa, block[2]}`). Pack the 256 6-byte slot
/// records (entry i at array+8i+0xa) into a 0x600-byte ss local
/// (6-byte stride), then scatter slot `order[i]` ← pack[i].
pub fn reorder_slots_0553(api: &mut dyn Seg10f8Api, block: Far, order: Far) {
    let array = far_ptr(api, block); // les bx,[bp+6]; mov ax,es:[bx] / push es:[bx+2] (asm 0x0577-0x058b)
    let buf = api.frame_local(0x600); // mov ax,0x600 stkchk; lea dx,[bp-0x602] (asm 0x055d-0x056f)
    let mut i: u16 = 0; // xor si,si (asm 0x0566)
    while (i as i16) < 0x100 {
        // cmp si,0x100 / jl (asm 0x0595-0x0599)
        let src = plus(plus(array, i.wrapping_shl(3)), 0xa); // asm 0x0577-0x058b
        let dst = plus(buf, i * 6); // imul ax,ax,6; add ax,dx (asm 0x056a-0x0573)
        api.rtl_copy_480f(dst, src, 6); // mov cx,6; lcall 480f (asm 0x058c-0x058f)
        i = i.wrapping_add(1); // inc si (asm 0x0594)
    }
    let mut i: u16 = 0; // xor si,si (asm 0x059b)
    while (i as i16) < 0x100 {
        // cmp si,0x100 / jl (asm 0x05d6-0x05da)
        let slot = api.ld8(plus(order, i)) as u16; // mov dl,es:[bx] (asm 0x05aa-0x05af)
        let dst = plus(plus(array, slot.wrapping_shl(3)), 0xa); // asm 0x05a2-0x05bf
        let src = plus(buf, i * 6); // imul ax,ax,6; add ax,dx (asm 0x05c0-0x05c9)
        api.rtl_copy_480f(dst, src, 6); // mov cx,6; lcall 480f (asm 0x05cd-0x05d0)
        i = i.wrapping_add(1); // inc si (asm 0x05d5)
    }
}

/// `FUN_10f8_1555` — build the animation record/handler table
/// (hh16_raw.c:34816-34929; asm 0x1555-0x1887; UNLOCK :34609): allocate
/// 0xc4 bytes with 10a8:060b (asm 0x1567-0x156e, fixup src 0x156e),
/// store 49 far entries — 48 in-segment handlers ([`ANIM_HANDLERS`],
/// each entry a kind-5 offset patch + kind-2 selector patch into
/// {off, SEL_10F8}) and the tail {0x6b, SEL_1090} (fixups src 0x1872
/// kind-2 tf=4 / 0x1879 kind-5) — and return the handle (asm 0x187b).
pub fn anim_record_table_1555(api: &mut dyn Seg10f8Api) -> Far {
    let cell = api.alloc_a8_060b(0xc4).unwrap_or(Far::NULL); // push 0xc4; lcall 060b (asm 0x1567-0x156e)
    if cell == Far::NULL {
        // fault-guard: the binary stores the table through the null
        // cell here (les bx,[bp-6]; 26 c7 47 02 … would fault) —
        // marked per the hh16_1098.rs:53 law.
        return cell;
    }
    for (i, &off) in ANIM_HANDLERS.iter().enumerate() {
        // entries 0..47 at cell+4i (asm 0x157e-0x1866 store pairs)
        st16(api, plus(cell, (i as u16) * 4), off);
        st16(api, plus(cell, (i as u16) * 4 + 2), SEL_10F8);
    }
    // entry 48 at cell+0xc0: {0x6b, SEL_1090} (asm 0x186d-0x187a)
    st16(api, plus(cell, 0xc0), 0x6b);
    st16(api, plus(cell, 0xc2), SEL_1090);
    cell
}

/// `FUN_10f8_1888` — free an image buffer
/// (hh16_raw.c:34931-34949; asm 0x1888-0x18aa; UNLOCK :34724): tail
/// call to 1120:0833 (asm 0x189f lcall, fixup src 0x18a0).
pub fn free_image_1888(api: &mut dyn Seg10f8Api, p: Far) {
    api.free_1120_0833(p);
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::HashMap;

    /// Byte-granular far memory + recording seams (the house test
    /// harness shape: hh16_10d0.rs tests).
    struct Host {
        mem: HashMap<(u16, u16), u8>,
        calls: Vec<String>,
        next_cell: u16,
        allocs: Vec<(u32, Far)>,
    }
    impl Host {
        fn new() -> Self {
            Self {
                mem: HashMap::new(),
                calls: Vec::new(),
                next_cell: 0x9000,
                allocs: Vec::new(),
            }
        }
        fn seed(&mut self, p: Far, bytes: &[u8]) {
            for (i, &b) in bytes.iter().enumerate() {
                self.mem.insert((p.seg, p.off + i as u16), b);
            }
        }
        fn read(&self, p: Far, n: usize) -> Vec<u8> {
            (0..n)
                .map(|i| self.mem.get(&(p.seg, p.off + i as u16)).copied().unwrap_or(0))
                .collect()
        }
        /// Install a roster cell + zeroed block of `n` slots at a fixed
        /// address (models the 10a8_04ae backing).
        fn install_roster(&mut self, n: u16) -> (Far, Far) {
            let cell = Far { off: 0x8000, seg: 0x1 };
            let block = Far { off: 0x4000, seg: 0x2 };
            let size = roster_size_0000(&mut NullApi, n) as usize;
            let cell_bytes = [block.off.to_le_bytes(), block.seg.to_le_bytes()].concat();
            self.seed(cell, &cell_bytes);
            self.seed(block, &vec![0u8; size]);
            (cell, block)
        }
    }
    struct NullApi;
    impl Seg10f8Api for NullApi {
        fn ld8(&mut self, _p: Far) -> u8 {
            0
        }
        fn st8(&mut self, _p: Far, _v: u8) {}
        fn frame_local(&mut self, _bytes: u16) -> Far {
            Far::NULL
        }
        fn alloc_a8_04ae(&mut self, _size: u32) -> Option<Far> {
            None
        }
        fn alloc_a8_060b(&mut self, _size: u32) -> Option<Far> {
            None
        }
        fn realloc_a8_03b1(&mut self, _cell: Far, _size: u32) {}
        fn mem_error_0284(&mut self) -> u16 {
            0
        }
        fn mem_free_0ddd(&mut self, _h: Far) {}
        fn free_1120_0833(&mut self, _p: Far) {}
        fn roster_free_02b6(&mut self, _ptr: Far) {}
        fn color_dist_0371(&mut self, _a: Far, _b: Far) -> u16 {
            0
        }
        fn rtl_copy_480f(&mut self, _dst: Far, _src: Far, _count: u16) {}
    }

    impl Seg10f8Api for Host {
        fn ld8(&mut self, p: Far) -> u8 {
            self.mem.get(&(p.seg, p.off)).copied().unwrap_or(0)
        }
        fn st8(&mut self, p: Far, v: u8) {
            self.mem.insert((p.seg, p.off), v);
        }
        fn frame_local(&mut self, bytes: u16) -> Far {
            let f = Far { off: self.next_cell, seg: 0x7 };
            self.next_cell += bytes;
            f
        }
        fn alloc_a8_04ae(&mut self, size: u32) -> Option<Far> {
            self.calls.push(format!("04ae({size:#x})"));
            self.allocs.pop().map(|(s, f)| {
                assert_eq!(s, size);
                f
            })
        }
        fn alloc_a8_060b(&mut self, size: u32) -> Option<Far> {
            self.calls.push(format!("060b({size:#x})"));
            self.allocs.pop().map(|(s, f)| {
                assert_eq!(s, size);
                f
            })
        }
        fn realloc_a8_03b1(&mut self, cell: Far, size: u32) {
            self.calls.push(format!("03b1({}, {size:#x})", cell.off));
        }
        fn mem_error_0284(&mut self) -> u16 {
            0
        }
        fn mem_free_0ddd(&mut self, h: Far) {
            self.calls.push(format!("0ddd({:#x})", h.off));
        }
        fn free_1120_0833(&mut self, p: Far) {
            self.calls.push(format!("0833({:#x})", p.off));
        }
        fn roster_free_02b6(&mut self, p: Far) {
            self.calls.push(format!("02b6({:#x})", p.off));
        }
        fn color_dist_0371(&mut self, a: Far, b: Far) -> u16 {
            self.calls
                .push(format!("0371({:#x}, {:#x})", a.off, b.off));
            (a.off & 0xff) as u16
        }
        fn rtl_copy_480f(&mut self, dst: Far, src: Far, count: u16) {
            self.calls
                .push(format!("480f({} <- {} x{})", dst.off, src.off, count));
            for i in 0..count {
                let b = self.ld8(plus(src, i));
                self.st8(plus(dst, i), b);
            }
        }
    }

    #[test]
    fn roster_size_0000_matches_asm() {
        let mut h = Host::new();
        // (0+1)*4+4 = 8, the asm xor ax,ax -> 8 return (0x0011-0x001b).
        assert_eq!(roster_size_0000(&mut h, 0), 8);
        // 9 slots -> (9+1)*4+4 = 0x2c (asm 0x0011..0x001b: inc/shl 2/add 4).
        assert_eq!(roster_size_0000(&mut h, 9), 0x2c);
        // 16-bit wrap: 0x3fff -> (0x4000<<2 wraps to 0) + 4 = 4.
        assert_eq!(roster_size_0000(&mut h, 0x3fff), 4);
    }

    #[test]
    fn roster_new_0021_lays_out_block() {
        let mut h = Host::new();
        let (cell, block) = h.install_roster(0);
        h.allocs.push((0x2c, cell));
        let ret = roster_new_0021(&mut h, 9);
        assert_eq!(ret, cell);
        assert_eq!(h.calls, vec!["04ae(0x2c)"]);
        // block+2 = 9 (capacity), count untouched.
        assert_eq!(h.read(plus(block, 2), 2), 9u16.to_le_bytes());
        assert_eq!(h.read(block, 2), 0u16.to_le_bytes());
        // entry 9 at block+0x28: the 0xffff sentinel dword.
        assert_eq!(h.read(plus(plus(block, 9 * 4), 4), 4), 0xffffffffu32.to_le_bytes());
        // entry 8 untouched.
        assert_eq!(h.read(plus(plus(block, 8 * 4), 4), 4), 0u32.to_le_bytes());
    }

    #[test]
    fn roster_dispose_0324_guards_null() {
        let mut h = Host::new();
        roster_dispose_0324(&mut h, Far::NULL);
        assert!(h.calls.is_empty());
        let p = Far { off: 0x1234, seg: 0x5 };
        roster_dispose_0324(&mut h, p);
        assert_eq!(h.calls, vec!["02b6(0x1234)", "0ddd(0x1234)"]);
    }

    #[test]
    fn nearest_slot_03f4_scores_ordered_slots() {
        let mut h = Host::new();
        let (cell, block) = h.install_roster(0);
        // block+6 = 5 -> bound = 6; slots 1..6 eligible.
        h.seed(plus(block, 6), &5u16.to_le_bytes());
        // block far pair at +0/+2 and entry stride 8, records at +0xa.
        let order = Far { off: 0x6000, seg: 0x3 };
        let mut order_bytes = vec![0u8; 0x100];
        for i in 0..0x100usize {
            order_bytes[i] = i as u8; // every slot ordered
        }
        h.seed(order, &order_bytes);
        // Seed entry i dword with i so color_dist (low byte of entry off
        // is fixed here — the harness dist = entry off & 0xff, which is
        // (8i+0xa)&0xff): distances rise with i.
        for i in 1..=5u16 {
            let e = plus(plus(block, i * 8), 0xa);
            h.seed(e, &(0xa + 8 * i).to_le_bytes());
        }
        let color = Far { off: 0x7000, seg: 0x4 };
        let idx = nearest_slot_03f4(&mut h, cell, color, order);
        // slot 1 wins: dist (0x12) < 0x7d00, later slots are larger.
        assert_eq!(idx, 1);
        assert_eq!(h.calls[0], "0371(0x12, 0x7000)");
        assert_eq!(h.calls.len(), 5);
    }

    #[test]
    fn nearest_slot_03f4_order_gate_and_clamp() {
        let mut h = Host::new();
        let (cell, block) = h.install_roster(0);
        // block+6 = 0x200 -> bound clamps to 0xff (signed jl 0x100).
        h.seed(plus(block, 6), &0x200u16.to_le_bytes());
        let order = Far { off: 0x6000, seg: 0x3 };
        let mut order_bytes = vec![0u8; 0x100];
        order_bytes[3] = 3; // only slot 3 ordered
        h.seed(order, &order_bytes);
        for i in 1..=0xfdu16 {
            let e = plus(plus(block, i * 8), 0xa);
            h.seed(e, &(0xa + 8 * i).to_le_bytes());
        }
        let color = Far { off: 0x7000, seg: 0x4 };
        assert_eq!(nearest_slot_03f4(&mut h, cell, color, order), 3);
        // Only the ordered slot was scored.
        assert_eq!(h.calls, vec!["0371(0x22, 0x7000)"]);
    }

    #[test]
    fn invert_lut_0521_inverts() {
        let mut h = Host::new();
        let src = Far { off: 0x1000, seg: 0x8 };
        let dst = Far { off: 0x2000, seg: 0x8 };
        let mut src_bytes = vec![0u8; 0x100];
        for (i, b) in src_bytes.iter_mut().enumerate() {
            *b = ((i * 7 + 3) & 0xff) as u8;
        }
        h.seed(src, &src_bytes);
        invert_lut_0521(&mut h, src, dst);
        for i in 0..0x100usize {
            assert_eq!(h.ld8(plus(dst, src_bytes[i] as u16)), i as u8, "i={i}");
        }
    }

    #[test]
    fn reorder_slots_0553_scatters() {
        let mut h = Host::new();
        // asm 0x0577-0x057a derefs the arg: the arg is a CELL whose first
        // far word is the ARRAY base; records live at array + i*8 + 0xa.
        let cell = Far { off: 0x2000, seg: 0x8 };
        let array = Far { off: 0x3000, seg: 0x9 };
        let order = Far { off: 0x6000, seg: 0x3 };
        h.seed(cell, &[array.off.to_le_bytes(), array.seg.to_le_bytes()].concat());
        // 0x100 slots, stride 8, records at +0xa.
        let mut block_bytes = vec![0u8; 0x100 * 8 + 0xa];
        for i in 0..0x100usize {
            for j in 0..6usize {
                block_bytes[0xa + i * 8 + j] = (0x10 * i + j as usize) as u8;
            }
        }
        h.seed(array, &block_bytes);
        // order = a fixed permutation: order[j] = (j*13+5) & 0xff.
        let mut order_bytes = vec![0u8; 0x100];
        for (j, b) in order_bytes.iter_mut().enumerate() {
            *b = ((j * 13 + 5) & 0xff) as u8;
        }
        h.seed(order, &order_bytes);
        reorder_slots_0553(&mut h, cell, order);
        // final[order[j]] == original[j] (entry order[j] got pack j).
        for j in 0..0x100usize {
            let k = order_bytes[j] as usize;
            for t in 0..6usize {
                let want = (0x10 * j + t) as u8;
                assert_eq!(
                    h.ld8(plus(array, (0xa + k * 8 + t) as u16)),
                    want,
                    "slot {k} byte {t}"
                );
            }
        }
    }

    #[test]
    fn anim_record_table_1555_builds_49_entries() {
        let mut h = Host::new();
        let cell = Far { off: 0x5000, seg: 0xa };
        h.allocs.push((0xc4, cell));
        let ret = anim_record_table_1555(&mut h);
        assert_eq!(ret, cell);
        assert_eq!(h.calls, vec!["060b(0xc4)"]);
        for (i, &off) in ANIM_HANDLERS.iter().enumerate() {
            let e = plus(cell, (i as u16) * 4);
            assert_eq!(h.read(e, 2), off.to_le_bytes(), "entry {i} off");
            assert_eq!(h.read(plus(e, 2), 2), SEL_10F8.to_le_bytes(), "entry {i} sel");
        }
        assert_eq!(h.read(plus(cell, 0xc0), 2), 0x6bu16.to_le_bytes());
        assert_eq!(h.read(plus(cell, 0xc2), 2), SEL_1090.to_le_bytes());
    }

    #[test]
    fn free_image_1888_tail_calls() {
        let mut h = Host::new();
        let p = Far { off: 0x4321, seg: 0xb };
        free_image_1888(&mut h, p);
        assert_eq!(h.calls, vec!["0833(0x4321)"]);
    }
}
