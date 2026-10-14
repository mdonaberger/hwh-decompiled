//! hwh-host::hh16_10d0 — HH16.EXE + UNLOCK.EXE seg-10d0: the region engine
//! (rect→region materialization, scanline merge/combine, the growable
//! region-builder, and the four combine-mode wrappers).
//!
//! # Provenance (both binaries, ported once citing both)
//!
//! HH16 seg = NE table entry 27, file `0x4cc00`, len `0x1202` (the decomp's
//! own annotation `Segment: 27 / Offset: 0004cc00 / Length: 1202` in
//! `hh16_raw.c:27171`; cross-anchors: entry 31 @ `0x53800` len `0x6b82` =
//! cite 10f0 per hh16_10f0.rs, entry 43 @ `0x70400` = DGROUP cite 0x1150
//! with `Too many rects…` byte-verified at DGROUP 0x1118). UNLOCK seg =
//! NE table entry 31, file `0x4b000`, len `0x1202` (anchors: entry 27
//! @ `0x42e00` = 10b0 and entry 21 @ `0x33c00` = 1080 per
//! unlock_loader.rs, entry 35 @ `0x51c00` = 10f0 per hh16_10f0.rs).
//! Cite law `0x1000 + 8*(row − 1)`: HH16 physical row = fixup row (its
//! autodata segment is row 43, the LAST entry — no head skip; dis_ne's
//! `--base 3` note predates this module's three-anchor verification);
//! UNLOCK physical = fixup row + 4 (`0x1000` = entry 5).
//!
//! The two segments are **byte-identical**: 0 raw byte differences over
//! `0x1202` bytes, 1726 decoded instructions each, and byte-identical
//! 61-record fixup streams (count word at file `off+len`, records
//! `<BBHHH>` = {kind, tf, src, tseg, toff}, target cite
//! `0x1000 + 8*(tseg − 1)`, no autodata skip). Every body below cites the
//! shared asm offsets (identical in both binaries); the residual
//! binary difference is loader state only (see the type-2 note).
//!
//! # Census
//!
//! The decomp defines 27 `FUN_10d0_*` bodies (hh16_raw.c:27159-28302;
//! unlock_raw.c:26971-28114 — the same 27, 188 lines earlier). The
//! segment holds exactly those 27 prologue-bearing bodies contiguously
//! (`0000-1201`, no gaps, no Ghidra-unemitted code).
//!
//! * SKIPPED, already referenced in-repo (1): `103d` (ImageToRegion —
//!   bitmap scan into the builder; already cited as
//!   `Seg10f0Api::image_region_103d`, hh16_10f0.rs:474-477; per the
//!   seg10d0.rs precedent referenced ids are not duplicated).
//! * PORTED here (26): `0000 001d 00a9 0187 048e 050f 0617 0655 0693
//!   06d1 070f 0772 0806 0843 08d2 090a 094e 0a29 0a4e 0b79 0c56 0cc4
//!   0d4f 0f03 0f4e 101a`.
//!
//! # The type-2 fixup law (k=2, tf=0, t1=42, t2=0)
//!
//! Five records at src `0435/0633/0671/06af/06ed` patch the operand word
//! of a `push 0xffff` (`68 ff ff`) with the runtime selector of NE table
//! row 42 — cite `0x1148` (HH16: the 16-byte constant segment @ file
//! `0x70200`, bytes `00 01 01 00 | 00 00 00 01 | 00 01 00 00 | 00 01 01
//! 01` = four 4-byte combine-mode op tables). All five are live ops
//! args: wrappers `0617/0655/0693/06d1` push `{SEL_42, 0/4/8/0xc}` as
//! the ops table [`combine_scan_00a9`] indexes byte-wise
//! (`mov al, es:[bx+state]`, asm 0x0129-0x012e), and 0187's second pass
//! (asm 0x0434) pushes `{SEL_42, 0}` — mode-table 0 — as its ops arg.
//! The `t2=0` is the unused offset half of the selector-only record.
//!
//! UNLOCK twin: under its +4 map the record's row 42 → physical 46,
//! which does not exist (table ends at 43), and the identical code's
//! DGROUP string offsets (`0x1148/0x1150`) exceed UNLOCK's 0xb3f-byte
//! DGROUP. The segment is dead, never-referenced code in UNLOCK
//! (demand-loaded, never relocated); the port cites both binaries and
//! models the HH16-resolved constants ([`SEL_42`], [`MODE_TABLES`]).
//!
//! # Laws (asm wins; the decomp renders are Ghidra artifacts)
//!
//! * Every body opens `mov ax,ss; nop; inc bp; push bp; mov bp,sp;
//!   push ds; mov ds,ax` + the `FUN_1000_41cb` `__stkchk` prologue
//!   (fixup t1=1 → 1000:41cb) with the Borland trace-tag pushes
//!   (`s_AnimateIdle…_1150_114b+5`, `unaff_BP+1`) Ghidra folds into its
//!   args — dropped everywhere per the hh16_10a8.rs/hh16_10f0.rs law.
//!   The decomp's `/* Stack frame is not setup normally */` on `050f`
//!   and `0a29` is that same prologue confusing Ghidra: both use a
//!   normal bp frame in the bytes.
//! * __cdecl16far frames, word-exact: `add sp,N` after each call pins
//!   the frame (0000 4B, 001d 0x10, 00a9 0x14, 0187 0x18, 048e 0x18,
//!   070f 8, 094e 8, 090a/0d4f/101a/0a29 4, 0a4e/0b79-same 6, 0c56 6,
//!   0cc4 8, 0b79-new 8, 103d-path 8; 1120:0e6c 8, 103c 0xc, 480f takes
//!   its count in CX). Dword args push atomically (low word at the low
//!   address); far args push seg-then-off.
//! * `FUN_10d0_0187`'s first far arg (Ghidra "dead" `[bp+0xe]`) is the
//!   12-byte BUILDER RECORD that 048e's ss:[bp-0x1e] local backs — it
//!   flows to [`builder_reserve_y_0c56`]/[`builder_close_scan_0cc4`].
//!   048e's `[bp+0xe]/[bp+0x10]` words are the reuse-region far passed
//!   to 094e (0:0 from the in-place 050f path, the out cell's far from
//!   the disjoint path) — 050f's `66 6a 00` dword-0 push.
//! * Compare signedness per site: 0843/08d2 clamps and 0d4f's bbox
//!   gate are signed (`jle/jge/jg`); 0a4e's capacity/need math is
//!   signed on the dword compare but `need` itself is a movzx'd 16-bit
//!   `words*2`; 0cc4's `c+2 < end` and 0d4f's `cursor > marker+0xa`
//!   are unsigned (`jae/jbe`); 001d/00a9's limit compares are unsigned
//!   `jb`. 16-bit offset arithmetic wraps (`add word …`), never
//!   carries into the segment.
//! * DGROUP `0x1150/0x1148` immediates in the prologue pushes are the
//!   Borland trace-tag mid-string pointers ("teIdle: !(*a->things)" —
//!   byte-verified at HH16 DGROUP 0x1150), dropped with the 41cb call.
//!
//! **Status: unwired infrastructure** — zero render delta (nothing
//! outside this module's tests consumes it).

#![allow(non_snake_case)]

/// A far pointer (the binary's `seg:off`, LE).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Far {
    pub off: u16,
    pub seg: u16,
}

/// The null far pointer (`cmp dword …,0` / `xor ax,ax; xor dx,dx`).
pub const FNIL: Far = Far { off: 0, seg: 0 };

/// Scanline/region terminator word (`0x7fff`).
pub const REGION_END: u16 = 0x7fff;

/// The builder's initial capacity (`mov dword es:[bx+4], 0x2800`,
/// asm 0x0963) and the minimum grow step (asm 0x0aad-0x0ab7).
pub const BUILDER_CAP: u32 = 0x2800;

/// The finalized empty-region type/length word (asm 0x0e64/0x0eb8).
pub const EMPTY_REGION_LEN: u16 = 0xa;

/// A finalized region whose byte length computes to 0x1c is rewritten
/// to the empty length (asm 0x0eab-0x0eba).
pub const SINGLE_EMPTY_LEN: u16 = 0x1c;

/// Runtime selector of NE table row 42 — the mode-table constant
/// segment (cite 0x1148 per the house additive law; the value the five
/// k=2 fixups patch into the `push 0xffff` words at load).
pub const SEL_42: u16 = 0x1148;

/// The four op tables in segment 42 (bytes at +0/+4/+8/+0xc), selected
/// by [`combine_mode_0617`]/[`combine_mode_0655`]/[`combine_mode_0693`]/
/// [`combine_mode_06d1`]. [`combine_scan_00a9`] XOR-chains a state byte
/// per side-advance (1 = src1 only, 2 = src2 only, 3 = equal/both, 0 =
/// back to even) and emits the step minimum whenever `ops[state]`
/// differs from the previous state's byte (the equal-END iteration
/// bypasses the gate and always writes the terminator). Table 0
/// `[00 01 01 00]` emits on single-side and even states; table 1
/// `[00 00 00 01]` gates on the both-moved state (the span-intersect
/// transition law); tables 2/3 are the remaining mode words. The
/// combine wrappers map 1:1 to the four GDI combine modes.
pub const MODE_TABLE_OFFS: [u16; 4] = [0, 4, 8, 0xc];
pub const MODE_TABLES: [[u8; 4]; 4] = [
    [0x00, 0x01, 0x01, 0x00],
    [0x00, 0x00, 0x00, 0x01],
    [0x00, 0x01, 0x00, 0x00],
    [0x00, 0x01, 0x01, 0x01],
];

/// Host seam for the ported bodies: far memory plus the exact
/// pushed-arg shapes the bodies call out to (one method per frame).
pub trait Seg10d0Api {
    // ── far memory (LE) ──
    fn ld8(&mut self, p: Far) -> u8;
    fn st8(&mut self, p: Far, v: u8);

    // ── ss-frame locals ──
    /// The bodies' ss-frame cells (050f's `[bp-0x20]`/`[bp-0x32]`
    /// region cells, 048e's `[bp-0x1e]` builder): the host owns
    /// addressable backing; calls within one body must return distinct
    /// cells (the binary's frame slots).
    fn frame_local(&mut self, bytes: u16) -> Far;

    // ── seg-10a8 allocator ──
    /// `FUN_10a8_03dd(size: dword) -> dx:ax` — far alloc (asm 0x097b,
    /// 4-byte frame); `None` = the 0:0 failure return.
    fn alloc_a8_03dd(&mut self, size: u32) -> Option<Far>;

    // ── seg-1120 memory family (ported laws: hh16_1120.rs) ──
    /// `FUN_1120_0e33(h: far) -> dx:ax` — block size (asm 0x0991).
    fn mem_size_0e33(&mut self, h: Far) -> u32;
    /// `FUN_1120_0e6c(h: far, size: dword)` — resize (asm 0x09c2/0x0af3/
    /// 0x073a/0x0ee9, 8-byte frames).
    fn mem_resize_0e6c(&mut self, h: Far, size: u32);
    /// `FUN_1120_029c() -> ax` — the error word (asm 0x0742/0x0afb).
    fn mem_error_029c(&mut self) -> u16;
    /// `FUN_1120_0fd1(h: far)` — lock (stub law, hh16_1120.rs:986).
    fn mem_lock_0fd1(&mut self, h: Far);
    /// `FUN_1120_0fe6(h: far)` — unlock (asm 0x0ac9/0x0ec7/0x1031).
    fn mem_unlock_0fe6(&mut self, h: Far);
    /// `FUN_1120_0ddd(h: far)` — dispose (asm 0x0b0e, grow-fail path).
    fn mem_free_0ddd(&mut self, h: Far);
    /// `FUN_1120_0ffb(h: far)` — touch stub (asm 0x0f2d, hh16_1120.rs:989).
    fn mem_touch_0ffb(&mut self, h: Far);
    /// `FUN_1120_103c(src: far, dst: far, len: dword)` — far memmove,
    /// `(src, dst, len)` order (the hh16_1120.rs:73 law; asm 0x0763:
    /// param_1 = *rgn data, param_2 = the resized out block).
    fn mem_copy_103c(&mut self, src: Far, dst: Far, len: u32);

    // ── seg-1000 RTL ──
    /// `FUN_1000_480f(dst: far, src: far; cx = count)` — far copy
    /// (hh16_10f0.rs law; 0d4f's bbox move: dst = data+2,
    /// src = builder+0x13, cx = 8, asm 0x0e75-0x0e87).
    fn rtl_copy_480f(&mut self, dst: Far, src: Far, count: u16);

    // ── seg-1118 ──
    /// `FUN_1118_0cfe(rgn: far, dx: word, dy: word)` — region move
    /// (asm 0x07f5, 8-byte frame; Ghidra-unemitted in seg 1118).
    fn xlat_move_0cfe(&mut self, rgn: Far, dx: u16, dy: u16);
}

// ── helpers (the binary's byte order / 16-bit offset arithmetic) ──

/// 16-bit offset add — the binary's `add word …, N`/`inc word …` never
/// carries into the segment.
fn plus(f: Far, delta: i32) -> Far {
    Far { off: f.off.wrapping_add(delta as i16 as u16), seg: f.seg }
}

fn far_u8(api: &mut dyn Seg10d0Api, p: Far) -> u8 {
    api.ld8(p)
}
fn far_u16(api: &mut dyn Seg10d0Api, p: Far) -> u16 {
    u16::from_le_bytes([api.ld8(p), api.ld8(plus(p, 1))])
}
fn far_u32(api: &mut dyn Seg10d0Api, p: Far) -> u32 {
    far_u16(api, p) as u32 | ((far_u16(api, plus(p, 2)) as u32) << 16)
}
fn set_far_u8(api: &mut dyn Seg10d0Api, p: Far, v: u8) {
    api.st8(p, v);
}
fn set_far_u16(api: &mut dyn Seg10d0Api, p: Far, v: u16) {
    api.st8(p, v as u8);
    api.st8(plus(p, 1), (v >> 8) as u8);
}
fn set_far_u32(api: &mut dyn Seg10d0Api, p: Far, v: u32) {
    set_far_u16(api, p, v as u16);
    set_far_u16(api, plus(p, 2), (v >> 16) as u16);
}

/// Read a stored far word-pair ({off, seg}) as a [`Far`].
fn far_ptr(api: &mut dyn Seg10d0Api, p: Far) -> Far {
    Far { off: far_u16(api, p), seg: far_u16(api, plus(p, 2)) }
}

/// Write a [`Far`] as the stored far word-pair at `p`.
fn set_far_ptr(api: &mut dyn Seg10d0Api, p: Far, v: Far) {
    set_far_u16(api, p, v.off);
    set_far_u16(api, plus(p, 2), v.seg);
}

/// The builder record layout (12+8 bytes at 048e's ss:[bp-0x1e]):
/// `+0x0` buf far, `+0x4` capacity dword, `+0x8` locked-marker far
/// (re-read after every lock), `+0xc` cursor far, `+0x10` current-y
/// word (0x7fff = none), `+0x12` valid byte, `+0x13..+0x1a` bbox
/// `{x1@0x15, y1@0x13, x2@0x19, y2@0x17}` i16.

/// FUN_10d0_0000 (asm 0x0000-0x001c): write the scanline END sentinel.
pub fn sentinel_0000(api: &mut dyn Seg10d0Api, p: Far) {
    set_far_u16(api, p, REGION_END); // les bx,[bp+6]; mov word es:[bx],0x7fff
}

/// FUN_10d0_001d (asm 0x001d-0x00a8): merge two sorted scanline lists,
/// emitting the per-step minimum on single-side advances only — the
/// EQUAL path advances both cursors WITHOUT a store (asm 0x003d-0x0047),
/// so a shared boundary word is dropped, never emitted. Writes to `out`
/// while `out.off < limit` (unsigned `jb`, limit = the pushed dword's
/// LOW word only, asm 0x004d-0x0053). Returns the advanced `src2` far
/// (dx:ax = {seg=[bp+0xc], off=[bp+0xa]}, asm 0x009e-0x00a3) — the
/// caller's new src cursor — or 0:0 when the output limit was hit.
pub fn merge_lists_001d(
    api: &mut dyn Seg10d0Api,
    mut src1: Far,
    mut src2: Far,
    mut out: Far,
    limit: u32,
) -> Far {
    let limit = limit as u16;
    loop {
        let a = far_u16(api, src1);
        let b = far_u16(api, src2);
        if a == b {
            // asm 0x003f-0x005f: advance both, END check
            src1.off = src1.off.wrapping_add(2);
            src2.off = src2.off.wrapping_add(2);
            if a == REGION_END {
                if out.off >= limit {
                    return FNIL; // jmp 0x89: xor dx,dx / xor ax,ax
                }
                set_far_u16(api, out, REGION_END);
                return src2; // jmp 0x9e
            }
        } else if a < b {
            // asm 0x0063-0x007b: src1-only advance, emit a
            src1.off = src1.off.wrapping_add(2);
            if out.off >= limit {
                return FNIL;
            }
            set_far_u16(api, out, a);
            out.off = out.off.wrapping_add(2);
        } else {
            // asm 0x007d-0x0097: src2-only advance, emit b
            src2.off = src2.off.wrapping_add(2);
            if out.off >= limit {
                return FNIL;
            }
            set_far_u16(api, out, b);
            out.off = out.off.wrapping_add(2);
        }
    }
}

/// FUN_10d0_00a9 (asm 0x00a9-0x0186): transition-gated scanline merge.
/// Walks `src1`/`src2` in lockstep like [`merge_lists_001d`], XOR-ing
/// the state byte per side-advance (1/2/3, asm 0x00fc/0x010c/0x0118),
/// and emits the step minimum when `ops[state]` differs from the
/// previous state's byte (asm 0x011f-0x013a; `ops` far is indexed
/// byte-wise, `les bx,[bp+0x16]`). Returns the emitted word count
/// including the trailing END (the 32-bit `(out−out0)/2` idiv,
/// asm 0x015f-0x017e, low word in ax), or 0 when the limit stopped a
/// write. The limit is the pushed dword's low word (asm 0x013c-0x0142).
pub fn combine_scan_00a9(
    api: &mut dyn Seg10d0Api,
    mut src1: Far,
    mut src2: Far,
    mut out: Far,
    limit: u32,
    ops: Far,
) -> i16 {
    let limit = limit as u16;
    let saved_out = out.off; // dword [bp-8]
    let mut state: u8 = 0; // cl
    let mut cur_op: u8 = 0; // [bp-3] (mov byte [bp-3],0)
    loop {
        let a = far_u16(api, src1);
        let b = far_u16(api, src2);
        let val = if a <= b { a } else { b }; // [bp-0xa]: equal/a<b → si, a>b → di
        if a == b {
            src1.off = src1.off.wrapping_add(2); // asm 0x003f
            src2.off = src2.off.wrapping_add(2); // asm 0x0043
            if a == REGION_END {
                // asm 0x00e1-0x00f7: the END write bypasses the ops
                // gate entirely and returns the count
                if out.off >= limit {
                    return 0; // jmp 0x144
                }
                set_far_u16(api, out, REGION_END);
                out.off = out.off.wrapping_add(2); // add [bp+0xe],2 (0x00f3)
                let diff = out.off.wrapping_sub(saved_out) as i16 as i32;
                return (diff / 2) as i16; // jmp 0x15f
            }
            state ^= 3; // asm 0x00fc
        } else if a < b {
            state ^= 1; // asm 0x010c
            src1.off = src1.off.wrapping_add(2);
            // jmp 0x11f: skips the src2 advance
        } else {
            state ^= 2; // asm 0x0118
            src2.off = src2.off.wrapping_add(2); // falls into 0x11b
        }
        let prev = cur_op; // [bp-4] <- [bp-3]
        cur_op = far_u8(api, plus(ops, state as i32));
        if cur_op != prev {
            if out.off >= limit {
                return 0; // asm 0x0144: xor ax,ax
            }
            set_far_u16(api, out, val);
            out.off = out.off.wrapping_add(2);
        }
    }
}

/// FUN_10d0_0187 (asm 0x0187-0x048d): region combine core. `count/6`
/// (32-bit idiv, asm 0x019b-0x01aa) is the per-area word stride n;
/// six far areas `s_k = base + k*2n` are carved off `base` (16-bit
/// offset adds), s0/s1/s2 END-sentineled via [`sentinel_0000`], then
/// the lockstep loop merges each source scanline pair into the builder
/// record through [`merge_lists_001d`] (per-source) +
/// [`combine_scan_00a9`] (into s2) + the builder writes
/// ([`builder_reserve_y_0c56`] with the cumulative y index, the second
/// pass with ops = `{SEL_42, 0}` = mode-table 0, and
/// [`builder_close_scan_0cc4`]). Returns AL: 1 on the END==END
/// termination (asm 0x0483), 0 when a merge exhausted the limit
/// (asm 0x02f0/0x03ac). `builder` is the far arg Ghidra drops
/// ([bp+0x0e]); `ops` is `[bp+0x12]`.
pub fn combine_regions_0187(
    api: &mut dyn Seg10d0Api,
    mut src1: Far,
    mut src2: Far,
    builder: Far,
    ops: Far,
    base: Far,
    count: i32,
) -> bool {
    let n = count / 6;
    let stride = (n as u16).wrapping_mul(2);
    let mut cur = base;
    let s0 = cur;
    cur.off = cur.off.wrapping_add(stride);
    let s1 = cur;
    cur.off = cur.off.wrapping_add(stride);
    let s2 = cur;
    cur.off = cur.off.wrapping_add(stride);
    let s3 = cur;
    cur.off = cur.off.wrapping_add(stride);
    let s4 = cur;
    cur.off = cur.off.wrapping_add(stride);
    let s5 = cur; // cur advances once more (never read again, asm 0x01f6-0x01fb)
    let (mut s0, mut s1, mut s2, mut s3, mut s4, mut s5) = (s0, s1, s2, s3, s4, s5);
    sentinel_0000(api, s0);
    sentinel_0000(api, s1);
    sentinel_0000(api, s2);
    let mut accum: u16 = 1; // [bp-0x22] (asm 0x022d)
    loop {
        let a = far_u16(api, src1);
        let b = far_u16(api, src2);
        let val;
        if a == b {
            if a == REGION_END {
                return true; // asm 0x0483: mov al,1
            }
            val = a; // [bp-4] (asm 0x024d)
            std::mem::swap(&mut s0, &mut s3); // asm 0x0250-0x0266
            std::mem::swap(&mut s1, &mut s4); // asm 0x0268-0x027e
            let lim = ((s0.seg as u32) << 16) | s0.off.wrapping_add(stride) as u32;
            src1 = merge_lists_001d(api, s3, plus(src1, 2), s0, lim);
            if src1 == FNIL || src2 == FNIL {
                return false; // asm 0x02e2-0x02f0: both dwords checked
            }
        } else if a < b {
            val = a; // asm 0x0302
            std::mem::swap(&mut s0, &mut s3); // asm 0x0305-0x0319 (only s0/s3)
            let lim = ((s0.seg as u32) << 16) | s0.off.wrapping_add(stride) as u32;
            src1 = merge_lists_001d(api, s3, plus(src1, 2), s0, lim);
            if src1 == FNIL {
                return false; // asm 0x034e-0x0357
            }
        } else {
            val = b; // asm 0x0359
            std::mem::swap(&mut s1, &mut s4); // asm 0x035c-0x0372 (only s1/s4)
            let lim = ((s1.seg as u32) << 16) | s1.off.wrapping_add(stride) as u32;
            src2 = merge_lists_001d(api, s4, plus(src2, 2), s1, lim);
            if src2 == FNIL {
                return false; // asm 0x03a5-0x03ac
            }
        }
        // common tail (asm 0x03b7-0x0480)
        std::mem::swap(&mut s2, &mut s5); // asm 0x03b7-0x03cb
        let prev = accum; // [bp-0x24]
        let cnt = combine_scan_00a9(
            api,
            s0,
            s1,
            s2,
            ((s2.seg as u32) << 16) | s2.off.wrapping_add(stride) as u32,
            ops,
        );
        accum = cnt as u16; // [bp-0x22] (asm 0x0402)
        let yidx = accum.wrapping_add(prev).wrapping_sub(1); // [bp-0x26] (asm 0x0405-0x040c)
        let r2 = builder_reserve_y_0c56(api, builder, val, yidx);
        // asm 0x040f-0x0424: movsx eax, [bp-0x26] pushed as the dword
        // arg (0c56's reserve = its LOW word), val = [bp-4]
        if r2 != FNIL {
            // second pass (asm 0x0434-0x045e): ops = {SEL_42, 0} =
            // mode-table 0; limit = r2.off + 2*yidx
            let cnt2 = combine_scan_00a9(
                api,
                s5,
                s2,
                r2,
                ((r2.seg as u32) << 16)
                    | r2.off.wrapping_add(yidx.wrapping_mul(2)) as u32,
                Far { off: 0, seg: SEL_42 },
            );
            builder_close_scan_0cc4(
                api,
                builder,
                Far {
                    off: r2.off.wrapping_add((cnt2 as u16).wrapping_mul(2)),
                    seg: r2.seg,
                },
            );
        }
    }
}

/// FUN_10d0_048e (asm 0x048e-0x050e): build one region from the
/// (a, b) source pair into a fresh/reused builder. Opens the builder
/// ([`builder_open_094e`]) with `reuse` (the [bp+0xe] far: 0:0 from
/// 050f's in-place path, the out cell from the disjoint path — the
/// `66 6a 00` dword-0 push vs the [bp+0x10]/[bp+0xe] pushes), runs
/// [`combine_regions_0187`] with its ss builder local as the record,
/// restarts the builder on failure ([`restart_cursor_090a`], asm
/// 0x04e3-0x04ed), finalizes ([`builder_finish_0d4f`]) and returns its
/// dx:ax (the region handle). Returns 0:0 when the open failed
/// (asm 0x0504-0x0506). AL of 0187 gates the restart (asm 0x04df-0x04e1).
pub fn build_region_048e(
    api: &mut dyn Seg10d0Api,
    a: Far,
    b: Far,
    reuse: Far,
    ops: Far,
    base: Far,
    count: i32,
) -> Far {
    // ss frame: rec at [bp-0x1e] (frame_local models the [bp-0x20] slot)
    let rec = plus(api.frame_local(0x40), 2);
    if !builder_open_094e(api, rec, reuse) {
        return FNIL;
    }
    if !combine_regions_0187(api, a, b, rec, ops, base, count) {
        restart_cursor_090a(api, rec); // lcall 090a (asm 0x04e8)
    }
    builder_finish_0d4f(api, rec) // lcall 0d4f (asm 0x04f5); dx:ax passthrough
}

/// FUN_10d0_050f (asm 0x050f-0x0616): combine two rect/region cells
/// into `out`. Materializes both sources ([`region_materialize_0f4e`]
/// into fresh ss cells), and when both are live: in-place
/// (`out.far == rect_a.far || == rect_b.far`, dword compares, asm
/// 0x0565-0x0577) passes reuse = 0:0, otherwise reuse = `out` itself.
/// Commits the result via [`commit_region_070f`] and unlocks both
/// sources ([`unlock_101a`], asm 0x05e6-0x060d). Void retf.
pub fn combine_into_050f(
    api: &mut dyn Seg10d0Api,
    rect_a: Far,
    rect_b: Far,
    out: Far,
    ops: Far,
    base: Far,
    count: i32,
) {
    let cell_a = api.frame_local(0x12); // [bp-0x20]
    let r1 = region_materialize_0f4e(api, cell_a, rect_a);
    let cell_b = api.frame_local(0x12); // [bp-0x32]
    let r2 = region_materialize_0f4e(api, cell_b, rect_b);
    if r1 != FNIL && r2 != FNIL {
        // in-place test: out.far == rect_a.far || == rect_b.far — the
        // pushed ARG dwords compared (cmp dword [bp+0xe],[bp+6]/[bp+0xa])
        let reuse = if out == rect_a || out == rect_b { FNIL } else { out };
        let r = build_region_048e(api, r1, r2, reuse, ops, base, count);
        commit_region_070f(api, r, out);
    }
    if r1 != FNIL {
        unlock_101a(api, rect_a); // asm 0x05ed
    }
    if r2 != FNIL {
        unlock_101a(api, rect_b); // asm 0x0602
    }
}

/// FUN_10d0_0617 (asm 0x0617-0x0654): 050f with ops = `{SEL_42, 0x00}`
/// (mode-table 0; `push 0xffff` patched by the k=2 t1=42 fixup at
/// src 0x0633 + `push 0`). Arg words map 1:1 to 050f's frame.
pub fn combine_mode_0617(api: &mut dyn Seg10d0Api, rect_a: Far, rect_b: Far, out: Far, base: Far, count: i32) {
    combine_into_050f(api, rect_a, rect_b, out, Far { off: 0, seg: SEL_42 }, base, count);
}

/// FUN_10d0_0655 (asm 0x0655-0x0692): 050f with ops = `{SEL_42, 0x04}`
/// (mode-table 1; fixup site 0x0671).
pub fn combine_mode_0655(api: &mut dyn Seg10d0Api, rect_a: Far, rect_b: Far, out: Far, base: Far, count: i32) {
    combine_into_050f(api, rect_a, rect_b, out, Far { off: 4, seg: SEL_42 }, base, count);
}

/// FUN_10d0_0693 (asm 0x0693-0x06d0): 050f with ops = `{SEL_42, 0x08}`
/// (mode-table 2; fixup site 0x06af).
pub fn combine_mode_0693(api: &mut dyn Seg10d0Api, rect_a: Far, rect_b: Far, out: Far, base: Far, count: i32) {
    combine_into_050f(api, rect_a, rect_b, out, Far { off: 8, seg: SEL_42 }, base, count);
}

/// FUN_10d0_06d1 (asm 0x06d1-0x070e): 050f with ops = `{SEL_42, 0x0c}`
/// (mode-table 3; fixup site 0x06ed).
pub fn combine_mode_06d1(api: &mut dyn Seg10d0Api, rect_a: Far, rect_b: Far, out: Far, base: Far, count: i32) {
    combine_into_050f(api, rect_a, rect_b, out, Far { off: 0xc, seg: SEL_42 }, base, count);
}

/// FUN_10d0_070f (asm 0x070f-0x0771): commit a built region into the
/// `out` cell. `rgn`'s far (deref) names the new data; the first word
/// (sign-extended) is the byte length; the out cell's far block is
/// resized to it ([`Seg10d0Api::mem_resize_0e6c`]) and, when the error
/// word stayed 0 ([`Seg10d0Api::mem_error_029c`]), the data is copied
/// over it ([`Seg10d0Api::mem_copy_103c`], src = rgn data, dst = out
/// block — the (src, dst, len) law). Void retf.
pub fn commit_region_070f(api: &mut dyn Seg10d0Api, rgn: Far, out: Far) {
    let src = far_ptr(api, rgn); // les bx,[bp+6]; les bx, es:[bx]
    let size = far_u16(api, src) as i16 as u32; // movsx (asm 0x0727)
    let old = far_ptr(api, out);
    api.mem_resize_0e6c(old, size); // call 0e6c (asm 0x073a)
    if api.mem_error_029c() == 0 {
        // the 103c pushes re-derive *out AFTER the resize (asm 0x074f —
        // 0e6c may move the block and update the slot)
        let dst = far_ptr(api, out);
        api.mem_copy_103c(src, dst, size); // (src, dst, len) law
    }
}

/// FUN_10d0_0772 (asm 0x0772-0x0805): translate a region's scanlines
/// by (dx, dy) — dy into each scanline's y word, dx into the x run —
/// then unlock the record and relay
/// `FUN_1118_0cfe(*rec + 2, rec.seg, dx, dy)` (asm 0x07f5). The data
/// far comes from [`region_data_0f03`]; a null data skips the walk but
/// still relays (asm 0x07a5-0x07e5). Void retf.
pub fn translate_region_0772(api: &mut dyn Seg10d0Api, rec: Far, dx: u16, dy: u16) {
    let data = region_data_0f03(api, rec);
    if data != FNIL {
        let mut p = data;
        while far_u16(api, p) != REGION_END {
            // asm 0x07a9-0x07af: dy into the y word
            let y = far_u16(api, p).wrapping_add(dy);
            set_far_u16(api, p, y);
            p = plus(p, 2);
            while far_u16(api, p) != REGION_END {
                // asm 0x07b5-0x07bb: dx into each x
                let x = far_u16(api, p).wrapping_add(dx);
                set_far_u16(api, p, x);
                p = plus(p, 2);
            }
            p = plus(p, 2); // skip the END (asm 0x07c9)
        }
        unlock_101a(api, rec); // asm 0x07dd
    }
    let first = far_u16(api, rec);
    let rgn = Far { off: first.wrapping_add(2), seg: far_u16(api, plus(rec, 2)) };
    api.xlat_move_0cfe(rgn, dx, dy);
}

/// FUN_10d0_0806 (asm 0x0806-0x0842): zero the builder bbox
/// (+0x13/+0x15/+0x17/+0x19) and the valid byte (+0x12). Void retf.
pub fn reset_bbox_0806(api: &mut dyn Seg10d0Api, rec: Far) {
    set_far_u16(api, plus(rec, 0x19), 0);
    set_far_u16(api, plus(rec, 0x15), 0);
    set_far_u16(api, plus(rec, 0x17), 0);
    set_far_u16(api, plus(rec, 0x13), 0);
    set_far_u8(api, plus(rec, 0x12), 0);
}

/// FUN_10d0_0843 (asm 0x0843-0x08d1): fold (x, y) into the bbox.
/// First point seeds all four words and sets the valid byte; later
/// points min/max per axis with SIGNED compares (`jle/jge`). Void retf.
pub fn clamp_xy_0843(api: &mut dyn Seg10d0Api, rec: Far, x: i16, y: i16) {
    if api.ld8(plus(rec, 0x12)) == 0 {
        set_far_u16(api, plus(rec, 0x19), x as u16);
        set_far_u16(api, plus(rec, 0x15), x as u16);
        set_far_u16(api, plus(rec, 0x17), y as u16);
        set_far_u16(api, plus(rec, 0x13), y as u16);
        set_far_u8(api, plus(rec, 0x12), 1);
    } else {
        if (far_u16(api, plus(rec, 0x15)) as i16) > x {
            set_far_u16(api, plus(rec, 0x15), x as u16);
        }
        if (far_u16(api, plus(rec, 0x19)) as i16) < x {
            set_far_u16(api, plus(rec, 0x19), x as u16);
        }
        if (far_u16(api, plus(rec, 0x13)) as i16) > y {
            set_far_u16(api, plus(rec, 0x13), y as u16);
        }
        if (far_u16(api, plus(rec, 0x17)) as i16) < y {
            set_far_u16(api, plus(rec, 0x17), y as u16);
        }
    }
}

/// FUN_10d0_08d2 (asm 0x08d2-0x0909): fold x into the bbox x-range
/// (signed min/max, asm 0x08e9-0x0905). Void retf.
pub fn clamp_x_08d2(api: &mut dyn Seg10d0Api, rec: Far, x: i16) {
    if (far_u16(api, plus(rec, 0x15)) as i16) > x {
        set_far_u16(api, plus(rec, 0x15), x as u16);
    }
    if (far_u16(api, plus(rec, 0x19)) as i16) < x {
        set_far_u16(api, plus(rec, 0x19), x as u16);
    }
}

/// FUN_10d0_090a (asm 0x090a-0x094d): restart the builder cursor —
/// `cursor = {marker.lo + 0xa, marker.hi}` (word adds, asm 0x091e-0x0930),
/// current-y := END, bbox reset. Void retf.
pub fn restart_cursor_090a(api: &mut dyn Seg10d0Api, rec: Far) {
    let m_lo = far_u16(api, plus(rec, 8));
    let m_hi = far_u16(api, plus(rec, 0xa));
    set_far_u16(api, plus(rec, 0xe), m_hi);
    set_far_u16(api, plus(rec, 0xc), m_lo.wrapping_add(0xa));
    set_far_u16(api, plus(rec, 0x10), REGION_END);
    reset_bbox_0806(api, rec); // push cs/call (asm 0x0943)
}

/// FUN_10d0_094e (asm 0x094e-0x0a28): open the builder. Sets the
/// capacity dword to 0x2800; `src == 0:0` far-allocates 0x2800 bytes
/// ([`Seg10d0Api::alloc_a8_03dd`]), else resizes the existing block up
/// to 0x2800 when its size (dx:ax) is smaller (SIGNED compare,
/// asm 0x09ae-0x09b2) or adopts the size. On a live buffer: lock, park
/// it at `rec+0`, snapshot the locked block's first dword as the marker
/// (`rec+8`) and restart the cursor. Returns AL (1 opened, 0 failed).
pub fn builder_open_094e(api: &mut dyn Seg10d0Api, rec: Far, src: Far) -> bool {
    set_far_u32(api, plus(rec, 4), BUILDER_CAP);
    let mut buf = src;
    if buf == FNIL {
        buf = match api.alloc_a8_03dd(BUILDER_CAP) {
            Some(h) => h,
            None => FNIL, // dx:ax = 0:0 (asm 0x0983-0x0989)
        };
    } else {
        let sz = api.mem_size_0e33(buf);
        if (BUILDER_CAP as i32) > (sz as i32) {
            api.mem_resize_0e6c(buf, BUILDER_CAP); // asm 0x09c2
        } else {
            set_far_u32(api, plus(rec, 4), sz); // asm 0x09cf-0x09d3
        }
    }
    if buf != FNIL {
        api.mem_lock_0fd1(buf); // asm 0x09e5
        set_far_ptr(api, rec, buf);
        let data = far_ptr(api, rec);
        let marker = far_ptr(api, data);
        set_far_ptr(api, plus(rec, 8), marker); // asm 0x09fe-0x0a05
        restart_cursor_090a(api, rec); // push cs/call (asm 0x0a11)
        return true; // mov al,1 (asm 0x0a17)
    }
    false // mov al,0 (asm 0x0a20)
}

/// FUN_10d0_0a29 (asm 0x0a29-0x0a4d): 094e with a
/// 0:0 source — `push 0` twice (the `66 6a 00` dword) + rec far,
/// 8-byte frame. Returns AL passthrough.
pub fn builder_open_empty_0a29(api: &mut dyn Seg10d0Api, rec: Far) -> bool {
    builder_open_094e(api, rec, FNIL)
}

/// FUN_10d0_0a4e (asm 0x0a4e-0x0b78): reserve `words` words of builder
/// space. used = cursor − marker (32-bit borrow chain → the
/// sign-extended 16-bit difference, asm 0x0a6f-0x0a88); need =
/// movzx(words*2) (asm 0x0a8c-0x0a95). Grows (SIGNED `used+need >
/// cap`, asm 0x0aa4) by max(need, 0x2800): unlock, cap := used+need,
/// resize, error check (free + rec := 0:0 + AL=0 on failure,
/// asm 0x0b0e-0x0b29), relock, re-snapshot the marker and rebase the
/// cursor (`marker.lo + used.lo` word add, asm 0x0b51-0x0b63).
/// A null buffer returns AL=0 (asm 0x0b70).
pub fn builder_reserve_0a4e(api: &mut dyn Seg10d0Api, rec: Far, words: u16) -> bool {
    if far_u32(api, rec) == 0 {
        return false;
    }
    let cur = far_u16(api, plus(rec, 0xc));
    let m_lo = far_u16(api, plus(rec, 8));
    let used = (cur.wrapping_sub(m_lo) as i16) as i32; // sub/sbb/shl/shrd
    let mut need = (words as u16).wrapping_mul(2) as u32; // add ax,ax; movzx
    if used + need as i32 > far_u32(api, plus(rec, 4)) as i32 {
        if (need as i32) < BUILDER_CAP as i32 {
            need = BUILDER_CAP; // jge skip (asm 0x0aad-0x0ab7)
        }
        let buf = far_ptr(api, rec);
        api.mem_unlock_0fe6(buf); // asm 0x0ac9
        let new_cap = (used as u32).wrapping_add(need);
        set_far_u32(api, plus(rec, 4), new_cap); // asm 0x0adc
        api.mem_resize_0e6c(buf, new_cap); // asm 0x0af3
        if api.mem_error_029c() != 0 {
            api.mem_free_0ddd(buf); // asm 0x0b0e
            set_far_u32(api, rec, 0);
            return false;
        }
        api.mem_lock_0fd1(buf); // asm 0x0b34
        let data = far_ptr(api, rec);
        let marker = far_ptr(api, data);
        set_far_ptr(api, plus(rec, 8), marker); // asm 0x0b42-0x0b49
        let m_hi = far_u16(api, plus(rec, 0xa));
        let m_lo = far_u16(api, plus(rec, 8));
        set_far_u16(api, plus(rec, 0xe), m_hi);
        set_far_u16(api, plus(rec, 0xc), m_lo.wrapping_add(used as u16));
    }
    true // mov al,1 (asm 0x0b67)
}

/// FUN_10d0_0b79 (asm 0x0b79-0x0c55): emit one (value, mode) point.
/// Same mode: reserve 1 word, write the value at the cursor
/// (seg = rec[0xe], off = rec[0xc], cursor += 2), clamp x
/// ([`clamp_x_08d2`]). Mode change: reserve 3 words, flush an END when
/// the previous y wasn't END, write mode then value, clamp (x, y)
/// ([`clamp_xy_0843`]). Only the change branch updates `rec+0x10`
/// (the same-mode path jumps past asm 0x0c46). Void retf.
pub fn builder_emit_0b79(api: &mut dyn Seg10d0Api, rec: Far, value: u16, mode: u16) {
    let write = |api: &mut dyn Seg10d0Api, rec: Far, v: u16| {
        let seg = far_u16(api, plus(rec, 0xe));
        let off = far_u16(api, plus(rec, 0xc));
        set_far_u16(api, plus(rec, 0xc), off.wrapping_add(2));
        set_far_u16(api, Far { off, seg }, v);
    };
    if far_u16(api, plus(rec, 0x10)) == mode {
        if builder_reserve_0a4e(api, rec, 1) {
            write(api, rec, value);
            clamp_x_08d2(api, rec, value as i16); // push di (asm 0x0bc3)
        }
    } else if builder_reserve_0a4e(api, rec, 3) {
        if far_u16(api, plus(rec, 0x10)) != REGION_END {
            write(api, rec, REGION_END); // asm 0x0bf1-0x0c03
        }
        write(api, rec, mode); // asm 0x0c08-0x0c1d
        write(api, rec, value); // asm 0x0c20-0x0c32
        clamp_xy_0843(api, rec, value as i16, mode as i16); // asm 0x0c35-0x0c43
        set_far_u16(api, plus(rec, 0x10), mode); // asm 0x0c46-0x0c4c
    }
}

/// FUN_10d0_0c56 (asm 0x0c56-0x0cc3): start a new scanline — when the
/// current-y is END, reserve `reserve+1` words, write the y value,
/// park it at `rec+0x10`, and return the post-write cursor far
/// (dx:ax = {rec[0xe], rec[0xc]}, asm 0x0cac-0x0cb0). 0:0 otherwise.
pub fn builder_reserve_y_0c56(api: &mut dyn Seg10d0Api, rec: Far, value: u16, reserve: u16) -> Far {
    if far_u16(api, plus(rec, 0x10)) == REGION_END {
        if builder_reserve_0a4e(api, rec, reserve.wrapping_add(1)) {
            let seg = far_u16(api, plus(rec, 0xe));
            let off = far_u16(api, plus(rec, 0xc));
            set_far_u16(api, plus(rec, 0xc), off.wrapping_add(2));
            set_far_u16(api, Far { off, seg }, value);
            set_far_u16(api, plus(rec, 0x10), value);
            return Far {
                off: far_u16(api, plus(rec, 0xc)),
                seg: far_u16(api, plus(rec, 0xe)),
            };
        }
    }
    FNIL
}

/// FUN_10d0_0cc4 (asm 0x0cc4-0x0d4e): close the current scanline.
/// With a live y: when `cursor+2 < end.off` (unsigned `jae` skip) AND
/// `end[-2] == END`, clamp (x-at-cursor, y) and x = `end[-4]`, then
/// cursor := end; otherwise cursor -= 2. current-y := END either way.
/// Void retf.
pub fn builder_close_scan_0cc4(api: &mut dyn Seg10d0Api, rec: Far, end: Far) {
    if far_u16(api, plus(rec, 0x10)) != REGION_END {
        let c = far_u16(api, plus(rec, 0xc));
        if c.wrapping_add(2) < end.off && far_u16(api, plus(end, -2)) == REGION_END {
            let cursor = far_ptr(api, plus(rec, 0xc));
            let x = far_u16(api, cursor); // les bx, es:[bx+0xc]
            let y = far_u16(api, plus(rec, 0x10));
            clamp_xy_0843(api, rec, x as i16, y as i16); // asm 0x0d07-0x0d1f
            let x_end = far_u16(api, plus(end, -4));
            clamp_x_08d2(api, rec, x_end as i16); // asm 0x0d25-0x0d33
            // cursor := end — the ARG dword itself (mov eax,[bp+0xa]),
            // not memory at end
            let e = ((end.seg as u32) << 16) | end.off as u32;
            set_far_u32(api, plus(rec, 0xc), e); // asm 0x0d39-0x0d3d
        } else {
            set_far_u16(api, plus(rec, 0xc), c.wrapping_sub(2)); // asm 0x0cfa
        }
        set_far_u16(api, plus(rec, 0x10), REGION_END); // asm 0x0d45
    }
}

/// FUN_10d0_0d4f (asm 0x0d4f-0x0f02): finalize the builder into a
/// region handle. A null buffer returns 0:0 (asm 0x0d6a→0x0ef1). When
/// the cursor passed `marker+0xa` (unsigned `jbe` skip), flushes the
/// trailing END(s) via [`builder_reserve_0a4e`] (1 word for the END-y
/// case, 2 otherwise). The region is EMPTY (`data[0] := 0xa` and
/// data+2..+a zeroed) unless changed AND x2 > x1 AND y2 > y1 (signed,
/// asm 0x0e0f-0x0e2d); the real region copies the 8-byte bbox to
/// data+2 ([`Seg10d0Api::rtl_copy_480f`], cx=8), stores the byte
/// length `cursor − marker` (word sub) and rewrites 0x1c → 0xa
/// (asm 0x0eab-0x0eba). Unlocks, shrinks the block to the length word
/// (sign-extended) and returns the buffer far (dx:ax = rec.far,
/// asm 0x0ef4-0x0ef8).
pub fn builder_finish_0d4f(api: &mut dyn Seg10d0Api, rec: Far) -> Far {
    if far_u32(api, rec) == 0 {
        return FNIL;
    }
    let mut changed = false; // [bp-3]
    let m_lo = far_u16(api, plus(rec, 8));
    let m_hi = far_u16(api, plus(rec, 0xa));
    if far_u16(api, plus(rec, 0xc)) > m_lo.wrapping_add(0xa) {
        if far_u16(api, plus(rec, 0x10)) == REGION_END {
            if builder_reserve_0a4e(api, rec, 1) {
                let seg = far_u16(api, plus(rec, 0xe));
                let off = far_u16(api, plus(rec, 0xc));
                set_far_u16(api, plus(rec, 0xc), off.wrapping_add(2));
                set_far_u16(api, Far { off, seg }, REGION_END);
                changed = true; // asm 0x0e05
            }
        } else if builder_reserve_0a4e(api, rec, 2) {
            for _ in 0..2 {
                let seg = far_u16(api, plus(rec, 0xe));
                let off = far_u16(api, plus(rec, 0xc));
                set_far_u16(api, plus(rec, 0xc), off.wrapping_add(2));
                set_far_u16(api, Far { off, seg }, REGION_END);
            }
            changed = true; // asm 0x0dd5
        }
    }
    let x1 = far_u16(api, plus(rec, 0x15)) as i16;
    let y1 = far_u16(api, plus(rec, 0x13)) as i16;
    let x2 = far_u16(api, plus(rec, 0x19)) as i16;
    let y2 = far_u16(api, plus(rec, 0x17)) as i16;
    let data = far_ptr(api, plus(rec, 8)); // les bx, es:[bx+8]
    if !changed || x2 <= x1 || y2 <= y1 {
        // asm 0x0e2f-0x0e64: data+6, +2, +8, +4 := 0; data[0] := 0xa
        set_far_u16(api, plus(data, 6), 0);
        set_far_u16(api, plus(data, 2), 0);
        set_far_u16(api, plus(data, 8), 0);
        set_far_u16(api, plus(data, 4), 0);
        set_far_u16(api, data, EMPTY_REGION_LEN);
    } else {
        // asm 0x0e6b-0x0eba
        api.rtl_copy_480f(
            Far { off: m_lo.wrapping_add(2), seg: m_hi },
            plus(rec, 0x13),
            8,
        );
        let len = far_u16(api, plus(rec, 0xc)).wrapping_sub(m_lo);
        set_far_u16(api, data, len);
        if len == SINGLE_EMPTY_LEN {
            set_far_u16(api, data, EMPTY_REGION_LEN);
        }
    }
    let buf = far_ptr(api, rec);
    api.mem_unlock_0fe6(buf); // asm 0x0ec7
    let d = far_ptr(api, buf);
    let size = far_u16(api, d) as i16 as u32; // movsx (asm 0x0ed8)
    api.mem_resize_0e6c(buf, size); // asm 0x0ee9
    rec
}

/// FUN_10d0_0f03 (asm 0x0f03-0x0f4d): the region-data accessor. A null
/// cell, or a live one whose first word is <= 10 (SIGNED `jle`,
/// asm 0x0f25 — the empty/header-only region), yields 0:0. Otherwise
/// touches the handle ([`Seg10d0Api::mem_touch_0ffb`]) and returns
/// `{rec[0]+0xa, rec[2]}` — the data past the 10-byte header.
pub fn region_data_0f03(api: &mut dyn Seg10d0Api, rec: Far) -> Far {
    if rec == FNIL {
        return FNIL;
    }
    let h = far_ptr(api, rec);
    if (far_u16(api, h) as i16) <= EMPTY_REGION_LEN as i16 {
        return FNIL;
    }
    api.mem_touch_0ffb(rec); // asm 0x0f2d
    Far {
        off: far_u16(api, rec).wrapping_add(0xa),
        seg: far_u16(api, plus(rec, 2)),
    }
}

/// FUN_10d0_0f4e (asm 0x0f4e-0x1019): materialize the region-data far
/// for a rect/region cell. Runs [`region_data_0f03`] on `src_cell`;
/// when the cell is live and not yet a region, builds the two-scanline
/// rect region into `out` from the 10-byte header at `*src_cell`
/// (`{y0@+2, x1@+4, y1@+6, x2@+8}`): scanlines `{y0, x1, x2, END}` and
/// `{y1, x1, x2, END}` then the END terminator (asm 0x0f85-0x0fff) and
/// returns the cell's own far. Otherwise returns the data far
/// (dx:ax = [bp-6], possibly 0:0).
pub fn region_materialize_0f4e(api: &mut dyn Seg10d0Api, out: Far, src_cell: Far) -> Far {
    let data = region_data_0f03(api, src_cell); // call 0f03 (asm 0x0f67)
    if src_cell != FNIL && data == FNIL {
        let src = far_ptr(api, src_cell);
        let y0 = far_u16(api, plus(src, 2));
        let x1 = far_u16(api, plus(src, 4));
        let x2 = far_u16(api, plus(src, 8));
        let y1 = far_u16(api, plus(src, 6));
        set_far_u16(api, out, y0);
        set_far_u16(api, plus(out, 2), x1);
        set_far_u16(api, plus(out, 4), x2);
        set_far_u16(api, plus(out, 6), REGION_END);
        set_far_u16(api, plus(out, 8), y1);
        set_far_u16(api, plus(out, 0xa), x1);
        set_far_u16(api, plus(out, 0xc), x2);
        set_far_u16(api, plus(out, 0xe), REGION_END);
        set_far_u16(api, plus(out, 0x10), REGION_END);
        return src_cell; // mov eax,[bp+6] (asm 0x1005)
    }
    data
}

/// FUN_10d0_101a (asm 0x101a-0x103c): unlock forwarder to
/// `FUN_1120_0fe6` (4-byte frame). Void retf.
pub fn unlock_101a(api: &mut dyn Seg10d0Api, h: Far) {
    api.mem_unlock_0fe6(h); // asm 0x1031
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    /// Recording host: sparse far memory + a call log.
    #[derive(Default, Clone)]
    struct Rec {
        mem: BTreeMap<(u16, u16), u8>,
        calls: Vec<String>,
        reads: Vec<(u16, u16)>,
        bump: u32,
        fail_alloc: bool,
        error: u16,
        size_override: Option<u32>,
    }
    impl Rec {
        fn f(off: u32) -> Far {
            Far { off: off as u16, seg: (off >> 16) as u16 }
        }
        fn note(&mut self, what: &str, args: String) {
            self.calls.push(format!("{what} {args}"));
        }
        fn show(p: Far) -> String {
            format!("{:x}:{:x}", p.seg, p.off)
        }
        fn seed(&mut self, p: Far, bytes: &[u8]) {
            for (i, b) in bytes.iter().enumerate() {
                self.st8(plus(p, i as i32), *b);
            }
        }
        fn seed_words(&mut self, p: Far, words: &[u16]) {
            for (i, w) in words.iter().enumerate() {
                self.st16(plus(p, (i as i32) * 2), *w);
            }
        }
        fn words(&mut self, p: Far, n: usize) -> Vec<u16> {
            (0..n)
                .map(|i| {
                    let a = plus(p, (i as i32) * 2);
                    self.ld16(a)
                })
                .collect()
        }
        fn ld16(&mut self, p: Far) -> u16 {
            u16::from_le_bytes([self.ld8(p), self.ld8(plus(p, 1))])
        }
        fn st16(&mut self, p: Far, v: u16) {
            self.st8(p, v as u8);
            self.st8(plus(p, 1), (v >> 8) as u8);
        }
    }
    impl Seg10d0Api for Rec {
        fn ld8(&mut self, p: Far) -> u8 {
            self.reads.push((p.seg, p.off));
            *self.mem.get(&(p.seg, p.off)).unwrap_or(&0)
        }
        fn st8(&mut self, p: Far, v: u8) {
            self.mem.insert((p.seg, p.off), v);
        }
        fn frame_local(&mut self, bytes: u16) -> Far {
            self.bump += bytes as u32;
            Far { off: (0x9000 + self.bump) as u16, seg: 0x0031 }
        }
        fn alloc_a8_03dd(&mut self, size: u32) -> Option<Far> {
            self.note("alloc_a8_03dd", format!("{size:#x}"));
            if self.fail_alloc {
                return None;
            }
            Some(Far { off: 0x1234, seg: 0x21 })
        }
        fn mem_size_0e33(&mut self, h: Far) -> u32 {
            self.note("mem_size_0e33", Self::show(h));
            self.size_override.unwrap_or(0x4000)
        }
        fn mem_resize_0e6c(&mut self, h: Far, size: u32) {
            self.note("mem_resize_0e6c", format!("{} {size:#x}", Self::show(h)));
        }
        fn mem_error_029c(&mut self) -> u16 {
            self.error
        }
        fn mem_lock_0fd1(&mut self, h: Far) {
            self.note("mem_lock_0fd1", Self::show(h));
        }
        fn mem_unlock_0fe6(&mut self, h: Far) {
            self.note("mem_unlock_0fe6", Self::show(h));
        }
        fn mem_free_0ddd(&mut self, h: Far) {
            self.note("mem_free_0ddd", Self::show(h));
        }
        fn mem_touch_0ffb(&mut self, h: Far) {
            self.note("mem_touch_0ffb", Self::show(h));
        }
        fn mem_copy_103c(&mut self, src: Far, dst: Far, len: u32) {
            self.note(
                "mem_copy_103c",
                format!("{} {} {len:#x}", Self::show(src), Self::show(dst)),
            );
        }
        fn rtl_copy_480f(&mut self, dst: Far, src: Far, count: u16) {
            self.note(
                "rtl_copy_480f",
                format!("{} {} {count:#x}", Self::show(dst), Self::show(src)),
            );
            // real semantics for tests: copy count bytes
            for i in 0..count {
                let b = self.ld8(plus(src, i as i32));
                self.st8(plus(dst, i as i32), b);
            }
        }
        fn xlat_move_0cfe(&mut self, rgn: Far, dx: u16, dy: u16) {
            self.note(
                "xlat_move_0cfe",
                format!("{} {dx:#x} {dy:#x}", Self::show(rgn)),
            );
        }
    }

    fn rec() -> Rec {
        Rec::default()
    }

    #[test]
    fn fn_0000_writes_end_sentinel() {
        let mut h = rec();
        sentinel_0000(&mut h, Rec::f(0x1000));
        assert_eq!(h.ld16(Rec::f(0x1000)), REGION_END);
    }

    #[test]
    fn fn_001d_merges_two_sorted_lists() {
        let mut h = rec();
        // src1 = [1,3,5,E] @ 2:0x10, src2 = [2,3,4,E] @ 2:0x20, out @ 2:0x40
        let s1 = Far { off: 0x10, seg: 2 };
        let s2 = Far { off: 0x20, seg: 2 };
        let out = Far { off: 0x40, seg: 2 };
        h.seed_words(s1, &[1, 3, 5, REGION_END]);
        h.seed_words(s2, &[2, 3, 4, REGION_END]);
        let r = merge_lists_001d(&mut h, s1, s2, out, (out.off + 0x10) as u32);
        // the equal word (3) is consumed by BOTH sides without a store
        // (asm 0x003d-0x0047: the equal path only advances) — the shared
        // span boundary is dropped
        assert_eq!(h.words(out, 6), vec![1, 2, 4, 5, REGION_END, 0]);
        // returns the ADVANCED src2 (dx:ax = {seg, off past END})
        assert_eq!(r, Far { off: 0x28, seg: 2 });
    }

    #[test]
    fn fn_001d_limit_hit_returns_null() {
        let mut h = rec();
        let s1 = Far { off: 0x10, seg: 2 };
        let s2 = Far { off: 0x20, seg: 2 };
        let out = Far { off: 0x40, seg: 2 };
        h.seed_words(s1, &[1, 3, 5, REGION_END]);
        h.seed_words(s2, &[2, 3, 4, REGION_END]);
        // limit = out.off + 4: the third write (out.off+4 >= limit) stops it
        let r = merge_lists_001d(&mut h, s1, s2, out, (out.off + 4) as u32);
        assert_eq!(r, FNIL);
        assert_eq!(h.words(out, 2), vec![1, 2]);
    }

    #[test]
    fn fn_00a9_union_table0() {
        let mut h = rec();
        // A = [10,20,E] @ 3:0x10, B = [15,E] @ 3:0x20, table0 @ 3:0x30
        let a = Far { off: 0x10, seg: 3 };
        let b = Far { off: 0x20, seg: 3 };
        let ops = Far { off: 0x30, seg: 3 };
        let out = Far { off: 0x40, seg: 3 };
        h.seed_words(a, &[10, 20, REGION_END]);
        h.seed_words(b, &[15, REGION_END]);
        h.seed(ops, &MODE_TABLES[0]);
        let n = combine_scan_00a9(&mut h, a, b, out, (out.off + 0x10) as u32, ops);
        assert_eq!(h.words(out, 4), vec![10, 15, 20, REGION_END]);
        assert_eq!(n, 4);
    }

    #[test]
    fn fn_00a9_intersect_table1() {
        let mut h = rec();
        let a = Far { off: 0x10, seg: 3 };
        let b = Far { off: 0x20, seg: 3 };
        let ops = Far { off: 0x30, seg: 3 };
        let out = Far { off: 0x40, seg: 3 };
        h.seed_words(a, &[10, 20, 30, REGION_END]);
        h.seed_words(b, &[15, 20, 25, REGION_END]);
        h.seed(ops, &MODE_TABLES[1]);
        let n = combine_scan_00a9(&mut h, a, b, out, (out.off + 0x10) as u32, ops);
        // hand trace: st chain 1(op0 no) → 3(op1 emit 15) → 0(op0 emit 20)
        // → 2(op0 no) → 3(op1 emit 30) → END
        assert_eq!(h.words(out, 4), vec![15, 20, 30, REGION_END]);
        assert_eq!(n, 4);
    }

    #[test]
    fn fn_00a9_limit_stops_a_write_with_zero() {
        let mut h = rec();
        let a = Far { off: 0x10, seg: 3 };
        let b = Far { off: 0x20, seg: 3 };
        let ops = Far { off: 0x30, seg: 3 };
        let out = Far { off: 0x40, seg: 3 };
        h.seed_words(a, &[10, 20, REGION_END]);
        h.seed_words(b, &[15, REGION_END]);
        h.seed(ops, &MODE_TABLES[0]);
        // limit = out.off + 2: the FIRST emit is allowed, then 0
        let n = combine_scan_00a9(&mut h, a, b, out, (out.off + 2) as u32, ops);
        assert_eq!(n, 0);
        assert_eq!(h.ld16(out), 10);
    }

    /// Builds a live builder record through [`builder_open_094e`] with
    /// the marker far pointing at seg 0x30 off 0x40, cursor at 0x4a.
    fn open_builder(h: &mut Rec) -> Far {
        let rec = Far { off: 0x80, seg: 5 };
        // the locked block's first dword = the marker {0x40, 0x30}
        h.seed_words(Far { off: 0x1234, seg: 0x21 }, &[0x40, 0x30]);
        assert!(builder_open_094e(h, rec, FNIL));
        rec
    }

    #[test]
    fn fn_094e_opens_a_fresh_builder() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        assert_eq!(h.calls[0], "alloc_a8_03dd 0x2800");
        assert_eq!(h.calls[1], "mem_lock_0fd1 21:1234");
        // rec fields: buf far, cap, marker, cursor = marker.lo+0xa
        assert_eq!(far_u32(&mut h, rec), 0x0021_1234);
        assert_eq!(far_u32(&mut h, plus(rec, 4)), BUILDER_CAP);
        assert_eq!(far_u32(&mut h, plus(rec, 8)), 0x0030_0040);
        assert_eq!(far_u16(&mut h, plus(rec, 0xc)), 0x4a);
        assert_eq!(far_u16(&mut h, plus(rec, 0xe)), 0x30);
        assert_eq!(far_u16(&mut h, plus(rec, 0x10)), REGION_END);
        // bbox zeroed + valid byte 0
        assert_eq!(far_u16(&mut h, plus(rec, 0x13)), 0);
        assert_eq!(h.ld8(plus(rec, 0x12)), 0);
    }

    #[test]
    fn fn_094e_reuses_and_grows_a_small_block() {
        let mut h = rec();
        let rec_cell = Far { off: 0x80, seg: 5 };
        let src = Far { off: 0x40, seg: 7 };
        assert!(builder_open_094e(&mut h, rec_cell, src));
        assert_eq!(
            h.calls,
            vec![
                "mem_size_0e33 7:40".to_string(),   // 0x4000 >= 0x2800
                "mem_lock_0fd1 7:40".to_string(),   // adopts the src size
            ]
        );
        // cap dword := the src size (0x4000), marker := *src (= 0)
        assert_eq!(far_u32(&mut h, plus(rec_cell, 4)), 0x4000);
        // grow branch: seed a small size
        let mut h2 = rec();
        h2.size_override = Some(0x1000);
        assert!(builder_open_094e(&mut h2, rec_cell, src));
        assert_eq!(
            h2.calls[1],
            "mem_resize_0e6c 7:40 0x2800".to_string(),
            "0x2800 > 0x1000 → resize up"
        );
        assert_eq!(far_u32(&mut h2, plus(rec_cell, 4)), BUILDER_CAP);
    }

    #[test]
    fn fn_0a29_is_094e_with_a_null_source() {
        let mut h = rec();
        let rec = Far { off: 0x80, seg: 5 };
        h.seed_words(Far { off: 0x1234, seg: 0x21 }, &[0x40, 0x30]);
        assert!(builder_open_empty_0a29(&mut h, rec));
        assert_eq!(h.calls[0], "alloc_a8_03dd 0x2800");
    }

    #[test]
    fn fn_0a4e_skips_when_capacity_suffices() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        assert!(builder_reserve_0a4e(&mut h, rec, 4));
        assert!(h.calls.iter().all(|c| !c.starts_with("mem_resize")),);
        // cursor unmoved
        assert_eq!(far_u16(&mut h, plus(rec, 0xc)), 0x4a);
    }

    #[test]
    fn fn_0a4e_grows_by_the_0x2800_minimum_and_rebases() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        // used = 0x4a - 0x40 = 0xa; ask for 0x2000 words → need 0x4000
        // ≥ the 0x2800 floor → grow to used + need = 0x400a
        assert!(builder_reserve_0a4e(&mut h, rec, 0x2000));
        let n = h.calls.len();
        assert_eq!(h.calls[n - 2], "mem_resize_0e6c 21:1234 0x400a");
        assert_eq!(h.calls[n - 1], "mem_lock_0fd1 21:1234");
        assert_eq!(far_u32(&mut h, plus(rec, 4)), 0x400a);
        // relock re-snapshots the marker and rebases the cursor
        assert_eq!(far_u16(&mut h, plus(rec, 0xe)), 0x30);
        assert_eq!(far_u16(&mut h, plus(rec, 0xc)), 0x4a);
    }

    #[test]
    fn fn_0a4e_grow_failure_frees_and_nils() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        h.error = 0xff94;
        assert!(!builder_reserve_0a4e(&mut h, rec, 0x2000));
        assert_eq!(h.calls.last().unwrap(), "mem_free_0ddd 21:1234");
        assert_eq!(far_u32(&mut h, rec), 0);
    }

    #[test]
    fn fn_0b79_same_mode_appends_and_clamps_x() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        // park a current-y (as 0c56 would)
        set_far_u16(&mut h, plus(rec, 0x10), 5);
        builder_emit_0b79(&mut h, rec, 10, 5);
        // value written at the cursor (0x30:0x4a), cursor +2
        assert_eq!(h.ld16(Far { off: 0x4a, seg: 0x30 }), 10);
        assert_eq!(far_u16(&mut h, plus(rec, 0xc)), 0x4c);
        // the same-mode path clamps through 08d2 ONLY — a max-side fold:
        // x2 := 10 while x1 and the valid byte stay untouched (0843's
        // seeding belongs to the mode-change path)
        assert_eq!(far_u16(&mut h, plus(rec, 0x15)), 0);
        assert_eq!(far_u16(&mut h, plus(rec, 0x19)), 10);
        assert_eq!(h.ld8(plus(rec, 0x12)), 0);
        // current-y NOT updated on the same-mode path
        assert_eq!(far_u16(&mut h, plus(rec, 0x10)), 5);
    }

    #[test]
    fn fn_0b79_mode_change_flushes_end_then_mode_value() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        set_far_u16(&mut h, plus(rec, 0x10), 5);
        builder_emit_0b79(&mut h, rec, 12, 7);
        // END + mode + value at 0x4a/0x4c/0x4e, cursor → 0x50
        assert_eq!(h.words(Far { off: 0x4a, seg: 0x30 }, 3), vec![REGION_END, 7, 12]);
        assert_eq!(far_u16(&mut h, plus(rec, 0xc)), 0x50);
        assert_eq!(far_u16(&mut h, plus(rec, 0x10)), 7);
        assert_eq!(far_u16(&mut h, plus(rec, 0x15)), 12);
        assert_eq!(far_u16(&mut h, plus(rec, 0x17)), 7);
    }

    #[test]
    fn fn_0c56_starts_a_scanline_and_returns_the_cursor() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        let r = builder_reserve_y_0c56(&mut h, rec, 5, 3);
        // y written at 0x30:0x4a, returns the post-write cursor
        assert_eq!(h.ld16(Far { off: 0x4a, seg: 0x30 }), 5);
        assert_eq!(r, Far { off: 0x4c, seg: 0x30 });
        assert_eq!(far_u16(&mut h, plus(rec, 0x10)), 5);
        // second call is a no-op (current-y live)
        assert_eq!(builder_reserve_y_0c56(&mut h, rec, 6, 3), FNIL);
    }

    #[test]
    fn fn_0cc4_flush_clamps_and_parks_the_cursor_at_end() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        let r = builder_reserve_y_0c56(&mut h, rec, 5, 3).off;
        // merged data written past the y word: [10, 20, END] at r2
        h.seed_words(Far { off: r, seg: 0x30 }, &[10, 20, REGION_END]);
        set_far_u16(&mut h, plus(rec, 0xc), r);
        let end = Far { off: r + 6, seg: 0x30 };
        builder_close_scan_0cc4(&mut h, rec, end);
        // cursor +2 < end AND end[-2] == END → clamp(x@cursor=10, y=5),
        // x = end[-4] = 20, cursor := end
        assert_eq!(far_u16(&mut h, plus(rec, 0x15)), 10);
        assert_eq!(far_u16(&mut h, plus(rec, 0x19)), 20);
        assert_eq!(far_u16(&mut h, plus(rec, 0x13)), 5);
        assert_eq!(far_u16(&mut h, plus(rec, 0xc)), end.off);
        assert_eq!(far_u16(&mut h, plus(rec, 0x10)), REGION_END);
    }

    #[test]
    fn fn_0cc4_boundary_miss_steps_back_two() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        let r = builder_reserve_y_0c56(&mut h, rec, 5, 3).off;
        set_far_u16(&mut h, plus(rec, 0xc), r + 4);
        let end = Far { off: r + 4, seg: 0x30 }; // cursor+2 < end false
        builder_close_scan_0cc4(&mut h, rec, end);
        assert_eq!(far_u16(&mut h, plus(rec, 0xc)), r + 2);
        assert_eq!(far_u16(&mut h, plus(rec, 0x10)), REGION_END);
    }

    #[test]
    fn fn_0d4f_empty_region_law() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        // no points: cursor (0x4a) <= marker+0xa (0x4a) → no flush,
        // bbox invalid → the empty-region write into the marker far
        let r = builder_finish_0d4f(&mut h, rec);
        assert_eq!(r, rec);
        let data = Far { off: 0x40, seg: 0x30 };
        assert_eq!(h.words(data, 5), vec![0xa, 0, 0, 0, 0]);
        // unlock + shrink to the length word
        assert!(h.calls.iter().any(|c| *c == "mem_unlock_0fe6 21:1234"));
        assert_eq!(h.calls.last().unwrap(), "mem_resize_0e6c 21:1234 0xa");
    }

    #[test]
    fn fn_0d4f_real_region_copies_bbox_and_length() {
        let mut h = rec();
        let rec = open_builder(&mut h);
        // builder state as 0c56 + 00a9 + 0cc4 would leave it for a
        // two-scanline region: y@0x4a, [10..20] runs, cursor past the
        // flushed END
        h.seed_words(Far { off: 0x4a, seg: 0x30 }, &[5, 10, 20, REGION_END, REGION_END]);
        set_far_u16(&mut h, plus(rec, 0xc), 0x54); // cursor past the data
        clamp_xy_0843(&mut h, rec, 10, 5);
        clamp_x_08d2(&mut h, rec, 20);
        clamp_xy_0843(&mut h, rec, 10, 7); // second scanline y=7
        let r = builder_finish_0d4f(&mut h, rec);
        assert_eq!(r, rec);
        let data = Far { off: 0x40, seg: 0x30 };
        // flush END at 0x54 → cursor 0x56; len = 0x56 - 0x40 = 0x16
        assert_eq!(far_u16(&mut h, plus(rec, 0xc)), 0x56);
        assert_eq!(h.ld16(data), 0x16);
        assert_eq!(
            h.words(plus(data, 2), 4),
            vec![5, 10, 7, 20],
            "rtl_copy_480f(dst=data+2, src=rec+0x13, 8) — byte-verbatim (y1, x1, y2, x2)"
        );
        assert!(h.calls.iter().any(|c| *c == "rtl_copy_480f 30:42 5:93 0x8"));
        assert_eq!(h.calls.last().unwrap(), "mem_resize_0e6c 21:1234 0x16");
    }

    #[test]
    fn fn_0d4f_null_buffer_returns_null() {
        let mut h = rec();
        let rec = Far { off: 0x80, seg: 5 };
        assert_eq!(builder_finish_0d4f(&mut h, rec), FNIL);
    }

    #[test]
    fn fn_0f03_gates_on_the_length_word() {
        let mut h = rec();
        let rec = Far { off: 0x80, seg: 5 };
        assert_eq!(region_data_0f03(&mut h, FNIL), FNIL);
        // *rec = {0x40, 3}, *h = 0xa (empty) → 0
        h.seed_words(rec, &[0x40, 3]);
        h.seed_words(Far { off: 0x40, seg: 3 }, &[0xa]);
        assert_eq!(region_data_0f03(&mut h, rec), FNIL);
        // length 0x14 → {off+0xa, seg} + the touch call
        h.seed_words(Far { off: 0x40, seg: 3 }, &[0x14]);
        assert_eq!(region_data_0f03(&mut h, rec), Far { off: 0x4a, seg: 3 });
        assert_eq!(h.calls.last().unwrap(), "mem_touch_0ffb 5:80");
    }

    #[test]
    fn fn_0f4e_materializes_a_rect_region() {
        let mut h = rec();
        let out = Far { off: 0x80, seg: 6 };
        let cell = Far { off: 0x40, seg: 6 };
        // cell.far = header @ 6:0x100; the first word gates 0f03 (<= 0xa
        // = a rect cell, not a finalized region): {type=0xa, y0=5, x1=10,
        // y1=7, x2=20}
        h.seed_words(cell, &[0x100, 6]);
        h.seed_words(Far { off: 0x100, seg: 6 }, &[0xa, 5, 10, 7, 20]);
        let r = region_materialize_0f4e(&mut h, out, cell);
        assert_eq!(r, cell);
        assert_eq!(
            h.words(out, 9),
            vec![5, 10, 20, REGION_END, 7, 10, 20, REGION_END, REGION_END]
        );
    }

    #[test]
    fn fn_0f4e_passes_through_an_existing_region() {
        let mut h = rec();
        let out = Far { off: 0x80, seg: 6 };
        let cell = Far { off: 0x40, seg: 6 };
        h.seed_words(cell, &[0x100, 6]);
        // *cell.far first word 0x14 > 0xa → data far, no writes to out
        h.seed_words(Far { off: 0x100, seg: 6 }, &[0x14]);
        assert_eq!(
            region_materialize_0f4e(&mut h, out, cell),
            Far { off: 0x10a, seg: 6 }
        );
        assert_eq!(h.words(out, 9), vec![0; 9]);
    }

    #[test]
    fn fn_101a_unlocks() {
        let mut h = rec();
        unlock_101a(&mut h, Far { off: 0x2100, seg: 0x21 });
        assert_eq!(h.calls, vec!["mem_unlock_0fe6 21:2100".to_string()]);
    }

    #[test]
    fn fn_070f_resizes_and_copies_into_the_out_block() {
        let mut h = rec();
        let rgn = Far { off: 0x30, seg: 8 }; // builder rec: *rgn = data far
        let out = Far { off: 0x40, seg: 8 }; // out cell: *out = old block far
        h.seed_words(rgn, &[0x50, 8]);
        h.seed_words(out, &[0x60, 9]);
        h.seed_words(Far { off: 0x50, seg: 8 }, &[0x14]); // new data len word
        commit_region_070f(&mut h, rgn, out);
        assert_eq!(h.calls[0], "mem_resize_0e6c 9:60 0x14");
        assert_eq!(
            h.calls[1],
            "mem_copy_103c 8:50 9:60 0x14",
            "103c(src=rgn data, dst=out block, len)"
        );
    }

    #[test]
    fn fn_0772_translates_scanlines_and_relays() {
        let mut h = rec();
        let rec = Far { off: 0x30, seg: 8 }; // *rec = data far {0x50, 8}
        h.seed_words(rec, &[0x50, 8]);
        // region image: the 10-byte header (0f03 returns data = +0xa)
        // then the scanline list
        h.seed_words(
            Far { off: 0x50, seg: 8 },
            &[
                0x20, 0, 0, 0, 0, // header
                5, 10, 20, REGION_END, // scanline 0
                7, 12, 22, REGION_END, // scanline 1
                REGION_END,
            ],
        );
        translate_region_0772(&mut h, rec, 3, 4);
        assert_eq!(
            h.words(Far { off: 0x50, seg: 8 }, 14),
            vec![
                0x20, 0, 0, 0, 0,
                9, // y + dy
                13, 23, REGION_END, // x + dx
                11, 15, 25, REGION_END,
                REGION_END,
            ]
        );
        assert!(h.calls.iter().any(|c| *c == "mem_unlock_0fe6 8:30"));
        assert_eq!(
            h.calls.last().unwrap(),
            "xlat_move_0cfe 8:52 0x3 0x4",
            "*rec + 2 relayed with (dx, dy)"
        );
    }

    /// Full 0187 end-to-end (hand-traced): two single-scanline sources,
    /// mode-table-0 ops. Builder data at seg 0x30: y=5 @0x4a, the merged
    /// [10,20,END] @0x4c, clamped x-bbox, then the 0d4f empty law
    /// (single scanline → y2 == y1 → empty region).
    #[test]
    fn fn_0187_single_scanline_combine_end_to_end() {
        let mut h = rec();
        h.seed_words(Far { off: 0x1234, seg: 0x21 }, &[0x40, 0x30]);
        let builder = Far { off: 0x80, seg: 5 };
        assert!(builder_open_094e(&mut h, builder, FNIL));
        // src1 = [5, 10, 20, END] @ 9:0x10; src2 = [7, 12, 22, END] @ 9:0x20
        let src1 = Far { off: 0x10, seg: 9 };
        let src2 = Far { off: 0x20, seg: 9 };
        h.seed_words(src1, &[5, 10, 20, REGION_END, REGION_END]);
        h.seed_words(src2, &[7, 12, 22, REGION_END, REGION_END]);
        // base @ 9:0x40, count = 24 (one scanline: 24/6 = 4), stride 8
        let base = Far { off: 0x40, seg: 9 };
        let ops = Far { off: 0x30, seg: 3 };
        h.seed(ops, &MODE_TABLES[0]);
        // segment 42's table 0 lives at {SEL_42, 0} in the binary — the
        // second 00a9 pass reads it (the k=2-patched selector)
        h.seed(Far { off: 0, seg: SEL_42 }, &MODE_TABLES[0]);
        let ok = combine_regions_0187(&mut h, src1, src2, builder, ops, base, 24);
        assert!(ok);
        // Round 1 (y 5 < 7, src1-only branch): 001d merges src1's x-run
        // [10,20] with the empty s3 area; 00a9 folds s0/s1 → [10,20,END];
        // 0c56 commits y=5 and the second pass (ops = {SEL_42, 0} = table
        // 0) copies [10,20,END] into the builder; 0cc4 clamps x=[10,20].
        // Round 2 (src1 now END, src2 = 7): src2-only branch merges
        // [12,22] and the 00a9 overwrites the s2 area at base+0x10 — the
        // third init sentinel does NOT survive (byte truth) — and its
        // y=7 reserve is rejected while the current-y is live.
        // Round 3: both sources read END → al=1.
        assert_eq!(h.ld16(base), REGION_END);
        assert_eq!(h.ld16(plus(base, 8)), REGION_END);
        assert_eq!(
            h.words(plus(base, 16), 4),
            vec![10, 12, 20, 22],
            "round-2 merge overwrites the base+0x10 area past its limit"
        );
        assert_eq!(h.ld16(Far { off: 0x4a, seg: 0x30 }), 5);
        assert_eq!(
            h.words(Far { off: 0x4c, seg: 0x30 }, 3),
            vec![10, 20, REGION_END]
        );
        assert_eq!(far_u16(&mut h, plus(builder, 0x15)), 10);
        assert_eq!(far_u16(&mut h, plus(builder, 0x19)), 20);
        assert_eq!(far_u16(&mut h, plus(builder, 0x13)), 5);
        assert_eq!(far_u16(&mut h, plus(builder, 0x17)), 5);
        assert_eq!(h.ld8(plus(builder, 0x12)), 1);
        // cursor parked at the scanline end (0x4c + 6), current-y := END
        assert_eq!(far_u16(&mut h, plus(builder, 0xc)), 0x52);
        assert_eq!(far_u16(&mut h, plus(builder, 0x10)), REGION_END);
        // no dispose along the way
        assert!(!h.calls.iter().any(|c| c.contains("mem_free_0ddd")));
        // finalize: bbox y2(5) <= y1(5) (round 2's y=7 never committed) →
        // the EMPTY region law
        assert_eq!(builder_finish_0d4f(&mut h, builder), builder);
        assert_eq!(h.words(Far { off: 0x40, seg: 0x30 }, 5), vec![0xa, 0, 0, 0, 0]);
    }

    /// 048e + 050f arg-plumbing: the reuse far lands as pushed
    /// (disjoint → the out cell reaches 094e; in-place → 0:0), and the
    /// wrappers' ops fars read the SEL_42 mode-table windows.
    #[test]
    fn fn_048e_and_050f_arg_plumbing() {
        let mut h = rec();
        h.seed_words(Far { off: 0x1234, seg: 0x21 }, &[0x40, 0x30]);
        // proper region cells: *cell = {image far}, image = a 2-scanline
        // region image (header word 0x24 = 10 + 2×(4 words) + END = 0x2a?:
        // 0xa header + 2×8-byte scanlines + 2-byte END = 0x1c → not 0x1c
        // (that would rewrite to empty); any value > 0xa passes 0f03.
        let a = Far { off: 0x10, seg: 9 };
        h.seed_words(a, &[0x00, 9]);
        h.seed_words(
            Far { off: 0x100, seg: 9 },
            &[0x14, 5, 10, 20, REGION_END, 7, 10, 20, REGION_END, REGION_END],
        );
        let b = Far { off: 0x20, seg: 9 };
        h.seed_words(b, &[0x00, 9]);
        h.seed_words(
            Far { off: 0x200, seg: 9 },
            &[0x14, 6, 11, 21, REGION_END, 8, 11, 21, REGION_END, REGION_END],
        );
        let out = Far { off: 0x30, seg: 9 };
        let base = Far { off: 0x40, seg: 9 };
        let ops = Far { off: 0x30, seg: 3 };
        h.seed(ops, &MODE_TABLES[0]);
        // disjoint path: out cell is its own thing → 048e's reuse = out,
        // so 094e takes the non-alloc branch (mem_size on the out far)
        combine_into_050f(&mut h, a, b, out, ops, base, 24);
        assert!(
            !h.calls.iter().any(|c| c == "alloc_a8_03dd 0x2800"),
            "reuse = out → no fresh alloc"
        );
        assert!(h.calls.iter().any(|c| c == "mem_size_0e33 9:30"));
        // in-place path: out.far == a.far → reuse = 0:0 → fresh alloc
        // (the check compares the pushed VALUES, so rebind out itself)
        let out = Far { off: 0x10, seg: 9 };
        combine_into_050f(&mut h, a, b, out, ops, base, 24);
        assert!(h.calls.iter().any(|c| c == "alloc_a8_03dd 0x2800"));
        // both runs unlocked both sources
        assert!(h.calls.iter().any(|c| *c == "mem_unlock_0fe6 9:10"));
        assert!(h.calls.iter().any(|c| *c == "mem_unlock_0fe6 9:20"));
    }

    /// The four wrappers select their mode-table window in segment
    /// 0x1148 (the k=2-patched selector): 00a9's byte reads land at
    /// `{SEL_42, mode+state}`.
    #[test]
    fn wrappers_read_their_sel42_mode_windows() {
        let mk = |h: &mut Rec| {
            h.seed_words(Far { off: 0x1234, seg: 0x21 }, &[0x40, 0x30]);
            let a = Far { off: 0x10, seg: 9 };
            h.seed_words(a, &[0x100, 9]);
            h.seed_words(
                Far { off: 0x100, seg: 9 },
                &[0x14, 5, 10, 20, REGION_END, 7, 10, 20, REGION_END, REGION_END],
            );
            let b = Far { off: 0x20, seg: 9 };
            h.seed_words(b, &[0x200, 9]);
            h.seed_words(
                Far { off: 0x200, seg: 9 },
                &[0x14, 6, 11, 21, REGION_END, 8, 11, 21, REGION_END, REGION_END],
            );
            (a, b)
        };
        for (mode, off) in [(0u16, 0u16), (4, 4), (8, 8), (0xc, 0xc)] {
            let mut h = rec();
            let (a, b) = mk(&mut h);
            let out = Far { off: 0x30, seg: 9 };
            let base = Far { off: 0x40, seg: 9 };
            match mode {
                0 => combine_mode_0617(&mut h, a, b, out, base, 24),
                4 => combine_mode_0655(&mut h, a, b, out, base, 24),
                8 => combine_mode_0693(&mut h, a, b, out, base, 24),
                _ => combine_mode_06d1(&mut h, a, b, out, base, 24),
            }
            // the wrapper's ops reads stay inside its window
            let win: Vec<_> = h
                .reads
                .iter()
                .filter(|(s, o)| *s == SEL_42 && *o >= off && *o < off + 4)
                .map(|(_, o)| *o - off)
                .collect();
            assert!(!win.is_empty(), "mode {mode}: ops window untouched");
        }
        // 0617 (mode 0) never reads past its own window
        let mut h = rec();
        let (a, b) = mk(&mut h);
        let out = Far { off: 0x30, seg: 9 };
        let base = Far { off: 0x40, seg: 9 };
        combine_mode_0617(&mut h, a, b, out, base, 24);
        assert!(
            h.reads.iter().all(|(s, o)| *s != SEL_42 || *o < 4),
            "mode-0 ops reads stay in [0x1148:0..4]"
        );
    }
}
