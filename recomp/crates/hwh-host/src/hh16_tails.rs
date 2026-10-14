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
//! # Census (50 decomp bodies ported here; 3 aliases in hh16_1080.rs)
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
//!   wins), `0bcc` union-into-clip helper, `0c50` add-scroll-region.
//! * 1108 (3): `0128` scan group by ctrl-id, `01a1` scan group by item
//!   id, `2124` the 0x7fb-byte secondary-window proc (message switch).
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
    /// `lcall 1118:0de0` — the bounding-box merge (rects_union): pushes
    /// (Far a, Far b, Far dst); AL at retf is observable (1100:0bcc/0c50
    /// test `or al,al`) — 1100:0bcc@0c18.
    fn rects_union_1118_0de0(&mut self, a: Far, b: Far, dst: Far) -> u16;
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
    /// `lcall 1018:14d8` — resource fetch: pushes (dword res, Far tag)
    /// → dx:ax — 1008:1541 band / 1100:0860 band.
    fn res_fetch_1018_14d8(&mut self, res: u32, tag: Far) -> Far;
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
    /// 1090:0767@07ec/084b.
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
pub fn FUN_1050_145c(h: &mut dyn Hh16TailsHost, m: &mut FarMem, w: u16, p: Far) -> Far {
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
// NOTE: the unemitted window-proc at 0x20c..0x2124 (the big message
// dispatcher with the cs:0xa06/0x9fc jump tables) is NOT one of the
// wave-31 decomp ids — its FUN_ tokens stay in the unemitted census.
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
    }

    impl Default for Fx {
        fn default() -> Self {
            Fx {
                events: Vec::new(),
                open_file_rv: 0,
                stricmp_rv: 1,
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
        fn rects_union_1118_0de0(&mut self, a: Far, b: Far, dst: Far) -> u16 {
            self.events
                .push(format!("union0de0({},{},{})", fs(a), fs(b), fs(dst)));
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
        fn res_fetch_1018_14d8(&mut self, res: u32, tag: Far) -> Far {
            self.events.push(format!("res14d8({res:#x},{})", fs(tag)));
            f(0x2222, 0x4000)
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
            self.events.push(format!("hfree0833({seg:#x}:{off:#x})"));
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
    // asm 0x066b-0x0673: push dx; push ax; call 0x5fc; add sp,4
    h.cult_handler_1100_05fc(handler);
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
/// union of (ss:bp-0x1a, clip) into the rect (fixup 1100:0c19 →
/// 1118:0de0, callee params a/b/dst); returns the AL observable of
/// 0de0's ax.
pub fn FUN_1100_0bcc(h: &mut dyn Hh16TailsHost, m: &mut FarMem, w1: u16, w2: u16, w3: u16) -> u8 {
    h.stack_check_1000_41cb(0x18); // asm 0x0bd6-0x0bdd
    let rect = ut_st(1, -0xa);
    let clip = ut_st(1, -0x12);
    let uni = ut_st(1, -0x1a);
    // asm 0x0bde-0x0bf9: rect words (locals; far-staged for the calls)
    m.set_w(rect.disp(4), w1); // asm 0x0bde-0x0be3 ([bp-6])
    m.set_w(rect.disp(2), w2); // asm 0x0be4-0x0be9 ([bp-8])
    m.set_w(rect, w1.wrapping_add(0xffed)); // asm 0x0bea-0x0bf2
    m.set_w(rect.disp(6), w2.wrapping_add(w3)); // asm 0x0bf3-0x0bfb
    // asm 0x0bfc-0x0c08: push ss:bp-0x12; lcall 1098:04fb; add sp,4
    h.clip_get_1098_04fb(clip);
    // asm 0x0c09-0x0c1f: push ss:bp-0x1a, ss:bp-0x12, ss:bp-0xa;
    // lcall 1118:0de0; add sp,0xc — callee params (a, b, dst); AL out
    let al = h.rects_union_1118_0de0(uni, clip, rect);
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
// Fixtures (hand-computed; house law). The mock scripts each seam and
// shares the body's FarMem through an Rc so seams can plant/read bytes.
// ---------------------------------------------------------------------------

#[cfg(test)]
mod unlock_tails_tests {
    use super::*;
    use std::cell::RefCell;
    use std::rc::Rc;

    fn f(off: u16) -> Far {
        Far { off, seg: 0x3000 }
    }
    fn k(p: Far) -> u32 {
        key(p)
    }

    struct UtMock {
        mem: Rc<RefCell<FarMem>>,
        wave_clears: Vec<(u16, u16, u16)>,
        sprite_gets: Vec<([u16; 4], u16)>,
        folds: Vec<(u32, u32, u32, u32)>,
        walk_scans: Vec<(u32, u32, u16)>,
        scan_words: [u32; 6],
        item_rects: Vec<u32>,
        item_durs: Vec<u32>,
        body_recs: Vec<u32>,
        seam_far: Far,
        measures: Vec<(u16, u16, u32, u16, u16, u16)>,
        ret_measure: u16,
        vt: Vec<(&'static str, u32, u32)>,
        ret_vt: u32,
        vt_parked: Vec<([u16; 17], [u16; 8])>,
        tags: Vec<(u32, u16)>,
        tag_ret: Far,
        handlers: Vec<u32>,
        unions: Vec<(u32, u32, u32)>,
        ret_union: u16,
        clip_out_words: [u16; 4],
        dirty_adds: Vec<(u32, u32, u16)>,
        dirty_ends: Vec<(u32, u32, u16)>,
        metrics: Vec<(u32, u32, u32, u16, u32)>,
        metric_ax: u16,
        metric_len: u32,
        metric_pos: [u16; 4],
        c27s: Vec<(u32, u32)>,
        c27_words: [u16; 4],
        inits: Vec<(u32, u32)>,
        posts: Vec<u32>,
        layouts: Vec<(u32, [u16; 4], u32, [u16; 4], u32, u16, u32)>,
        engine_f6: u32,
        engine_127: u32,
    }

    impl UtMock {
        fn new() -> (Self, Rc<RefCell<FarMem>>) {
            let mem = Rc::new(RefCell::new(FarMem::default()));
            (
                Self {
                    mem: mem.clone(),
                    wave_clears: Vec::new(),
                    sprite_gets: Vec::new(),
                    folds: Vec::new(),
                    walk_scans: Vec::new(),
                    scan_words: [0; 6],
                    item_rects: Vec::new(),
                    item_durs: Vec::new(),
                    body_recs: Vec::new(),
                    seam_far: Far::NULL,
                    measures: Vec::new(),
                    ret_measure: 0,
                    vt: Vec::new(),
                    ret_vt: 0,
                    vt_parked: Vec::new(),
                    tags: Vec::new(),
                    tag_ret: Far::NULL,
                    handlers: Vec::new(),
                    unions: Vec::new(),
                    ret_union: 1,
                    clip_out_words: [10, 20, 30, 40],
                    dirty_adds: Vec::new(),
                    dirty_ends: Vec::new(),
                    metrics: Vec::new(),
                    metric_ax: 0,
                    metric_len: 8,
                    metric_pos: [0x100, 0, 0x110, 0x108],
                    c27s: Vec::new(),
                    c27_words: [30, 0, 10, 0],
                    inits: Vec::new(),
                    posts: Vec::new(),
                    layouts: Vec::new(),
                    engine_f6: 0,
                    engine_127: 0,
                },
                mem,
            )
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
            for (i, w) in self.clip_out_words.iter().enumerate() {
                self.mem.borrow_mut().set_w(out.disp(i as u16 * 2), *w);
            }
        }
        fn rects_union_1118_0de0(&mut self, a: Far, b: Far, dst: Far) -> u16 {
            self.unions.push((k(a), k(b), k(dst)));
            self.ret_union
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
                .push((k(out_len), self.metric_len, k(out_pos), which, k(metric)));
            self.mem.borrow_mut().set_d(out_len, self.metric_len);
            for (i, w) in self.metric_pos.iter().enumerate() {
                self.mem
                    .borrow_mut()
                    .set_w(out_pos.disp(i as u16 * 2), *w);
            }
            self.metric_ax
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
        fn res_fetch_1018_14d8(&mut self, _res: u32, _tag: Far) -> Far {
            Far::NULL
        }
        fn rope_len_1120_0e33(&mut self, _rope: Far) -> u32 {
            0
        }
        fn rope_lock_1120_0fd1(&mut self, _rope: Far) -> Far {
            Far::NULL
        }
        fn rope_unlock_1120_0fe6(&mut self, _rope: Far) {}
        fn rope_free_10c0_1450(&mut self, _rope: Far) {}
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
            for (i, w) in self.scan_words.iter().enumerate() {
                self.mem.borrow_mut().set_d(out.disp(i as u16 * 4), *w);
            }
        }
        fn measure_fold_1098_2b8f(&mut self, cell: Far, s: Far, len: u32, out: Far) {
            self.folds.push((k(cell), k(s), len, k(out)));
            let cur = self.mem.borrow().w(out).wrapping_add(5);
            self.mem.borrow_mut().set_w(out, cur);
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
            self.ret_vt
        }
        fn api_vt_1070_0010(&mut self, this: Far) -> u32 {
            self.vt.push(("0010", k(this), 0));
            self.ret_vt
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
            for (i, w) in self.c27_words.iter().enumerate() {
                self.mem.borrow_mut().set_w(out.disp(i as u16 * 2), *w);
            }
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
        let (mut h, mem) = UtMock::new();
        mem.borrow_mut().set_b(dg(0x1312), 1);
        FUN_1058_0000(&mut h, &mut mem.borrow_mut());
        {
            let m = mem.borrow();
            assert_eq!(m.b(dg(0x1312)), 0); // asm 0x0018
            assert_eq!(m.b(dg(0x1313)), 1); // asm 0x0022
        }
        assert_eq!(h.engine_f6, 1); // asm 0x001d
        FUN_1058_002b(&mut h, &mut mem.borrow_mut());
        {
            let m = mem.borrow();
            assert_eq!(m.b(dg(0x1312)), 0); // asm 0x0048
            assert_eq!(m.b(dg(0x1313)), 0); // asm 0x004d
        }
        assert_eq!(h.engine_127, 1); // asm 0x0043
        // unset cell → no calls
        FUN_1058_0000(&mut h, &mut mem.borrow_mut());
        FUN_1058_002b(&mut h, &mut mem.borrow_mut());
        assert_eq!(h.engine_f6, 1);
        assert_eq!(h.engine_127, 1);
    }

    // ---- 1060 67a1 (asm 0x67a1-0x67dc) ----
    #[test]
    fn unlock_1060_67a1_clear() {
        let (mut h, mem) = UtMock::new();
        let rec = f(0x3000);
        {
            let mut m = mem.borrow_mut();
            m.set_w(rec.disp(4), 0x1234);
            m.set_b(rec.disp(0x7e), 9);
        }
        FUN_1060_67a1(&mut h, &mut mem.borrow_mut(), rec, 7, 8);
        assert_eq!(h.wave_clears, vec![(0x1234, 7, 8)]); // asm 0x67bc-0x67cf
        assert_eq!(mem.borrow().b(rec.disp(0x7e)), 0); // asm 0x67d1-0x67d8
        h.wave_clears.clear();
        mem.borrow_mut().set_w(rec.disp(4), 0xffff);
        FUN_1060_67a1(&mut h, &mut mem.borrow_mut(), rec, 7, 8);
        assert!(h.wave_clears.is_empty()); // asm 0x67ba: je skips the clear
        assert_eq!(mem.borrow().b(rec.disp(0x7e)), 0);
    }

    // ---- 1060 67dd (asm 0x67dd-0x68eb) ----
    #[test]
    fn unlock_1060_67dd_pump() {
        let (mut h, mem) = UtMock::new();
        let rec = f(0x3010);
        {
            let mut m = mem.borrow_mut();
            m.set_w(rec, 0x4000); // sub far = 0x3000:0x4000
            m.set_w(rec.disp(2), 0x3000);
            m.set_w(rec.disp(4), 0x1234);
            m.set_d(rec.disp(0x17), 50);
            m.set_d(rec.disp(0xf), 10);
            let sub = Far { off: 0x4000, seg: 0x3000 };
            m.set_d(sub.disp(0x21), 100);
        }
        FUN_1060_67dd(&mut h, &mut mem.borrow_mut(), rec, 50);
        // by-value rect = [sub->0x21, span] = [100, 0, 40, 0] (asm 0x6881-0x68b1)
        assert_eq!(h.sprite_gets, vec![([100, 0, 40, 0], 0x1234)]);
        // sub->0x21 (100) > pos (50) → re-run 67a1 with the pair at ss:bp-0x1a
        assert_eq!(
            h.wave_clears,
            vec![(0x1234, (-0x1a_i16) as u16, UT_STACK_SEG)]
        );
        assert_eq!(mem.borrow().b(rec.disp(0x7e)), 0);
        // equal position → early exit, no calls
        h.sprite_gets.clear();
        h.wave_clears.clear();
        FUN_1060_67dd(&mut h, &mut mem.borrow_mut(), rec, 100);
        assert!(h.sprite_gets.is_empty() && h.wave_clears.is_empty());
    }

    // ---- 1068 141c ring walk (asm 0x141c-0x14b9) ----
    #[test]
    fn unlock_1068_141c_ring() {
        let (mut h, mem) = UtMock::new();
        let a = f(0x5000);
        let b = f(0x5100);
        let c = f(0x5200);
        {
            let mut m = mem.borrow_mut();
            m.set_w(a.disp(8), b.off);
            m.set_w(a.disp(0xa), b.seg); // A.next = B
            m.set_d(b.disp(0x25), 10); // B->0x25 = 10
            m.set_w(b.disp(0x14), c.off);
            m.set_w(b.disp(0x16), c.seg); // *(B+0x14) = C
            m.set_d(c.disp(0x21), 3); // C->0x21 = 3
            m.set_w(c.disp(0x10), a.off);
            m.set_w(c.disp(0x12), a.seg); // C.next = A (ring close)
        }
        assert_eq!(FUN_1068_141c(&mut h, &mut mem.borrow_mut(), a), 13);
        // 0 + B->0x25(10) + C->0x21(3): asm 0x1444-0x1460 + 0x148b-0x14ab
    }

    // ---- 1068 15f6 (asm 0x15f6-0x17b7) ----
    #[test]
    fn unlock_1068_15f6_leaf_out() {
        let (mut h, mem) = UtMock::new();
        let rec = f(0x5300);
        let out = f(0x5400);
        {
            let mut m = mem.borrow_mut();
            m.set_w(rec.disp(0x16), 0);
            m.set_w(rec.disp(0x14), 0); // leaf
            m.set_d(rec.disp(0x21), 100); // > pos → skip the drawn gate
            m.set_w(rec.disp(0xe), 0);
            m.set_w(rec.disp(0xc), 0); // dur far null → 0xd30 seam
        }
        let d = f(0x5500);
        let r = f(0x5600);
        h.seam_far = d;
        mem.borrow_mut().set_d(d.disp(0x25), 40);
        h.seam_far = r;
        let ret = FUN_1068_15f6(&mut h, &mut mem.borrow_mut(), rec, 50, out);
        assert_eq!(key(ret), key(rec)); // asm 0x1711-0x1716
        assert_eq!(mem.borrow().d(out), 90); // 0x25(40) + pos(50), asm 0x1706
        assert_eq!(h.item_durs, vec![k(rec)]); // asm 0x16dc
        assert_eq!(h.body_recs, vec![k(rec)]); // asm 0x16ed
        assert!(h.item_rects.is_empty());
    }

    #[test]
    fn unlock_1068_15f6_leaf_gates() {
        let (mut h, mem) = UtMock::new();
        let rec = f(0x5310);
        let out = f(0x5410);
        {
            let mut m = mem.borrow_mut();
            m.set_w(rec.disp(0x16), 0);
            m.set_w(rec.disp(0x14), 0);
            m.set_d(rec.disp(0x21), 10); // <= pos → drawn gate runs
            m.set_w(rec.disp(0x12), 0);
            m.set_w(rec.disp(0x10), 0); // content far null → 0xc92 seam
        }
        h.seam_far = Far::NULL; // no content → rect block
        h.scan_words = [0, 20, 0, 0, 0, 0]; // rect[1] = 20 (walk_scan writes)
        let ret = FUN_1068_15f6(&mut h, &mut mem.borrow_mut(), rec, 50, out);
        assert_eq!(key(ret), 0); // 10+20 <= 50 → asm 0x16ab-0x16b5: return 0:0
        assert_eq!(
            h.walk_scans,
            vec![(k(rec), k(ut_st(6, -0x26)), 1)] // asm 0x167a-0x168c
        );
        assert_eq!(h.item_rects, vec![k(rec)]); // asm 0x1644
        // rect[1] unset → straight to the tail
        h.walk_scans.clear();
        h.scan_words = [0, 0xffff_d8f0, 0, 0, 0, 0];
        let ret = FUN_1068_15f6(&mut h, &mut mem.borrow_mut(), rec, 50, out);
        assert_eq!(key(ret), key(rec));
        assert_eq!(mem.borrow().d(out), 50); // base 0 + pos (asm 0x1703-0x1710)
    }

    #[test]
    fn unlock_1068_15f6_interior() {
        let (mut h, mem) = UtMock::new();
        let rec = f(0x5320);
        let n1 = f(0x5350);
        let n2 = f(0x5360);
        let out = f(0x5420);
        {
            let mut m = mem.borrow_mut();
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
        }
        let d = f(0x5500);
        h.seam_far = d;
        mem.borrow_mut().set_d(d.disp(0x25), 5);
        let ret = FUN_1068_15f6(&mut h, &mut mem.borrow_mut(), rec, 50, out);
        assert_eq!(key(ret), key(n2)); // recursion returns the child pair
        assert_eq!(mem.borrow().d(out), 18); // 5 + (50 − 7 − 30), asm 0x1794-0x17b0
    }

    // ---- 1070 thunks (byte-identical segment) ----
    #[test]
    fn unlock_1070_thunks() {
        let (mut h, mem) = UtMock::new();
        let this = f(1);
        h.ret_vt = 0xaabb_ccdd;
        assert_eq!(
            FUN_1070_099e(&mut h, &mut mem.borrow_mut(), this),
            0xaabb_ccdd
        );
        assert_eq!(h.vt, vec![("000c", k(this), 0)]); // slot +0xc
        FUN_1070_09d6(&mut h, &mut mem.borrow_mut(), this);
        assert_eq!(h.vt.last().unwrap().0, "0010"); // slot +0x10
        let band = [7u16; 17];
        let tail = [9u16; 8];
        FUN_1070_0a0e(&mut h, &mut mem.borrow_mut(), this, band, tail);
        assert_eq!(h.vt.last().unwrap().0, "0014"); // slot +0x14
        assert_eq!(h.vt_parked.len(), 1);
        assert_eq!(h.vt_parked[0].0, band);
        assert_eq!(h.vt_parked[0].1, tail);
        FUN_1070_0b21(&mut h, &mut mem.borrow_mut(), this);
        assert_eq!(h.vt.last().unwrap().0, "0028"); // slot +0x28
        // null guard (asm 0x0c9b-0x0ca1)
        FUN_1070_0c8a(&mut h, &mut mem.borrow_mut(), Far::NULL, 0xdead_beef);
        assert_eq!(h.vt.len(), 4);
        FUN_1070_0c8a(&mut h, &mut mem.borrow_mut(), f(2), 0xdead_beef);
        assert_eq!(
            h.vt.last(),
            Some(&("0010arg", k(f(2)), 0xdead_beef_u32))
        );
    }

    // ---- 1078 0320 fill (asm 0x0320-0x036c) ----
    #[test]
    fn unlock_1078_0320_fill() {
        let (mut h, mem) = UtMock::new();
        let base = Far {
            off: 0x1000,
            seg: 0x3000,
        };
        FUN_1078_0320(&mut h, &mut mem.borrow_mut(), base);
        let m = mem.borrow();
        assert_eq!(m.d(base), 0xffff_ffff); // asm 0x034f/0x0355 (not 0x2e6/0x1078)
        assert_eq!(m.d(base.disp(0x5c0)), 0xffff_ffff); // last dword
        assert_eq!(m.b(base.disp(0x5c4)), 0); // 0x5c4 bound exact
        assert_eq!(m.b(base.disp(4)), 0xff); // every byte covered
    }

    // ---- 1090 0622 folds (asm 0x0622-0x06d6) ----
    #[test]
    fn unlock_1090_0622_folds() {
        let (mut h, mem) = UtMock::new();
        let cell = f(0x6000);
        let s = Far {
            off: 0x2000,
            seg: 0x3000,
        };
        let out = f(0x6100);
        {
            let mut m = mem.borrow_mut();
            m.set_w(cell.disp(0x16), 3);
            for (i, b) in b"AB\xfaCD\r".iter().enumerate() {
                m.set_b(s.disp(i as u16), *b);
            }
        }
        FUN_1090_0622(&mut h, &mut mem.borrow_mut(), cell, s, 6, out);
        // folds at the 0xfa break (prefix len 2) and the trimmed tail
        // (len 6−3=3, trailing CR dropped → 2) — asm 0x0649-0x0668/0x06ad
        assert_eq!(
            h.folds,
            vec![
                (k(cell), k(s), 2, k(out)),
                (k(cell), k(Far { off: 0x2003, seg: 0x3000 }), 2, k(out)),
            ]
        );
        // each fold adds 5 to *out; di = 5 (*out) + 3 (cell->0x16) = 8;
        // *out = 5 + 5 + 8 = 18 (asm 0x0669/0x0680/0x06cb)
        assert_eq!(mem.borrow().w(out), 18);
    }

    // ---- 1090 0767 paths (asm 0x0767-0x085f) ----
    #[test]
    fn unlock_1090_0767_paths() {
        let (mut h, mem) = UtMock::new();
        let rec = f(0x6200);
        {
            let mut m = mem.borrow_mut();
            m.set_b(rec.disp(0x18), 2); // bit1 → staged-record path
            for (i, b) in [1u8, 2, 3, 4, 5, 6].iter().enumerate() {
                m.set_b(rec.disp(i as u16), *b);
            }
            for (i, b) in [10u8, 20, 30, 40, 50, 60].iter().enumerate() {
                m.set_b(rec.disp(6 + i as u16), *b);
            }
            // window words all 0 → the single (x,y) cell is skipped
        }
        let blk = ut_st(3, -0x26);
        h.ret_measure = 42;
        let r = FUN_1090_0767(&mut h, &mut mem.borrow_mut(), 9, 7, rec, 1, 2, 3);
        assert_eq!(r, 42); // asm 0x0851-0x0854
        assert_eq!(h.measures, vec![(9, 7, k(blk), 1, 2, 3)]); // asm 0x0823-0x084e
        {
            let m = mem.borrow();
            assert_eq!(m.w(blk.disp(0x18)) & 0x10, 0x10); // asm 0x07b1
            for i in 0..6u16 {
                assert_eq!(m.b(blk.disp(i)), (i + 1) as u8); // asm 0x0810 restore
            }
        }
        // no-flag path measures against rec directly (asm 0x0835-0x084f)
        let rec2 = f(0x6210);
        h.measures.clear();
        FUN_1090_0767(&mut h, &mut mem.borrow_mut(), 9, 7, rec2, 1, 2, 3);
        assert_eq!(h.measures, vec![(9, 7, k(rec2), 1, 2, 3)]);
    }

    // ---- 1090 0fd9/101b (asm 0x0fd9-0x104c) ----
    #[test]
    fn unlock_1090_0fd9_101b() {
        let (mut h, mem) = UtMock::new();
        let p = f(0x6300);
        FUN_1090_0fd9(&mut h, &mut mem.borrow_mut(), p);
        {
            let m = mem.borrow();
            for i in 0..5u16 {
                assert_eq!(m.d(p.disp(i * 4)), 0xffff_8001);
            }
            assert_eq!(m.d(p.disp(0x14)), 0); // untouched beyond the fifth
        }
        let base = f(0x6400);
        FUN_1090_101b(&mut h, &mut mem.borrow_mut(), base, 0x77);
        let m = mem.borrow();
        for i in 0..5u16 {
            assert_eq!(m.d(base.disp(i * 4)), 0xffff_8001);
            assert_eq!(m.d(base.disp(0x14 + i * 4)), 0xffff_8001); // asm 0x103c
        }
    }

    // ---- 1090 1853 restart (asm 0x1853-0x18c1) ----
    #[test]
    fn unlock_1090_1853_restart() {
        let (mut h, mem) = UtMock::new();
        let this = f(0x6500);
        let out = ut_st(4, -8);
        let blk = ut_st(4, -0x48);
        FUN_1090_1853(
            &mut h,
            &mut mem.borrow_mut(),
            this,
            1, 2, 3, 4, 0x5555_aaaa, 6, 7, 8, 9, 0x6666_bbbb, 0xcc,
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
        assert_eq!(mem.borrow().w(blk), 2); // asm 0x1877-0x187b
        assert_eq!(h.posts, vec![k(out)]); // asm 0x18af-0x18b9
    }

    // ---- 1100 0649 cult tag (asm 0x0649-0x0677) ----
    #[test]
    fn unlock_1100_0649_cult() {
        let (mut h, mem) = UtMock::new();
        h.tag_ret = f(0x9999);
        FUN_1100_0649(&mut h, &mut mem.borrow_mut(), 7);
        assert_eq!(h.tags, vec![(0x7475_6c63, 7)]); // asm 0x065d: push 0x74756c63
        assert_eq!(h.handlers, vec![k(f(0x9999))]); // asm 0x066b-0x0673
    }

    // ---- 1100 0b54 halves (asm 0x0b54-0x0bcb) ----
    #[test]
    fn unlock_1100_0b54_halves() {
        let (mut h, mem) = UtMock::new();
        let a = f(0x6600);
        let b = f(0x6700);
        {
            let mut m = mem.borrow_mut();
            for (i, v) in [1u16, 2, 3, 4].iter().enumerate() {
                m.set_w(a.disp(i as u16 * 2), *v);
                m.set_w(b.disp(i as u16 * 2), *v);
            }
        }
        let ret = FUN_1100_0b54(&mut h, &mut mem.borrow_mut(), a, b);
        // t1 = (4+2) − (4−2) = 4 → half 2; t2 = (3+1) − (3−1) = 2 → half 1
        assert_eq!(ret, 0x0002_0001); // dx:ax = (h1, h2), asm 0x0bbc-0x0bc6
    }

    // ---- 1100 0bcc union (asm 0x0bcc-0x0c26) ----
    #[test]
    fn unlock_1100_0bcc_union() {
        let (mut h, mem) = UtMock::new();
        let rect = ut_st(1, -0xa);
        let clip = ut_st(1, -0x12);
        let uni = ut_st(1, -0x1a);
        let ret = FUN_1100_0bcc(&mut h, &mut mem.borrow_mut(), 100, 50, 5);
        assert_eq!(ret, 1); // rects_union AL observable
        assert_eq!(
            h.unions,
            vec![(k(uni), k(clip), k(rect))] // asm 0x0c09-0x0c1f (a, b, dst)
        );
        {
            let m = mem.borrow();
            assert_eq!(m.w(rect), 81); // 100 + 0xffed (−19), asm 0x0bed
            assert_eq!(m.w(rect.disp(2)), 50); // asm 0x0be4
            assert_eq!(m.w(rect.disp(4)), 100); // asm 0x0bde
            assert_eq!(m.w(rect.disp(6)), 55); // 50 + 5, asm 0x0bf3
        }
    }

    // ---- 1100 0c50 add-scroll-region (asm 0x0c50-0x0d1b) ----
    #[test]
    fn unlock_1100_0c50_fast() {
        let (mut h, mem) = UtMock::new();
        let this = f(0x6800);
        h.metric_ax = 0; // asm 0x0c7f: [bp-0x10] = 0 → gate passes
        let ret = FUN_1100_0c50(&mut h, &mut mem.borrow_mut(), this, 5, 1);
        assert_eq!(ret, 1); // asm 0x0d08
        assert_eq!(
            h.metrics,
            vec![(k(ut_st(2, -0xe)), 8, k(ut_st(2, -0xa)), 5, k(dg(0x32fc)))]
        );
        // fast delta: si = [bp-4] − [bp-8] = 0x108; 0bcc(0x108, 0x100, 0)
        assert_eq!(h.unions.len(), 1);
        assert_eq!(h.dirty_adds, vec![(k(this), 0x100, 0)]); // asm 0x0cc7-0x0cda
        // end tick: lo = [bp-6]−[bp-0xa] = 0x10; hi = [bp-4]−[bp-8] = 0x108
        assert_eq!(h.dirty_ends, vec![(k(this), 0x0108_0010, 0)]); // asm 0x0cea-0xd06
    }

    #[test]
    fn unlock_1100_0c50_slow_and_fail() {
        let (mut h, mem) = UtMock::new();
        let this = f(0x6810);
        // slow path: on=0 → 0xc27 local + no end tick
        let ret = FUN_1100_0c50(&mut h, &mut mem.borrow_mut(), this, 3, 0);
        assert_eq!(ret, 1);
        assert_eq!(h.c27s, vec![(k(this), k(ut_st(2, -0x18)))]); // asm 0x0c97
        assert_eq!(h.dirty_adds, vec![(k(this), 0x100, 0)]);
        assert!(h.dirty_ends.is_empty()); // asm 0x0cdd gate off
        assert_eq!(h.metrics[0].3, 3);
        // fail path: metric ax ≠ 0 → al=0 with no further calls
        h.metric_ax = 7;
        h.dirty_adds.clear();
        h.unions.clear();
        let ret = FUN_1100_0c50(&mut h, &mut mem.borrow_mut(), this, 3, 0);
        assert_eq!(ret, 0); // asm 0x0d12
        assert!(h.dirty_adds.is_empty() && h.unions.is_empty());
    }
}

// TAILS_UNLOCK_APPEND_MARKER


