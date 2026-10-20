//! hwh-host::hh16_tails — HH16.EXE wave-31 tail sweep: the last 50
//! decomp-defined ids across 16 segments (1008, 1028, 1038, 1048, 1050,
//! 1058, 1060, 1068, 1070, 1078, 1090, 10c8, 10f8, 1100, 1108, 1118),
//! ported 1:1 from decomp + raw asm.
//!
//! # Provenance / pin law
//!
//! Every body below was disassembled from `iso_extract/HH16.EXE` with
//! `tools/dis_ne.py --base 3` (HH16 segment table: decomp `Segment: N`
//! annotations ↔ table row N+2, i.e. cite label `0x1000 + 8*(N-1)` →
//! row N+2; verified against the decomp annotations seg8 ↔ file 0x15800
//! = dis_ne row 10, and against every body's Borland smart prologue
//! `8c d0 90 45 55 8b ec` landing exactly on its decomp offset). The
//! per-segment NE fixup block (`word count` + count×8 `<BBHHH>` records
//! {kind, flags, src, t1, toff} directly after the segment data) resolves
//! every lazy `lcall 0:0xffff`: flags bit0 clear → internal far target
//! `0x1000 + 8*(t1-1) : toff` (t1=1/toff=0x41cb = the `__stkchk`
//! stack-check call), flags bit0 set → a Windows/RTL import by
//! module+ordinal. Import identities are cited from the decomp (Ghidra
//! resolved the same fixups); raw ordinals are kept in the seams.
//!
//! Stack-check prologues (`xor ax,ax` / `mov ax,N` + `lcall 1000:41cb`)
//! are event-only per house law and dropped (the [`Hh16TailsHost::stack_check_1000_41cb`]
//! seam documents them). Ghidra string+addend renders
//! (`s_AnimateIdle…+5, unaff_BP+1` arg garbage) are artifacts; the raw
//! immediates govern. DGROUP is HH16's selector 0x1150
//! ([`crate::hh16_1000::DGROUP_SEG`]); every DGROUP cell below is a far
//! address `{seg: 0x1150, off}` in the shared [`FarMem`].
//!
//! # Census (51 decomp bodies ported here; 3 aliases in hh16_1080.rs)
//!
//! * 1008 (4): `075e` visible-things probe (near), `0f82` record search
//!   by name prefix, `11a4` record search by id, `120e` record +2 word.
//! * 1028 (1): `006d` five-case idle dispatch jump table.
//! * 1038 (3): `0000` 10-byte slot zero, `0167` the Borland catch-block
//!   allocator/throw glue, `01d7` the two-arg throw wrapper.
//! * 1048 (1): `1d3a` cursor-shape setter (asm case table corrects the
//!   decomp's switch labels — see the body).
//! * 1050 (5): `1335` mode getter (0), `134c` forwarder to 1118:01ad,
//!   `136f` channel alloc (10×0x101 DGROUP records at 0x5730/0x5830),
//!   `141b` channel pointer, `145c` string ref default (0x613a).
//! * 1058 (2): `0000`/`002b` engine-api flush gates (DGROUP 0x1312-0x1314).
//! * 1060 (2): `67a1` wave clear + `67dd` scroll-range pump.
//! * 1068 (2): `141c` cumulative child-offset walker, `15f6` recursive
//!   position→item resolver.
//! * 1070 (5): vtable trampolines `099e`(+0xc →dx:ax), `09d6`(+0x10 →dx:ax),
//!   `0a0e`(+0x14, 0x22-byte arg block + 8 words), `0b21`(+0x28),
//!   `0c8a`(+0x10 + dword, null-guarded).
//! * 1078 (1): `0320` free-list fill (0x5c4 bytes of 0xffffffff; the
//!   decomp's `0x2e6/0x1078` word render is a Ghidra artifact — asm wins).
//! * 1090 (5): `0622` per-far-break line measure, `0767` marquee-range
//!   measure, `0fd9` five-dword −0x7fff init, `101b` double init, `1853`
//!   the caption-restart driver (0x104e arg-block push).
//! * 10c8 (2): `00ce` charset translate (CP table at DGROUP 0x1f08; case
//!   table 0x179: 0xca→' ', 0xd2/0xd3→'"', 0xd5→'\''), `0206` wrapper.
//! * 10f8 (7): `0000` slot size, `0021` slot ctor, `0324` free+drop,
//!   `0521` inverse identity table, `0553` palette save/load, `1555`
//!   global fit recompute, `1888` handle free forwarder.
//! * 1100 (4): `0649` "cult" tag + restart, `0b54` center delta (asm
//!   returns only the halved y word — the x half is a dead store, asm
//!   wins), `0bcc` intersect-into-clip helper, `0c50` add-scroll-region.
//! * 1108 (4): `0128` scan group by ctrl-id, `01a1` scan group by item
//!   id, `2124` the 0x7fb-byte secondary-window proc (message switch),
//!   `020c` SDLOGWINPROC — the blt-db wndproc (wave-35 D-lane).
//! * 1118 (3): `01ad` candidate path+open (−0x2b on failure), `101f`
//!   the lerp core, `10f5` 4-edge rect lerp.
//!
//! The three FUN_1080 ids in the wave-31 set (`0cac`, `16ae`, `1708`)
//! were already ported 1:1 in [`crate::hh16_1080`] as asm-named bodies
//! `fun_1080_0cac` / `fun_1080_16ae` / `fun_1080_1708` before this
//! census existed; per the alias law their alias rows (carrying the full
//! FUN_ tokens) live in that module — nothing re-ported here.
//!
//! Callers into other segments' landed bodies (1080:05af/00f6/0127,
//! 10c0:09c3/1302, 1128:1390/1402/1470, 10f0:24b9/4557, 1098:2b8f/04fb,
//! 1000 RTL, 1050:19ba, 1120:0833/0ddd, 1018:0717/14d8, …) are modeled
//! as [`Hh16TailsHost`] seams with the exact pushed-arg shapes; the
//! segment-local unemitted helpers these bodies call (1008:0xee/0x177/
//! 0x1fa, 1038 none, 1050:1696/1726 callers aside, 1068:0xc92/0xd30/
//! 0xbad/0x1980, 1090:0x6d7/0x860/0x104e/0x0000/0x003a, 1100:0x5fc/
//! 0xc27, 1118:0x9e) are seams too, each documented at its call site
//! with the raw bytes.

#![allow(non_snake_case)]

use crate::hh16_1000::DGROUP_SEG;
use crate::maint::Far;
use std::collections::BTreeMap;

/// A sparse far-addressed byte memory — fixtures plant fields in it and
/// the ports read/write through it (house fixture law, cf. seg1008).
#[derive(Default)]
pub struct FarMem(pub BTreeMap<u32, u8>);

fn key(p: Far) -> u32 {
    ((p.seg as u32) << 16) | p.off as u32
}

impl FarMem {
    pub fn b(&self, p: Far) -> u8 {
        *self.0.get(&key(p)).unwrap_or(&0)
    }
    pub fn w(&self, p: Far) -> u16 {
        (self.d(p) & 0xffff) as u16
    }
    pub fn d(&self, p: Far) -> u32 {
        self.b(p) as u32
            | (self.b(p.disp(1)) as u32) << 8
            | (self.b(p.disp(2)) as u32) << 16
            | (self.b(p.disp(3)) as u32) << 24
    }
    pub fn set_b(&mut self, p: Far, v: u8) {
        self.0.insert(key(p), v);
    }
    pub fn set_w(&mut self, p: Far, v: u16) {
        self.set_b(p, v as u8);
        self.set_b(p.disp(1), (v >> 8) as u8);
    }
    pub fn set_d(&mut self, p: Far, v: u32) {
        for i in 0..4 {
            self.set_b(p.disp(i), (v >> (8 * i)) as u8);
        }
    }
}

/// DGROUP cell accessor (`[0x76c]` etc. — the prologue `mov ds,ax` makes
/// these DS-relative; DGROUP = 0x1150).
fn dg(off: u16) -> Far {
    Far { off, seg: DGROUP_SEG }
}

/// Synthetic ss segment for bp-relative locals (house convention, cf.
/// seg1008 `SS_LOCAL_SEG`): slot offset = `0x10000 + bp-displacement`
/// (`[bp-0x104]` → 0xfefc).
pub const SS_FRAME: u16 = 0xfffe;

/// Exact-push-shape host surface for every external call the 50 bodies
/// make. Default bodies are the asm's observable behavior with inert
/// externals (house seam law); each doc cites the call site(s).
pub trait Hh16TailsHost {
    /// `xor ax,ax`/`mov ax,N` + `lcall 1000:41cb` — the Borland
    /// stack-check prologue present in every body (event-only).
    fn stack_check_1000_41cb(&mut self, _n: u16) {}

    // ---- 1000 RTL (landed twins in crate::hh16_1000; seams here) ----
    /// `lcall 1000:1598` — stricmp(dst_cstr?, far s) — the landed
    /// FUN_1000_1598 stricmp; callers 0f82@0fc6 (far s, far d), 1008
    /// band. Pushes (a: Far, b: Far) → ax.
    fn stricmp_1000_1598(&mut self, a: Far, b: Far) -> u16;
    /// `lcall 1000:4a8f` — the catch-node free (1038:0167@01b4: pushes
    /// node far + 1) → void.
    fn free_1000_4a8f(&mut self, node: Far, flag: u16);
    /// `lcall 1000:480f` — the far byte copy, cx length (landed
    /// FUN_1000_480f twin).
    fn far_copy_1000_480f(&mut self, dst: Far, src: Far, cx: u16);
    /// `lcall 1000:4831` — the push-by-value helper (landed FUN_1000_4831
    /// twin): copies cx bytes from src onto the caller's stack.
    fn push_by_value_1000_4831(&mut self, src: Far, cx: u16);
    /// `lcall 1000:41b4` — malloc(n) → dx:ax (1090:0860 band).
    fn alloc_1000_41b4(&mut self, n: u16) -> Far;
    /// `lcall 1000:40be` — free(far) (1090:0860 band).
    fn free_1000_40be(&mut self, p: Far);
    /// `lcall 1000:32f7` — the error/format funnel: pushes (Far dst,
    /// Far src, w) — 1050:145c@147f (ds:0x613a, ds:0x1260, w) and
    /// 1118:050f band (ds:0x3ac1, ss:buf, far pair).
    fn fmt_1000_32f7(&mut self, dst: Far, src: Far, w: u16);

    // ---- segment seams (other HH16 segments; identities per decomp) ----
    /// `lcall 1050:19ba` — the throw/abort funnel: pushes (w, Far a,
    /// Far b) — 1038:0167@01c3 ("Failure with no catch block active",
    /// ds:0x11fa/ds:0x121d, 0) and 1118:050f@071c (0, hwnd pair, buf).
    fn throw_1050_19ba(&mut self, w: u16, a: Far, b: Far);
    /// `lcall 1120:15b5` — post-throw abort (1038:0167@01cb), no args.
    fn abort_1120_15b5(&mut self);
    /// `lcall 1080:00f6` — the landed engine-api void trampoline
    /// (struct+slot 0x1c gate) — 1058:0000@001d.
    fn engine_api_1080_00f6(&mut self);
    /// `lcall 1080:0127` — the landed slot-0x20 trampoline —
    /// 1058:002b@0043.
    fn engine_api_1080_0127(&mut self);
    /// `lcall 1080:05af` — the 1080 spec-table setter: pushes (Far rec,
    /// Far this, w mode) — 1108:2124 band (many sites).
    fn spec_set_1080_05af(&mut self, rec: Far, this: Far, mode: u16);
    /// `lcall 10f0:24b9` — wave/sprite clear: 3 WORDS (push order
    /// [bp+0xc], [bp+0xa], es:[bx+4] → args (id, a, b)) — 1060:67a1@67c9
    /// (add sp,6).
    fn wave_clear_10f0_24b9(&mut self, id: u16, a: u16, b: u16);
    /// `lcall 10f0:4557` — sprite-table get: 5 WORDS — the 8-byte ss
    /// rect by value through FUN_1000_4831 (cx=8 parks 4 words) then the
    /// id word — 1060:67dd@68ad/68b9 (add sp,0xa).
    fn sprite_get_10f0_4557(&mut self, rect: [u16; 4], id: u16) -> u16;
    /// `lcall 1098:04fb` — fetch the current clip rect into *out —
    /// 1100:0bcc@0c01 (add sp,4).
    fn clip_get_1098_04fb(&mut self, out: Far);
    /// `lcall 1118:0de0` — the rect intersection (rects_intersect; the
    /// bounding-box union is the sibling 1118:0d34): pushes (Far a, Far
    /// b, Far dst); dst = {max(a0,b0), max(a1,b1), min(a2,b2),
    /// min(a3,b3)} — non-empty iff dst3>dst1 && dst2>dst0 (AL=1; empty
    /// zeroes dst, AL=0). AL at retf is observable (1100:0bcc/0c50
    /// test `or al,al`) — 1100:0bcc@0c18.
    fn rects_intersect_1118_0de0(&mut self, a: Far, b: Far, dst: Far) -> u16;
    /// `lcall 1128:1470` — scroll-region bounds query: pushes (Far this,
    /// Far pos, Far out) → void — 1100:0c27@0c44 (unemitted wrapper body).
    fn scroll_bounds_1128_1470(&mut self, this: Far, pos: Far, out: Far);
    /// `lcall 1128:1390` — the landed dirty-rect add: pushes (Far this,
    /// dword pos, w flag) — 1100:0c50@0cd5.
    fn dirty_add_1128_1390(&mut self, this: Far, pos: u32, flag: u16);
    /// `lcall 1128:1402` — the landed end-tick add — 1100:0c50@0d00.
    fn dirty_end_1128_1402(&mut self, this: Far, pos: u32, flag: u16);
    /// `lcall 10c0:09c3` — read the scroll metric: 9 WORDS (push order
    /// ss:out_len, dword 8, ss:out_pos, w which, ds:DGROUP-table; add
    /// sp,0x12) → ax — 1100:0c50@0c63-0c77 (HH table ds:0x32fc).
    fn scroll_metric_10c0_09c3(
        &mut self,
        out_len: Far,
        len: u32,
        out_pos: Far,
        which: u16,
        metric: Far,
    ) -> u16;
    /// `call 10c0:1302` — the landed tag register: pushes (dword tag,
    /// w id) → dx:ax — 1100:0649@0663 (0x74756c63 "cult").
    fn tag_register_10c0_1302(&mut self, tag: u32, id: u16) -> Far;
    /// `lcall 1018:0717` — the landed idle-pump band call —
    /// 1008:1771@17b6 (7 words + ss block).
    fn idle_pump_1018_0717(&mut self, blk: Far, a: u16, b: u16, c: u16, d: u16, e: u16, f: u16);
    /// `lcall 1018:14d8` — resource fetch: pushes (dword res, word tag)
    /// → dx:ax (frame law 1018:14d8: si = [bp+0xa] is ONE word; the
    /// 1fa4@0x204c site pushes si + 'BLTd' and cleans 6 bytes) —
    /// 1008:1541 band / 1100:0860 band.
    fn res_fetch_1018_14d8(&mut self, res: u32, tag: u16) -> Far;
    /// `lcall 1120:0e33` — rope length: pushes (Far rope) → dx:ax —
    /// 1100:0860 band.
    fn rope_len_1120_0e33(&mut self, rope: Far) -> u32;
    /// `lcall 1120:0fd1` — rope lock: pushes (Far rope) → far —
    /// 1100:0860 band.
    fn rope_lock_1120_0fd1(&mut self, rope: Far) -> Far;
    /// `lcall 1120:0fe6` — rope unlock — 1100:0860 band.
    fn rope_unlock_1120_0fe6(&mut self, rope: Far);
    /// `lcall 10c0:1450` — rope free — 1100:0860 band.
    fn rope_free_10c0_1450(&mut self, rope: Far);
    /// `lcall 1120:0833` — handle free (landed twin) — 10f8:1888,
    /// 1050:15a5 band, 1108:2124 band.
    fn handle_free_1120_0833(&mut self, seg: u16, off: u16);
    /// `lcall 1120:0ddd` — handle drop — 10f8:0324@034f.
    fn handle_drop_1120_0ddd(&mut self, seg: u16, off: u16);
    /// `lcall 10a8:04ae` — cell alloc: pushes (dword bytes) → far —
    /// 10f8:0021@0049.
    fn cell_alloc_10a8_04ae(&mut self, bytes: u32) -> Far;
    /// `lcall 10a8:03b1` — cell grow — 10f8:00f1@0154 (add sp,8).
    fn cell_grow_10a8_03b1(&mut self, cell: Far, bytes: u32);
    /// `lcall 1120:0284` — the heap-tightness gate (0 = room) —
    /// 10f8:00f1@015c.
    fn heap_tight_1120_0284(&mut self) -> u16;

    // ---- unemitted segment-local helpers (asm seams) ----
    /// `lcall 1008:0xee` — the seg-1008 string->id helper (near) —
    /// 1008:1586@15a2 and 15f4@1635 (pushes Far str) → ax.
    fn local_1008_0xee(&mut self, s: Far) -> u16;
    /// `lcall 1008:0x1fa` — the seg-1008 arg-less id helper —
    /// 1008:1647@165d and 1669@167f → ax.
    fn local_1008_0x1fa(&mut self) -> u16;
    /// `lcall 1008:0x177` — the 3-word+1-dword profile helper —
    /// 1008:168b@16ab (pushes Far a, w, dword) → ax.
    fn local_1008_0x177(&mut self, a: Far, w: u16, d: u32) -> u16;
    /// `call 1068:0xc92` — item rect fetch: ONE far arg (asm 0c92 frame
    /// reads `cmp dword [bp+6],0` — a single far) → far word rect —
    /// 1068:15f6@1644/1757.
    fn item_rect_1068_0c92(&mut self, rec: Far) -> Far;
    /// `call 1068:0xd30` — item duration fetch: same one-far shape —
    /// 1068:15f6@16dc.
    fn item_dur_1068_0d30(&mut self, rec: Far) -> Far;
    /// `call 1068:0xbad` — the body→record resolve: ONE far arg → far —
    /// 1068:15f6@16ed.
    fn body_rec_1068_0bad(&mut self, rec: Far) -> Far;
    /// `call 1068:0x1980` — the walk-scan seam: (Far rec, Far out, w
    /// flag) — `add sp,0xa` = 4+4+2 — 1068:15f6@1689.
    fn walk_scan_1068_1980(&mut self, rec: Far, out: Far, flag: u16);
    /// `lcall 1098:2b8f` — the LANDED measure+fold body (crate::hh16_1098
    /// FUN_1098_2b8f): pushes (Far cell, Far s, dword len, Far out) →
    /// void — 1090:0622@0661/06c3.
    fn measure_fold_1098_2b8f(&mut self, cell: Far, s: Far, len: u32, out: Far);
    /// `lcall 1098:2d2b` — the 0767-band measure twin: pushes (Far cell,
    /// Far s, Far out, dword len, w) → ax — 1090:0767@0712/0759 (add
    /// sp,0xe).
    fn measure_1098_2d2b(&mut self, cell: Far, s: Far, out: Far, len: u32, w: u16) -> u16;
    /// `call 1090:0x6d7` — the line-measure helper (add sp,0xe = 14
    /// bytes: w x, w y, Far blk, w c, w d, w e) → ax —
    /// 1090:0767@07ec/084b. Census token: FUN_1090_06d7 (wave-33; this
    /// helper IS that decomp body — the token cite was missing until the
    /// Final28 lane closed the census).
    fn line_measure_1090_06d7(
        &mut self,
        x: u16,
        y: u16,
        blk: Far,
        c: u16,
        d: u16,
        e: u16,
    ) -> u16;
    /// `lcall 1090:0x860` — the caption-layout helper (unemitted): pushes
    /// (Far a, w b, Far c, w d, Far e, w f, dword g, w h, Far out, w i)
    /// → void — 1090:1853@1871 etc. (add sp,0x1a).
    fn caption_1090_0860(
        &mut self,
        a: Far,
        b: u16,
        c: Far,
        d: u16,
        e: Far,
        f: u16,
        g: u32,
        h: u16,
        out: Far,
        i: u16,
    );
    /// `lcall 1030:0a34` — the cell-render driver — 1090:0860 band
    /// @0ae1 (add sp,0x18).
    fn render_1030_0a34(
        &mut self,
        a: u32,
        b: Far,
        c: u32,
        d: u32,
        e: Far,
        f: u32,
        out: Far,
        g: Far,
    );
    /// `lcall 1030:1e95` — the cell-post driver — 1090:0860 band @0b05.
    fn render_post_1030_1e95(&mut self, a: u32, b: u32, c: Far, d: Far);
    /// `call 1090:0x0000` — the landed FUN_1090_0000 slot init: pushes
    /// (Far a, Far out) — 1090:1853@1871.
    fn slot_init_1090_0000(&mut self, a: Far, out: Far);
    /// `call 1090:0x003a` — the FUN_1090_003a post pass: pushes (Far a)
    /// — 1090:1853@18b5.
    fn slot_post_1090_003a(&mut self, a: Far);
    /// `call 1090:0x104e` — the big caption-layout body (unemitted):
    /// 17 WORDS (add sp,0x22), push order verbatim 1853@187c-18a9:
    /// dword 0, byte [bp+0x22], dword [bp+0x1e], w[bp+0x1c], w[bp+0x1a],
    /// w[bp+0x18], w[bp+0x16], dword [bp+0x12], w[bp+0x10], w[bp+0xe],
    /// w[bp+0xc], w[bp+0xa], ss:[bp-0x48] far (head word 2 @0x1877).
    #[allow(clippy::too_many_arguments)]
    fn caption_layout_1090_104e(
        &mut self,
        blk: Far,
        w_a: u16,
        w_b: u16,
        w_c: u16,
        w_d: u16,
        d_e: u32,
        w_f: u16,
        w_g: u16,
        w_h: u16,
        w_i: u16,
        d_j: u32,
        byte_k: u16,
        zero: u32,
    );
    /// `call 1100:0x5fc` — the tag handler (unemitted): 2 WORDS (`push
    /// dx; push ax` = the 10c0:1302 far result), add sp,4 — 1100:0649@066b.
    fn cult_handler_1100_05fc(&mut self, handler: Far);
    /// `call 1118:0x9e` — the path builder body (FUN_1118_009e): 4 WORDS
    /// (push order: dst far, then the two src words → callee args
    /// src={off=[x+6],seg=[x+8]}, dst far) — 1118:01ad@01c4-01cc
    /// (dst ss:[bp-0x104]), 1050:136f@139b-13a3 (dst ds:0x5730+i*0x101).
    fn path_build_1118_009e(&mut self, src: Far, dst: Far);

    // ---- Windows imports (identities per decomp; raw ordinals cited).
    // NOTE: the LoadCursor/SetCursor pair is canonically owned by
    // Seg1048Host (crate::seg1048) since FUN_1048_1d3a is aliased there.
    /// OpenFile-family name import (import-name offset 0x4a) —
    /// 1118:01ad@01e1: pushes (Far path, Far buf, 0x200) → ax.
    fn open_file(&mut self, path: Far, buf: Far, len: u16) -> u16;

    // ---- 10b0 idle-op seams (1028:006d jump-table targets) ----
    /// `lcall 10b0:0c15(w)` — 1028:006d case 0.
    fn idle_10b0_0c15(&mut self, w: u16);
    /// `lcall 10b0:0c3b` — 1028:006d case 2.
    fn idle_10b0_0c3b(&mut self);
    /// `lcall 10b0:0d1a` — 1028:006d case 4.
    fn idle_10b0_0d1a(&mut self);

    // ---- unlock-tails seam block (wave-31 UnlockTailsB appends only;
    // do not reorder or remove anything above) ----
    /// `lcall es:[bx+0xc]` — api-table vcall, slot +0xc (1070:099e@09bc):
    /// handler table = *(this); pushes the this pair; returns dx:ax;
    /// caller `add sp,4`.
    fn api_vt_1070_000c(&mut self, _this: Far) -> u32 {
        0
    }
    /// slot +0x10 (1070:09d6@09f4) — same shape as [`Hh16TailsHost::api_vt_1070_000c`].
    fn api_vt_1070_0010(&mut self, _this: Far) -> u32 {
        0
    }
    /// slot +0x14 (1070:0a0e@0a4e): FUN_1000_4831(ss:bp+0xa, 0x22) parks
    /// the 17-word caller band (asm 0xa35-0xa41), then dword[bp+0x38] +
    /// words[bp+0x36..bp+0x2c] (8 words) + the this pair are pushed;
    /// `lcall es:[bx+0x14]`; caller `add sp,0x36`.
    fn api_vt_1070_0014(&mut self, _this: Far, _parked: [u16; 17], _tail: [u16; 8]) {}
    /// slot +0x28 (1070:0b21@0b3e): pushes the this pair; `add sp,4`; void.
    fn api_vt_1070_0028(&mut self, _this: Far) {}
    /// slot +0x10 with a dword (1070:0c8a@0cb2): pushes dword arg + the
    /// this pair; `add sp,8`. The body's `cmp dword [bp+6],0` gate is the
    /// caller's (null this skips the call entirely).
    fn api_vt_1070_0010_arg(&mut self, _this: Far, _arg: u32) {}
    /// `call 1100:0xc27` (1100:0c50@0ca3, near): pushes (this pair, out
    /// pair); fills the caller's 8-byte ss block at out; `add sp,8`.
    fn local_1100_0c27(&mut self, _this: Far, _out: Far) {}

    // ---- 1108 band seams (FUN_1108_2124 teardown) ----
    /// ShowWindow-family import ord 42: pushes (hwnd, 0=SW_HIDE) —
    /// 1108:2124@0x2141 (decomp SHOWWINDOW render).
    fn show_window_42(&mut self, hwnd: u16, cmd: u16);
    /// DestroyWindow-family import ord 53: pushes (hwnd) — 1108:2124@
    /// 0x2151/0x217b.
    fn destroy_window_53(&mut self, hwnd: u16);
    /// DeleteObject-family import ord 69: pushes (handle) — 1108:2124@
    /// 0x219d.
    fn delete_object_69(&mut self, handle: u16);
    /// `lcall 1080:05e7` — the landed 1080 popup-defer trampoline
    /// (FUN_1080_05e7 body lives in crate::hh16_1080): pushes (Far rec),
    /// add sp,4 — 1108:2124@0x2169.
    fn popup_defer_1080_05e7(&mut self, rec: Far);
    /// `lcall 10e0:0bd2` — the 0x113 handler prologue call — 2124@0x944
    /// (unemitted dispatcher band; kept for the unemitted census follow-up).
    fn sysmenu_10e0_0bd2(&mut self);

    // ---- 1108 audio-band internals (FUN_1108_0000 family + FUN_1108_1f39)
    // + the seg-1028 wrapper band (AudioBand verdict slice) ----
    /// `lcall 1000:15dc` — far strlen (the landed hh16_1110::strlen_15dc
    /// law; census row, not re-ported) — FUN_1108_0000@0x002c → ax.
    fn str_len_1000_15dc(&mut self, _s: Far) -> u16 {
        0
    }
    /// `lcall 1000:337d` — the %hd-family int scanner (the FUN_1000_336e
    /// ungetc band) — FUN_1108_0000@0x008d: pushes (ss buf far, ds fmt
    /// far, three far outs) `add sp,0x14` → ax. The real wrapper body is
    /// landed: `crate::hh16_1000::FUN_1000_337d` (drives the
    /// `Seg1000ExeHost::scan_engine_1000_1f52` seam); this trait slot
    /// stays for the tails-local hosts.
    fn scan_1000_337d(&mut self, _buf: Far, _fmt: Far, _a: Far, _b: Far, _c: Far) -> u16 {
        0
    }
    /// USER!ord 0xb3(179) — GetSystemMetrics-family (idx 0/1 = CX/CYSCREEN
    /// feed the (w−p)/2 centering math; 4/7/8 = the frame metrics in the
    /// 0bbd band) — FUN_1108_00e0@0x00f3, FUN_1108_0104@0x0117.
    fn get_system_metrics_179(&mut self, _idx: u16) -> u16 {
        0
    }
    /// `lcall 1000:156c` — the far strcpy twin — FUN_1028_003d@0x0058
    /// (dst ds:0x570e, src far; add sp,8), the 0bbd band@0x0c9a (dst ss
    /// logfont, src ds:0x334a "Arial").
    fn str_copy_1000_156c(&mut self, _dst: Far, _src: Far) {}
    /// USER!ord 0x76(118) — RegisterWindowMessage-family: one far name →
    /// ax — FUN_1028_0000@0x001c (ds:0x11da "AppEventMessage").
    fn reg_window_msg_user_118(&mut self, _name: Far) -> u16 {
        0
    }
    /// KERNEL!ord 0x24(36) — GetCurrentTask-family: no args → ax —
    /// FUN_1028_0000@0x0024.
    fn get_cur_task_kernel_36(&mut self) -> u16 {
        0
    }
    /// USER!ord 0x74(116) — PostAppMessage-family: (task, msg, wparam,
    /// lparam dword), callee-pops — FUN_1028_0000@0x0034.
    fn post_app_msg_user_116(&mut self, _task: u16, _msg: u16, _wparam: u16, _lparam: u32) {}

    // ---- 1108 window band (FUN_1108_0bbd, the sDlogCreate slice).
    // Every shape below is the raw push sequence of its 0bbd call site,
    // reloc-resolved via tools/ne_relocs.py seg_relocs_borland. Inert
    // defaults per the house law; the bbd fixtures override to record.
    // ----
    /// USER!ord 0x39(57) — RegisterClass-family: one far WNDCLASS → ax
    /// (class atom) — 0bbd@0x0c4b (ss:[bp-0xa8], the "blt db window
    /// class" template) → [0x3308].
    fn register_class_user_57(&mut self, _wc: Far) -> u16 {
        0
    }
    /// USER!ord 0xad(173) — LoadCursor-family: (hinst 0, dword id
    /// 0x7f00 IDC_ARROW) → ax — 0bbd@0x0c23 (the o32 dword push at
    /// 0x0c1d, PASCAL).
    fn load_cursor_user_173(&mut self, _hinst: u16, _id: u32) -> u16 {
        0
    }
    /// GDI!ord 0x39(57) — CreateFontIndirect-family: one far LOGFONT →
    /// ax — 0bbd@0x0ca8 (ss:[bp-0x7c], the "Arial" logfont) → [0x331e].
    fn create_font_indirect_gdi_57(&mut self, _lf: Far) -> u16 {
        0
    }
    /// USER!ord 0x1c(28): (ax from the 10a0:1241 fetch, far rect) —
    /// 0bbd@0x0cbb (the &ss:[bp-0x26] origin dword); ax dead.
    fn user_ord_28(&mut self, _a: u16, _rect: Far) -> u16 {
        0
    }
    /// USER!ord 0x9d(157): (ax) → ax → the dead [bp-0x1a] bool —
    /// 0bbd@0x0cc6.
    fn user_ord_157(&mut self, _a: u16) -> u16 {
        0
    }
    /// USER!ord 0x11e(286) — GetDesktopWindow-family: no args → ax —
    /// 0bbd@0x0e91 (the work-area clamp source).
    fn get_desktop_window_user_286(&mut self) -> u16 {
        0
    }
    /// USER!ord 0x20(32) — GetDC-family: (hwnd, far out rect) — fills
    /// the 4-word work area at out — 0bbd@0x0e9c (ss:[bp-0x2e]).
    fn get_dc_user_32(&mut self, _hwnd: u16, _out: Far) -> u16 {
        0
    }
    /// USER!ord 0x29(41) — the classic 30-byte PASCAL CreateWindow:
    /// (class far, text far, style dword, x, y, w, h, parent, id,
    /// hinst, param dword) → ax. Sites: 0bbd@0x0f64 (STATIC frame),
    /// 0x14f5/0x1611/0x174f/0x18e0/0x1a0c/0x1b69/0x1cdb (the per-opcode
    /// ctl classes BUTTON/BUTTON/RADIO/LISTBOX/COMBOBOX/STATIC/EDIT —
    /// DGROUP 0x33a2/0x33b2/0x33bf/0x33ce/0x33df/0x33ed/0x33f9).
    #[allow(clippy::too_many_arguments)]
    fn create_window_user_41(
        &mut self,
        _class: Far,
        _text: Far,
        _style: u32,
        _x: u16,
        _y: u16,
        _w: u16,
        _h: u16,
        _parent: u16,
        _id: u16,
        _hinst: u16,
        _param: u32,
    ) -> u16 {
        0
    }
    /// USER!ord 0x1c4(452) — the 34-byte PASCAL CreateWindowEx-family:
    /// (exstyle dword, class far, text far, style dword, x, y, w, h,
    /// parent, menu, hinst, param dword) → ax — 0bbd@0x0fef (exstyle
    /// dword 1 from the o32 `push 1` at 0x0f96; class = ds:0x330a "blt
    /// db window class"; text = the staged dialog title) → holder+0.
    #[allow(clippy::too_many_arguments)]
    fn create_window_ex_user_452(
        &mut self,
        _exstyle: u32,
        _class: Far,
        _text: Far,
        _style: u32,
        _x: u16,
        _y: u16,
        _w: u16,
        _h: u16,
        _parent: u16,
        _menu: u16,
        _hinst: u16,
        _param: u32,
    ) -> u16 {
        0
    }
    /// USER!ord 0x88(136) — SetWindowLong-family: (hwnd, idx, far
    /// value) — 0bbd@0x103c (client, 0, the rec far) — the wndproc's
    /// this-pointer store.
    fn set_window_long_user_136(&mut self, _hwnd: u16, _idx: u16, _v: Far) -> u16 {
        0
    }
    /// USER!ord 0x6f(111) — SendMessage-family PASCAL: (hwnd, msg,
    /// wparam, lparam dword) → ax — 0bbd: WM_SETFONT 0x30 sites
    /// 0x1027/0x12aa/0x1524/0x1640/0x177e/0x1b98/0x1d0a, the BM_SETCHECK
    /// 0x401 sites 0x1662/0x17a0, USER!124's sibling band.
    fn send_message_user_111(&mut self, _hwnd: u16, _msg: u16, _wparam: u16, _lparam: u32) -> u32 {
        0
    }
    /// USER!ord 0x7c(124) — UpdateWindow-family: (hwnd) — 0bbd@0x0f91
    /// (the STATIC frame; USER.124 = UpdateWindow per 1130:091b ↔ decomp,
    /// not wsprintf — wsprintf is USER.420).
    fn update_window_user_124(&mut self, _hwnd: u16) {}
    /// USER!ord 0x13(19): no args → ax (dead at 0bbd@0x1d8e).
    fn user_ord_19(&mut self) -> u16 {
        0
    }
    /// USER!ord 0xa(10): (hwnd, w, w, dword) → ax — 0bbd@0x1d9e
    /// ([0x3306], 0x63, 0x6e, 0); ax == 0x63 is the OK atom compare.
    fn user_ord_10(&mut self, _hwnd: u16, _a: u16, _b: u16, _c: u32) -> u16 {
        0
    }
    /// USER!ord 0xd(13): no args → dx:ax (the atom base; +0x6e at
    /// 0bbd@0x1ddd — inside the unreachable 0x1e72-0x1eba block; the
    /// 0x1dcf site's ax is dead too).
    fn user_ord_13(&mut self) -> u32 {
        0
    }
    /// USER!ord 0x6c(108) — GetMessage-family PASCAL: (far msg, hwnd,
    /// min, max) → ax — 0bbd@0x1df3 (ss:[bp-0x5c], 0, 0, 0). The host
    /// must dispatch and eventually zero [0x3306]; the inert default
    /// returns 0, which keeps the asm's pump spinning (the bbd fixtures
    /// expect that spin).
    fn get_message_user_108(&mut self, _msg: Far, _hwnd: u16, _min: u16, _max: u16) -> u16 {
        0
    }
    /// USER!ord 0x5a(90) CDECL (caller pops; bare retf): C order (far
    /// msg, hwnd) → ax — 0bbd@0x1e53 ([0x3306], ss:[bp-0x5c]).
    fn user_ord_90(&mut self, _msg: Far, _hwnd: u16) -> u16 {
        0
    }
    /// USER!ord 0x71(113): (far msg), callee-pops — 0bbd@0x1e61.
    fn user_ord_113(&mut self, _msg: Far) {}
    /// USER!ord 0x72(114) — DispatchMessage-family: (far msg),
    /// callee-pops — 0bbd@0x1e6b.
    fn user_ord_114(&mut self, _msg: Far) {}
    /// KERNEL!ord 0x89(137) — FatalAppExit-family: (action, far text) —
    /// 0bbd@0x109d (0, ds:0x3358 "Unable to allocate memory
    /// (sDlogCreate)"); the asm falls through after the call.
    fn fatal_app_exit_kernel_137(&mut self, _action: u16, _text: Far) {}
    /// `lcall 1000:1410` CDECL: C order (far dst, val word, len word) —
    /// the 0x32-byte template zeroing — 0bbd@0x0c6b (ss:[bp-0x8e], 0,
    /// 0x32). The inert default cannot touch memory; the real body
    /// writes len zero bytes.
    fn memset_1000_1410(&mut self, _dst: Far, _val: u16, _len: u16) {}
    /// `lcall 1000:14f8` CDECL: C order (far s, n) → far — the bounded
    /// string dup — 0bbd@0x11d1 (ss:[bp-0xf2], 0x5c).
    fn dup_1000_14f8(&mut self, _s: Far, _n: u16) -> Far {
        Far::NULL
    }
    /// `lcall 1000:1600` CDECL: C order (far dst, far src, n) — the
    /// bounded strncpy — 0bbd@0x11b6 (ss:[bp-0xf2], node+0x28, min).
    fn strncpy_1000_1600(&mut self, _dst: Far, _src: Far, _n: u16) {}
    /// `lcall 1080:0575` CDECL: (a, b) = the far rec's (off, seg) → ax
    /// gate — 0bbd@0x1d75 (add sp,4). Mirrors the landed
    /// hh16_1080::fun_1080_0575(host, st, a, b) shape.
    fn spec_gate_1080_0575(&mut self, _a: u16, _b: u16) -> u16 {
        0
    }
    /// `lcall 10c0:02ec` CDECL (add sp,0x22 = 17 words): C order (far
    /// rect, di, far text, id, far rec, far lit 10c0:0000 (the
    /// runtime-patched wndproc literal), dword, dword, hinst, hwnd,
    /// word 0) → dx:ax far — 0bbd@0x125f (the op-0x1a sub-dialog
    /// create). Push order at the site: 0, hwnd, hinst, dword 0, dword
    /// 0, lit far, rec far, id, text far, di, rect far.
    #[allow(clippy::too_many_arguments)]
    fn cite_10c0_02ec(
        &mut self,
        _rect: Far,
        _di: u16,
        _text: Far,
        _id: u16,
        _rec: Far,
        _lit: Far,
        _d5: u32,
        _d4: u32,
        _hinst: u16,
        _hwnd: u16,
        _zero: u16,
    ) -> Far {
        Far::NULL
    }
    /// `lcall 10c0:0512` CDECL: (far ctl) → ax — 0bbd@0x1285 (the
    /// op-0x1a result far) → rec16+0.
    fn cite_10c0_0512(&mut self, _rec16: Far) -> u16 {
        0
    }

    // --- the audio-band tail seams (SixBodies slice; each pinned by its
    // NE reloc record + decomp name binding, see the seg-1108 tail band
    // below for the per-site anchors) ---

    /// USER!ord 0x16(22) — SetFocus: (hwnd) → ax — 1fa4@0x20f2 (after the
    /// 10a0:1241 Mac-Window fetch); the 1110 wndproc site 0x1215 is the
    /// decomp `SETFOCUS()` render that binds the ordinal.
    fn set_focus_user_22(&mut self, _hwnd: u16) -> u16 {
        0
    }
    /// USER!ord 0x22(34) — EnableWindow: (hwnd, on word) → prev-state ax —
    /// FUN_1108_22fd@0x2347 (the 1028 twin `user_enable_window_1028_0025`
    /// family in hh16_1128_10c0.rs pins the 0x22 ordinal).
    fn enable_window_user_34(&mut self, _hwnd: u16, _on: u16) -> u16 {
        0
    }
    /// USER!ord 0x23(35) — IsWindowEnabled: (hwnd) → state ax —
    /// FUN_1108_22bf@0x22f1 (one word in, al state out).
    fn is_window_enabled_user_35(&mut self, _hwnd: u16) -> u16 {
        0
    }
    /// USER!ord 0x25(37) — SetWindowText: (hwnd, far text), callee-pops —
    /// 26cf@0x27c3/0x288a/0x2864, 0a24-adjacent; the hh16_1128_10c0.rs
    /// `user_set_window_text_1028_0025` twin pins the 0x25 ordinal.
    fn set_window_text_user_37(&mut self, _hwnd: u16, _text: Far) {}
    /// USER!ord 0x7d(125) — InvalidateRect: (hwnd, far rect, erase word),
    /// callee-pops 8 bytes — 26cf@0x27ac/0x28d5; the 1098:10b2 site is the
    /// decomp `INVALIDATERECT` render that binds the ordinal.
    fn invalidate_rect_user_125(&mut self, _hwnd: u16, _rect: Far, _erase: u16) {}
    /// USER!ord 0x2e(46) — GetParent: (hwnd) → ax — 0b82@0x0baa walk; the
    /// 1110:0xdf8 site is the decomp `GETPARENT()` render at label 0xdfd.
    fn get_parent_user_46(&mut self, _hwnd: u16) -> u16 {
        0
    }
    /// USER!ord 0x32(50) — FindWindow: (far class, dword 0) → hwnd —
    /// 10a0:1241@0x1260 ("Mac Window", ds:0x3c1e).
    fn find_window_user_50(&mut self, _class: Far) -> u16 {
        0
    }
    /// USER!ord 0x1a4(420) — wsprintf: (far buf, far fmt, …varargs),
    /// caller-pops (cdecl) — 297b@0x2999 (fmt ds:0x3418 "%d"); the
    /// 10e0:2d9c site is the decomp `_WSPRINTF()` render that binds the
    /// ordinal. Only the one-word-arg site exists in this band.
    fn wsprintf_user_420(&mut self, _buf: Far, _fmt: Far, _a: u16) -> u16 {
        0
    }
    /// KERNEL!ord 0xcb(203) — the DebugBreak-family no-arg import —
    /// 1fa4@0x2088 (the rope-record-too-big tripwire; no pushes, no
    /// result use). Reloc record (t1=4, t2=0xcb); SeamDeps pinned the
    /// import reading against the sibling (4,0x12)/(4,0x13)
    /// GlobalLock/Unlock block.
    fn debug_break_kernel_203(&mut self) {}
    /// `lcall 10a8:060b` — the second 10a8 allocator (the 1fa4 record
    /// allocs 0x28/0x16 + the 26cf op-0x16 buf alloc ride it; u32 byte
    /// count → far). Real body landed in hh16_10a8.rs
    /// `FUN_10a8_060b` (SeamDeps); this seam routes it.
    fn cell_alloc_10a8_060b(&mut self, _bytes: u32) -> Far {
        Far::NULL
    }
    /// `lcall 10c0:074e` — list put: (rec far, v dword) — 2d19@0x2db6
    /// (v = the caller's far data packed), 0aa8@0x0af2/0x0b32 (v = the
    /// ss split buf packed). Real body: hh16_1128_10c0.rs
    /// `Seg10c0::FUN_10c0_074e` (SeamDeps).
    fn list_put_10c0_074e(&mut self, _rec: Far, _v: u32) {}
    /// `lcall 10c0:07e9` — list send: (rec far, idx word, s far) → al —
    /// 246e@0x256a, 2c4f@0x2cf2, 25b0@0x2688. Real body:
    /// hh16_1128_10c0.rs `Seg10c0::FUN_10c0_07e9`.
    fn list_send_10c0_07e9(&mut self, _rec: Far, _idx: u16, _s: Far) -> u8 {
        0
    }
    /// `lcall 10c0:082f` — ctl check: (rec far, idx word) — 29ea@0x2aca.
    /// Real body: hh16_1128_10c0.rs `Seg10c0::FUN_10c0_082f`.
    fn ctl_chk_10c0_082f(&mut self, _rec: Far, _idx: u16) {}
    /// `lcall 10c0:085c` — list count: (rec far) → ax (0 on the -1
    /// send, else high+1) — 2b20@0x2bd0, 246e@0x254a, 25b0@0x2668.
    /// Real body: hh16_1128_10c0.rs `Seg10c0::FUN_10c0_085c`.
    fn list_count_10c0_085c(&mut self, _rec: Far) -> u16 {
        0
    }
    /// `lcall 10a0:1241` — the hidden "Mac Window" hwnd cache (ds
    /// [0x1570]; FindWindow(ds:0x3c1e) on miss) — 1fa4@0x20ec, the 0bbd
    /// exit@0x1dba. Real body landed in seg10a0.rs `hh16_1241`; the
    /// decomp render is hh16_raw.c:23476.
    fn mac_window_10a0_1241(&mut self) -> u16 {
        0
    }

    // ---- SDLOGWINPROC band seams (wave-35 D-lane; SDLOGWINPROC
    // 0x20c..0xa22, decomp hh16_raw.c:35333). Every shape is the raw push
    // sequence of its call site; import identities are the decomp renders
    // (GETWINDOWLONG/KILLTIMER/SETTIMER/BEGINPAINT/ENDPAINT/SETRECT/
    // DRAWFOCUSRECT/DEFWINDOWPROC) with the fixup ordinals cited; internal
    // cites are seg_relocs_borland-resolved. ----
    /// USER!ord 0x87(135) — GetWindowLong-family: (hwnd, idx 0) → dx:ax
    /// far — SDLOGWINPROC@0x226 (the wndproc rec fetch; every message).
    /// Sibling of the 0bbd band's SetWindowLong ord 136.
    fn get_window_long_user_135(&mut self, _hwnd: u16, _idx: u16) -> Far {
        Far::NULL
    }
    /// USER!ord 0xc(12) — KillTimer-family PASCAL callee-pops: (hwnd,
    /// 0x63) — SDLOGWINPROC@0x94c (the WM_TIMER reset) and 0x9c8
    /// (WM_DESTROY).
    fn kill_timer_user_12(&mut self, _hwnd: u16, _id: u16) {}
    /// USER!ord 0xa(10) — SetTimer-family PASCAL callee-pops: (hwnd, id,
    /// timeout, proc dword) → ax — SDLOGWINPROC@0x98a (hwnd = ds:[0x3306],
    /// id 0x63, timeout 0x64, proc 0:0); ax must come back 0x63 or the
    /// s_Dialog_timer_not_set fatal fires (the 0bbd band's user_ord_10
    /// site is the same shape with timeout 0x6e).
    fn set_timer_user_10(&mut self, _hwnd: u16, _id: u16, _timeout: u16, _proc: u32) -> u16 {
        0
    }
    /// USER!ord 0x27(39) — BeginPaint-family PASCAL callee-pops: (hwnd,
    /// far ps) → ax — SDLOGWINPROC@0x7db (ps = ss:[bp-0x60]); ax is the
    /// hdc the import also stores at ps+0.
    fn begin_paint_user_39(&mut self, _hwnd: u16, _ps: Far) -> u16 {
        0
    }
    /// USER!ord 0x28(40) — EndPaint-family PASCAL callee-pops: (hwnd,
    /// far ps) — SDLOGWINPROC@0x939.
    fn end_paint_user_40(&mut self, _hwnd: u16, _ps: Far) {}
    /// USER!ord 0x48(72) — SetRect-family PASCAL callee-pops: (far rect,
    /// l, t, r, b) — SDLOGWINPROC@0x70d (0, 0, [ctrl+0x12], [ctrl+0x14])
    /// and 0x7bc (4, 4, w−8, h−8).
    fn set_rect_user_72(&mut self, _rect: Far, _l: u16, _t: u16, _r: u16, _b: u16) {}
    /// USER!ord 0x1d2(466) — DrawFocusRect-family PASCAL callee-pops:
    /// (hdc, far rect) — SDLOGWINPROC@0x7cc (the ODS_FOCUS ring).
    fn draw_focus_rect_user_466(&mut self, _hdc: u16, _rect: Far) {}
    /// USER!ord 0x6b(107) — DefWindowProc-family PASCAL callee-pops:
    /// (hwnd, msg, wparam, lparam dword) → ax — SDLOGWINPROC@0x9dc (the
    /// unhandled-message tail; the retf 0xa pops the proc's own args).
    fn def_window_proc_user_107(&mut self, _hwnd: u16, _msg: u16, _wparam: u16, _lparam: u32) -> u16 {
        0
    }
    /// `lcall 1098:0b24` — the offscreen-canvas builder: push order
    /// verbatim (dword 0, hdc word, word 0), add sp,8 → dx:ax far —
    /// SDLOGWINPROC@0x7e9 (WM_PAINT, ps.hdc) and 0x65b (DRAWITEM,
    /// [dis+0xc]).
    fn cite_1098_0b24(&mut self, _zero: u32, _hdc: u16, _zero2: u16) -> Far {
        Far::NULL
    }
    /// `call 1098:16d0` — the pt-rect stager: pushes (Far pt, Far out),
    /// add sp,8 — SDLOGWINPROC@0x840 (pt = ss:[bp-0x2a] = the
    /// {4, 4, [holder+0x14]+4, [holder+0x12]+4} block, out = ss:[bp-0x6e]).
    fn cite_1098_16d0(&mut self, _pt: Far, _out: Far) {}
    /// `lcall 1098:1744` — the staged-rect finisher: pushes (Far a),
    /// add sp,4 — SDLOGWINPROC@0x911 (a = ss:[bp-0x6e]).
    fn cite_1098_1744(&mut self, _a: Far) {}
    /// `lcall 10f0:2a0f` — the sel-word brush fetch: pushes (w sel),
    /// add sp,2 → dx:ax far — SDLOGWINPROC@0x6b0 (DRAWITEM state sel),
    /// 0x87d (the animation-record [holder+8]).
    fn cite_10f0_2a0f(&mut self, _sel: u16) -> Far {
        Far::NULL
    }
    /// `lcall 10f0:1688` — the canvas draw: pushes (canvas.seg,
    /// canvas.off, dword flags, sel.seg, sel.off), add sp,0xc —
    /// SDLOGWINPROC@0x6ce (flags 0:32) and 0x89b (flags 0x00040004).
    fn cite_10f0_1688(&mut self, _canvas: Far, _flags: u32, _sel: Far) {}
    /// `lcall 10f0:370a` — the draw post: pushes (w sel), add sp,2 —
    /// SDLOGWINPROC@0x6d9 and 0x8ae.
    fn cite_10f0_370a(&mut self, _sel: u16) {}
    /// `lcall 1098:0be7` — the canvas release: pushes (canvas.seg,
    /// canvas.off), add sp,4 — SDLOGWINPROC@0x6e7 and 0x92c.
    fn cite_1098_0be7(&mut self, _canvas: Far) {}
    /// `lcall 10c0:05af` — the op-0x1a node cite: pushes (dword 0 tag,
    /// far{off=[ctrl+4], seg=[ctrl+6]}), add sp,8 → dx:ax —
    /// SDLOGWINPROC@0x8f6 (the WM_PAINT node walk).
    fn cite_10c0_05af(&mut self, _rec: Far, _tag: u32) -> Far {
        Far::NULL
    }
    /// `lcall 1080:05af` (the four-word shape) — the spec-table setter at
    /// the 0x20c body's 12 sites: push order verbatim ([rec+0x24],
    /// [rec+0x22], rec.seg, rec.off), add sp,8. The landed twin
    /// hh16_1080::fun_1080_05af forwards (a, b, c, d) verbatim to api
    /// slot +0x74.
    fn spec_w4_1080_05af(&mut self, _a: u16, _b: u16, _c: u16, _d: u16) {}
}

// ---------------------------------------------------------------------------
// seg 1008 (NE row 4, file 0x6c00, len 0x17c5) — the thing-record table
// band. DGROUP cells: [0x76c] = dword table base, [0x770] = word count,
// records 0x6d0 bytes: +2 value word, +4 key word A, +6 key word B (the
// id the 11a4 scan matches), +0x12b first name slot, +0x129 name count,
// name stride 0x121 (0f82).
// ---------------------------------------------------------------------------

/// `FUN_1008_120e(id)` (asm `0x120e-0x124c`, __cdecl16far; decomp
/// hh16_raw.c:5872): find record by id, return its +2 word (0 if absent).
pub fn FUN_1008_120e(h: &mut dyn Hh16TailsHost, m: &mut FarMem, id: u16) -> u16 {
    h.stack_check_1000_41cb(4);
    // asm 0x1220-0x1226: push id; call near 0x11a4; add sp,2
    let rec = FUN_1008_11a4(h, m, id);
    // asm 0x122f-0x1234: cmp dword [bp-6],0
    if rec != Far::NULL {
        // asm 0x1236-0x1239: les bx,[bp-6]; mov ax,es:[bx+2]
        return m.w(rec.disp(2));
    }
    0 // asm 0x1244: xor ax,ax
}

/// `FUN_1008_11a4(id)` (asm `0x11a4-0x11e3`, __cdecl16near; decomp
/// :5845): linear scan of the DGROUP [0x76c]/[0x770] record table for
/// `rec.id == id`; returns the far record (dx:ax) or 0:0.
pub fn FUN_1008_11a4(_h: &mut dyn Hh16TailsHost, m: &mut FarMem, id: u16) -> Far {
    // asm 0x11b3: mov eax,[0x76c]; mov [bp-4],eax — walk cursor
    let mut cur = m.d(dg(0x76c));
    // asm 0x11bb: xor cx,cx; 0x11d7: cmp cx,[0x770]; jl — count re-read
    // from [0x770] every iteration (asm 11d7)
    let mut i: u16 = 0;
    while i < m.w(dg(0x770)) {
        let p = Far { off: cur as u16, seg: (cur >> 16) as u16 };
        // asm 0x11c2: cmp word es:[bx+6],si — id lives at +6
        if m.w(p.disp(6)) == id {
            // asm 0x11c8-0x11cb: mov dx,[bp-2]; mov ax,[bp-4]
            return p;
        }
        // asm 0x11d1: add word [bp-4],0x6d0
        cur = cur.wrapping_add(0x6d0);
        i += 1;
    }
    // asm 0x11dd-0x11df: xor dx,dx; xor ax,ax
    Far::NULL
}

/// `FUN_1008_075e(id)` (asm `0x075e-0x077f`, __cdecl16near; decomp
/// :5793): bool probe — nonzero iff FUN_1008_120e(id) finds a record.
pub fn FUN_1008_075e(h: &mut dyn Hh16TailsHost, m: &mut FarMem, id: u16) -> u16 {
    h.stack_check_1000_41cb(0);
    // asm 0x0768-0x076b: push [bp+4]; lcall 1008:120e (far)
    let v = FUN_1008_120e(h, m, id);
    // asm 0x0773-0x077b: or ax,ax; jne → 1
    if v == 0 {
        0
    } else {
        1
    }
}

/// `FUN_1008_0f82(a, b, c)` (asm `0x0f82-0x0ff1`, __cdecl16near; decomp
/// :5811): walk the record table; for each record, stricmp the far name
/// `b` against the record's +0x121b-name area (base+0x12b, stride
/// 0x121); on match return far (c : base+0x12b).
pub fn FUN_1008_0f82(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    a: u16,
    b: Far,
    c: u16,
) -> Far {
    h.stack_check_1000_41cb(8);
    // asm 0x0f8e-0x0f91: push a; call near 0x11a4
    let base = FUN_1008_11a4(h, m, a);
    // asm 0x0f9d: cmp dword [bp-4],0; 0x0fa4: jmp 0xfeb if zero
    if base == Far::NULL {
        return Far::NULL;
    }
    // asm 0x0fa6-0x0fb3: [bp-8/-6] = base + 0x12b (first name slot)
    let mut name = base.disp(0x12b);
    // asm 0x0fb6: xor si,si
    let mut i: u16 = 0;
    loop {
        // asm 0x0fba-0x0fc6: push name far; push b far; lcall 1000:1598
        if h.stricmp_1000_1598(b, name) == 0 {
            // asm 0x0fd2-0x0fd5: mov dx,name.off... return c:name (the
            // decomp's `CONCAT22(local_a,param_3)` render is the caller's
            // `c` high word: asm 0fd2 `mov dx,[bp-6]` = name off, 0fd5
            // `mov ax,[bp-8]`... wait — 0fd2 `mov dx,word[bp-6]` (name
            // off), 0fd5 `mov ax,word[bp-8]`? No: 0fd2/0fd5 load the
            // NAME far (dx=off? see bytes: `8b 56 fa mov dx,[bp-6]`,
            // `8b 46 f8 mov ax,[bp-8]` — [bp-8]=off hi? [bp-6]=name off,
            // [bp-8]=name seg... the port returns the c:name pair the
            // decomp promises via `local_a` = name_off + `param_3`:
            // ax=name_off, dx=c (decomp 5831 `return CONCAT22(local_a,
            // param_3)` — dx=param_3? CONCAT22(lo,hi): hi=local_a? The
            // decomp's local_a = base+0x12b + i*0x121 = name_off; the
            // far pair is (ax=name_off, dx=c).
            return Far { off: name.off, seg: c };
        }
        // asm 0x0fdb: add word [bp-8],0x121; 0x0fe0: inc si
        name = name.disp(0x121);
        i += 1;
        // asm 0x0fe1-0x0fe9: les bx,[bp-4]; cmp word es:[bx+0x129],si; jg
        let n = m.w(base.disp(0x129));
        if i >= n {
            break;
        }
    }
    // asm 0x0feb-0x0fed: xor dx,dx; xor ax,ax
    Far::NULL
}

// ---------------------------------------------------------------------------
// seg 1028 (NE row 8, file 0x15800, len 0x1fd7) — the idle-op dispatcher.
// ---------------------------------------------------------------------------

/// `FUN_1028_006d(op)` (asm `0x006d-0x00ae`; decomp :8022): five-case
/// jump table (`jmp word cs:[bx+0xaf]`, bx=2*op) driving the 10b0 idle
/// ops. Table bytes @0xaf (raw): `8d00 ab00 9b00 a200 a400` — case 0 →
/// 0x008d, case 1 → 0x00ab (empty), case 2 → 0x009b, case 3 → 0x00a2
/// (empty), case 4 → 0x00a4; default (op > 4) falls to 0x00ab.
pub fn FUN_1028_006d(h: &mut dyn Hh16TailsHost, op: u16) {
    // asm 0x007e-0x0088: mov bx,[bp+6]; cmp bx,4; ja 0xab; add bx,bx;
    // jmp word cs:[bx+0xaf]
    match op {
        0 => {
            // asm 0x008d-0x0091: push ds; push 0x570e; lcall 10b0:0c15
            h.idle_10b0_0c15(0x570e);
        }
        2 => {
            // asm 0x009b: lcall 10b0:0c3b
            h.idle_10b0_0c3b();
        }
        4 => {
            // asm 0x00a4: lcall 10b0:0d1a
            h.idle_10b0_0d1a();
        }
        _ => {} // cases 1, 3 and default: straight to 0x00ab pop ds
    }
}

// ---------------------------------------------------------------------------
// seg-1028 wrapper band (cite 0x1028 = NE table idx 6, file 0x13000,
// len 0xf8; AudioBand dep list "fns 0x0000/0x003d/0x006d + tbl"): the
// AppEventMessage plumbing the audio window rides on. 006d above is the
// landed idle dispatch; 0000/003d post the message, 00b9 filters it.
// DGROUP: [0x11d8] = the registered message id; ds:0x11da
// "AppEventMessage"; ds:0x570e = the staged-text scratch (a NUL at rest).
// The runtime-registered audio WndProc/filter pair (0bbd's WNDCLASS
// lpfnWndProc = the 0xffff:0xffff literal patched by 10a0:1241) lands in
// this band — that is why the verdict lists it as a dep.
// ---------------------------------------------------------------------------

/// `FUN_1028_0000(w)` (asm `0x0000-0x003c`): stack check 0; if
/// [0x11d8] == 0, register the window message (USER!ord 0x76(118) with
/// ds:0x11da "AppEventMessage") into [0x11d8]; then KERNEL!ord 0x24(36)()
/// (the task id) and PostAppMessage-family USER!ord 0x74(116)(task,
/// [0x11d8], w, 0:0) — pushed ax, [0x11d8], [bp+6], dword 0; callee-pops.
pub fn FUN_1028_0000(h: &mut dyn Hh16TailsHost, m: &mut FarMem, w: u16) {
    h.stack_check_1000_41cb(0); // asm 0x000a-0x000c (xor ax,ax)
    if m.w(dg(0x11d8)) == 0 {
        // asm 0x0011-0x0021: push ds:0x11da; lcall USER!118; [0x11d8] = ax
        let ax = h.reg_window_msg_user_118(dg(0x11da));
        m.set_w(dg(0x11d8), ax);
    }
    // asm 0x0024: lcall KERNEL!36 (no args) → ax
    let task = h.get_cur_task_kernel_36();
    // asm 0x0029-0x0034: push ax, [0x11d8], [bp+6], dword 0; lcall USER!116
    h.post_app_msg_user_116(task, m.w(dg(0x11d8)), w, 0);
}

/// `FUN_1028_003d(x)` (asm `0x003d-0x006c`): stack check 0; copy `x`
/// into the staged-text scratch (str_copy_1000_156c: pushes x far, then
/// ds:0x570e — cdecl dst,src; add sp,8), then `push 0; push cs; call
/// near 0x0000` — the AppEventMessage post with w = 0.
pub fn FUN_1028_003d(h: &mut dyn Hh16TailsHost, m: &mut FarMem, x: Far) {
    h.stack_check_1000_41cb(0); // asm 0x0047-0x0049
    h.str_copy_1000_156c(dg(0x570e), x); // asm 0x004e-0x0058
    FUN_1028_0000(h, m, 0); // asm 0x0060-0x0063: push 0; call 0x0000
}

/// `FUN_1028_00b9(msg) -> u16` (asm `0x00b9-0x00f7`; decomp :8048): the
/// AppEventMessage filter — if [0x11d8] != 0 and msg->+2 == [0x11d8]
/// (MSG.hwnd), dispatch msg->+4 through [`FUN_1028_006d`] (near call,
/// asm 0x00e6) and return 1; else return 0.
pub fn FUN_1028_00b9(h: &mut dyn Hh16TailsHost, m: &mut FarMem, msg: Far) -> u16 {
    h.stack_check_1000_41cb(0); // asm 0x00c3-0x00c5
    let want = m.w(dg(0x11d8));
    if want != 0 && m.w(msg.disp(2)) == want {
        FUN_1028_006d(h, m.w(msg.disp(4))); // asm 0x00de-0x00e8 (add sp,2)
        return 1; // asm 0x00ec: mov al,1
    }
    0 // asm 0x00f2: mov al,0
}

// ---------------------------------------------------------------------------
// seg 1038 (NE row 10, file 0x15800... this band, len 0x1fd7) — the
// Borland C++ catch-block allocator/throw glue. DGROUP: [0x11f6] = dword
// free-list head; catch nodes stride 0x18, tag word at +0x1d, arg dword
// at +0x1f. Strings ds:0x11fa ("Failure with no catch block active…")
// and ds:0x121d.
// ---------------------------------------------------------------------------

/// `FUN_1038_0000(out)` (asm `0x0000-0x0034`; decomp :9010): zero the
/// 10-byte slot at *out (word + dword + dword).
pub fn FUN_1038_0000(m: &mut FarMem, out: Far) {
    // asm 0x0011-0x0031: les bx,[bp+6]; word es:[bx]=0; dword [bx+2]=0;
    // dword [bx+6]=0
    m.set_w(out, 0);
    m.set_d(out.disp(2), 0);
    m.set_d(out.disp(6), 0);
}

/// `FUN_1038_0167(tag, arg)` (asm `0x0167-0x01d6`; decomp :9135): pop a
/// catch node off the DGROUP free list, stamp {tag@+0x1d, arg@+0x1f},
/// free it through 1000:4a8f — then ALWAYS run the "no catch block"
/// funnel (push 0, ds:0x121d, ds:0x11fa → 1050:19ba) and abort via
/// 1120:15b5. The decomp's `CONCAT22(unaff_CS,0x179)` and the 4a8f
/// `push 1` constant are raw.
pub fn FUN_1038_0167(h: &mut dyn Hh16TailsHost, m: &mut FarMem, tag: u16, arg: u32) {
    h.stack_check_1000_41cb(4);
    // asm 0x0179-0x017f: cmp dword [0x11f6],0; je 0x1b9
    if m.d(dg(0x11f6)) != 0 {
        // asm 0x0181-0x0185: eax=[0x11f6]; [bp-6]=eax — the node
        let node = Far {
            off: m.d(dg(0x11f6)) as u16,
            seg: (m.d(dg(0x11f6)) >> 16) as u16,
        };
        // asm 0x0189-0x0192: [0x11f6] = node+0x18 (pop)
        let next = m.d(node.disp(0x18));
        m.set_d(dg(0x11f6), next);
        // asm 0x0196-0x019c: node+0x1d = tag
        m.set_w(node.disp(0x1d), tag);
        // asm 0x01a0-0x01a7: node+0x1f = arg dword
        m.set_d(node.disp(0x1f), arg);
        // asm 0x01ac-0x01b4: push node far; push 1; lcall 1000:4a8f
        h.free_1000_4a8f(node, 1);
    }
    // asm 0x01b9-0x01c3: push 0; push ds:0x121d; push ds:0x11fa;
    // lcall 1050:19ba; add sp,0xa — callee args: a=ds:0x11fa, b=ds:0x121d,
    // w=0 (last pushed first)
    h.throw_1050_19ba(0, dg(0x11fa), dg(0x121d));
    // asm 0x01cb: lcall 1120:15b5
    h.abort_1120_15b5();
}

/// `FUN_1038_01d7(tag, arg)` (asm `0x01d7-0x01fc`; decomp :9164): the
/// two-arg throw wrapper — push 0, arg dword, tag; call near 0x0167.
pub fn FUN_1038_01d7(h: &mut dyn Hh16TailsHost, m: &mut FarMem, tag: u16, arg: u32) {
    h.stack_check_1000_41cb(0);
    // asm 0x01e8-0x01f3: push 0; push dword [bp+8]; push [bp+6];
    // call 0x167; add sp,0xa
    FUN_1038_0167(h, m, tag, arg);
}

// ---------------------------------------------------------------------------
// seg 1048 (NE row 12, file 0x1b600, len 0x1e9c) — cursor-shape tail.
// DGROUP: [0x341c] = app hInstance word; ds:0x1238 "rotateCursor",
// ds:0x1245 "dragCursor".
// ---------------------------------------------------------------------------

/// ALIAS ROW (wave-31): `FUN_1048_1d3a` == [`crate::seg1048::FUN_1048_1d3a`]
/// (exact modulo DGROUP twin words; HH16 asm 0x1d3a..0x1e1c, UN asm same
/// bounds; twin cells 0x341c/0x1238/0x1245 HH ↔ 0x2d04/0xb2c/0xb39 UN —
/// ported there twin-parameterized with fixtures). Case-table record
/// (byte-verified from BOTH binaries at offset 0x1e1d, raw `7a 1d 91 1d
/// c7 1d ac 1d fd 1d e2 1d`): shape−2 indexes 6 words → 2→0x1d7a
/// (LoadCursor 0x7f00), 3→0x1d91 (0x7f01), 4→0x1dc7 ("rotateCursor"),
/// 5→0x1dac (0x7f02), 6→0x1dfd (al=0 default), 7→0x1de2 ("dragCursor");
/// SetCursor (ord 69) fires when the handle is nonzero. This matches the
/// decomp's own switch labels; an earlier draft of this file mis-grouped
/// the table words — the bytes above are the authority.

// ---------------------------------------------------------------------------
// seg 1050 (NE row 13, file 0x1dc00, len 0x1e00) — channel-alloc band.
// DGROUP: 10 channel records at 0x5730 (stride 0x101) with busy flag
// bytes at 0x5830+i*0x101; ds:0x613a default string, ds:0x1260 format.
// ---------------------------------------------------------------------------

/// `FUN_1050_1335()` (asm `0x1335-0x134b`; decomp :9534): constant 0.
pub fn FUN_1050_1335(h: &mut dyn Hh16TailsHost) -> u16 {
    h.stack_check_1000_41cb(0);
    // asm 0x1346: xor ax,ax
    0
}

/// `FUN_1050_134c(a, b)` (asm `0x134c-0x136e`; decomp :9548): forward
/// (a, b) to FUN_1118_01ad (ported below).
pub fn FUN_1050_134c(h: &mut dyn Hh16TailsHost, a: u16, b: u16) -> u16 {
    h.stack_check_1000_41cb(0);
    // asm 0x135d-0x1363: push b; push a; lcall 1118:01ad; add sp,4
    FUN_1118_01ad(h, a, b)
}

/// `FUN_1050_136f(a, b, out)` (asm `0x136f-0x13d8`; decomp :9563):
/// allocate one of the 10 channels — first i with `[0x5830 + i*0x101] ==
/// 0` builds a path via FUN_1118_009e(a, b, ds:0x5730+i*0x101), sets the
/// busy flag, stores i in *out and returns 0; all busy → *out = 0xffff
/// and returns 0xffd6 (−42).
pub fn FUN_1050_136f(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    a: u16,
    b: u16,
    out: Far,
) -> u16 {
    h.stack_check_1000_41cb(0);
    // asm 0x1381-0x13c7: si=0..9 scan
    for i in 0u16..10 {
        // asm 0x1385-0x1390: bx = si*0x101; cmp byte [bx+0x5830],0
        let rec = dg(0x5730 + i * 0x101);
        if m.b(dg(0x5830 + i * 0x101)) != 0 {
            continue; // asm 0x1390: jne 0x13c3 (inc si)
        }
        // asm 0x1392-0x13a3: push ds:rec far; push b; push a;
        // lcall 1118:009e; add sp,8 — callee src = Far{off=a, seg=b}
        h.path_build_1118_009e(Far { off: a, seg: b }, rec);
        // asm 0x13ab-0x13b1: mov byte [bx+0x5830],1
        m.set_b(dg(0x5830 + i * 0x101), 1);
        // asm 0x13b6-0x13b9: les bx,[bp+0xa]; mov es:[bx],si
        m.set_w(out, i);
        // asm 0x13bc: xor ax,ax
        return 0;
    }
    // asm 0x13c9-0x13d1: *out = 0xffff; ax = 0xffd6
    m.set_w(out, 0xffff);
    0xffd6
}

/// `FUN_1050_141b(i)` (asm `0x141b-0x145b`; decomp :9610): far record
/// pointer for a live channel i (0 <= i < 10, flag set) else 0:0.
pub fn FUN_1050_141b(h: &mut dyn Hh16TailsHost, m: &mut FarMem, i: u16) -> Far {
    h.stack_check_1000_41cb(0);
    // asm 0x142c-0x1443: cx=[bp+6]; or cx,cx; jl fail; cmp cx,0xa;
    // jge fail; flag byte check
    if i >= 10 || m.b(dg(0x5830 + i * 0x101)) == 0 {
        // asm 0x1454: xor dx,dx; xor ax,ax
        return Far::NULL;
    }
    // asm 0x1445-0x1450: ax = i*0x101 + 0x5730; dx = ds
    dg(0x5730 + i * 0x101)
}

/// `FUN_1050_145c(w, p)` (asm `0x145c-0x1498`; decomp :9628): return the
/// far string ref, defaulting a NULL `p` through the 1000:32f7 format
/// funnel (dst ds:0x613a, fmt ds:0x1260, w) and writing the default back
/// into the caller's stack slot ([bp+8]/[bp+0xa] — asm 1487-148b).
pub fn FUN_1050_145c(h: &mut dyn Hh16TailsHost, _m: &mut FarMem, w: u16, p: Far) -> Far {
    h.stack_check_1000_41cb(0);
    let mut p = p;
    // asm 0x146d-0x1472: cmp dword [bp+8],0; jne 0x148f
    if p == Far::NULL {
        // asm 0x1474-0x1484: push w; push ds:0x1260; push ds:0x613a;
        // lcall 1000:32f7; add sp,0xa
        h.fmt_1000_32f7(dg(0x613a), dg(0x1260), w);
        // asm 0x1487-0x148b: [bp+0xa]=ds; [bp+8]=0x613a (write-back)
        p = dg(0x613a);
    }
    // asm 0x148f-0x1492: dx:[bp+0xa]; ax:[bp+8]
    p
}

// ---------------------------------------------------------------------------
// seg 1118 (NE row 38, file 0x64800, len 0x1674) — the file-path + lerp
// tail band. 01ad builds a candidate path via 1118:009e then opens it;
// 101f is the lerp core; 10f5 lerps a 4-word rect.
// ---------------------------------------------------------------------------

/// `FUN_1118_01ad(a, b)` (asm `0x01ad-0x01fc`; decomp :39040): build a
/// path into the 0x188-byte ss frame via the 1118:009e builder, open it
/// through the OpenFile-family import (import-name offset 0x4a, pushes
/// path far, 0x200 buffer far, 0x200): failure (−1) → 0xffd5 (−43), else 0.
pub fn FUN_1118_01ad(h: &mut dyn Hh16TailsHost, a: u16, b: u16) -> u16 {
    // stack frame: [bp-0x104] path (0x188 bytes), [bp-0x18c] buffer 0x200
    let path = Far { off: 0u16.wrapping_sub(0x104), seg: SS_FRAME };
    let buf = Far { off: 0u16.wrapping_sub(0x18c), seg: SS_FRAME };
    h.stack_check_1000_41cb(0x18a);
    // asm 0x01bf-0x01cc: push ss:path; push b; push a; call 0x9e —
    // callee src = Far{off=a, seg=b}
    h.path_build_1118_009e(Far { off: a, seg: b }, path);
    // asm 0x01d2-0x01e1: push ss:path; push ss:buf; push 0x200;
    // lcall open-file import
    let r = h.open_file(path, buf, 0x200);
    // asm 0x01e6-0x01f4: cmp ax,-1 → 0xffd5 : 0
    if r == 0xffff {
        0xffd5
    } else {
        0
    }
}

/// `FUN_1118_101f(v, lo, hi, out_a, out_b)` (asm `0x101f-0x1081`; decomp
/// :39284): the lerp core — `out_a + (v − lo) * (out_b − out_a) / (hi −
/// lo)` with the asm's exact 16→32-bit C semantics: signed widen of (v−lo)
/// and (out_b−out_a), 32-bit imul, 32-bit idiv, result truncated to ax.
pub fn FUN_1118_101f(v: i16, lo: i16, hi: i16, out_a: i16, out_b: i16) -> u16 {
    // asm 0x1038-0x1045: movsx eax,v; [bp-6] = v; [bp-6] -= movsx(lo)
    let num = (v as i32) - (lo as i32);
    // asm 0x1049-0x1050: ax = si − out_b (out_a − out_b); cwde; imul
    let num = num * ((out_a as i32) - (out_b as i32));
    // asm 0x1059-0x106b: bx = movsx(lo − hi); cdq; idiv ebx — the asm's
    // negative divisor cancels its negative multiplicand (value-equal to
    // the decomp's (out_b−out_a)/(hi−lo), but the intermediates are the
    // asm's, so the port keeps them)
    let den = (lo as i32) - (hi as i32);
    let q = num / den;
    // asm 0x106f-0x1077: [bp-6] += movsx(out_a); return ax (low word)
    (q + out_a as i32) as u16
}

/// `FUN_1118_10f5(dst, src0, src1)` (asm `0x10f5-0x11c7`; decomp :39301):
/// lerp all four dst rect words from src0 to src1 — the exact call order
/// is +2, +6, +0, +4 (asm 0x112a/+2 → 0x115a/+6 → 0x1189/+0 → 0x11b7/+4).
pub fn FUN_1118_10f5(h: &mut dyn Hh16TailsHost, m: &mut FarMem, dst: Far, a: Far, b: Far) {
    let _ = h;
    h.stack_check_1000_41cb(0);
    // asm 0x1106-0x1130: dst+2 = 101f(dst+2, a+2, a+6, b+2, b+6)
    m.set_w(
        dst.disp(2),
        FUN_1118_101f(
            m.w(dst.disp(2)) as i16,
            m.w(a.disp(2)) as i16,
            m.w(a.disp(6)) as i16,
            m.w(b.disp(2)) as i16,
            m.w(b.disp(6)) as i16,
        ),
    );
    // asm 0x1137-0x1161: dst+6 = 101f(dst+6, a+2, a+6, b+2, b+6)
    m.set_w(
        dst.disp(6),
        FUN_1118_101f(
            m.w(dst.disp(6)) as i16,
            m.w(a.disp(2)) as i16,
            m.w(a.disp(6)) as i16,
            m.w(b.disp(2)) as i16,
            m.w(b.disp(6)) as i16,
        ),
    );
    // asm 0x1168-0x1192: dst+0
    m.set_w(
        dst,
        FUN_1118_101f(
            m.w(dst) as i16,
            m.w(a) as i16,
            m.w(a.disp(4)) as i16,
            m.w(b) as i16,
            m.w(b.disp(4)) as i16,
        ),
    );
    // asm 0x1195-0x11bf: dst+4
    m.set_w(
        dst.disp(4),
        FUN_1118_101f(
            m.w(dst.disp(4)) as i16,
            m.w(a) as i16,
            m.w(a.disp(4)) as i16,
            m.w(b) as i16,
            m.w(b.disp(4)) as i16,
        ),
    );
}

// ---------------------------------------------------------------------------
// seg 1108 (NE row 36, file 0x5ec00, len 0x2e49) — the dialog-group scan
// + the secondary-window teardown. Group records: list cursor [grp+0x10]
// (dword far), node stride = node.len word + 2; count word at
// [grp+0xc].far +4; node fields: +0 len, +4 ctrl far, +0xa item id.
// DGROUP: [0x3306] reposition flag, [0x331e] cached gdi object
// (the decomp's `s_blt_db_window_class_1150_330a + 0x14` additive render
// = 0x341e is a Ghidra artifact — asm 0x2192 reads [0x331e]; asm wins).
// NOTE (updated wave-35 D-lane): the window-proc at 0x20c — SDLOGWINPROC,
// decomp :35333, the big message dispatcher with the cs:0x9fc/0xa06 jump
// tables — is PORTED below beside the sDlogCreate band. Its true extent
// is 0x20c..0xa22 (0x2124 is FUN_1108_2124's start, past the 0a24/0aa8/
// 0b46/0b82/0bbd bands).
// ---------------------------------------------------------------------------

/// `FUN_1108_0128(grp, id)` (asm `0x0128-0x01a0`; decomp :35272): scan a
/// group's node list for `node.ctrl->+0 == id`; returns the far node or
/// 0:0.
pub fn FUN_1108_0128(_h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16) -> Far {
    // asm 0x013b-0x0146: cursor = [grp+0x10]
    let mut cur = m.d(grp.disp(0x10));
    // asm 0x014a: xor cx,cx — count re-read per iteration (asm 0x0188)
    let mut i: u16 = 0;
    loop {
        // asm 0x0188-0x0193: count = [ [grp+0xc] far +4 ]
        let head = m.d(grp.disp(0xc));
        let head_far = Far { off: head as u16, seg: (head >> 16) as u16 };
        if i >= m.w(head_far.disp(4)) {
            return Far::NULL; // asm 0x0195-0x0197
        }
        // asm 0x014e-0x015f: node = cursor; cursor += node.len + 2
        let node = Far { off: cur as u16, seg: (cur >> 16) as u16 };
        cur = cur.wrapping_add(u32::from(m.w(node)) + 2);
        // asm 0x0162-0x0177: node+4 dword nonzero && [ctrl+0] == id
        if m.d(node.disp(4)) != 0 {
            let ctrl = Far {
                off: m.d(node.disp(4)) as u16,
                seg: (m.d(node.disp(4)) >> 16) as u16,
            };
            if m.w(ctrl) == id {
                return node; // asm 0x0179-0x017c
            }
        }
        i += 1; // asm 0x0187
    }
}

/// `FUN_1108_01a1(grp, id)` (asm `0x01a1-0x020b`; decomp :35304): the
/// 0128 scan keyed on the node's own +0xa item id.
pub fn FUN_1108_01a1(_h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16) -> Far {
    let mut cur = m.d(grp.disp(0x10)); // asm 0x01b7-0x01bf
    let mut i: u16 = 0; // asm 0x01c3
    loop {
        let head = m.d(grp.disp(0xc));
        let head_far = Far { off: head as u16, seg: (head >> 16) as u16 };
        if i >= m.w(head_far.disp(4)) {
            return Far::NULL; // asm 0x01f3-0x0202
        }
        let node = Far { off: cur as u16, seg: (cur >> 16) as u16 };
        cur = cur.wrapping_add(u32::from(m.w(node)) + 2); // asm 0x01c7-0x01d8
        if m.w(node.disp(0xa)) == id {
            // asm 0x01db-0x01e2: cmp word es:[bx+0xa],si
            return node; // asm 0x01e4-0x01e7
        }
        i += 1; // asm 0x01f2
    }
}

/// `FUN_1108_2124(rec)` (asm `0x2124-0x21ab`; decomp :35975): secondary-
/// window teardown — hide + destroy the two windows recorded at
/// `rec+8 → holder {hwnd, id}`, drop the deferred popup via the landed
/// 1080:05e7 trampoline, clear the reposition flag [0x3306], zero the
/// holder, and release the cached gdi object [0x331e]. (The decomp's
/// `SHOWWINDOW(0x1000,0)`/2-word DESTROYWINDOW renders are Ghidra
/// ordinal-import garbles — the raw pushes are 1-word args.)
pub fn FUN_1108_2124(h: &mut dyn Hh16TailsHost, m: &mut FarMem, rec: Far) {
    h.stack_check_1000_41cb(0); // asm 0x212e-0x2130 (xor ax,ax)
    // asm 0x2135-0x2141: holder = [rec+8] far; push [holder]; push 0;
    // ShowWindow-family ord 42(hwnd, SW_HIDE)
    let holder = Far {
        off: m.d(rec.disp(8)) as u16,
        seg: (m.d(rec.disp(8)) >> 16) as u16,
    };
    h.show_window_42(m.w(holder), 0);
    // asm 0x2146-0x2151: push [holder+2]; DestroyWindow-family ord 53
    h.destroy_window_53(m.w(holder.disp(2)));
    // asm 0x2156-0x2161: [holder+2] = 0
    m.set_w(holder.disp(2), 0);
    // asm 0x2163-0x216f: push rec far; lcall 1080:05e7 (add sp,4)
    h.popup_defer_1080_05e7(rec);
    // asm 0x2171-0x217f: push [holder]; ord 53 again
    h.destroy_window_53(m.w(holder));
    // asm 0x2180-0x2185: [0x3306] = 0
    m.set_w(dg(0x3306), 0);
    // asm 0x2186-0x2191: [holder] = 0
    m.set_w(holder, 0);
    // asm 0x2192-0x21a2: if [0x331e] != 0: DeleteObject-family ord 69
    if m.w(dg(0x331e)) != 0 {
        h.delete_object_69(m.w(dg(0x331e)));
    }
    // asm 0x21a2-0x21a7: [0x331e] = 0
    m.set_w(dg(0x331e), 0);
}

// ---------------------------------------------------------------------------
// seg-1108 audio-band internals (AudioBand verdict slice): FUN_1108_0000
// (0x0000-0x0127, four Borland bodies) + FUN_1108_1f39 (0x1f39-0x1fa3),
// ported from the raw NE image — these ids are NOT in the decomp render.
// All targets below are reloc-resolved (tools/ne_relocs.py: record
// [operand_off:2][t1:2][t2:2][flags:2] directly after the segment data;
// t1 <= 7 = import ordinal {1 COMMDLG, 2 DDEML, 3 GDI, 4 KERNEL,
// 5 MMSYSTEM, 6 USER, 7 WIN87EM}, t1 >= 8 = internal cite 0x1000+8*(t1-1)
// — the mod-6/ord-0x2a ShowWindow law decomp-proven at 2124@0x2141).
// DGROUP strings (raw bytes): 0x3324 "%hd,%hd,%hd" (the scan fmt),
// 0x8940 = the 0x100-byte staged-text scratch (NUL at rest), 0x3306
// reposition flag, 0x330a "blt db window class", 0x3308 the audio class
// atom, 0x3306-band per the 2124 law.
// ---------------------------------------------------------------------------

/// `FUN_1108_0000(src, out_a, out_b, out_c) -> u16` (asm `0x0000-0x009d`):
/// stack check 0x108; len = str_len_1000_15dc(src); copy src's len+1
/// bytes (through the NUL — the `cmp si,di; jle` bound) into the ss:
/// bp-0x10a local, dropping every 0x20 byte (both cursors advance by
/// WORD adds — the 16-bit wrap law); zero *out_a/*out_b/*out_c (one word
/// each, zero order +0x12 → +0xe → +0xa); then scan_1000_337d(buf,
/// DGROUP:0x3324 ("%hd,%hd,%hd"), out_a, out_b, out_c) — 0x14 bytes of
/// pushed args (add sp,0x14) — and return its ax.
pub fn FUN_1108_0000(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    src: Far,
    out_a: Far,
    out_b: Far,
    out_c: Far,
) -> u16 {
    h.stack_check_1000_41cb(0x108); // asm 0x000a-0x0011 (mov ax,0x108)
    // asm 0x0026-0x0034: push src far; lcall 1000:15dc; di = ax
    let len = h.str_len_1000_15dc(src);
    // asm 0x001c-0x0023: buf far = ss:bp-0x10a (the far at [bp-0xa]);
    // SS_FRAME slot law: 0x10000 - 0x10a = 0xfef6
    let buf = Far { off: 0xfef6, seg: SS_FRAME };
    let mut cur = src; // the [bp-6] far cursor (WORD-advanced)
    let mut dst = buf; // the [bp-0xa] far cursor (WORD-advanced)
    // asm 0x0036-0x005b: si = 0; while si <= len (signed): al = *cur;
    // cwde; if ax != 0x20 { *dst = al; dst.off++ }; cur.off++; si++
    let mut si: u16 = 0;
    while (si as i16) <= (len as i16) {
        let al = m.b(cur);
        if al != 0x20 {
            m.set_b(dst, al);
            dst.off = dst.off.wrapping_add(1);
        }
        cur.off = cur.off.wrapping_add(1);
        si = si.wrapping_add(1);
    }
    // asm 0x005d-0x006e: *out_c = 0; *out_b = 0; *out_a = 0 (words)
    m.set_w(out_c, 0);
    m.set_w(out_b, 0);
    m.set_w(out_a, 0);
    // asm 0x0071-0x0092: push out_c/out_b/out_a fars, ds:0x3324, ss:buf;
    // lcall 1000:337d; add sp,0x14 — ax flows to the caller
    h.scan_1000_337d(buf, dg(0x3324), out_a, out_b, out_c)
}

/// `FUN_1108_009e(count, src) -> Far` (asm `0x009e-0x00df`): stack check
/// 0; count = min(count, 0xff) (SIGNED — a negative count keeps the copy
/// loop at zero iterations); copy `count` bytes from src into the DGROUP
/// scratch at 0x8940 (word-indexed, 16-bit wrap), NUL at +count, and
/// return ds:0x8940 (dx:ax).
pub fn FUN_1108_009e(h: &mut dyn Hh16TailsHost, m: &mut FarMem, count: u16, src: Far) -> Far {
    h.stack_check_1000_41cb(0); // asm 0x00a8-0x00ae (xor ax,ax)
    let mut cx = count;
    // asm 0x00b3-0x00b9: cmp cx,0xff; jle keep; cx = 0xff (signed)
    if (cx as i16) > 0xff {
        cx = 0xff;
    }
    // asm 0x00bc-0x00cf: si = 0; while si < cx (signed):
    // [0x8940 + si] = src[si]
    let mut si: u16 = 0;
    while (si as i16) < (cx as i16) {
        let b = m.b(Far { off: src.off.wrapping_add(si), seg: src.seg });
        m.set_b(dg(0x8940u16.wrapping_add(si)), b);
        si = si.wrapping_add(1);
    }
    // asm 0x00d1: mov byte [si-0x76c0],0 — NUL at 0x8940 + cx (word wrap)
    m.set_b(dg(0x8940u16.wrapping_add(cx)), 0);
    // asm 0x00d6-0x00d8: return ds:0x8940
    Far { off: 0x8940, seg: DGROUP_SEG }
}

/// asm 0x00f8-0x00fe (`sub ax,[bp+6]; cdq; sub ax,dx; sar ax,1`): the
/// signed (v − p) / 2 with C truncation toward zero.
fn center_half(v: u16, p: u16) -> u16 {
    let x = v.wrapping_sub(p) as i16 as i32;
    ((x - (x >> 31)) >> 1) as u16
}

/// `FUN_1108_00e0(p) -> u16` (asm `0x00e0-0x0103`): stack check 0;
/// get_system_metrics_179(0) (USER!ord 0xb3 — the CXSCREEN slot), then
/// the signed (v − p) / 2 — the x-centering helper the 0bbd band calls
/// for `-1` x fields (asm 0x0d6b `call 0xe0`).
pub fn FUN_1108_00e0(h: &mut dyn Hh16TailsHost, p: u16) -> u16 {
    h.stack_check_1000_41cb(0); // asm 0x00ea-0x00ec
    center_half(h.get_system_metrics_179(0), p) // asm 0x00f1-0x00fe
}

/// `FUN_1108_0104(p) -> u16` (asm `0x0104-0x0127`): the CYSCREEN twin —
/// get_system_metrics_179(1) — y-centering (the 0bbd band's asm 0x0db4).
pub fn FUN_1108_0104(h: &mut dyn Hh16TailsHost, p: u16) -> u16 {
    h.stack_check_1000_41cb(0); // asm 0x010e-0x0110
    center_half(h.get_system_metrics_179(1), p) // asm 0x0115-0x0122
}

/// `FUN_1108_1f39(rec)` (asm `0x1f39-0x1fa3`): stack check 8; walk the
/// thing list at [rec+0x10] (node stride = node.len word + 2 — the 0128
/// law), freeing every node's +4 far handle through 1120:0833 (pushes
/// seg, off — asm 0x1f7e/0x1f82, add sp,4) when the +4 dword is nonzero;
/// the guard re-reads the count word at [[rec+0xc]]+4 every pass
/// (`cmp …,si; jg` — signed).
pub fn FUN_1108_1f39(h: &mut dyn Hh16TailsHost, m: &mut FarMem, rec: Far) {
    h.stack_check_1000_41cb(8); // asm 0x1f43-0x1f4a (mov ax,8)
    // asm 0x1f4c-0x1f56: things = [rec+0x10] far (dword at [bp-0xa])
    let mut things = m.d(rec.disp(0x10));
    let grp = m.d(rec.disp(0xc));
    let gfar = Far { off: grp as u16, seg: (grp >> 16) as u16 };
    let mut si: u16 = 0;
    loop {
        // asm 0x1f8f-0x1f9a (loop tail): cmp [[rec+0xc]]+4, si; jg body
        if (m.w(gfar.disp(4)) as i16) <= (si as i16) {
            break;
        }
        let node = Far { off: things as u16, seg: (things >> 16) as u16 };
        // asm 0x1f64-0x1f6d: len = [node]; things.off += len + 2 (WORD)
        let len = m.w(node);
        things = (things & 0xffff_0000)
            | ((things as u16).wrapping_add(len).wrapping_add(2)) as u32;
        // asm 0x1f73-0x1f8b: if [node+4] dword != 0 → 1120:0833(seg, off)
        if m.d(node.disp(4)) != 0 {
            h.handle_free_1120_0833(m.w(node.disp(6)), m.w(node.disp(4)));
        }
        // asm 0x1f8e: inc si
        si = si.wrapping_add(1);
    }
}

// ---------------------------------------------------------------------------
// REMAIN (AudioBand verdict, next slice): FUN_1108_0bbd (asm
// `0x0bbd-0x1f38`, 0x137c bytes) — the sDlogCreate window builder +
// thing-list loader. Unported here; the census for the follow-up slice:
//   * 0x0bbd-0x0c58: WNDCLASS at ss:bp-0xa8 {style 8, proc 0xffff:0xffff
//     (the runtime-patched literal), cbClsExtra 0, cbWndExtra 4, hInst
//     [0x341c], hIcon 0, cursor = USER!ord 0xad(173)(0, 0x7f00), hbrBack
//     6, menu 0:0, class ds:0x330a "blt db window class"} → USER!ord
//     0x39(57) RegisterClass → [0x3308]; 0 → cite 10a0:1241 (the far-proc
//     patcher; also 0x0c53/0x0cb0/0x0cc0/0x0f55/0x0fe0/0x1dba).
//   * 0x0c58-0x105f: 0x32-byte memset via cite 1000:1410; record init
//     {0xfff4, 0, 0x2bc, bytes 4/2/0x22}; logfont at ss:bp-0x7c with
//     "Arial" (ds:0x334a) via cite 1000:156c; GDI!ord 0x39(57) font →
//     [0x331e]; USER!ord 0x1c(28)/0x9d(157); the [[rec+0xc]] +0xa/+8/
//     +0xe/+0xc rect into rec+0xe/+0x10/+0x12/+0x14; -1 fields centered
//     via call 0xe0 / call 0x104; flags [bp-8] = 0x82000080 | 0xc00000;
//     USER!ord 0xb3(179)(7)/(8) frame metrics → rec+0x1c/+0x1e; rec+0x14/
//     +0x16 clamped to the work area (USER!ord 0x11e(286) GetDesktopWindow
//     + USER!ord 0x20(32) GetDC); cite 10a0:1241; USER!ord 0x29(41);
//     USER!ord 0x2a(42) ShowWindow(hwnd, 5); USER!ord 0x7c(124); the
//     0x9e staged-text call (this family) with 0x18+[rec_c]; USER!ord
//     0x1c4(452) CreateWindow → rec+8->+0 / [bp-0x12] / [0x3306];
//     USER!ord 0x6f(111) SendMessage(hwnd, 0x30 WM_SETFONT, [0x331e], 0);
//     USER!ord 0x88(136) SetWindowLong(hwnd, 0, rec); KERNEL!ord
//     0x89(137) FatalAppExit(0, ds:0x3358 "Unable to allocate memory
//     (sDlogCreate)") on the null alloc.
//   * 0x1062-0x1d55: the thing-list loader loop (cursor [bp-0x18], stride
//     node.len+2): alloc 0x16 bytes per node via cite 10a8:060b (the dep),
//     FatalAppExit on null, then the per-opcode fill whose body drives
//     cite 10c0:{074e, 07e9, 082f, 085c, 1450} and cite 1018:14d8 (the
//     verdict's dep set).
//   * 0x1d55-0x1f38: loop exit — cite 1080:0575(rec); ShowWindow([0x3306],
//     5) USER!ord 0x2a(42); USER!ord 0x13(19); USER!ord 0xa(10) with
//     (0x6e, 0x63, 0) atom args; abort path MessageBoxes (ds:0x33fe
//     "Dialog timer not set", ds:0x3413 "DLOG") and the shared failure
//     exit at 0x1efd.
//   * The six AudioBand bodies (asm 0x1fa4/0x22fd/0x26cf/0x29ea/0x2b20/
//     0x2d19) + their remaining deps (1120:0833 — landed —,
//     10c0:{074e,07e9,082f,085c,1450}, 1000:15dc — landed above) close
//     the verdict after 0bbd. NOTE: the verdict's "1018:00cb" dep does
//     not exist — the record at operand 1108:0x2089 is (t1=4, t2=0xcb),
//     which under the ne_relocs pinned guard (t1<=7 AND t2<=0x800 →
//     import) decodes to KERNEL!ord 203(0xcb), the no-arg DebugBreak-
//     family call: 1fa4 site 0x2088 `cmp word es:[res+4],0xff; jle
//     0x209d; lcall KERNEL.203; push res far; lcall 10c0:1450`. No
//     function entry exists at 1018:0xcb (row 4 prologues 0x0000/0x0089/
//     0x01cb/…; 0xcb is mid-body of the 0x0089 body) and the sibling
//     records (4,0x12)/(4,0x13) decode as KERNEL.18/19 GlobalLock/
//     Unlock — the import reading is pinned.

// ---------------------------------------------------------------------------
// seg-1108 AUDIO-BAND TAIL BAND (SixBodies slice): the pre-0bbd helper
// quad 0a24/0aa8/0b46/0b82 + FUN_1000_3d10 (atoi, seg 1000 — its only
// in-band caller is 2938) + the per-thing action bodies 1fa4..2e34. All
// ported from the raw NE image; imports bound via tools/ne_relocs.py and
// named by the decomp render correlations documented per method above:
//   USER.22 = SetFocus (1110:0x1215 ↔ SETFOCUS), USER.34/35 =
//   EnableWindow/IsWindowEnabled (the 1028-twin names in
//   hh16_1128_10c0.rs), USER.37 = SetWindowText (1028-twin
//   user_set_window_text_1028_0025), USER.46 = GetParent (1110:0xdf8 ↔
//   GETPARENT at label 0xdfd), USER.50 = FindWindow (10a0:1241 body),
//   USER.111 = SendMessage (census + 1028-twin user_send_message_1028_006f),
//   USER.125 = InvalidateRect (1098:0x10b2 ↔ INVALIDATERECT),
//   USER.420 = wsprintf (10e0:0x2d9c ↔ _WSPRINTF), KERNEL.203 = the
//   no-arg DebugBreak-family tripwire (SeamDeps-pinned import reading).
// Calling convention: every body is `push cs; call near` (intra-segment
// far) or a 1078:12bc-13f5 far-dispatch target; args Pascal-push order,
// [bp+6] = first word. The per-thing record model: rec+4 = the ctrl far
// handle, rec+0xe = the opcode word, rec+0x14 = the flags dword.
// The opcode dispatch tables (cs:[bx+…] with bx = 2*(op − base)) decode
// from the raw bytes and are inlined as `match` arms below; each arm
// cites its raw case address.
// ---------------------------------------------------------------------------

/// `FUN_1000_3d10(s) -> u16` (asm `1000:3d0e-0x3d86`; decomp :4583): the
/// atoi over the DGROUP ctype table at 0x4a73. No stack check. Skip
/// leading bytes while `[0x4a73 + c] & 1` (do-while: at least one byte is
/// consumed); '+' skips, '-' sets the sign; decimal digits accumulate
/// `acc = acc*10 + d` in dx:ax (32-bit, the overflow path at 0x3d56
/// keeps the same wrapping law); exit on the first non-digit; `dec bp;
/// jl` negates the 32-bit acc only when '-' was seen; returns ax.
pub fn FUN_1000_3d10(_h: &mut dyn Hh16TailsHost, m: &mut FarMem, s: Far) -> u16 {
    let mut p = s;
    let mut bl;
    // asm 0x3d27-0x3d2e: do { bl = *si++; } while ([0x4a73 + bl] & 1)
    loop {
        bl = m.b(p);
        p = p.disp(1);
        if m.b(dg(0x4a73u16.wrapping_add(u16::from(bl)))) & 1 == 0 {
            break;
        }
    }
    // asm 0x3d30-0x3d41: bp = 0; '+' skips; '-' sets bp and skips
    let mut neg = false;
    if bl == 0x2b {
        bl = m.b(p);
        p = p.disp(1);
    } else if bl == 0x2d {
        neg = true;
        bl = m.b(p);
        p = p.disp(1);
    }
    // asm 0x3d42-0x3d74: digits; acc = acc*10 + d (32-bit wrap, the
    // 0x3d56 path is the same wrapping law)
    let mut acc: u32 = 0;
    while (0x30..=0x39).contains(&bl) {
        acc = acc
            .wrapping_mul(10)
            .wrapping_add(u32::from(bl - 0x30));
        bl = m.b(p);
        p = p.disp(1);
    }
    // asm 0x3d76-0x3d7f: dec bp; jl skips the neg; else neg dx:ax
    if neg {
        acc = (acc as i32).wrapping_neg() as u32;
    }
    acc as u16
}

/// `FUN_1108_0a24(hwnd, count, text, msg) -> u16` (asm `0x0a24-0x0aa7`):
/// stack check 0x100; walk `count` bytes at far `text` splitting on '\\'
/// (0x5c) into the ss:bp-0x102 buf (SS_FRAME slot 0xfefe); the NUL at
/// [buf+si] is written on EVERY pass (asm 0x0a73, both paths); on a
/// backslash with a nonempty segment: SendMessage(hwnd, msg, 0,
/// lparam = the buf far) via USER!111 (asm 0x0a50-0x0a5e) and count it
/// (di); the trailing partial segment flushes at 0x0a89. Returns di.
pub fn FUN_1108_0a24(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    hwnd: u16,
    mut count: u16,
    mut text: Far,
    msg: u16,
) -> u16 {
    h.stack_check_1000_41cb(0x100); // asm 0x0a2e-0x0a31 (mov ax,0x100)
    let buf = Far { off: 0xfefe, seg: SS_FRAME };
    let mut di: u16 = 0; // asm 0x0a38-0x0a3c
    let mut si: u16 = 0;
    // asm 0x0a7b-0x0a83: ax = [bp+8]; dec [bp+8]; or ax,ax; jne body
    loop {
        let ax = count;
        count = count.wrapping_sub(1);
        if ax == 0 {
            break;
        }
        let c = m.b(text);
        if c == 0x5c {
            // asm 0x0a4c-0x0a66: si != 0 → send(buf far); di++; si = 0
            if si != 0 {
                h.send_message_user_111(
                    hwnd,
                    msg,
                    0,
                    (u32::from(SS_FRAME) << 16) | u32::from(buf.off),
                );
                di = di.wrapping_add(1);
            }
            si = 0;
        } else {
            // asm 0x0a68-0x0a72: buf[si] = c; si++
            m.set_b(Far { off: buf.off.wrapping_add(si), seg: SS_FRAME }, c);
            si = si.wrapping_add(1);
        }
        // asm 0x0a73-0x0a78: buf[si] = 0 (both paths); text.off++
        m.set_b(Far { off: buf.off.wrapping_add(si), seg: SS_FRAME }, 0);
        text.off = text.off.wrapping_add(1);
    }
    // asm 0x0a85-0x0a9d: trailing flush (si != 0 → send; di++)
    if si != 0 {
        h.send_message_user_111(
            hwnd,
            msg,
            0,
            (u32::from(SS_FRAME) << 16) | u32::from(buf.off),
        );
        di = di.wrapping_add(1);
    }
    di // asm 0x0a9d: mov ax,di
}

/// `FUN_1108_0aa8(rec16, count, text) -> u16` (asm `0x0aa8-0x0b45`):
/// stack check 0x102; the 074e twin of 0a24 — split on '\\' into the ss:
/// bp-0x104 buf (SS_FRAME 0xfefc); the FIRST nonempty segment is
/// swallowed ([bp-4] starts 1, cleared on its backslash); every later
/// nonempty segment goes to list_put_10c0_074e(rec16, the buf far packed)
/// (asm 0x0ae6-0x0af7) — and the swallowed one ALSO counts in di (asm
/// 0x0afa inc di runs on the flag-clear path). The trailing flush at
/// 0x0b1c requires si != 0 AND the flag cleared. Returns di.
pub fn FUN_1108_0aa8(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    rec16: Far,
    mut count: u16,
    mut text: Far,
) -> u16 {
    h.stack_check_1000_41cb(0x102); // asm 0x0ab2-0x0ab5 (mov ax,0x102)
    let buf = Far { off: 0xfefc, seg: SS_FRAME };
    let mut first = true; // asm 0x0abc: [bp-4] = 1
    let mut di: u16 = 0;
    let mut si: u16 = 0;
    // asm 0x0b12-0x0b1a: ax = [bp+0xa]; dec; or ax,ax; jne body
    loop {
        let ax = count;
        count = count.wrapping_sub(1);
        if ax == 0 {
            break;
        }
        let c = m.b(text);
        if c == 0x5c {
            if si != 0 {
                if first {
                    // asm 0x0adf-0x0ae4: flag = 0, jmp 0xafa (di++)
                    first = false;
                } else {
                    // asm 0x0ae6-0x0af7: 10c0:074e(rec16, ss buf far)
                    h.list_put_10c0_074e(
                        rec16,
                        (u32::from(SS_FRAME) << 16) | u32::from(buf.off),
                    );
                }
                // asm 0x0afa: inc di (both paths)
                di = di.wrapping_add(1);
            }
            si = 0;
        } else {
            m.set_b(Far { off: buf.off.wrapping_add(si), seg: SS_FRAME }, c);
            si = si.wrapping_add(1);
        }
        // asm 0x0b0a-0x0b0f: buf[si] = 0; text.off++
        m.set_b(Far { off: buf.off.wrapping_add(si), seg: SS_FRAME }, 0);
        text.off = text.off.wrapping_add(1);
    }
    // asm 0x0b1c-0x0b3b: flush iff si != 0 && flag cleared; di++
    if si != 0 && !first {
        h.list_put_10c0_074e(
            rec16,
            (u32::from(SS_FRAME) << 16) | u32::from(buf.off),
        );
        di = di.wrapping_add(1);
    }
    di // asm 0x0b3b: mov ax,di
}

/// `FUN_1108_0b46(class, out, r0, r1, r2, r3)` (asm `0x0b46-0x0b81`):
/// stack check 0; writes the four words `out[0]=r0, out[2]=r1, out[4]=r2,
/// out[6]=r3` (asm order +2/+6/+0/+4). The `class` far at [bp+6] is
/// NEVER read by the body — the 0bbd sites (e.g. 0x1467: ds:0x339b, ss
/// buf, 2,0,0,0; add sp,0x10) push it for form; the signature carries it.
pub fn FUN_1108_0b46(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    _class: Far,
    out: Far,
    r0: u16,
    r1: u16,
    r2: u16,
    r3: u16,
) {
    h.stack_check_1000_41cb(0); // asm 0x0b50-0x0b52 (xor ax,ax)
    m.set_w(out.disp(2), r1); // asm 0x0b57-0x0b5d
    m.set_w(out.disp(6), r3); // asm 0x0b61-0x0b67
    m.set_w(out, r0); // asm 0x0b6b-0x0b71
    m.set_w(out.disp(4), r2); // asm 0x0b74-0x0b7a
}

/// `FUN_1108_0b82(a, b) -> bool` (asm `0x0b82-0x0bbc`): stack check 0;
/// walk the GetParent chain: si = a, di = b; `or si,si` first (a == 0 →
/// false), `cmp si,di` second (equal → true), else si = GetParent(si)
/// (USER!ord 0x2e(46), asm 0x0ba9-0x0bab) and repeat. Returns si == di.
pub fn FUN_1108_0b82(h: &mut dyn Hh16TailsHost, a: u16, b: u16) -> bool {
    h.stack_check_1000_41cb(0); // asm 0x0b8e-0x0b8f (xor ax,ax)
    let mut si = a; // asm 0x0b95
    let di = b; // asm 0x0b98
    loop {
        // asm 0x0bb1: or si,si → 0 returns false
        if si == 0 {
            return false;
        }
        // asm 0x0b9d: cmp si,di → equal returns true
        if si == di {
            return true;
        }
        // asm 0x0ba9-0x0baf: si = USER!46(si)
        si = h.get_parent_user_46(si);
    }
}

/// `FUN_1108_1fa4(id, a, b) -> u8` (asm `0x1fa4-0x2123`): stack check
/// 0xa; rec = 10a8:060b(0x28); null → 0. rec+8 = 10a8:060b(0x16); null →
/// free rec via 1120:0833 and 0. Fill: rec+0 = 0 (dword), rec+0x20 = id,
/// rec+0x14 = a, rec+0x16 = b, rec+0x22 = 0, rec+0x26 = 0, [[rec+8]+8] =
/// 0, [[rec+8]+0] = 0. res = 1018:14d8(0x64544c42 'BLTd', id); null →
/// close. rec+0xc = [res+0] (dword); if the word at [[rec+0xc]]+4 is
/// signed > 0xff: KERNEL.203 (asm 0x2088), rope_free_10c0_1450(res),
/// close (no 0bbd run). Else rec+0x10/0x12 = rec+0xe / [[rec+0xc]]+2+4
/// (asm 0x209d-0x20bd); ok = FUN_1108_0bbd(rec) (asm 0x20c8, al);
/// FUN_1108_1f39(rec); rope_free(res). Close: rec+0xc = 0 (dword), free
/// rec via 1120:0833, rec = 0. Returns ok.
pub fn FUN_1108_1fa4(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    id: u16,
    a: u16,
    b: u16,
) -> u8 {
    h.stack_check_1000_41cb(0xa); // asm 0x1fae-0x1fb1 (mov ax,0xa)
    let mut flag: u8 = 0; // asm 0x1fba: [bp-0xb] = 0
    let zero = Far::NULL;
    // asm 0x1fbe-0x1fd4: rec = 10a8:060b(0x28); null → 0x2119 (return 0)
    let rec = h.cell_alloc_10a8_060b(0x28);
    if rec == zero {
        return flag;
    }
    // asm 0x1fd8-0x1ff7: sub = 10a8:060b(0x16); rec+8 = sub; null → close
    let sub = h.cell_alloc_10a8_060b(0x16);
    m.set_w(rec.disp(8), sub.off); // asm 0x1fe3-0x1fea
    m.set_w(rec.disp(0xa), sub.seg);
    if m.d(rec.disp(8)) == 0 {
        // asm 0x2103-0x2117: free rec; rec = 0; return 0
        h.handle_free_1120_0833(rec.seg, rec.off);
        return flag;
    }
    m.set_d(rec, 0); // asm 0x1ffb-0x2005: rec+0 = 0
    m.set_w(rec.disp(0x20), id); // asm 0x2006-0x200c
    m.set_w(rec.disp(0x14), a); // asm 0x200d-0x2016
    m.set_w(rec.disp(0x16), b); // asm 0x2017-0x2020
    m.set_w(rec.disp(0x22), 0); // asm 0x2021-0x2029
    m.set_w(rec.disp(0x26), 0); // asm 0x202a-0x2032
    let sub_at = Far { off: sub.off, seg: sub.seg };
    m.set_w(sub_at.disp(8), 0); // asm 0x2033-0x203f: [[rec+8]+8] = 0
    m.set_w(sub_at, 0); // asm 0x2040-0x204b: [[rec+8]+0] = 0
    // asm 0x204c-0x2060: res = 1018:14d8('BLTd', id); null → close
    let res = h.res_fetch_1018_14d8(0x6454_4c42, id);
    if res == zero {
        // asm 0x20f7-0x2117 (close): rec+0xc = 0; free rec
        m.set_d(rec.disp(0xc), 0);
        h.handle_free_1120_0833(rec.seg, rec.off);
        return flag;
    }
    // asm 0x206a-0x2078: rec+0xc = [res+0] (dword)
    let rope = Far { off: m.w(res), seg: m.w(res.disp(2)) };
    m.set_d(rec.disp(0xc), m.d(res));
    // asm 0x2079-0x209b: [[rec+0xc]]+4 signed > 0xff → KERNEL.203 +
    // rope_free(res) + close (no 0bbd, no 1f39)
    if (m.w(rope.disp(4)) as i16) > 0xff {
        h.debug_break_kernel_203(); // asm 0x2088
        h.rope_free_10c0_1450(res); // asm 0x208d-0x2098
        m.set_d(rec.disp(0xc), 0); // asm 0x20f7-0x2102
        h.handle_free_1120_0833(rec.seg, rec.off); // asm 0x2103-0x210d
        return flag;
    }
    // asm 0x209d-0x20bd: rec+0x12 = rec+0xe;
    // rec+0x10 = rec+0xc + [[rec+0xc]]+2 + 4
    let ropelen = m.w(rope.disp(2));
    m.set_w(rec.disp(0x12), m.w(rec.disp(0xe)));
    m.set_w(rec.disp(0x10), m.w(rec.disp(0xc)).wrapping_add(ropelen).wrapping_add(4));
    // asm 0x20c1-0x20da: flag = FUN_1108_0bbd(rec); FUN_1108_1f39(rec)
    flag = FUN_1108_0bbd(h, m, rec);
    FUN_1108_1f39(h, m, rec);
    h.rope_free_10c0_1450(res); // asm 0x20de-0x20e9
    // asm 0x20f7-0x2117 (close): rec+0xc = 0; free rec; rec = 0
    m.set_d(rec.disp(0xc), 0);
    h.handle_free_1120_0833(rec.seg, rec.off);
    flag // asm 0x2119: mov al,[bp-0xb]
}

/// `FUN_1108_21ac(grp, id) -> u8` (asm `0x21ac-0x2227`): stack check 6;
/// node = 01a1(grp, id); opcode ∈ {0xc, 0xd, 0xe} →
/// SendMessage([ctrl+0], 0x400, 0, 0) == 1 sets the flag. Returns it.
pub fn FUN_1108_21ac(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16) -> u8 {
    h.stack_check_1000_41cb(6); // asm 0x21b6-0x21b9
    let mut flag: u8 = 0; // asm 0x21be: [bp-7] = 0
    let node = FUN_1108_01a1(h, m, grp, id); // asm 0x21c2-0x21d7
    let op = m.w(node.disp(0xe)); // asm 0x21d8-0x21de
    if op == 0xc || op == 0xd || op == 0xe {
        // asm 0x21f0-0x221a: SendMessage(ctrl, 0x400, 0, 0) == 1 → flag
        let hwnd = m.w(Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) });
        if h.send_message_user_111(hwnd, 0x400, 0, 0) == 1 {
            flag = 1; // asm 0x2216
        }
    }
    flag // asm 0x221e: mov al,[bp-7]
}

/// `FUN_1108_2228(grp, id, on) -> u8` (asm `0x2228-0x22be`): 21ac plus —
/// after the ==1 hit — SendMessage([ctrl+0], 0x401, (u8)on, 0) (asm
/// 0x2296-0x22ac). Returns the same flag.
pub fn FUN_1108_2228(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16, on: u8) -> u8 {
    h.stack_check_1000_41cb(6); // asm 0x2232-0x2235
    let mut flag: u8 = 0;
    let node = FUN_1108_01a1(h, m, grp, id);
    let op = m.w(node.disp(0xe));
    if op == 0xc || op == 0xd || op == 0xe {
        let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
        if h.send_message_user_111(m.w(ctrl), 0x400, 0, 0) == 1 {
            flag = 1; // asm 0x2292
            // asm 0x2296-0x22ac: SendMessage(ctrl, 0x401, (u8)on, 0)
            h.send_message_user_111(m.w(ctrl), 0x401, u16::from(on), 0);
        }
    }
    flag // asm 0x22b5
}

/// `FUN_1108_22bf(grp, id) -> u8` (asm `0x22bf-0x22fc`): stack check 4;
/// no opcode gate — al = IsWindowEnabled([ctrl+0]) (USER!ord 0x23(35),
/// asm 0x22ea-0x22f1).
pub fn FUN_1108_22bf(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16) -> u8 {
    h.stack_check_1000_41cb(4); // asm 0x22c9-0x22cc
    let node = FUN_1108_01a1(h, m, grp, id);
    let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
    let ax = h.is_window_enabled_user_35(m.w(ctrl)); // asm 0x22ee-0x22f1
    (ax & 0xff) as u8 // asm 0x22f6+: al kept (lea sp restores; ax's low byte flows)
}

/// `FUN_1108_22fd(grp, id, on) -> u8` (asm `0x22fd-0x2355`): stack check
/// 6; prev = al of IsWindowEnabled([ctrl+0]) (0x232c-0x232f), then
/// EnableWindow([ctrl+0], (u8)on) (USER!ord 0x22(34), asm 0x2337-0x2347).
/// Returns prev.
pub fn FUN_1108_22fd(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16, on: u8) -> u8 {
    h.stack_check_1000_41cb(6); // asm 0x2307-0x230a
    let node = FUN_1108_01a1(h, m, grp, id);
    let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
    let prev = (h.is_window_enabled_user_35(m.w(ctrl)) & 0xff) as u8; // asm 0x232c-0x2334
    // asm 0x2337-0x2347: EnableWindow(ctrl, zero-extended byte)
    h.enable_window_user_34(m.w(ctrl), u16::from(on));
    prev // asm 0x234c: mov al,[bp-7]
}

/// `FUN_1108_2356(grp, id) -> u16` (asm `0x2356-0x23cf`): stack check 4;
/// si = 0; opcodes {0xc,0xd,0xe} → SendMessage([ctrl+0], 0x400, 0, 0)
/// == 1 sets si = 0x8000 (asm 0x23bf). Returns si.
pub fn FUN_1108_2356(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16) -> u16 {
    h.stack_check_1000_41cb(4); // asm 0x2360-0x2363
    let mut si: u16 = 0; // asm 0x2369
    let node = FUN_1108_01a1(h, m, grp, id);
    let op = m.w(node.disp(0xe));
    if op == 0xc || op == 0xd || op == 0xe {
        let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
        if h.send_message_user_111(m.w(ctrl), 0x400, 0, 0) == 1 {
            si = 0x8000; // asm 0x23bf
        }
    }
    si // asm 0x23c6
}

/// `FUN_1108_23d0(grp, id, w) -> u16` (asm `0x23d0-0x246d`): 2356 plus —
/// SendMessage([ctrl+0], 0x401, ([bp+0xc] & 0x8000) ? 1 : 0, 0) (asm
/// 0x243c-0x245b). Returns the same si.
pub fn FUN_1108_23d0(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16, w: u16) -> u16 {
    h.stack_check_1000_41cb(4); // asm 0x23da-0x23dd
    let mut si: u16 = 0;
    let node = FUN_1108_01a1(h, m, grp, id);
    let op = m.w(node.disp(0xe));
    if op == 0xc || op == 0xd || op == 0xe {
        let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
        if h.send_message_user_111(m.w(ctrl), 0x400, 0, 0) == 1 {
            si = 0x8000; // asm 0x2439
        }
        // asm 0x243c-0x245b: SendMessage(ctrl, 0x401, bit15(w) ? 1 : 0, 0)
        let arg: u16 = if w & 0x8000 != 0 { 1 } else { 0 };
        h.send_message_user_111(m.w(ctrl), 0x401, arg, 0);
    }
    si // asm 0x2464
}

/// `FUN_1108_246e(grp, id, buf, max) -> u16` (asm `0x246e-0x2590`):
/// stack check 4; si = di = 0xffff; node = 01a1; dispatch on the opcode
/// through the 15-entry table at cs:0x2591 (op 0xc..0x1a, raw words
/// `1f25 1f25 8425 8425 8425 8425 8425 b624 8425 8425 1f25 1f25 8425
/// 8425 3b25`):
///   * 0xc, 0xd, 0x16, 0x17 → 0x251f: si = SendMessage([ctrl+0], 0x0d
///     WM_GETTEXT, max, lparam = buf) low word;
///   * 0x13 → 0x24b6: unless flags & 0x20, di = SendMessage(0x409, 0, 0)
///     low; if di >= 0: si = SendMessage(0x40b, di, 0) low, and if
///     (i16)(si+1) >= max then si = 0xffff else si = SendMessage(0x40a,
///     di, lparam = buf) low;
///   * 0x1a → 0x253b: di = list_count_10c0_085c(the ctrl+4 field
///     value); send list_send_10c0_07e9(inner, di, buf); si =
///     str_len_1000_15dc(buf);
///   * everything else (0xe..0x12, 0x14, 0x15, 0x18, 0x19, default) →
///     0x2584: si stays 0xffff. Returns si.
pub fn FUN_1108_246e(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    grp: Far,
    id: u16,
    buf: Far,
    max: u16,
) -> u16 {
    h.stack_check_1000_41cb(4); // asm 0x2478-0x247b
    let mut si: u16 = 0xffff; // asm 0x2482-0x2485
    let mut di: u16 = 0xffff; // asm 0x2485
    let node = FUN_1108_01a1(h, m, grp, id); // asm 0x2488-0x249d
    let op = m.w(node.disp(0xe)); // asm 0x249e-0x24a4
    let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
    match op {
        // table slots 0, 1, 10, 11 → 0x251f (WM_GETTEXT)
        0xc | 0xd | 0x16 | 0x17 => {
            // asm 0x251f-0x2537: SendMessage(ctrl, 0xd, max, buf); si = ax
            si = h.send_message_user_111(
                m.w(ctrl),
                0x0d,
                max,
                (u32::from(buf.seg) << 16) | u32::from(buf.off),
            ) as u16;
        }
        // table slot 7 → 0x24b6
        0x13 => {
            let flags = m.d(node.disp(0x14)); // asm 0x24b6-0x24bf
            if flags as u8 & 0x20 == 0 {
                // asm 0x24c2-0x24d9: di = SendMessage(0x409, 0, 0) low
                di = h.send_message_user_111(m.w(ctrl), 0x409, 0, 0) as u16;
            }
            // asm 0x24db-0x24dd: or di,di; jl 0x251d (return si = 0xffff)
            if (di as i16) >= 0 {
                // asm 0x24df-0x24f5: si = SendMessage(0x40b, di, 0) low
                si = h.send_message_user_111(m.w(ctrl), 0x40b, di, 0) as u16;
                // asm 0x24f7-0x24fd: (i16)(si+1) >= max → si = 0xffff
                if ((si.wrapping_add(1)) as i16) >= (max as i16) {
                    si = 0xffff; // asm 0x251a
                } else {
                    // asm 0x24ff-0x2516: si = SendMessage(0x40a, di, buf)
                    si = h.send_message_user_111(
                        m.w(ctrl),
                        0x40a,
                        di,
                        (u32::from(buf.seg) << 16) | u32::from(buf.off),
                    ) as u16;
                }
            }
        }
        // table slot 14 → 0x253b
        0x1a => {
            // asm 0x253b-0x2552: les bx,[bp-6]; les bx,es:[bx+4]; the
            // ctrl+4 field value IS the list rec far
            let inner = Far { off: m.w(ctrl.disp(4)), seg: m.w(ctrl.disp(6)) };
            di = h.list_count_10c0_085c(inner);
            // asm 0x2554-0x256f: 10c0:07e9(inner, di, buf) (result ignored)
            h.list_send_10c0_07e9(inner, di, buf);
            // asm 0x2572-0x2580: si = 1000:15dc(buf)
            si = h.str_len_1000_15dc(buf);
        }
        // table slots 2..6, 8, 9, 12, 13 and the ja default → 0x2584
        _ => {}
    }
    si // asm 0x2586: mov ax,si
}

/// `FUN_1108_25b0(grp, id) -> u16` (asm `0x25b0-0x26b0`): stack check
/// 0x104 (the ss:bp-0x106 scratch = SS_FRAME 0xfefa); si = di = 0xffff;
/// node = 01a1; dispatch through the 15-entry table at cs:0x26b1 (raw
/// words `3a26 3a26 3a26 a426 a426 f725 a426 a426 a426 3a26 3a26 3a26
/// a426 a426 5426`):
///   * 0xc, 0xd, 0xe, 0x15, 0x16, 0x17 → 0x263a: di = SendMessage([ctrl
///     +0], 0x0e WM_GETTEXTLENGTH, 0, 0) low;
///   * 0x11 → 0x25f7: unless flags & 0x20, si = SendMessage(0x409, 0, 0)
///     low; if si >= 0: di = SendMessage(0x40b, si, 0) low;
///   * 0x1a → 0x2654: si = list_count_10c0_085c(the ctrl+4 field
///     value); list_send_10c0_07e9(inner, si, ss scratch); di =
///     str_len_1000_15dc(ss scratch);
///   * everything else → 0x26a4. Returns di (NOT si).
pub fn FUN_1108_25b0(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16) -> u16 {
    h.stack_check_1000_41cb(0x104); // asm 0x25b9-0x25bc
    let mut si: u16 = 0xffff; // asm 0x25c6
    let mut di: u16 = 0xffff; // asm 0x25c3
    let scratch = Far { off: 0xfefa, seg: SS_FRAME }; // ss:bp-0x106
    let node = FUN_1108_01a1(h, m, grp, id);
    let op = m.w(node.disp(0xe));
    let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
    match op {
        // table slots 0, 1, 2, 9, 10, 11 → 0x263a (WM_GETTEXTLENGTH)
        0xc | 0xd | 0xe | 0x15 | 0x16 | 0x17 => {
            // asm 0x263a-0x2650: di = SendMessage(0xe, 0, 0) low
            di = h.send_message_user_111(m.w(ctrl), 0x0e, 0, 0) as u16;
        }
        // table slot 5 → 0x25f7
        0x11 => {
            let flags = m.d(node.disp(0x14)); // asm 0x25f7-0x2600
            if flags as u8 & 0x20 == 0 {
                // asm 0x2603-0x261a: si = SendMessage(0x409, 0, 0) low
                si = h.send_message_user_111(m.w(ctrl), 0x409, 0, 0) as u16;
            }
            // asm 0x261c-0x261e: or si,si; jl 0x2638 (return di)
            if (si as i16) >= 0 {
                // asm 0x2620-0x2636: di = SendMessage(0x40b, si, 0) low
                di = h.send_message_user_111(m.w(ctrl), 0x40b, si, 0) as u16;
            }
        }
        // table slot 14 → 0x2654
        0x1a => {
            m.set_b(scratch, 0); // asm 0x2654-0x2658: byte [bp-0x106] = 0
            // asm 0x2659-0x268d: the ctrl+4 field value is the list rec
            let inner = Far { off: m.w(ctrl.disp(4)), seg: m.w(ctrl.disp(6)) };
            si = h.list_count_10c0_085c(inner);
            // asm 0x2672-0x268d: 10c0:07e9(inner, si, ss scratch)
            h.list_send_10c0_07e9(inner, si, scratch);
            // asm 0x2690-0x269e: di = 1000:15dc(ss scratch)
            di = h.str_len_1000_15dc(scratch);
        }
        // table slots 3, 4, 6, 7, 8, 12, 13 and the ja default → 0x26a4
        _ => {}
    }
    di // asm 0x26a6: mov ax,di
}

/// `FUN_1108_26cf(rec, id, text)` (asm `0x26cf-0x291f`): stack check
/// 0xc; node = 01a1(rec, id); dispatch through the 12-entry table at
/// cs:0x2920 (op 0xc..0x17, raw words `1027 7a28 7a28 1629 1629 9228
/// dc28 1629 1629 1629 cb27 cb27`):
///   * 0xc → 0x2710: c = *text; if DGROUP[0x4a73 + (i8)c] & 2 → parse:
///     FUN_1108_0000(text, ctrl+8, ctrl+0xa, ctrl+0xc) then
///     InvalidateRect([ctrl+0], 0:0, 0); else if c == '#' → the same
///     parse of text+1 + InvalidateRect; else SetWindowText([ctrl+0],
///     text);
///   * 0xd, 0xe → 0x287a: SetWindowText([ctrl+0], text);
///   * 0xf, 0x10, 0x13, 0x14, 0x15 → 0x2916 (no-op);
///   * 0x11 → 0x2892: holder = the far field at rec+8 → parse into
///     holder+8/+0xa/+0xc, then InvalidateRect([0x3306], 0:0, 0);
///   * 0x12 → 0x28dc: SendMessage([ctrl+0], 0x405, 0, 0); then
///     FUN_1108_0a24([ctrl+0], str_len(text), text, 0x401);
///   * 0x16, 0x17 → 0x27cb: len = str_len(text); 0 → done; buf =
///     10a8:060b((u16)(str_len(text) + 0x65) zero-extended); null →
///     done; copy text → buf turning every 0xd into 0xd,0xa, NUL
///     terminates; SetWindowText([ctrl+0], buf); 1120:0833 frees buf.
pub fn FUN_1108_26cf(h: &mut dyn Hh16TailsHost, m: &mut FarMem, rec: Far, id: u16, text: Far) {
    h.stack_check_1000_41cb(0xc); // asm 0x26d9-0x26dc
    let node = FUN_1108_01a1(h, m, rec, id); // asm 0x26e1-0x26f7
    let op = m.w(node.disp(0xe)); // asm 0x26f8-0x26fb
    let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
    let hwnd = m.w(ctrl);
    match op {
        // table slot 0 → 0x2710
        0xc => {
            let c = m.b(text); // asm 0x2710-0x2716
            // asm 0x2717-0x271e: bx = (i8)c; test [0x4a73+bx], 2
            let digit = m.b(dg(0x4a73u16.wrapping_add((c as i8) as i16 as u16))) & 2 != 0;
            if digit {
                // asm 0x2720-0x2753: parse into ctrl+8/+0xa/+0xc
                FUN_1108_0000(
                    h,
                    m,
                    text,
                    Far { off: m.w(ctrl.disp(4)).wrapping_add(8), seg: m.w(ctrl.disp(6)) },
                    Far { off: m.w(ctrl.disp(4)).wrapping_add(0xa), seg: m.w(ctrl.disp(6)) },
                    Far { off: m.w(ctrl.disp(4)).wrapping_add(0xc), seg: m.w(ctrl.disp(6)) },
                );
                // asm 0x279d-0x27b1: InvalidateRect(hwnd, 0:0, 0)
                h.invalidate_rect_user_125(hwnd, Far::NULL, 0);
            } else if c == 0x23 {
                // asm 0x2755-0x2795: '#' → parse text+1
                let mut p = text;
                p.off = p.off.wrapping_add(1); // asm 0x278e-0x2792
                FUN_1108_0000(
                    h,
                    m,
                    p,
                    Far { off: m.w(ctrl.disp(4)).wrapping_add(8), seg: m.w(ctrl.disp(6)) },
                    Far { off: m.w(ctrl.disp(4)).wrapping_add(0xa), seg: m.w(ctrl.disp(6)) },
                    Far { off: m.w(ctrl.disp(4)).wrapping_add(0xc), seg: m.w(ctrl.disp(6)) },
                );
                h.invalidate_rect_user_125(hwnd, Far::NULL, 0);
            } else {
                // asm 0x27b3-0x27c3: SetWindowText(hwnd, text)
                h.set_window_text_user_37(hwnd, text);
            }
        }
        // table slots 1, 2 → 0x287a
        0xd | 0xe => {
            // asm 0x287a-0x288a: SetWindowText(hwnd, text)
            h.set_window_text_user_37(hwnd, text);
        }
        // table slot 5 → 0x2892
        0x11 => {
            // asm 0x2892-0x28c9: holder = far field at rec+8 → parse into
            // holder+8/+0xa/+0xc
            let hoff = m.w(rec.disp(8));
            let hseg = m.w(rec.disp(0xa));
            FUN_1108_0000(
                h,
                m,
                text,
                Far { off: hoff.wrapping_add(8), seg: hseg },
                Far { off: hoff.wrapping_add(0xa), seg: hseg },
                Far { off: hoff.wrapping_add(0xc), seg: hseg },
            );
            // asm 0x28cc-0x28d9: InvalidateRect([0x3306], 0:0, 0)
            h.invalidate_rect_user_125(m.w(dg(0x3306)), Far::NULL, 0);
        }
        // table slot 6 → 0x28dc
        0x12 => {
            // asm 0x28dc-0x28f3: SendMessage(hwnd, 0x405, 0, 0)
            h.send_message_user_111(hwnd, 0x405, 0, 0);
            // asm 0x28f4-0x2911: 0a24(hwnd, str_len(text), text, 0x401)
            let len = h.str_len_1000_15dc(text);
            FUN_1108_0a24(h, m, hwnd, len, text, 0x401);
        }
        // table slots 10, 11 → 0x27cb
        0x16 | 0x17 => {
            // asm 0x27cb-0x27db: len = str_len(text); 0 → done
            if h.str_len_1000_15dc(text) == 0 {
                return;
            }
            // asm 0x27df-0x2809: n = str_len(text); buf = 060b((u16)(n+0x65))
            let n = h.str_len_1000_15dc(text);
            let buf = h.cell_alloc_10a8_060b(u32::from(n.wrapping_add(0x65)));
            if buf == Far::NULL {
                return; // asm 0x280a-0x280f → 0x2877
            }
            let buf_far = Far { off: buf.off, seg: buf.seg };
            let mut src = text; // the [bp+0xc] cursor (off in a word slot)
            let mut dst = buf_far; // the [bp-0xe] cursor
            // asm 0x2811-0x284b: while *src != 0 { 0xd → 0xd,0xa else copy }
            loop {
                let c = m.b(src);
                if c == 0 {
                    break;
                }
                if c == 0xd {
                    m.set_b(dst, 0xd);
                    dst.off = dst.off.wrapping_add(1);
                    m.set_b(dst, 0xa);
                } else {
                    m.set_b(dst, c);
                }
                dst.off = dst.off.wrapping_add(1); // asm 0x283e
                src.off = src.off.wrapping_add(1); // asm 0x2841
            }
            m.set_b(dst, 0); // asm 0x284d-0x2853
            // asm 0x2854-0x2868: SetWindowText(hwnd, buf)
            h.set_window_text_user_37(hwnd, buf_far);
            // asm 0x2869-0x2876: 1120:0833 frees buf
            h.handle_free_1120_0833(buf.seg, buf.off);
        }
        // table slots 3, 4, 7, 8, 9 → 0x2916 (no-op)
        _ => {}
    }
}

/// `FUN_1108_2938(grp, id) -> u16` (asm `0x2938-0x297a`): stack check
/// 0x34; fetch up to 0x31 bytes of the item text into ss:bp-0x36 (SS_FRAME
/// 0xfeca) via 246e, then return atoi (1000:3d10) of the buf.
pub fn FUN_1108_2938(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16) -> u16 {
    h.stack_check_1000_41cb(0x34); // asm 0x2942-0x2945
    let buf = Far { off: 0xfeca, seg: SS_FRAME }; // ss:bp-0x36
    // asm 0x294a-0x295e: 246e(grp, id, ss buf, 0x31); add sp,0xc
    FUN_1108_246e(h, m, grp, id, buf, 0x31);
    // asm 0x2961-0x296e: 1000:3d10(ss buf)
    FUN_1000_3d10(h, m, buf)
}

/// `FUN_1108_297b(grp, id, value)` (asm `0x297b-0x29bc`): stack check
/// 0x32; wsprintf(ss:bp-0x34, ds:0x3418 "%d", value) (USER!ord 0x1a4(420),
/// caller cleans 0xa bytes), then 26cf(grp, id, ss buf) with the SS_FRAME
/// slot 0xfecc.
pub fn FUN_1108_297b(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16, value: u16) {
    h.stack_check_1000_41cb(0x32); // asm 0x2985-0x2988
    let buf = Far { off: 0xfecc, seg: SS_FRAME }; // ss:bp-0x34
    // asm 0x298d-0x299e: wsprintf(buf, ds:0x3418, value); add sp,0xa
    h.wsprintf_user_420(buf, dg(0x3418), value);
    // asm 0x29a1-0x29b3: 26cf(grp, id, ss buf); add sp,0xa
    FUN_1108_26cf(h, m, grp, id, buf);
}

/// `FUN_1108_29bd() -> u16` (asm `0x29bd-0x29d4`): stack check 0; the
/// always-true arm of the 1078 dispatch pair — returns 0xffff.
pub fn FUN_1108_29bd(h: &mut dyn Hh16TailsHost) -> u16 {
    h.stack_check_1000_41cb(0); // asm 0x29c7-0x29c9 (xor ax,ax)
    0xffff // asm 0x29ce
}

/// `FUN_1108_29d5() -> u16` (asm `0x29d5-0x29e9`): stack check 0; the
/// always-false twin — returns 0.
pub fn FUN_1108_29d5(h: &mut dyn Hh16TailsHost) -> u16 {
    h.stack_check_1000_41cb(0); // asm 0x29df-0x29e1 (xor ax,ax)
    0 // the retf carries ax = 0
}

/// `FUN_1108_29ea(grp, id, sel) -> u16` (asm `0x29ea-0x2b1f`): stack
/// check 0xa; si = sel, di = 0xffff, v = sel−1 ([bp-8]); node = 01a1;
/// opcode arms:
///   * 0x12: flags = node+0x14 (dword). bit 0x20 clear →
///     SendMessage([ctrl+0], 0x406, 1, lparam = (u32)v); set →
///     SendMessage([ctrl+0], 0x407, v, 0); on either, a result != −1
///     (the 32-bit dx:ax compare, asm 0x2a62-0x2a6f) sets di = v+1;
///   * 0x17: lo/hi = (sel >= 0) ? (sel, sel) : (0, 0xffff) (asm
///     0x2ad4-0x2ae5); SendMessage([ctrl+0], 0x401, 0, lparam =
///     (hi<<16)|lo) (asm 0x2aea-0x2b0c);
///   * 0x1a: if the ctrl+4 dword != 0 → ctl_chk_10c0_082f(inner, si) (asm
///     0x2aba-0x2acf);
///   * default → straight to 0x2b13. Returns di.
pub fn FUN_1108_29ea(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16, sel: u16) -> u16 {
    h.stack_check_1000_41cb(0xa); // asm 0x29f4-0x29f7
    let si = sel; // asm 0x29fe
    let mut di: u16 = 0xffff; // asm 0x2a01
    let v = sel.wrapping_sub(1); // asm 0x2a04-0x2a07 ([bp-8])
    let node = FUN_1108_01a1(h, m, grp, id); // asm 0x2a0a-0x2a1d
    let op = m.w(node.disp(0xe)); // asm 0x2a20-0x2a26
    let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
    let hwnd = m.w(ctrl);
    match op {
        // arm 0x2a3b
        0x12 => {
            let flags = m.d(node.disp(0x14)); // asm 0x2a3b-0x2a43
            if flags as u8 & 0x20 == 0 {
                // asm 0x2a47-0x2a77: 0x406, wparam 1, lparam v
                let r = h.send_message_user_111(hwnd, 0x406, 1, u32::from(v));
                if r != 0xffff_ffff {
                    di = v.wrapping_add(1); // asm 0x2a71-0x2a75
                }
            } else {
                // asm 0x2a79-0x2aa7: 0x407, wparam v (word), lparam 0
                let r = h.send_message_user_111(hwnd, 0x407, v, 0);
                if r != 0xffff_ffff {
                    di = v.wrapping_add(1); // asm 0x2aa1-0x2aa5
                }
            }
        }
        // arm 0x2ad4
        0x17 => {
            // asm 0x2ad4-0x2ae5: lo/hi pair (both = sel when sel >= 0)
            let (lo, hi): (u16, u16) = if (si as i16) >= 0 {
                (si, si)
            } else {
                (0, 0xffff)
            };
            // asm 0x2aea-0x2b0c: SendMessage(0x401, 0, (hi<<16)|lo)
            h.send_message_user_111(
                hwnd,
                0x401,
                0,
                (u32::from(hi) << 16) | u32::from(lo),
            );
        }
        // arm 0x2aa9
        0x1a => {
            // asm 0x2aa9-0x2ab8: gate on the ctrl+4 dword (the inner
            // handle packed); the SAME field is the 082f rec arg
            let inner = Far { off: m.w(ctrl.disp(4)), seg: m.w(ctrl.disp(6)) };
            if m.d(ctrl.disp(4)) != 0 {
                // asm 0x2aba-0x2acf: 10c0:082f(inner, si)
                h.ctl_chk_10c0_082f(inner, si);
            }
        }
        // arm 0x2b13 (default)
        _ => {}
    }
    di // asm 0x2b15: mov ax,di
}

/// `FUN_1108_2b20(grp, id, sel) -> u16` (asm `0x2b20-0x2bed`): stack
/// check 4; si = 0xffff, di = sel; node = 01a1; opcode arms:
///   * 0x12: bit 0x20 clear → si = SendMessage([ctrl+0], 0x409, 0, 0)
///     low, then si = (ax == 0xffff) ? 0xffff : ax+1 (asm 0x2b86-0x2b92);
///     bit set → the 32-bit −1-guarded SendMessage(0x408, di, 0) and
///     si = di+1 on hit (asm 0x2b95-0x2bbd);
///   * 0x1a → 0x2bc1: ax = list_count_10c0_085c(the ctrl+4 field value)
///     and RETURN it
///     immediately (asm 0x2bd5-0x2be0 pops and retfs without touching si);
///   * default → si stays 0xffff. Returns si (except the 0x1a early out).
pub fn FUN_1108_2b20(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16, sel: u16) -> u16 {
    h.stack_check_1000_41cb(4); // asm 0x2b2a-0x2b2d
    let mut si: u16 = 0xffff; // asm 0x2b34
    let di = sel; // asm 0x2b37
    let node = FUN_1108_01a1(h, m, grp, id);
    let op = m.w(node.disp(0xe));
    let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
    let hwnd = m.w(ctrl);
    match op {
        // arm 0x2b63
        0x12 => {
            let flags = m.d(node.disp(0x14)); // asm 0x2b63-0x2b6b
            if flags as u8 & 0x20 == 0 {
                // asm 0x2b6f-0x2b92: si = ax == 0xffff ? 0xffff : ax+1
                let ax = h.send_message_user_111(hwnd, 0x409, 0, 0) as u16;
                si = if ax == 0xffff { 0xffff } else { ax.wrapping_add(1) };
            } else {
                // asm 0x2b95-0x2bbd: 0x408 with the 32-bit −1 guard
                let r = h.send_message_user_111(hwnd, 0x408, di, 0);
                if r != 0xffff_ffff {
                    si = di.wrapping_add(1); // asm 0x2bba-0x2bbd
                }
            }
        }
        // arm 0x2bc1: early return of the 085c ax
        0x1a => {
            // asm 0x2bc1-0x2be0: lcall 10c0:085c with the ctrl+4 field
            // value; pop di/si; retf (ax kept)
            let inner = Far { off: m.w(ctrl.disp(4)), seg: m.w(ctrl.disp(6)) };
            return h.list_count_10c0_085c(inner);
        }
        _ => {}
    }
    si // asm 0x2be3: mov ax,si
}

/// `FUN_1108_2bee(grp, id) -> u16` (asm `0x2bee-0x2c4e`): stack check 4;
/// si = 0xffff; node = 01a1; opcode 0x12 → si = SendMessage([ctrl+0],
/// 0x411, 0, 0) low (asm 0x2c28-0x2c3f). Returns si.
pub fn FUN_1108_2bee(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16) -> u16 {
    h.stack_check_1000_41cb(4); // asm 0x2bf8-0x2bfb
    let mut si: u16 = 0xffff; // asm 0x2c01
    let node = FUN_1108_01a1(h, m, grp, id);
    let op = m.w(node.disp(0xe));
    if op == 0x12 {
        let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
        // asm 0x2c28-0x2c3f: SendMessage(0x411, 0, 0); si = ax
        si = h.send_message_user_111(m.w(ctrl), 0x411, 0, 0) as u16;
    }
    si // asm 0x2c45: mov ax,si
}

/// `FUN_1108_2c4f(grp, id, sel, data, max) -> u16` (asm `0x2c4f-0x2d18`):
/// stack check 6; di = sel, si = 0xffff, v = sel−1; node = 01a1; arms:
///   * 0x12: si = SendMessage([ctrl+0], 0x40b, v, 0) low; if
///     (i16)(si+1) >= max → si = 0xffff else si = SendMessage(0x40a, v,
///     lparam = data) low (asm 0x2c98-0x2cd9);
///   * 0x1a: list_send_10c0_07e9(inner, di, data) (asm 0x2cdc-0x2cf7),
///     then si = str_len_1000_15dc(data) (asm 0x2cfa-0x2d08);
///   * default → si = 0xffff. Returns si.
pub fn FUN_1108_2c4f(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    grp: Far,
    id: u16,
    sel: u16,
    data: Far,
    max: u16,
) -> u16 {
    h.stack_check_1000_41cb(6); // asm 0x2c59-0x2c5c
    let di = sel; // asm 0x2c63
    let mut si: u16 = 0xffff; // asm 0x2c66
    let v = sel.wrapping_sub(1); // asm 0x2c69-0x2c6c
    let node = FUN_1108_01a1(h, m, grp, id);
    let op = m.w(node.disp(0xe));
    let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
    let hwnd = m.w(ctrl);
    match op {
        // arm 0x2c98
        0x12 => {
            // asm 0x2c98-0x2cb2: si = SendMessage(0x40b, v, 0) low
            si = h.send_message_user_111(hwnd, 0x40b, v, 0) as u16;
            // asm 0x2cb2-0x2cb8: (i16)(si+1) >= max → 0x2cd7 (si = 0xffff)
            if ((si.wrapping_add(1)) as i16) >= (max as i16) {
                si = 0xffff; // asm 0x2cd7
            } else {
                // asm 0x2cba-0x2cd5: si = SendMessage(0x40a, v, data)
                si = h.send_message_user_111(
                    hwnd,
                    0x40a,
                    v,
                    (u32::from(data.seg) << 16) | u32::from(data.off),
                ) as u16;
            }
        }
        // arm 0x2cdc
        0x1a => {
            // asm 0x2cdc-0x2cf7: 10c0:07e9 with the ctrl+4 field value
            let inner = Far { off: m.w(ctrl.disp(4)), seg: m.w(ctrl.disp(6)) };
            h.list_send_10c0_07e9(inner, di, data);
            // asm 0x2cfa-0x2d08: si = 1000:15dc(data)
            si = h.str_len_1000_15dc(data);
        }
        _ => {}
    }
    si // asm 0x2d0e: mov ax,si
}

/// `FUN_1108_2d19(grp, id, sel, data) -> u16` (asm `0x2d19-0x2dcc`):
/// stack check 6; di = sel, si = 0xffff, v = sel−1; node = 01a1; arms:
///   * 0x12: msg = 0x401 when flags & 0x10 or di == 0x63 else 0x402 (asm
///     0x2d62-0x2d93); SendMessage([ctrl+0], msg, v, lparam = data) →
///     si = low (asm 0x2d94-0x2d9d);
///   * 0x1a: list_put_10c0_074e(inner, data packed) (asm 0x2da1-0x2dbb);
///   * default → si = 0xffff. Returns si.
pub fn FUN_1108_2d19(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    grp: Far,
    id: u16,
    sel: u16,
    data: Far,
) -> u16 {
    h.stack_check_1000_41cb(6); // asm 0x2d23-0x2d26
    let di = sel; // asm 0x2d2d
    let mut si: u16 = 0xffff; // asm 0x2d30
    let v = sel.wrapping_sub(1); // asm 0x2d33-0x2d36
    let node = FUN_1108_01a1(h, m, grp, id);
    let op = m.w(node.disp(0xe));
    let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
    let hwnd = m.w(ctrl);
    match op {
        // arm 0x2d62
        0x12 => {
            let flags = m.d(node.disp(0x14)); // asm 0x2d62-0x2d6c
            // asm 0x2d6a-0x2d93: bit 0x10 or di == 0x63 → 0x401, else 0x402
            let msg: u16 = if flags as u8 & 0x10 != 0 || di == 0x63 {
                0x401
            } else {
                0x402
            };
            // asm 0x2d94-0x2d9d: SendMessage(msg, v, data); si = ax
            si = h.send_message_user_111(
                hwnd,
                msg,
                v,
                (u32::from(data.seg) << 16) | u32::from(data.off),
            ) as u16;
        }
        // arm 0x2da1
        0x1a => {
            // asm 0x2da1-0x2dbb: 10c0:074e with the ctrl+4 field value +
            // the data far packed
            let inner = Far { off: m.w(ctrl.disp(4)), seg: m.w(ctrl.disp(6)) };
            h.list_put_10c0_074e(
                inner,
                (u32::from(data.seg) << 16) | u32::from(data.off),
            );
        }
        _ => {}
    }
    si // asm 0x2dc2: mov ax,si
}

/// `FUN_1108_2dcd(grp, id, sel)` (asm `0x2dcd-0x2e33`): stack check 6;
/// v = sel−1 (word dec, asm 0x2ddf-0x2de3); node = 01a1; opcode 0x12 →
/// SendMessage([ctrl+0], 0x403, v, 0) (asm 0x2e0f-0x2e22); opcode 0x13 →
/// nothing (asm 0x2e29). The asm returns whatever ax holds (the send
/// result on the 0x12 arm, else the incoming ax) — modeled as no return;
/// the 1078 dispatch discards it.
pub fn FUN_1108_2dcd(h: &mut dyn Hh16TailsHost, m: &mut FarMem, grp: Far, id: u16, sel: u16) {
    h.stack_check_1000_41cb(6); // asm 0x2dd7-0x2dda
    let v = sel.wrapping_sub(1); // asm 0x2ddf-0x2de3
    let node = FUN_1108_01a1(h, m, grp, id);
    let op = m.w(node.disp(0xe));
    if op == 0x12 {
        let ctrl = Far { off: m.w(node.disp(4)), seg: m.w(node.disp(6)) };
        // asm 0x2e0f-0x2e22: SendMessage(0x403, v, 0)
        h.send_message_user_111(m.w(ctrl), 0x403, v, 0);
    }
    // asm 0x2e29/0x2e2b: nothing
}

/// `FUN_1108_2e34()` (asm `0x2e34-0x2e48`): stack check 0 and return —
/// the last body of the segment (len 0x2e49).
pub fn FUN_1108_2e34(h: &mut dyn Hh16TailsHost) {
    h.stack_check_1000_41cb(0); // asm 0x2e3e-0x2e40 (xor ax,ax)
}

// ---------------------------------------------------------------------------
// seg 10c8 (NE row 28, file 0x4ae00, len 0x1bac) — the charset translate
// band. DGROUP: CP table at 0x1f08 (bytes[c] = translated); the kind-0
// case table at cs:[bx+0x179] (raw words `0127 0130 0130 0130 0130 0130
// 0130 0130 010c 0115 0130 011e` — 0xca→0x20, 0xd2→0x22, 0xd3→0x22,
// 0xd5→0x27, all else via the CP table).
// ---------------------------------------------------------------------------

/// `FUN_10c8_00ce(buf, len, quotes)` (asm `0x00ce-0x0178`; decomp
/// :26900): translate `len` bytes at far `buf` in place. quotes == 0 →
/// every byte goes through the DGROUP CP table at 0x1f08; quotes != 0 →
/// the case table first (0xca→' ', 0xd2/0xd3→'"', 0xd5→'\'', else the CP
/// table). The loop guard (`mov ax,dx; dec dx; or ax,ax; jg`) keeps the
/// caller's `len` word intact and tests the decaying copy.
pub fn FUN_10c8_00ce(h: &mut dyn Hh16TailsHost, m: &mut FarMem, buf: Far, mut len: u16, quotes: u8) {
    h.stack_check_1000_41cb(4);
    let mut p = buf; // asm 0x00e3: [bp-6] = buf
    // asm 0x00eb-0x00ef: cmp byte [bp+0xc],0; je 0x152 (table-only path)
    if quotes == 0 {
        while len != 0 {
            // asm 0x0154-0x0165: c = *p; *p = [0x1f08 + c]
            let c = m.b(p);
            m.set_b(p, m.b(dg(0x1f08 + u16::from(c))));
            p = p.disp(1); // asm 0x0168
            // asm 0x016b-0x0170: ax = len; dec dx; or ax,ax; jg
            len -= 1;
        }
    } else {
        while len != 0 {
            // asm 0x00f3-0x0107: c = *p; bx = (c − 0xca)*2; case table
            let c = m.b(p);
            let mapped = match c {
                // asm 0x010c/0x0115: → 0x22
                0xd2 | 0xd3 => 0x22,
                // asm 0x011e: → 0x27
                0xd5 => 0x27,
                // asm 0x0127: → 0x20
                0xca => 0x20,
                // asm 0x0130 (default + ja target): CP table
                _ => m.b(dg(0x1f08 + u16::from(c))),
            };
            m.set_b(p, mapped);
            p = p.disp(1); // asm 0x0146
            len -= 1;
        }
    }
}

/// `FUN_10c8_0206(buf, len, quotes)` (asm `0x0206-0x022c`; decomp
/// :26964): the quotes-on wrapper — same body with the flag forced to 1.
pub fn FUN_10c8_0206(h: &mut dyn Hh16TailsHost, m: &mut FarMem, buf: Far, len: u16, _q: u16) {
    h.stack_check_1000_41cb(0);
    // asm 0x0217-0x0223: push 1; push len; push buf far; call 0xce
    FUN_10c8_00ce(h, m, buf, len, 1);
}

// ---------------------------------------------------------------------------
// Fixture tests (hand-computed; HH16Tails lane bodies only — the
// UnlockTailsB lane keeps its own fixture module in its region).
// ---------------------------------------------------------------------------

#[cfg(test)]
mod hh16_tails_tests {
    use super::*;

    /// Inert-seam fixture recording every external call in order.
    struct Fx {
        events: Vec<String>,
        open_file_rv: u16,
        stricmp_rv: u16,
        str_len_rv: u16,
        scan_rv: u16,
        metrics_rv: u16,
        // audio-band tail seams (SixBodies)
        send_rv: u32,
        isenabled_rv: u16,
        enable_prev_rv: u16,
        parent_rv: u16,
        findwin_rv: u16,
        list_count_rv: u16,
        mac_rv: u16,
        alloc060b_null: bool,
        alloc060b_null_from: u16,
        alloc060b_ctr: u16,
        res_fetch_rv: Far,
        send_seq: Vec<u32>,
    }

    impl Default for Fx {
        fn default() -> Self {
            Fx {
                events: Vec::new(),
                open_file_rv: 0,
                stricmp_rv: 1,
                str_len_rv: 0,
                scan_rv: 0,
                metrics_rv: 0,
                send_rv: 0,
                isenabled_rv: 0,
                enable_prev_rv: 0,
                parent_rv: 0,
                findwin_rv: 0,
                list_count_rv: 0,
                mac_rv: 0,
                alloc060b_null: false,
                alloc060b_null_from: 0,
                alloc060b_ctr: 0,
                res_fetch_rv: Far::NULL,
                send_seq: Vec::new(),
            }
        }
    }

    fn f(o: u16, s: u16) -> Far {
        Far { off: o, seg: s }
    }
    fn fs(p: Far) -> String {
        format!("{:x}:{:x}", p.seg, p.off)
    }

    impl Hh16TailsHost for Fx {
        fn stricmp_1000_1598(&mut self, a: Far, b: Far) -> u16 {
            self.events.push(format!("stricmp({},{})", fs(a), fs(b)));
            self.stricmp_rv
        }
        fn free_1000_4a8f(&mut self, node: Far, flag: u16) {
            self.events.push(format!("free4a8f({}, {flag})", fs(node)));
        }
        fn far_copy_1000_480f(&mut self, dst: Far, src: Far, cx: u16) {
            self.events.push(format!("copy480f({},{},{cx})", fs(dst), fs(src)));
        }
        fn push_by_value_1000_4831(&mut self, src: Far, cx: u16) {
            self.events.push(format!("push4831({},{cx})", fs(src)));
        }
        fn alloc_1000_41b4(&mut self, n: u16) -> Far {
            f(0x1000u16.wrapping_add(n), 0x4000)
        }
        fn free_1000_40be(&mut self, p: Far) {
            self.events.push(format!("free40be({})", fs(p)));
        }
        fn fmt_1000_32f7(&mut self, dst: Far, src: Far, w: u16) {
            self.events.push(format!("fmt32f7({},{},{w})", fs(dst), fs(src)));
        }
        fn throw_1050_19ba(&mut self, w: u16, a: Far, b: Far) {
            self.events.push(format!("throw19ba({w},{},{})", fs(a), fs(b)));
        }
        fn abort_1120_15b5(&mut self) {
            self.events.push("abort15b5".into());
        }
        fn engine_api_1080_00f6(&mut self) {
            self.events.push("api00f6".into());
        }
        fn engine_api_1080_0127(&mut self) {
            self.events.push("api0127".into());
        }
        fn spec_set_1080_05af(&mut self, rec: Far, this: Far, mode: u16) {
            self.events
                .push(format!("spec05af({},{},{mode})", fs(rec), fs(this)));
        }
        fn wave_clear_10f0_24b9(&mut self, id: u16, a: u16, b: u16) {
            self.events.push(format!("wave24b9({id},{a},{b})"));
        }
        fn sprite_get_10f0_4557(&mut self, rect: [u16; 4], id: u16) -> u16 {
            self.events.push(format!("sprite4557({rect:?},{id})"));
            7
        }
        fn clip_get_1098_04fb(&mut self, out: Far) {
            self.events.push(format!("clip04fb({})", fs(out)));
        }
        fn rects_intersect_1118_0de0(&mut self, a: Far, b: Far, dst: Far) -> u16 {
            self.events
                .push(format!("intersect0de0({},{},{})", fs(a), fs(b), fs(dst)));
            1
        }
        fn scroll_bounds_1128_1470(&mut self, this: Far, pos: Far, out: Far) {
            self.events
                .push(format!("sbounds1470({},{},{})", fs(this), fs(pos), fs(out)));
        }
        fn dirty_add_1128_1390(&mut self, this: Far, pos: u32, flag: u16) {
            self.events
                .push(format!("dadd1390({},{pos:#x},{flag})", fs(this)));
        }
        fn dirty_end_1128_1402(&mut self, this: Far, pos: u32, flag: u16) {
            self.events
                .push(format!("dend1402({},{pos:#x},{flag})", fs(this)));
        }
        fn scroll_metric_10c0_09c3(
            &mut self,
            out_len: Far,
            len: u32,
            out_pos: Far,
            which: u16,
            metric: Far,
        ) -> u16 {
            self.events.push(format!(
                "smetric09c3({},{len},{},{which},{})",
                fs(out_len),
                fs(out_pos),
                fs(metric)
            ));
            0
        }
        fn tag_register_10c0_1302(&mut self, tag: u32, id: u16) -> Far {
            self.events.push(format!("tag1302({tag:#x},{id})"));
            f(0xbeef, 0x10c0)
        }
        fn idle_pump_1018_0717(&mut self, blk: Far, a: u16, b: u16, c: u16, d: u16, e: u16, f_: u16) {
            self.events.push(format!(
                "pump0717({},{a},{b},{c},{d},{e},{f_})",
                fs(blk)
            ));
        }
        fn res_fetch_1018_14d8(&mut self, res: u32, tag: u16) -> Far {
            self.events.push(format!("res14d8({res:#x},{tag})"));
            self.res_fetch_rv
        }
        // --- audio-band tail seams (SixBodies) ---
        fn set_focus_user_22(&mut self, hwnd: u16) -> u16 {
            self.events.push(format!("focus22({hwnd})"));
            0
        }
        fn enable_window_user_34(&mut self, hwnd: u16, on: u16) -> u16 {
            self.events.push(format!("enable34({hwnd},{on})"));
            self.enable_prev_rv
        }
        fn is_window_enabled_user_35(&mut self, hwnd: u16) -> u16 {
            self.events.push(format!("isenabled35({hwnd})"));
            self.isenabled_rv
        }
        fn set_window_text_user_37(&mut self, hwnd: u16, text: Far) {
            self.events
                .push(format!("settext37({hwnd},{})", fs(text)));
        }
        fn invalidate_rect_user_125(&mut self, hwnd: u16, rect: Far, erase: u16) {
            self.events
                .push(format!("inval125({hwnd},{},{erase})", fs(rect)));
        }
        fn get_parent_user_46(&mut self, hwnd: u16) -> u16 {
            self.events.push(format!("parent46({hwnd})"));
            self.parent_rv
        }
        fn find_window_user_50(&mut self, class: Far) -> u16 {
            self.events.push(format!("findwin50({})", fs(class)));
            self.findwin_rv
        }
        fn wsprintf_user_420(&mut self, buf: Far, fmt: Far, a: u16) -> u16 {
            self.events
                .push(format!("wspr420({},{},{a})", fs(buf), fs(fmt)));
            0
        }
        fn debug_break_kernel_203(&mut self) {
            self.events.push("dbgbrk203".into());
        }
        fn cell_alloc_10a8_060b(&mut self, bytes: u32) -> Far {
            self.events.push(format!("alloc060b({bytes:#x})"));
            self.alloc060b_ctr = self.alloc060b_ctr.wrapping_add(1);
            if self.alloc060b_null
                || (self.alloc060b_null_from != 0
                    && self.alloc060b_ctr >= self.alloc060b_null_from)
            {
                return Far::NULL;
            }
            f(self.alloc060b_ctr.wrapping_mul(0x40), 0x7000)
        }
        fn list_put_10c0_074e(&mut self, rec: Far, v: u32) {
            self.events.push(format!("list074e({},{v:#x})", fs(rec)));
        }
        fn list_send_10c0_07e9(&mut self, rec: Far, idx: u16, s: Far) -> u8 {
            self.events
                .push(format!("list07e9({},{idx},{})", fs(rec), fs(s)));
            0
        }
        fn ctl_chk_10c0_082f(&mut self, rec: Far, idx: u16) {
            self.events
                .push(format!("ctlchk082f({},{idx})", fs(rec)));
        }
        fn list_count_10c0_085c(&mut self, rec: Far) -> u16 {
            self.events.push(format!("list085c({})", fs(rec)));
            self.list_count_rv
        }
        fn mac_window_10a0_1241(&mut self) -> u16 {
            self.events.push("mac1241".into());
            self.mac_rv
        }
        fn send_message_user_111(&mut self, hwnd: u16, msg: u16, wparam: u16, lparam: u32) -> u32 {
            self.events
                .push(format!("msg111({hwnd},{msg:#x},{wparam},{lparam:#x})"));
            if !self.send_seq.is_empty() {
                return self.send_seq.remove(0);
            }
            self.send_rv
        }
        fn rope_len_1120_0e33(&mut self, rope: Far) -> u32 {
            3
        }
        fn rope_lock_1120_0fd1(&mut self, rope: Far) -> Far {
            f(0x3333, 0x5000)
        }
        fn rope_unlock_1120_0fe6(&mut self, rope: Far) {}
        fn rope_free_10c0_1450(&mut self, rope: Far) {}
        fn handle_free_1120_0833(&mut self, seg: u16, off: u16) {
            self.events.push(format!("free1120_0833({seg:#x},{off:#x})"));
        }
        fn str_len_1000_15dc(&mut self, s: Far) -> u16 {
            self.events.push(format!("len15dc({})", fs(s)));
            self.str_len_rv
        }
        fn scan_1000_337d(&mut self, buf: Far, fmt: Far, a: Far, b: Far, c: Far) -> u16 {
            self.events.push(format!(
                "scan337d({},{},{},{},{})",
                fs(buf),
                fs(fmt),
                fs(a),
                fs(b),
                fs(c)
            ));
            self.scan_rv
        }
        fn get_system_metrics_179(&mut self, idx: u16) -> u16 {
            self.events.push(format!("gsm179({idx})"));
            self.metrics_rv
        }
        fn str_copy_1000_156c(&mut self, dst: Far, src: Far) {
            self.events.push(format!("copy156c({},{})", fs(dst), fs(src)));
        }
        fn reg_window_msg_user_118(&mut self, name: Far) -> u16 {
            self.events.push(format!("regmsg118({})", fs(name)));
            0x1234
        }
        fn get_cur_task_kernel_36(&mut self) -> u16 {
            self.events.push("task36".into());
            7
        }
        fn post_app_msg_user_116(&mut self, task: u16, msg: u16, wparam: u16, lparam: u32) {
            self.events
                .push(format!("post116({task},{msg:#x},{wparam},{lparam:#x})"));
        }
        fn handle_drop_1120_0ddd(&mut self, seg: u16, off: u16) {
            self.events.push(format!("hdrop0ddd({seg:#x}:{off:#x})"));
        }
        fn cell_alloc_10a8_04ae(&mut self, bytes: u32) -> Far {
            f(0x10, 0x6000)
        }
        fn cell_grow_10a8_03b1(&mut self, cell: Far, bytes: u32) {}
        fn heap_tight_1120_0284(&mut self) -> u16 {
            0
        }
        fn local_1008_0xee(&mut self, s: Far) -> u16 {
            0xee
        }
        fn local_1008_0x1fa(&mut self) -> u16 {
            0x1fa
        }
        fn local_1008_0x177(&mut self, a: Far, w: u16, d: u32) -> u16 {
            0x177
        }
        fn item_rect_1068_0c92(&mut self, rec: Far) -> Far {
            f(0x11, 0x6800)
        }
        fn item_dur_1068_0d30(&mut self, rec: Far) -> Far {
            f(0x12, 0x6800)
        }
        fn body_rec_1068_0bad(&mut self, rec: Far) -> Far {
            f(0x13, 0x6800)
        }
        fn walk_scan_1068_1980(&mut self, rec: Far, out: Far, flag: u16) {}
        fn measure_fold_1098_2b8f(&mut self, cell: Far, s: Far, len: u32, out: Far) {}
        fn measure_1098_2d2b(&mut self, cell: Far, s: Far, out: Far, len: u32, w: u16) -> u16 {
            0x2d2b
        }
        fn line_measure_1090_06d7(
            &mut self,
            x: u16,
            y: u16,
            blk: Far,
            c: u16,
            d: u16,
            e: u16,
        ) -> u16 {
            0x6d7
        }
        #[allow(clippy::too_many_arguments)]
        fn caption_1090_0860(
            &mut self,
            a: Far,
            b: u16,
            c: Far,
            d: u16,
            e: Far,
            f_: u16,
            g: u32,
            h_: u16,
            out: Far,
            i: u16,
        ) {
        }
        fn render_1030_0a34(&mut self, a: u32, b: Far, c: u32, d: u32, e: Far, f_: u32, out: Far, g: Far) {}
        fn render_post_1030_1e95(&mut self, a: u32, b: u32, c: Far, d: Far) {}
        fn slot_init_1090_0000(&mut self, a: Far, out: Far) {}
        fn slot_post_1090_003a(&mut self, a: Far) {}
        #[allow(clippy::too_many_arguments)]
        fn caption_layout_1090_104e(
            &mut self,
            blk: Far,
            w_a: u16,
            w_b: u16,
            w_c: u16,
            w_d: u16,
            d_e: u32,
            w_f: u16,
            w_g: u16,
            w_h: u16,
            w_i: u16,
            d_j: u32,
            byte_k: u16,
            zero: u32,
        ) {
        }
        fn cult_handler_1100_05fc(&mut self, handler: Far) {
            self.events.push(format!("cult05fc({})", fs(handler)));
        }
        fn path_build_1118_009e(&mut self, src: Far, dst: Far) {
            self.events.push(format!("path009e({},{})", fs(src), fs(dst)));
        }
        fn open_file(&mut self, path: Far, buf: Far, len: u16) -> u16 {
            self.events
                .push(format!("open({},{},{len})", fs(path), fs(buf)));
            self.open_file_rv
        }
        fn idle_10b0_0c15(&mut self, w: u16) {
            self.events.push(format!("idle0c15({w:#x})"));
        }
        fn idle_10b0_0c3b(&mut self) {
            self.events.push("idle0c3b".into());
        }
        fn idle_10b0_0d1a(&mut self) {
            self.events.push("idle0d1a".into());
        }
        fn show_window_42(&mut self, hwnd: u16, cmd: u16) {
            self.events.push(format!("show42({hwnd},{cmd})"));
        }
        fn destroy_window_53(&mut self, hwnd: u16) {
            self.events.push(format!("destroy53({hwnd})"));
        }
        fn delete_object_69(&mut self, handle: u16) {
            self.events.push(format!("delobj69({handle})"));
        }
        fn popup_defer_1080_05e7(&mut self, rec: Far) {
            self.events.push(format!("popup05e7({})", fs(rec)));
        }
        fn sysmenu_10e0_0bd2(&mut self) {}
    }

    #[test]
    fn fun_1008_11a4_scan() {
        // two 0x6d0 records; ids at +6 = 7 and 9; count [0x770] = 2
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let base = f(0x400, 0x3000);
        mem.set_d(dg(0x76c), u32::from(base.off) | u32::from(base.seg) << 16);
        mem.set_w(dg(0x770), 2);
        mem.set_w(base.disp(6), 7);
        mem.set_w(base.disp(0x6d0 + 6), 9);
        assert_eq!(FUN_1008_11a4(&mut fx, mem, 9), base.disp(0x6d0));
        assert_eq!(FUN_1008_11a4(&mut fx, mem, 7), base);
        assert_eq!(FUN_1008_11a4(&mut fx, mem, 8), Far::NULL);
        // count zero → miss even with matching record
        mem.set_w(dg(0x770), 0);
        assert_eq!(FUN_1008_11a4(&mut fx, mem, 7), Far::NULL);
    }

    #[test]
    fn fun_1008_120e_and_075e() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let base = f(0x800, 0x3000);
        mem.set_d(dg(0x76c), u32::from(base.off) | u32::from(base.seg) << 16);
        mem.set_w(dg(0x770), 1);
        mem.set_w(base.disp(6), 0x42);
        mem.set_w(base.disp(2), 0x1234);
        assert_eq!(FUN_1008_120e(&mut fx, mem, 0x42), 0x1234);
        assert_eq!(FUN_1008_120e(&mut fx, mem, 0x43), 0);
        assert_eq!(FUN_1008_075e(&mut fx, mem, 0x42), 1);
        assert_eq!(FUN_1008_075e(&mut fx, mem, 0x43), 0);
    }

    #[test]
    fn fun_1008_0f82_name_scan() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let base = f(0x400, 0x3000);
        mem.set_d(dg(0x76c), u32::from(base.off) | u32::from(base.seg) << 16);
        mem.set_w(dg(0x770), 1);
        mem.set_w(base.disp(6), 0x11); // the record id 0f82 looks up
        mem.set_w(base.disp(0x129), 3); // 3 name slots
        // stricmp match on the FIRST slot (mock always answers "equal")
        // → returns {off: slot0, seg: c} — asm 0x0fd2-0x0fd8
        fx.stricmp_rv = 0;
        let r = FUN_1008_0f82(&mut fx, mem, 0x11, f(0x5555, 0x6666), 0x77);
        assert_eq!(r, Far { off: 0x400 + 0x12b, seg: 0x77 });
        assert_eq!(
            fx.events,
            vec![format!("stricmp({:x}:{:x},{:x}:{:x})", 0x6666, 0x5555, 0x3000, 0x400 + 0x12b)]
        );
        // no match at all → NULL
        fx.events.clear();
        fx.stricmp_rv = 1;
        assert_eq!(FUN_1008_0f82(&mut fx, mem, 1, f(3, 4), 5), Far::NULL);
    }

    #[test]
    fn fun_1028_006d_jump_table() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        FUN_1028_006d(&mut fx, 0);
        assert_eq!(fx.events, vec!["idle0c15(0x570e)".to_string()]);
        fx.events.clear();
        FUN_1028_006d(&mut fx, 2);
        assert_eq!(fx.events, vec!["idle0c3b".to_string()]);
        fx.events.clear();
        FUN_1028_006d(&mut fx, 4);
        assert_eq!(fx.events, vec!["idle0d1a".to_string()]);
        // cases 1, 3 and the >4 default fall straight through
        for op in [1u16, 3, 5, 0xffff] {
            fx.events.clear();
            FUN_1028_006d(&mut fx, op);
            assert!(fx.events.is_empty());
        }
    }

    #[test]
    fn fun_1038_0000_zero_slot() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let p = f(0x900, 0x7000);
        mem.set_d(p, 0xffff_ffff);
        mem.set_d(p.disp(4), 0xffff_ffff);
        mem.set_w(p.disp(8), 0xbeef);
        FUN_1038_0000(mem, p);
        assert_eq!(mem.w(p), 0);
        assert_eq!(mem.d(p.disp(2)), 0);
        assert_eq!(mem.d(p.disp(6)), 0);
    }

    #[test]
    fn fun_1038_0167_free_list_and_throw() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        // node at 0x31:0000; next pointer at node+0x18 = 0
        let node = f(0, 0x31);
        mem.set_d(dg(0x11f6), u32::from(node.seg) << 16);
        mem.set_d(node.disp(0x18), 0);
        FUN_1038_0167(&mut fx, mem, 0x179, 0xcafe_f00d);
        // free list popped to 0
        assert_eq!(mem.d(dg(0x11f6)), 0);
        // node+0x1d = tag word; node+0x1f = arg dword
        assert_eq!(mem.w(node.disp(0x1d)), 0x179);
        assert_eq!(mem.d(node.disp(0x1f)), 0xcafe_f00d);
        assert_eq!(
            fx.events,
            vec![
                "free4a8f(31:0, 1)".to_string(),
                "throw19ba(0,1150:11fa,1150:121d)".to_string(),
                "abort15b5".to_string(),
            ]
        );
        // empty free list → straight to the throw funnel
        fx.events.clear();
        FUN_1038_0167(&mut fx, mem, 1, 2);
        assert_eq!(
            fx.events,
            vec![
                "throw19ba(0,1150:11fa,1150:121d)".to_string(),
                "abort15b5".to_string(),
            ]
        );
    }

    #[test]
    fn fun_1050_136f_channel_alloc() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        // channels 0 and 1 busy; 2 free
        mem.set_b(dg(0x5830), 1);
        mem.set_b(dg(0x5830 + 0x101), 1);
        let out = f(0, 0);
        let r = FUN_1050_136f(&mut fx, mem, 0x11, 0x22, out);
        assert_eq!(r, 0);
        assert_eq!(mem.w(out), 2);
        assert_eq!(mem.b(dg(0x5830 + 2 * 0x101)), 1);
        // src = Far{off: 0x11, seg: 0x22}; dst = ds:0x5730+2*0x101
        assert_eq!(
            fx.events,
            vec![format!(
                "path009e(22:11,1150:{:x})",
                0x5730 + 2 * 0x101
            )]
        );
        // all busy → *out = −1, return 0xffd6 (round 1 already marked
        // channel 2; mark the remaining seven)
        fx.events.clear();
        for i in 3u16..10 {
            mem.set_b(dg(0x5830 + i * 0x101), 1);
        }
        let r = FUN_1050_136f(&mut fx, mem, 1, 2, out);
        assert_eq!(r, 0xffd6);
        assert_eq!(mem.w(out), 0xffff);
    }

    #[test]
    fn fun_1050_141b_channel_ptr() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        mem.set_b(dg(0x5830 + 3 * 0x101), 1);
        assert_eq!(FUN_1050_141b(&mut fx, mem, 3), dg(0x5730 + 3 * 0x101));
        assert_eq!(FUN_1050_141b(&mut fx, mem, 4), Far::NULL);
        assert_eq!(FUN_1050_141b(&mut fx, mem, 10), Far::NULL);
        assert_eq!(FUN_1050_141b(&mut fx, mem, 0), Far::NULL);
    }

    #[test]
    fn fun_1050_145c_string_default() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        // NULL → fmt funnel + default ds:0x613a
        let r = FUN_1050_145c(&mut fx, mem, 0x55, Far::NULL);
        assert_eq!(r, dg(0x613a));
        assert_eq!(
            fx.events,
            vec!["fmt32f7(1150:613a,1150:1260,85)".to_string()]
        );
        // non-NULL → untouched
        fx.events.clear();
        let p = f(0x77, 0x88);
        assert_eq!(FUN_1050_145c(&mut fx, mem, 1, p), p);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1050_134c_forwarder() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        fx.open_file_rv = 0;
        assert_eq!(FUN_1050_134c(&mut fx, 0x2a, 0x2b), 0);
        assert_eq!(
            fx.events,
            vec!["path009e(2b:2a,fffe:fefc)".to_string(), "open(fffe:fefc,fffe:fe74,512)".to_string()]
        );
    }

    #[test]
    fn fun_1118_01ad_open_result() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        fx.open_file_rv = 0xffff;
        assert_eq!(FUN_1118_01ad(&mut fx, 1, 2), 0xffd5);
        fx.open_file_rv = 3;
        assert_eq!(FUN_1118_01ad(&mut fx, 1, 2), 0);
    }

    #[test]
    fn fun_1118_101f_lerp() {
        // out_a + (v − lo) * (out_b − out_a) / (hi − lo)
        // 10 + (5 − 0) * (20 − 10) / (10 − 0) = 15
        assert_eq!(FUN_1118_101f(5, 0, 10, 10, 20), 15);
        // negative intermediate: v=−1, lo=0, hi=4, out 0..8 → −2
        assert_eq!(FUN_1118_101f(-1, 0, 4, 0, 8), 0xfffeu16); // −2 low word
        // the asm sign pair: (v−lo)*(out_a−out_b)/(lo−hi) — 7 + (3−0)*(7−99)/(0−10) = 7 + 276/10 (idiv truncates toward zero: 27.6 → 27) = 34
        assert_eq!(FUN_1118_101f(3, 0, 10, 7, 99), 34);
        // identity at the endpoints
        assert_eq!(FUN_1118_101f(0, 0, 10, 7, 99), 7);
        assert_eq!(FUN_1118_101f(10, 0, 10, 7, 99), 99);
    }

    #[test]
    fn fun_1118_10f5_rect_lerp() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let dst = f(0x40, 0x5000);
        let a = f(0x50, 0x5000);
        let b = f(0x60, 0x5000);
        // dst = (0, 0, 10, 10); a = (0, 0, 10, 10); b = (20, 20, 30, 30)
        for (p, v) in [(dst, 0u16), (dst.disp(2), 0), (dst.disp(4), 10), (dst.disp(6), 10)] {
            mem.set_w(p, v);
        }
        for (p, v) in [(a, 0u16), (a.disp(2), 0), (a.disp(4), 10), (a.disp(6), 10)] {
            mem.set_w(p, v);
        }
        for (p, v) in [(b, 20u16), (b.disp(2), 20), (b.disp(4), 30), (b.disp(6), 30)] {
            mem.set_w(p, v);
        }
        FUN_1118_10f5(&mut fx, mem, dst, a, b);
        // +2: v=0, lo=0, hi=10, out 20..30 → 20 + (0−0)*10/10 = 20
        assert_eq!(mem.w(dst.disp(2)), 20);
        // +6: v=10 → 20 + (10−0)*(30−20)/(10−0) = 30
        assert_eq!(mem.w(dst.disp(6)), 30);
        // +0: v=dst+0=0 → 20 + (0−0)*x = 20; +4: v=10 → 20 + (10−0)*(20−30)/(0−10) = 30
        assert_eq!(mem.w(dst), 20);
        assert_eq!(mem.w(dst.disp(4)), 30);
    }

    #[test]
    fn fun_1108_0128_scan() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3100);
        // group: [grp+0xc] = head far; head+4 = count 2; [grp+0x10] = node far
        let head = f(0x100, 0x3100);
        let node0 = f(0x200, 0x3100);
        mem.set_d(grp.disp(0xc), u32::from(head.off) | u32::from(head.seg) << 16);
        mem.set_w(head.disp(4), 2);
        mem.set_d(grp.disp(0x10), u32::from(node0.off) | u32::from(node0.seg) << 16);
        // node0: len word 6 → stride 8; ctrl far at +4 → 0x4000:0x300 with +0 = 0x77
        mem.set_w(node0, 6);
        mem.set_d(node0.disp(4), u32::from(0x300u16) | u32::from(0x4000u16) << 16);
        mem.set_w(f(0x300, 0x4000), 0x77);
        // node1 at +8: len 0xa; ctrl 0x4000:0x500 with +0 = 0x99
        let node1 = f(0x208, 0x3100);
        mem.set_w(node1, 0xa);
        mem.set_d(node1.disp(4), u32::from(0x500u16) | u32::from(0x4000u16) << 16);
        mem.set_w(f(0x500, 0x4000), 0x99);
        assert_eq!(FUN_1108_0128(&mut fx, mem, grp, 0x99), node1);
        assert_eq!(FUN_1108_0128(&mut fx, mem, grp, 0x77), node0);
        assert_eq!(FUN_1108_0128(&mut fx, mem, grp, 0x78), Far::NULL);
    }

    #[test]
    fn fun_1108_01a1_scan() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3100);
        let head = f(0x100, 0x3100);
        let node0 = f(0x200, 0x3100);
        mem.set_d(grp.disp(0xc), u32::from(head.off) | u32::from(head.seg) << 16);
        mem.set_w(head.disp(4), 1);
        mem.set_d(grp.disp(0x10), u32::from(node0.off) | u32::from(node0.seg) << 16);
        mem.set_w(node0, 6);
        mem.set_w(node0.disp(0xa), 0x1234);
        assert_eq!(FUN_1108_01a1(&mut fx, mem, grp, 0x1234), node0);
        assert_eq!(FUN_1108_01a1(&mut fx, mem, grp, 0x1235), Far::NULL);
    }

    #[test]
    fn fun_1108_2124_teardown() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let rec = f(0, 0x3100);
        let holder = f(0x80, 0x4000);
        mem.set_d(rec.disp(8), u32::from(holder.off) | u32::from(holder.seg) << 16);
        mem.set_w(holder, 0x1111); // hwnd
        mem.set_w(holder.disp(2), 0x2222); // id
        mem.set_w(dg(0x3306), 5);
        mem.set_w(dg(0x331e), 0x3344);
        FUN_1108_2124(&mut fx, mem, rec);
        assert_eq!(
            fx.events,
            vec![
                "show42(4369,0)".to_string(),
                "destroy53(8738)".to_string(),
                "popup05e7(3100:0)".to_string(),
                "destroy53(4369)".to_string(),
                "delobj69(13124)".to_string(),
            ]
        );
        assert_eq!(mem.w(holder), 0);
        assert_eq!(mem.w(holder.disp(2)), 0);
        assert_eq!(mem.w(dg(0x3306)), 0);
        assert_eq!(mem.w(dg(0x331e)), 0);
        // zeroed gdi cell → no DeleteObject
        fx.events.clear();
        FUN_1108_2124(&mut fx, mem, rec);
        assert_eq!(
            fx.events,
            vec![
                "show42(0,0)".to_string(),
                "destroy53(0)".to_string(),
                "popup05e7(3100:0)".to_string(),
                "destroy53(0)".to_string(),
            ]
        );
    }

    #[test]
    fn fun_10c8_00ce_translate() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let buf = f(0, 0x7000);
        // CP table: [0x1f08 + c] = (c − 0x80) & 0xff (arbitrary test law)
        for c in 0u16..0x100 {
            mem.set_b(dg(0x1f08 + c), ((c.wrapping_sub(0x80) & 0xff)) as u8);
        }
        // quotes==0: every byte via the CP table
        let data = [0x41u8, 0xca, 0xd2, 0x00];
        for (i, c) in data.iter().enumerate() {
            mem.set_b(buf.disp(i as u16), *c);
        }
        FUN_10c8_00ce(&mut fx, mem, buf, 4, 0);
        let expect = |c: u8| (c as u16).wrapping_sub(0x80) & 0xff;
        assert_eq!(
            (mem.b(buf), mem.b(buf.disp(1)), mem.b(buf.disp(2)), mem.b(buf.disp(3))),
            (expect(0x41) as u8, expect(0xca) as u8, expect(0xd2) as u8, expect(0) as u8)
        );
        // quotes!=0: 0xca→0x20, 0xd2/0xd3→0x22, 0xd5→0x27, rest via table
        let data2 = [0xcau8, 0xd2, 0xd3, 0xd5, 0x41];
        for (i, c) in data2.iter().enumerate() {
            mem.set_b(buf.disp(i as u16), *c);
        }
        FUN_10c8_00ce(&mut fx, mem, buf, 5, 1);
        assert_eq!(
            (
                mem.b(buf),
                mem.b(buf.disp(1)),
                mem.b(buf.disp(2)),
                mem.b(buf.disp(3)),
                mem.b(buf.disp(4))
            ),
            (0x20, 0x22, 0x22, 0x27, expect(0x41) as u8)
        );
    }

    #[test]
    fn fun_10c8_0206_wrapper() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let buf = f(0, 0x7000);
        mem.set_b(buf, 0xca);
        for c in 0u16..0x100 {
            mem.set_b(dg(0x1f08 + c), 0x5a);
        }
        FUN_10c8_0206(&mut fx, mem, buf, 1, 0);
        assert_eq!(mem.b(buf), 0x20); // the forced flag=1 path
    }

    // ---- 1108 audio-band internals + the 1028 wrapper band ----

    #[test]
    fn fun_1108_0000_space_strip_scan() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let src = f(0x10, 0x2000);
        for (i, b) in b"1, 2,3\0".iter().enumerate() {
            mem.set_b(src.disp(i as u16), *b);
        }
        fx.str_len_rv = 6; // strlen("1, 2,3")
        fx.scan_rv = 3;
        let (oa, ob, oc) = (f(0x20, 0x2000), f(0x30, 0x2000), f(0x40, 0x2000));
        mem.set_w(oa, 0x1111);
        mem.set_w(ob, 0x2222);
        mem.set_w(oc, 0x3333);
        let rv = FUN_1108_0000(&mut fx, mem, src, oa, ob, oc);
        assert_eq!(rv, 3);
        // the ss:bp-0x10a buffer holds the space-stripped copy incl. NUL
        let buf = f(0xfef6, SS_FRAME);
        assert_eq!(mem.b(buf), b'1');
        assert_eq!(mem.b(buf.disp(1)), b',');
        assert_eq!(mem.b(buf.disp(2)), b'2');
        assert_eq!(mem.b(buf.disp(3)), b',');
        assert_eq!(mem.b(buf.disp(4)), b'3');
        assert_eq!(mem.b(buf.disp(5)), 0); // the NUL is copied (si <= len)
        // the outs are zeroed before the scanner runs
        assert_eq!(mem.w(oa), 0);
        assert_eq!(mem.w(ob), 0);
        assert_eq!(mem.w(oc), 0);
        assert_eq!(
            fx.events,
            vec![
                "len15dc(2000:10)".to_string(),
                "scan337d(fffe:fef6,1150:3324,2000:20,2000:30,2000:40)".to_string(),
            ]
        );
    }

    #[test]
    fn fun_1108_009e_staged_copy() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let src = f(0, 0x2000);
        for (i, b) in b"AUDIO\0".iter().enumerate() {
            mem.set_b(src.disp(i as u16), *b);
        }
        assert_eq!(FUN_1108_009e(&mut fx, mem, 5, src), dg(0x8940));
        for (i, b) in b"AUDIO".iter().enumerate() {
            assert_eq!(mem.b(dg(0x8940 + i as u16)), *b);
        }
        assert_eq!(mem.b(dg(0x8945)), 0); // NUL at +count
        // clamp: 0x1234 → 0xff (signed compare), copy stops at 0xff bytes
        for i in 0..0x200u16 {
            mem.set_b(src.disp(i), b'x');
        }
        FUN_1108_009e(&mut fx, mem, 0x1234, src);
        assert_eq!(mem.b(dg(0x8940 + 0xfe)), b'x');
        assert_eq!(mem.b(dg(0x8940 + 0xff)), 0); // NUL at +0xff
        // negative count: zero copy iterations, NUL wraps to 0x893f
        FUN_1108_009e(&mut fx, mem, 0xffff, src);
        assert_eq!(mem.b(dg(0x893f)), 0);
    }

    #[test]
    fn fun_1108_00e0_0104_center_half() {
        let mut fx = Fx::default();
        // (640 − 100) / 2 = 270
        fx.metrics_rv = 640;
        assert_eq!(FUN_1108_00e0(&mut fx, 100), 270);
        assert_eq!(fx.events, vec!["gsm179(0)".to_string()]);
        // C truncation: (10 − 13) / 2 = −1 (cdq; sub ax,dx; sar ax,1)
        fx.events.clear();
        fx.metrics_rv = 10;
        assert_eq!(FUN_1108_00e0(&mut fx, 13), 0xffffu16);
        // (7 − 0) / 2 = 3 (odd dividend truncates toward zero)
        fx.events.clear();
        fx.metrics_rv = 7;
        assert_eq!(FUN_1108_00e0(&mut fx, 0), 3);
        // 0104 = the CYSCREEN twin (idx 1): (480 − 0) / 2 = 240
        fx.events.clear();
        fx.metrics_rv = 480;
        assert_eq!(FUN_1108_0104(&mut fx, 0), 240);
        assert_eq!(fx.events, vec!["gsm179(1)".to_string()]);
    }

    #[test]
    fn fun_1108_1f39_thing_free_walk() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let rec = f(0, 0x3000);
        let grp = f(0, 0x3100);
        // nodes in one segment block: n0 {len 0xe, ctrl 0:0},
        // n1 {len 0xe, ctrl 4000:1234}, n2 {len 8, ctrl 5000:5678} —
        // stride = len + 2 walks 0x3200:0 → :0x10 → :0x20
        let n0 = f(0, 0x3200);
        let n1 = n0.disp(0x10);
        let n2 = n0.disp(0x20);
        mem.set_w(n0, 0xe);
        mem.set_w(n1, 0xe);
        mem.set_d(n1.disp(4), 0x4000_1234);
        mem.set_w(n2, 8);
        mem.set_d(n2.disp(4), 0x5000_5678);
        mem.set_d(rec.disp(0xc), ((grp.seg as u32) << 16) | grp.off as u32);
        mem.set_d(rec.disp(0x10), ((n0.seg as u32) << 16) | n0.off as u32);
        mem.set_w(grp.disp(4), 3);
        FUN_1108_1f39(&mut fx, mem, rec);
        // n0's ctrl is 0:0 → skipped; n1/n2 freed (seg, off push order)
        assert_eq!(
            fx.events,
            vec![
                "free1120_0833(0x4000,0x1234)".to_string(),
                "free1120_0833(0x5000,0x5678)".to_string(),
            ]
        );
        // the count guard is re-read per pass: count 2 walks n0/n1 only
        fx.events.clear();
        mem.set_w(grp.disp(4), 2);
        FUN_1108_1f39(&mut fx, mem, rec);
        assert_eq!(
            fx.events,
            vec!["free1120_0833(0x4000,0x1234)".to_string()]
        );
        // count 0 → no iterations
        fx.events.clear();
        mem.set_w(grp.disp(4), 0);
        FUN_1108_1f39(&mut fx, mem, rec);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1028_0000_register_and_post() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        FUN_1028_0000(&mut fx, mem, 0x42);
        assert_eq!(
            fx.events,
            vec![
                "regmsg118(1150:11da)".to_string(),
                "task36".to_string(),
                "post116(7,0x1234,66,0x0)".to_string(),
            ]
        );
        assert_eq!(mem.w(dg(0x11d8)), 0x1234);
        // second call: the message id is already registered
        fx.events.clear();
        FUN_1028_0000(&mut fx, mem, 1);
        assert_eq!(
            fx.events,
            vec!["task36".to_string(), "post116(7,0x1234,1,0x0)".to_string()]
        );
    }

    #[test]
    fn fun_1028_003d_stage_and_fire() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let x = f(0x80, 0x2000);
        FUN_1028_003d(&mut fx, mem, x);
        assert_eq!(
            fx.events,
            vec![
                "copy156c(1150:570e,2000:80)".to_string(),
                "regmsg118(1150:11da)".to_string(),
                "task36".to_string(),
                "post116(7,0x1234,0,0x0)".to_string(),
            ]
        );
    }

    #[test]
    fn fun_1028_00b9_msg_filter() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let msg = f(0, 0x2100);
        mem.set_w(dg(0x11d8), 0x99);
        mem.set_w(msg.disp(2), 0x99);
        mem.set_w(msg.disp(4), 2);
        assert_eq!(FUN_1028_00b9(&mut fx, mem, msg), 1);
        // op 2 dispatches through the landed 1028:006d → 10b0:0c3b
        assert_eq!(fx.events, vec!["idle0c3b".to_string()]);
        // hwnd mismatch → 0, no dispatch
        fx.events.clear();
        mem.set_w(msg.disp(2), 0x98);
        assert_eq!(FUN_1028_00b9(&mut fx, mem, msg), 0);
        assert!(fx.events.is_empty());
        // unregistered message → 0 even on an hwnd match
        fx.events.clear();
        mem.set_w(msg.disp(2), 0x99);
        mem.set_w(dg(0x11d8), 0);
        assert_eq!(FUN_1028_00b9(&mut fx, mem, msg), 0);
        assert!(fx.events.is_empty());
    }

    // -------------------------------------------------------------------
    // Audio-band tail band (SixBodies): the 01a1 group staging helper +
    // the per-body tests. Every expected value below is hand-computed
    // against the raw asm anchors cited in the doc comments.
    // -------------------------------------------------------------------

    /// Stage a one-node group for the landed 01a1 lookup: grp+0xc = the
    /// far count head (+4 = count word), grp+0x10 = the far node cursor,
    /// node+0 = len word, node+4 = ctrl far, node+0xa = id, node+0xe =
    /// opcode; ctrl+0 = hwnd.
    fn stage_thing(
        m: &mut FarMem,
        grp: Far,
        head: Far,
        node: Far,
        ctrl: Far,
        id: u16,
        op: u16,
        hwnd: u16,
    ) {
        m.set_d(grp.disp(0xc), ((head.seg as u32) << 16) | head.off as u32);
        m.set_d(grp.disp(0x10), ((node.seg as u32) << 16) | node.off as u32);
        m.set_w(head.disp(4), 1);
        m.set_w(node, 6); // the 01a1 stride: len + 2
        m.set_d(node.disp(4), ((ctrl.seg as u32) << 16) | ctrl.off as u32);
        m.set_w(node.disp(0xa), id);
        m.set_w(node.disp(0xe), op);
        m.set_w(ctrl, hwnd);
    }

    #[test]
    fn fun_1000_3d10_atoi() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        // real ctype bytes at 0x4a73: ' ' = 0x81 (bit0 = skip class),
        // digits = 0x12, '-'/'+' = 0x40, 'x' = 0x40 (DGROUP 0x4a93 dump)
        mem.set_b(dg(0x4a73 + 0x20), 0x81);
        for c in 0x30..=0x39 {
            mem.set_b(dg(0x4a73 + c), 0x12);
        }
        mem.set_b(dg(0x4a73 + 0x2d), 0x40);
        mem.set_b(dg(0x4a73 + 0x2b), 0x40);
        mem.set_b(dg(0x4a73 + 0x78), 0x40);
        let s = f(0x10, 0x2000);
        for (i, b) in b"  -42x\0".iter().enumerate() {
            mem.set_b(f(0x10 + i as u16, 0x2000), *b);
        }
        // asm 0x3d27: skips ' ' (& 1), '-' sets bp, digits accumulate,
        // 'x' stops; dec bp; jl → negate → 0x10000-42 = 0xffd6
        assert_eq!(FUN_1000_3d10(&mut fx, mem, s), 0xffd6);
        // '+' skip and unsigned path: "+7" → 7
        for (i, b) in b"+7\0".iter().enumerate() {
            mem.set_b(f(0x20 + i as u16, 0x2000), *b);
        }
        assert_eq!(FUN_1000_3d10(&mut fx, mem, f(0x20, 0x2000)), 7);
        // overflow wrap (the 0x3d56 law): 99999999999 wraps in 32 bits,
        // return ax → 0xe7ff; '-' negates the truncated word → 0x1801
        for (i, b) in b"-99999999999\0".iter().enumerate() {
            mem.set_b(f(0x30 + i as u16, 0x2000), *b);
        }
        assert_eq!(FUN_1000_3d10(&mut fx, mem, f(0x30, 0x2000)), 0x1801);
        assert!(fx.events.is_empty()); // no seams on the pure body
    }

    #[test]
    fn fun_1108_0a24_backslash_split() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let text = f(0, 0x2000);
        for (i, b) in b"ab\\cd\0".iter().enumerate() {
            mem.set_b(f(i as u16, 0x2000), *b);
        }
        // "ab\cd", count 5: seg1 "ab" sent on the backslash (di=1),
        // trailing "cd" flushed at exit (di=2); lparam = 0xfffe:fefe
        assert_eq!(FUN_1108_0a24(&mut fx, mem, 7, 5, text, 0x401), 2);
        assert_eq!(
            fx.events,
            vec![
                "msg111(7,0x401,0,0xfffefefe)".to_string(),
                "msg111(7,0x401,0,0xfffefefe)".to_string(),
            ]
        );
        // the buf carries the trailing segment with the always-NUL
        let buf = Far { off: 0xfefe, seg: SS_FRAME };
        assert_eq!(mem.b(buf), b'c');
        assert_eq!(mem.b(buf.disp(1)), b'd');
        assert_eq!(mem.b(buf.disp(2)), 0);
    }

    #[test]
    fn fun_1108_0aa8_first_segment_swallowed() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let rec16 = f(0x30, 0x9000);
        let text = f(0, 0x2000);
        // "x\y\z": first seg swallowed (di counts it), then "y" → 074e,
        // trailing "z" flushed → 3
        for (i, b) in b"x\\y\\z\0".iter().enumerate() {
            mem.set_b(f(i as u16, 0x2000), *b);
        }
        assert_eq!(FUN_1108_0aa8(&mut fx, mem, rec16, 5, text), 3);
        assert_eq!(
            fx.events,
            vec![
                format!("list074e({},0xfffefefc)", fs(rec16)),
                format!("list074e({},0xfffefefc)", fs(rec16)),
            ]
        );
        // "x\y": the flag is already cleared, so the trailing "y" flushes
        fx.events.clear();
        for (i, b) in b"x\\y\0".iter().enumerate() {
            mem.set_b(f(0x10 + i as u16, 0x2000), *b);
        }
        assert_eq!(FUN_1108_0aa8(&mut fx, mem, rec16, 3, f(0x10, 0x2000)), 2);
        assert_eq!(fx.events.len(), 1);
        // "x": single segment, no backslash → swallowed, no flush, 0
        fx.events.clear();
        mem.set_b(f(0x20, 0x2000), b'x');
        mem.set_b(f(0x21, 0x2000), 0);
        assert_eq!(FUN_1108_0aa8(&mut fx, mem, rec16, 1, f(0x20, 0x2000)), 0);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1108_0b46_rect_write() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let out = f(0x60, 0x8000);
        FUN_1108_0b46(&mut fx, mem, f(1, 0x2000), out, 0x11, 0x22, 0x33, 0x44);
        // asm order +2/+6/+0/+4 lands the same four words
        assert_eq!(mem.w(out), 0x11);
        assert_eq!(mem.w(out.disp(2)), 0x22);
        assert_eq!(mem.w(out.disp(4)), 0x33);
        assert_eq!(mem.w(out.disp(6)), 0x44);
    }

    #[test]
    fn fun_1108_0b82_parent_walk() {
        let mut fx = Fx::default();
        // equal → true with no walk (asm 0x0b9d before any USER!46)
        assert!(FUN_1108_0b82(&mut fx, 5, 5));
        assert!(fx.events.is_empty());
        // zero ancestor → false, no walk (asm 0x0bb1 first)
        assert!(!FUN_1108_0b82(&mut fx, 0, 3));
        assert!(fx.events.is_empty());
        // one hop: GetParent(5) = 4 == b → true
        fx.parent_rv = 4;
        assert!(FUN_1108_0b82(&mut fx, 5, 4));
        assert_eq!(fx.events, vec!["parent46(5)".to_string()]);
        // walk to zero → false
        fx.events.clear();
        fx.parent_rv = 0;
        assert!(!FUN_1108_0b82(&mut fx, 5, 4));
        assert_eq!(fx.events, vec!["parent46(5)".to_string()]);
    }

    #[test]
    fn fun_1108_1fa4_record_happy_path() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        // allocs: rec = 0x7000:0x40, sub = 0x7000:0x80
        let rec = f(0x40, 0x7000);
        let sub = f(0x80, 0x7000);
        // res fetch returns the rope carrier; [res+0] = the rope far
        let res = f(0x10, 0x6000);
        let rope = f(0x20, 0x6800);
        fx.res_fetch_rv = res;
        mem.set_d(res, ((rope.seg as u32) << 16) | rope.off as u32);
        mem.set_w(rope.disp(2), 0x30); // → rec+0x10 = rec+0xc + 0x30 + 4
        mem.set_w(rope.disp(4), 0xff); // the 0xff boundary passes (jle)
        assert_eq!(FUN_1108_1fa4(&mut fx, mem, 0x77, 0x11, 0x22), 0);
        assert_eq!(
            fx.events,
            vec![
                "alloc060b(0x28)".to_string(),
                "alloc060b(0x16)".to_string(),
                "res14d8(0x64544c42,119)".to_string(),
                "mac1241".to_string(),
                "free1120_0833(0x7000,0x40)".to_string(),
            ]
        );
        // the record fill law
        assert_eq!(mem.w(rec.disp(0x20)), 0x77);
        assert_eq!(mem.w(rec.disp(0x14)), 0x11);
        assert_eq!(mem.w(rec.disp(0x16)), 0x22);
        assert_eq!(mem.w(rec.disp(0x22)), 0);
        assert_eq!(mem.w(rec.disp(0x26)), 0);
        assert_eq!(mem.w(sub.disp(8)), 0);
        assert_eq!(mem.w(sub), 0);
        // rec+0xc's rope far and the rec+0x10/0x12 walk cursor are NOT
        // observable after the call: 0bbd's loader re-parks the cursor and
        // the close zero-parks rec+0xc before freeing the handle (the
        // bbd_tests own the mid-run cursor law)
        // close: rec+0xc zeroed + the rec handle freed
        assert_eq!(mem.d(rec.disp(0xc)), 0);
        // the 0bbd/1f39 band appends its own events after the res fetch;
        // the close free is the trailing seam call
        assert_eq!(
            fx.events.last(),
            Some(&format!("free1120_0833({:#x},{:#x})", rec.seg, rec.off))
        );
    }

    #[test]
    fn fun_1108_1fa4_rope_too_big_trips_kernel_203() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let res = f(0x10, 0x6000);
        let rope = f(0x20, 0x6800);
        fx.res_fetch_rv = res;
        mem.set_d(res, ((rope.seg as u32) << 16) | rope.off as u32);
        mem.set_w(rope.disp(4), 0x100); // signed > 0xff → the tripwire
        assert_eq!(FUN_1108_1fa4(&mut fx, mem, 7, 0, 0), 0);
        assert_eq!(
            fx.events,
            vec![
                "alloc060b(0x28)".to_string(),
                "alloc060b(0x16)".to_string(),
                "res14d8(0x64544c42,7)".to_string(),
                "dbgbrk203".to_string(),
                "free1120_0833(0x7000,0x40)".to_string(),
            ]
        );
        // close ran (rec+0xc zeroed) but no 0bbd/1f39 band calls
        assert_eq!(mem.d(f(0x40, 0x7000).disp(0xc)), 0);
    }

    #[test]
    fn fun_1108_1fa4_null_allocs() {
        let mem = &mut FarMem::default();
        // the record alloc itself null → straight out, no free
        let mut fx = Fx::default();
        fx.alloc060b_null_from = 1;
        assert_eq!(FUN_1108_1fa4(&mut fx, mem, 7, 0, 0), 0);
        assert_eq!(fx.events, vec!["alloc060b(0x28)".to_string()]);
        // rec alloc ok, sub alloc null → the rec handle freed, 0
        let mut fx = Fx::default();
        fx.alloc060b_null_from = 2;
        assert_eq!(FUN_1108_1fa4(&mut fx, mem, 7, 0, 0), 0);
        assert_eq!(
            fx.events,
            vec![
                "alloc060b(0x28)".to_string(),
                "alloc060b(0x16)".to_string(),
                "free1120_0833(0x7000,0x40)".to_string(),
            ]
        );
    }

    #[test]
    fn fun_1108_21ac_2228_check_gate() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0xd, 0x55);
        // op 0xd ∈ {0xc,0xd,0xe}: SendMessage(0x400,0,0) == 1 → 1
        fx.send_rv = 1;
        assert_eq!(FUN_1108_21ac(&mut fx, mem, grp, 7), 1);
        assert_eq!(fx.events, vec!["msg111(85,0x400,0,0x0)".to_string()]);
        // 2228 adds the 0x401 with the zero-extended byte
        fx.events.clear();
        assert_eq!(FUN_1108_2228(&mut fx, mem, grp, 7, 0xa5), 1);
        assert_eq!(
            fx.events,
            vec![
                "msg111(85,0x400,0,0x0)".to_string(),
                "msg111(85,0x401,165,0x0)".to_string(),
            ]
        );
        // the send miss keeps the flag down and skips the 0x401
        fx.events.clear();
        fx.send_rv = 0;
        assert_eq!(FUN_1108_2228(&mut fx, mem, grp, 7, 1), 0);
        assert_eq!(fx.events, vec!["msg111(85,0x400,0,0x0)".to_string()]);
        // opcode outside {0xc,0xd,0xe} → nothing at all
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x13, 0x55);
        assert_eq!(FUN_1108_21ac(&mut fx, mem, grp, 7), 0);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1108_22bf_22fd_enable_law() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0x99, 0x55);
        // 22bf: no opcode gate — al of IsWindowEnabled
        fx.isenabled_rv = 1;
        assert_eq!(FUN_1108_22bf(&mut fx, mem, grp, 7), 1);
        assert_eq!(fx.events, vec!["isenabled35(85)".to_string()]);
        // 22fd: prev = the 35 result, then 34 with the zero-extended byte;
        // the EnableWindow RETURN is discarded (asm keeps [bp-7])
        fx.events.clear();
        fx.isenabled_rv = 0x100; // only al flows
        assert_eq!(FUN_1108_22fd(&mut fx, mem, grp, 7, 0xab), 0);
        assert_eq!(
            fx.events,
            vec![
                "isenabled35(85)".to_string(),
                "enable34(85,171)".to_string(),
            ]
        );
    }

    #[test]
    fn fun_1108_2356_23d0_check_state() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0xc, 0x55);
        fx.send_rv = 1;
        assert_eq!(FUN_1108_2356(&mut fx, mem, grp, 7), 0x8000);
        // 23d0: bit 15 of w selects the 0x401 wparam
        fx.events.clear();
        assert_eq!(FUN_1108_23d0(&mut fx, mem, grp, 7, 0x8000), 0x8000);
        assert_eq!(
            fx.events,
            vec![
                "msg111(85,0x400,0,0x0)".to_string(),
                "msg111(85,0x401,1,0x0)".to_string(),
            ]
        );
        fx.events.clear();
        assert_eq!(FUN_1108_23d0(&mut fx, mem, grp, 7, 0x7fff), 0x8000);
        assert_eq!(
            fx.events,
            vec![
                "msg111(85,0x400,0,0x0)".to_string(),
                "msg111(85,0x401,0,0x0)".to_string(),
            ]
        );
        // opcode miss → 0, silent
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0xe2, 0x55);
        assert_eq!(FUN_1108_2356(&mut fx, mem, grp, 7), 0);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1108_246e_text_fetch_arms() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        let buf = f(0x80, 0x5000);
        stage_thing(mem, grp, head, node, ctrl, 7, 0xc, 0x55);
        // op 0xc → WM_GETTEXT with (max, buf); returns the low word;
        // lparam = the buf far packed
        fx.send_rv = 0x2000_0007;
        assert_eq!(FUN_1108_246e(&mut fx, mem, grp, 7, buf, 0x31), 7);
        assert_eq!(
            fx.events,
            vec![format!("msg111(85,0xd,49,{:#x})", 0x5000_0080u32)]
        );
        // op 0x13 walk: 0x409 → di, 0x40b → si, the max bail, 0x40a
        stage_thing(mem, grp, head, node, ctrl, 7, 0x13, 0x55);
        fx.events.clear();
        fx.send_seq = vec![2, 3, 9];
        assert_eq!(FUN_1108_246e(&mut fx, mem, grp, 7, buf, 10), 9);
        assert_eq!(
            fx.events,
            vec![
                "msg111(85,0x409,0,0x0)".to_string(),
                "msg111(85,0x40b,2,0x0)".to_string(),
                format!("msg111(85,0x40a,2,{:#x})", ((buf.seg as u32) << 16) | buf.off as u32),
            ]
        );
        // the max bail: si+1 >= max → 0xffff after only two sends
        fx.events.clear();
        fx.send_seq = vec![2, 9];
        assert_eq!(FUN_1108_246e(&mut fx, mem, grp, 7, buf, 10), 0xffff);
        assert_eq!(fx.events.len(), 2);
        // negative di after 0x409 → straight out with 0xffff
        fx.events.clear();
        fx.send_seq = vec![0x8002];
        assert_eq!(FUN_1108_246e(&mut fx, mem, grp, 7, buf, 10), 0xffff);
        assert_eq!(fx.events.len(), 1);
        // flags bit 0x20 keeps di at the 0xffff entry → exit, no sends
        fx.events.clear();
        fx.send_seq.clear();
        m_set_flags(mem, node, 0x20);
        assert_eq!(FUN_1108_246e(&mut fx, mem, grp, 7, buf, 10), 0xffff);
        assert!(fx.events.is_empty());
        m_set_flags(mem, node, 0);
        // op 0x1a: 085c → 07e9(inner, di, buf) → str_len(buf); the inner
        // handle is the ctrl+4 field value
        stage_thing(mem, grp, head, node, ctrl, 7, 0x1a, 0x55);
        fx.events.clear();
        let inner = f(0x50, 0x3200);
        mem.set_w(ctrl.disp(4), inner.off);
        mem.set_w(ctrl.disp(6), inner.seg);
        fx.list_count_rv = 4;
        fx.str_len_rv = 9;
        assert_eq!(FUN_1108_246e(&mut fx, mem, grp, 7, buf, 10), 9);
        assert_eq!(
            fx.events,
            vec![
                format!("list085c({})", fs(inner)),
                format!("list07e9({},4,{})", fs(inner), fs(buf)),
                format!("len15dc({})", fs(buf)),
            ]
        );
        // table miss (op 0x0f) → 0xffff, silent
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x0f, 0x55);
        assert_eq!(FUN_1108_246e(&mut fx, mem, grp, 7, buf, 10), 0xffff);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1108_25b0_gettextlen_arms() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0xc, 0x55);
        // op 0xc → WM_GETTEXTLENGTH, returns the low word in DI
        fx.send_rv = 0xabcd_0021;
        assert_eq!(FUN_1108_25b0(&mut fx, mem, grp, 7), 0x21);
        assert_eq!(fx.events, vec!["msg111(85,0xe,0,0x0)".to_string()]);
        // op 0x11 → the 0x409/0x40b walk, si as the index this time
        stage_thing(mem, grp, head, node, ctrl, 7, 0x11, 0x55);
        fx.events.clear();
        fx.send_seq = vec![2, 7];
        assert_eq!(FUN_1108_25b0(&mut fx, mem, grp, 7), 7);
        assert_eq!(
            fx.events,
            vec![
                "msg111(85,0x409,0,0x0)".to_string(),
                "msg111(85,0x40b,2,0x0)".to_string(),
            ]
        );
        // negative si after 0x409 → return the 0xffff entry di
        fx.events.clear();
        fx.send_seq = vec![0xfffb];
        assert_eq!(FUN_1108_25b0(&mut fx, mem, grp, 7), 0xffff);
        assert_eq!(fx.events.len(), 1);
        // op 0x1a → 085c, 07e9 into the ss scratch, str_len of it; the
        // inner handle is the ctrl+4 field value
        stage_thing(mem, grp, head, node, ctrl, 7, 0x1a, 0x55);
        fx.events.clear();
        let inner = f(0x50, 0x3200);
        mem.set_w(ctrl.disp(4), inner.off);
        mem.set_w(ctrl.disp(6), inner.seg);
        fx.list_count_rv = 3;
        fx.str_len_rv = 5;
        assert_eq!(FUN_1108_25b0(&mut fx, mem, grp, 7), 5);
        assert_eq!(
            fx.events,
            vec![
                format!("list085c({})", fs(inner)),
                format!("list07e9({},3,{})", fs(inner), fs(f(0xfefa, SS_FRAME))),
                format!("len15dc({})", fs(f(0xfefa, SS_FRAME))),
            ]
        );
        // op 0x1a with flags bits is not gated here (no flags read on this
        // arm) — but a table miss is silent:
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x10, 0x55);
        assert_eq!(FUN_1108_25b0(&mut fx, mem, grp, 7), 0xffff);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1108_26cf_text_set_arms() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0xc, 0x55);
        let text = f(0, 0x2000);
        // ctype: digits = 0x12 (& 2 set), letters = 0x14
        for c in 0x30..=0x39 {
            mem.set_b(dg(0x4a73 + c), 0x12);
        }
        mem.set_b(dg(0x4a73 + 0x61), 0x14);
        // digit lead → the 0000 parse into ctrl+8/+0xa/+0xc + invalidate
        for (i, b) in b"1,2,3\0".iter().enumerate() {
            mem.set_b(f(i as u16, 0x2000), *b);
        }
        fx.str_len_rv = 5;
        FUN_1108_26cf(&mut fx, mem, grp, 7, text);
        let c8 = f(0x48, 0x3200);
        let ca = f(0x4a, 0x3200);
        let cc = f(0x4c, 0x3200);
        assert_eq!(
            fx.events,
            vec![
                "len15dc(2000:0)".to_string(),
                format!("scan337d({},{},{},{},{})", fs(f(0xfef6, SS_FRAME)), fs(dg(0x3324)), fs(f(0x8, 0)), fs(f(0xa, 0)), fs(f(0xc, 0))),
                "inval125(85,0:0,0)".to_string(),
            ]
        );
        // '#' lead → parse text+1
        fx.events.clear();
        for (i, b) in b"#4,5\0".iter().enumerate() {
            mem.set_b(f(0x10 + i as u16, 0x2000), *b);
        }
        FUN_1108_26cf(&mut fx, mem, grp, 7, f(0x10, 0x2000));
        assert_eq!(
            fx.events,
            vec![
                "len15dc(2000:11)".to_string(), // the '#' consumed → src+1
                format!("scan337d({},{},{},{},{})", fs(f(0xfef6, SS_FRAME)), fs(dg(0x3324)), fs(f(0x8, 0)), fs(f(0xa, 0)), fs(f(0xc, 0))),
                "inval125(85,0:0,0)".to_string(),
            ]
        );
        // plain text → SetWindowText only
        fx.events.clear();
        mem.set_b(f(0x20, 0x2000), b'a');
        mem.set_b(f(0x21, 0x2000), 0);
        FUN_1108_26cf(&mut fx, mem, grp, 7, f(0x20, 0x2000));
        assert_eq!(
            fx.events,
            vec![format!("settext37(85,{})", fs(f(0x20, 0x2000)))]
        );
        // op 0xd → SetWindowText(hwnd, text)
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0xd, 0x55);
        FUN_1108_26cf(&mut fx, mem, grp, 7, text);
        assert_eq!(fx.events, vec![format!("settext37(85,{})", fs(text))]);
        // op 0x12 → 0x405 + the 0a24 backslash band (msg 0x401)
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x12, 0x55);
        for (i, b) in b"x\\y\0".iter().enumerate() {
            mem.set_b(f(0x30 + i as u16, 0x2000), *b);
        }
        fx.str_len_rv = 3;
        FUN_1108_26cf(&mut fx, mem, grp, 7, f(0x30, 0x2000));
        assert_eq!(
            fx.events,
            vec![
                "msg111(85,0x405,0,0x0)".to_string(),
                format!("len15dc({})", fs(f(0x30, 0x2000))),
                "msg111(85,0x401,0,0xfffefefe)".to_string(),
                "msg111(85,0x401,0,0xfffefefe)".to_string(),
            ]
        );
        // op 0x16 → len gate, alloc n+0x65, CRLF copy, settext, free
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x16, 0x55);
        for (i, b) in b"a\rb\0".iter().enumerate() {
            mem.set_b(f(0x40 + i as u16, 0x2000), *b);
        }
        fx.str_len_rv = 3;
        FUN_1108_26cf(&mut fx, mem, grp, 7, f(0x40, 0x2000));
        let buf = f(0x40, 0x7000); // the fixture's first alloc slot
        assert_eq!(
            fx.events,
            vec![
                format!("len15dc({})", fs(f(0x40, 0x2000))),
                format!("len15dc({})", fs(f(0x40, 0x2000))),
                "alloc060b(0x68)".to_string(),
                format!("settext37(85,{})", fs(buf)),
                format!("free1120_0833({:#x},{:#x})", buf.seg, buf.off),
            ]
        );
        // the copy turned 0x0d into 0x0d 0x0a and NUL-terminated
        assert_eq!(mem.b(buf), b'a');
        assert_eq!(mem.b(buf.disp(1)), 0x0d);
        assert_eq!(mem.b(buf.disp(2)), 0x0a);
        assert_eq!(mem.b(buf.disp(3)), b'b');
        assert_eq!(mem.b(buf.disp(4)), 0);
        // table miss (op 0x13) → silent
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x13, 0x55);
        FUN_1108_26cf(&mut fx, mem, grp, 7, text);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1108_26cf_op11_holder_parse() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0x11, 0x55);
        // rec+8 = the holder far; parse lands at holder+8/+0xa/+0xc
        let holder = f(0x60, 0x3300);
        mem.set_d(grp.disp(8), ((holder.seg as u32) << 16) | holder.off as u32);
        m_set_flag3306(mem, 0x77);
        let text = f(0, 0x2000);
        mem.set_b(text, b'5');
        mem.set_b(text.disp(1), 0);
        for c in 0x30..=0x39 {
            mem.set_b(dg(0x4a73 + c), 0x12);
        }
        fx.str_len_rv = 1;
        FUN_1108_26cf(&mut fx, mem, grp, 7, text);
        let h8 = f(0x68, 0x3300);
        let ha = f(0x6a, 0x3300);
        let hc = f(0x6c, 0x3300);
        assert_eq!(
            fx.events,
            vec![
                "len15dc(2000:0)".to_string(),
                format!("scan337d({},{},{},{},{})", fs(f(0xfef6, SS_FRAME)), fs(dg(0x3324)), fs(f(0x68, 0x3300)), fs(f(0x6a, 0x3300)), fs(f(0x6c, 0x3300))),
                "inval125(119,0:0,0)".to_string(),
            ]
        );
    }

    #[test]
    fn fun_1108_2938_297b_format_pair() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0xc, 0x55);
        for c in 0x30..=0x39 {
            mem.set_b(dg(0x4a73 + c), 0x12);
        }
        // the 246e send does not fill the buf (the fixture is inert), so
        // plant the buf the way the real WM_GETTEXT would
        let buf = f(0xfeca, SS_FRAME);
        mem.set_b(buf, b'4');
        mem.set_b(buf.disp(1), b'2');
        mem.set_b(buf.disp(2), 0);
        assert_eq!(FUN_1108_2938(&mut fx, mem, grp, 7), 42);
        assert_eq!(
            fx.events,
            vec![format!("msg111(85,0xd,49,{:#x})", 0xfffe_fecau64)]
        );
        // 297b: wsprintf(buf2, ds:0x3418 "%d", value) then 26cf(op 0xd)
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0xd, 0x55);
        let buf2 = f(0xfecc, SS_FRAME);
        FUN_1108_297b(&mut fx, mem, grp, 7, 0x2a);
        assert_eq!(
            fx.events,
            vec![
                format!("wspr420({},{},42)", fs(buf2), fs(dg(0x3418))),
                format!("settext37(85,{})", fs(buf2)),
            ]
        );
    }

    #[test]
    fn fun_1108_29bd_29d5_2e34_trivia() {
        let mut fx = Fx::default();
        assert_eq!(FUN_1108_29bd(&mut fx), 0xffff);
        assert_eq!(FUN_1108_29d5(&mut fx), 0);
        FUN_1108_2e34(&mut fx);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1108_29ea_select_arms() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0x12, 0x55);
        // flags bit 0x20 clear → 0x406 with wparam 1, lparam sel-1
        m_set_flags(mem, node, 0);
        fx.send_rv = 5;
        assert_eq!(FUN_1108_29ea(&mut fx, mem, grp, 7, 10), 10);
        assert_eq!(fx.events, vec!["msg111(85,0x406,1,0x9)".to_string()]);
        // the −1 guard keeps di at 0xffff
        fx.events.clear();
        fx.send_rv = 0xffff_ffff;
        assert_eq!(FUN_1108_29ea(&mut fx, mem, grp, 7, 10), 0xffff);
        // bit set → 0x407 with wparam v (word), lparam 0
        fx.events.clear();
        m_set_flags(mem, node, 0x20);
        fx.send_rv = 3;
        assert_eq!(FUN_1108_29ea(&mut fx, mem, grp, 7, 10), 10);
        assert_eq!(fx.events, vec!["msg111(85,0x407,9,0x0)".to_string()]);
        // op 0x17: sel >= 0 → lparam (sel<<16)|sel; negative → 0xffff0000
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x17, 0x55);
        FUN_1108_29ea(&mut fx, mem, grp, 7, 3);
        assert_eq!(fx.events, vec!["msg111(85,0x401,0,0x30003)".to_string()]);
        fx.events.clear();
        assert_eq!(FUN_1108_29ea(&mut fx, mem, grp, 7, 0xfffc), 0xffff);
        assert_eq!(fx.events, vec!["msg111(85,0x401,0,0xffff0000)".to_string()]);
        // op 0x1a: the ctrl+4 gate — a nonzero inner handle sends
        // 082f(inner, si)
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x1a, 0x55);
        let inner = f(0x50, 0x3200);
        mem.set_w(ctrl.disp(4), inner.off);
        mem.set_w(ctrl.disp(6), inner.seg);
        FUN_1108_29ea(&mut fx, mem, grp, 7, 5);
        assert_eq!(fx.events, vec![format!("ctlchk082f({},5)", fs(inner))]);
        // zero gate → silent
        fx.events.clear();
        mem.set_w(ctrl.disp(4), 0);
        mem.set_w(ctrl.disp(6), 0);
        FUN_1108_29ea(&mut fx, mem, grp, 7, 5);
        assert!(fx.events.is_empty());
        // table default → 0xffff
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x99, 0x55);
        assert_eq!(FUN_1108_29ea(&mut fx, mem, grp, 7, 5), 0xffff);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1108_2b20_count_arms() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0x12, 0x55);
        m_set_flags(mem, node, 0);
        // clear bit: si = (ax == 0xffff) ? 0xffff : ax+1
        fx.send_rv = 3;
        assert_eq!(FUN_1108_2b20(&mut fx, mem, grp, 7, 9), 4);
        assert_eq!(fx.events, vec!["msg111(85,0x409,0,0x0)".to_string()]);
        fx.events.clear();
        fx.send_rv = 0xffff;
        assert_eq!(FUN_1108_2b20(&mut fx, mem, grp, 7, 9), 0xffff);
        // set bit: 0x408 with wparam sel and the 32-bit −1 guard
        fx.events.clear();
        m_set_flags(mem, node, 0x20);
        fx.send_rv = 0xffff_ffff;
        assert_eq!(FUN_1108_2b20(&mut fx, mem, grp, 7, 9), 0xffff);
        assert_eq!(fx.events, vec!["msg111(85,0x408,9,0x0)".to_string()]);
        fx.events.clear();
        fx.send_rv = 7;
        assert_eq!(FUN_1108_2b20(&mut fx, mem, grp, 7, 9), 10);
        // op 0x1a: the early return carries the 085c ax verbatim; the rec
        // arg is the ctrl+4 field value
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x1a, 0x55);
        let inner = f(0x50, 0x3200);
        mem.set_w(ctrl.disp(4), inner.off);
        mem.set_w(ctrl.disp(6), inner.seg);
        fx.list_count_rv = 0x1234;
        assert_eq!(FUN_1108_2b20(&mut fx, mem, grp, 7, 9), 0x1234);
        assert_eq!(fx.events, vec![format!("list085c({})", fs(inner))]);
        // default → 0xffff
        stage_thing(mem, grp, head, node, ctrl, 7, 0x98, 0x55);
        assert_eq!(FUN_1108_2b20(&mut fx, mem, grp, 7, 9), 0xffff);
    }

    #[test]
    fn fun_1108_2bee_411_only() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0x12, 0x55);
        fx.send_rv = 0x1_0009;
        assert_eq!(FUN_1108_2bee(&mut fx, mem, grp, 7), 9);
        assert_eq!(fx.events, vec!["msg111(85,0x411,0,0x0)".to_string()]);
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x13, 0x55);
        assert_eq!(FUN_1108_2bee(&mut fx, mem, grp, 7), 0xffff);
        assert!(fx.events.is_empty());
    }

    #[test]
    fn fun_1108_2c4f_selection_arms() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        let data = f(0x70, 0x5200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0x12, 0x55);
        // 0x40b(v) → 4; 4+1 < 10 → 0x40a(v, data) → 8
        fx.send_seq = vec![4, 8];
        assert_eq!(FUN_1108_2c4f(&mut fx, mem, grp, 7, 5, data, 10), 8);
        assert_eq!(
            fx.events,
            vec![
                "msg111(85,0x40b,4,0x0)".to_string(),
                format!("msg111(85,0x40a,4,{:#x})", ((data.seg as u32) << 16) | data.off as u32),
            ]
        );
        // the bail: si+1 >= max → 0xffff after only the 0x40b
        fx.events.clear();
        fx.send_seq = vec![9];
        assert_eq!(FUN_1108_2c4f(&mut fx, mem, grp, 7, 5, data, 10), 0xffff);
        assert_eq!(fx.events.len(), 1);
        // op 0x1a: 07e9(inner, di, data) then si = str_len(data)
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x1a, 0x55);
        let inner = f(0x50, 0x3200);
        mem.set_w(ctrl.disp(4), inner.off);
        mem.set_w(ctrl.disp(6), inner.seg);
        fx.str_len_rv = 7;
        assert_eq!(FUN_1108_2c4f(&mut fx, mem, grp, 7, 5, data, 10), 7);
        assert_eq!(
            fx.events,
            vec![
                format!("list07e9({},5,{})", fs(inner), fs(data)),
                format!("len15dc({})", fs(data)),
            ]
        );
        // default → 0xffff
        stage_thing(mem, grp, head, node, ctrl, 7, 0x97, 0x55);
        assert_eq!(FUN_1108_2c4f(&mut fx, mem, grp, 7, 5, data, 10), 0xffff);
    }

    #[test]
    fn fun_1108_2d19_msg_select_arms() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        let data = f(0x70, 0x5200);
        let dpack = ((data.seg as u32) << 16) | data.off as u32;
        stage_thing(mem, grp, head, node, ctrl, 7, 0x12, 0x55);
        // plain: flags&0x10 clear and sel != 0x63 → 0x402
        m_set_flags(mem, node, 0);
        fx.send_rv = 2;
        assert_eq!(FUN_1108_2d19(&mut fx, mem, grp, 7, 5, data), 2);
        assert_eq!(fx.events, vec!["msg111(85,0x402,4,0x52000070)".to_string()]);
        // sel == 0x63 → 0x401; the send low word is the return either way
        // (asm 0x2d94-0x2d9d: mov si, ax — send_rv stays 2)
        fx.events.clear();
        assert_eq!(FUN_1108_2d19(&mut fx, mem, grp, 7, 0x63, data), 2);
        assert_eq!(fx.events, vec![format!("msg111(85,0x401,98,{dpack:#x})")]);
        // flags bit 0x10 → 0x401 for any sel
        fx.events.clear();
        m_set_flags(mem, node, 0x10);
        fx.send_rv = 1;
        assert_eq!(FUN_1108_2d19(&mut fx, mem, grp, 7, 5, data), 1);
        assert_eq!(fx.events, vec![format!("msg111(85,0x401,4,{dpack:#x})")]);
        // op 0x1a: 074e with the inner handle + the data far packed
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x1a, 0x55);
        let inner = f(0x50, 0x3200);
        mem.set_w(ctrl.disp(4), inner.off);
        mem.set_w(ctrl.disp(6), inner.seg);
        FUN_1108_2d19(&mut fx, mem, grp, 7, 5, data);
        assert_eq!(fx.events, vec![format!("list074e({},{dpack:#x})", fs(inner))]);
        // default → 0xffff
        stage_thing(mem, grp, head, node, ctrl, 7, 0x96, 0x55);
        assert_eq!(FUN_1108_2d19(&mut fx, mem, grp, 7, 5, data), 0xffff);
    }

    #[test]
    fn fun_1108_2dcd_delete_arm() {
        let mut fx = Fx::default();
        let mem = &mut FarMem::default();
        let grp = f(0, 0x3000);
        let head = f(0x10, 0x3000);
        let node = f(0x20, 0x3100);
        let ctrl = f(0x40, 0x3200);
        stage_thing(mem, grp, head, node, ctrl, 7, 0x12, 0x55);
        FUN_1108_2dcd(&mut fx, mem, grp, 7, 9);
        assert_eq!(fx.events, vec!["msg111(85,0x403,8,0x0)".to_string()]);
        // op 0x13 → nothing
        fx.events.clear();
        stage_thing(mem, grp, head, node, ctrl, 7, 0x13, 0x55);
        FUN_1108_2dcd(&mut fx, mem, grp, 7, 9);
        assert!(fx.events.is_empty());
    }

    // scripting shims for the staging helpers
    fn m_set_flags(m: &mut FarMem, node: Far, flags: u32) {
        m.set_d(node.disp(0x14), flags);
    }
    fn m_set_flag3306(m: &mut FarMem, v: u16) {
        m.set_w(dg(0x3306), v);
    }
}

// TAILS_APPEND_MARKER

// ---------------------------------------------------------------------------
// ==== UNLOCK-TAILS APPEND REGION (UnlockTailsB only; wave-31) ====
// Everything between this banner and EOF is owned by the UnlockTailsB
// lane: append bodies + a Fixture impl extension here, using the marker
// `// TAILS_UNLOCK_APPEND_MARKER` at the very end. Do not edit anything
// above this banner.
// ---------------------------------------------------------------------------

// TAILS_UNLOCK_APPEND_MARKER

// ===========================================================================
// UnlockTailsB append (wave-31): the 21 remaining UNLOCK-side decomp ids —
// 1058 x2, 1060 x2, 1068 x2, 1070 x5, 1078 x1, 1090 x5, 1100 x4 — ported
// 1:1 from `decomp/unlock_raw.c` + raw UNLOCK asm, each byte-verified
// instruction-identical to its HH16 twin (port once, cite both):
//
//   * seg-1058: 100 differing bytes in 100 two-byte runs — all DGROUP
//     cells (+0x70c band: UN 0x0c06/0x0c07/0x0c08 ↔ HH 0x1312/0x1313/0x1314).
//   * seg-1060: 9 two-byte runs (DGROUP); seg-1068: 7 runs (DGROUP);
//     seg-1070: ZERO differing bytes; seg-1090: 2 runs at 0x089d (inside
//     the unported 0x860 body — every body below is byte-clean);
//     seg-1118: 88 runs, none inside 0x101f/0x10f5.
//   * 1078:0320 identical through its retf (first twin delta at 0x37e, in
//     the unported 036d caller); 1100:0b54/0bcc/0649 byte-identical;
//     1100:0c50 = ONE two-byte run (0x0c75 push-imm: HH16 0x32fc ↔
//     UNLOCK 0x2be8, the +0x714 band) + the segment tail past 0x0d1b.
//
// UNLOCK pins (dis_ne base 5): 1050 row 15 @0x1c200, 1058 row 16 @0x1e800
// (decomp "Segment: 12, Offset: 0001e800, Length: 1a25"), 1060 row 17
// @0x20a00, 1068 row 18 @0x28800, 1070 row 19 @0x2f800, 1078 row 20
// @0x30800, 1090 row 22 @0x38200, 1100 row 37 @0x5bc00, 1118 row 40
// @0x62800; fixup law `count` word + count×8 `<BBHHH>` {kind, tf, src,
// t1, toff} directly after the segment data, target = 0x1000 + 8*(t1−1)
// (verified: 1050:1364→1118:01ad, 1050:13a4→1118:009e, 1050:1480→1000:32f7,
// 1058:001e→1080:00f6, 1058:0044→1080:0127, 1060:67ca→10f0:2475,
// 1060:68ae→1000:4831, 1060:68ba→10f0:4467, 1070:0a3e→1000:4831,
// 1090:0662→1098:2b8f, 1100:0c78→10c0:09c3, 1100:0cd6→1128:1390,
// 1100:0d01→1128:1402, 1100:0c02→1098:04fb, 1100:0c19→1118:0de0 —
// all matching the decomp call ids).
//
// DGROUP renders below use the HH16 cell (this module's law); UNLOCK twin
// cells cited per body. Stack frames live in the sparse FarMem under
// [`UT_STACK_SEG`] (the hh16_1128_10c0::SCRATCH_SEL law), 64 bytes per
// frame via [`ut_st`].
// ===========================================================================

/// Pseudo-selector for the ported bodies' ss-frame locals (sparse FarMem;
/// each frame gets a 64-byte band, see [`ut_st`]).
pub const UT_STACK_SEG: u16 = 0x7788;

/// Local at `bp+k` (k negative) inside frame `frame` of the scratch stack.
fn ut_st(frame: u16, k: i16) -> Far {
    Far {
        off: (frame << 6).wrapping_add(k as u16),
        seg: UT_STACK_SEG,
    }
}

/// The far stored at `p` (low word = off, high word = seg — the binary's
/// `les bx, ptr es:[...]` layout).
fn far_at(m: &FarMem, p: Far) -> Far {
    Far {
        off: m.w(p),
        seg: m.w(p.disp(2)),
    }
}

// ---------------------------------------------------------------------------
// seg 1058 (UN row 16 file 0x1e800 len 0x1a25 / HH16 row 12 file 0x20200,
// same len) — the engine-api flush gates. Twin DGROUP cells (HH16 ↔ UNLOCK,
// +0x70c): 0x1312↔0x0c06, 0x1313↔0x0c07, 0x1314↔0x0c08.
// ---------------------------------------------------------------------------

/// `FUN_1058_0000()` (asm 0x0000-0x002a; decomp unlock_raw.c:9930 /
/// hh16_raw.c:10089): if the scan-run cell is set, clear it, fire the
/// landed `fun_1080_00f6` void trampoline (fixup 1058:001e) and raise the
/// +1 cell. The decomp's `s_ScanRgnRects…+0xf` string renders are Ghidra
/// addend artifacts; the raw cells govern.
pub fn FUN_1058_0000(h: &mut dyn Hh16TailsHost, m: &mut FarMem) {
    h.stack_check_1000_41cb(0); // asm 0x000a-0x0010: xor ax,ax; lcall 1000:41cb
    // asm 0x0011-0x0016: cmp byte [0x1312],0; je 0x27 (UN twin 0x0c06)
    if m.b(dg(0x1312)) != 0 {
        m.set_b(dg(0x1312), 0); // asm 0x0018-0x001c
        h.engine_api_1080_00f6(); // asm 0x001d-0x0021: lcall 1080:00f6
        m.set_b(dg(0x1313), 1); // asm 0x0022-0x0026 (UN twin 0x0c07)
    }
}

/// `FUN_1058_002b()` (asm 0x002b-0x0055; decomp unlock_raw.c:9961 /
/// hh16_raw.c:10120): if the +0 cell is set, fire the landed
/// `fun_1080_0127` trampoline (fixup 1058:0044) and clear +0/+1.
pub fn FUN_1058_002b(h: &mut dyn Hh16TailsHost, m: &mut FarMem) {
    h.stack_check_1000_41cb(0); // asm 0x0035-0x003b
    // asm 0x003c-0x0041: cmp byte [0x1312],0; je 0x52
    if m.b(dg(0x1312)) != 0 {
        h.engine_api_1080_0127(); // asm 0x0043-0x0047: lcall 1080:0127
        m.set_b(dg(0x1312), 0); // asm 0x0048-0x004c
        m.set_b(dg(0x1313), 0); // asm 0x004d-0x0051
    }
}

// ---------------------------------------------------------------------------
// seg 1060 (UN row 17 file 0x20a00 / HH16 row 13 file 0x22400, len 0x6be5
// both) — the wave-owner scroll band.
// ---------------------------------------------------------------------------

/// `FUN_1060_67a1(rec, a, b)` (asm 0x67a1-0x67dc; decomp unlock_raw.c:10659
/// / hh16_raw.c:10820): clear the attached wave (slot word at rec+4 ≠ −1)
/// through 10f0:2475 (HH16 twin target 10f0:24b9; fixup 1060:67ca, three
/// pushed words: id, a, b) and drop the rec+0x7e live byte.
pub fn FUN_1060_67a1(h: &mut dyn Hh16TailsHost, m: &mut FarMem, rec: Far, a: u16, b: u16) {
    h.stack_check_1000_41cb(0); // asm 0x67ab-0x67b1
    // asm 0x67b2-0x67ba: les bx,rec; cmp word es:[bx+4],-1; je 0x67d1
    if m.w(rec.disp(4)) != 0xffff {
        // asm 0x67bc-0x67cf: push [bp+0xc]; push [bp+0xa]; push es:[bx+4];
        // lcall 10f0:2475; add sp,6
        h.wave_clear_10f0_24b9(m.w(rec.disp(4)), a, b);
    }
    // asm 0x67d1-0x67d8: mov byte es:[bx+0x7e],0
    m.set_b(rec.disp(0x7e), 0);
}

/// `FUN_1060_67dd(rec, pos)` (asm 0x67dd-0x68eb; decomp unlock_raw.c:10681
/// / hh16_raw.c:10842 — the decomp drops every argument and the 4831
/// rect push; asm wins): pump the sub-record's +0x21 scroll position to
/// `pos`, redrawing the sprite band on both crossings.
pub fn FUN_1060_67dd(h: &mut dyn Hh16TailsHost, m: &mut FarMem, rec: Far, pos: u32) {
    h.stack_check_1000_41cb(0x18); // asm 0x67e7-0x67ed: mov ax,0x18
    let sub = far_at(m, rec); // asm 0x67ef-0x67f5: les bx,rec; les bx,es:[bx+6]
    // asm 0x67f6-0x680e: cmp dword es:[bx+0x21],pos; je 0x68e5;
    // cmp word es:[bx+4] (rec), -1; je 0x68e5
    if m.d(sub.disp(0x21)) == pos || m.w(rec.disp(4)) == 0xffff {
        return;
    }
    // asm 0x680f-0x6816: mov dword [bp-0x16],0
    m.set_d(ut_st(5, -0x16), 0);
    // asm 0x6817-0x682a: [bp-0xe] = rec->0x17 - rec->0xf (dwords)
    let span = m.d(rec.disp(0x17)).wrapping_sub(m.d(rec.disp(0xf)));
    m.set_d(ut_st(5, -0xe), span);
    // asm 0x682b-0x683b: sub->0x21 vs pos → order the (old,new) pair
    if m.d(sub.disp(0x21)) < pos {
        // asm 0x683d-0x6867: [bp-0x1a]=sub->0x21; [bp-0x12]=pos;
        // push ss:bp-0x1a, rec pair; call 67a1 (near); add sp,8
        m.set_d(ut_st(5, -0x1a), m.d(sub.disp(0x21)));
        m.set_d(ut_st(5, -0x12), pos);
    } else {
        // asm 0x6869-0x6880: [bp-0x1a]=pos; [bp-0x12]=sub->0x21
        m.set_d(ut_st(5, -0x1a), pos);
        m.set_d(ut_st(5, -0x12), m.d(sub.disp(0x21)));
    }
    // asm 0x6881-0x68a4: [bp-0xa]=sub->0x21; [bp-6]=rec->0x17-rec->0xf
    m.set_d(ut_st(5, -0xa), m.d(sub.disp(0x21)));
    m.set_d(ut_st(5, -6), span);
    // asm 0x68a5-0x68be: FUN_1000_4831(ss:bp-0xa, cx=8) parks the 8-byte
    // rect by value; push es:[bx+4]; lcall 10f0:4467 (HH twin 4557);
    // add sp,0xa (callee pops the 5 words)
    let rect = [
        m.w(ut_st(5, -0xa)),
        m.w(ut_st(5, -8)),
        m.w(ut_st(5, -6)),
        m.w(ut_st(5, -4)),
    ];
    h.sprite_get_10f0_4557(rect, m.w(rec.disp(4)));
    // asm 0x68c1-0x68e4: sub->0x21 > pos → re-run 67a1 with the SAME
    // (unrefreshed) pair; then 0x68e5 epilogue
    if m.d(sub.disp(0x21)) > pos {
        FUN_1060_67a1(h, m, rec, (-0x1a_i16) as u16, UT_STACK_SEG);
    }
}

// ---------------------------------------------------------------------------
// seg 1068 (UN row 18 file 0x28800 / HH16 row 14 file 0x2a200, len 0x6690
// both) — the landed rope module's segment: the two remaining
// decomp-emitted tree walkers (callers of the landed FUN_1068_0c92/0d30/
// 0bad/1980 bodies, seam-modeled here).
// ---------------------------------------------------------------------------

/// `FUN_1068_141c(rec)` (asm 0x141c-0x14b9; decomp unlock_raw.c:11589 /
/// hh16_raw.c:11751 — the decomp loses the dx:ax dword return; asm wins):
/// ring distance to `rec`: if rec+8 holds a next node, recurse into it,
/// add its +0x25 dword, then walk the +0x14 chain adding every node's
/// +0x21 until the chain wraps back to `rec`.
pub fn FUN_1068_141c(h: &mut dyn Hh16TailsHost, m: &mut FarMem, rec: Far) -> u32 {
    h.stack_check_1000_41cb(8); // asm 0x1426-0x142c: mov ax,8
    let mut sum: u32 = 0; // [bp-6]
    // asm 0x142e-0x1437: cmp dword es:[bx+8],0; je 0x1462
    if m.d(rec.disp(8)) != 0 {
        let next = far_at(m, rec.disp(8)); // asm 0x1439-0x1443
        // asm 0x1444-0x1453: call 0x141c (near, self); shl/shrd → eax
        sum = sum.wrapping_add(FUN_1068_141c(h, m, next));
        // asm 0x1454-0x1464: les bx,es:[bx+8]; add eax,dword es:[bx+0x25]
        sum = sum.wrapping_add(m.d(next.disp(0x25)));
    }
    // asm 0x1469-0x1473: second rec+8 gate
    if m.d(rec.disp(8)) != 0 {
        let next = far_at(m, rec.disp(8));
        // asm 0x1474-0x148a: node = *(next+0x14) (far at next+0x14/0x16)
        let mut node = far_at(m, next.disp(0x14));
        // asm 0x148b-0x14ab: while node != rec: sum += node->0x21;
        // node = node->0x10
        while key(node) != key(rec) {
            sum = sum.wrapping_add(m.d(node.disp(0x21)));
            node = far_at(m, node.disp(0x10));
        }
    }
    // asm 0x14ad-0x14b2: dx:ax = [bp-6] dword
    sum
}

/// `FUN_1068_15f6(rec, pos, out)` (asm 0x15f6-0x17b7; decomp
/// unlock_raw.c:11696 / hh16_raw.c:11858 — the decomp drops the dword
/// pushes, the dx:ax return and renders return addresses (`0x10001647`)
/// as arguments; asm wins): resolve the node holding byte offset `pos` —
/// descend the +0x14 chain while `pos` exceeds the accumulated +0x21
/// weights, recursing with the remainder; on the leaf, verify the piece
/// is drawn (walk_scan rect band) and store the absolute position through
/// out.
pub fn FUN_1068_15f6(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    rec: Far,
    pos: u32,
    out: Far,
) -> Far {
    h.stack_check_1000_41cb(0x24); // asm 0x1600-0x1606: mov ax,0x24
    let first = far_at(m, rec.disp(0x14));
    if key(first) != 0 {
        // ---- interior node (asm 0x171e-0x17b7) ----
        let mut node = first; // asm 0x171e-0x1729
        let mut sum = m.d(rec.disp(0x25)); // asm 0x172a-0x1735: [bp-0xe]
        loop {
            if key(node) == 0 {
                break; // asm 0x177b-0x1781
            }
            // asm 0x1782-0x1792: node->0x21 + sum vs pos; jle body
            if m.d(node.disp(0x21)).wrapping_add(sum) > pos {
                break;
            }
            // asm 0x1738-0x175f: content far (node->0x10, else 0xc92(node))
            let mut cfar = far_at(m, node.disp(0x10));
            if key(cfar) == 0 {
                cfar = h.item_rect_1068_0c92(node);
            }
            if cfar.off == 0 && cfar.seg == 0 {
                break; // asm 0x175d-0x1762: or ax,dx; jne …; jmp 0x1794
            }
            sum = sum.wrapping_add(m.d(node.disp(0x21))); // asm 0x1763-0x176e
            node = far_at(m, node.disp(0x10)); // asm 0x176f-0x177a
        }
        // asm 0x1794-0x17b0: push out pair, (pos−sum) dword, node pair;
        // call 0x15f6 (self); add sp,0xc
        return FUN_1068_15f6(h, m, node, pos.wrapping_sub(sum), out);
    }
    // ---- leaf (asm 0x1608-0x171d) ----
    if m.d(rec.disp(0x21)) <= pos {
        // asm 0x1615-0x164c: rec->0x21 <= pos → drawn-rect gate;
        // content far (rec->0x10, else 0xc92(rec)); non-empty → skip
        let mut cfar = far_at(m, rec.disp(0x10));
        if key(cfar) == 0 {
            cfar = h.item_rect_1068_0c92(rec);
        }
        if !(cfar.off == 0 && cfar.seg == 0) {
            return leaf_tail(h, m, rec, pos, out);
        }
        // asm 0x164e-0x1672: six -10000 dwords at ss:bp-0x26..bp-0x12
        let r = ut_st(6, -0x26);
        for i in 0..6u16 {
            m.set_d(r.disp(i * 4), 0xffff_d8f0);
        }
        // asm 0x167a-0x168c: walk_scan(rec, ss:bp-0x26, 1); add sp,0xa
        h.walk_scan_1068_1980(rec, r, 1);
        // asm 0x168f-0x16aa: rect[1] unset → skip; rec->0x21 + rect[1]
        // > pos → skip; else return 0:0 (already on screen)
        if m.d(r.disp(4)) != 0xffff_d8f0
            && m.d(rec.disp(0x21)).wrapping_add(m.d(r.disp(4))) <= pos
        {
            return Far::NULL;
        }
    }
    leaf_tail(h, m, rec, pos, out)
}

/// asm 0x16b6-0x171d — the shared leaf tail: fill *out with the node's
/// absolute position and return the record pair.
fn leaf_tail(h: &mut dyn Hh16TailsHost, m: &mut FarMem, rec: Far, pos: u32, out: Far) -> Far {
    // asm 0x16b6-0x16bc: cmp dword [bp+0xe],0 (out pair)
    if key(out) != 0 {
        // asm 0x16bd-0x16e5: dur far (rec->0xc, else 0xd30(rec))
        let mut dfar = far_at(m, rec.disp(0xc));
        if key(dfar) == 0 {
            dfar = h.item_dur_1068_0d30(rec);
        }
        let base: u32 = if !(dfar.off == 0 && dfar.seg == 0) {
            // asm 0x16e6-0x1705: 0xbad(rec) → *(ret+0x25)
            let r = h.body_rec_1068_0bad(rec);
            m.d(r.disp(0x25))
        } else {
            0 // asm 0x1703-0x1705: xor eax,eax
        };
        // asm 0x1706-0x1710: *out = base + pos (dword)
        m.set_d(out, base.wrapping_add(pos));
    }
    // asm 0x1711-0x1716: dx:ax = rec pair
    rec
}

// ---------------------------------------------------------------------------
// seg 1070 (UN row 19 file 0x2f800 = HH16 row 15 file 0x31200, len 0xd0d,
// BYTE-IDENTICAL) — the api-table vcall thunks: each loads the handler
// table far from *this (`les bx, es:[bx]`) and `lcall seg:[bx+slot]`.
// ---------------------------------------------------------------------------

/// `FUN_1070_099e(this)` (asm 0x099e-0x09d5; decomp unlock_raw.c:14328 /
/// hh16_raw.c:14502): slot +0xc with the this pair; dx:ax out.
pub fn FUN_1070_099e(h: &mut dyn Hh16TailsHost, m: &mut FarMem, this: Far) -> u32 {
    let _ = m;
    h.stack_check_1000_41cb(4); // asm 0x09a8-0x09ae: mov ax,4
    // asm 0x09b0-0x09bf: push [bp+8],[bp+6]; les bx,es:[bx]; lcall es:[bx+0xc]
    h.api_vt_1070_000c(this)
}

/// `FUN_1070_09d6(this)` (asm 0x09d6-0x0a0d; decomp unlock_raw.c:14347 /
/// hh16_raw.c:14521): slot +0x10, same shape.
pub fn FUN_1070_09d6(h: &mut dyn Hh16TailsHost, m: &mut FarMem, this: Far) -> u32 {
    let _ = m;
    h.stack_check_1000_41cb(4); // asm 0x09e0-0x09e6
    h.api_vt_1070_0010(this) // asm 0x09e8-0x09f7
}

/// `FUN_1070_0a0e(this, band, tail)` (asm 0x0a0e-0x0a58; decomp
/// unlock_raw.c:14366 / hh16_raw.c:14540 — the decomp renders both calls
/// argument-less; asm wins): park the caller's 0x22-byte argument band by
/// value through FUN_1000_4831 (fixup 1070:0a3e), then slot +0x14 with
/// the 8-word tail + this pair (add sp,0x36 total).
pub fn FUN_1070_0a0e(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    this: Far,
    band: [u16; 17],
    tail: [u16; 8],
) {
    let _ = m;
    h.stack_check_1000_41cb(0); // asm 0x0a18-0x0a1e
    h.api_vt_1070_0014(this, band, tail) // asm 0x0a1f-0x0a53
}

/// `FUN_1070_0b21(this)` (asm 0x0b21-0x0b48; decomp unlock_raw.c:14392 /
/// hh16_raw.c:14566): slot +0x28, this pair only.
pub fn FUN_1070_0b21(h: &mut dyn Hh16TailsHost, m: &mut FarMem, this: Far) {
    let _ = m;
    h.stack_check_1000_41cb(0); // asm 0x0b2b-0x0b31
    h.api_vt_1070_0028(this) // asm 0x0b32-0x0b43
}

/// `FUN_1070_0c8a(this, arg)` (asm 0x0c8a-0x0cbc; decomp unlock_raw.c:14410
/// / hh16_raw.c:14584): null-guarded slot +0x10 with a dword argument.
pub fn FUN_1070_0c8a(h: &mut dyn Hh16TailsHost, m: &mut FarMem, this: Far, arg: u32) {
    let _ = m;
    h.stack_check_1000_41cb(0); // asm 0x0c94-0x0c9a
    // asm 0x0c9b-0x0ca1: cmp dword [bp+6],0; je 0xcb9
    if key(this) != 0 {
        h.api_vt_1070_0010_arg(this, arg); // asm 0x0ca2-0x0cb7
    }
}

// ---------------------------------------------------------------------------
// seg 1078 (UN row 20 file 0x30800 len 0x1c85 / HH16 row 16 file 0x32200
// len 0x1cda — the binaries diverge past this body) — the free-list
// initializer.
// ---------------------------------------------------------------------------

/// `FUN_1078_0320(base)` (asm 0x0320-0x036c; decomp unlock_raw.c:14541 /
/// hh16_raw.c:14715): fill 0x5c4 bytes at `base` with 0xffffffff dwords
/// (the free-list terminators). The decomp's `local_8[1] = 0x1078;
/// *_local_8 = 0x2e6` store render is a Ghidra artifact — the asm stores
/// 0xffff/0xffff (asm 0x034f/0x0355); the caller band's twin cells
/// (0x037e) are UN 0x5848/0x584a ↔ HH16 0x6160/0x6162 (+0x918).
pub fn FUN_1078_0320(h: &mut dyn Hh16TailsHost, m: &mut FarMem, base: Far) {
    h.stack_check_1000_41cb(8); // asm 0x032a-0x0330: mov ax,8
    let end = base.off.wrapping_add(0x5c4); // asm 0x0340: add dx,0x5c4
    let mut cur = base; // asm 0x0332-0x0339: [bp-6] = base dword
    // asm 0x034c-0x0364: store es:[bx+2]/es:[bx] = 0xffff; add [bp-6],4;
    // cmp [bp-6],[bp-0xa]; jb
    while cur.off != end {
        m.set_d(cur, 0xffff_ffff);
        cur.off = cur.off.wrapping_add(4);
    }
}

// ---------------------------------------------------------------------------
// seg 1090 (UN row 22 file 0x38200 / HH16 row 19 file 0x39e00, len 0x1a8b
// both) — the spot/measure band.
// ---------------------------------------------------------------------------

/// `FUN_1090_0622(cell, s, len, out)` (asm 0x0622-0x06d6; decomp
/// unlock_raw.c:17123 / hh16_raw.c:17307): measure the far text `s`
/// (length `len`) folding at every 0xfa far-break byte: each break calls
/// the landed FUN_1098_2b8f (fixup 1090:0662) on the prefix, advances
/// `s`, shrinks `len`, and accumulates `*out + cell->0x16` into di; a
/// trailing CR is dropped; the final run is measured and `*out += di`.
pub fn FUN_1090_0622(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    cell: Far,
    s: Far,
    len: u32,
    out: Far,
) {
    h.stack_check_1000_41cb(0); // asm 0x062c-0x0632
    let mut s = s;
    let mut len = len;
    let mut i: u32 = 0; // asm 0x0637: xor si,si
    let mut di: u16 = 0; // asm 0x0635: xor di,di
    // asm 0x0639-0x068d: far-break scan loop (head at 0x0685)
    loop {
        // asm 0x0685-0x068d: movsx eax,si; cmp eax,[bp+0xe]; jl body
        if i as i32 >= len as i32 {
            break;
        }
        // asm 0x063b-0x0648: cmp byte es:[bx+si],0xfa; jne next
        if m.b(s.disp(i as u16)) == 0xfa {
            // asm 0x0649-0x0668: lcall 1098:2b8f(cell, s, dword si, out);
            // add sp,0x10
            h.measure_fold_1098_2b8f(cell, s, i, out);
            // asm 0x0669-0x066e: di += word es:[bx] (*out)
            di = di.wrapping_add(m.w(out));
            // asm 0x066f-0x067a: inc si; add [bp+0xa],si; len -= movsx(si)
            i += 1;
            s.off = s.off.wrapping_add(i as u16);
            len = len.wrapping_sub(i as u32);
            // asm 0x067b-0x0683: xor si,si; di += cell->0x16
            i = 0;
            di = di.wrapping_add(m.w(cell.disp(0x16)));
        }
        // asm 0x0684: inc si (run cursor steps every iteration)
        i += 1;
    }
    // asm 0x068f-0x06ac: if len > 0 and s[len-1] == 0x0d: len -= 1
    if len > 0 && m.b(s.disp((len - 1) as u16)) == 0x0d {
        len -= 1;
    }
    // asm 0x06ad-0x06ca: final measure_fold(cell, s, len, out)
    h.measure_fold_1098_2b8f(cell, s, len, out);
    // asm 0x06cb-0x06d0: *out += di
    m.set_w(out, m.w(out).wrapping_add(di));
}

/// `FUN_1090_0767(x, y, rec, c, d, e)` (asm 0x0767-0x085f; decomp
/// unlock_raw.c:17186 / hh16_raw.c:17370 — the decomp's `0x79a/0x7b1`
/// FUN_1000_480f renders carry no args; asm wins): measure the spot at
/// (x,y). With rec+0x18 bit1 set, stage a 0x22-byte record copy in the ss
/// frame (FUN_1000_480f cx=0x22, dst ss:bp-0x26), overlay rec+6 over its
/// first 6 bytes, set its +0x18 |= 0x10, measure every neighbour in the
/// rec+0x1a..0x20 window except (x,y) itself, restore rec+0..6, and
/// measure (x,y); without the bit, measure (x,y) against `rec` directly.
pub fn FUN_1090_0767(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    x: u16,
    y: u16,
    rec: Far,
    c: u16,
    d: u16,
    e: u16,
) -> u16 {
    h.stack_check_1000_41cb(0x24); // asm 0x0771-0x0777
    let blk = ut_st(3, -0x26); // ss:bp-0x26 record copy
    // asm 0x077b-0x0786: test byte es:[bx+0x18],2; je 0x835
    if m.b(rec.disp(0x18)) & 2 != 0 {
        // asm 0x0787-0x0799: FUN_1000_480f(dst=ss:bp-0x26, src=rec, cx=0x22)
        for i in 0..0x22u16 {
            m.set_b(blk.disp(i), m.b(rec.disp(i)));
        }
        // asm 0x079a-0x07b0: FUN_1000_480f(dst=ss:bp-0x26, src=rec+6, cx=6)
        for i in 0..6u16 {
            m.set_b(blk.disp(i), m.b(rec.disp(6 + i)));
        }
        // asm 0x07b1-0x07b4: or word [bp-0xe],0x10 (blk+0x18)
        m.set_w(blk.disp(0x18), m.w(blk.disp(0x18)) | 0x10);
        // asm 0x07b5-0x080e: neighbour scan — di = rec->0x1c+x …
        // rec->0x20+x (inclusive, do-while at 0x0802), si = rec->0x1a+y …
        // rec->0x1e+y (do-while at 0x07f3), skipping (x,y)
        let di_end = m.w(rec.disp(0x20)).wrapping_add(x);
        let mut di = m.w(rec.disp(0x1c)).wrapping_add(x);
        loop {
            let si_end = m.w(rec.disp(0x1e)).wrapping_add(y);
            let mut si = m.w(rec.disp(0x1a)).wrapping_add(y);
            loop {
                // asm 0x07d1-0x07da: skip when di==x && si==y
                if di != x || si != y {
                    // asm 0x07db-0x07f0: call 0x6d7(di, si, ss:bp-0x26,
                    // [bp+0xe], [bp+0x10], [bp+0x12]); add sp,0xe
                    h.line_measure_1090_06d7(di, si, blk, c, d, e);
                }
                // asm 0x07f2-0x0800: inc si; cmp rec->0x1e+y,si; jge body
                si = si.wrapping_add(1);
                if si > si_end {
                    break;
                }
            }
            // asm 0x0801-0x080f: inc di; cmp rec->0x20+x,di; jge body
            di = di.wrapping_add(1);
            if di > di_end {
                break;
            }
        }
        // asm 0x0810-0x0822: FUN_1000_480f(dst=ss:bp-0x26, src=rec, cx=6)
        for i in 0..6u16 {
            m.set_b(blk.disp(i), m.b(rec.disp(i)));
        }
        // asm 0x0823-0x084f: call 0x6d7(x, y, ss:bp-0x26, …); [bp-4]=ax
        h.line_measure_1090_06d7(x, y, blk, c, d, e)
    } else {
        // asm 0x0835-0x084f: call 0x6d7(x, y, rec pair, c, d, e)
        h.line_measure_1090_06d7(x, y, rec, c, d, e)
    }
    // asm 0x0851-0x085c: mov ax,[bp-4]
}

/// `FUN_1090_0fd9(p)` (asm 0x0fd9-0x101a; decomp unlock_raw.c:17648 /
/// hh16_raw.c:17832): five dwords of 0xffff8001 (−0x7fff) at p+0…+0x10.
pub fn FUN_1090_0fd9(h: &mut dyn Hh16TailsHost, m: &mut FarMem, p: Far) {
    h.stack_check_1000_41cb(0); // asm 0x0fe3-0x0fe9
    for i in 0..5u16 {
        // asm 0x0fea-0x1016: mov dword es:[bx+off],0xffff8001
        m.set_d(p.disp(i * 4), 0xffff_8001);
    }
}

/// `FUN_1090_101b(base, w)` (asm 0x101b-0x104c; decomp unlock_raw.c:17671 /
/// hh16_raw.c:17855): init two adjacent five-dword records at base and
/// base+0x14 (the `w` word is the pushed second word of the far pair
/// shape; the callees read only the [bp+6]/[bp+8] far).
pub fn FUN_1090_101b(h: &mut dyn Hh16TailsHost, m: &mut FarMem, base: Far, w: u16) {
    let _ = w;
    h.stack_check_1000_41cb(0); // asm 0x1025-0x1029
    FUN_1090_0fd9(h, m, base); // asm 0x102f-0x1038: call 0xfd9
    // asm 0x1039-0x1048: ax = [bp+6]+0x14; call 0xfd9
    FUN_1090_0fd9(
        h,
        m,
        Far {
            off: base.off.wrapping_add(0x14),
            seg: base.seg,
        },
    );
}

/// `FUN_1090_1853(this, …)` (asm 0x1853-0x18c1; decomp unlock_raw.c:18157
/// / hh16_raw.c:18335 — "stack frame not setup normally"; the asm shows a
/// plain 0x46-byte frame): caption restart — build a local handle at
/// ss:bp-8 via the landed FUN_1090_0000 (near call), stage the 2-word
/// head at ss:bp-0x48 (=2) and forward this body's own 14-word argument
/// band plus a zero dword through FUN_1090_104e, then post with
/// FUN_1090_003a.
#[allow(clippy::too_many_arguments)]
pub fn FUN_1090_1853(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    this: Far,
    f0: u16, // [bp+0xa]
    f1: u16, // [bp+0xc]
    f2: u16, // [bp+0xe]
    f3: u16, // [bp+0x10]
    f4: u32, // [bp+0x12]
    f5: u16, // [bp+0x16]
    f6: u16, // [bp+0x18]
    f7: u16, // [bp+0x1a]
    f8: u16, // [bp+0x1c]
    f9: u32, // [bp+0x1e]
    fa: u16, // byte [bp+0x22]
) {
    h.stack_check_1000_41cb(0x46); // asm 0x185d-0x1863
    let out = ut_st(4, -8); // ss:bp-8
    // asm 0x1865-0x1876: FUN_1090_0000(this, ss:bp-8); add sp,8
    h.slot_init_1090_0000(this, out);
    let blk = ut_st(4, -0x48); // ss:bp-0x48
    m.set_w(blk, 2); // asm 0x1877-0x187b: mov word [bp-0x48],2
    // asm 0x187c-0x18ae: push 0 dword; byte [bp+0x22]; dword [bp+0x1e];
    // w[bp+0x1c]; w[bp+0x1a]; w[bp+0x18]; w[bp+0x16]; dword [bp+0x12];
    // w[bp+0x10]; w[bp+0xe]; w[bp+0xc]; w[bp+0xa]; ss:bp-0x48;
    // call 0x104e; add sp,0x22
    h.caption_layout_1090_104e(blk, f0, f1, f2, f3, f4, f5, f6, f7, f8, f9, fa, 0);
    // asm 0x18af-0x18ba: FUN_1090_003a(ss:bp-8); add sp,4
    h.slot_post_1090_003a(out);
}

// ---------------------------------------------------------------------------
// seg 10c0 (NE row 32, file 0x55400) — the string-move pair the 1100 band
// calls (0a30's 0d2e; 0b11's 0e81). Landed separately in
// hh16_1128_10c0.rs over its own state model; these are the (h, m) ports
// the seg-1100 band drives, mirroring the 10c8 treatment above.
// ---------------------------------------------------------------------------

/// `FUN_10c0_0d2e(dst, src)` (hh16:26357 / unlock:26169; asm 0d2e-0d69):
/// probe, `1120:103c(dst, src, *src + 1)` — the length byte + chars of
/// the length-prefixed string at `src` → `dst`; ax = dst.off.
pub fn FUN_10c0_0d2e(h: &mut dyn Hh16TailsHost, m: &mut FarMem, dst: Far, src: Far) {
    h.stack_check_1000_41cb(0); // asm 0x0d38-0x0d3a: probe
    // asm 0x0d44-0x0d5b: push dst far; push src far; push *src+1 (word)
    let n = m.b(src) as u16 + 1;
    for i in 0..n {
        let v = m.b(src.disp(i));
        m.set_b(dst.disp(i), v);
    }
}

/// `FUN_10c0_0e81(src, dst, cap)` (Ghidra-unemitted; asm 0e81-0edd):
/// probe, `len = (u16)(byte)*src`; `len = min(len, cap-1)` (the signed
/// word `lea ax,[di-1]; cmp ax,si; jge` at 0x0ea1-0x0ea6); the reloc
/// lcall → `1120:103c(dst, src+1, len)` (operand 0x0ec2); `dst[len] =
/// 0` (0x0ec9-0x0ece); returns dx:ax = dst far (the 0b11 caller
/// discards it).
pub fn FUN_10c0_0e81(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    src: Far,
    dst: Far,
    cap: u16,
) -> Far {
    h.stack_check_1000_41cb(0); // asm 0x0e8d: probe
    let mut len = m.b(src) as u16; // asm 0x0e97-0x0e9f: al = *src; ah = 0
    // asm 0x0ea1-0x0eab: cap-1 < len (signed word) → len = cap-1
    if (cap.wrapping_sub(1) as i16) < len as i16 {
        len = cap.wrapping_sub(1);
    }
    // asm 0x0ead-0x0ec6: push len (sign-extended dword); push dst far;
    // push src+1 far; lcall 1120:103c; add sp,0xc
    for i in 0..len {
        let v = m.b(src.disp(i + 1));
        m.set_b(dst.disp(i), v);
    }
    // asm 0x0ec9-0x0ece: dst[len] = 0
    m.set_b(dst.disp(len), 0);
    dst // asm 0x0ed2-0x0ed7: dx = dst.seg, ax = dst.off
}

// ---------------------------------------------------------------------------
// seg 1100 (UN row 37 file 0x5bc00 len 0xe35 / HH16 row 33 file 0x5da00 len
// 0xe4c — the binaries diverge past this body) — the palette/rect band.
// ---------------------------------------------------------------------------

/// `FUN_1100_0649(id)` (asm 0x0649-0x0677; decomp unlock_raw.c:34840 /
/// hh16_raw.c:35047): register the 'cult' FourCC tag (push imm32
/// 0x74756c63; fixup 1100:0c64 → 10c0:1302 — the decomp renders it as the
/// string "cult") and hand the returned dx:ax handler to the 1100:05fc
/// handler (near call).
pub fn FUN_1100_0649(h: &mut dyn Hh16TailsHost, m: &mut FarMem, id: u16) {
    let _ = m;
    h.stack_check_1000_41cb(0); // asm 0x0653-0x0659
    // asm 0x065a-0x066a: push id; push 0x74756c63; lcall 10c0:1302; add sp,6
    let handler = h.tag_register_10c0_1302(0x7475_6c63, id);
    // asm 0x065b-0x0673: push dx; push ax; call 0x5fc; add sp,4
    h.cult_handler_1100_05fc(handler);
}

/// `'TEXT'` — the dword literal 092d pushes for the 1018:14d8 fetch
/// (asm 0x094b; little-endian bytes `54 45 58 54`).
pub const LIT_TEXT: u32 = 0x5458_4554;
/// `'STR#'` — the dword literal 0acb pushes (asm 0x0ae0); the 10a0:1bf7
/// twin shares it (seg10a0's `LIT_STR_HASH`), and its finder is the SAME
/// 1018:14d8 seam with the index walking 1100:0a30.
pub const LIT_STR_HASH: u32 = 0x2352_5453;

/// `FUN_1100_092d(id, dest, size)` (Ghidra-unemitted; asm 092d-095c + the
/// near helper 095d-0a2f) — the editor-vtable **+0x4c8 entry** (byte-
/// verified: the 1078 builder stores `mov word es:[bx+0x4c8], 0xffff` at
/// 0x1698, seg/off fixups 0x1696/0x169d → 1100:092d; neighbor +0x4cc →
/// 1100:0b11). Body: probe, push (size dword, dest far, id), push the
/// `'TEXT'` dword (0x094b), `push cs; call 0x95d` (0x0952-0x0953), `add
/// sp,0xe`. The helper: `1018:14d8('TEXT', id)` → the node far; nil →
/// `dest[0] = 0` (0x0a21); else `len = 1120:0e33(node)`, `cap = min(len,
/// size-1)` (the signed dword `jge` at 0x09af), the 1120:0fd1 NDEBUG stub
/// (0x09c5), the payload far = `*(node)` (0x09cd-0x09d4), the byte loop
/// `dest[i] = payload[i]` for `si < cap` (0x09dc-0x09f5, `movsx`-signed),
/// `dest[cap] = 0` (0x09f7-0x09fd), then `1120:0fe6` (unlock, 0x0a07) +
/// `10c0:1450` (free, 0x0a15). MAIN16: FUN_1080_254a (main16_raw.c:14591)
/// — the 'TEXT'-fetch error twin of the +0x4cc fetch: empty dest → the
/// +0x54c error arm + FUN_10e0_1a6d.
pub fn FUN_1100_092d(h: &mut dyn Hh16TailsHost, m: &mut FarMem, id: u16, dest: Far, size: u32) {
    h.stack_check_1000_41cb(0); // asm 0x0939: probe
    text_copy_095d(h, m, id, dest, size); // asm 0x0952-0x0956: push cs; call 0x95d; add sp,0xe
}

/// The 092d near helper (asm 095d-0a2f): fetch `'TEXT'` #id, copy
/// `min(len, size-1)` payload bytes into `dest`, NUL-terminate, release.
fn text_copy_095d(h: &mut dyn Hh16TailsHost, m: &mut FarMem, id: u16, dest: Far, size: u32) {
    h.stack_check_1000_41cb(0xc); // asm 0x096a: probe
    // asm 0x0970-0x097c: push id; push 'TEXT'; lcall 1018:14d8; add sp,6
    let node = h.res_fetch_1018_14d8(LIT_TEXT, id);
    if node == Far::NULL {
        // asm 0x0985-0x098a → 0x0a21-0x0a24: dest[0] = 0
        m.set_b(dest, 0);
        return;
    }
    // asm 0x098e-0x09a5: len = 1120:0e33(node) (dx:ax → [bp-0xe])
    let len = h.rope_len_1120_0e33(node);
    // asm 0x09a9-0x09bb: cap = min(len, size-1) (signed dword jge)
    let cap = if (size.wrapping_sub(1) as i32) < len as i32 {
        size.wrapping_sub(1)
    } else {
        len
    };
    // asm 0x09bf-0x09ca: lcall 1120:0fd1(node); add sp,4 (result discarded)
    let _ = h.rope_lock_1120_0fd1(node);
    // asm 0x09cd-0x09d4: payload = *(far*)(node+0) → [bp-0xa]
    let payload = far_at(m, node);
    // asm 0x09d8-0x09f5: the byte loop, `movsx eax,si; cmp; jl` signed
    let mut si: u16 = 0;
    while (si as i32) < cap as i32 {
        let b = m.b(payload.disp(si));
        m.set_b(dest.disp(si), b);
        si += 1;
    }
    // asm 0x09f7-0x09fd: dest[cap word] = 0
    m.set_b(dest.disp(cap as u16), 0);
    // asm 0x0a01-0x0a1c: 1120:0fe6 (unlock) then 10c0:1450 (free)
    h.rope_unlock_1120_0fe6(node);
    h.rope_free_10c0_1450(node);
}

/// `FUN_1100_0b11(id, index, buf, cap)` (Ghidra-unemitted; asm 0b11-0b53)
/// — the editor-vtable **+0x4cc entry** (builder stores at 0x16a9/0x16a2,
/// fixups 0x16a7/0x16ae → 1100:0b11). The STR# string fetch: probe (0x100
/// scratch at ss:bp-0x102), `call 0xacb` (0x0b30 — fetch string #index of
/// 'STR#' #id into the scratch, length-prefixed), then `lcall 10c0:0e81`
/// (fixup operand 0x0b46 — Pascal scratch → C `buf`, capped at `cap-1`,
/// NUL-terminated; its dx:ax buf far is discarded by both MAIN16 sites).
/// NOT the 0b54 centering math — that is the separate landed
/// [`FUN_1100_0b54`] body. MAIN16: FUN_1080_24e6 (main16_raw.c:14566,
/// empty-buf → the +0x54c error arm) and FUN_1080_25e5 (:14644 — the
/// "Trying to take an offstage character" census counting strings until
/// an empty one).
pub fn FUN_1100_0b11(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    id: u16,
    index: u16,
    buf: Far,
    cap: u16,
) {
    h.stack_check_1000_41cb(0x100); // asm 0x0b1e: probe
    let scratch = ut_st(2, -0x102); // the 0x100-byte ss:bp-0x102 local
    str_fetch_0acb(h, m, scratch, id, index); // asm 0x0b23-0x0b33: call 0xacb; add sp,8
    // asm 0x0b36-0x0b4b: push cap, buf.seg, buf.off, ss, scratch → 10c0:0e81
    let _ = FUN_10c0_0e81(h, m, scratch, buf, cap);
}

/// The 0b11 near helper (asm 0acb-0b10; the 10a0:1bf7 twin's body with
/// the finder in-segment): `1018:14d8('STR#', id)` → the node far, then
/// the 0a30 list walk into `dest`.
fn str_fetch_0acb(h: &mut dyn Hh16TailsHost, m: &mut FarMem, dest: Far, id: u16, index: u16) {
    h.stack_check_1000_41cb(4); // asm 0x0ad8: probe
    // asm 0x0add-0x0aeb: push id; push 'STR#'; lcall 1018:14d8; add sp,6
    let node = h.res_fetch_1018_14d8(LIT_STR_HASH, id);
    // asm 0x0af4-0x0b07: push index, node.seg, node.off, dest.seg,
    // dest.off; call 0xa30; add sp,0xa (no nil check in the asm)
    str_walk_0a30(h, m, dest, node, index);
}

/// The STR# list walker (asm 0a30-0aca; near-shared by the 10a0:1bf7
/// twin — its `lcall` fixup 10a0:0x1c2f cites 1100:0a30): `list =
/// *(node)`; `count = *(u16*)list`; cursor = list+2; walk `index-1`
/// `(len+1)` strides; `10c0:0d2e(dest, cursor)` copies the length byte +
/// chars; `10c8:0206(dest+1, dest[0])` re-arms the copied string (the
/// quotes-1 wrapper). Out-of-range index → `dest[0] = 0` (0x0abc).
fn str_walk_0a30(h: &mut dyn Hh16TailsHost, m: &mut FarMem, dest: Far, node: Far, index: u16) {
    h.stack_check_1000_41cb(0xa); // asm 0x0a3d: probe
    // asm 0x0a4e-0x0a52: les bx,[bp-6]; les bx,es:[bx] — list = *(node)
    let list = far_at(m, node);
    // asm 0x0a54-0x0a57: count = *(u16*)list → [bp-8]
    let count = m.w(list);
    // asm 0x0a5a-0x0a6b: cursor = (list.off + 2, list.seg) → [bp-0xc/-0xa]
    let mut cur = Far {
        off: list.off.wrapping_add(2),
        seg: list.seg,
    };
    // asm 0x0a6d/0x0a72: cmp si,1 jl / cmp si,[bp-8] jg → 0x0abc
    if index < 1 || index > count {
        m.set_b(dest, 0); // asm 0x0abc-0x0abf: dest[0] = 0
        return;
    }
    // asm 0x0a77-0x0a8b: ax = si; si--; while ax > 1 { cur += [cur]+1 }
    let mut si = index;
    loop {
        let ax = si;
        si -= 1;
        if ax <= 1 {
            break;
        }
        let step = m.b(cur) as u16 + 1; // 0x0a7c-0x0a81: al=[cur]; ah=0; inc ax
        cur.off = cur.off.wrapping_add(step); // 0x0a82: add [bp-0xc],ax
    }
    // asm 0x0a8d-0x0a9e: lcall 10c0:0d2e(dest, cur); add sp,8
    FUN_10c0_0d2e(h, m, dest, cur);
    // asm 0x0aa1-0x0ab7: len = dest[0]; push len, dest.seg, dest.off+1;
    // lcall 10c8:0206 (the quotes-1 wrapper); add sp,6
    let len = m.b(dest) as u16;
    FUN_10c8_0206(h, m, dest.disp(1), len, 1);
}

/// `FUN_1100_0b54(a, b)` (asm 0x0b54-0x0bcb; decomp unlock_raw.c:34887 /
/// hh16_raw.c:35094 — the decomp returns only the first halved word; asm
/// 0x0bbc-0x0bc5 returns dx:ax = BOTH): half the signed deltas of the two
/// 4-word rects, abs each (`cdq; sub ax,dx; sar ax,1`).
pub fn FUN_1100_0b54(h: &mut dyn Hh16TailsHost, m: &mut FarMem, a: Far, b: Far) -> u32 {
    h.stack_check_1000_41cb(4); // asm 0x0b5e-0x0b64
    // asm 0x0b66-0x0b85: [bp-4] = a->6 + a->2 - (b->6 - b->2)
    let t1 = m
        .w(a.disp(6))
        .wrapping_add(m.w(a.disp(2)))
        .wrapping_sub(m.w(b.disp(6)).wrapping_sub(m.w(b.disp(2))));
    // asm 0x0b87-0x0ba5: [bp-6] = a->4 + a->0 - (b->4 - b->0)
    let t2 = m
        .w(a.disp(4))
        .wrapping_add(m.w(a.disp(0)))
        .wrapping_sub(m.w(b.disp(4)).wrapping_sub(m.w(b.disp(0))));
    // asm 0x0ba6-0x0bbb: halve |t| per word (cdq; sub ax,dx; sar ax,1)
    let h1 = (((t1 as i16 as i32) - ((t1 as i16 as i32) >> 31)) >> 1) as u16;
    let h2 = (((t2 as i16 as i32) - ((t2 as i16 as i32) >> 31)) >> 1) as u16;
    // asm 0x0bbc-0x0bc6: mov eax,[bp-6]; shld edx,eax,16 → dx:ax = (h1,h2)
    ((h1 as u32) << 16) | h2 as u32
}

/// `FUN_1100_0bcc(w1, w2, w3)` (asm 0x0bcc-0x0c26; decomp unlock_raw.c:34901
/// / hh16_raw.c:35108 — the decomp scrambles both calls; asm wins): build
/// the rect {w1+0xffed, w2, w1, w2+w3} at ss:bp-0xa, fetch the current
/// clip rect into ss:bp-0x12 (fixup 1100:0c02 → 1098:04fb), and bound the
/// intersection of (ss:bp-0x1a, clip) into the rect (fixup 1100:0c19 →
/// 1118:0de0, callee params a/b/dst; AL=1 iff the intersection is
/// non-empty); returns the AL observable of 0de0's ax.
pub fn FUN_1100_0bcc(h: &mut dyn Hh16TailsHost, m: &mut FarMem, w1: u16, w2: u16, w3: u16) -> u8 {
    h.stack_check_1000_41cb(0x18); // asm 0x0bd6-0x0bdd
    let rect = ut_st(1, -0xa);
    let clip = ut_st(1, -0x12);
    let isect = ut_st(1, -0x1a);
    // asm 0x0bde-0x0bf9: rect words (locals; far-staged for the calls)
    m.set_w(rect.disp(4), w1); // asm 0x0bde-0x0be3 ([bp-6])
    m.set_w(rect.disp(2), w2); // asm 0x0be4-0x0be9 ([bp-8])
    m.set_w(rect, w1.wrapping_add(0xffed)); // asm 0x0bea-0x0bf2
    m.set_w(rect.disp(6), w2.wrapping_add(w3)); // asm 0x0bf3-0x0bfb
    // asm 0x0bfc-0x0c08: push ss:bp-0x12; lcall 1098:04fb; add sp,4
    h.clip_get_1098_04fb(clip);
    // asm 0x0c09-0x0c1f: push ss:bp-0x1a, ss:bp-0x12, ss:bp-0xa;
    // lcall 1118:0de0; add sp,0xc — callee params (a, b, dst); AL out
    let al = h.rects_intersect_1118_0de0(isect, clip, rect);
    al as u8
    // asm 0x0c20-0x0c26: epilogue (ax = 0de0's ax)
}

/// `FUN_1100_0c50(this, which, on)` (asm 0x0c50-0x0d1b; decomp
/// unlock_raw.c:34941 / hh16_raw.c:35148 — same note): query the scroll
/// metric (fixup 1100:0c78 → 10c0:09c3; DGROUP table HH16 0x32fc ↔ UNLOCK
/// 0x2be8), take the short-circuit delta when `on` && the metric says
/// 8-byte units, else resolve through the 0xc27 local; add the dirty rect
/// (fixup 1100:0cd6 → 1128:1390) via the local 0xbcc gate, and in 8-byte
/// mode stamp the end tick (fixup 1100:0d01 → 1128:1402). Returns AL.
pub fn FUN_1100_0c50(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    this: Far,
    which: u16,
    on: u8,
) -> u8 {
    h.stack_check_1000_41cb(0x16); // asm 0x0c5a-0x0c60
    // asm 0x0c63-0x0c81: scroll_metric(ss:bp-0xe, 8, ss:bp-0xa, which,
    // DGROUP 0x32fc); [bp-0x10] = ax
    let ax = h.scroll_metric_10c0_09c3(ut_st(2, -0xe), 8, ut_st(2, -0xa), which, dg(0x32fc));
    m.set_w(ut_st(2, -0x10), ax); // asm 0x0c7f-0x0c81
    // asm 0x0c82-0x0cae: short-circuit delta iff on && dword [bp-0xe]==8
    let fast = on != 0 && m.d(ut_st(2, -0xe)) == 8;
    let si: u16 = if fast {
        // asm 0x0c8f-0x0c96: ax = [bp-4] - [bp-8]
        m.w(ut_st(2, -4)).wrapping_sub(m.w(ut_st(2, -8)))
    } else {
        // asm 0x0c97-0x0cb0: 0xc27(this, ss:bp-0x18); ax=[bp-0x12]-[bp-0x16]
        h.local_1100_0c27(this, ut_st(2, -0x18));
        m.w(ut_st(2, -0x12))
            .wrapping_sub(m.w(ut_st(2, -0x16)))
    };
    // asm 0x0cb1-0x0cb6: cmp word [bp-0x10],0; jne fail
    if m.w(ut_st(2, -0x10)) != 0 {
        return 0; // asm 0x0d12-0x0d13: mov al,0
    }
    // asm 0x0cb7-0x0cc6: 0xbcc(si, dword [bp-0xa]); or al,al; je fail
    let pos = m.d(ut_st(2, -0xa));
    if FUN_1100_0bcc(h, m, si, (pos & 0xffff) as u16, (pos >> 16) as u16) == 0 {
        return 0;
    }
    // asm 0x0cc7-0x0cdc: dirty_add_1128_1390(this, dword [bp-0xa], 0)
    h.dirty_add_1128_1390(this, pos, 0);
    // asm 0x0cdd-0xd07: in 8-byte mode also stamp the end tick
    if fast {
        // ax = [bp-6] - [bp-0xa] (lo); ax = [bp-4] - [bp-8] (hi)
        let lo = m.w(ut_st(2, -6)).wrapping_sub(m.w(ut_st(2, -0xa)));
        let hi = m.w(ut_st(2, -4)).wrapping_sub(m.w(ut_st(2, -8)));
        h.dirty_end_1128_1402(this, ((hi as u32) << 16) | lo as u32, 0);
    }
    1 // asm 0x0d08-0x0d09: mov al,1
}

// ---------------------------------------------------------------------------
// Fixtures (hand-computed; house law). The mock RECORDS seam calls and
// scripts scalar returns only — it never touches FarMem, so the body's
// `&mut FarMem` is a plain test local (no RefCell guard conflicts). Every
// byte a body reads from memory is planted by the test up front; bytes a
// real callee would write mid-call (walk_scan rect, clip_get, metric
// block, 0xc27 block) are pre-planted at their scratch frame addresses,
// which the asm never clears before reading.
// ---------------------------------------------------------------------------

#[cfg(test)]
mod unlock_tails_tests {
    use super::*;

    fn f(off: u16) -> Far {
        Far { off, seg: 0x3000 }
    }
    fn k(p: Far) -> u32 {
        key(p)
    }

    struct UtMock {
        wave_clears: Vec<(u16, u16, u16)>,
        sprite_gets: Vec<([u16; 4], u16)>,
        folds: Vec<(u32, u32, u32, u32)>,
        walk_scans: Vec<(u32, u32, u16)>,
        item_rects: Vec<u32>,
        item_durs: Vec<u32>,
        body_recs: Vec<u32>,
        seam_far: Far,
        measures: Vec<(u16, u16, u32, u16, u16, u16)>,
        ret_measure: u16,
        vt: Vec<(&'static str, u32, u32)>,
        vt_parked: Vec<([u16; 17], [u16; 8])>,
        tags: Vec<(u32, u16)>,
        tag_ret: Far,
        handlers: Vec<u32>,
        intersects: Vec<(u32, u32, u32)>,
        ret_intersect: u16,
        dirty_adds: Vec<(u32, u32, u16)>,
        dirty_ends: Vec<(u32, u32, u16)>,
        metrics: Vec<(u32, u32, u32, u16, u32)>,
        metric_ax: u16,
        c27s: Vec<(u32, u32)>,
        inits: Vec<(u32, u32)>,
        posts: Vec<u32>,
        layouts: Vec<(u32, [u16; 4], u32, [u16; 4], u32, u16, u32)>,
        engine_f6: u32,
        engine_127: u32,
        res_rv: Far,
        fetches: Vec<(u32, u16)>,
        rope_len_rv: u32,
        rope_unlocks: Vec<(u16, u16)>,
        rope_frees: Vec<(u16, u16)>,
    }

    impl UtMock {
        fn new() -> Self {
            Self {
                wave_clears: Vec::new(),
                sprite_gets: Vec::new(),
                folds: Vec::new(),
                walk_scans: Vec::new(),
                item_rects: Vec::new(),
                item_durs: Vec::new(),
                body_recs: Vec::new(),
                seam_far: Far::NULL,
                measures: Vec::new(),
                ret_measure: 0,
                vt: Vec::new(),
                vt_parked: Vec::new(),
                tags: Vec::new(),
                tag_ret: Far::NULL,
                handlers: Vec::new(),
                intersects: Vec::new(),
                ret_intersect: 1,
                dirty_adds: Vec::new(),
                dirty_ends: Vec::new(),
                metrics: Vec::new(),
                metric_ax: 0,
                c27s: Vec::new(),
                inits: Vec::new(),
                posts: Vec::new(),
                layouts: Vec::new(),
                engine_f6: 0,
                engine_127: 0,
                res_rv: Far::NULL,
                fetches: Vec::new(),
                rope_len_rv: 0,
                rope_unlocks: Vec::new(),
                rope_frees: Vec::new(),
            }
        }
    }

    impl Hh16TailsHost for UtMock {
        fn stricmp_1000_1598(&mut self, _a: Far, _b: Far) -> u16 {
            0
        }
        fn free_1000_4a8f(&mut self, _node: Far, _flag: u16) {}
        fn far_copy_1000_480f(&mut self, _dst: Far, _src: Far, _cx: u16) {}
        fn push_by_value_1000_4831(&mut self, _src: Far, _cx: u16) {}
        fn alloc_1000_41b4(&mut self, _n: u16) -> Far {
            Far::NULL
        }
        fn free_1000_40be(&mut self, _p: Far) {}
        fn fmt_1000_32f7(&mut self, _dst: Far, _src: Far, _w: u16) {}
        fn throw_1050_19ba(&mut self, _w: u16, _a: Far, _b: Far) {}
        fn abort_1120_15b5(&mut self) {}
        fn engine_api_1080_00f6(&mut self) {
            self.engine_f6 += 1;
        }
        fn engine_api_1080_0127(&mut self) {
            self.engine_127 += 1;
        }
        fn spec_set_1080_05af(&mut self, _rec: Far, _this: Far, _mode: u16) {}
        fn wave_clear_10f0_24b9(&mut self, id: u16, a: u16, b: u16) {
            self.wave_clears.push((id, a, b));
        }
        fn sprite_get_10f0_4557(&mut self, rect: [u16; 4], id: u16) -> u16 {
            self.sprite_gets.push((rect, id));
            1
        }
        fn clip_get_1098_04fb(&mut self, out: Far) {
            let _ = out; // clip bytes pre-planted by the test (asm 1098:04fb)
        }
        fn rects_intersect_1118_0de0(&mut self, a: Far, b: Far, dst: Far) -> u16 {
            self.intersects.push((k(a), k(b), k(dst)));
            self.ret_intersect
        }
        fn scroll_bounds_1128_1470(&mut self, _this: Far, _pos: Far, _out: Far) {}
        fn dirty_add_1128_1390(&mut self, this: Far, pos: u32, flag: u16) {
            self.dirty_adds.push((k(this), pos, flag));
        }
        fn dirty_end_1128_1402(&mut self, this: Far, pos: u32, flag: u16) {
            self.dirty_ends.push((k(this), pos, flag));
        }
        fn scroll_metric_10c0_09c3(
            &mut self,
            out_len: Far,
            _len: u32,
            out_pos: Far,
            which: u16,
            metric: Far,
        ) -> u16 {
            self.metrics
                .push((k(out_len), 8, k(out_pos), which, k(metric)));
            self.metric_ax // block bytes pre-planted by the test
        }
        fn tag_register_10c0_1302(&mut self, tag: u32, id: u16) -> Far {
            self.tags.push((tag, id));
            self.tag_ret
        }
        fn idle_pump_1018_0717(
            &mut self,
            _blk: Far,
            _a: u16,
            _b: u16,
            _c: u16,
            _d: u16,
            _e: u16,
            _f: u16,
        ) {
        }
        fn res_fetch_1018_14d8(&mut self, res: u32, tag: u16) -> Far {
            self.fetches.push((res, tag));
            self.res_rv
        }
        fn rope_len_1120_0e33(&mut self, _rope: Far) -> u32 {
            self.rope_len_rv
        }
        fn rope_lock_1120_0fd1(&mut self, _rope: Far) -> Far {
            Far::NULL
        }
        fn rope_unlock_1120_0fe6(&mut self, rope: Far) {
            self.rope_unlocks.push((rope.seg, rope.off));
        }
        fn rope_free_10c0_1450(&mut self, rope: Far) {
            self.rope_frees.push((rope.seg, rope.off));
        }
        fn handle_free_1120_0833(&mut self, _seg: u16, _off: u16) {}
        fn handle_drop_1120_0ddd(&mut self, _seg: u16, _off: u16) {}
        fn cell_alloc_10a8_04ae(&mut self, _bytes: u32) -> Far {
            Far::NULL
        }
        fn cell_grow_10a8_03b1(&mut self, _cell: Far, _bytes: u32) {}
        fn heap_tight_1120_0284(&mut self) -> u16 {
            0
        }
        fn local_1008_0xee(&mut self, _s: Far) -> u16 {
            0
        }
        fn local_1008_0x1fa(&mut self) -> u16 {
            0
        }
        fn local_1008_0x177(&mut self, _a: Far, _w: u16, _d: u32) -> u16 {
            0
        }
        fn item_rect_1068_0c92(&mut self, rec: Far) -> Far {
            self.item_rects.push(k(rec));
            self.seam_far
        }
        fn item_dur_1068_0d30(&mut self, rec: Far) -> Far {
            self.item_durs.push(k(rec));
            self.seam_far
        }
        fn body_rec_1068_0bad(&mut self, rec: Far) -> Far {
            self.body_recs.push(k(rec));
            self.seam_far
        }
        fn walk_scan_1068_1980(&mut self, rec: Far, out: Far, flag: u16) {
            self.walk_scans.push((k(rec), k(out), flag));
            // real body writes the rect band; the test reads the zero
            // default (rect[1] = 0 ≠ −10000 → the drawn gate passes)
        }
        fn measure_fold_1098_2b8f(&mut self, cell: Far, s: Far, len: u32, out: Far) {
            self.folds.push((k(cell), k(s), len, k(out)));
        }
        fn measure_1098_2d2b(&mut self, _cell: Far, _s: Far, _out: Far, _len: u32, _w: u16) -> u16 {
            0
        }
        fn line_measure_1090_06d7(
            &mut self,
            x: u16,
            y: u16,
            blk: Far,
            c: u16,
            d: u16,
            e: u16,
        ) -> u16 {
            self.measures.push((x, y, k(blk), c, d, e));
            self.ret_measure
        }
        fn caption_1090_0860(
            &mut self,
            _a: Far,
            _b: u16,
            _c: Far,
            _d: u16,
            _e: Far,
            _f: u16,
            _g: u32,
            _h: u16,
            _out: Far,
            _i: u16,
        ) {
        }
        fn render_1030_0a34(
            &mut self,
            _a: u32,
            _b: Far,
            _c: u32,
            _d: u32,
            _e: Far,
            _f: u32,
            _out: Far,
            _g: Far,
        ) {
        }
        fn render_post_1030_1e95(&mut self, _a: u32, _b: u32, _c: Far, _d: Far) {}
        fn slot_init_1090_0000(&mut self, a: Far, out: Far) {
            self.inits.push((k(a), k(out)));
        }
        fn slot_post_1090_003a(&mut self, a: Far) {
            self.posts.push(k(a));
        }
        fn caption_layout_1090_104e(
            &mut self,
            blk: Far,
            w_a: u16,
            w_b: u16,
            w_c: u16,
            w_d: u16,
            d_e: u32,
            w_f: u16,
            w_g: u16,
            w_h: u16,
            w_i: u16,
            d_j: u32,
            byte_k: u16,
            zero: u32,
        ) {
            self.layouts.push((
                k(blk),
                [w_a, w_b, w_c, w_d],
                d_e,
                [w_f, w_g, w_h, w_i],
                d_j,
                byte_k,
                zero,
            ));
        }
        fn cult_handler_1100_05fc(&mut self, handler: Far) {
            self.handlers.push(k(handler));
        }
        fn path_build_1118_009e(&mut self, _src: Far, _dst: Far) {}
        fn open_file(&mut self, _path: Far, _buf: Far, _len: u16) -> u16 {
            0
        }
        fn idle_10b0_0c15(&mut self, _w: u16) {}
        fn idle_10b0_0c3b(&mut self) {}
        fn idle_10b0_0d1a(&mut self) {}
        fn api_vt_1070_000c(&mut self, this: Far) -> u32 {
            self.vt.push(("000c", k(this), 0));
            0xaabb_ccdd
        }
        fn api_vt_1070_0010(&mut self, this: Far) -> u32 {
            self.vt.push(("0010", k(this), 0));
            0x1122_3344
        }
        fn api_vt_1070_0014(&mut self, this: Far, parked: [u16; 17], tail: [u16; 8]) {
            self.vt.push(("0014", k(this), 0));
            self.vt_parked.push((parked, tail));
        }
        fn api_vt_1070_0028(&mut self, this: Far) {
            self.vt.push(("0028", k(this), 0));
        }
        fn api_vt_1070_0010_arg(&mut self, this: Far, arg: u32) {
            self.vt.push(("0010arg", k(this), arg));
        }
        fn local_1100_0c27(&mut self, this: Far, out: Far) {
            self.c27s.push((k(this), k(out)));
            // block bytes pre-planted by the test (real body writes 8 bytes)
        }
        fn show_window_42(&mut self, _hwnd: u16, _cmd: u16) {}
        fn destroy_window_53(&mut self, _hwnd: u16) {}
        fn delete_object_69(&mut self, _handle: u16) {}
        fn popup_defer_1080_05e7(&mut self, _rec: Far) {}
        fn sysmenu_10e0_0bd2(&mut self) {}
    }

    // ---- 1058 flush gates (asm 0x0000-0x0055) ----
    #[test]
    fn unlock_1058_gates() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        m.set_b(dg(0x1312), 1);
        FUN_1058_0000(&mut h, &mut m);
        assert_eq!(m.b(dg(0x1312)), 0); // asm 0x0018
        assert_eq!(m.b(dg(0x1313)), 1); // asm 0x0022
        assert_eq!(h.engine_f6, 1); // asm 0x001d
        // 0000 cleared the gate cell — 002b gates on the same cell (asm
        // 0x003c cmp [0x1312]); re-arm it to exercise the 002b branch
        m.set_b(dg(0x1312), 1);
        FUN_1058_002b(&mut h, &mut m);
        assert_eq!(m.b(dg(0x1312)), 0); // asm 0x0048
        assert_eq!(m.b(dg(0x1313)), 0); // asm 0x004d
        assert_eq!(h.engine_127, 1); // asm 0x0043
        // unset cell → no calls
        FUN_1058_0000(&mut h, &mut m);
        FUN_1058_002b(&mut h, &mut m);
        assert_eq!(h.engine_f6, 1);
        assert_eq!(h.engine_127, 1);
    }

    // ---- 1060 67a1 (asm 0x67a1-0x67dc) ----
    #[test]
    fn unlock_1060_67a1_clear() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let rec = f(0x3000);
        m.set_w(rec.disp(4), 0x1234);
        m.set_b(rec.disp(0x7e), 9);
        FUN_1060_67a1(&mut h, &mut m, rec, 7, 8);
        assert_eq!(h.wave_clears, vec![(0x1234, 7, 8)]); // asm 0x67bc-0x67cf
        assert_eq!(m.b(rec.disp(0x7e)), 0); // asm 0x67d1-0x67d8
        h.wave_clears.clear();
        m.set_w(rec.disp(4), 0xffff);
        FUN_1060_67a1(&mut h, &mut m, rec, 7, 8);
        assert!(h.wave_clears.is_empty()); // asm 0x67ba: je skips the clear
        assert_eq!(m.b(rec.disp(0x7e)), 0);
    }

    // ---- 1060 67dd (asm 0x67dd-0x68eb) ----
    #[test]
    fn unlock_1060_67dd_pump() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let rec = f(0x3010);
        m.set_w(rec, 0x4000); // sub far = 0x3000:0x4000
        m.set_w(rec.disp(2), 0x3000);
        m.set_w(rec.disp(4), 0x1234);
        m.set_d(rec.disp(0x17), 50);
        m.set_d(rec.disp(0xf), 10);
        let sub = Far {
            off: 0x4000,
            seg: 0x3000,
        };
        m.set_d(sub.disp(0x21), 100);
        FUN_1060_67dd(&mut h, &mut m, rec, 50);
        // by-value rect = [sub->0x21, span] = [100, 0, 40, 0] (asm 0x6881-0x68b1)
        assert_eq!(h.sprite_gets, vec![([100, 0, 40, 0], 0x1234)]);
        // sub->0x21 (100) > pos (50) → re-run 67a1 with the pair at ss:bp-0x1a
        assert_eq!(
            h.wave_clears,
            vec![(0x1234, (-0x1a_i16) as u16, UT_STACK_SEG)]
        );
        assert_eq!(m.b(rec.disp(0x7e)), 0);
        // equal position → early exit, no calls
        h.sprite_gets.clear();
        h.wave_clears.clear();
        FUN_1060_67dd(&mut h, &mut m, rec, 100);
        assert!(h.sprite_gets.is_empty() && h.wave_clears.is_empty());
    }

    // ---- 1068 141c ring walk (asm 0x141c-0x14b9) ----
    #[test]
    fn unlock_1068_141c_ring() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let a = f(0x5000);
        let b = f(0x5100);
        let c = f(0x5200);
        m.set_w(a.disp(8), b.off);
        m.set_w(a.disp(0xa), b.seg); // A.next = B
        m.set_d(b.disp(0x25), 10); // B->0x25 = 10
        m.set_w(b.disp(0x14), c.off);
        m.set_w(b.disp(0x16), c.seg); // *(B+0x14) = C
        m.set_d(c.disp(0x21), 3); // C->0x21 = 3
        m.set_w(c.disp(0x10), a.off);
        m.set_w(c.disp(0x12), a.seg); // C.next = A (ring close)
        assert_eq!(FUN_1068_141c(&mut h, &mut m, a), 13);
        // 0 + B->0x25(10) + C->0x21(3): asm 0x1444-0x1460 + 0x148b-0x14ab
    }

    // ---- 1068 15f6 (asm 0x15f6-0x17b7) ----
    #[test]
    fn unlock_1068_15f6_leaf_out() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let rec = f(0x5300);
        let out = f(0x5400);
        m.set_w(rec.disp(0x16), 0);
        m.set_w(rec.disp(0x14), 0); // leaf
        m.set_d(rec.disp(0x21), 100); // > pos → skip the drawn gate
        m.set_w(rec.disp(0xe), 0);
        m.set_w(rec.disp(0xc), 0); // dur far null → 0xd30 seam
        let r = f(0x5600);
        h.seam_far = r; // both 0xd30 and 0xbad answer r
        m.set_d(r.disp(0x25), 40);
        let ret = FUN_1068_15f6(&mut h, &mut m, rec, 50, out);
        assert_eq!(key(ret), key(rec)); // asm 0x1711-0x1716
        assert_eq!(m.d(out), 90); // 0x25(40) + pos(50), asm 0x1706
        assert_eq!(h.item_durs, vec![k(rec)]); // asm 0x16dc
        assert_eq!(h.body_recs, vec![k(rec)]); // asm 0x16ed
        assert!(h.item_rects.is_empty());
    }

    #[test]
    fn unlock_1068_15f6_leaf_gates() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let rec = f(0x5310);
        let out = f(0x5410);
        m.set_w(rec.disp(0x16), 0);
        m.set_w(rec.disp(0x14), 0);
        m.set_d(rec.disp(0x21), 10); // <= pos → drawn gate runs
        m.set_w(rec.disp(0x12), 0);
        m.set_w(rec.disp(0x10), 0); // content far null → 0xc92 seam
        h.seam_far = Far::NULL; // no content → rect block
        let ret = FUN_1068_15f6(&mut h, &mut m, rec, 50, out);
        // With an inert walk_scan seam the rect band keeps the body's
        // −10000 sentinels (asm 0x164e-0x1672), so rect[1] == sentinel →
        // asm 0x168f `je 0x16b6` skips the return-0:0 arm and falls
        // through to the tail: ret = rec, *out = pos (asm 0x16b6-0x171d).
        // (The return-0:0 arm, asm 0x16ab-0x16b5, needs a live walk_scan
        // write-back; it is exercised once the seam is wired.)
        assert_eq!(key(ret), key(rec));
        assert_eq!(m.d(out), 50);
        assert_eq!(
            h.walk_scans,
            vec![(k(rec), k(ut_st(6, -0x26)), 1)] // asm 0x167a-0x168c
        );
        assert_eq!(h.item_rects, vec![k(rec)]); // asm 0x1644
        // content far non-null → drawn gate skipped entirely (asm 0x164a)
        let rec2 = f(0x5311);
        m.set_w(rec2.disp(0x16), 0);
        m.set_w(rec2.disp(0x14), 0);
        m.set_d(rec2.disp(0x21), 10);
        m.set_w(rec2.disp(0x12), 0x55);
        m.set_w(rec2.disp(0x10), 0x66); // content far 0x3000:0x6655
        h.seam_far = Far::NULL; // (0xc92 not consulted — +0x10 set)
        let ret = FUN_1068_15f6(&mut h, &mut m, rec2, 50, out);
        assert_eq!(key(ret), key(rec2)); // → leaf tail
        assert_eq!(m.d(out), 50); // dur far null → base 0 + pos
        assert!(h.walk_scans.len() == 1); // no second rect pass
    }

    #[test]
    fn unlock_1068_15f6_interior() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let rec = f(0x5320);
        let n1 = f(0x5350);
        let n2 = f(0x5360);
        let out = f(0x5420);
        m.set_w(rec.disp(0x16), n1.seg);
        m.set_w(rec.disp(0x14), n1.off); // interior: first = N1
        m.set_d(rec.disp(0x25), 7); // sum seed (asm 0x172a-0x1735)
        m.set_d(n1.disp(0x21), 30); // 30+7 <= 50 → descend
        m.set_w(n1.disp(0x12), n2.seg);
        m.set_w(n1.disp(0x10), n2.off); // content+next = N2
        m.set_d(n2.disp(0x21), 100); // 100+37 > 50 → break
        m.set_w(n2.disp(0x16), 0);
        m.set_w(n2.disp(0x14), 0); // N2 leaf
        m.set_d(n2.disp(0x21), 200); // 200 > 13 → jg 0x16b6
        m.set_w(n2.disp(0xe), 0);
        m.set_w(n2.disp(0xc), 0);
        let d = f(0x5500);
        h.seam_far = d;
        m.set_d(d.disp(0x25), 5);
        let ret = FUN_1068_15f6(&mut h, &mut m, rec, 50, out);
        assert_eq!(key(ret), key(n2)); // recursion returns the child pair
        assert_eq!(m.d(out), 18); // 5 + (50 − 7 − 30), asm 0x1794-0x17b0
    }

    // ---- 1070 thunks (byte-identical segment) ----
    #[test]
    fn unlock_1070_thunks() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let this = f(1);
        assert_eq!(FUN_1070_099e(&mut h, &mut m, this), 0xaabb_ccdd);
        assert_eq!(h.vt, vec![("000c", k(this), 0)]); // slot +0xc
        FUN_1070_09d6(&mut h, &mut m, this);
        assert_eq!(h.vt.last().unwrap().0, "0010"); // slot +0x10
        let band = [7u16; 17];
        let tail = [9u16; 8];
        FUN_1070_0a0e(&mut h, &mut m, this, band, tail);
        assert_eq!(h.vt.last().unwrap().0, "0014"); // slot +0x14
        assert_eq!(h.vt_parked.len(), 1);
        assert_eq!(h.vt_parked[0].0, band);
        assert_eq!(h.vt_parked[0].1, tail);
        FUN_1070_0b21(&mut h, &mut m, this);
        assert_eq!(h.vt.last().unwrap().0, "0028"); // slot +0x28
        // null guard (asm 0x0c9b-0x0ca1)
        FUN_1070_0c8a(&mut h, &mut m, Far::NULL, 0xdead_beef);
        assert_eq!(h.vt.len(), 4);
        FUN_1070_0c8a(&mut h, &mut m, f(2), 0xdead_beef);
        assert_eq!(
            h.vt.last(),
            Some(&("0010arg", k(f(2)), 0xdead_beef_u32))
        );
    }

    // ---- 1078 0320 fill (asm 0x0320-0x036c) ----
    #[test]
    fn unlock_1078_0320_fill() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let base = Far {
            off: 0x1000,
            seg: 0x3000,
        };
        FUN_1078_0320(&mut h, &mut m, base);
        assert_eq!(m.d(base), 0xffff_ffff); // asm 0x034f/0x0355 (not 0x2e6/0x1078)
        assert_eq!(m.d(base.disp(0x5c0)), 0xffff_ffff); // last dword
        assert_eq!(m.b(base.disp(0x5c4)), 0); // 0x5c4 bound exact
        assert_eq!(m.b(base.disp(4)), 0xff); // every byte covered
    }

    // ---- 1090 0622 folds (asm 0x0622-0x06d6) ----
    #[test]
    fn unlock_1090_0622_folds() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let cell = f(0x6000);
        let s = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let out = f(0x6100);
        m.set_w(cell.disp(0x16), 3);
        for (i, b) in b"AB\xfaCD\r".iter().enumerate() {
            m.set_b(s.disp(i as u16), *b);
        }
        FUN_1090_0622(&mut h, &mut m, cell, s, 6, out);
        // folds at the 0xfa break (prefix len 2) and the trimmed tail
        // (len 6−3=3, trailing CR dropped → 2) — asm 0x0649-0x0668/0x06ad
        assert_eq!(
            h.folds,
            vec![
                (k(cell), k(s), 2, k(out)),
                (k(cell), k(Far { off: 0x2003, seg: 0x3000 }), 2, k(out)),
            ]
        );
        // *out (0 from the recording mock) + di = cell->0x16 (3), asm 0x06cb
        assert_eq!(m.w(out), 3);
    }

    // ---- 1090 0767 paths (asm 0x0767-0x085f) ----
    #[test]
    fn unlock_1090_0767_paths() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let rec = f(0x6200);
        m.set_b(rec.disp(0x18), 2); // bit1 → staged-record path
        for (i, b) in [1u8, 2, 3, 4, 5, 6].iter().enumerate() {
            m.set_b(rec.disp(i as u16), *b);
        }
        for (i, b) in [10u8, 20, 30, 40, 50, 60].iter().enumerate() {
            m.set_b(rec.disp(6 + i as u16), *b);
        }
        // window words all 0 → the single (x,y) cell is skipped
        let blk = ut_st(3, -0x26);
        h.ret_measure = 42;
        let r = FUN_1090_0767(&mut h, &mut m, 9, 7, rec, 1, 2, 3);
        assert_eq!(r, 42); // asm 0x0851-0x0854
        assert_eq!(h.measures, vec![(9, 7, k(blk), 1, 2, 3)]); // asm 0x0823-0x084e
        assert_eq!(m.w(blk.disp(0x18)) & 0x10, 0x10); // asm 0x07b1
        for i in 0..6u16 {
            assert_eq!(m.b(blk.disp(i)), (i + 1) as u8); // asm 0x0810 restore
        }
        // no-flag path measures against rec directly (asm 0x0835-0x084f)
        let rec2 = f(0x6210);
        h.measures.clear();
        FUN_1090_0767(&mut h, &mut m, 9, 7, rec2, 1, 2, 3);
        assert_eq!(h.measures, vec![(9, 7, k(rec2), 1, 2, 3)]);
    }

    // ---- 1090 0fd9/101b (asm 0x0fd9-0x104c) ----
    #[test]
    fn unlock_1090_0fd9_101b() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let p = f(0x6300);
        FUN_1090_0fd9(&mut h, &mut m, p);
        for i in 0..5u16 {
            assert_eq!(m.d(p.disp(i * 4)), 0xffff_8001);
        }
        assert_eq!(m.d(p.disp(0x14)), 0); // untouched beyond the fifth
        let base = f(0x6400);
        FUN_1090_101b(&mut h, &mut m, base, 0x77);
        for i in 0..5u16 {
            assert_eq!(m.d(base.disp(i * 4)), 0xffff_8001);
            assert_eq!(m.d(base.disp(0x14 + i * 4)), 0xffff_8001); // asm 0x103c
        }
    }

    // ---- 1090 1853 restart (asm 0x1853-0x18c1) ----
    #[test]
    fn unlock_1090_1853_restart() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let this = f(0x6500);
        let out = ut_st(4, -8);
        let blk = ut_st(4, -0x48);
        FUN_1090_1853(
            &mut h, &mut m, this, 1, 2, 3, 4, 0x5555_aaaa, 6, 7, 8, 9, 0x6666_bbbb, 0xcc,
        );
        assert_eq!(h.inits, vec![(k(this), k(out))]); // asm 0x1865-0x1874
        assert_eq!(
            h.layouts,
            vec![(
                k(blk),
                [1, 2, 3, 4],
                0x5555_aaaa,
                [6, 7, 8, 9],
                0x6666_bbbb,
                0xcc,
                0
            )] // asm 0x187c-0x18ae (forwarded band + zero dword)
        );
        assert_eq!(m.w(blk), 2); // asm 0x1877-0x187b
        assert_eq!(h.posts, vec![k(out)]); // asm 0x18af-0x18b9
    }

    // ---- 1100 0649 cult tag (asm 0x0649-0x0677) ----
    #[test]
    fn unlock_1100_0649_cult() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        h.tag_ret = f(0x9999);
        FUN_1100_0649(&mut h, &mut m, 7);
        assert_eq!(h.tags, vec![(0x7475_6c63, 7)]); // asm 0x065d: push 0x74756c63
        assert_eq!(h.handlers, vec![k(f(0x9999))]); // asm 0x066b-0x0673
    }

    // ---- 1100 092d 'TEXT' fetch (asm 092d-0a2f, the +0x4c8 entry) ----
    /// Node = 0x3000:0x4000, its payload far = 0x3000:0x5000 holding
    /// "HI!"; len scripted 7, size 4 → cap = min(7, 3) = 3 → dest =
    /// "HI!" + NUL; then unlock + free on the node far, in that order.
    #[test]
    fn text_fetch_092d_caps_at_size_minus_one() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let node = f(0x4000);
        h.res_rv = node;
        h.rope_len_rv = 7;
        m.set_w(node, 0x5000); // *(node) = payload far (off, seg)
        m.set_w(node.disp(2), 0x3000);
        for (i, c) in b"HI!".iter().enumerate() {
            m.set_b(f(0x5000).disp(i as u16), *c);
        }
        let dest = f(0x0100);
        FUN_1100_092d(&mut h, &mut m, 0x2a, dest, 4);
        assert_eq!(h.fetches, vec![(LIT_TEXT, 0x2a)]); // asm 0x0970-0x0978
        let got: Vec<u8> = (0..4).map(|i| m.b(dest.disp(i))).collect();
        assert_eq!(got, b"HI!\0"); // cap 3 + dest[3] = 0 (asm 0x09dc-0x09fd)
        assert_eq!(h.rope_unlocks, vec![(0x3000, 0x4000)]); // asm 0x0a07
        assert_eq!(h.rope_frees, vec![(0x3000, 0x4000)]); // asm 0x0a15, AFTER the unlock
    }

    /// asm 0x0985-0x098a → 0x0a21: a nil node (res_fetch NULL) writes
    /// dest[0] = 0 and never reaches the len/lock/unlock/free chain.
    #[test]
    fn text_fetch_092d_nil_node_empties_dest() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let dest = f(0x0100);
        FUN_1100_092d(&mut h, &mut m, 0x2a, dest, 8);
        assert_eq!(m.b(dest), 0);
        assert!(h.rope_unlocks.is_empty() && h.rope_frees.is_empty());
    }

    // ---- 1100 0b11 'STR#' fetch (asm 0acb-0b53, the +0x4cc entry) ----
    /// List at 0x2000:0x5200: count 3, strings `[3]ABC [2]DE [4]FGHI`.
    /// index 2 → one (3+1) stride → cursor at `[2]DE`; 0d2e copies the
    /// length byte + chars into the scratch; 0206 (quotes=1) translates
    /// the chars through the CP table; 0e81 caps at 0x100 and lands
    /// "de\0" in buf (the test CP law maps c → c−0x80).
    #[test]
    fn str_fetch_0b11_walks_the_list_and_converts() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        for c in 0u16..0x100 {
            m.set_b(dg(0x1f08 + c), (c.wrapping_sub(0x80) & 0xff) as u8);
        }
        let node = f(0x4000);
        h.res_rv = node;
        let list = f(0x5200);
        m.set_w(node, 0x5200); // *(node) = the list far
        m.set_w(node.disp(2), 0x3000);
        m.set_w(list, 3); // count
        // exact layout: s1 at list+2 = [03 41 42 43], s2 at list+6 =
        // [02 44 45], s3 at list+9 = [04 46 47 48 49]
        let raw: &[u8] = b"\x03ABC\x02DE\x04FGHI";
        for (i, b) in raw.iter().enumerate() {
            m.set_b(list.disp(2 + i as u16), *b);
        }
        let buf = f(0x0200);
        FUN_1100_0b11(&mut h, &mut m, 0x33, 2, buf, 0x100);
        assert_eq!(h.fetches, vec![(LIT_STR_HASH, 0x33)]); // asm 0x0add-0x0ae6
        let got: Vec<u8> = (0..3).map(|i| m.b(buf.disp(i))).collect();
        // 'D' 0x44 → 0xc4, 'E' 0x45 → 0xc5 through the planted CP table
        assert_eq!(got, vec![0xc4, 0xc5, 0]);
        // the scratch keeps the length-prefixed copy 0d2e made (asm
        // 0x0a99) BEFORE 0206 translated the chars in place
        let scratch = ut_st(2, -0x102);
        assert_eq!((m.b(scratch), m.b(scratch.disp(1))), (2, 0xc4));
    }

    /// asm 0x0a6d/0x0a72 → 0x0abc: index 0 (and index count+1 = 4)
    /// leaves the scratch empty, so 0e81 NULs buf[0] — the census loop's
    /// stop mark (main16_raw.c:14644 counts until the empty fetch).
    #[test]
    fn str_fetch_0b11_out_of_range_index_empties_buf() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let node = f(0x4000);
        h.res_rv = node;
        let list = f(0x5200);
        m.set_w(node, 0x5200);
        m.set_w(node.disp(2), 0x3000);
        m.set_w(list, 3);
        let raw: &[u8] = b"\x03ABC\x02DE\x04FGHI";
        for (i, b) in raw.iter().enumerate() {
            m.set_b(list.disp(2 + i as u16), *b);
        }
        let buf = f(0x0200);
        FUN_1100_0b11(&mut h, &mut m, 0x33, 4, buf, 0x100);
        assert_eq!(m.b(buf), 0);
    }

    /// The 10c0 pair directly: 0d2e copies the length byte + chars
    /// (asm 0x0d44-0x0d5b, `*src + 1` through 1120:103c); 0e81 caps the
    /// Pascal src at cap-1 (asm 0x0ea1 signed word jge), converts and
    /// NULs (0x0ec9).
    #[test]
    fn seg_10c0_string_pair_laws() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let src = f(0x30);
        let dst = f(0x40);
        m.set_b(src, 3);
        m.set_b(src.disp(1), b'a');
        m.set_b(src.disp(2), b'b');
        m.set_b(src.disp(3), b'c');
        FUN_10c0_0d2e(&mut h, &mut m, dst, src);
        let got: Vec<u8> = (0..4).map(|i| m.b(dst.disp(i))).collect();
        assert_eq!(got, b"\x03abc"); // length byte rides along
        let buf = f(0x50);
        FUN_10c0_0e81(&mut h, &mut m, src, buf, 3);
        let got: Vec<u8> = (0..3).map(|i| m.b(buf.disp(i))).collect();
        assert_eq!(got, b"ab\0"); // len = min(3, 3-1) = 2 + NUL
        FUN_10c0_0e81(&mut h, &mut m, src, buf, 9);
        let got: Vec<u8> = (0..4).map(|i| m.b(buf.disp(i))).collect();
        assert_eq!(got, b"abc\0"); // len = min(3, 8) = 3 + NUL
    }

    // ---- 1100 0b54 halves (asm 0x0b54-0x0bcb) ----
    #[test]
    fn unlock_1100_0b54_halves() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let a = f(0x6600);
        let b = f(0x6700);
        for (i, v) in [1u16, 2, 3, 4].iter().enumerate() {
            m.set_w(a.disp(i as u16 * 2), *v);
            m.set_w(b.disp(i as u16 * 2), *v);
        }
        let ret = FUN_1100_0b54(&mut h, &mut m, a, b);
        // t1 = (4+2) − (4−2) = 4 → half 2; t2 = (3+1) − (3−1) = 2 → half 1
        assert_eq!(ret, 0x0002_0001); // dx:ax = (h1, h2), asm 0x0bbc-0x0bc6
    }

    // ---- 1100 0bcc intersect (asm 0x0bcc-0x0c26) ----
    #[test]
    fn unlock_1100_0bcc_intersect() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let rect = ut_st(1, -0xa);
        let clip = ut_st(1, -0x12);
        let isect = ut_st(1, -0x1a);
        // 1098:04fb's clip rect, pre-planted where clip_get would write
        for (i, w) in [10u16, 20, 30, 40].iter().enumerate() {
            m.set_w(clip.disp(i as u16 * 2), *w);
        }
        let ret = FUN_1100_0bcc(&mut h, &mut m, 100, 50, 5);
        assert_eq!(ret, 1); // rects_intersect AL observable
        assert_eq!(
            h.intersects,
            vec![(k(isect), k(clip), k(rect))] // asm 0x0c09-0x0c1f (a, b, dst)
        );
        assert_eq!(m.w(rect), 81); // 100 + 0xffed (−19), asm 0x0bed
        assert_eq!(m.w(rect.disp(2)), 50); // asm 0x0be4
        assert_eq!(m.w(rect.disp(4)), 100); // asm 0x0bde
        assert_eq!(m.w(rect.disp(6)), 55); // 50 + 5, asm 0x0bf3
    }

    // ---- 1100 0c50 add-scroll-region (asm 0x0c50-0x0d1b) ----
    #[test]
    fn unlock_1100_0c50_fast() {
        let mut h = UtMock::new();
        let mut m = FarMem::default();
        let this = f(0x6800);
        // 10c0:09c3's out blocks, pre-planted: dword len 8 at bp-0xe,
        // pos dword 0x100 at bp-0xa, extent words 0x110/0x108 at bp-6/bp-4
        m.set_d(ut_st(2, -0xe), 8);
        m.set_d(ut_st(2, -0xa), 0x100);
        m.set_w(ut_st(2, -6), 0x110);
        m.set_w(ut_st(2, -4), 0x108);
        let ret = FUN_1100_0c50(&mut h, &mut m, this, 5, 1);
        assert_eq!(ret, 1); // asm 0x0d08
        assert_eq!(
            h.metrics,
            vec![(k(ut_st(2, -0xe)), 8, k(ut_st(2, -0xa)), 5, k(dg(0x32fc)))]
        );
        // fast delta: si = [bp-4] − [bp-8] = 0x108; 0bcc(0x108, 0x100, 0)
        assert_eq!(h.intersects.len(), 1);
        assert_eq!(h.dirty_adds, vec![(k(this), 0x100, 0)]); // asm 0x0cc7-0x0cda
        // end tick: lo = [bp-6]−[bp-0xa] = 0x10; hi = [bp-4]−[bp-8] = 0x108
        assert_eq!(h.dirty_ends, vec![(k(this), 0x0108_0010, 0)]); // asm 0x0cea-0xd06
    }

    #[test]
    fn unlock_1100_0c50_slow_and_fail() {
        let mut h = UtMock::new();
        let this = f(0x6810);
        // slow path: on=0 → 0xc27 local + no end tick; the 0xc27 block
        // (words 30/10 at bp-0x12/bp-0x16) and the metric blocks pre-planted
        let mut m = FarMem::default();
        m.set_d(ut_st(2, -0xe), 8);
        m.set_d(ut_st(2, -0xa), 0x100);
        m.set_w(ut_st(2, -6), 0x110);
        m.set_w(ut_st(2, -4), 0x108);
        m.set_w(ut_st(2, -0x12), 30);
        m.set_w(ut_st(2, -0x16), 10);
        let ret = FUN_1100_0c50(&mut h, &mut m, this, 3, 0);
        assert_eq!(ret, 1);
        assert_eq!(h.c27s, vec![(k(this), k(ut_st(2, -0x18)))]); // asm 0x0c97
        assert_eq!(h.dirty_adds, vec![(k(this), 0x100, 0)]);
        assert!(h.dirty_ends.is_empty()); // asm 0x0cdd gate off
        assert_eq!(h.metrics[0].3, 3);
        // fail path: metric ax ≠ 0 → al=0 with no further calls
        h.metric_ax = 7;
        h.dirty_adds.clear();
        h.intersects.clear();
        let ret = FUN_1100_0c50(&mut h, &mut m, this, 3, 0);
        assert_eq!(ret, 0); // asm 0x0d12
        assert!(h.dirty_adds.is_empty() && h.intersects.is_empty());
    }
}

// TAILS_UNLOCK_APPEND_MARKER// TAILS_UNLOCK_APPEND_MARKER

// ---------------------------------------------------------------------------
// seg-1108 window band: FUN_1108_0bbd (asm `0x0bbd-0x1f38`, 0x137c bytes;
// NOT in the decomp render) — the sDlogCreate window builder + thing-list
// loader. Raw-asm port; every external is reloc-resolved via
// tools/ne_relocs.py seg_relocs_borland (operand_off = call start + 1).
// Jump table: `jmp word ptr cs:[bx+0x1f09]`, bx = 2*(op−3), op =
// [node+0x0e]; the 24 word entries at 0x1f09 (raw bytes decode to
// 0x1307, 0x1d26×9, 0x130a, 0x153d, 0x167b, 0x17b9, 0x17bc, 0x17bf,
// 0x1810, 0x194d, 0x1a79, 0x1a7c, 0x1a7f, 0x1bb1, 0x1d22, 0x1d24,
// 0x1122 — no-ops are direct/stub jumps to the loop tail 0x1d26).
// DGROUP strings (raw bytes): 0x330a "blt db window class", 0x334a
// "Arial", 0x3350 "STATIC", 0x3357 "", 0x3358 "Unable to allocate memory
// (sDlogCreate)", 0x3380 "POPUP", 0x3386/0x338d/0x33a2/0x33b2/0x33bf
// "BUTTON", 0x33a9 "CHECKBOX", 0x33b9 "RADIO", 0x33c6/0x33ce "LISTBOX",
// 0x33d6/0x33df "COMBOBOX", 0x33e8 "TEXT", 0x33ed "STATIC",
// 0x33f4/0x33f9 "EDIT", 0x33fe "Dialog timer not set", 0x3413 "DLOG";
// the op-0x0c type-bit table = the DGROUP byte at 0x4a73+type (bit 1).
// The WNDCLASS lpfnWndProc 0xffff:0xffff literal and the op-0x1a far
// literal are load-time relocs: 1108:020c and 10c0:0000 (operands
// 0x0bfa/0x0c00 and 0x1241/0x1244).
// SS_FRAME slots (0x10000 − bp-disp, the house law): [bp-0xa8] WNDCLASS
// → 0xff58, [bp-0x8e] 0x32-byte template → 0xff72, [bp-0x7c] LOGFONT →
// 0xff84, [bp-0x5c] MSG → 0xffa4, [bp-0x3a] op-0x1a rect → 0xffc6,
// [bp-0x26] origin dword → 0xffda, [bp-0x2e] work rect → 0xffd2,
// [bp-0x22] measure block → 0xffde, [bp-0xf2] staged buffer → 0xff0e.
// DEAD BLOCK (verified unreachable — 0x1de5/0x1e48/0x1e70 all jmp 0x1ebb
// and nothing enters 0x1e72): 0x1e72-0x1eba, 0x49 bytes — a second
// USER!13 atom fetch, `lcall 10e0:0bd2`, rec+0x24=4, rec+0x22=0x63 and
// the cite 1080:05af spec-set (pushes [rec+0x24],[rec+0x22],rec far;
// add sp,8). Omitted from the port; cited here so the census stays
// complete. THE REMAIN block above (line ~1168) predates this slice.
// ---------------------------------------------------------------------------

/// ss:[bp-0xa8] — the WNDCLASS template.
const BBD_WNDCLASS: Far = Far { off: 0xff58, seg: SS_FRAME };
/// ss:[bp-0x8e] — the 0x32-byte dialog template (memset + inits).
const BBD_TPL: Far = Far { off: 0xff72, seg: SS_FRAME };
/// ss:[bp-0x7c] — the LOGFONT ("Arial").
const BBD_LOGFONT: Far = Far { off: 0xff84, seg: SS_FRAME };
/// ss:[bp-0x5c] — the pump MSG buffer.
const BBD_MSG: Far = Far { off: 0xffa4, seg: SS_FRAME };
/// ss:[bp-0x3a] — the op-0x1a rect block (y, x, y+h, x+w).
const BBD_RECT: Far = Far { off: 0xffc6, seg: SS_FRAME };
/// ss:[bp-0x26] — the origin dword copied from [0x3320].
const BBD_ORIGIN: Far = Far { off: 0xffda, seg: SS_FRAME };
/// ss:[bp-0x2e] — the 4-word work rect (USER!32 out).
const BBD_WORKRECT: Far = Far { off: 0xffd2, seg: SS_FRAME };
/// ss:[bp-0x22] — the 4-word measure block (0xb46 out).
const BBD_MEASURE: Far = Far { off: 0xffde, seg: SS_FRAME };
/// ss:[bp-0xf2] — the 0x5c-byte staged buffer (0x1600/0x14f8).
const BBD_BUF: Far = Far { off: 0xff0e, seg: SS_FRAME };

/// The common ctl-create tail (asm 0x1478-0x153a and the per-case
/// copies 0x159b+/0x16d9+/0x1881+/0x19ad+/0x1af3+/0x1c65+): staged text
/// = [`FUN_1108_009e`](FUN_1108_009e)(count=[node+0x26], src=node+0x28)
/// unless `text` is pre-supplied (op-0x12/0x13 push a NULL dword text);
/// USER!41 CreateWindow(class, text, style, x=[rec16+0xe]−m0,
/// y=[rec16+0x10]−m1, w=[rec16+0x12]+m2, h=[rec16+0x14]+m3,
/// parent=[holder], id=[node+0xa], hinst=[0x341c], 0) with m0..m3 = the
/// ss:[bp-0x22] measure words; store ax at [rec16]; WM_SETFONT
/// (0x30, [0x331e], 0) on success; caller does any extra SendMessage
/// and the ShowWindow(5).
#[allow(clippy::too_many_arguments)]
fn bbd_ctl_create(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    class: Far,
    text: Option<Far>,
    node: Far,
    rec16: Far,
    style: u32,
    holder: Far,
) -> u16 {
    let text = match text {
        Some(t) => t,
        None => FUN_1108_009e(h, m, m.w(node.disp(0x26)), node.disp(0x28)),
    };
    let ctl = h.create_window_user_41(
        class,
        text,
        style,
        m.w(rec16.disp(0xe)).wrapping_sub(m.w(BBD_MEASURE)),
        m.w(rec16.disp(0x10)).wrapping_sub(m.w(BBD_MEASURE.disp(2))),
        m.w(rec16.disp(0x12)).wrapping_add(m.w(BBD_MEASURE.disp(4))),
        m.w(rec16.disp(0x14)).wrapping_add(m.w(BBD_MEASURE.disp(6))),
        m.w(holder),
        m.w(node.disp(0xa)),
        m.w(dg(0x341c)),
        0,
    );
    m.set_w(rec16, ctl);
    if ctl != 0 {
        // asm 0x150e/0x162d/0x177e/0x190f/0x1a2f/0x1b8c/0x1d01
        h.send_message_user_111(ctl, 0x30, m.w(dg(0x331e)), 0);
    }
    ctl
}

/// `FUN_1108_0bbd(rec) -> al` (asm `0x0bbd-0x1f38`): the sDlogCreate
/// window builder + thing-list loader. Registers "blt db window class"
/// once ([0x3308]), builds the Arial font ([0x331e]), derives the
/// dialog rect into the holder block (*(rec+8) — +0 client hwnd, +2
/// frame hwnd, +0xe.. the rect words, +0x1c/+0x1e frame metrics),
/// creates the STATIC frame (parent = the cached 10a0:1241 "Mac
/// Window"), then the client via the 34-byte CreateWindowEx USER!452
/// (exstyle 1, class "blt db window class", title = staged [grp+0x16 @
/// grp+0x18]), stores rec via USER!136 SetWindowLong(client, 0, rec),
/// then walks the thing list at [rec+0x10] (count = [[rec+0xc]]+4,
/// stride = [node]+2) allocating a 0x16-byte ctl rec per node
/// (10a8:060b; FatalAppExit KERNEL!137 on null, asm falls through) and
/// dispatching [node+0x0e] through the 0x1f09 jump table. Returns al.
#[allow(unused_assignments)] // [bp-0x12] client is zeroed at entry exactly as the
// binary does (asm 0x0bd1-0x0bdd); it is reassigned before any read
pub fn FUN_1108_0bbd(h: &mut dyn Hh16TailsHost, m: &mut FarMem, rec: Far) -> u8 {
    h.stack_check_1000_41cb(0xf0); // asm 0x0bc7-0x0bca (mov ax,0xf0)
    // asm 0x0bd1-0x0bdd: si = 0 (the group anchor); [bp-0x12] = 0 (the
    // client hwnd); [bp-0x14] = 0 (the default-focus hwnd); [bp-0x19] =
    // 0 (the result flag); [bp-0x1a] = bool (dead — written 0x0cd6,
    // never read)
    let mut si: u16 = 0;
    let mut client: u16 = 0;
    let mut focus: u16 = 0;
    let mut flag: u8 = 0;
    // asm 0x0be1-0x0be5: origin = dword [0x3320] → ss:[bp-0x26]
    m.set_d(BBD_ORIGIN, m.d(dg(0x3320)));

    // ---- the class frame (asm 0x0be9-0x0c5d) ----
    if m.w(dg(0x3308)) == 0 {
        // WNDCLASS at ss:[bp-0xa8]; the lpfnWndProc words carry the
        // 0xffff:0xffff literals — load-patched to 1108:020c (reloc
        // operands 0x0bfa/0x0c00).
        let wc = BBD_WNDCLASS;
        m.set_w(wc, 8); // 0x0bf0: style = CS_DBLCLKS
        m.set_w(wc.disp(2), 0x020c); // 0x0bfc (patched offset)
        m.set_w(wc.disp(4), 0x1108); // 0x0bf6 (patched segment)
        m.set_w(wc.disp(6), 0); // 0x0c02: cbClsExtra
        m.set_w(wc.disp(8), 4); // 0x0bf0-band: cbWndExtra = 4
        m.set_w(wc.disp(0xa), m.w(dg(0x341c))); // 0x0c0e: hInstance
        m.set_w(wc.disp(0xc), 0); // 0x0c15: hIcon
        // 0x0c1b-0x0c28: LoadCursor(0, 0x7f00) — dword id push
        let cursor = h.load_cursor_user_173(0, 0x7f00);
        m.set_w(wc.disp(0xe), cursor);
        m.set_w(wc.disp(0x10), 6); // 0x0c2c: hbrBackground = 6
        m.set_d(wc.disp(0x12), 0); // 0x0c32: lpszMenuName 0:0
        m.set_w(wc.disp(0x16), 0x330a); // 0x0c3f: class name offset
        m.set_w(wc.disp(0x18), DGROUP_SEG); // 0x0c3b: class name seg
        // 0x0c45-0x0c50: RegisterClass → [0x3308]
        let atom = h.register_class_user_57(wc);
        m.set_w(dg(0x3308), atom);
        // 0x0c53: the Mac-Window fetch — ax dead here (kept for order)
        let _ = h.mac_window_10a0_1241();
    }
    if m.w(dg(0x3308)) == 0 {
        return flag; // asm 0x0c58-0x0c5d je 0x1efd (al = [bp-0x19] = 0)
    }

    // ---- the 0x32-byte template + the Arial font (asm 0x0c61-0x0cd6) ----
    h.memset_1000_1410(BBD_TPL, 0, 0x32); // 0x0c61-0x0c72
    m.set_w(BBD_TPL, 0xfff4); // 0x0c73
    m.set_w(BBD_TPL.disp(2), 0); // 0x0c79
    m.set_w(BBD_TPL.disp(8), 0x2bc); // 0x0c7f
    m.set_b(BBD_TPL.disp(0xe), 4); // 0x0c85 byte [bp-0x80]
    m.set_b(BBD_TPL.disp(0x10), 2); // 0x0c89 byte [bp-0x7e]
    m.set_b(BBD_TPL.disp(0x11), 0x22); // 0x0c8d byte [bp-0x7d]
    // 0x0c91-0x0c9d: str_copy_1000_156c(dst=ss:[bp-0x7c], src="Arial")
    h.str_copy_1000_156c(BBD_LOGFONT, dg(0x334a));
    // 0x0ca2-0x0cad: CreateFontIndirect → [0x331e]
    m.set_w(dg(0x331e), h.create_font_indirect_gdi_57(BBD_LOGFONT));
    // 0x0cb0-0x0cd6: Mac window; USER!28(ax, &origin); Mac window;
    // USER!157(ax) → the dead [bp-0x1a] bool
    let a1 = h.mac_window_10a0_1241();
    let _ = h.user_ord_28(a1, BBD_ORIGIN);
    let a2 = h.mac_window_10a0_1241();
    let _flag157 = h.user_ord_157(a2);

    // ---- the holder rect block (asm 0x0cd9-0x0f2a) ----
    let holder = Far {
        off: m.w(rec.disp(8)),
        seg: m.w(rec.disp(0xa)),
    };
    let grp = Far {
        off: m.w(rec.disp(0xc)),
        seg: m.w(rec.disp(0xe)),
    };
    // 0x0cd9-0x0d43: holder+0xe/+0x10 = grp+0xa/+8; +0x12/+0x14 = the
    // grp extents
    m.set_w(holder.disp(0xe), m.w(grp.disp(0xa)));
    m.set_w(holder.disp(0x10), m.w(grp.disp(8)));
    m.set_w(
        holder.disp(0x12),
        m.w(grp.disp(0xe)).wrapping_sub(m.w(grp.disp(0xa))),
    );
    m.set_w(
        holder.disp(0x14),
        m.w(grp.disp(0xc)).wrapping_sub(m.w(grp.disp(8))),
    );
    // 0x0d47-0x0d8f: x ([bp-0xa])
    let x: u16 = if m.w(holder.disp(0x14)) == 0xffff {
        if m.w(holder.disp(0xe)) == 0xffff {
            FUN_1108_00e0(h, m.w(holder.disp(0x12))) // 0x0d6b call 0xe0
        } else {
            m.w(holder.disp(0xe))
        }
    } else {
        m.w(holder.disp(0x14)).wrapping_add(m.w(BBD_ORIGIN)) // + origin lo
    };
    // 0x0d90-0x0dd8: y ([bp-0xc]) — 0x0daf pushes holder+0x14 BEFORE the
    // metric rewrite below (the pre-metric value)
    let y: u16 = if m.w(holder.disp(0x16)) == 0xffff {
        if m.w(holder.disp(0x10)) == 0xffff {
            FUN_1108_0104(h, m.w(holder.disp(0x14))) // 0x0db4 call 0x104
        } else {
            m.w(holder.disp(0x10))
        }
    } else {
        m.w(holder.disp(0x16)).wrapping_add(m.w(BBD_ORIGIN.disp(2)))
    };
    // 0x0dd9-0x0df6: the frame style dword [bp-8]
    let mut style: u32 = 0x8200_0080;
    if m.w(grp.disp(0x16)) != 0 {
        style |= 0xc0_0000; // 0x0def
    }
    // 0x0df7-0x0e78: frame metrics (USER!179 idx 7/8) + the rewrites
    let fw = h.get_system_metrics_179(7).wrapping_add(4);
    m.set_w(holder.disp(0x1c), fw);
    let fh = h.get_system_metrics_179(8).wrapping_add(4);
    m.set_w(holder.disp(0x1e), fh);
    m.set_w(holder.disp(0x14), x.wrapping_sub(fw).wrapping_sub(1));
    m.set_w(holder.disp(0x16), y.wrapping_sub(fh).wrapping_sub(1));
    m.set_w(
        holder.disp(0x18),
        m.w(holder.disp(0x12))
            .wrapping_add(fw.wrapping_mul(2))
            .wrapping_add(1),
    );
    m.set_w(
        holder.disp(0x1a),
        m.w(holder.disp(0x14))
            .wrapping_add(fh.wrapping_mul(2))
            .wrapping_add(1),
    );
    // 0x0e79-0x0e8d: the 0xc00000 taskbar add
    if style & 0xc0_0000 != 0 {
        let tb = h.get_system_metrics_179(4);
        m.set_w(holder.disp(0x1a), m.w(holder.disp(0x1a)).wrapping_add(tb));
    }
    // 0x0e91-0x0ea0: work area = USER!32(GetDesktopWindow(), ss:[bp-0x2e])
    let dt = h.get_desktop_window_user_286();
    let _ = h.get_dc_user_32(dt, BBD_WORKRECT);
    // 0x0ea1-0x0f2a: clamp to the work rect (signed word compares)
    let mut r = m.w(holder.disp(0x14)).wrapping_add(m.w(holder.disp(0x18)));
    let mut btm = m.w(holder.disp(0x16)).wrapping_add(m.w(holder.disp(0x1a)));
    if (btm as i16) > (m.w(BBD_WORKRECT.disp(6)) as i16) {
        let d = btm.wrapping_sub(m.w(BBD_WORKRECT.disp(6)));
        m.set_w(holder.disp(0x16), m.w(holder.disp(0x16)).wrapping_sub(d));
    }
    if (r as i16) > (m.w(BBD_WORKRECT.disp(4)) as i16) {
        let d = r.wrapping_sub(m.w(BBD_WORKRECT.disp(4)));
        m.set_w(holder.disp(0x14), m.w(holder.disp(0x14)).wrapping_sub(d));
    }
    r = m.w(holder.disp(0x14));
    btm = m.w(holder.disp(0x16));
    if (btm as i16) < (m.w(BBD_WORKRECT.disp(2)) as i16) {
        let d = m.w(BBD_WORKRECT.disp(2)).wrapping_sub(btm);
        m.set_w(holder.disp(0x16), m.w(holder.disp(0x16)).wrapping_add(d));
    }
    if (r as i16) < (m.w(BBD_WORKRECT) as i16) {
        let d = m.w(BBD_WORKRECT).wrapping_sub(r);
        m.set_w(holder.disp(0x14), m.w(holder.disp(0x14)).wrapping_add(d));
    }

    // ---- the STATIC frame (asm 0x0f2b-0x0f95) ----
    // 0x0f55: the Mac-Window call sits between the rect words and the
    // parent push — its bare retf leaves the pushed words for the next
    // PASCAL call, so its ax IS the CreateWindow parent.
    let tool = h.mac_window_10a0_1241();
    let frame = h.create_window_user_41(
        dg(0x3350),   // 0x0f2b: "STATIC"
        dg(0x3357),   // 0x0f2f: ""
        0x8000_0000,  // 0x0f33
        m.w(holder.disp(0x14)),
        m.w(holder.disp(0x16)),
        m.w(holder.disp(0x18)),
        m.w(holder.disp(0x1a)),
        tool, // 0x0f5a: parent = the cached hwnd
        0,    // 0x0f5b
        m.w(dg(0x341c)),
        0,
    );
    m.set_w(holder.disp(2), frame); // 0x0f6b-0x0f70: holder+2
    h.show_window_42(frame, 5); // 0x0f7b-0x0f86
    h.update_window_user_124(frame); // 0x0f8d-0x0f91 USER!124

    // ---- the client (asm 0x0f96-0x104d) ----
    let title = FUN_1108_009e(h, m, m.w(grp.disp(0x16)), grp.disp(0x18));
    let tool2 = h.mac_window_10a0_1241(); // 0x0fe0 (ax → the EX parent)
    client = h.create_window_ex_user_452(
        1, // 0x0f96: o32 `push 1` — exstyle dword
        dg(0x330a), // 0x0f99: "blt db window class"
        title, // 0x0fbe: the staged title (0x9e of grp+0x16 @ grp+0x18)
        style, // 0x0fc0: dword [bp-8]
        m.w(holder.disp(0x14)),
        m.w(holder.disp(0x16)),
        m.w(holder.disp(0x18)),
        m.w(holder.disp(0x1a)),
        tool2, // 0x0fe0-fetch, ax → parent
        0,
        m.w(dg(0x341c)),
        0,
    );
    m.set_w(holder, client); // 0x0ff4-0x0ffb: holder+0
    if client == 0 {
        return flag; // 0x1008-0x104d: the early `mov al,0` retf
    }
    m.set_w(dg(0x3306), client); // 0x100e-0x1011
    h.send_message_user_111(client, 0x30, m.w(dg(0x331e)), 0); // WM_SETFONT
    h.set_window_long_user_136(client, 0, rec); // 0x102c-0x103c USER!136

    // ---- the thing-list loader loop (asm 0x104e-0x1d63) ----
    let mut cursor = m.d(rec.disp(0x10)); // [bp-0x18]
    let mut i: u16 = 0; // [bp-4]
    // 0x105f jmp 0x1d55: the condition runs first — [[rec+0xc]]+4 > i
    while (m.w(grp.disp(4)) as i16) > (i as i16) {
        // 0x1062-0x1075: node = cursor; stride = [node] + 2 (word add)
        let node = Far {
            off: cursor as u16,
            seg: (cursor >> 16) as u16,
        };
        let len = m.w(node);
        cursor = (cursor & 0xffff_0000)
            | (cursor as u16).wrapping_add(len).wrapping_add(2) as u32;
        // 0x1076-0x10a1: rec16 = cell_alloc(0x16) → node+4;
        // FatalAppExit(0, "Unable to allocate memory (sDlogCreate)") on
        // null — and the asm FALLS THROUGH (the 0:0 stores below are
        // the observable continuation)
        let rec16 = h.cell_alloc_10a8_060b(0x16);
        m.set_w(node.disp(4), rec16.off);
        m.set_w(node.disp(6), rec16.seg);
        if m.d(node.disp(4)) == 0 {
            h.fatal_app_exit_kernel_137(0, dg(0x3358));
        }
        // 0x10a2-0x1107: the 0x16-byte ctl rec init
        m.set_w(rec16, 0);
        m.set_w(rec16.disp(0xe), m.w(node.disp(0x1e)).wrapping_add(4));
        m.set_w(rec16.disp(0x10), m.w(node.disp(0x1c)).wrapping_add(4));
        m.set_w(
            rec16.disp(0x12),
            m.w(node.disp(0x22)).wrapping_sub(m.w(node.disp(0x1e))),
        );
        m.set_w(
            rec16.disp(0x14),
            m.w(node.disp(0x20)).wrapping_sub(m.w(node.disp(0x1c))),
        );
        // 0x110a-0x111d: op = [node+0x0e]; the cs:0x1f09 jump table
        // (24 word entries, ops 3..0x1a; default → 0x1d26)
        let op = m.w(node.disp(0xe));
        let flags = m.d(node.disp(0x14));
        match op {
            0x03..=0x0b | 0x0f | 0x10 | 0x14 | 0x15 | 0x18 | 0x19 => {
                // jump-table no-ops (direct 0x1d26 / stub jmps)
            }
            0x0c => {
                // asm 0x130a-0x153a: BUTTON text-control
                let mut st: u32 = 0x5400_0000;
                if flags & 0x02 != 0 {
                    st |= 0x1_0000; // 0x131a test al,2
                }
                if m.w(node.disp(0xc)) != si {
                    si = m.w(node.disp(0xc));
                    st |= 0x2_0000; // 0x1336 group anchor
                }
                let count = m.w(node.disp(0x26));
                let ty = (m.b(node.disp(0x28)) as i8) as i16 as u16;
                if count != 0 && m.b(dg(0x4a73u16.wrapping_add(ty))) & 2 != 0 {
                    // 0x1359-0x13bd: |0xb; scan "a,b,c" into rec16+8/+a/+c
                    st |= 0xb;
                    let staged = FUN_1108_009e(h, m, count, node.disp(0x28));
                    FUN_1108_0000(h, m, staged, rec16.disp(8), rec16.disp(0xa), rec16.disp(0xc));
                    FUN_1108_0b46(h, m, dg(0x3386), BBD_MEASURE, 0, 0, 0, 0);
                } else if count != 0 && ty == 0x23 {
                    // 0x13d7-0x143c: '#' — same scan with staged+1 (0x1421)
                    st |= 0xb;
                    let staged = FUN_1108_009e(h, m, count, node.disp(0x28));
                    FUN_1108_0000(h, m, staged.disp(1), rec16.disp(8), rec16.disp(0xa), rec16.disp(0xc));
                    FUN_1108_0b46(h, m, dg(0x338d), BBD_MEASURE, 0, 0, 0, 0);
                } else {
                    if count == 0 && flags & 0x08 != 0 {
                        st |= 1; // 0x144a test al,8
                        FUN_1108_0b46(h, m, dg(0x3394), BBD_MEASURE, 2, 0, 0, 0);
                    } else {
                        FUN_1108_0b46(h, m, dg(0x339b), BBD_MEASURE, 2, 0, 0, 0);
                    }
                }
                // shared path 0x1478-0x153a (class BUTTON ds:0x33a2)
                let ctl = bbd_ctl_create(h, m, dg(0x33a2), None, node, rec16, st, holder);
                if ctl != 0 {
                    h.show_window_42(ctl, 5); // 0x1529-0x1536
                }
            }
            0x0d => {
                // asm 0x153d-0x1678: CHECKBOX-measure BUTTON
                let mut st: u32 = 0x4400_0003;
                if flags & 0x02 != 0 {
                    st |= 0x1_0000;
                }
                if m.w(node.disp(0xc)) != si {
                    si = m.w(node.disp(0xc));
                    st |= 0x2_0000;
                }
                if flags & 0x0400 != 0 {
                    st |= 0x20; // 0x157e test ah,4
                }
                FUN_1108_0b46(h, m, dg(0x33a9), BBD_MEASURE, 0, 0, 0, 0); // CHECKBOX
                let ctl = bbd_ctl_create(h, m, dg(0x33b2), None, node, rec16, st, holder);
                if ctl != 0 {
                    if m.w(rec16.disp(0x10)) & 0x8000 != 0 {
                        // 0x1650-0x1662: BM_SETCHECK(0x401, 1, 0)
                        h.send_message_user_111(ctl, 0x401, 1, 0);
                    }
                    h.show_window_42(ctl, 5); // 0x1667-0x1674
                }
            }
            0x0e => {
                // asm 0x167b-0x17b6: RADIO-measure BUTTON
                let mut st: u32 = 0x4400_0004;
                if flags & 0x02 != 0 {
                    st |= 0x1_0000;
                }
                if m.w(node.disp(0xc)) != si {
                    si = m.w(node.disp(0xc));
                    st |= 0x2_0000;
                }
                if flags & 0x0400 != 0 {
                    st |= 0x20; // 0x17bc-band test ah,4
                }
                FUN_1108_0b46(h, m, dg(0x33b9), BBD_MEASURE, 0, 0, 0, 0); // RADIO
                let ctl = bbd_ctl_create(h, m, dg(0x33bf), None, node, rec16, st, holder);
                if ctl != 0 {
                    if m.w(rec16.disp(0x10)) & 0x8000 != 0 {
                        h.send_message_user_111(ctl, 0x401, 1, 0); // 0x1798
                    }
                    h.show_window_42(ctl, 5); // 0x17a5-0x17b2
                }
            }
            0x11 => {
                // asm 0x17bf-0x180d: parse "a,b,c" into holder+8/+a/+c —
                // no window created
                let staged = FUN_1108_009e(h, m, m.w(node.disp(0x26)), node.disp(0x28));
                FUN_1108_0000(h, m, staged, holder.disp(8), holder.disp(0xa), holder.disp(0xc));
            }
            0x12 => {
                // asm 0x1810-0x194a: LISTBOX
                let mut st: u32 = 0x44a0_0041;
                if flags & 0x02 != 0 {
                    st |= 0x1_0000;
                }
                if m.w(node.disp(0xc)) != si {
                    si = m.w(node.disp(0xc));
                    st |= 0x2_0000;
                }
                if flags & 0x20 != 0 {
                    st |= 0x808; // 0x1850 test al,0x20
                }
                if flags & 0x10 != 0 {
                    st |= 2; // 0x1864 test al,0x10
                }
                FUN_1108_0b46(h, m, dg(0x33c6), BBD_MEASURE, 0, 0xffff, 0, 0); // (0,-1,0,0)
                let ctl = bbd_ctl_create(h, m, dg(0x33ce), Some(Far::NULL), node, rec16, st, holder);
                if ctl != 0 {
                    h.show_window_42(ctl, 5); // 0x191e-0x1921
                    // 0x1925-0x1947: 0xa24(ctl, count, node text, 0x401)
                    FUN_1108_0a24(h, m, ctl, m.w(node.disp(0x26)), node.disp(0x28), 0x401);
                }
            }
            0x13 => {
                // asm 0x194d-0x1a76: COMBOBOX
                let mut st: u32 = 0x44a0_0203;
                if flags & 0x02 != 0 {
                    st |= 0x1_0000;
                }
                if m.w(node.disp(0xc)) != si {
                    si = m.w(node.disp(0xc));
                    st |= 0x2_0000;
                }
                if flags & 0x10 != 0 {
                    st |= 0x100; // 0x198d test al,0x10
                }
                FUN_1108_0b46(h, m, dg(0x33d6), BBD_MEASURE, 0, 0, 0, 0); // COMBOBOX
                let ctl = bbd_ctl_create(h, m, dg(0x33df), Some(Far::NULL), node, rec16, st, holder);
                if ctl != 0 {
                    h.show_window_42(ctl, 5); // 0x1a3c-0x1a4d
                    FUN_1108_0a24(h, m, ctl, m.w(node.disp(0x26)), node.disp(0x28), 0x403);
                }
            }
            0x16 => {
                // asm 0x1a7f-0x1bae: STATIC text (tri-state bits)
                let mut st: u32 = 0x4400_0080;
                if m.w(node.disp(0xc)) != si {
                    si = m.w(node.disp(0xc));
                    st |= 0x2_0000;
                }
                if flags & 0x0400 != 0 {
                    // 0x1aa7 test ah,4 → |0
                } else if flags & 0x0200 != 0 {
                    st |= 2; // 0x1abb test ah,2
                } else if flags & 0x0100 != 0 {
                    st |= 1; // 0x1acf test ah,1
                }
                FUN_1108_0b46(h, m, dg(0x33e8), BBD_MEASURE, 0, 0xfffd, 0xffff, 0xfffd); // (0,-3,-1,-3)
                let ctl = bbd_ctl_create(h, m, dg(0x33ed), None, node, rec16, st, holder);
                if ctl != 0 {
                    h.show_window_42(ctl, 5); // 0x1b98-0x1ba9
                }
            }
            0x17 => {
                // asm 0x1bb1-0x1d24: EDIT
                let mut st: u32 = 0x4480_0000;
                if flags & 0x02 != 0 {
                    st |= 0x1_0000;
                }
                if m.w(node.disp(0xc)) != si {
                    si = m.w(node.disp(0xc));
                    st |= 0x2_0000;
                }
                if flags & 0x0400 != 0 {
                    // 0x1bed test ah,4 → |0
                } else if flags & 0x0200 != 0 {
                    st |= 2;
                } else if flags & 0x0100 != 0 {
                    st |= 1;
                }
                if flags & 0x20 != 0 {
                    st |= 0x44; // 0x1c2d test al,0x20
                } else {
                    st |= 0x80; // 0x1c34
                }
                if flags & 0x80 != 0 {
                    st |= 0x20; // 0x1c48 test al,0x80
                }
                FUN_1108_0b46(h, m, dg(0x33f4), BBD_MEASURE, 6, 7, 5, 3); // EDIT
                let ctl = bbd_ctl_create(h, m, dg(0x33f9), None, node, rec16, st, holder);
                if ctl != 0 {
                    h.show_window_42(ctl, 5); // 0x1cf7-0x1d1b
                }
            }
            0x1a => {
                // asm 0x1122-0x1304: the sub-dialog (POPUP) case
                // 0x1122-0x115d: local rect words (y, x, y+h, x+w)
                let rx = m.w(rec16.disp(0xe)); // [bp-0x38]
                let ry = m.w(rec16.disp(0x10)); // [bp-0x3a]
                let rxw = m.w(rec16.disp(0x12)).wrapping_add(rx); // [bp-0x34]
                let ryh = m.w(rec16.disp(0x14)).wrapping_add(ry); // [bp-0x36]
                // 0x1160-0x11a0: n = min(0x63, [node+0x26]) (signed)
                let cnt = m.w(node.disp(0x26));
                let n: u16 = if (0x63u16 as i16) >= (cnt as i16) { cnt } else { 0x63 };
                // 0x11a3-0x11c7: strncpy(ss:[bp-0xf2], node+0x28, n); NUL
                h.strncpy_1000_1600(BBD_BUF, node.disp(0x28), n);
                m.set_b(BBD_BUF.disp(n), 0);
                // 0x11c9-0x11ec: dup = 1000:14f8(buf, 0x5c); *dup = 0
                let dup = h.dup_1000_14f8(BBD_BUF, 0x5c);
                if dup != Far::NULL {
                    m.set_b(dup, 0);
                }
                // 0x11ed-0x121a: measure POPUP + the rect adjust
                FUN_1108_0b46(h, m, dg(0x3380), BBD_MEASURE, 0, 0, 0, 0);
                m.set_w(BBD_RECT.disp(0), ry.wrapping_sub(m.w(BBD_MEASURE.disp(2))));
                m.set_w(BBD_RECT.disp(2), rx.wrapping_add(m.w(BBD_MEASURE)));
                m.set_w(BBD_RECT.disp(4), ryh.wrapping_add(m.w(BBD_MEASURE.disp(6))));
                m.set_w(BBD_RECT.disp(6), rxw.wrapping_sub(m.w(BBD_MEASURE.disp(4))));
                // 0x121d-0x1228: di = [node+0x24]; negative → 0
                let mut di = m.w(node.disp(0x24));
                if (di as i16) < 0 {
                    di = 0;
                }
                // 0x122a-0x1264: the 17-word CDECL cite 10c0:02ec (the
                // far literal 10c0:0000 = the runtime-patched wndproc)
                let ctl = h.cite_10c0_02ec(
                    BBD_RECT,
                    di,
                    BBD_BUF,
                    m.w(node.disp(0xa)),
                    rec,
                    Far { off: 0, seg: 0x10c0 },
                    0,
                    0,
                    m.w(dg(0x341c)),
                    m.w(holder),
                    0,
                );
                m.set_w(rec16.disp(4), ctl.off); // *(rec16+4) = result far
                m.set_w(rec16.disp(6), ctl.seg);
                // 0x1276-0x12bb: cite_10c0_0512(result) → rec16+0;
                // WM_SETFONT; ShowWindow(5)
                let hwnd = h.cite_10c0_0512(ctl);
                m.set_w(rec16, hwnd);
                h.send_message_user_111(hwnd, 0x30, m.w(dg(0x331e)), 0);
                h.show_window_42(hwnd, 5);
                // 0x12c0-0x1301: 0xaa8(rec16, count, node text); if the
                // nonempty-segment count != 0 → list_del_10c0_082f(result, 1)
                if FUN_1108_0aa8(h, m, rec16, m.w(node.disp(0x26)), node.disp(0x28)) != 0 {
                    let cur = Far {
                        off: m.w(rec16.disp(4)),
                        seg: m.w(rec16.disp(6)),
                    };
                    h.ctl_chk_10c0_082f(cur, 1);
                }
            }
            _ => {
                // 0x1114 cmp bx,0x17; ja 0x1d26 — the table default
                // (ops < 3 or > 0x1a) and the non-table opcodes 0/1/2
            }
        }
        // 0x1d26-0x1d52: the default-focus select — the first created
        // ctl whose +0x14 word has bit 1 wins [bp-0x14]
        if focus == 0 && m.w(rec16) != 0 && (m.w(rec16.disp(0x14)) & 2) != 0 {
            focus = m.w(rec16);
        }
        i = i.wrapping_add(1); // 0x1d52 inc [bp-4]
    }

    // ---- the exit band (asm 0x1d67-0x1f08) ----
    if client == 0 {
        return flag; // 0x1d67-0x1d6b je 0x1efd
    }
    // 0x1d6f-0x1d7f: the 1080:0575 spec gate
    if h.spec_gate_1080_0575(rec.off, rec.seg) == 0 {
        // 0x1ecc-0x1ef7: destroy both hwnds, zero them and [0x3306]
        h.destroy_window_53(m.w(holder));
        h.destroy_window_53(m.w(holder.disp(2)));
        m.set_w(holder, 0);
        m.set_w(dg(0x3306), 0);
        return flag;
    }
    // 0x1d83-0x1d9e
    h.show_window_42(m.w(dg(0x3306)), 5);
    let _ = h.user_ord_19(); // 0x1d8e — ax dead
    if h.user_ord_10(m.w(dg(0x3306)), 0x63, 0x6e, 0) != 0x63 {
        // 0x1da8-0x1db7: throw(0, "DLOG", "Dialog timer not set")
        h.throw_1050_19ba(0, dg(0x3413), dg(0x33fe));
    }
    // 0x1dba-0x1dcd: the Mac window; SetFocus([bp-0x14]) when set
    let tool3 = h.mac_window_10a0_1241();
    if focus != 0 {
        let _ = h.set_focus_user_22(focus);
    }
    // 0x1dcf-0x1de5: USER!13 atom fetch (ax dead at this site). The
    // following 0x1e72-0x1eba block is unreachable (see the banner).
    let _ = h.user_ord_13();
    // 0x1de8-0x1ec0: the message pump — while [0x3306] != 0
    while m.w(dg(0x3306)) != 0 {
        // 0x1de8-0x1df8: GetMessage(ss:[bp-0x5c], 0, 0, 0)
        if h.get_message_user_108(BBD_MSG, 0, 0, 0) == 0 {
            continue; // 0x1df8 je 0x1ebb → the condition
        }
        let mh = m.w(BBD_MSG); // the MSG.hwnd word at [bp-0x5c]
        // 0x1dfe-0x1e1c: the ancestor-or-self filters
        if FUN_1108_0b82(h, client, mh) {
            // → 0x1e4a
        } else if FUN_1108_0b82(h, tool3, mh) {
            // 0x1e1e-0x1e46: swallow the sys-key id ranges
            let id = m.w(BBD_MSG.disp(2)); // [bp-0x5a] = MSG.message
            if (0x100..=0x108).contains(&id)
                || (0x200..=0x209).contains(&id)
                || (0xa0..=0xa9).contains(&id)
            {
                continue; // 0x1e48 jmp 0x1ebb
            }
        }
        // 0x1e4a-0x1e6b: dispatch
        if h.user_ord_90(BBD_MSG, m.w(dg(0x3306))) == 0 {
            h.user_ord_113(BBD_MSG);
            h.user_ord_114(BBD_MSG);
        }
    }
    flag = 1; // 0x1ec4 mov byte [bp-0x19], 1
    flag // 0x1efd-0x1f08: mov al, [bp-0x19]; retf
}

// ---------------------------------------------------------------------------
// SDLOGWINPROC (asm 0x020c..0xa22, decomp hh16_raw.c:35333) — the blt-db
// window-class wndproc (the D-lane find: the ONE unported dialog-manager
// body; the seg banner above used to list it as unemitted). Prologue at
// 0x20c lands on the decomp annotation (base 3); retf 0xa at 0x9b2/0x9f9
// = the standard 10-byte PASCAL wndproc block: hwnd=[bp+0xe], msg=
// [bp+0xc], wparam=[bp+0xa], lparam={lo=[bp+6] (Win16: hwndCtl / the
// MEASUREITEMSTRUCT-DRAWITEMSTRUCT far off), hi=[bp+8] (the notify code /
// the far seg)} — pinned by the 0x2c leg (writes MIS+6/+8 through the
// [bp+6] far) and the 0x111 leg (scans the group by [bp+6].lo, switches
// [bp+6].hi over the BN_ {1,2,4,5} / EN_ 0x100..0x602 codes).
//
// Frame: 0x6c stack check; rec = GetWindowLong(hwnd, 0) for EVERY message
// (no null early-out — the legs run with rec = 0:0 too); rec+0x24 = 0 on
// every entry. Switch (raw cmp order): 0x2c, 0x10, 2, 0xf, 0x2b, 0x202,
// 0x111, 0x113, 0x205, default → DefWindowProc.
//
// WM_COMMAND (0x293): node = FUN_1108_0128(rec, hwndCtl); miss → 1.
// rec+0x22 = [node+0xa]; op = [node+0xe]; (op−0xc) > 0xe → 1. Jump table
// cs:[bx+0xa06] (op 0xc..0x1a, raw words 320/37d/3b2/52c/52c/52c/46d/
// 2ea/4b5/4b7/52c/4b9/52a/52c/2ea): op 0xc → notify 0: rec+0x24=1, spec,
// [node+0x14]&4 → rec+0x26=[node+0xa] + FUN_1108_2124(rec); op 0xd →
// notify 0: rec+0x24=1, spec; op 0xe → notify 0: group-broadcast
// SendMessage([sib.ctrl+0], 0x401, 0, 0) over the [node+0xc] group, then
// SendMessage(hwndCtl, 0x401, 1, 0), rec+0x24=1, spec; op 0x12 → inner
// table cs:[bx+0x9fc] on notify−1 (1,2 → rec+0x24=1, spec; 3 → 1; 4 → 1
// (no spec); 5 → rec+0x24=3, spec); op 0x13/0x1a → notify 9: rec+0x24=1,
// spec; op 0x17 → 0x100/0x400/0x500/0x501/0x601/0x602 → 1, 0x300 →
// rec+0x24=2 spec, 0x200 → rec+0x24=3 spec; ops 0xf/0x10/0x11/0x14/
// 0x15/0x16/0x18/0x19 → 1. The "spec" is the 8-byte 1080:05af site (push
// [rec+0x24], [rec+0x22], rec.seg, rec.off — the landed fun_1080_05af
// four-word slot +0x74 forward).
//
// 0x202/0x205 (0x531): rec+0x24=1; walk [rec+0x10] (stride [node]+2,
// count [[rec+0xc]]+4); [node+0xe]==0x11 → rec+0x22=[node+0xa], spec,
// [node+0x14]&4 → rec+0x26=[node+0xa] + FUN_1108_2124(rec).
//
// 0x2c (0x5cb): node = FUN_1108_01a1(rec, wparam); hit → MIS+6 = ctrl+0x12,
// MIS+8 = ctrl+0x14.
//
// 0x2b (0x61d): node = FUN_1108_0128(rec, [dis+0xa]); miss → 1. canvas =
// 1098:0b24(0, dis.hDC, 0); sel = dis.itemState&4 ? ctrl+0xc : &1 ?
// ctrl+0xa : ctrl+8; 10f0:2a0f(sel) → 10f0:1688(canvas, 0:32, brush) →
// 10f0:370a(sel) → 1098:0be7(canvas); SetRect(rect, 0, 0, ctrl+0x12,
// ctrl+0x14). 0x714..0x78a (the GDI!87/45/61/28 brush-arm) is
// UNREACHABLE — nothing jumps to 0x714 (0x712 is `eb 77 jmp 0x78b`) and
// the decomp skips it too. dis.itemState&0x10 → SetRect(rect, 4, 4,
// w−8, h−8) + DrawFocusRect(dis.hDC, rect).
//
// 0xf (0x7d5): BeginPaint(hwnd, ps) → 1098:0b24(0, ps.hdc, 0); pt block
// ss:[bp-0x2a] = {4, 4, [holder+0x14]+4, [holder+0x12]+4} (holder =
// [rec+8]); 1090:0000(canvas, ss:[bp-0x30]); 1098:16d0(pt, ss:[bp-0x6e]);
// rec/[rec+8]/[holder+8] gate → 10f0:2a0f([holder+8]) → 10f0:1688(canvas,
// 0x00040004, brush) → 10f0:370a([holder+8]); walk [rec+0x10] —
// [node+0xe]==0x1a → 10c0:05af({[ctrl+4],[ctrl+6]}, 0); 1098:1744(
// ss:[bp-0x6e]); 1090:003a(ss:[bp-0x30]); 1098:0be7(canvas);
// EndPaint(hwnd, ps).
//
// 0x10 (0x9b7): FUN_1108_2124(rec). 2 (0x9c7): KillTimer(hwnd, 0x63).
// 0x113 (0x944): 10e0:0bd2(); KillTimer(hwnd, 0x63); rec+0x24=4;
// rec+0x22=0x63; spec; SetTimer([0x3306], 0x63, 0x64, 0) — ax != 0x63 →
// throw_1050_19ba(0, ds:0x3330 "Dialog timer not set", ds:0x3345) (the
// decomp s_Dialog_timer_not_set fatal); return 0. Default (0x9d1):
// DefWindowProc(hwnd, msg, wparam, lparam). Every other leg → 1.
// ---------------------------------------------------------------------------

/// ss-frame slot offsets ([bp-N] → SS_FRAME:0x10000−N, house law).
fn sd_slot(n: u16) -> Far {
    Far {
        off: 0u16.wrapping_sub(n),
        seg: SS_FRAME,
    }
}

/// dword → far (the [bp+6] lparam pair, [node+4] ctrl cursor, …).
fn sd_far(v: u32) -> Far {
    Far {
        off: v as u16,
        seg: (v >> 16) as u16,
    }
}

/// The blt-db window-class wndproc (asm `0x020c..0xa22`; decomp
/// :35333). `hwnd`/`msg`/`wparam`/`lparam` are the 10-byte PASCAL block
/// (hwnd=[bp+0xe], msg=[bp+0xc], wparam=[bp+0xa], lparam.lo=[bp+6],
/// lparam.hi=[bp+8]). Returns the ax the retf leaves (0 for the WM_TIMER
/// arm, DefWindowProc's ax on default, 1 otherwise).
pub fn SDLOGWINPROC(
    h: &mut dyn Hh16TailsHost,
    m: &mut FarMem,
    hwnd: u16,
    msg: u16,
    wparam: u16,
    lparam: u32,
) -> u16 {
    h.stack_check_1000_41cb(0x6c); // asm 0x216-0x21d (mov ax,0x6c)
    // asm 0x21e-0x22b: di = hwnd; GetWindowLong(di, 0) → rec (dx:ax)
    let rec = h.get_window_long_user_135(hwnd, 0);
    // asm 0x231-0x23b: rec != 0 → word [rec+0x24] = 0
    if rec != Far::NULL {
        m.set_w(rec.disp(0x24), 0);
    }
    // asm 0x241-0x290: the raw cmp/jump tree (same set, same order)
    match msg {
        0x2c => {
            // ---- WM_MEASUREITEM (0x5cb) ----
            // 0x5cb-0x5d8: [bp-0x12] = wparam; [bp-0xa] = lparam (MIS far)
            let mis = sd_far(lparam);
            // 0x5d9-0x5e6: FUN_1108_01a1(rec, wparam)
            let node = FUN_1108_01a1(h, m, rec, wparam);
            if node != Far::NULL {
                // 0x5f6-0x616: MIS+6/+8 = [ctrl+0x12]/[ctrl+0x14]
                let ctrl = sd_far(m.d(node.disp(4)));
                m.set_w(mis.disp(6), m.w(ctrl.disp(0x12)));
                m.set_w(mis.disp(8), m.w(ctrl.disp(0x14)));
            }
            // 0x61a jmp 0x9ec
        }
        0x2b => {
            // ---- WM_DRAWITEM (0x61d) ----
            let dis = sd_far(lparam); // [bp-6] ([bp-0x12] = wparam is dead)
            // 0x62b-0x645: FUN_1108_0128(rec, [dis+0xa] hwndItem)
            let node = FUN_1108_0128(h, m, rec, m.w(dis.disp(0xa)));
            if node == Far::NULL {
                return 1; // 0x64a je 0x7d2 → 0x9ec
            }
            let ctrl = sd_far(m.d(node.disp(4)));
            // 0x64e-0x667: canvas = 1098:0b24(0:32, dis.hDC, 0)
            let canvas = h.cite_1098_0b24(0, m.w(dis.disp(0xc)), 0);
            // 0x670-0x6a9: sel = state&4 ? [ctrl+0xc] : state&1 ?
            // [ctrl+0xa] : [ctrl+8]
            let st = m.b(dis.disp(8));
            let sel = if st & 4 != 0 {
                m.w(ctrl.disp(0xc))
            } else if st & 1 != 0 {
                m.w(ctrl.disp(0xa))
            } else {
                m.w(ctrl.disp(8))
            };
            // 0x6ac-0x6bb: brush = 10f0:2a0f(sel)
            let brush = h.cite_10f0_2a0f(sel);
            // 0x6bd-0x6d3: 10f0:1688(canvas, 0:32, brush)
            h.cite_10f0_1688(canvas, 0, brush);
            // 0x6d5-0x6de: 10f0:370a(sel); 0x6e0-0x6ea: 1098:0be7(canvas)
            h.cite_10f0_370a(sel);
            h.cite_1098_0be7(canvas);
            // 0x6ee-0x711: SetRect(ss:[bp-0x34], 0, 0, +0x12, +0x14)
            let rect = sd_slot(0x34);
            h.set_rect_user_72(rect, 0, 0, m.w(ctrl.disp(0x12)), m.w(ctrl.disp(0x14)));
            // 0x714..0x78a (the GDI!87/45/61/28 arm) is unreachable —
            // 0x712 is `jmp 0x78b` and nothing targets 0x714.
            // 0x78b-0x7d1: itemState & 0x10 → the focus ring
            if m.b(dis.disp(8)) & 0x10 != 0 {
                h.set_rect_user_72(
                    rect,
                    4,
                    4,
                    m.w(ctrl.disp(0x12)).wrapping_sub(8),
                    m.w(ctrl.disp(0x14)).wrapping_sub(8),
                );
                h.draw_focus_rect_user_466(m.w(dis.disp(0xc)), rect);
            }
            // 0x7d2 jmp 0x9ec
        }
        0x10 => {
            // ---- WM_CLOSE (0x9b7): FUN_1108_2124(rec) ----
            FUN_1108_2124(h, m, rec);
        }
        0x0f => {
            // ---- WM_PAINT (0x7d5) ----
            let ps = sd_slot(0x60);
            // 0x7d5-0x7df: BeginPaint(hwnd, &ps) → ax (also ps+0)
            let ps_hdc = h.begin_paint_user_39(hwnd, ps);
            // 0x7e0-0x7f5: canvas = 1098:0b24(0, [bp-0x60], 0)
            let canvas = h.cite_1098_0b24(0, ps_hdc, 0);
            // 0x7f6-0x821: pt block {[bp-0x2a..-0x22]} (holder = [rec+8])
            let holder = sd_far(m.d(rec.disp(8)));
            let pt = sd_slot(0x2a);
            m.set_w(pt, 4); // 0x7f6 [bp-0x2a] = 4
            m.set_w(pt.disp(2), 4); // 0x80c [bp-0x28] = 4
            m.set_w(
                pt.disp(4),
                m.w(holder.disp(0x14)).wrapping_add(4), // 0x806 [bp-0x26]
            );
            m.set_w(
                pt.disp(6),
                m.w(holder.disp(0x12)).wrapping_add(4), // 0x81f [bp-0x24]
            );
            // 0x822-0x834: FUN_1090_0000(canvas, ss:[bp-0x30])
            let slot = sd_slot(0x30);
            h.slot_init_1090_0000(canvas, slot);
            // 0x835-0x846: 1098:16d0(pt, ss:[bp-0x6e])
            let out = sd_slot(0x6e);
            h.cite_1098_16d0(pt, out);
            // 0x847-0x8b4: rec && [rec+8] && [holder+8] → the
            // animation-record draw band
            if rec != Far::NULL && m.d(rec.disp(8)) != 0 && m.w(holder.disp(8)) != 0 {
                let a_sel = m.w(holder.disp(8)); // 0x878
                let a_brush = h.cite_10f0_2a0f(a_sel); // 0x87d
                h.cite_10f0_1688(canvas, 0x0004_0004, a_brush); // 0x89b
                h.cite_10f0_370a(a_sel); // 0x8ae
            }
            // 0x8b5-0x909: walk [rec+0x10]; op 0x1a nodes → 10c0:05af
            let mut cur = m.d(rec.disp(0x10));
            let mut i: u16 = 0;
            loop {
                let head = sd_far(m.d(rec.disp(0xc)));
                if i >= m.w(head.disp(4)) {
                    break; // 0x905-0x909: cmp [[rec+0xc]]+4, si; jle
                }
                let node = sd_far(cur);
                cur = cur.wrapping_add(u32::from(m.w(node)) + 2); // 0x8cd-0x8d6
                if m.w(node.disp(0xe)) == 0x1a {
                    // 0x8e3-0x8fa: cite({[ctrl+4],[ctrl+6]}, dword 0)
                    let ctrl = sd_far(m.d(node.disp(4)));
                    let inner = Far {
                        off: m.w(ctrl.disp(4)),
                        seg: m.w(ctrl.disp(6)),
                    };
                    h.cite_10c0_05af(inner, 0);
                }
                i += 1; // 0x8fd
            }
            // 0x90b-0x93d: 1744(out); 003a(slot); 0be7(canvas); EndPaint
            h.cite_1098_1744(out);
            h.slot_post_1090_003a(slot);
            h.cite_1098_0be7(canvas);
            h.end_paint_user_40(hwnd, ps);
            // 0x93e jmp 0x9ec
        }
        0x02 => {
            // ---- WM_DESTROY (0x9c7): KillTimer(hwnd, 0x63) ----
            h.kill_timer_user_12(hwnd, 0x63);
        }
        0x202 | 0x205 => {
            // ---- WM_LBUTTONUP / WM_RBUTTONUP (0x531) ----
            m.set_w(rec.disp(0x24), 1); // 0x531-0x539
            // 0x53a-0x5c6: the op-0x11 walk
            let mut cur = m.d(rec.disp(0x10));
            let mut i: u16 = 0;
            loop {
                let head = sd_far(m.d(rec.disp(0xc)));
                if i >= m.w(head.disp(4)) {
                    break; // 0x5c2-0x5c6
                }
                let node = sd_far(cur);
                cur = cur.wrapping_add(u32::from(m.w(node)) + 2); // 0x54a-0x55b
                if m.w(node.disp(0xe)) == 0x11 {
                    // 0x568-0x58f: rec+0x22 = [node+0xa]; the spec site
                    m.set_w(rec.disp(0x22), m.w(node.disp(0xa)));
                    h.spec_w4_1080_05af(
                        m.w(rec.disp(0x24)),
                        m.w(rec.disp(0x22)),
                        rec.seg,
                        rec.off,
                    );
                    // 0x592-0x5b7: [node+0x14] & 4 → rec+0x26 + teardown
                    if m.d(node.disp(0x14)) & 4 != 0 {
                        m.set_w(rec.disp(0x26), m.w(node.disp(0xa)));
                        FUN_1108_2124(h, m, rec);
                    }
                }
                i += 1; // 0x5ba
            }
            // 0x5c8 jmp 0x9ec
        }
        0x111 => {
            // ---- WM_COMMAND (0x293) ----
            let ctl = lparam as u16; // [bp-0x10] = hwndCtl (lparam.lo)
            let notify = (lparam >> 16) as u16; // [bp-0x16] = notify code
            // 0x2a4-0x2b1: node = FUN_1108_0128(rec, hwndCtl)
            let node = FUN_1108_0128(h, m, rec, ctl);
            if node == Far::NULL {
                return 1; // 0x2bf-0x2c1 jmp 0x9ec
            }
            // 0x2c4-0x2ce: rec+0x22 = [node+0xa]
            m.set_w(rec.disp(0x22), m.w(node.disp(0xa)));
            // 0x2d2-0x2e7: op = [node+0xe]; (op−0xc) > 0xe → LAB_09ec;
            // jump table cs:[bx+0xa06] (raw words pinned from the image)
            let op = m.w(node.disp(0xe));
            if op.wrapping_sub(0xc) > 0xe {
                return 1; // 0x2df ja 0x52c → 0x9ec
            }
            match op {
                0xc => {
                    // 0x320: notify 0 → rec+0x24=1; spec; flags&4 → 2124
                    if notify == 0 {
                        m.set_w(rec.disp(0x24), 1); // 0x329
                        h.spec_w4_1080_05af(
                            m.w(rec.disp(0x24)),
                            m.w(rec.disp(0x22)),
                            rec.seg,
                            rec.off,
                        ); // 0x332-0x34b
                        if m.d(node.disp(0x14)) & 4 != 0 {
                            // 0x34e-0x373
                            m.set_w(rec.disp(0x26), m.w(node.disp(0xa)));
                            FUN_1108_2124(h, m, rec);
                        }
                    }
                }
                0xd => {
                    // 0x37d: notify 0 → rec+0x24=1; spec
                    if notify == 0 {
                        m.set_w(rec.disp(0x24), 1); // 0x386
                        h.spec_w4_1080_05af(
                            m.w(rec.disp(0x24)),
                            m.w(rec.disp(0x22)),
                            rec.seg,
                            rec.off,
                        ); // 0x38f-0x3a8
                    }
                }
                0xe => {
                    // 0x3b2: notify 0 → the group-radio broadcast
                    if notify == 0 {
                        let group = m.w(node.disp(0xc)); // [bp-0x14]
                        if group != 0 {
                            // 0x3cc-0x42f: walk; sibs with +0xc == group
                            let mut cur = m.d(rec.disp(0x10));
                            let mut i: u16 = 0;
                            loop {
                                let head = sd_far(m.d(rec.disp(0xc)));
                                if i >= m.w(head.disp(4)) {
                                    break; // 0x424-0x42f
                                }
                                let n = sd_far(cur);
                                cur = cur.wrapping_add(u32::from(m.w(n)) + 2);
                                if m.w(n.disp(0xc)) == group
                                    && m.w(n.disp(0xa)) != m.w(node.disp(0xa))
                                {
                                    // 0x40c-0x41e: SendMessage([ctrl+0],
                                    // 0x401, 0, 0)
                                    let c = sd_far(m.d(n.disp(4)));
                                    h.send_message_user_111(m.w(c), 0x401, 0, 0);
                                }
                                i += 1; // 0x423
                            }
                        }
                        // 0x431-0x440: SendMessage(hwndCtl, 0x401, 1, 0)
                        h.send_message_user_111(ctl, 0x401, 1, 0);
                        m.set_w(rec.disp(0x24), 1); // 0x441-0x448
                        h.spec_w4_1080_05af(
                            m.w(rec.disp(0x24)),
                            m.w(rec.disp(0x22)),
                            rec.seg,
                            rec.off,
                        ); // 0x44d-0x463
                    }
                }
                0x12 => {
                    // 0x46d: inner table cs:[bx+0x9fc] on notify−1 (raw:
                    // 47d/47d/4b1/4af/488)
                    match notify {
                        1 | 2 => {
                            // 0x47d: rec+0x24=1 → 0x491 spec
                            m.set_w(rec.disp(0x24), 1);
                            h.spec_w4_1080_05af(
                                m.w(rec.disp(0x24)),
                                m.w(rec.disp(0x22)),
                                rec.seg,
                                rec.off,
                            );
                        }
                        5 => {
                            // 0x488: rec+0x24=3 → 0x491 spec
                            m.set_w(rec.disp(0x24), 3);
                            h.spec_w4_1080_05af(
                                m.w(rec.disp(0x24)),
                                m.w(rec.disp(0x22)),
                                rec.seg,
                                rec.off,
                            );
                        }
                        _ => {} // 0/3/4/>5 → 0x4b1/0x4af → LAB_09ec
                    }
                }
                0x13 | 0x1a => {
                    // 0x2ea: notify 9 → rec+0x24=1; spec
                    if notify == 9 {
                        m.set_w(rec.disp(0x24), 1); // 0x2f4
                        h.spec_w4_1080_05af(
                            m.w(rec.disp(0x24)),
                            m.w(rec.disp(0x22)),
                            rec.seg,
                            rec.off,
                        ); // 0x2fd-0x316
                    }
                }
                0x17 => {
                    // 0x4b9: the EN_* law (0x100 → 1; 0x200 → 3+spec;
                    // 0x300 → 2+spec; 0x400/0x500/0x501/0x601/0x602/other
                    // → 1)
                    match notify {
                        0x200 => {
                            m.set_w(rec.disp(0x24), 3); // 0x4f0
                            h.spec_w4_1080_05af(
                                m.w(rec.disp(0x24)),
                                m.w(rec.disp(0x22)),
                                rec.seg,
                                rec.off,
                            ); // 0x504-0x51d
                        }
                        0x300 => {
                            m.set_w(rec.disp(0x24), 2); // 0x4fb
                            h.spec_w4_1080_05af(
                                m.w(rec.disp(0x24)),
                                m.w(rec.disp(0x22)),
                                rec.seg,
                                rec.off,
                            ); // 0x504-0x51d
                        }
                        _ => {} // 0x4ee/0x4d6/0x4dd/0x522/0x524 → LAB_09ec
                    }
                }
                _ => {} // 0xf/0x10/0x11/0x14/0x15/0x16/0x18/0x19 → no-ops
            }
            // 0x52e jmp 0x9ec
        }
        0x113 => {
            // ---- WM_TIMER (0x944) — the timer reset law ----
            h.sysmenu_10e0_0bd2(); // 0x944 bare lcall 10e0:0bd2
            h.kill_timer_user_12(hwnd, 0x63); // 0x949-0x950
            m.set_w(rec.disp(0x24), 4); // 0x951-0x959
            m.set_w(rec.disp(0x22), 0x63); // 0x95a-0x962
            h.spec_w4_1080_05af(
                m.w(rec.disp(0x24)),
                m.w(rec.disp(0x22)),
                rec.seg,
                rec.off,
            ); // 0x963-0x97e
            // 0x97f-0x991: SetTimer([0x3306], 0x63, 0x64, 0:0) → ax
            let t = h.set_timer_user_10(m.w(dg(0x3306)), 0x63, 0x64, 0);
            if t != 0x63 {
                // 0x994-0x9a3: throw(0, ds:0x3330, ds:0x3345) — the
                // s_Dialog_timer_not_set fatal
                h.throw_1050_19ba(0, dg(0x3330), dg(0x3345));
            }
            return 0; // 0x9a6-0x9b4: xor dx,ax; retf 0xa
        }
        _ => {
            // ---- default (0x9d1): DefWindowProc(hwnd, msg, wp, lp) ----
            return h.def_window_proc_user_107(hwnd, msg, wparam, lparam);
        }
    }
    1 // 0x9ec-0x9f9: xor dx,dx; mov ax,1; retf 0xa
}

// ---------------------------------------------------------------------------
// FUN_1108_0bbd fixtures (hand-computed against the raw asm). The mock
// records every external the band makes; the pump tests lean on the
// inert-host spin — the real host's GetMessage dispatches and zeroes
// [0x3306]; a fixture can only prove the spin (2nd getmsg panics under
// catch_unwind).
// ---------------------------------------------------------------------------

#[cfg(test)]
mod bbd_tests {
    use super::*;
    use std::panic::{catch_unwind, AssertUnwindSafe};

    struct Bb {
        ev: Vec<String>,
        class_atom: u16,
        cursor_rv: u16,
        font_rv: u16,
        tool_rv: u16,
        tool_calls: usize,
        client_rv: u16,
        ctl_rvs: Vec<u16>,
        next_ctl: usize,
        allocs: Vec<Far>,
        alloc_cursor: usize,
        gate_rv: u16,
        ord10_rv: u16,
        ord90_rv: u16,
        getmsg: u16,
        getmsg_n: u32,
        smoke: bool,
        metrics: BTreeMap<u16, u16>,
        metric_calls: Vec<u16>,
        dup_rv: Far,
        c02ec_rv: Far,
        c0512_rv: u16,
        aa8_rv: u16,
    }

    impl Default for Bb {
        fn default() -> Self {
            Bb {
                ev: Vec::new(),
                class_atom: 0,
                cursor_rv: 0,
                font_rv: 0,
                tool_rv: 0,
                tool_calls: 0,
                client_rv: 0,
                ctl_rvs: Vec::new(),
                next_ctl: 0,
                allocs: Vec::new(),
                alloc_cursor: 0,
                gate_rv: 0,
                ord10_rv: 0,
                ord90_rv: 0,
                getmsg: 0,
                getmsg_n: 0,
                smoke: false,
                metrics: BTreeMap::new(),
                metric_calls: Vec::new(),
                dup_rv: Far::NULL,
                c02ec_rv: Far::NULL,
                c0512_rv: 0,
                aa8_rv: 0,
            }
        }
    }

    fn f(o: u16, s: u16) -> Far {
        Far { off: o, seg: s }
    }
    fn fs(p: Far) -> String {
        format!("{:x}:{:x}", p.seg, p.off)
    }

    impl Bb {
        fn with_ctls(mut self, rvs: &[u16]) -> Self {
            self.ctl_rvs = rvs.to_vec();
            self
        }
        fn with_allocs(mut self, fars: &[Far]) -> Self {
            self.allocs = fars.to_vec();
            self
        }
        fn evs(&self) -> String {
            self.ev.join(" | ")
        }
    }

    impl Hh16TailsHost for Bb {
        // ---- required seams unused by this band (inert) ----
        fn stricmp_1000_1598(&mut self, _: Far, _: Far) -> u16 {
            0
        }
        fn alloc_1000_41b4(&mut self, _: u16) -> Far {
            Far::NULL
        }
        fn sprite_get_10f0_4557(&mut self, _: [u16; 4], _: u16) -> u16 {
            0
        }
        fn rects_intersect_1118_0de0(&mut self, _: Far, _: Far, _: Far) -> u16 {
            0
        }
        fn scroll_metric_10c0_09c3(&mut self, _: Far, _: u32, _: Far, _: u16, _: Far) -> u16 {
            0
        }
        fn tag_register_10c0_1302(&mut self, _: u32, _: u16) -> Far {
            Far::NULL
        }
        fn res_fetch_1018_14d8(&mut self, _: u32, _: u16) -> Far {
            Far::NULL
        }
        fn rope_len_1120_0e33(&mut self, _: Far) -> u32 {
            0
        }
        fn rope_lock_1120_0fd1(&mut self, _: Far) -> Far {
            Far::NULL
        }
        fn cell_alloc_10a8_04ae(&mut self, _: u32) -> Far {
            Far::NULL
        }
        fn heap_tight_1120_0284(&mut self) -> u16 {
            0
        }
        fn local_1008_0xee(&mut self, _: Far) -> u16 {
            0
        }
        fn local_1008_0x1fa(&mut self) -> u16 {
            0
        }
        fn local_1008_0x177(&mut self, _: Far, _: u16, _: u32) -> u16 {
            0
        }
        fn item_rect_1068_0c92(&mut self, _: Far) -> Far {
            Far::NULL
        }
        fn item_dur_1068_0d30(&mut self, _: Far) -> Far {
            Far::NULL
        }
        fn body_rec_1068_0bad(&mut self, _: Far) -> Far {
            Far::NULL
        }
        fn measure_1098_2d2b(&mut self, _: Far, _: Far, _: Far, _: u32, _: u16) -> u16 {
            0
        }
        fn line_measure_1090_06d7(&mut self, _: u16, _: u16, _: Far, _: u16, _: u16, _: u16) -> u16 {
            0
        }
        fn caption_1090_0860(
            &mut self,
            _: Far,
            _: u16,
            _: Far,
            _: u16,
            _: Far,
            _: u16,
            _: u32,
            _: u16,
            _: Far,
            _: u16,
        ) {
        }
        fn render_1030_0a34(&mut self, _: u32, _: Far, _: u32, _: u32, _: Far, _: u32, _: Far, _: Far) {}
        fn caption_layout_1090_104e(
            &mut self,
            _: Far,
            _: u16,
            _: u16,
            _: u16,
            _: u16,
            _: u32,
            _: u16,
            _: u16,
            _: u16,
            _: u16,
            _: u32,
            _: u16,
            _: u32,
        ) {
        }
        fn open_file(&mut self, _: Far, _: Far, _: u16) -> u16 {
            0
        }
        fn free_1000_4a8f(&mut self, _: Far, _: u16) {}
        fn far_copy_1000_480f(&mut self, _: Far, _: Far, _: u16) {}
        fn push_by_value_1000_4831(&mut self, _: Far, _: u16) {}
        fn free_1000_40be(&mut self, _: Far) {}
        fn fmt_1000_32f7(&mut self, _: Far, _: Far, _: u16) {}
        fn abort_1120_15b5(&mut self) {}
        fn engine_api_1080_00f6(&mut self) {}
        fn engine_api_1080_0127(&mut self) {}
        fn spec_set_1080_05af(&mut self, _: Far, _: Far, _: u16) {}
        fn wave_clear_10f0_24b9(&mut self, _: u16, _: u16, _: u16) {}
        fn clip_get_1098_04fb(&mut self, _: Far) {}
        fn scroll_bounds_1128_1470(&mut self, _: Far, _: Far, _: Far) {}
        fn dirty_add_1128_1390(&mut self, _: Far, _: u32, _: u16) {}
        fn dirty_end_1128_1402(&mut self, _: Far, _: u32, _: u16) {}
        fn idle_pump_1018_0717(&mut self, _: Far, _: u16, _: u16, _: u16, _: u16, _: u16, _: u16) {}
        fn rope_unlock_1120_0fe6(&mut self, _: Far) {}
        fn rope_free_10c0_1450(&mut self, _: Far) {}
        fn handle_free_1120_0833(&mut self, _: u16, _: u16) {}
        fn handle_drop_1120_0ddd(&mut self, _: u16, _: u16) {}
        fn cell_grow_10a8_03b1(&mut self, _: Far, _: u32) {}
        fn walk_scan_1068_1980(&mut self, _: Far, _: Far, _: u16) {}
        fn measure_fold_1098_2b8f(&mut self, _: Far, _: Far, _: u32, _: Far) {}
        fn render_post_1030_1e95(&mut self, _: u32, _: u32, _: Far, _: Far) {}
        fn slot_init_1090_0000(&mut self, _: Far, _: Far) {}
        fn slot_post_1090_003a(&mut self, _: Far) {}
        fn cult_handler_1100_05fc(&mut self, _: Far) {}
        fn path_build_1118_009e(&mut self, _: Far, _: Far) {}
        fn idle_10b0_0c15(&mut self, _: u16) {}
        fn idle_10b0_0c3b(&mut self) {}
        fn idle_10b0_0d1a(&mut self) {}
        fn delete_object_69(&mut self, _: u16) {}
        fn popup_defer_1080_05e7(&mut self, _: Far) {}
        fn sysmenu_10e0_0bd2(&mut self) {}

        // ---- recorded ----
        fn throw_1050_19ba(&mut self, w: u16, a: Far, b: Far) {
            self.ev.push(format!("throw19ba({w},{},{})", fs(a), fs(b)));
        }
        fn show_window_42(&mut self, hwnd: u16, cmd: u16) {
            self.ev.push(format!("show42({hwnd},{cmd})"));
        }
        fn destroy_window_53(&mut self, hwnd: u16) {
            self.ev.push(format!("destroy53({hwnd})"));
        }
        fn register_class_user_57(&mut self, wc: Far) -> u16 {
            self.ev.push(format!("register_class({})", fs(wc)));
            self.class_atom
        }
        fn load_cursor_user_173(&mut self, hinst: u16, id: u32) -> u16 {
            self.ev.push(format!("load_cursor({hinst},{id:#x})"));
            self.cursor_rv
        }
        fn create_font_indirect_gdi_57(&mut self, lf: Far) -> u16 {
            self.ev.push(format!("create_font({})", fs(lf)));
            self.font_rv
        }
        fn user_ord_28(&mut self, a: u16, rect: Far) -> u16 {
            self.ev.push(format!("user28({a},{})", fs(rect)));
            0
        }
        fn user_ord_157(&mut self, a: u16) -> u16 {
            self.ev.push(format!("user157({a})"));
            0
        }
        fn get_desktop_window_user_286(&mut self) -> u16 {
            self.ev.push("desktop286".into());
            0x11
        }
        fn get_dc_user_32(&mut self, hwnd: u16, out: Far) -> u16 {
            self.ev.push(format!("getdc32({hwnd},{})", fs(out)));
            0x22
        }
        fn create_window_user_41(
            &mut self,
            class: Far,
            text: Far,
            style: u32,
            x: u16,
            y: u16,
            w: u16,
            h: u16,
            parent: u16,
            id: u16,
            hinst: u16,
            param: u32,
        ) -> u16 {
            self.ev.push(format!(
                "create41({},{},{style:#x},{x},{y},{w},{h},{parent},{id},{hinst},{param})",
                fs(class),
                fs(text)
            ));
            let i = self.next_ctl;
            self.next_ctl += 1;
            self.ctl_rvs.get(i).copied().unwrap_or(0)
        }
        fn create_window_ex_user_452(
            &mut self,
            exstyle: u32,
            class: Far,
            text: Far,
            style: u32,
            x: u16,
            y: u16,
            w: u16,
            h: u16,
            parent: u16,
            menu: u16,
            hinst: u16,
            param: u32,
        ) -> u16 {
            self.ev.push(format!(
                "createex452({exstyle},{},{},{style:#x},{x},{y},{w},{h},{parent},{menu},{hinst},{param})",
                fs(class),
                fs(text)
            ));
            self.client_rv
        }
        fn set_window_long_user_136(&mut self, hwnd: u16, idx: u16, v: Far) -> u16 {
            self.ev.push(format!("setlong136({hwnd},{idx},{})", fs(v)));
            0
        }
        fn send_message_user_111(&mut self, hwnd: u16, msg: u16, wparam: u16, lparam: u32) -> u32 {
            self.ev
                .push(format!("send111({hwnd},{msg:#x},{wparam},{lparam})"));
            0
        }
        fn update_window_user_124(&mut self, hwnd: u16) {
            self.ev.push(format!("update124({hwnd})"));
        }
        fn user_ord_19(&mut self) -> u16 {
            self.ev.push("user19".into());
            0
        }
        fn user_ord_10(&mut self, hwnd: u16, a: u16, b: u16, c: u32) -> u16 {
            self.ev.push(format!("user10({hwnd},{a:#x},{b:#x},{c})"));
            self.ord10_rv
        }
        fn user_ord_13(&mut self) -> u32 {
            self.ev.push("user13".into());
            0
        }
        fn get_message_user_108(&mut self, msg: Far, hwnd: u16, min: u16, max: u16) -> u16 {
            self.ev.push(format!("getmsg({},{hwnd},{min},{max})", fs(msg)));
            self.getmsg_n += 1;
            if self.smoke && self.getmsg_n >= 2 {
                panic!("bbd pump spin: the inert host never zeroes [0x3306]");
            }
            self.getmsg
        }
        fn user_ord_90(&mut self, msg: Far, hwnd: u16) -> u16 {
            self.ev.push(format!("user90({},{hwnd})", fs(msg)));
            self.ord90_rv
        }
        fn user_ord_113(&mut self, msg: Far) {
            self.ev.push(format!("user113({})", fs(msg)));
        }
        fn user_ord_114(&mut self, msg: Far) {
            self.ev.push(format!("user114({})", fs(msg)));
        }
        fn fatal_app_exit_kernel_137(&mut self, action: u16, text: Far) {
            self.ev.push(format!("fatal137({action},{})", fs(text)));
        }
        fn memset_1000_1410(&mut self, dst: Far, val: u16, len: u16) {
            self.ev.push(format!("memset1410({},{val},{len})", fs(dst)));
        }
        fn dup_1000_14f8(&mut self, s: Far, n: u16) -> Far {
            self.ev.push(format!("dup14f8({},{n})", fs(s)));
            self.dup_rv
        }
        fn strncpy_1000_1600(&mut self, dst: Far, src: Far, n: u16) {
            self.ev
                .push(format!("strncpy1600({},{},{n})", fs(dst), fs(src)));
        }
        fn get_system_metrics_179(&mut self, idx: u16) -> u16 {
            self.metric_calls.push(idx);
            self.metrics.get(&idx).copied().unwrap_or(0)
        }
        fn spec_gate_1080_0575(&mut self, a: u16, b: u16) -> u16 {
            self.ev.push(format!("gate0575({a:x}:{b:x})"));
            self.gate_rv
        }
        fn mac_window_10a0_1241(&mut self) -> u16 {
            self.tool_calls += 1;
            self.tool_rv
        }
        fn cell_alloc_10a8_060b(&mut self, bytes: u32) -> Far {
            let i = self.alloc_cursor;
            let rv = self.allocs.get(i).copied().unwrap_or(Far::NULL);
            self.ev
                .push(format!("alloc60b({bytes})={}", fs(rv)));
            self.alloc_cursor += 1;
            rv
        }
        fn ctl_chk_10c0_082f(&mut self, rec: Far, idx: u16) {
            self.ev.push(format!("ctlchk82f({}, {idx})", fs(rec)));
        }
        fn set_focus_user_22(&mut self, hwnd: u16) -> u16 {
            self.ev.push(format!("setfocus22({hwnd})"));
            0
        }
        fn cite_10c0_02ec(
            &mut self,
            rect: Far,
            di: u16,
            text: Far,
            id: u16,
            rec: Far,
            lit: Far,
            d5: u32,
            d4: u32,
            hinst: u16,
            hwnd: u16,
            zero: u16,
        ) -> Far {
            self.ev.push(format!(
                "c02ec({},{di},{},{id},{},{},{d5},{d4},{hinst},{hwnd},{zero})",
                fs(rect),
                fs(text),
                fs(rec),
                fs(lit)
            ));
            self.c02ec_rv
        }
        fn cite_10c0_0512(&mut self, rec16: Far) -> u16 {
            self.ev.push(format!("c0512({})", fs(rec16)));
            self.c0512_rv
        }
    }

    /// The doc plant: rec 0x7000:0x9000 → holder 0x6000:0x0200, grp
    /// 0x6000:0x0400, things 0x6000:0x1000; hinst [0x341c] = 0x4ab0.
    fn plant_doc(m: &mut FarMem) -> (Far, Far, Far) {
        let rec = f(0x9000, 0x7000);
        m.set_d(rec.disp(8), 0x6000_0200);
        m.set_d(rec.disp(0xc), 0x6000_0400);
        m.set_d(rec.disp(0x10), 0x6000_1000);
        m.set_w(dg(0x341c), 0x4ab0);
        (rec, f(0x0200, 0x6000), f(0x0400, 0x6000))
    }

    fn spin_result(
        h: Bb,
        m: &mut FarMem,
        rec: Far,
    ) -> (Result<u8, Box<dyn std::any::Any + Send>>, Bb) {
        let cell = std::cell::RefCell::new(h);
        let out = catch_unwind(AssertUnwindSafe(|| {
            FUN_1108_0bbd(&mut *cell.borrow_mut(), m, rec)
        }));
        (out, cell.into_inner())
    }

    fn spin_h() -> Bb {
        Bb {
            class_atom: 0x1234,
            cursor_rv: 0x0bad,
            font_rv: 0x0f00,
            tool_rv: 0x2222,
            client_rv: 0x4444,
            ctl_rvs: vec![0x3333],
            gate_rv: 1,
            ord10_rv: 0x63,
            smoke: true,
            metrics: [(7u16, 100u16), (8, 80)].into_iter().collect(),
            ..Default::default()
        }
    }

    /// The shared happy-path plant: grp rect (50,100)-(250,400), no
    /// taskbar style, empty thing list; the USER!32 work rect planted
    /// as the bbox (left, top, right, bottom) = (−2000, −2000, 2000,
    /// 2000) so the clamps no-op; holder+0x16 pre-set (the asm reads it
    /// before any write). Returns (rec, holder, grp).
    fn plant_happy(m: &mut FarMem) -> (Far, Far, Far) {
        let (rec, holder, grp) = plant_doc(m);
        m.set_w(grp.disp(8), 50);
        m.set_w(grp.disp(0xa), 100);
        m.set_w(grp.disp(0xc), 250);
        m.set_w(grp.disp(0xe), 400);
        m.set_w(grp.disp(0x16), 0);
        m.set_w(grp.disp(4), 0);
        m.set_w(holder.disp(0x16), 7);
        m.set_w(BBD_WORKRECT, 0xf830); // left = −2000
        m.set_w(BBD_WORKRECT.disp(2), 0xf830); // top = −2000
        m.set_w(BBD_WORKRECT.disp(4), 2000); // right
        m.set_w(BBD_WORKRECT.disp(6), 2000); // bottom
        (rec, holder, grp)
    }

    // -- the class frame + font + metric math (asm 0x0be9-0x104d) --
    #[test]
    fn bbd_frame_constants_and_metric_math() {
        let mut m = FarMem::default();
        let (rec, holder, _grp) = plant_happy(&mut m);
        let (out, h) = spin_result(spin_h(), &mut m, rec);
        assert!(out.is_err(), "the inert-host pump must spin: {}", h.evs());

        // class frame: [0x3308] = the RegisterClass atom
        assert_eq!(m.w(dg(0x3308)), 0x1234);
        let wc = BBD_WNDCLASS;
        assert_eq!(m.w(wc), 8); // style CS_DBLCLKS
        assert_eq!(m.w(wc.disp(2)), 0x020c); // wndproc off (load-patched)
        assert_eq!(m.w(wc.disp(4)), 0x1108); // wndproc seg (load-patched)
        assert_eq!(m.w(wc.disp(6)), 0); // cbClsExtra
        assert_eq!(m.w(wc.disp(8)), 4); // cbWndExtra
        assert_eq!(m.w(wc.disp(0xa)), 0x4ab0); // hInstance = [0x341c]
        assert_eq!(m.w(wc.disp(0xc)), 0); // hIcon
        assert_eq!(m.w(wc.disp(0xe)), 0x0bad); // LoadCursor(0, 0x7f00)
        assert_eq!(m.w(wc.disp(0x10)), 6); // hbrBackground
        assert_eq!(m.d(wc.disp(0x12)), 0); // menu 0:0
        assert_eq!(m.w(wc.disp(0x16)), 0x330a); // "blt db window class"
        assert_eq!(m.w(wc.disp(0x18)), DGROUP_SEG);
        // font: CreateFontIndirect(logfont) → [0x331e]
        assert_eq!(m.w(dg(0x331e)), 0x0f00);
        // rect math (origin = dword [0x3320] = 0 — unplanted here):
        // holder+0xe=100 +0x10=50 +0x12=400−100=300 +0x14=250−50=200;
        // x = 200+0 = 200; y = 7+0 = 7; fw = 100+4 = 104; fh = 80+4 = 84;
        // +0x14 = 200−104−1 = 95; +0x16 = 7−84−1 = −78;
        // +0x18 = 300+208+1 = 509; +0x1a = REWRITTEN +0x14 (95)+168+1 = 264
        assert_eq!(m.w(holder.disp(0x14)), 95);
        assert_eq!(m.w(holder.disp(0x16)), 0xffb2); // 7−84−1 = −78
        assert_eq!(m.w(holder.disp(0x18)), 509);
        assert_eq!(m.w(holder.disp(0x1a)), 264); // 95+168+1 (rewritten +0x14)
        assert_eq!(m.w(holder.disp(0x1c)), 104);
        assert_eq!(m.w(holder.disp(0x1e)), 84);
        assert_eq!(metric_indices(&h), vec![7, 8]); // no idx 4 (no 0xc00000)
        // windows: frame → holder+2, client → holder+0 and [0x3306]
        assert_eq!(m.w(holder), 0x4444);
        assert_eq!(m.w(holder.disp(2)), 0x3333);
        assert_eq!(m.w(dg(0x3306)), 0x4444);
        // the event script
        let s = h.evs();
        assert!(
            s.starts_with("load_cursor(0,0x7f00) | register_class(fffe:ff58) | "),
            "{s}"
        );
        assert!(s.contains("memset1410(fffe:ff72,0,50)"), "{s}");
        assert!(s.contains("create_font(fffe:ff84)"), "{s}");
        assert!(s.contains("user28(8738,fffe:ffda)"), "{s}"); // the origin ref
        assert!(
            s.contains("create41(1150:3350,1150:3357,0x80000000,95,65458,509,264,8738,0,19120,0)"),
            "{s}"
        );
        assert!(
            s.contains("update124(13107)"),
            "{s}"
        );
        assert!(
            s.contains(
                "createex452(1,1150:330a,1150:8940,0x82000080,95,65458,509,264,8738,0,19120,0)"
            ),
            "{s}"
        );
        assert!(s.contains("send111(17476,0x30,3840,0)"), "{s}");
        assert!(s.contains("setlong136(17476,0,7000:9000)"), "{s}");
        assert!(s.contains("show42(17476,5)"), "{s}");
        assert!(s.contains("user10(17476,0x63,0x6e,0)"), "{s}");
        assert!(!s.contains("setfocus22"), "{s}"); // no default-focus node
        assert_eq!(h.tool_calls, 6); // 0c53/cb0/cc0/f55/fe0/dba
        // the y word: 7 − 84 − 1 = −78 → the create y = 65434 ✓ (above)
    }

    fn metric_indices(h: &Bb) -> Vec<u16> {
        h.metric_calls.clone()
    }

    // -- the work-area clamp (asm 0x0ea1-0x0f2a; the rect is a bbox:
    // word0 = left, word1 = top, word2 = right, word3 = bottom) --
    #[test]
    fn bbd_workrect_clamp() {
        let mut m = FarMem::default();
        let (rec, holder, grp) = plant_doc(&mut m);
        m.set_w(grp.disp(8), 50);
        m.set_w(grp.disp(0xa), 100);
        m.set_w(grp.disp(0xc), 250);
        m.set_w(grp.disp(0xe), 400);
        m.set_w(grp.disp(0x16), 0);
        m.set_w(grp.disp(4), 0);
        m.set_w(holder.disp(0x16), 7);
        // work bbox (−2000, 0, 500, 480): the pre-clamp frame is
        // (95, −78, 604, 13) → r0 = 604 > right 500 → x −= 104 → −9;
        // btm0 = 13 ≤ 480; y = −78 < top 0 → y = 0; x = −9 ≥ left −2000
        m.set_w(BBD_WORKRECT, 0xf830); // left = −2000
        m.set_w(BBD_WORKRECT.disp(2), 0); // top = 0
        m.set_w(BBD_WORKRECT.disp(4), 500); // right = 500
        m.set_w(BBD_WORKRECT.disp(6), 480); // bottom = 480
        let (out, h) = spin_result(spin_h(), &mut m, rec);
        assert!(out.is_err());
        // +0x14 = 300+0 −104−1 = 195 → 195 − (604−500) = −9 = 0xfff7
        assert_eq!(m.w(holder.disp(0x14)), 0xfff7);
        // y = 7−84−1 = −78 → pulled to the top 0
        assert_eq!(m.w(holder.disp(0x16)), 0);
        assert!(
            h.evs().contains("create41(1150:3350,1150:3357,0x80000000,65527,0,509,264,8738,0,19120,0)"),
            "{}",
            h.evs()
        );
    }

    // -- the −1 centering paths (asm 0x0d47-0x0dd8 via 0xe0/0x104) --
    #[test]
    fn bbd_centering_minus_one_paths() {
        let mut m = FarMem::default();
        let (rec, holder, grp) = plant_doc(&mut m);
        // force every −1 branch: h=−1 (250−50 must wrap), x=−1, y=−1
        m.set_w(grp.disp(8), 0xffff);
        m.set_w(grp.disp(0xa), 0xffff);
        m.set_w(grp.disp(0xc), 0xfffe);
        m.set_w(grp.disp(0xe), 300);
        m.set_w(grp.disp(0x16), 0);
        m.set_w(grp.disp(4), 0);
        m.set_w(holder.disp(0x16), 0xffff);
        m.set_w(BBD_WORKRECT, 0xf830); // left = −2000
        m.set_w(BBD_WORKRECT.disp(2), 0xf830); // top = −2000
        m.set_w(BBD_WORKRECT.disp(4), 2000); // right
        m.set_w(BBD_WORKRECT.disp(6), 2000); // bottom
        let mut h = spin_h();
        h.metrics.insert(0, 320);
        h.metrics.insert(1, 240);
        let (out, h) = spin_result(h, &mut m, rec);
        assert!(out.is_err());
        // holder+0xe = −1, +0x10 = −1, +0x12 = 300−(−1) = 301, +0x14 = −2+1 = −1
        // x = 00e0(holder+0x12 = 301): (metrics0 320 − 301)/2 = 9
        // y = 0104(holder+0x14 = −1): (metrics1 240 − (−1))/2 = 241/2 = 120
        // +0x14 = 9−104−1 = −96 = 0xffa0; +0x16 = 120−84−1 = 35;
        // +0x18 = 301+208+1 = 510; +0x1a = −96+168+1 = 73
        assert_eq!(m.w(holder.disp(0x12)), 301);
        assert_eq!(m.w(holder.disp(0x14)), 0xffa0);
        assert_eq!(m.w(holder.disp(0x16)), 35);
        assert_eq!(m.w(holder.disp(0x18)), 510);
        assert_eq!(m.w(holder.disp(0x1a)), 73);
        assert!(h.metric_calls.contains(&0) && h.metric_calls.contains(&1));
        assert!(
            h.evs()
                .contains("create41(1150:3350,1150:3357,0x80000000,65440,35,510,73,8738,0,19120,0)"),
            "{}",
            h.evs()
        );
    }

    // -- RegisterClass failure → the bare 0 return (asm 0x0c58-0x0c5d) --
    #[test]
    fn bbd_register_class_fail() {
        let mut m = FarMem::default();
        let (rec, _, _) = plant_doc(&mut m);
        let h = Bb {
            class_atom: 0,
            ..Default::default()
        };
        let mut h = h;
        let ret = FUN_1108_0bbd(&mut h, &mut m, rec);
        assert_eq!(ret, 0);
        // the class frame: LoadCursor first, then RegisterClass — then
        // the bare return on the null atom
        assert_eq!(
            h.ev,
            vec!["load_cursor(0,0x7f00)".to_string(), "register_class(fffe:ff58)".to_string()]
        );
        assert_eq!(h.tool_calls, 1); // the dead 0x0c53 fetch
        assert_eq!(m.w(dg(0x3308)), 0);
        assert_eq!(m.w(dg(0x331e)), 0); // no font work
    }

    // -- the null client early-out (asm 0x1008-0x104d) --
    #[test]
    fn bbd_client_null_early_out() {
        let mut m = FarMem::default();
        let (rec, holder, _grp) = plant_happy(&mut m);
        let h = Bb {
            class_atom: 0x1234,
            ctl_rvs: vec![0x3333],
            client_rv: 0,
            ..Default::default()
        };
        let mut h = h;
        let ret = FUN_1108_0bbd(&mut h, &mut m, rec);
        assert_eq!(ret, 0);
        assert_eq!(m.w(holder), 0);
        assert_eq!(m.w(holder.disp(2)), 0x3333); // the frame still landed
        assert_eq!(m.w(dg(0x3306)), 0); // untouched
        let s = h.evs();
        assert!(!s.contains("send111"), "{s}");
        assert!(!s.contains("setlong136"), "{s}");
        assert!(!s.contains("getmsg"), "{s}"); // no pump
    }

    // -- the loader walk over a synthetic 3-node list (asm 0x1062-0x1d63) --
    #[test]
    fn bbd_loader_walk_three_nodes() {
        let mut m = FarMem::default();
        let (rec, _holder, grp) = plant_happy(&mut m);
        m.set_w(grp.disp(4), 3);
        let base = 0x1000u16;
        // the stride: the next node = node + [node] + 2 — node2 sits at
        // 0x1000 + 0x2a + 2 = 0x102c, node3 at 0x102c + 0x30 + 2 = 0x105e
        // node1 @0x1000: op 0x0d CHECKBOX-measure BUTTON, id 7, flags 0x400
        m.set_w(f(base, 0x6000), 0x2a);
        m.set_w(f(base + 0xa, 0x6000), 7);
        m.set_w(f(base + 0xe, 0x6000), 0x0d);
        m.set_d(f(base + 0x14, 0x6000), 0x0400);
        m.set_w(f(base + 0x1c, 0x6000), 10);
        m.set_w(f(base + 0x1e, 0x6000), 20);
        m.set_w(f(base + 0x20, 0x6000), 60);
        m.set_w(f(base + 0x22, 0x6000), 44);
        // node2 @0x102c: op 0x12 LISTBOX, id 8, flags 0x30 (bits 5+4)
        let n2 = base + 0x2c;
        m.set_w(f(n2, 0x6000), 0x30);
        m.set_w(f(n2 + 0xa, 0x6000), 8);
        m.set_w(f(n2 + 0xe, 0x6000), 0x12);
        m.set_d(f(n2 + 0x14, 0x6000), 0x30);
        m.set_w(f(n2 + 0x1c, 0x6000), 30);
        m.set_w(f(n2 + 0x1e, 0x6000), 40);
        m.set_w(f(n2 + 0x20, 0x6000), 90);
        m.set_w(f(n2 + 0x22, 0x6000), 84);
        // node3 @0x105e: op 0x0c branch-D BUTTON, id 9, anchor 5
        let n3 = n2 + 0x32;
        m.set_w(f(n3, 0x6000), 0x28);
        m.set_w(f(n3 + 0xa, 0x6000), 9);
        m.set_w(f(n3 + 0xc, 0x6000), 5);
        m.set_w(f(n3 + 0xe, 0x6000), 0x0c);
        m.set_w(f(n3 + 0x1c, 0x6000), 14);
        m.set_w(f(n3 + 0x1e, 0x6000), 24);
        m.set_w(f(n3 + 0x20, 0x6000), 50);
        m.set_w(f(n3 + 0x22, 0x6000), 78);
        let allocs = [f(0x100, 0x5000), f(0x120, 0x5000), f(0x140, 0x5000)];
        let (out, h) = spin_result(
            spin_h()
            .with_ctls(&[0x1111, 0x2222, 0x3333, 0x4444])
            .with_allocs(&allocs),
            &mut m,
            rec,
        );
        assert!(out.is_err(), "{}", h.evs());
        let s = h.evs();
        // three 0x16 (22-byte) allocs, each stored at node+4
        assert_eq!(s.matches("alloc60b(22)=").count(), 3, "{s}");
        assert_eq!(m.d(f(0x1004, 0x6000)), 0x5000_0100);
        assert_eq!(m.d(f(n2 + 4, 0x6000)), 0x5000_0120);
        assert_eq!(m.d(f(n3 + 4, 0x6000)), 0x5000_0140);
        // node1: rec16 (24,14,24,50); style 0x44000023 (flags ah&4 → 0x20);
        // class ds:0x33b2; parent = the client; BM_SETCHECK suppressed
        // (rec16+0x10 = 14, bit 0x8000 clear)
        assert!(
            s.contains("create41(1150:33b2,1150:8940,0x44000023,24,14,24,50,17476,7,19120,0)"),
            "{s}"
        );
        assert!(s.contains("send111(8738,0x30,3840,0)"), "{s}");
        assert!(s.contains("show42(8738,5)"), "{s}");
        assert!(!s.contains("send111(8738,0x401"), "{s}");
        // node2: rec16 (44,34,44,60); measure (0,-1,0,0) → y −(−1) = 35;
        // style 0x44a00041|0x808|2 = 0x44a0084b; NULL text LISTBOX
        assert!(
            s.contains("create41(1150:33ce,0:0,0x44a0084b,44,35,44,60,17476,8,19120,0)"),
            "{s}"
        );
        assert!(s.contains("show42(13107,5)"), "{s}");
        // node3: rec16 (28,18,54,36); anchor 5 → |0x20000; measure (2,0,0,0)
        // → x = 28−2 = 26; style 0x54000000|0x20000; class ds:0x33a2
        assert!(
            s.contains("create41(1150:33a2,1150:8940,0x54020000,26,18,54,36,17476,9,19120,0)"),
            "{s}"
        );
        // the default-focus pick: node1's rec16+0x14 = 50 has bit 1 → 0x2222
        assert!(s.contains("setfocus22(8738)"), "{s}");
        assert_eq!(s.matches("setfocus22").count(), 1, "{s}");
    }

    // -- the alloc-null FatalAppExit fall-through (asm 0x108c-0x10a1) --
    #[test]
    fn bbd_alloc_null_falls_through() {
        let mut m = FarMem::default();
        let (rec, holder, grp) = plant_doc(&mut m);
        m.set_w(grp.disp(4), 1);
        m.set_w(f(0x1000, 0x6000), 6); // node len 6
        m.set_w(f(0x100e, 0x6000), 0x03); // op 3 → the no-op case
        // gate 0 → the destroy exit (no pump)
        let mut h = Bb {
            class_atom: 0x1234,
            ctl_rvs: vec![0x3333],
            client_rv: 0x4444,
            gate_rv: 0,
            metrics: [(7u16, 100u16), (8, 80)].into_iter().collect(),
            ..Default::default()
        };
        let ret = FUN_1108_0bbd(&mut h, &mut m, rec);
        assert_eq!(ret, 0);
        let s = h.evs();
        assert!(
            s.contains("fatal137(0,1150:3358)"),
            "the FatalAppExit text = 'Unable to allocate memory (sDlogCreate)': {s}"
        );
        // the asm falls through: the loop tail still ran, the destroy
        // path closed both hwnds
        assert!(s.contains("destroy53(17476)"), "{s}");
        assert!(s.contains("destroy53(13107)"), "{s}");
        assert_eq!(m.w(holder), 0);
        assert_eq!(m.w(dg(0x3306)), 0);
    }

    // -- the throw on the atom mismatch (asm 0x1da3-0x1db7) --
    #[test]
    fn bbd_atom_mismatch_throws() {
        let mut m = FarMem::default();
        let (rec, _holder, _grp) = plant_happy(&mut m);
        let mut h = spin_h();
        h.ord10_rv = 0; // ≠ 0x63 → throw(0, "DLOG", "Dialog timer not set")
        let (out, h) = spin_result(h, &mut m, rec);
        assert!(out.is_err());
        assert!(
            h.evs().contains("throw19ba(0,1150:3413,1150:33fe)"),
            "{}",
            h.evs()
        );
    }

    // -- the spec-gate destroy exit (asm 0x1d6f-0x1ef7) --
    #[test]
    fn bbd_gate_zero_destroys() {
        let mut m = FarMem::default();
        let (rec, holder, _grp) = plant_happy(&mut m);
        let mut h = spin_h();
        h.gate_rv = 0;
        h.smoke = false;
        let ret = FUN_1108_0bbd(&mut h, &mut m, rec);
        assert_eq!(ret, 0);
        let s = h.evs();
        assert!(s.contains("gate0575(9000:7000)"), "{s}");
        assert!(s.contains("destroy53(17476)"), "{s}");
        assert!(s.contains("destroy53(13107)"), "{s}");
        assert_eq!(m.w(holder), 0);
        assert_eq!(m.w(dg(0x3306)), 0);
        assert!(!s.contains("getmsg"), "{s}"); // the pump never ran
        assert!(!s.contains("show42(17476,5)"), "{s}"); // no reveal
    }

    // -- the op-0x1a sub-dialog case (asm 0x1122-0x1304) --
    #[test]
    fn bbd_op1a_subdialog() {
        let mut m = FarMem::default();
        let (rec, _holder, grp) = plant_doc(&mut m);
        m.set_w(grp.disp(4), 1);
        let base = 0x1000u16;
        m.set_w(f(base, 0x6000), 0x2e);
        m.set_w(f(base + 0xa, 0x6000), 3); // id
        m.set_w(f(base + 0xe, 0x6000), 0x1a);
        m.set_w(f(base + 0x1c, 0x6000), 10);
        m.set_w(f(base + 0x1e, 0x6000), 20);
        m.set_w(f(base + 0x20, 0x6000), 70);
        m.set_w(f(base + 0x22, 0x6000), 50);
        m.set_w(f(base + 0x24, 0x6000), 7); // di
        m.set_w(f(base + 0x26, 0x6000), 5); // count
        // "ab\cd": the backslash clears the 0xaa8 first-segment flag so
        // the trailing "cd" flushes → di = 2 ≠ 0 → the ctl_chk gate fires
        for (i, b) in b"ab\\cd".iter().enumerate() {
            m.set_b(f(base + 0x28 + i as u16, 0x6000), *b);
        }
        m.set_b(f(0x0800, 0x6000), 0xff); // the dup target byte
        let mut h = Bb {
            class_atom: 0x1234,
            cursor_rv: 0x0bad,
            font_rv: 0x0f00,
            tool_rv: 0x2222,
            client_rv: 0x4444,
            gate_rv: 0,
            metrics: [(7u16, 100u16), (8, 80)].into_iter().collect(),
            allocs: vec![f(0x100, 0x5000)],
            dup_rv: f(0x0800, 0x6000),
            c02ec_rv: f(0x0900, 0x6000),
            c0512_rv: 0x7777,
            aa8_rv: 2,
            ..Default::default()
        };
        let ret = FUN_1108_0bbd(&mut h, &mut m, rec);
        assert_eq!(ret, 0);
        let s = h.evs();
        // the bounded copy + NUL + dup
        assert!(s.contains("strncpy1600(fffe:ff0e,6000:1028,5)"), "{s}");
        assert_eq!(m.b(f(0x0800, 0x6000)), 0); // *dup = 0
        // the rect block (y, x, y+h, x+w) after the POPUP measure
        assert_eq!(m.w(BBD_RECT), 14);
        assert_eq!(m.w(BBD_RECT.disp(2)), 24);
        assert_eq!(m.w(BBD_RECT.disp(4)), 74); // 60+14
        assert_eq!(m.w(BBD_RECT.disp(6)), 54); // 30+24
        // the 17-word cite with the 10c0:0000 literal
        assert!(
            s.contains("c02ec(fffe:ffc6,7,fffe:ff0e,3,7000:9000,10c0:0,0,0,19120,17476,0)"),
            "{s}"
        );
        assert_eq!(
            m.d(f(0x104, 0x5000)),
            0x6000_0900,
            "rec16+4 = the result far; node+4 = {:x} alloc-ev {:?}",
            m.d(f(0x1004, 0x6000)),
            h.ev.iter().filter(|e| e.starts_with("alloc60b")).collect::<Vec<_>>()
        ); // *(rec16+4) = the result far
        assert_eq!(m.d(f(0x1004, 0x6000)), 0x5000_0100); // node+4 = the alloc far
        assert!(s.contains("c0512(6000:900)"), "{s}");
        assert_eq!(m.w(f(0x100, 0x5000)), 0x7777); // rec16+0 = the hwnd
        assert!(s.contains("send111(30583,0x30,3840,0)"), "{s}");
        assert!(s.contains("show42(30583,5)"), "{s}");
        // 0xaa8 found segments → the ctl_chk delete on the result far
        assert!(s.contains("ctlchk82f(6000:900, 1)"), "{s}");
        // rec16+0x14 = 60 → bit 1 clear → no default focus
        assert!(!s.contains("setfocus22"), "{s}");
    }

    // -- the pump dispatch path (asm 0x1dfe-0x1e6b, client-ancestor hit) --
    #[test]
    fn bbd_pump_dispatch_path() {
        let mut m = FarMem::default();
        let (rec, _holder, _grp) = plant_happy(&mut m);
        // the MSG the real GetMessage would have filled: hwnd 0, id 0x102
        m.set_w(BBD_MSG, 0);
        m.set_w(BBD_MSG.disp(2), 0x102);
        let mut h = spin_h();
        h.getmsg = 1; // the first call returns "got one"
        let (out, h) = spin_result(h, &mut m, rec);
        assert!(out.is_err()); // the spin on the 2nd getmsg
        let s = h.evs();
        // b82(client, 0) → false (a==0 → false per the 0b82 walk);
        // b82(tool, 0) → false → the 0x1e4a dispatch band
        assert!(s.contains("user90(fffe:ffa4,17476)"), "{s}");
        assert!(s.contains("user113(fffe:ffa4)"), "{s}");
        assert!(s.contains("user114(fffe:ffa4)"), "{s}");
    }

    // -- the pump swallow path (asm 0x1e0f-0x1e48, sys-key ranges) --
    #[test]
    fn bbd_pump_swallow_path() {
        let mut m = FarMem::default();
        let (rec, _holder, _grp) = plant_happy(&mut m);
        m.set_w(BBD_MSG, 0x2222); // MSG.hwnd = the Mac window (tool3)
        m.set_w(BBD_MSG.disp(2), 0x105); // in [0x100, 0x108]
        let mut h = spin_h();
        h.getmsg = 1;
        let (out, h) = spin_result(h, &mut m, rec);
        assert!(out.is_err());
        let s = h.evs();
        // b82(client, 0x2222) → the parent walk dies at 0 → false;
        // b82(tool3, 0x2222) → a == b → true → 0x105 swallowed → continue
        assert!(!s.contains("user90"), "{s}");
        assert!(!s.contains("user113"), "{s}");
        assert!(!s.contains("user114"), "{s}");
        assert_eq!(s.matches("getmsg").count(), 2, "{s}"); // no dispatch loop
    }

    // -- the pump GetMessage-false continuation (asm 0x1df8 `je 0x1ebb`) --
    // getmsg==0 → `continue`: the `while [0x3306] != 0` condition is
    // re-checked (0x3306 = the client, nonzero) and GetMessage is called
    // again; no dispatch band runs. Pins the FALSE leg distinct from the
    // getmsg==1 dispatch path (the 2nd getmsg panics under the smoke).
    #[test]
    fn bbd_pump_getmsg_false_continues() {
        let mut m = FarMem::default();
        let (rec, _holder, _grp) = plant_happy(&mut m);
        let mut h = spin_h();
        h.getmsg = 0; // the inert host's FALSE: the loop must continue
        let (out, h) = spin_result(h, &mut m, rec);
        assert!(out.is_err()); // the spin on the 2nd getmsg
        let s = h.evs();
        // the false return never reaches the 0x1e4a dispatch band
        assert!(!s.contains("user90"), "{s}");
        assert!(!s.contains("user113"), "{s}");
        assert!(!s.contains("user114"), "{s}");
        // the condition re-check fired: a 2nd GetMessage before the panic
        assert_eq!(s.matches("getmsg").count(), 2, "{s}");
    }

    // -- the client-self ancestor leg (asm 0x1dfe-0x1e1c → 0x1e4a) --
    // b82(client, mh) with mh == the client: `or si,si` (nonzero) then
    // `cmp si,di` equal → true on the FIRST leg, straight to dispatch —
    // no swallow band. The 2nd b82 (tool3) is never consulted.
    #[test]
    fn bbd_pump_client_self_dispatch() {
        let mut m = FarMem::default();
        let (rec, _holder, _grp) = plant_happy(&mut m);
        m.set_w(BBD_MSG, 0x4444); // MSG.hwnd == the client (0x4444)
        m.set_w(BBD_MSG.disp(2), 0x201); // an out-of-range id (no swallow)
        let mut h = spin_h();
        h.getmsg = 1;
        let (out, h) = spin_result(h, &mut m, rec);
        assert!(out.is_err()); // the spin on the 2nd getmsg
        let s = h.evs();
        // the client-self leg lands the 0x1e4a dispatch (ord90 == 0 → 113/114)
        assert!(s.contains("user90(fffe:ffa4,17476)"), "{s}");
        assert!(s.contains("user113(fffe:ffa4)"), "{s}");
        assert!(s.contains("user114(fffe:ffa4)"), "{s}");
        assert_eq!(s.matches("getmsg").count(), 2, "{s}");
    }

    // -- the dispatch suppression on ord90 != 0 (asm 0x1e4a-0x1e6b) --
    // user_ord_90 returns nonzero → the `if == 0` guard is false → the
    // user113/user114 pair is skipped; the loop still re-polls getmsg.
    #[test]
    fn bbd_pump_90_nonzero_suppresses() {
        let mut m = FarMem::default();
        let (rec, _holder, _grp) = plant_happy(&mut m);
        m.set_w(BBD_MSG, 0); // MSG.hwnd 0: both b82 legs false → fall-through
        m.set_w(BBD_MSG.disp(2), 0x201);
        let mut h = spin_h();
        h.getmsg = 1;
        h.ord90_rv = 1; // nonzero → suppress user113/user114
        let (out, h) = spin_result(h, &mut m, rec);
        assert!(out.is_err()); // the spin on the 2nd getmsg
        let s = h.evs();
        assert!(s.contains("user90(fffe:ffa4,17476)"), "{s}");
        assert!(!s.contains("user113"), "{s}");
        assert!(!s.contains("user114"), "{s}");
        assert_eq!(s.matches("getmsg").count(), 2, "{s}");
    }

}

// ---------------------------------------------------------------------------
// SDLOGWINPROC fixtures (hand-computed against the raw asm 0x20c..0xa22).
// Node layout mirrors the group law the 0128/01a1 scans read: stride =
// [node]+2 (0x16+2 = 0x18), +4 ctrl far, +0xa item id, +0xc group,
// +0xe op, +0x14 flags dword; count = [[rec+0xc]]+4; per-node ctrls at
// 0x3000:0xa00+k*0x20. The spec sites record the raw four words
// ([rec+0x24], [rec+0x22], rec.seg, rec.off) the landed fun_1080_05af
// would forward to api slot +0x74.
// ---------------------------------------------------------------------------

#[cfg(test)]
mod sdlog_tests {
    use super::*;

    const REC: Far = Far {
        off: 0x100,
        seg: 0x4000,
    };
    const HEAD: Far = Far {
        off: 0x800,
        seg: 0x3000,
    };

    fn f(o: u16, s: u16) -> Far {
        Far { off: o, seg: s }
    }
    fn fs(p: Far) -> String {
        format!("{:x}:{:x}", p.seg, p.off)
    }
    fn pk(o: u16, s: u16) -> u32 {
        u32::from(o) | u32::from(s) << 16
    }

    /// (op, item id, group id, flags dword, inner ctrl hwnd)
    type Node = (u16, u16, u16, u32, u16);

    fn plant(m: &mut FarMem, nodes: &[Node]) {
        m.set_d(REC.disp(0xc), pk(HEAD.off, HEAD.seg));
        m.set_w(HEAD.disp(4), nodes.len() as u16);
        let mut cur = 0x900u16;
        for (k, &(op, id, group, flags, ctrl0)) in nodes.iter().enumerate() {
            let n = f(cur, 0x3000);
            let c = f(0xa00 + (k as u16) * 0x20, 0x3000);
            m.set_w(n, 0x16);
            m.set_d(n.disp(4), pk(c.off, c.seg));
            m.set_w(n.disp(0xa), id);
            m.set_w(n.disp(0xc), group);
            m.set_w(n.disp(0xe), op);
            m.set_d(n.disp(0x14), flags);
            m.set_w(c, ctrl0); // [ctrl+0] — the 0128 key
            m.set_w(c.disp(8), 0x11); // [ctrl+8] sel
            m.set_w(c.disp(0xa), 0x22); // [ctrl+0xa] sel
            m.set_w(c.disp(0xc), 0x33); // [ctrl+0xc] sel
            m.set_w(c.disp(0x12), 0x1c8); // [ctrl+0x12]
            m.set_w(c.disp(0x14), 0x30); // [ctrl+0x14]
            cur += 0x18;
        }
        m.set_d(REC.disp(0x10), pk(0x900, 0x3000));
    }

    struct Sx {
        ev: Vec<String>,
        gwl: Far,
        set_timer_rv: u16,
        defwp_rv: u16,
        ps_hdc: u16,
        b24: Far,
        brush: Far,
    }

    impl Default for Sx {
        fn default() -> Self {
            Sx {
                ev: Vec::new(),
                gwl: REC,
                set_timer_rv: 0x63,
                defwp_rv: 0,
                ps_hdc: 0x21,
                b24: f(0x30, 0x5000),
                brush: f(0x40, 0x5100),
            }
        }
    }

    impl Sx {
        fn evs(&self) -> String {
            self.ev.join(" | ")
        }
    }

    impl Hh16TailsHost for Sx {
        // ---- required seams unused by this band (inert) ----
        fn stricmp_1000_1598(&mut self, _: Far, _: Far) -> u16 {
            0
        }
        fn alloc_1000_41b4(&mut self, _: u16) -> Far {
            Far::NULL
        }
        fn sprite_get_10f0_4557(&mut self, _: [u16; 4], _: u16) -> u16 {
            0
        }
        fn rects_intersect_1118_0de0(&mut self, _: Far, _: Far, _: Far) -> u16 {
            0
        }
        fn scroll_metric_10c0_09c3(
            &mut self,
            _: Far,
            _: u32,
            _: Far,
            _: u16,
            _: Far,
        ) -> u16 {
            0
        }
        fn tag_register_10c0_1302(&mut self, _: u32, _: u16) -> Far {
            Far::NULL
        }
        fn res_fetch_1018_14d8(&mut self, _: u32, _: u16) -> Far {
            Far::NULL
        }
        fn rope_len_1120_0e33(&mut self, _: Far) -> u32 {
            0
        }
        fn rope_lock_1120_0fd1(&mut self, _: Far) -> Far {
            Far::NULL
        }
        fn cell_alloc_10a8_04ae(&mut self, _: u32) -> Far {
            Far::NULL
        }
        fn heap_tight_1120_0284(&mut self) -> u16 {
            0
        }
        fn local_1008_0xee(&mut self, _: Far) -> u16 {
            0
        }
        fn local_1008_0x1fa(&mut self) -> u16 {
            0
        }
        fn local_1008_0x177(&mut self, _: Far, _: u16, _: u32) -> u16 {
            0
        }
        fn item_rect_1068_0c92(&mut self, _: Far) -> Far {
            Far::NULL
        }
        fn item_dur_1068_0d30(&mut self, _: Far) -> Far {
            Far::NULL
        }
        fn body_rec_1068_0bad(&mut self, _: Far) -> Far {
            Far::NULL
        }
        fn measure_1098_2d2b(&mut self, _: Far, _: Far, _: Far, _: u32, _: u16) -> u16 {
            0
        }
        fn line_measure_1090_06d7(&mut self, _: u16, _: u16, _: Far, _: u16, _: u16, _: u16) -> u16 {
            0
        }
        fn caption_1090_0860(
            &mut self,
            _: Far,
            _: u16,
            _: Far,
            _: u16,
            _: Far,
            _: u16,
            _: u32,
            _: u16,
            _: Far,
            _: u16,
        ) {
        }
        fn render_1030_0a34(&mut self, _: u32, _: Far, _: u32, _: u32, _: Far, _: u32, _: Far, _: Far) {
        }
        fn caption_layout_1090_104e(
            &mut self,
            _: Far,
            _: u16,
            _: u16,
            _: u16,
            _: u16,
            _: u32,
            _: u16,
            _: u16,
            _: u16,
            _: u16,
            _: u32,
            _: u16,
            _: u32,
        ) {
        }
        fn open_file(&mut self, _: Far, _: Far, _: u16) -> u16 {
            0
        }
        fn free_1000_4a8f(&mut self, _: Far, _: u16) {}
        fn far_copy_1000_480f(&mut self, _: Far, _: Far, _: u16) {}
        fn push_by_value_1000_4831(&mut self, _: Far, _: u16) {}
        fn free_1000_40be(&mut self, _: Far) {}
        fn fmt_1000_32f7(&mut self, _: Far, _: Far, _: u16) {}
        fn abort_1120_15b5(&mut self) {}
        fn engine_api_1080_00f6(&mut self) {}
        fn engine_api_1080_0127(&mut self) {}
        fn spec_set_1080_05af(&mut self, _: Far, _: Far, _: u16) {}
        fn wave_clear_10f0_24b9(&mut self, _: u16, _: u16, _: u16) {}
        fn clip_get_1098_04fb(&mut self, _: Far) {}
        fn scroll_bounds_1128_1470(&mut self, _: Far, _: Far, _: Far) {}
        fn dirty_add_1128_1390(&mut self, _: Far, _: u32, _: u16) {}
        fn dirty_end_1128_1402(&mut self, _: Far, _: u32, _: u16) {}
        fn idle_pump_1018_0717(&mut self, _: Far, _: u16, _: u16, _: u16, _: u16, _: u16, _: u16) {}
        fn rope_unlock_1120_0fe6(&mut self, _: Far) {}
        fn rope_free_10c0_1450(&mut self, _: Far) {}
        fn handle_free_1120_0833(&mut self, _: u16, _: u16) {}
        fn handle_drop_1120_0ddd(&mut self, _: u16, _: u16) {}
        fn cell_grow_10a8_03b1(&mut self, _: Far, _: u32) {}
        fn walk_scan_1068_1980(&mut self, _: Far, _: Far, _: u16) {}
        fn measure_fold_1098_2b8f(&mut self, _: Far, _: Far, _: u32, _: Far) {}
        fn render_post_1030_1e95(&mut self, _: u32, _: u32, _: Far, _: Far) {}
        fn cult_handler_1100_05fc(&mut self, _: Far) {}
        fn path_build_1118_009e(&mut self, _: Far, _: Far) {}
        fn idle_10b0_0c15(&mut self, _: u16) {}
        fn idle_10b0_0c3b(&mut self) {}
        fn idle_10b0_0d1a(&mut self) {}
        fn delete_object_69(&mut self, handle: u16) {
            self.ev.push(format!("delobj69({handle:x})"));
        }
        fn popup_defer_1080_05e7(&mut self, rec: Far) {
            self.ev.push(format!("popup({})", fs(rec)));
        }
        fn sysmenu_10e0_0bd2(&mut self) {
            self.ev.push("sysmenu".to_string());
        }
        fn throw_1050_19ba(&mut self, w: u16, a: Far, b: Far) {
            self.ev.push(format!("throw({w},{},{})", fs(a), fs(b)));
        }
        fn show_window_42(&mut self, hwnd: u16, cmd: u16) {
            self.ev.push(format!("show42({hwnd:x},{cmd})"));
        }
        fn destroy_window_53(&mut self, hwnd: u16) {
            self.ev.push(format!("destroy53({hwnd:x})"));
        }

        // ---- the band's seams (recording) ----
        fn get_window_long_user_135(&mut self, hwnd: u16, idx: u16) -> Far {
            self.ev.push(format!("gwl({hwnd:x},{idx})"));
            self.gwl
        }
        fn kill_timer_user_12(&mut self, hwnd: u16, id: u16) {
            self.ev.push(format!("killtimer({hwnd:x},{id:x})"));
        }
        fn set_timer_user_10(&mut self, hwnd: u16, id: u16, timeout: u16, proc: u32) -> u16 {
            self.ev
                .push(format!("settimer({hwnd:x},{id:x},{timeout:x},{proc:x})"));
            self.set_timer_rv
        }
        fn begin_paint_user_39(&mut self, hwnd: u16, ps: Far) -> u16 {
            self.ev.push(format!("begin({hwnd:x},{})", fs(ps)));
            self.ps_hdc
        }
        fn end_paint_user_40(&mut self, hwnd: u16, ps: Far) {
            self.ev.push(format!("endpaint({hwnd:x},{})", fs(ps)));
        }
        fn set_rect_user_72(&mut self, rect: Far, l: u16, t: u16, r: u16, b: u16) {
            self.ev
                .push(format!("setrect({},{l:x},{t:x},{r:x},{b:x})", fs(rect)));
        }
        fn draw_focus_rect_user_466(&mut self, hdc: u16, rect: Far) {
            self.ev.push(format!("focus({hdc:x},{})", fs(rect)));
        }
        fn def_window_proc_user_107(&mut self, hwnd: u16, msg: u16, wparam: u16, lparam: u32) -> u16 {
            self.ev
                .push(format!("defwp({hwnd:x},{msg:x},{wparam},{lparam:x})"));
            self.defwp_rv
        }
        fn cite_1098_0b24(&mut self, zero: u32, hdc: u16, zero2: u16) -> Far {
            self.ev.push(format!("b24({zero},{hdc:x},{zero2})"));
            self.b24
        }
        fn cite_1098_16d0(&mut self, pt: Far, out: Far) {
            self.ev
                .push(format!("i16d0({},{})", fs(pt), fs(out)));
        }
        fn cite_1098_1744(&mut self, a: Far) {
            self.ev.push(format!("i744({})", fs(a)));
        }
        fn cite_10f0_2a0f(&mut self, sel: u16) -> Far {
            self.ev.push(format!("i2a0f({sel:x})"));
            self.brush
        }
        fn cite_10f0_1688(&mut self, canvas: Far, flags: u32, sel: Far) {
            self.ev.push(format!(
                "i688({},{flags:x},{})",
                fs(canvas),
                fs(sel)
            ));
        }
        fn cite_10f0_370a(&mut self, sel: u16) {
            self.ev.push(format!("i70a({sel:x})"));
        }
        fn cite_1098_0be7(&mut self, canvas: Far) {
            self.ev.push(format!("ibe7({})", fs(canvas)));
        }
        fn cite_10c0_05af(&mut self, rec: Far, tag: u32) -> Far {
            self.ev.push(format!("c05af({},{tag:x})", fs(rec)));
            self.brush
        }
        fn spec_w4_1080_05af(&mut self, a: u16, b: u16, c: u16, d: u16) {
            self.ev.push(format!("w4({a:x},{b:x},{c:x},{d:x})"));
        }
        fn send_message_user_111(&mut self, hwnd: u16, msg: u16, wparam: u16, lparam: u32) -> u32 {
            self.ev
                .push(format!("send({hwnd:x},{msg:x},{wparam},{lparam:x})"));
            0
        }
        fn slot_init_1090_0000(&mut self, a: Far, out: Far) {
            self.ev.push(format!("slotinit({},{})", fs(a), fs(out)));
        }
        fn slot_post_1090_003a(&mut self, a: Far) {
            self.ev.push(format!("slotpost({})", fs(a)));
        }
    }

    /// The holder for the 2124-teardown pins: [rec+8] → holder
    /// {0x55aa, 0x66bb}, [holder+8] = the animation record, [0x331e] the
    /// cached gdi object.
    fn plant_holder(m: &mut FarMem) -> Far {
        let holder = f(0x400, 0x4000);
        m.set_d(REC.disp(8), pk(holder.off, holder.seg));
        m.set_w(holder, 0x55aa);
        m.set_w(holder.disp(2), 0x66bb);
        m.set_w(holder.disp(8), 0x55);
        m.set_w(dg(0x331e), 0x77);
        holder
    }

    fn teardown_evs() -> String {
        // FUN_1108_2124(rec) with the holder planted: show42(holder),
        // destroy53(holder+2), [holder+2]=0, popup(rec),
        // destroy53(holder), [0x3306]=0, [holder]=0, delobj69([0x331e])
        "show42(55aa,0) | destroy53(66bb) | popup(4000:100) | destroy53(55aa) | delobj69(77)"
            .to_string()
    }

    // -- the head law: GetWindowLong every message + the rec+0x24 reset --
    #[test]
    fn sdlog_head_fetch_and_reset() {
        let mut m = FarMem::default();
        plant(&mut m, &[(0xc, 1, 0, 0, 0x1234)]);
        m.set_w(REC.disp(0x24), 0xbeef); // dirt from a previous message
        let mut h = Sx::default();
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 2, 0, 0);
        assert_eq!(rv, 1);
        assert_eq!(h.evs(), "gwl(3f,0) | killtimer(3f,63)");
        assert_eq!(m.w(REC.disp(0x24)), 0); // the 0x238 reset
    }

    // -- the WM_TIMER reset law (0x944): rv == 0x63 keeps the fatal off --
    #[test]
    fn sdlog_timer_reset_law_ok() {
        let mut m = FarMem::default();
        plant(&mut m, &[(0xc, 1, 0, 0, 0x1234)]);
        m.set_w(dg(0x3306), 0x4434); // 17476
        let mut h = Sx::default();
        h.set_timer_rv = 0x63;
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x113, 0, 0);
        assert_eq!(rv, 0); // the 0x113 leg returns 0
        assert_eq!(
            h.evs(),
            "gwl(3f,0) | sysmenu | killtimer(3f,63) | \
             w4(4,63,4000,100) | settimer(4434,63,64,0)"
        );
        assert_eq!(m.w(REC.disp(0x24)), 4); // 0x951
        assert_eq!(m.w(REC.disp(0x22)), 0x63); // 0x95a
        assert!(!h.evs().contains("throw"), "{}", h.evs());
    }

    // -- the fatal arm: SetTimer ax != 0x63 → the 0x3330 throw, still 0 --
    #[test]
    fn sdlog_timer_reset_law_fatal() {
        let mut m = FarMem::default();
        plant(&mut m, &[(0xc, 1, 0, 0, 0x1234)]);
        m.set_w(dg(0x3306), 0x4434); // 17476
        let mut h = Sx::default();
        h.set_timer_rv = 0x99;
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x113, 0, 0);
        assert_eq!(rv, 0);
        let s = h.evs();
        assert!(s.contains("settimer(4434,63,64,0)"), "{s}");
        // the s_Dialog_timer_not_set funnel (ds:0x3330 / ds:0x3345)
        assert!(s.contains("throw(0,1150:3330,1150:3345)"), "{s}");
        assert_eq!(m.w(REC.disp(0x24)), 4);
        assert_eq!(m.w(REC.disp(0x22)), 0x63);
    }

    // -- rec == 0:0: NO early-out — the head reset skips, the legs run --
    #[test]
    fn sdlog_null_rec_continues() {
        let mut m = FarMem::default();
        m.set_w(dg(0x3306), 0);
        let mut h = Sx::default();
        h.gwl = Far::NULL; // the GetWindowLong miss — no early-out exists
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x113, 0, 0);
        assert_eq!(rv, 0);
        // settimer(0, ...) — [0x3306] is 0; the spec site carries rec=0:0
        assert_eq!(
            h.evs(),
            "gwl(3f,0) | sysmenu | killtimer(3f,63) | w4(4,63,0,0) | settimer(0,63,64,0)"
        );
        assert_eq!(h.set_timer_rv, 0x63);
    }

    // -- the 0x202/0x205 hit-test walk: op 0x11 nodes drive the law --
    #[test]
    fn sdlog_buttonup_walk() {
        let mut m = FarMem::default();
        plant(
            &mut m,
            &[
                (0x11, 5, 0, 4, 0x1234), // the walker's target
                (0x30, 6, 0, 4, 0x2222), // wrong op — skipped
            ],
        );
        plant_holder(&mut m);
        let mut h = Sx::default();
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x202, 0, 0);
        assert_eq!(rv, 1);
        assert_eq!(m.w(REC.disp(0x24)), 1); // 0x531
        assert_eq!(m.w(REC.disp(0x22)), 5); // [node+0xa]
        assert_eq!(m.w(REC.disp(0x26)), 5); // flags & 4 → 0x5a8
        assert_eq!(
            h.evs(),
            format!(
                "gwl(3f,0) | w4(1,5,4000,100) | {}",
                teardown_evs()
            )
        );
        // WM_RBUTTONUP shares the arm
        let mut m2 = FarMem::default();
        plant(&mut m2, &[(0x11, 7, 0, 0, 0x1234)]); // flags 0 → no teardown
        let mut h2 = Sx::default();
        let rv2 = SDLOGWINPROC(&mut h2, &mut m2, 0x3f, 0x205, 0, 0);
        assert_eq!(rv2, 1);
        assert_eq!(h2.evs(), "gwl(3f,0) | w4(1,7,4000,100)");
        assert_eq!(m2.w(REC.disp(0x26)), 0);
    }

    // -- WM_MEASUREITEM: 01a1 by wparam; MIS+6/+8 = ctrl extents --
    #[test]
    fn sdlog_measureitem() {
        let mut m = FarMem::default();
        plant(&mut m, &[(0x1a, 7, 0, 0, 0x1234)]);
        let mis = f(0x200, 0x6000);
        let mut h = Sx::default();
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x2c, 7, pk(0x200, 0x6000));
        assert_eq!(rv, 1);
        assert_eq!(m.w(mis.disp(6)), 0x1c8); // [ctrl+0x12]
        assert_eq!(m.w(mis.disp(8)), 0x30); // [ctrl+0x14]
        assert_eq!(h.evs(), "gwl(3f,0)");
        // the id miss leaves the MIS alone
        let mut m2 = FarMem::default();
        plant(&mut m2, &[(0x1a, 7, 0, 0, 0x1234)]);
        let mut h2 = Sx::default();
        let rv2 = SDLOGWINPROC(&mut h2, &mut m2, 0x3f, 0x2c, 9, pk(0x200, 0x6000));
        assert_eq!(rv2, 1);
        assert_eq!(m2.w(mis.disp(6)), 0);
        assert_eq!(m2.w(mis.disp(8)), 0);
    }

    // -- WM_DRAWITEM: the canvas/brush train + the focus ring --
    #[test]
    fn sdlog_drawitem() {
        let mut m = FarMem::default();
        plant(&mut m, &[(0xc, 1, 0, 0, 0x1234)]);
        let dis = f(0x210, 0x6000);
        // DRAWITEMSTRUCT: +0xa hwndItem = the 0128 key, +0xc hDC, +8 state
        m.set_w(dis.disp(0xa), 0x1234);
        m.set_w(dis.disp(0xc), 0x21);
        m.set_b(dis.disp(8), 0x14); // ODS_SELECTED|ODS_FOCUS
        let rect = f(0xffcc, 0xfffe);
        let mut h = Sx::default();
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x2b, 9, pk(0x210, 0x6000));
        assert_eq!(rv, 1);
        assert_eq!(
            h.evs(),
            "gwl(3f,0) | b24(0,21,0) | i2a0f(33) | i688(5000:30,0,5100:40) | \
             i70a(33) | ibe7(5000:30) | \
             setrect(fffe:ffcc,0,0,1c8,30) | \
             setrect(fffe:ffcc,4,4,1c0,28) | focus(21,fffe:ffcc)"
        );
        let _ = rect;
        // state 0 → sel = [ctrl+8], no focus ring; node miss → no calls
        let mut m2 = FarMem::default();
        plant(&mut m2, &[(0xc, 1, 0, 0, 0x1234)]);
        m2.set_w(dis.disp(0xa), 0x9999);
        let mut h2 = Sx::default();
        let rv2 = SDLOGWINPROC(&mut h2, &mut m2, 0x3f, 0x2b, 9, pk(0x210, 0x6000));
        assert_eq!(rv2, 1);
        assert_eq!(h2.evs(), "gwl(3f,0)");
    }

    // -- WM_COMMAND op 0xc: BN_CLICKED paints + the flags&4 teardown --
    #[test]
    fn sdlog_command_click() {
        let mut m = FarMem::default();
        plant(&mut m, &[(0xc, 1, 0, 4, 0x1234)]);
        plant_holder(&mut m);
        let mut h = Sx::default();
        // wparam = the control id (unread); lparam = {lo=hwndCtl, hi=0}
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x111, 0xbeef, 0x1234);
        assert_eq!(rv, 1);
        assert_eq!(m.w(REC.disp(0x22)), 1); // [node+0xa]
        assert_eq!(m.w(REC.disp(0x24)), 1);
        assert_eq!(m.w(REC.disp(0x26)), 1); // flags&4 → 0x364
        assert_eq!(
            h.evs(),
            format!("gwl(3f,0) | w4(1,1,4000,100) | {}", teardown_evs())
        );
        // notify != 0 → the arm does nothing (rec+0x24 stays at the reset 0)
        let mut m2 = FarMem::default();
        plant(&mut m2, &[(0xc, 1, 0, 4, 0x1234)]);
        let mut h2 = Sx::default();
        let rv2 = SDLOGWINPROC(&mut h2, &mut m2, 0x3f, 0x111, 0xbeef, 0x1234 | 0x1_0000);
        assert_eq!(rv2, 1);
        assert_eq!(h2.evs(), "gwl(3f,0)");
        assert_eq!(m2.w(REC.disp(0x24)), 0);
        assert_eq!(m2.w(REC.disp(0x22)), 1); // [node+0xa] — written at
                                             // 0x2c4 before the op switch
    }

    // -- WM_COMMAND op 0xe: the group-radio broadcast --
    #[test]
    fn sdlog_command_group_radio() {
        let mut m = FarMem::default();
        plant(
            &mut m,
            &[
                (0xe, 1, 5, 0, 0x1234), // clicked (hwndCtl 0x1234)
                (0x0b, 2, 5, 0, 0x2222), // same group → BM_SETCHECK(0)
                (0x0b, 3, 6, 0, 0x3333), // other group → untouched
            ],
        );
        let mut h = Sx::default();
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x111, 0, 0x1234);
        assert_eq!(rv, 1);
        assert_eq!(m.w(REC.disp(0x24)), 1);
        assert_eq!(
            h.evs(),
            "gwl(3f,0) | send(2222,401,0,0) | send(1234,401,1,0) | w4(1,1,4000,100)"
        );
    }

    // -- WM_COMMAND the 0x12 / 0x13/0x1a / 0x17 notify laws + no-ops --
    #[test]
    fn sdlog_command_notify_laws() {
        // op 0x12: 1|2 → 1+spec, 5 → 3+spec, 0/3/4/6 → nothing
        for (notify, val) in [(1u32, 1u16), (2, 1), (5, 3)] {
            let mut m = FarMem::default();
            plant(&mut m, &[(0x12, 1, 0, 0, 0x1234)]);
            let mut h = Sx::default();
            SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x111, 0, 0x1234 | notify << 16);
            assert_eq!(m.w(REC.disp(0x24)), val, "0x12 notify {notify}");
            assert!(h.evs().contains(&format!("w4({val:x},1,4000,100)")), "{}", h.evs());
        }
        for notify in [0u32, 3, 4, 6] {
            let mut m = FarMem::default();
            plant(&mut m, &[(0x12, 1, 0, 0, 0x1234)]);
            let mut h = Sx::default();
            SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x111, 0, 0x1234 | notify << 16);
            assert_eq!(m.w(REC.disp(0x24)), 0, "0x12 notify {notify}");
            assert!(!h.evs().contains("w4"), "{}", h.evs());
        }
        // op 0x17: 0x300 → 2+spec; 0x200 → 3+spec; 0x100/0x400/0x501 → none
        for (notify, val) in [(0x300u32, 2u16), (0x200, 3)] {
            let mut m = FarMem::default();
            plant(&mut m, &[(0x17, 1, 0, 0, 0x1234)]);
            let mut h = Sx::default();
            SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x111, 0, 0x1234 | notify << 16);
            assert_eq!(m.w(REC.disp(0x24)), val, "0x17 notify {notify:x}");
        }
        for notify in [0x100u32, 0x400, 0x500, 0x501, 0x601] {
            let mut m = FarMem::default();
            plant(&mut m, &[(0x17, 1, 0, 0, 0x1234)]);
            let mut h = Sx::default();
            SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x111, 0, 0x1234 | notify << 16);
            assert_eq!(m.w(REC.disp(0x24)), 0, "0x17 notify {notify:x}");
            assert!(!h.evs().contains("w4"), "{}", h.evs());
        }
        // op 0x13/0x1a: notify 9 → 1+spec; 8 → none
        for op in [0x13u16, 0x1a] {
            let mut m = FarMem::default();
            plant(&mut m, &[(op, 1, 0, 0, 0x1234)]);
            let mut h = Sx::default();
            SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x111, 0, 0x1234 | 9 << 16);
            assert_eq!(m.w(REC.disp(0x24)), 1, "{op}");
            assert!(h.evs().contains("w4(1,1,4000,100)"), "{}", h.evs());
            let mut m2 = FarMem::default();
            plant(&mut m2, &[(op, 1, 0, 0, 0x1234)]);
            let mut h2 = Sx::default();
            SDLOGWINPROC(&mut h2, &mut m2, 0x3f, 0x111, 0, 0x1234 | 8 << 16);
            assert_eq!(m2.w(REC.disp(0x24)), 0, "{op}");
            assert!(!h2.evs().contains("w4"), "{}", h2.evs());
        }
        // table no-ops (0x14/0x15/0x19) and the out-of-table default
        for op in [0x14u16, 0x15, 0x19, 0x99] {
            let mut m = FarMem::default();
            plant(&mut m, &[(op, 1, 0, 0, 0x1234)]);
            let mut h = Sx::default();
            let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x111, 0, 0x1234);
            assert_eq!(rv, 1, "{op}");
            assert_eq!(h.evs(), "gwl(3f,0)", "{op}");
        }
        // the node miss: rec+0x22 untouched
        let mut m = FarMem::default();
        plant(&mut m, &[(0xc, 1, 0, 0, 0x1234)]);
        let mut h = Sx::default();
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x111, 0, 0x777);
        assert_eq!(rv, 1);
        assert_eq!(h.evs(), "gwl(3f,0)");
        assert_eq!(m.w(REC.disp(0x22)), 0);
    }

    // -- WM_PAINT: the full BeginPaint → EndPaint train --
    #[test]
    fn sdlog_paint_train() {
        let mut m = FarMem::default();
        plant(
            &mut m,
            &[
                (0x1a, 1, 0, 0, 0x1234), // the cite node
                (0x0c, 2, 0, 0, 0x2222), // skipped by the walk
            ],
        );
        let holder = plant_holder(&mut m);
        m.set_w(holder.disp(0x12), 0x64); // ctrl extents feed the pt block
        m.set_w(holder.disp(0x14), 0xc8);
        // the cite target: {[ctrl+4], [ctrl+6]}
        let c0 = f(0xa00, 0x3000);
        m.set_w(c0.disp(4), 0x30);
        m.set_w(c0.disp(6), 0x5000);
        let mut h = Sx::default();
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0xf, 0, 0);
        assert_eq!(rv, 1);
        // pt = {4, 4, [holder+0x14]+4, [holder+0x12]+4} at ss:[bp-0x2a]
        let pt = f(0xffd6, 0xfffe);
        assert_eq!(
            (m.w(pt), m.w(pt.disp(2)), m.w(pt.disp(4)), m.w(pt.disp(6))),
            (4, 4, 0xcc, 0x68)
        );
        assert_eq!(
            h.evs(),
            "gwl(3f,0) | begin(3f,fffe:ffa0) | b24(0,21,0) | \
             slotinit(5000:30,fffe:ffd0) | i16d0(fffe:ffd6,fffe:ff92) | \
             i2a0f(55) | i688(5000:30,40004,5100:40) | i70a(55) | \
             c05af(5000:30,0) | i744(fffe:ff92) | slotpost(fffe:ffd0) | \
             ibe7(5000:30) | endpaint(3f,fffe:ffa0)"
        );
    }

    // -- WM_CLOSE teardown + the DefWindowProc default (ax passthrough) --
    #[test]
    fn sdlog_close_and_default() {
        let mut m = FarMem::default();
        plant(&mut m, &[(0xc, 1, 0, 0, 0x1234)]);
        plant_holder(&mut m);
        let mut h = Sx::default();
        let rv = SDLOGWINPROC(&mut h, &mut m, 0x3f, 0x10, 0, 0);
        assert_eq!(rv, 1);
        assert_eq!(h.evs(), format!("gwl(3f,0) | {}", teardown_evs()));
        assert_eq!(m.w(f(0x400, 0x4000).disp(2)), 0); // [holder+2] zeroed
        assert_eq!(m.w(dg(0x3306)), 0);
        assert_eq!(m.w(dg(0x331e)), 0);
        // the unhandled message: hwnd/msg/wparam/lparam verbatim, ax out
        let mut m2 = FarMem::default();
        plant(&mut m2, &[(0xc, 1, 0, 0, 0x1234)]);
        let mut h2 = Sx::default();
        h2.defwp_rv = 0x4321;
        let rv2 = SDLOGWINPROC(&mut h2, &mut m2, 0x3f, 0x4711, 2, 0xdeadbeef);
        assert_eq!(rv2, 0x4321);
        assert_eq!(h2.evs(), "gwl(3f,0) | defwp(3f,4711,2,deadbeef)");
    }
}

