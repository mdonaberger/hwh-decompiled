//! hwh-host::seg1050 — the MAIN16 seg-1050 "program binder" object
//! (wave 28 systematic port).
//!
//! The segment is the theater's per-show **program binder**: a 0xa6-byte
//! object holding seven uniformly shaped sub-objects (two chrome
//! popups at `+0x08`/`+0x17` and five display panels at `+0x46..+0x91`,
//! stride `0xf`), an origin pair (`+0x91`/`+0x93`), the attached-show
//! far pointer (`+0x95..+0x98`), the highlight latch (`+0x99`), the
//! current item index (`+0x9b`), the selected flag (`+0x9d`), the queue
//! words (`+0xa0` current / `+0xa2` previous) and the gate latches
//! (`+0xa4` armed / `+0xa5`). Each sub-object's `+8/+0xa` word pair is
//! the api coordinate pair every call carries, and `+0xe` is the same
//! cursor-armed latch seg-1058's `Popup` models (`crate::seg1058::Popup`
//! — the sub-objects ARE popups: ctor `FUN_1058_1c58`, dtor
//! `FUN_1058_1d01`, cursor save/restore `FUN_1058_1e34`/`1ea6`).
//!
//! **Sources.** `decomp/main16_raw.c` defines nine seg-1050 bodies
//! (`FUN_1050_0aeb/19d6/1c91/1d14/1fa7/2567/2855/2882/2933`). A Borland
//! prologue scan over `iso_extract/MAIN16.DLL` seg 11 (selector
//! `0x1050`, file `0x1ae00..0x1d858`) finds **50** functions; the other
//! 41 were dropped by the decompiler. Per the standing directive
//! (ASM/decomp as the base of truth) this port covers all 50:
//!
//! * every `lcall 0,0xffff` thunk resolved through the NE fixup records
//!   following the segment data (records `{src, tseg, toff}` words after
//!   a `{count, kind}` header; all stack-check sites resolve to
//!   `1000:4106`, the sub-object ctors to `1058:1c58`, the error sinks
//!   to `10e0:1963`, …);
//! * the fake-far `push cs; call near` sites resolved by displacement
//!   (`0x26c0 e8b2f4` → `1050:1b74`, `0x289c e838f1` → `1050:19d6`,
//!   `0x143e e89902` → `1050:16da`, `0x0d33 e8a409` → `1050:16da`,
//!   `0x194c e82502` → `1050:1b74`, `0x03cf e89521` → `1050:2567`, …).
//!
//! Where the decomp and the asm disagree the asm wins, and two decomp
//! artifacts are corrected: the `0x1000` first argument on every
//! rendered vtable call and `FUN_1050_2882`'s "error string" locals
//! (`s_Trying_perform_a_flip…+0x25` = `0x289e`, the call's return
//! address) are Ghidra noise — the real pushes carry none of them.
//! `FUN_1050_2567`'s decomp lost its dword parameter and all field
//! arguments (seven argument-less calls at `main16_raw.c:10735-10760`
//! vs the asm's seven `(pair, page)` calls at `0x2579..0x2674`);
//! `FUN_1050_2855`'s decomp shows no return while the asm passes the
//! api slot's `dx:ax` through, and `FUN_1050_2933`'s `lVar2 / 2` is the
//! signed dword at DynArray element `+4` divided by two.
//!
//! The show-gated arm/disarm gates (the brief's `:16da`/`:1785`) call
//! **`FUN_1058_1ef3`/`FUN_1058_1f4f`** (five fixups each — the
//! cursor-save/restore family's gated variants, not covered by the
//! seg-1058 wave which stops at `1ea6`), while the unconditional pair
//! `FUN_1050_1c91`/`1d14` calls `FUN_1058_1e34`/`FUN_1058_1ea6` exactly
//! as the decomp renders (`main16_raw.c:10661-10711`).
//! `FUN_1050_0f68`'s first gate site (`0x0fa7`) has an ambiguous fixup
//! window; the `FUN_1058_0b95` shape shared by its eleven sibling sites
//! is used and noted inline.
//!
//! **Unmodeled data.** Four static blobs live in the segment: the
//! 18-entry far-pointer table at `0x0000..0x47` (class registration),
//! two 0x3c-byte tables after `FUN_1050_0048` (`0xde..0x119`) and
//! `FUN_1050_011a` (`0x19d..0x1d8`), and the tail blob at
//! `0x2978..0x2a58` (far-pointer stubs plus the `"CharImage"` /
//! `"Sequence"` strings). `FUN_1000_4106` stack checks are omitted per
//! the maint.rs/rope.rs precedent. The ctor descriptor blocks around
//! `[bp-0x16..bp-0x12]` (Borland exception-frame cookie at `[bp-0x24]`,
//! marks `6/0xe/0x16`) are frame bookkeeping; the observable stores are
//! the descriptor-helper calls and the DGROUP writes, both modeled.
//!
//! **Status: unwired infrastructure** — ported 1:1 from the decomp plus
//! the disassembly as the base of truth; zero render delta (nothing
//! consumes it yet).

#![allow(non_snake_case)]
// FUN_* names are kept verbatim from the decomp/asm for cross-reference.

use crate::maint::Far;

/// The class tag the ctor stamps at `+0x00` (asm `0x02a8`) and the dtor
/// re-stamps before teardown (asm `0x02f2`).
pub const VMT_TAG: u16 = 0x2980;
/// `FUN_1050_025c`'s allocation size when `this` is null (asm `0x0274`).
pub const CTOR_ALLOC: u16 = 0xa6;
/// Sub-object offsets, ctor order (asm `0x02c1..0x0369`); the dtor
/// (`FUN_1050_05c5`, asm `0x05f7..0x067b`) runs them in reverse.
pub const SUB_BASES: [u16; 7] = [0x08, 0x17, 0x46, 0x55, 0x64, 0x73, 0x82];
/// The five display panels (`FUN_1050_0aeb`'s move set, asm
/// `0x0b24..0x0bb6`).
pub const PANEL_BASES: [u16; 5] = [0x46, 0x55, 0x64, 0x73, 0x82];
/// `FUN_1050_0762`'s jump-table ceiling (`ja 0x29`, asm `0x0778`).
pub const MSG_TABLE_LEN: usize = 0x2a;

/// A sub-object as seg-1050 sees it: the `+8/+0xa` coordinate pair and
/// the `+0xe` cursor-armed latch (the seg-1058 `Popup`'s `handle` /
/// `flag_e` — the bodies zero `+0xe` after each pose call).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct SubView {
    /// `+0x08` of the sub-object (absolutes `+0x10`, `+0x1f`, `+0x4e`…).
    pub word8: u16,
    /// `+0x0a`.
    pub word_a: u16,
    /// `+0x0e` — zeroed after each `api_pos_0c` use.
    pub flag_e: u8,
}

/// The seg-1050 binder object (0xa6 bytes). Doc offsets are the
/// decomp/asm absolutes. Omitted fields: `+0x02` (zeroed with the tag,
/// never read) and everything else no ported body touches.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Binder {
    /// `+0x00` class tag (`VMT_TAG`).
    pub vmt: u16,
    /// `+0x04` far — the `this+4` thing the seg-1120 helpers and
    /// `FUN_1050_26cc` read; host-set, never written in-segment.
    pub thing4: Far,
    /// `+0x08` chrome popup (pair = the `+0x10`/`+0x12` fields).
    pub sub8: SubView,
    /// `+0x17` chrome popup (pair = `+0x1f`/`+0x21`).
    pub sub17: SubView,
    /// `+0x46, +0x55, +0x64, +0x73, +0x82` display panels.
    pub panels: [SubView; 5],
    /// `+0x91` origin y (`FUN_1050_0aeb` adds param_3).
    pub x91: u16,
    /// `+0x93` origin x (`FUN_1050_0aeb` adds param_2).
    pub x93: u16,
    /// `+0x95..+0x98` far — the attached show (`NULL` = none).
    pub show: Far,
    /// `+0x99` highlight latch (ctor `0xffff`).
    pub item99: u16,
    /// `+0x9b` current item index (ctor `0xffff`).
    pub item9b: u16,
    /// `+0x9d` selected flag.
    pub flag9d: u8,
    /// `+0xa0` current queue word (`FUN_1050_1fa7`).
    pub mode_a0: u16,
    /// `+0xa2` previous queue word.
    pub mode_a2: u16,
    /// `+0xa4` gate latch (ctor 1; `1c91`/`16da` set, `1d14`/`1785` clear).
    pub armed_a4: u8,
    /// `+0xa5` flag (ctor 1; read by `1d14`/`1785`).
    pub flag_a5: u8,
}

impl Binder {
    /// Fresh object exactly as `FUN_1050_025c` leaves it after the field
    /// inits (asm `0x0371..0x03bb`).
    pub fn new() -> Binder {
        Binder {
            vmt: VMT_TAG,
            item99: 0xffff,
            item9b: 0xffff,
            armed_a4: 1,
            flag_a5: 1,
            ..Binder::default()
        }
    }
}

// =====================================================================
// Environment hooks — external-segment callees, exact call shapes.
// =====================================================================

/// Every callee that leaves the segment, one method per shape, each doc
/// carrying its resolving site. Handlers live outside this slice; the
/// host decides semantics. Where seg-1058's port names the same callee
/// the name is reused (`crate::seg1058`).
pub trait Seg1050Host {
    // ---- MAIN16 api object (DAT_11c0_4f0c) slots ----

    /// `es:[bx+0x0c]` — `(w8, wA, idx)` (asm `0x1a43`, `0x0e15`, `0x2229`…).
    fn api_pos_0c(&mut self, x: u16, y: u16, idx: u16) {
        let _ = (x, y, idx);
    }
    /// `es:[bx+0x24]` — `(w8, wA, v)` (asm `0x0967`, `0x1a65`, `0x18ba`…).
    fn api_24(&mut self, x: u16, y: u16, v: u16) {
        let _ = (x, y, v);
    }
    /// `es:[bx+0x2c]` — `(w8, wA, 0xffff, 0, w)` (asm `0x094d`, `0x10b1`…).
    fn api_select_2c(&mut self, x: u16, y: u16, sel: u16, b: u16, w: u16) {
        let _ = (x, y, sel, b, w);
    }
    /// `es:[bx+0x34]` — set image, the seg-1058 `api_set_image_34` slot;
    /// here `(w8, wA, idx)` (asm `0x044c`, `0x04c2`).
    fn api_set_image_34(&mut self, x: u16, y: u16, idx: u16) {
        let _ = (x, y, idx);
    }
    /// `es:[bx+0x40]` — `(w8, wA, dx, dy)` (asm `0x0b30..0x0bb6`).
    fn api_move_40(&mut self, x: u16, y: u16, dx: u16, dy: u16) {
        let _ = (x, y, dx, dy);
    }
    /// `es:[bx+0x44]` — `(w8, wA, pt.x, pt.y)` (asm `0x1335`, `0x1baa`…).
    fn api_bind_44(&mut self, x: u16, y: u16, px: u16, py: u16) {
        let _ = (x, y, px, py);
    }
    /// `es:[bx+0x4c]` — `(w8, wA, page)` (asm `0x2596..0x2670`, 7 sites).
    fn api_move_4c(&mut self, x: u16, y: u16, page: Far) {
        let _ = (x, y, page);
    }
    /// `es:[bx+0x70]` — cursor hide, the seg-1058 `api_cursor_hide_70`
    /// slot; `(w8, wA)` (asm `0x088c`, `0x1ec5..0x1f1f`).
    fn api_cursor_hide_70(&mut self, x: u16, y: u16) {
        let _ = (x, y);
    }
    /// `es:[bx+0x78]` — cursor query, the seg-1058 `api_cursor_query_78`
    /// slot; `(w8, wA)` → ax (asm `0x0413`, `0x2039`).
    fn api_cursor_query_78(&mut self, x: u16, y: u16) -> u16 {
        let _ = (x, y);
        0
    }
    /// `es:[bx+0x7c]` — `(w8, wA)` → dx:ax far page (asm `0x19f6`,
    /// `0x048e`, `0x1932`).
    fn api_page_7c(&mut self, x: u16, y: u16) -> Far {
        let _ = (x, y);
        Far::NULL
    }
    /// `es:[bx+0x108]` — DynArray fetch `(ss:&buf, idx)`; the port hands
    /// back the 8-byte record (asm reads `buf[0]`, `buf[2]` words and
    /// the `buf+4` dword: `0x28c2`, `0x27ae`, `0x295a`).
    fn api_dynarray_get(&mut self, index: u16, buf: &mut [u16; 4]) {
        let _ = index;
        *buf = [0; 4];
    }
    /// `es:[bx+0x110]` — `(idx)` → dx:ax (asm `0x2876`, `0x27fb`).
    fn api_dynarray_cnt(&mut self, index: u16) -> (i16, u16) {
        let _ = index;
        (0, 0)
    }
    /// `es:[bx+0x398]` — `(w8, wA, 7, 0)` (asm `0x0477`).
    fn api_398(&mut self, x: u16, y: u16, a: u16, b: u16) {
        let _ = (x, y, a, b);
    }
    /// `es:[bx+0xfc]` — `(si, 0/1)` (asm `0x23d2`, `0x24ee`).
    fn api_dim_fc(&mut self, si: u16, v: u16) {
        let _ = (si, v);
    }
    /// `es:[bx+0xf0]` — `(si)` (asm `0x23df`).
    fn api_f0(&mut self, si: u16) {
        let _ = si;
    }
    /// `es:[bx+0xf4]` — `(si)` (asm `0x23ec`).
    fn api_f4(&mut self, si: u16) {
        let _ = si;
    }

    // ---- seg-1058 popups / show elems (fixup-resolved) ----

    /// `FUN_1058_1c58(sub, 0, 0)` — popup ctor (asm `0x02c1..0x0369`).
    fn popup_ctor_1c58(&mut self, sub: Far, a: u16, b: u16) {
        let _ = (sub, a, b);
    }
    /// `FUN_1058_1d01(sub, 2)` — popup dtor (asm `0x0603..0x067b`).
    fn popup_dtor_1d01(&mut self, sub: Far, kind: u16) {
        let _ = (sub, kind);
    }
    /// `FUN_1058_1e34(sub)` — cursor save (`1c91`, `1ea4`).
    fn cursor_save_1e34(&mut self, sub: Far) {
        let _ = sub;
    }
    /// `FUN_1058_1ea6(sub)` — cursor restore (`1d14`).
    fn cursor_restore_1ea6(&mut self, sub: Far) {
        let _ = sub;
    }
    /// `FUN_1058_1ef3(sub)` — the gated save variant (`16da`, `1897`;
    /// asm `1058:0x1ef3`, outside the seg-1058 wave's range).
    fn cursor_save_gated_1ef3(&mut self, sub: Far) {
        let _ = sub;
    }
    /// `FUN_1058_1f4f(sub)` — the gated restore variant (`1785`;
    /// asm `1058:0x1f4f`).
    fn cursor_restore_gated_1f4f(&mut self, sub: Far) {
        let _ = sub;
    }
    /// `FUN_1058_1f9c(w8, wA, idx)` — unpose (asm `0x2112`, `0x22b5`…).
    fn pose_1f9c(&mut self, x: u16, y: u16, idx: u16) {
        let _ = (x, y, idx);
    }
    /// `FUN_1058_0b95(p)` → al — the hidden flag
    /// (`crate::seg1058::hidden_flag_0b95`; asm sites `0x06e6`, `0x08a6`,
    /// `0x09ed`, `0x0c73`, `0x0ccb`, `0x0da8`, `0x0ee8`, `0x100d`,
    /// `0x1273`, `0x1389`, `0x140b`, `0x152f`, `0x1659`, `0x17ec`,
    /// `0x1f67`, `0x238e`; `0x0fa7` noted in the module doc).
    fn hidden_flag_0b95(&mut self, p: Far) -> bool {
        let _ = p;
        false
    }
    /// `FUN_1058_0764(show)` → dx:ax — the `+0x51` sel far
    /// (`crate::seg1058::sel51_ptr_0764`; asm `0x0a51`, `0x0d11`,
    /// `0x1567`, `0x1691`, `0x1e16`).
    fn sel_ptr_0764(&mut self, show: Far) -> Far {
        let _ = show;
        Far::NULL
    }
    /// `FUN_1058_11df(show)` → ax = `[this+0x37]` (asm `0x1fef`).
    fn get_field37_11df(&mut self, show: Far) -> u16 {
        let _ = show;
        0
    }
    /// `FUN_1058_11fb(show)` → ax = `[this+0x35]` (asm `0x1ffe`).
    fn get_field35_11fb(&mut self, show: Far) -> u16 {
        let _ = show;
        0
    }
    /// `FUN_1058_1236(show, bit)` — the hidden-flag setter
    /// (`crate::seg1058::set_hidden_1236`; asm `0x0c91`, 6-byte shape).
    fn set_hidden_1236(&mut self, show: Far, bit: u8) {
        let _ = (show, bit);
    }

    // ---- seg-10e0 / 1120 / 1178 / 1198 surface ----

    /// `FUN_10e0_1963(ds, msg)` — the trace/abort sink (asm `0x079d`
    /// msg `0x5ea`, `0x2778` msg `0x5f6`).
    fn trace_10e0_1963(&mut self, ds: u16, msg: u16) {
        let _ = (ds, msg);
    }
    /// `FUN_1120_0efa(thing)` → dx:ax (asm `0x0512`, `0x0581`).
    fn h_1120_0efa(&mut self, thing: Far) -> Far {
        let _ = thing;
        Far::NULL
    }
    /// `FUN_1120_0f8c(page, show, thing)` — 12-byte (asm `0x0548`).
    fn h_1120_0f8c(&mut self, page: Far, show: Far, thing: Far) {
        let _ = (page, show, thing);
    }
    /// `FUN_1120_0f22(page, show, thing)` — 12-byte (asm `0x056c`).
    fn h_1120_0f22(&mut self, page: Far, show: Far, thing: Far) {
        let _ = (page, show, thing);
    }
    /// `FUN_1120_0ea5(thing, show)` — 8-byte (asm `0x05b4`).
    fn h_1120_0ea5(&mut self, thing: Far, show: Far) {
        let _ = (thing, show);
    }
    /// `FUN_1120_1472(thing, show)` → dx:ax (asm `0x0c10`).
    fn h_1120_1472(&mut self, thing: Far, show: Far) -> Far {
        let _ = (thing, show);
        Far::NULL
    }
    /// `FUN_1120_152a(thing, show)` → dx:ax (asm `0x0c36`).
    fn h_1120_152a(&mut self, thing: Far, show: Far) -> Far {
        let _ = (thing, show);
        Far::NULL
    }
    /// `FUN_1120_131d(thing, w)` (asm `0x1c85`).
    fn h_1120_131d(&mut self, thing: Far, w: u16) {
        let _ = (thing, w);
    }
    /// `FUN_1178_05bf(frame, show2, b, w, 0)` — the 14-byte frame install
    /// (asm `0x13c9`).
    fn frame_1178_05bf(&mut self, frame: Far, show: Far, b: u16, w: u16, z: u16) {
        let _ = (frame, show, b, w, z);
    }
    /// `FUN_1178_0624(frame, pt1, pt2, w, bit)` — the poster's drop
    /// (asm `0x14e1`); points are the `(y, x)` word pairs the ss-locals
    /// hold.
    fn frame_1178_0624(&mut self, frame: Far, pt1: (u16, u16), pt2: (u16, u16), w: u16, bit: u16) {
        let _ = (frame, pt1, pt2, w, bit);
    }
    /// `FUN_1178_056e(sub)` (asm `0x1f30`).
    fn frame_1178_056e(&mut self, sub: Far) {
        let _ = sub;
    }
    /// `FUN_1198_1147(n)` → dx (asm `0x0747`; `1→7`, else 0).
    fn map_1198_1147(&mut self, n: u16) -> u16 {
        match n {
            1 => 7,
            _ => 0,
        }
    }

    // ---- seg-1030 / 1000 / 1110 / 11b0 / DGROUP ----

    /// `FUN_1030_0913(this, tag)` (asm `0x0297`).
    fn ctor_1030_0913(&mut self, this: Far, tag: Far) {
        let _ = (this, tag);
    }
    /// `FUN_1030_0876(this, 0)` (asm `0x068b`).
    fn dispose_1030_0876(&mut self, this: Far, kind: u16) {
        let _ = (this, kind);
    }
    /// `FUN_1000_402a(bytes)` → dx:ax (asm `0x0277`).
    fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
        let _ = bytes;
        Far::NULL
    }
    /// `FUN_1000_3f8a(p)` (asm `0x069f`).
    fn free_1000_3f8a(&mut self, p: Far) {
        let _ = p;
    }
    /// `FUN_1000_47c9(src, dst)` with CX=8 (asm `0x2737`).
    fn far_copy_47c9(&mut self, src: Far, dst: Far, len: u16) {
        let _ = (src, dst, len);
    }
    /// `FUN_1110_0fa8(dst, src)` → dx:ax (asm `0x0075`, `0x009d`).
    fn desc_1110_0fa8(&mut self, dst: Far, src: Far) -> (u16, u16) {
        let _ = (dst, src);
        (0, 0)
    }
    /// `FUN_1110_1486(dst, src)` → dx:ax (asm `0x008d`).
    fn desc_1110_1486(&mut self, dst: Far, src: Far) -> (u16, u16) {
        let _ = (dst, src);
        (0, 0)
    }
    /// `FUN_1110_0e42(buf, a)` → dx:ax (asm `0x014d`, `0x0206`).
    fn desc_1110_0e42(&mut self, buf: Far, a: Far) -> (u16, u16) {
        let _ = (buf, a);
        (0, 0)
    }
    /// `FUN_1110_0f3c(buf, 2, this)` (asm `0x00b9`, `0x0178`, `0x0237`).
    fn desc_1110_0f3c(&mut self, buf: Far, n: u16, this: Far) {
        let _ = (buf, n, this);
    }
    /// `FUN_11b0_0000` — the `ax=bx=0xffff` ctor prologue helper
    /// (asm `0x0060`, `0x0132`, `0x01f1`).
    fn ctor_prologue_11b0(&mut self) {}
    /// `mov ss:[0x14], ax` — DGROUP store from the ctor tail
    /// (asm `0x00d1`, `0x018f`, `0x024e`).
    fn dgroup_store_14(&mut self, v: u16) {
        let _ = v;
    }
    /// `inc/dec dword ss:[0x10]` — the live-object counter
    /// (asm `0x03d5`, `0x05da`).
    fn bump_live(&mut self, delta: i32) {
        let _ = delta;
    }

    // ---- foreign far memory (show elem, DynArray pages) ----

    /// Word read through a far pointer. `None` models the null-deref
    /// fault (fault-guard).
    fn far_word(&mut self, at: Far, disp: u16) -> Option<u16> {
        let _ = (at, disp);
        None
    }
    /// Byte read through a far pointer.
    fn far_byte(&mut self, at: Far, disp: u16) -> Option<u8> {
        let _ = (at, disp);
        None
    }
    /// Dword read through a far pointer.
    fn far_dword(&mut self, at: Far, disp: u16) -> Option<u32> {
        let _ = (at, disp);
        None
    }
}

fn sub_at(base: u16) -> Far {
    Far { off: base, seg: 0x1050 }
}

/// `les bx, es:[p+disp]` — the double dereference (`0x0bde`-shaped;
/// 0762 `0x07bd`, 086b `0x08e7`, 2056 `0x21a1`, 2248 `0x2304`, 1a01
/// `0x1b29`, 121b `0x12c6`). `None` = the fault guard.
fn ptr_field(env: &mut dyn Seg1050Host, p: Far, disp: u16) -> Option<Far> {
    if p == Far::NULL {
        return None;
    }
    let lo = env.far_word(p, disp)?;
    let hi = env.far_word(p, disp + 2)?;
    Some(Far { off: lo, seg: hi })
}

/// `[[show]+0x55].[+0x20]` — the panel stride (`0x07c6`, `0x08f0`,
/// `0x0e38`, `0x21f9`, `0x233b`); fault-guarded to 0.
fn panel_stride(env: &mut dyn Seg1050Host, show: Far) -> u16 {
    ptr_field(env, show, 0x55)
        .and_then(|p2| env.far_word(p2, 0x20))
        .unwrap_or(0)
}

/// `[[show]+0x55].[+0x22]` — the column base (`0x0de5`, `0x1b32`,
/// `0x21aa`, `0x230d`); fault-guarded to 0.
fn panel_column(env: &mut dyn Seg1050Host, show: Far) -> u16 {
    ptr_field(env, show, 0x55)
        .and_then(|p2| env.far_word(p2, 0x22))
        .unwrap_or(0)
}

/// The shared show gate. `hidden_first` selects the hook order: the
/// `0b95`-first variant (`06c1` `0x06e6`, `086b` `0x08a6`) vs the
/// `[+0x3d]`-first variant (`098f` `0x09df`, `0d78` `0x0d9a`, `0eb8`
/// `0x0eda`, `0f68` `0x0f9a`, `121b` `0x1266`/`0x137c`, `13db`
/// `0x13fd`, `14f3` `0x1521`, `161d` `0x164b`, `1ea4` `0x1f5a`, `235e`
/// `0x2381`). Passes iff show set, `0b95`, `[+0x3d] != 0`, `[+0x17] != 0`.
fn gate(env: &mut dyn Seg1050Host, this: &Binder, hidden_first: bool) -> Option<Far> {
    let show = this.show;
    if show == Far::NULL {
        return None;
    }
    if hidden_first {
        if !env.hidden_flag_0b95(show) {
            return None;
        }
        if !env.far_byte(show, 0x3d).map(|b| b != 0).unwrap_or(false) {
            return None;
        }
    } else {
        if !env.far_byte(show, 0x3d).map(|b| b != 0).unwrap_or(false) {
            return None;
        }
        if !env.hidden_flag_0b95(show) {
            return None;
        }
    }
    if env.far_word(show, 0x17) != Some(0) {
        Some(show)
    } else {
        None
    }
}

// =====================================================================
// FUN_1050_0048 / 011a / 01d9 — the descriptor ctors (asm-only)
// =====================================================================

/// `FUN_1050_0048(this, tag1, tag2)` — asm `0x0048..0x00dd`:
/// `FUN_11b0_0000` prologue (`0x0060`), `FUN_1110_0fa8(buf, tag1)`
/// (`0x0075`), `FUN_1110_1486(buf, tag2)` → R (`0x008d`),
/// `FUN_1110_0fa8(this, R)` (`0x009d`), `FUN_1110_0f3c(buf, 2, this)`
/// (`0x00b9`), cursor += 4 (`0x00c6`), `ss:[0x14] = [bp-0x30]`
/// (`0x00d1`). The epilogue's `pop ax/pop dx` return registers are
/// stack sweep — no modeled return.
pub fn FUN_1050_0048(env: &mut dyn Seg1050Host, me: Far, buf: Far, tag1: Far, tag2: Far) {
    env.ctor_prologue_11b0();
    let _ = env.desc_1110_0fa8(buf, tag1);
    let (r_off, r_seg) = env.desc_1110_1486(buf, tag2);
    let _ = env.desc_1110_0fa8(me, Far { off: r_off, seg: r_seg });
    env.desc_1110_0f3c(buf, 2, me);
    env.dgroup_store_14(0);
}

/// `FUN_1050_011a(this, f1, f2)` — asm `0x011a..0x019c`: `R =
/// FUN_1110_0e42(buf, f1)` (`0x014d`; the `f2` pushes at `0x013c` are
/// hoisted above the call and land in `FUN_1050_0048`'s third slot),
/// then `FUN_1050_0048(this, R, f2)` (`0x015e e8e7fe`),
/// `FUN_1110_0f3c(buf, 2, this)` (`0x0178`), cursor += 4 (`0x0185`).
pub fn FUN_1050_011a(env: &mut dyn Seg1050Host, me: Far, buf: Far, f1: Far, f2: Far) {
    env.ctor_prologue_11b0();
    let (r_off, r_seg) = env.desc_1110_0e42(buf, f1);
    FUN_1050_0048(env, me, buf, Far { off: r_off, seg: r_seg }, f2);
    env.desc_1110_0f3c(buf, 2, me);
    env.dgroup_store_14(0);
}

/// `FUN_1050_01d9(this, f1)` — asm `0x01d9..0x025b`: `R =
/// FUN_1110_0e42(buf, f1)` (one descriptor, `0x01fb..0x020b`), then
/// `FUN_1050_0048(this, f1, R)` (asm `0x020e..0x0220` pushes
/// `dx,ax,[bp+0xc],[bp+0xa],[bp+8],[bp+6]`), `FUN_1110_0f3c(buf, 2,
/// this)` (`0x0237`), cursor += 4 (`0x0244`).
pub fn FUN_1050_01d9(env: &mut dyn Seg1050Host, me: Far, buf: Far, f1: Far) {
    env.ctor_prologue_11b0();
    let (r_off, r_seg) = env.desc_1110_0e42(buf, f1);
    FUN_1050_0048(env, me, buf, f1, Far { off: r_off, seg: r_seg });
    env.desc_1110_0f3c(buf, 2, me);
    env.dgroup_store_14(0);
}

// =====================================================================
// FUN_1050_025c — the binder constructor
// =====================================================================

/// `FUN_1050_025c(this, tag1, tag2)` → this — asm `0x025c..0x03e4`: when
/// `this` is null, `FUN_1000_402a(0xa6)` (`0x0277`; `je 0x179` returns
/// null on failure), `FUN_1030_0913(this, tag1)` (`0x0297`), VMT stamp +
/// field inits (`0x02a2`, `0x0371..0x03bb`), seven `FUN_1058_1c58(sub,
/// 0, 0)` ctors in [`SUB_BASES`] order (`0x02c1..0x0369`), then
/// `FUN_1050_2567(this, tag2)` (`0x03cf e89521`) and the live-counter
/// bump (`0x03d5`). Returns `this` (`0x03db`).
pub fn FUN_1050_025c(
    env: &mut dyn Seg1050Host,
    this: &mut Binder,
    me: Option<Far>,
    tag1: Far,
    tag2: Far,
) -> Far {
    let me = match me {
        Some(m) => m,
        None => {
            let m = env.alloc_1000_402a(CTOR_ALLOC);
            if m == Far::NULL {
                return Far::NULL; // je 0x179 (asm 0x0287)
            }
            m
        }
    };
    env.ctor_1030_0913(me, tag1); // 0x0297
    *this = Binder::new(); // VMT stamp 0x02a2 + inits 0x0371..0x03bb
    for &base in SUB_BASES.iter() {
        env.popup_ctor_1c58(sub_at(base), 0, 0); // 0x02c1..0x0369
    }
    FUN_1050_2567(env, this, tag2); // 0x03cf
    env.bump_live(1); // 0x03d5
    me
}

// =====================================================================
// FUN_1050_03e5 — the poster prepare (asm-only)
// =====================================================================

/// `FUN_1050_03e5(this)` → bool — asm `0x03e5..0x05c4`. When
/// `[this+0xa0] != 3` (`0x03fa`, else return 1 at `0x05bc`): `q =
/// api_cursor_query_78(panel1)` (`0x0413`); `idx = [this+0x9b]+2`;
/// `api_set_image_34(panel1, idx)`, `panel1.[+0xe] = 0`, `[this+0xa5] =
/// 0` (`0x043a..0x045e`); `api_398(panel1, 7, 0)` (`0x0477`);
/// `page = api_page_7c(panel1)` (`0x048e`); `api_set_image_34(panel1,
/// q)` again, `[+0xe] = 0`, `[this+0xa5] = 1` (`0x04b0..0x04d4`). Then
/// the page reconcile (`0x04da..0x05b9`): when the dword at
/// `([this+0x95])+0x39` differs from `page` (`0x04da..0x0505`),
/// `FUN_1120_0efa(this+4)` (`0x0512`) and the 12-byte
/// `FUN_1120_0f8c`/`FUN_1120_0f22` call chosen by whether its result
/// equals the show (`0x052b`/`0x054f`); when it matches,
/// `FUN_1120_0efa` (`0x0581`) and — unless the result equals the show —
/// `FUN_1120_0ea5(this+4, show)` (`0x05b4`). Returns 1.
pub fn FUN_1050_03e5(env: &mut dyn Seg1050Host, this: &mut Binder) -> bool {
    if this.mode_a0 == 3 {
        return true; // je 0x1d7 → 0x05bc
    }
    let q = env.api_cursor_query_78(this.panels[0].word8, this.panels[0].word_a); // 0x0413
    let idx = this.item9b.wrapping_add(2);
    let p1 = (this.panels[0].word8, this.panels[0].word_a);
    env.api_set_image_34(p1.0, p1.1, idx); // 0x044c
    this.panels[0].flag_e = 0;
    this.flag_a5 = 0;
    env.api_398(p1.0, p1.1, 7, 0); // 0x0477
    let page = env.api_page_7c(p1.0, p1.1); // 0x048e
    env.api_set_image_34(p1.0, p1.1, q); // 0x04c2
    this.panels[0].flag_e = 0;
    this.flag_a5 = 1;
    // 0x04da..0x05b9 — reconcile `page` against `[[this+0x95]+0x39]`.
    let rec = this.show.disp(0x39);
    let seg_ok = env.far_word(rec, 2) == Some(page.seg);
    let off_ok = env.far_word(rec, 0) == Some(page.off);
    let f = env.h_1120_0efa(this.thing4);
    if !(seg_ok && off_ok) {
        if f == this.show {
            env.h_1120_0f8c(page, this.show, this.thing4); // 0x0548
        } else {
            env.h_1120_0f22(page, this.show, this.thing4); // 0x056c
        }
    } else if f != this.show {
        env.h_1120_0ea5(this.thing4, this.show); // 0x05b4
    }
    true
}

// =====================================================================
// FUN_1050_05c5 / 06ac — teardown
// =====================================================================

/// `FUN_1050_05c5(this, flags)` — asm `0x05c5..0x06ab`: live-counter
/// decrement (`0x05da`), `FUN_1058_1d01(sub, 2)` × 7 in reverse
/// [`SUB_BASES`] order (`0x05f7..0x067b`), `FUN_1030_0876(this, 0)`
/// (`0x068b`), and when `flags & 1` a `FUN_1000_3f8a(this)` free
/// (`0x069f`). The VMT re-stamp (`0x05e9..0x05f2`) writes through the
/// raw handle in the binary; the ported `Binder` keeps its fields.
pub fn FUN_1050_05c5(env: &mut dyn Seg1050Host, flags: u16, handle: Far) {
    env.bump_live(-1); // 0x05da
    for &base in SUB_BASES.iter().rev() {
        env.popup_dtor_1d01(sub_at(base), 2); // 0x05f7..0x067b
    }
    env.dispose_1030_0876(handle, 0); // 0x068b
    if flags & 1 != 0 {
        env.free_1000_3f8a(handle); // 0x069f
    }
}

/// `FUN_1050_06ac()` — asm `0x06ac..0x06c0`: stack check only; no
/// state, no calls.
pub fn FUN_1050_06ac() {}

// =====================================================================
// FUN_1050_06c1 / 0734 / 0762 / 086b — the message dispatcher family
// =====================================================================

/// `FUN_1050_06c1(this, w)` → bool — asm `0x06c1..0x0733`: the gate
/// (`0b95` at `0x06e6`, `[+0x3d]` at `0x06f5`, `[+0x17]` at `0x0704`),
/// false on any failure; else tail-call `FUN_1050_0762(this, w)`
/// (`0x0727 e83800`) and return its result.
pub fn FUN_1050_06c1(env: &mut dyn Seg1050Host, this: &mut Binder, w: u16) -> bool {
    if gate(env, this, true).is_none() {
        return false;
    }
    FUN_1050_0762(env, this, w)
}

/// `FUN_1050_0734(this)` — asm `0x0734..0x0761`: `FUN_1050_086b(this,
/// FUN_1198_1147(1))` (`0x0747`; the mapper maps `1 → 7`).
pub fn FUN_1050_0734(env: &mut dyn Seg1050Host, this: &mut Binder) {
    let n = env.map_1198_1147(1);
    FUN_1050_086b(env, this, n);
}

/// `FUN_1050_0762`'s jump table at `0x0817`: 42 LE word entries decoded
/// from the segment bytes. Values are case-block addresses; `0x0797`
/// keeps the incoming SI (the block jumps straight to the tail).
pub const MSG_TABLE: [u16; MSG_TABLE_LEN] = [
    0x0784, 0x078d, 0x078d, 0x078d, 0x078d, 0x078d, 0x0788, 0x078d, 0x0788, 0x078d, 0x078d,
    0x078d, 0x0797, 0x0797, 0x078d, 0x0797, 0x0797, 0x0788, 0x0784, 0x0788, 0x0792, 0x0792,
    0x0784, 0x0792, 0x0792, 0x0788, 0x0792, 0x0792, 0x0784, 0x0792, 0x0792, 0x0784, 0x0792,
    0x0788, 0x0788, 0x0788, 0x0792, 0x0792, 0x0797, 0x0788, 0x0788, 0x0788,
];

fn table_si(entry: u16) -> u16 {
    match entry {
        0x0784 => 0,
        0x0788 => 1,
        0x078d => 2,
        0x0792 => 3,
        _ => 0, // 0x0797 — si unchanged from entry (0 on the ported path)
    }
}

/// `FUN_1050_0762(this, msg)` → bool — asm `0x0762..0x0816`: switch over
/// `msg` through [`MSG_TABLE`] (`> 0x29` → `FUN_10e0_1963(ds, 0x5ea)` at
/// `0x079d` and `si = 4`); when `[this+0x99] == si` return false
/// (`0x07a8..0x07b0`); else `total = [this+0x9b] + [[show]+0x55].[+0x20]*5 +
/// si + 0x1e` (`0x07b2..0x07d4`), `api_pos_0c(panel4, total)` +
/// `panel4.[+0xe] = 0` (`0x07e6..0x0802`), `[this+0x99] = si` (`0x080a`),
/// return false (al unset on this path).
pub fn FUN_1050_0762(env: &mut dyn Seg1050Host, this: &mut Binder, msg: u16) -> bool {
    let si = if (msg as usize) < MSG_TABLE_LEN {
        table_si(MSG_TABLE[msg as usize])
    } else {
        env.trace_10e0_1963(0xffff, 0x5ea); // 0x079d
        4
    };
    if this.item99 == si {
        return false;
    }
    let total = this
        .item9b
        .wrapping_add(panel_stride(env, this.show).wrapping_mul(5))
        .wrapping_add(si)
        .wrapping_add(0x1e);
    let (x, y) = (this.panels[3].word8, this.panels[3].word_a);
    env.api_pos_0c(x, y, total); // 0x07f8
    this.panels[3].flag_e = 0;
    this.item99 = si;
    false
}

/// `FUN_1050_086b(this, w)` — asm `0x086b..0x098e`: `api_cursor_hide_70(
/// panel4)` first (`0x088c`), then the gate (`0b95` at `0x08a6`); on
/// pass: `total = [this+0x9b] + [[show]+0x55].[+0x20]*5 + 0x1e`
/// (`0x08dc..0x08fb`), `api_pos_0c(panel4, total)` + flag clear
/// (`0x090e..0x092a`), `api_select_2c(panel4, 0xffff, 0, w)`
/// (`0x0935..0x0951`), two `api_24(panel5, 0)` calls (`0x0954..0x0985`).
pub fn FUN_1050_086b(env: &mut dyn Seg1050Host, this: &mut Binder, w: u16) {
    let (x4, y4) = (this.panels[3].word8, this.panels[3].word_a);
    env.api_cursor_hide_70(x4, y4); // 0x088c
    if gate(env, this, true).is_none() {
        return;
    }
    let total = this
        .item9b
        .wrapping_add(panel_stride(env, this.show).wrapping_mul(5))
        .wrapping_add(0x1e);
    env.api_pos_0c(x4, y4, total); // 0x0920
    this.panels[3].flag_e = 0;
    env.api_select_2c(x4, y4, 0xffff, 0, w); // 0x094d
    let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
    env.api_24(x5, y5, 0); // 0x0967
    env.api_24(x5, y5, 0); // 0x0981
}

// =====================================================================
// FUN_1050_098f — the attach
// =====================================================================

/// `FUN_1050_098f(this, show, w)` → bool — asm `0x098f..0x0aea`. When
/// `show` is set with `+0x17 != 0`: `FUN_1050_1dfd(this, show, false)`
/// first (`0x09cd`). Then, when `show` is set with `+0x3d != 0`,
/// `FUN_1058_0b95` (`0x09ec`) and `+0x17 == 0`: store
/// `[this+0x95] = show` (`0x0a18`), `FUN_1050_267e(this, show+0x39)`
/// (`0x0a3d`), `page = FUN_1058_0764(show)` (`0x0a51`),
/// `FUN_1050_2056(this, page)` (`0x0a62`). Otherwise, when the previous
/// show is set with `+0x17 != 0`: `FUN_1050_16da(this)` (`0x0a98`) and
/// `FUN_1050_2248(this)` (`0x0aa6`), then store the (possibly null) new
/// show (`0x0aad`). Both paths end with `api_select_2c(panel5, 0xffff,
/// 0, w)` (`0x0ac0..0x0ade`) and return 1.
pub fn FUN_1050_098f(env: &mut dyn Seg1050Host, this: &mut Binder, show: Far, w: u16) -> bool {
    if show != Far::NULL && env.far_word(show, 0x17) != Some(0) {
        FUN_1050_1dfd(env, this, show, false); // 0x09cd
    }
    let do_attach = show != Far::NULL
        && env.far_byte(show, 0x3d).map(|b| b != 0).unwrap_or(false)
        && env.hidden_flag_0b95(show)
        && env.far_word(show, 0x17) == Some(0);
    if do_attach {
        this.show = show; // 0x0a18..0x0a24
        FUN_1050_267e(env, this, show.disp(0x39)); // 0x0a3d
        let page = env.sel_ptr_0764(show); // 0x0a51
        FUN_1050_2056(env, this, page); // 0x0a62
    } else {
        if this.show != Far::NULL && env.far_word(this.show, 0x17) != Some(0) {
            FUN_1050_16da(env, this); // 0x0a98
            FUN_1050_2248(env, this); // 0x0aa6
        }
        this.show = show; // 0x0aad..0x0ab8
    }
    let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
    env.api_select_2c(x5, y5, 0xffff, 0, w); // 0x0ada
    true
}

// =====================================================================
// FUN_1050_0aeb — the group move
// =====================================================================

/// `FUN_1050_0aeb(this, dx, dy)` — decomp `main16_raw.c:10611-10637`,
/// asm `0x0aeb..0x0bc9`: `[this+0x93] += dx` (`0x0b08`), `[this+0x91] +=
/// dy` (`0x0b10`), then five `api_move_40` calls over [`PANEL_BASES`]
/// order with each panel's `(w8, wA)` pair and the deltas
/// (`0x0b1b..0x0bbe`).
pub fn FUN_1050_0aeb(env: &mut dyn Seg1050Host, this: &mut Binder, dx: u16, dy: u16) {
    this.x93 = this.x93.wrapping_add(dx);
    this.x91 = this.x91.wrapping_add(dy);
    for i in 0..5 {
        let (x, y) = (this.panels[i].word8, this.panels[i].word_a);
        env.api_move_40(x, y, dx, dy);
    }
}

// =====================================================================
// FUN_1050_0bca — the pose/select
// =====================================================================

/// `FUN_1050_0bca(this, rec, w)` → bool — asm `0x0bca..0x0d77`: body
/// iff `[show+0x17] == 0` (`0x0be4..0x0bf8`); `r1 =
/// FUN_1120_1472(this+4, show)`, `r2 = FUN_1120_152a(this+4, show)`
/// (`0x0c10`/`0x0c36`); `b1 = r1.seg <= rec.seg <= r2.seg`
/// (`0x0c44..0x0c63`); when `FUN_1058_0b95(show) != b1`,
/// `FUN_1058_1236(show, b1)` (`0x0c91`); `FUN_1050_267e(this, rec)`
/// (`0x0ca7 e8d419`); re-gate the refreshed show (`0x0cba..0x0cf4`) →
/// `FUN_1050_1785(this)` (`0x0cfd e8840a`), `page =
/// FUN_1058_0764(show)` (`0x0d11`), `FUN_1050_2056(this, page)`
/// (`0x0d22 e83013`); else `FUN_1050_16da(this)` (`0x0d33 e8a409`) +
/// `FUN_1050_2248(this)` (`0x0d41 e80415`); then
/// `api_select_2c(panel5, 0xffff, 0, w)` and return 1.
pub fn FUN_1050_0bca(env: &mut dyn Seg1050Host, this: &mut Binder, rec: Far, w: u16) -> bool {
    if env.far_word(this.show, 0x17) == Some(0) {
        let thing = this.thing4;
        let r1 = env.h_1120_1472(thing, this.show);
        let r2 = env.h_1120_152a(thing, this.show);
        let b1 = rec.seg >= r1.seg && rec.seg <= r2.seg;
        if env.hidden_flag_0b95(this.show) != b1 {
            env.set_hidden_1236(this.show, u8::from(b1)); // 0x0c91
        }
        FUN_1050_267e(env, this, rec); // 0x0ca7
        let show = this.show;
        let keep = env.far_byte(show, 0x3d).map(|b| b != 0).unwrap_or(false)
            && env.hidden_flag_0b95(show)
            && env.far_word(show, 0x17) != Some(0);
        if keep {
            FUN_1050_1785(env, this); // 0x0cfd
            let page = env.sel_ptr_0764(show); // 0x0d11
            FUN_1050_2056(env, this, page); // 0x0d22
        } else {
            FUN_1050_16da(env, this); // 0x0d33
            FUN_1050_2248(env, this); // 0x0d41
        }
    }
    let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
    env.api_select_2c(x5, y5, 0xffff, 0, w); // 0x0d56
    true
}

// =====================================================================
// FUN_1050_0d78 / 0eb8 / 0f68 / 1127 — pose and selection
// =====================================================================

/// `FUN_1050_0d78(this, w)` → bool — asm `0x0d78..0x0eb7`: on the gate
/// (`[+0x3d]` first at `0x0d9a`): `total5 = [this+0x9b] +
/// [[show]+0x55].[+0x22] + 0xa` (`0x0dd8..0x0df0`), `api_pos_0c(panel5,
/// total5)` + flag clear (`0x0e03..0x0e1f`); `total4 = [this+0x9b] +
/// [[show]+0x55].[+0x20]*5 + 0x1e` (`0x0e24..0x0e44`), `api_pos_0c(
/// panel4, total4)` + flag clear (`0x0e56..0x0e72`); else
/// `FUN_1050_2248(this)` (`0x0e81 e8c413`); then
/// `api_select_2c(panel5, 0xffff, 0, w)`, return 1.
pub fn FUN_1050_0d78(env: &mut dyn Seg1050Host, this: &mut Binder, w: u16) -> bool {
    if gate(env, this, false).is_some() {
        let t5 = this.item9b.wrapping_add(panel_column(env, this.show)).wrapping_add(0xa);
        let t4 = this
            .item9b
            .wrapping_add(panel_stride(env, this.show).wrapping_mul(5))
            .wrapping_add(0x1e);
        let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
        env.api_pos_0c(x5, y5, t5); // 0x0e15
        this.panels[4].flag_e = 0;
        let (x4, y4) = (this.panels[3].word8, this.panels[3].word_a);
        env.api_pos_0c(x4, y4, t4); // 0x0e68
        this.panels[3].flag_e = 0;
    } else {
        FUN_1050_2248(env, this); // 0x0e80
    }
    let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
    env.api_select_2c(x5, y5, 0xffff, 0, w); // 0x0ea7
    true
}

/// `FUN_1050_0eb8(this, sel, w)` → bool — asm `0x0eb8..0x0f67`: on the
/// gate, `FUN_1050_2056(this, sel)` (`0x0f21 e83211`); else
/// `FUN_1050_2248(this)` (`0x0f31 e81413`); then
/// `api_select_2c(panel5, 0xffff, 0, w)`, return 1.
pub fn FUN_1050_0eb8(env: &mut dyn Seg1050Host, this: &mut Binder, sel: Far, w: u16) -> bool {
    if gate(env, this, false).is_some() {
        FUN_1050_2056(env, this, sel); // 0x0f21
    } else {
        FUN_1050_2248(env, this); // 0x0f31
    }
    let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
    env.api_select_2c(x5, y5, 0xffff, 0, w); // 0x0f57
    true
}

/// `FUN_1050_0f68(this, w, flag)` → bool — the select. asm
/// `0x0f68..0x1126`: false when `[this+0x9d] != 0` (`0x0f80..0x0f86`);
/// gate (`0b95` window at `0x0fa7`, see the module note); when gated:
/// `FUN_1050_1dfd(this, show, true)` (`0x0fea e8100e`); then when
/// `flag != 0` and `[this+0xa0] != 3` (`0x1039..0x1048`):
/// `api_pos_0c(panel1, [this+0x9b]+3)` + flag clear (`0x0f67..0x1083`);
/// unconditionally `[this+0x9d] = flag` (`0x108b..0x108e`),
/// `api_select_2c(panel1, 0xffff, 0, w)` (`0x1099..0x10b5`), four
/// `api_24(panelN, 0)` for panels 2..5 (`0x10b8..0x1117`), return 1.
pub fn FUN_1050_0f68(env: &mut dyn Seg1050Host, this: &mut Binder, w: u16, flag: u8) -> bool {
    if this.flag9d != 0 {
        return false;
    }
    if gate(env, this, false).is_some() {
        let show = this.show;
        FUN_1050_1dfd(env, this, show, true); // 0x0fea
        if flag != 0 && this.mode_a0 != 3 {
            let idx = this.item9b.wrapping_add(3);
            let (x1, y1) = (this.panels[0].word8, this.panels[0].word_a);
            env.api_pos_0c(x1, y1, idx); // 0x1079
            this.panels[0].flag_e = 0;
        }
    }
    this.flag9d = flag;
    let (x1, y1) = (this.panels[0].word8, this.panels[0].word_a);
    env.api_select_2c(x1, y1, 0xffff, 0, w); // 0x10b1
    for p in this.panels.iter_mut().skip(1) {
        let (x, y) = (p.word8, p.word_a);
        env.api_24(x, y, 0);
    }
    true
}

/// `FUN_1050_1127(this, w, flag)` → bool — the deselect mirror. asm
/// `0x1127..0x121a`: false when `[this+0x9d] == 0` (`0x113f..0x1145`);
/// when `flag != 0`: `api_pos_0c(panel1, 1)` + flag clear
/// (`0x115e..0x1179`); `[this+0x9d] = 0` (`0x117e..0x1184`),
/// `api_select_2c(panel1, 0xffff, 0, w)`, four `api_24(panels 2..5, 0)`,
/// return 1.
pub fn FUN_1050_1127(env: &mut dyn Seg1050Host, this: &mut Binder, w: u16, flag: u8) -> bool {
    if this.flag9d == 0 {
        return false;
    }
    if flag != 0 {
        let (x1, y1) = (this.panels[0].word8, this.panels[0].word_a);
        env.api_pos_0c(x1, y1, 1); // 0x116f
        this.panels[0].flag_e = 0;
    }
    this.flag9d = 0;
    let (x1, y1) = (this.panels[0].word8, this.panels[0].word_a);
    env.api_select_2c(x1, y1, 0xffff, 0, w); // 0x11a5
    for p in this.panels.iter_mut().skip(1) {
        let (x, y) = (p.word8, p.word_a);
        env.api_24(x, y, 0);
    }
    true
}

// =====================================================================
// FUN_1050_121b / 13db — the pose-and-frame / the poster drop
// =====================================================================

/// `FUN_1050_121b(this, show2, w)` → bool — asm `0x121b..0x13da`: `r =
/// FUN_1050_1fd7(this, [this+0x95])`, `b = r > 0` (`0x122d..0x1253`); on
/// the gate: `FUN_1050_16da(this)` (`0x12a8 e82e04`), `n = (b ? 4 : 3) +
/// [[show]+0x41].[+8]*1000` (`0x12bb..0x12d9`), `api_pos_0c(sub8, n)` +
/// flag clear (`0x12eb..0x1307`), `page1 = FUN_1050_19d6(this)`
/// (`0x1313 e8bf06`), `api_bind_44(+0x10, +0x12, [page1])` (`0x1326..0x1339`),
/// `page2 = FUN_1050_19d6(this)` (`0x1343 e88f06`), `api_bind_44(+0x1f,
/// +0x21, [page2])` (`0x1350..0x1369`); re-gate and run
/// `FUN_1178_05bf(this+0x17, show2, b, w, 0)` (the 14-byte call,
/// `0x13c9`); return 1.
pub fn FUN_1050_121b(env: &mut dyn Seg1050Host, this: &mut Binder, show2: Far, w: u16) -> bool {
    let r0 = FUN_1050_1fd7(env, this, this.show);
    let b = u16::from(r0 > 0);
    if gate(env, this, false).is_some() {
        FUN_1050_16da(env, this); // 0x12a8
        let base = ptr_field(env, this.show, 0x41)
            .and_then(|p2| env.far_word(p2, 8))
            .unwrap_or(0);
        let n = (if b != 0 { 4u16 } else { 3u16 }).wrapping_add(base.wrapping_mul(1000));
        let (x8, y8) = (this.sub8.word8, this.sub8.word_a);
        env.api_pos_0c(x8, y8, n); // 0x12fd
        this.sub8.flag_e = 0;
        for pair in [&this.sub8, &this.sub17] {
            let page = FUN_1050_19d6(env, this); // 0x1313 / 0x1343
            let px = env.far_word(page, 0).unwrap_or(0);
            let py = env.far_word(page, 2).unwrap_or(0);
            env.api_bind_44(pair.word8, pair.word_a, px, py); // 0x1335 / 0x1365
        }
    }
    if gate(env, this, false).is_some() {
        env.frame_1178_05bf(sub_at(0x17), show2, b, w, 0); // 0x13c9
    }
    true
}

/// `FUN_1050_13db(this, from, to, w)` → bool — the poster drop (the
/// brief's `:13db`). asm `0x13db..0x14f2`: on the first gate,
/// `FUN_1050_16da(this)` (`0x143d e89902`); `x1 = from.x + [this+0x93]`,
/// `y1 = from.y + [this+0x91]`, likewise for `to` (`0x1444..0x1487`);
/// the frame bit is the second gate's `[+0x3d] != 0 && [+0x17] != 0`
/// (`0x148a..0x14bb`, no `0b95` here); `FUN_1178_0624(this+0x17,
/// pt1, pt2, w, bit)` (`0x14e1`); return 1.
pub fn FUN_1050_13db(
    env: &mut dyn Seg1050Host,
    this: &mut Binder,
    from: (u16, u16),
    to: (u16, u16),
    w: u16,
) -> bool {
    if gate(env, this, false).is_some() {
        FUN_1050_16da(env, this); // 0x143d
    }
    let pt1 = (from.0.wrapping_add(this.x91), from.1.wrapping_add(this.x93));
    let pt2 = (to.0.wrapping_add(this.x91), to.1.wrapping_add(this.x93));
    let bit = u16::from(
        env.far_byte(this.show, 0x3d).map(|b| b != 0).unwrap_or(false)
            && env.far_word(this.show, 0x17) != Some(0),
    );
    env.frame_1178_0624(sub_at(0x17), pt1, pt2, w, bit); // 0x14e1
    true
}

// =====================================================================
// FUN_1050_14f3 / 15c0 / 161d — re-pose wrappers
// =====================================================================

/// `FUN_1050_14f3(this, w)` → bool — asm `0x14f3..0x15bf`: no show →
/// straight to the tail (`0x150f`); gate pass: `page =
/// FUN_1058_0764(show)` (`0x1567`), `FUN_1050_2056(this, page)` (`0x1579
/// e8da0a`); gate fail: `FUN_1050_2248(this)` (`0x1588 e8bc0c`); then
/// `api_select_2c(panel5, 0xffff, 0, w)`, return 1.
pub fn FUN_1050_14f3(env: &mut dyn Seg1050Host, this: &mut Binder, w: u16) -> bool {
    if this.show != Far::NULL {
        if gate(env, this, false).is_some() {
            let page = env.sel_ptr_0764(this.show); // 0x1567
            FUN_1050_2056(env, this, page); // 0x1579
        } else {
            FUN_1050_2248(env, this); // 0x1588
        }
    }
    let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
    env.api_select_2c(x5, y5, 0xffff, 0, w); // 0x15af
    true
}

/// `FUN_1050_15c0(this, w)` → bool — asm `0x15c0..0x161c`: show set →
/// `FUN_1050_16da(this)` (`0x15e6 e8f100`); then
/// `api_select_2c(panel5, 0xffff, 0, w)`, return 1.
pub fn FUN_1050_15c0(env: &mut dyn Seg1050Host, this: &mut Binder, w: u16) -> bool {
    if this.show != Far::NULL {
        FUN_1050_16da(env, this); // 0x15e6
    }
    let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
    env.api_select_2c(x5, y5, 0xffff, 0, w); // 0x160c
    true
}

/// `FUN_1050_161d(this, w)` → bool — asm `0x161d..0x16d9`: no show →
/// tail; gate pass: `page = FUN_1058_0764(show)` (`0x1691`),
/// `FUN_1050_2056(this, page)` (`0x16a3 e8b009`); then
/// `api_select_2c(panel5, 0xffff, 0, w)`, return 1.
pub fn FUN_1050_161d(env: &mut dyn Seg1050Host, this: &mut Binder, w: u16) -> bool {
    if this.show != Far::NULL && gate(env, this, false).is_some() {
        let page = env.sel_ptr_0764(this.show); // 0x1691
        FUN_1050_2056(env, this, page); // 0x16a3
    }
    let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
    env.api_select_2c(x5, y5, 0xffff, 0, w); // 0x16c9
    true
}

// =====================================================================
// FUN_1050_16da / 1785 — the show-gated arm/disarm gates
// =====================================================================

/// `FUN_1050_16da(this)` — the show-gated install gate (the brief's
/// `:16da`). asm `0x16da..0x1784`: returns when `[this+0xa4] != 0`
/// (`0x16f4`), the show is unset (`0x1702`), or `[show+0x17] == 0`
/// (`0x171c`); else five `FUN_1058_1ef3(sub)` calls over
/// `[+0x46, +0x64, +0x82, +0x73, +0x55]` (`0x1728..0x1775`, fixups) and
/// `[this+0xa4] = 1` (`0x177b`).
pub fn FUN_1050_16da(env: &mut dyn Seg1050Host, this: &mut Binder) {
    if this.armed_a4 != 0 || this.show == Far::NULL {
        return;
    }
    if env.far_word(this.show, 0x17) == Some(0) {
        return;
    }
    for &off in &[0x46u16, 0x64, 0x82, 0x73, 0x55] {
        env.cursor_save_gated_1ef3(sub_at(off));
    }
    this.armed_a4 = 1;
}

/// `FUN_1050_1785(this)` — the show-gated remove gate (the brief's
/// `:1785`). asm `0x1785..0x1896`: returns when `[this+0xa4] == 0`
/// (`0x17a0`), the show is unset (`0x17ae`), or `[show+0x17] != 0`
/// (`0x17ca`); second gate over the refreshed `+0x95`
/// (`0x17db..0x1815`); then the `1d14`-shaped conditional — restore
/// `+0x46` only when `[this+0x9d] != 0 || [this+0xa5] == 0`
/// (`0x1817..0x1836`) — followed by `+0x64, +0x82, +0x73, +0x55`
/// unconditionally (`0x183f..0x1880`, `FUN_1058_1f4f`); `[this+0xa4] =
/// 0` (`0x188a`).
pub fn FUN_1050_1785(env: &mut dyn Seg1050Host, this: &mut Binder) {
    if this.armed_a4 == 0 || this.show == Far::NULL {
        return;
    }
    // asm 0x17ba..0x17ca: proceed iff [show+0x17] != 0 (the active-show
    // flag, same polarity as 16da's install gate).
    if env.far_word(this.show, 0x17) == Some(0) {
        return;
    }
    let show = this.show;
    let second = env.far_byte(show, 0x3d).map(|b| b != 0).unwrap_or(false)
        && env.hidden_flag_0b95(show)
        && env.far_word(show, 0x17) != Some(0);
    if !second {
        return;
    }
    if this.flag9d != 0 || this.flag_a5 == 0 {
        env.cursor_restore_gated_1f4f(sub_at(0x46)); // 0x1837
    }
    for &off in &[0x64u16, 0x82, 0x73, 0x55] {
        env.cursor_restore_gated_1f4f(sub_at(off));
    }
    this.armed_a4 = 0;
}

// =====================================================================
// FUN_1050_1897 / 19b1 / 1a01 / 1b74 — put-away and binding
// =====================================================================

/// `FUN_1050_1897(this, w)` — the put-away. asm `0x1897..0x19b0`: five
/// `api_24(panelN, 0)` in panel order (`0x18a9..0x1920`); `page =
/// api_page_7c(sub17)` (`0x1932`); `FUN_1050_1b74(this, page)` (`0x194c
/// e82502`); `FUN_1050_1785(this)` (`0x195a e829fe`); `FUN_1058_1ef3(
/// this+0x17)` (`0x1969`), `FUN_1058_1ef3(this+8)` (`0x197b`);
/// `api_select_2c(panel5, 0xffff, 0, w)` (`0x1989..0x19a3`).
pub fn FUN_1050_1897(env: &mut dyn Seg1050Host, this: &mut Binder, w: u16) {
    for p in this.panels.iter() {
        let (x, y) = (p.word8, p.word_a);
        env.api_24(x, y, 0);
    }
    let page = env.api_page_7c(this.sub17.word8, this.sub17.word_a); // 0x1932
    FUN_1050_1b74(env, this, page); // 0x194c
    FUN_1050_1785(env, this); // 0x195a
    env.cursor_save_gated_1ef3(sub_at(0x17)); // 0x1969
    env.cursor_save_gated_1ef3(sub_at(0x08)); // 0x197b
    let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
    env.api_select_2c(x5, y5, 0xffff, 0, w); // 0x19a3
}

/// `FUN_1050_19b1(this, x, w)` — asm `0x19b1..0x19d5`: forwards
/// `(this, [bp+0xe])` to `FUN_1050_1897` (`0x19cd e8c8fe`); the
/// `[bp+0xa]` word is not forwarded.
pub fn FUN_1050_19b1(env: &mut dyn Seg1050Host, this: &mut Binder, _x: u16, w: u16) {
    FUN_1050_1897(env, this, w);
}

/// `FUN_1050_1a01(this)` — the flip steps. asm `0x1a01..0x1b73`: pose
/// `api_pos_0c(panel5, t)` + flag clear with totals `[this+0x9b]+0x13`
/// (`0x1a31`), `+0x14` (`0x1a8a`), `+0x13` (`0x1ae3`), then
/// `[this+0x9b] + [[show]+0x55].[+0x22] + 0xa` (`0x1b4c`); the first
/// three rounds each add `api_24(panel5, -6)` (`0x1a52`, `0x1aab`,
/// `0x1b04` — the `push 0xfffa`).
pub fn FUN_1050_1a01(env: &mut dyn Seg1050Host, this: &mut Binder) {
    let (x5, y5) = (this.panels[4].word8, this.panels[4].word_a);
    let col = panel_column(env, this.show);
    for (t, nudge) in [
        (this.item9b.wrapping_add(0x13), true),
        (this.item9b.wrapping_add(0x14), true),
        (this.item9b.wrapping_add(0x13), true),
        (this.item9b.wrapping_add(col).wrapping_add(0xa), false),
    ] {
        env.api_pos_0c(x5, y5, t);
        this.panels[4].flag_e = 0;
        if nudge {
            env.api_24(x5, y5, 0xfffa); // -6
        }
    }
}

/// `FUN_1050_1b74(this, r)` — the program binder (the brief's `:1b74`).
/// asm `0x1b74..0x1c65`: derefs the far `r` (`les bx,[bp-6]` at
/// `0x1b8e`) and runs five `api_bind_44(panelN, [r], [r+2])` calls in
/// the order panels 1, 4, 5, 3, 2 (`0x1b91..0x1c58`).
pub fn FUN_1050_1b74(env: &mut dyn Seg1050Host, this: &Binder, r: Far) {
    let px = env.far_word(r, 0).unwrap_or(0);
    let py = env.far_word(r, 2).unwrap_or(0);
    for &i in &[0usize, 3, 4, 2, 1] {
        let (x, y) = (this.panels[i].word8, this.panels[i].word_a);
        env.api_bind_44(x, y, px, py);
    }
}

/// `FUN_1050_1c66(this, w)` — asm `0x1c66..0x1c90`: `FUN_1120_131d(
/// [this+4], w)` (`0x1c85`).
pub fn FUN_1050_1c66(env: &mut dyn Seg1050Host, this: &Binder, w: u16) {
    env.h_1120_131d(this.thing4, w);
}

// =====================================================================
// FUN_1050_1c91 / 1d14 / 1dad — the unconditional latch pair, detach
// =====================================================================

/// `FUN_1050_1c91(this)` — the unconditional install, decomp
/// `main16_raw.c:10661-10682`, asm `0x1c91..0x1d13`: when
/// `[this+0xa4] == 0`, five `FUN_1058_1e34(sub)` calls over
/// `[+0x46, +0x64, +0x82, +0x73, +0x55]` (`0x1cb7..0x1cff`, fixups) and
/// `[this+0xa4] = 1` (`0x1d0a`).
pub fn FUN_1050_1c91(env: &mut dyn Seg1050Host, this: &mut Binder) {
    if this.armed_a4 != 0 {
        return;
    }
    for &off in &[0x46u16, 0x64, 0x82, 0x73, 0x55] {
        env.cursor_save_1e34(sub_at(off));
    }
    this.armed_a4 = 1;
}

/// `FUN_1050_1d14(this)` — the unconditional remove, decomp
/// `main16_raw.c:10687-10710`, asm `0x1d14..0x1dac`: when
/// `[this+0xa4] != 0`: restore `+0x46` only when `[this+0x9d] != 0 ||
/// [this+0xa5] == 0` (`0x1d30..0x1d4f`), then `+0x64, +0x82, +0x73,
/// +0x55` (`FUN_1058_1ea6`, `0x1d50..0x1d99`), `[this+0xa4] = 0`
/// (`0x1da0`).
pub fn FUN_1050_1d14(env: &mut dyn Seg1050Host, this: &mut Binder) {
    if this.armed_a4 == 0 {
        return;
    }
    if this.flag9d != 0 || this.flag_a5 == 0 {
        env.cursor_restore_1ea6(sub_at(0x46));
    }
    for &off in &[0x64u16, 0x82, 0x73, 0x55] {
        env.cursor_restore_1ea6(sub_at(off));
    }
    this.armed_a4 = 0;
}

/// `FUN_1050_1dad(this)` — the detach. asm `0x1dad..0x1dfc`:
/// `FUN_1050_1c91(this)` (`0x1dcb`), `FUN_1050_249c(this)` (`0x1dd2
/// e8c606`), `[this+0x95] = NULL` (`0x0ddc`), `[this+0x99] = 0xffff`
/// (`0x0de9`), `[this+0x9d] = 0` (`0x0df3`).
pub fn FUN_1050_1dad(env: &mut dyn Seg1050Host, this: &mut Binder) {
    FUN_1050_1c91(env, this); // 0x1dcb
    FUN_1050_249c(env, this); // 0x1dd2
    this.show = Far::NULL;
    this.item99 = 0xffff;
    this.flag9d = 0;
}

// =====================================================================
// FUN_1050_1dfd / 1ea4 / 1fa7 / 1fd7 / 2019 — item state
// =====================================================================

/// `FUN_1050_1dfd(this, show, flag)` — the item setter. asm
/// `0x1dfd..0x1ea3`: `page = FUN_1058_0764(show)` (`0x1e16`), `t =
/// FUN_1050_1fd7(this, show)` (`0x1e32 e8a201`), `si = t + page.[+0x1e]*100 +
/// show.[+0x17]*1000` (`0x1e38..0x1e51`); if `[this+0x9b] == si` return;
/// when `[this+0x9b] != 0xffff`, `FUN_1050_249c(this)` (`0x1e70 e82906`);
/// store `si` (`0x1e76`/`0x1e94`); when `flag`, `FUN_1050_235e(this)`
/// (`0x1e8c e8cf04`).
pub fn FUN_1050_1dfd(env: &mut dyn Seg1050Host, this: &mut Binder, show: Far, flag: bool) {
    let page = env.sel_ptr_0764(show); // 0x1e16
    let t = FUN_1050_1fd7(env, this, show) as u16; // 0x1e32
    let w1e = env.far_word(page, 0x1e).unwrap_or(0);
    let w17 = env.far_word(show, 0x17).unwrap_or(0);
    let si = t
        .wrapping_add(w1e.wrapping_mul(100))
        .wrapping_add(w17.wrapping_mul(1000));
    if this.item9b == si {
        return;
    }
    if this.item9b != 0xffff {
        FUN_1050_249c(env, this); // 0x1e70
    }
    this.item9b = si;
    if flag {
        FUN_1050_235e(env, this); // 0x1e8c
    }
}

/// `FUN_1050_1ea4(this)` — the close. asm `0x1ea4..0x1fa6`: five
/// `api_cursor_hide_70` calls over panels 1, 3, 5, 4, 2
/// (`0x1eb9..0x1f23`); `FUN_1178_056e(this+0x17)` (`0x1f30`),
/// `FUN_1058_1e34(this+8)` (`0x1f42`); then the gate and
/// `FUN_1050_1d14(this)` (`0x1f9b e877fd`).
pub fn FUN_1050_1ea4(env: &mut dyn Seg1050Host, this: &mut Binder) {
    for &i in &[0usize, 2, 4, 3, 1] {
        let (x, y) = (this.panels[i].word8, this.panels[i].word_a);
        env.api_cursor_hide_70(x, y);
    }
    env.frame_1178_056e(sub_at(0x17)); // 0x1f30
    env.cursor_save_1e34(sub_at(0x08)); // 0x1f42
    if gate(env, this, false).is_some() {
        FUN_1050_1d14(env, this); // 0x1f9b
    }
}

/// `FUN_1050_1fa7(this, v)` — the queue post, decomp
/// `main16_raw.c:10715-10730`, asm `0x1fa7..0x1fd6`:
/// `[this+0xa2] = [this+0xa0]; [this+0xa0] = v`.
pub fn FUN_1050_1fa7(this: &mut Binder, v: u16) {
    this.mode_a2 = this.mode_a0;
    this.mode_a0 = v;
}

/// `FUN_1050_1fd7(this, show)` → i16 — asm `0x1fd7..0x2018`: `a =
/// FUN_1058_11df(show)` (`0x1fef`), `b = FUN_1058_11fb(show)` (`0x1ffe`);
/// return `0x32` when `a != b` (low words, `0x2007`), else 0.
pub fn FUN_1050_1fd7(env: &mut dyn Seg1050Host, _this: &Binder, show: Far) -> i16 {
    let a = env.get_field37_11df(show);
    let b = env.get_field35_11fb(show);
    if a != b {
        0x32
    } else {
        0
    }
}

/// `FUN_1050_2019(this)` → bool — asm `0x2019..0x2055`:
/// `api_cursor_query_78(panel1) % 10 == 3` (`0x2039`, remainder at
/// `0x2046`).
pub fn FUN_1050_2019(env: &mut dyn Seg1050Host, this: &Binder) -> bool {
    let v = env.api_cursor_query_78(this.panels[0].word8, this.panels[0].word_a);
    (v % 10) == 3
}

// =====================================================================
// FUN_1050_2056 / 2248 — the attach pose and its twin
// =====================================================================

/// `FUN_1050_2056(this, sel)` — the attach pose. asm `0x2056..0x2247`:
/// returns immediately when the current show is set with `+0x17 != 0`
/// (`0x2068..0x2094`; the `sel` parameter itself is not read — the body
/// works off `[this+0x95]`, asm-verbatim); `FUN_1050_1dfd(this, show,
/// true)` (`0x20ac e84ffd`); when `[this+0x9d] != 0`:
/// `api_pos_0c(panel1, [9b]+3)` + flag clear (`0x20bc..0x20f5`), else
/// `FUN_1058_1f9c(panel1, [9b]+3)` (`0x2112`); then `api_pos_0c` for
/// panel3 `[9b]+4` (`0x2149`), panel2 `[9b]+5` (`0x2187`), panel5
/// `[9b] + [[show]+0x55].[+0x22] + 0xa` (`0x21d6`), panel4 `[9b] +
/// [[show]+0x55].[+0x20]*5 + 0x1e` (`0x2229`) — each with the flag
/// clear — and `[this+0xa4] = 0` (`0x223b`).
pub fn FUN_1050_2056(env: &mut dyn Seg1050Host, this: &mut Binder, sel: Far) {
    let _ = sel; // not read by the body (asm-verbatim)
    if this.show != Far::NULL && env.far_word(this.show, 0x17) != Some(0) {
        return;
    }
    let show = this.show;
    FUN_1050_1dfd(env, this, show, true); // 0x20ac
    let (x1, y1) = (this.panels[0].word8, this.panels[0].word_a);
    let idx3 = this.item9b.wrapping_add(3);
    if this.flag9d != 0 {
        env.api_pos_0c(x1, y1, idx3); // 0x20eb
        this.panels[0].flag_e = 0;
    } else {
        env.pose_1f9c(x1, y1, idx3); // 0x2112
    }
    let col = panel_column(env, show);
    let stride = panel_stride(env, show);
    let poses = [
        (2usize, this.item9b.wrapping_add(4)), // panel3 (+0x64)
        (1, this.item9b.wrapping_add(5)),      // panel2 (+0x55)
        (4, this.item9b.wrapping_add(col).wrapping_add(0xa)), // panel5
        (3, this.item9b.wrapping_add(stride.wrapping_mul(5)).wrapping_add(0x1e)), // panel4
    ];
    for (i, t) in poses {
        let (x, y) = (this.panels[i].word8, this.panels[i].word_a);
        env.api_pos_0c(x, y, t);
        this.panels[i].flag_e = 0;
    }
    this.armed_a4 = 0;
}

/// `FUN_1050_2248(this)` — the unpose twin. asm `0x2248..0x235d`:
/// returns when the show is unset or its `+0x17 != 0` (`0x2263..0x2282`);
/// `FUN_1050_1dfd(this, show, true)` (`0x229a e861fb`); then
/// `FUN_1058_1f9c` for panel1 `[9b]+3` (`0x22b5`), panel3 `[9b]+4`
/// (`0x22d3`), panel2 `[9b]+5` (`0x22f1`), panel5 `[9b]+col+0xa`
/// (`0x231f`), panel4 `[9b]+stride*5+0x1e` (`0x2352`).
pub fn FUN_1050_2248(env: &mut dyn Seg1050Host, this: &mut Binder) {
    if this.show == Far::NULL || env.far_word(this.show, 0x17) != Some(0) {
        return;
    }
    let show = this.show;
    FUN_1050_1dfd(env, this, show, true); // 0x229a
    let col = panel_column(env, show);
    let stride = panel_stride(env, show);
    let poses = [
        (0usize, this.item9b.wrapping_add(3)), // panel1
        (2, this.item9b.wrapping_add(4)),      // panel3
        (1, this.item9b.wrapping_add(5)),      // panel2
        (4, this.item9b.wrapping_add(col).wrapping_add(0xa)), // panel5
        (3, this.item9b.wrapping_add(stride.wrapping_mul(5)).wrapping_add(0x1e)), // panel4
    ];
    for (i, t) in poses {
        let (x, y) = (this.panels[i].word8, this.panels[i].word_a);
        env.pose_1f9c(x, y, t);
    }
}

// =====================================================================
// FUN_1050_235e / 249c — the dim/enable range loops
// =====================================================================

/// The three dim/enable ranges (asm `0x23c4..0x2492`): `si` runs
/// `[9b]+4..=[9b]+5`, `[9b]+0xa..=[9b]+0x16`, `[9b]+0x1e..=[9b]+0x2d`.
fn dim_ranges(this: &Binder) -> [(u16, u16); 3] {
    [
        (this.item9b.wrapping_add(4), this.item9b.wrapping_add(5)),
        (this.item9b.wrapping_add(0xa), this.item9b.wrapping_add(0x16)),
        (this.item9b.wrapping_add(0x1e), this.item9b.wrapping_add(0x2d)),
    ]
}

/// `FUN_1050_235e(this)` — the dim loops. asm `0x235e..0x249b`: on the
/// gate, three loops of `api_dim_fc(si, 0)`, `api_f0(si)`, `api_f4(si)`
/// over the ranges (`0x23cb..0x2492`).
pub fn FUN_1050_235e(env: &mut dyn Seg1050Host, this: &mut Binder) {
    if gate(env, this, false).is_none() {
        return;
    }
    for (start, end) in dim_ranges(this) {
        let mut si = start;
        loop {
            env.api_dim_fc(si, 0); // 0x23d2
            env.api_f0(si); // 0x23df
            env.api_f4(si); // 0x23ec
            si = si.wrapping_add(1);
            if end < si {
                break;
            }
        }
    }
}

/// `FUN_1050_249c(this)` — the enable loops. asm `0x249c..0x2566`: body
/// iff the show is set with `+0x17 == 0` (`0x24b1..0x24d6`); three loops
/// of `api_dim_fc(si, 1)` over the same ranges (`0x24e7..0x2560`).
pub fn FUN_1050_249c(env: &mut dyn Seg1050Host, this: &mut Binder) {
    if this.show == Far::NULL || env.far_word(this.show, 0x17) != Some(0) {
        return;
    }
    for (start, end) in dim_ranges(this) {
        let mut si = start;
        loop {
            env.api_dim_fc(si, 1); // 0x24ee
            si = si.wrapping_add(1);
            if end < si {
                break;
            }
        }
    }
}

// =====================================================================
// FUN_1050_2567 / 267e / 26cc — the page move, point bind, record fill
// =====================================================================

/// `FUN_1050_2567(this, page)` — the page move, decomp
/// `main16_raw.c:10735-10760` (the decomp drops the dword parameter and
/// all field args), asm `0x2567..0x267d`: seven `api_move_4c(pair,
/// page)` calls over the pairs `(sub8) (+0x10,+0x12)`, `(panel1)
/// (+0x4e,+0x50)`, `(panel4) (+0x7b,+0x7d)`, `(panel5) (+0x8a,+0x8c)`,
/// `(panel3) (+0x6c,+0x6e)`, `(panel2) (+0x5d,+0x5f)`, `(sub17)
/// (+0x1f,+0x21)` in that exact order (`0x2596..0x2670`).
pub fn FUN_1050_2567(env: &mut dyn Seg1050Host, this: &Binder, page: Far) {
    let pairs = [
        (this.sub8.word8, this.sub8.word_a),
        (this.panels[0].word8, this.panels[0].word_a),
        (this.panels[3].word8, this.panels[3].word_a),
        (this.panels[4].word8, this.panels[4].word_a),
        (this.panels[2].word8, this.panels[2].word_a),
        (this.panels[1].word8, this.panels[1].word_a),
        (this.sub17.word8, this.sub17.word_a),
    ];
    for (x, y) in pairs {
        env.api_move_4c(x, y, page);
    }
}

/// `FUN_1050_267e(this, pos)` — the point bind. asm `0x267e..0x26cb`:
/// `x = [pos+2] + [this+0x93]`, `y = [pos+0] + [this+0x91]`
/// (`0x2690..0x26b0`, the far `pos` dereferenced), then
/// `FUN_1050_1b74(this, ss:&{y, x})` (`0x26c0 e8b2f4`) — the callee
/// derefs that local, so the port hands the computed pair over.
pub fn FUN_1050_267e(env: &mut dyn Seg1050Host, this: &Binder, pos: Far) {
    let x = env.far_word(pos, 2).unwrap_or(0).wrapping_add(this.x93);
    let y = env.far_word(pos, 0).unwrap_or(0).wrapping_add(this.x91);
    binder_bind(env, this, x, y);
}

/// `FUN_1050_1b74`'s tail over concrete point values (see [`FUN_1050_1b74`]).
fn binder_bind(env: &mut dyn Seg1050Host, this: &Binder, px: u16, py: u16) {
    for &i in &[0usize, 3, 4, 2, 1] {
        let (x, y) = (this.panels[i].word8, this.panels[i].word_a);
        env.api_bind_44(x, y, px, py);
    }
}

/// `FUN_1050_26cc(this, rec)` → u8 — the record fill. asm
/// `0x26cc..0x2747`: `rec.[0] = [this+0x9b]+2` (`0x26e2..0x06f0`),
/// `rec.[2..5] = dword [show+0x39]` (`0x06f3..0x0703`), byte
/// `rec.[6] = 1` (`0x070b`), `FUN_1000_47c9([this+4]+0x9e, rec+7)` with
/// CX=8 (`0x2737`); return 4 (`0x273c`).
pub fn FUN_1050_26cc(env: &mut dyn Seg1050Host, this: &Binder, rec: &mut [u16; 4], rec_at: Far) -> u8 {
    rec[0] = this.item9b.wrapping_add(2);
    let d = env.far_dword(this.show, 0x39).unwrap_or(0);
    rec[1] = (d & 0xffff) as u16;
    rec[2] = (d >> 16) as u16;
    rec[3] = (rec[3] & 0xff00) | 1; // byte +6 only
    env.far_copy_47c9(this.thing4.disp(0x9e), rec_at.disp(7), 8); // 0x2737
    4
}

// =====================================================================
// FUN_1050_2748 / 2855 / 2882 / 2933 — the DynArray surface
// =====================================================================

/// `FUN_1050_2748(out, item)` → the 4-word out — the traced flip. asm
/// `0x2748..0x2854`: when the item's show has `+0x17 != 0`,
/// `FUN_10e0_1963(ds, 0x5f6)` first (`0x2778`); `page =
/// FUN_1050_19d6(item)` (`0x2788 e84cf2`); two `api_dynarray_get(idx+2,
/// …)` fetches (`0x27ae`/`0x27da`), `api_dynarray_cnt(idx+2)` (`0x27fb`);
/// `out[0] = page.off - cnt.ax (when > 0)`, `out[1] = page.seg - cnt.dx
/// (when > 0)`, `out[2] = bufB[0] + page.off`, `out[3] = bufA[2] +
/// page.seg` (`0x2821..0x2844`).
pub fn FUN_1050_2748(env: &mut dyn Seg1050Host, item: &Binder) -> [u16; 4] {
    if item.show != Far::NULL && env.far_word(item.show, 0x17) != Some(0) {
        env.trace_10e0_1963(0xffff, 0x5f6); // 0x2778
    }
    let page = FUN_1050_19d6(env, item); // 0x2788
    let idx = item.item9b.wrapping_add(2);
    let mut buf_a = [0u16; 4];
    let mut buf_b = [0u16; 4];
    env.api_dynarray_get(idx, &mut buf_a); // 0x27ae
    env.api_dynarray_get(idx, &mut buf_b); // 0x27da
    let (cdx, cax) = env.api_dynarray_cnt(idx); // 0x27fb
    let mut hi = page.seg;
    let mut lo = page.off;
    if cdx > 0 {
        hi = hi.wrapping_sub(cdx as u16);
    }
    if cax > 0 {
        lo = lo.wrapping_sub(cax as u16);
    }
    [lo, hi, buf_b[0].wrapping_add(page.off), buf_a[2].wrapping_add(page.seg)]
}

/// `FUN_1050_2855(this)` → i32 — decomp `main16_raw.c:10764-10776` shows
/// no return; the asm (`0x2855..0x2881`) passes the api slot's raw
/// `dx:ax` through for `[this+0x9b]+2` on slot `+0x110`.
pub fn FUN_1050_2855(env: &mut dyn Seg1050Host, this: &Binder) -> i32 {
    let idx = this.item9b.wrapping_add(2);
    let (dx, ax) = env.api_dynarray_cnt(idx);
    ((dx as i32) << 16) | (ax as i32)
}

/// `FUN_1050_2882(out, item)` → the 4-word out — the flip, decomp
/// `main16_raw.c:10781-10820` (its "error strings" are the calls' return
/// addresses), asm `0x2882..0x2932`: `page = FUN_1050_19d6(item)`
/// (`0x289b e838f1`); two `api_dynarray_get(idx+2, …)` fetches
/// (`0x28c2`/`0x28ee`); `out[0] = page.off`, `out[1] = page.seg`,
/// `out[2] = bufB[0] + page.off`, `out[3] = bufA[2] + page.seg`
/// (`0x28ff..0x2922`).
pub fn FUN_1050_2882(env: &mut dyn Seg1050Host, item: &Binder) -> [u16; 4] {
    let page = FUN_1050_19d6(env, item);
    let idx = item.item9b.wrapping_add(2);
    let mut buf_a = [0u16; 4];
    let mut buf_b = [0u16; 4];
    env.api_dynarray_get(idx, &mut buf_a); // 0x28c2
    env.api_dynarray_get(idx, &mut buf_b); // 0x28ee
    [
        page.off,
        page.seg,
        buf_b[0].wrapping_add(page.off),
        buf_a[2].wrapping_add(page.seg),
    ]
}

/// `FUN_1050_2933(this)` → i32 — decomp `main16_raw.c:10824-10845`
/// (the mangled `lVar2 / 2`), asm `0x2933..0x2977`:
/// `api_dynarray_get([this+0x9b]+2, buf)`, return the **signed dword**
/// at `buf+4` divided by 2 (`0x2962..0x296e`).
pub fn FUN_1050_2933(env: &mut dyn Seg1050Host, this: &Binder) -> i32 {
    let idx = this.item9b.wrapping_add(2);
    let mut buf = [0u16; 4];
    env.api_dynarray_get(idx, &mut buf);
    let dword = (((buf[3] as u16 as u32) << 16) | buf[2] as u16 as u32) as i32;
    dword / 2
}

/// `FUN_1050_19d6(this)` → Far — decomp `main16_raw.c:10642-10656`, asm
/// `0x19d6..0x1a00`: `api_page_7c([this+0x6c], [this+0x6e])` — the
/// panel-3 pair — returned as the raw `dx:ax` far page.
pub fn FUN_1050_19d6(env: &mut dyn Seg1050Host, this: &Binder) -> Far {
    env.api_page_7c(this.panels[2].word8, this.panels[2].word_a)
}

// =====================================================================
// Tests — hand-computed fixtures from the asm/decomp logic.
// =====================================================================

#[cfg(test)]
mod tests {
    use super::*;

    #[derive(Default)]
    struct Rec {
        log: Vec<String>,
        pages: Far,
        show17: u16, // the fixture show's +0x17 (0x1234 = "attached-active")
    }

    impl Rec {
        fn new() -> Rec {
            Rec { show17: 0x1234, ..Rec::default() }
        }
    }

    impl Seg1050Host for Rec {
        fn api_pos_0c(&mut self, x: u16, y: u16, idx: u16) {
            self.log.push(format!("0c {x} {y} {idx}"));
        }
        fn api_24(&mut self, x: u16, y: u16, v: u16) {
            self.log.push(format!("24 {x} {y} {v}"));
        }
        fn api_select_2c(&mut self, x: u16, y: u16, sel: u16, b: u16, w: u16) {
            self.log.push(format!("2c {x} {y} {sel} {b} {w}"));
        }
        fn api_move_40(&mut self, x: u16, y: u16, dx: u16, dy: u16) {
            self.log.push(format!("40 {x} {y} {dx} {dy}"));
        }
        fn api_move_4c(&mut self, x: u16, y: u16, page: Far) {
            self.log.push(format!("4c {x} {y} {}", page.off));
        }
        fn api_bind_44(&mut self, x: u16, y: u16, px: u16, py: u16) {
            self.log.push(format!("44 {x} {y} {px} {py}"));
        }
        fn api_cursor_query_78(&mut self, _x: u16, _y: u16) -> u16 {
            13 // FUN_1050_2019's `% 10 == 3` fixture
        }
        fn api_page_7c(&mut self, _x: u16, _y: u16) -> Far {
            self.pages
        }
        fn api_dynarray_get(&mut self, index: u16, buf: &mut [u16; 4]) {
            self.log.push(format!("108 {index}"));
            *buf = [0x1111, 0, 0x2222, 0];
        }
        fn popup_ctor_1c58(&mut self, sub: Far, a: u16, b: u16) {
            self.log.push(format!("ctor {:04x} {a} {b}", sub.off));
        }
        fn popup_dtor_1d01(&mut self, sub: Far, kind: u16) {
            self.log.push(format!("dtor {:04x} {kind}", sub.off));
        }
        fn cursor_save_1e34(&mut self, sub: Far) {
            self.log.push(format!("1e34 {:04x}", sub.off));
        }
        fn cursor_restore_1ea6(&mut self, sub: Far) {
            self.log.push(format!("1ea6 {:04x}", sub.off));
        }
        fn cursor_save_gated_1ef3(&mut self, sub: Far) {
            self.log.push(format!("1ef3 {:04x}", sub.off));
        }
        fn cursor_restore_gated_1f4f(&mut self, sub: Far) {
            self.log.push(format!("1f4f {:04x}", sub.off));
        }
        fn pose_1f9c(&mut self, x: u16, y: u16, idx: u16) {
            self.log.push(format!("1f9c {x} {y} {idx}"));
        }
        fn api_dim_fc(&mut self, si: u16, v: u16) {
            self.log.push(format!("fc {si} {v}"));
        }
        fn api_f0(&mut self, si: u16) {
            self.log.push(format!("f0 {si}"));
        }
        fn api_f4(&mut self, si: u16) {
            self.log.push(format!("f4 {si}"));
        }
        fn hidden_flag_0b95(&mut self, _p: Far) -> bool {
            true
        }
        fn sel_ptr_0764(&mut self, _show: Far) -> Far {
            Far { off: 0x64, seg: 0x1110 }
        }
        fn get_field37_11df(&mut self, _show: Far) -> u16 {
            7
        }
        fn get_field35_11fb(&mut self, _show: Far) -> u16 {
            7
        }
        fn far_word(&mut self, at: Far, disp: u16) -> Option<u16> {
            Some(match (at.off, disp) {
                (0x95, 0x17) => self.show17, // the fixture show's +0x17
                (0x95, 0x55) => 0x30,        // +0x55 -> p2 = {off: 0x30, seg: 0}
                (0x95, 0x41) => 0x41,        // +0x41 -> p2 = {off: 0x41, seg: 0}
                (0x30, 0x20) => 9,           // stride
                (0x30, 0x22) => 4,           // column
                (0x41, 8) => 2,              // FUN_1050_121b's *1000 word
                _ => 0,
            })
        }
        fn api_cursor_hide_70(&mut self, x: u16, y: u16) {
            self.log.push(format!("70 {x} {y}"));
        }
        fn far_byte(&mut self, _at: Far, _disp: u16) -> Option<u8> {
            Some(1) // [+0x3d] != 0
        }
        fn alloc_1000_402a(&mut self, bytes: u16) -> Far {
            self.log.push(format!("alloc {bytes}"));
            Far { off: 0x1000, seg: 0x2000 }
        }
        fn free_1000_3f8a(&mut self, p: Far) {
            self.log.push(format!("free {}", p.off));
        }
        fn dispose_1030_0876(&mut self, this: Far, kind: u16) {
            self.log.push(format!("0876 {} {kind}", this.off));
        }
        fn bump_live(&mut self, delta: i32) {
            self.log.push(format!("live {delta}"));
        }
        fn trace_10e0_1963(&mut self, ds: u16, msg: u16) {
            self.log.push(format!("trace {ds} {msg}"));
        }
    }

    fn binder() -> Binder {
        let mut b = Binder::new();
        b.item9b = 0x64;
        for (i, p) in b.panels.iter_mut().enumerate() {
            p.word8 = 0x10 + i as u16;
            p.word_a = 0x20 + i as u16;
        }
        b.sub8.word8 = 0x01;
        b.sub8.word_a = 0x02;
        b.sub17.word8 = 0x03;
        b.sub17.word_a = 0x04;
        b
    }

    fn show() -> Far {
        Far { off: 0x95, seg: 1 }
    }

    #[test]
    fn fun_1050_0aeb_moves_origin_and_five_panels() {
        let mut env = Rec::new();
        let mut b = binder();
        FUN_1050_0aeb(&mut env, &mut b, 5, 7);
        assert_eq!((b.x93, b.x91), (5, 7));
        assert_eq!(env.log[0], "40 16 32 5 7");
        assert_eq!(env.log[4], "40 20 36 5 7");
        assert_eq!(env.log.len(), 5);
    }

    #[test]
    fn fun_1050_025c_ctors_object_and_tail_moves() {
        let mut env = Rec::new();
        let mut b = Binder::default();
        let me = FUN_1050_025c(&mut env, &mut b, None, Far::NULL, Far { off: 0x77, seg: 0x88 });
        assert_eq!(me.off, 0x1000);
        assert_eq!(b.vmt, VMT_TAG);
        assert_eq!((b.item99, b.item9b, b.armed_a4, b.flag_a5), (0xffff, 0xffff, 1, 1));
        assert_eq!(env.log[0], "alloc 166"); // 0xa6
        assert_eq!(env.log[1], "ctor 0008 0 0");
        assert_eq!(env.log[7], "ctor 0082 0 0");
        assert_eq!(env.log[8], "4c 0 0 119"); // FUN_1050_2567 with tag2 (fresh pairs are zero)
        assert_eq!(env.log[15], "live 1"); // seven 4c pairs + the bump
    }

    #[test]
    fn fun_1050_05c5_disposes_in_reverse_and_frees_on_bit() {
        let mut env = Rec::new();
        FUN_1050_05c5(&mut env, 1, Far { off: 9, seg: 1 });
        assert_eq!(env.log[0], "live -1");
        assert_eq!(env.log[1], "dtor 0082 2");
        assert_eq!(env.log[7], "dtor 0008 2");
        assert_eq!(env.log[8], "0876 9 0");
        assert_eq!(env.log[9], "free 9");
    }

    #[test]
    fn fun_1050_1c91_1d14_latch_pair_matches_decomp() {
        let mut env = Rec::new();
        let mut b = binder();
        b.armed_a4 = 0;
        FUN_1050_1c91(&mut env, &mut b);
        assert_eq!(b.armed_a4, 1);
        assert_eq!(env.log[0], "1e34 0046");
        assert_eq!(env.log[4], "1e34 0055");
        FUN_1050_1c91(&mut env, &mut b); // latched: silent
        assert_eq!(env.log.len(), 5);
        // flag9d=0, flag_a5=1 → the conditional +0x46 restore is skipped
        FUN_1050_1d14(&mut env, &mut b);
        assert_eq!(b.armed_a4, 0);
        assert_eq!(env.log[5], "1ea6 0064");
        assert_eq!(env.log[8], "1ea6 0055");
    }

    #[test]
    fn fun_1050_16da_1785_show_gated_pair() {
        let mut env = Rec::new();
        let mut b = binder();
        b.show = show();
        b.armed_a4 = 0;
        FUN_1050_16da(&mut env, &mut b);
        assert_eq!(b.armed_a4, 1);
        assert_eq!(env.log[0], "1ef3 0046");
        assert_eq!(env.log[4], "1ef3 0055");
        FUN_1050_1785(&mut env, &mut b);
        assert_eq!(b.armed_a4, 0);
        assert_eq!(env.log[5], "1f4f 0064");
        assert_eq!(env.log[8], "1f4f 0055");
    }

    #[test]
    fn fun_1050_16da_gated_off_by_latches_and_show_state() {
        let mut env = Rec::new();
        let mut b = binder();
        FUN_1050_16da(&mut env, &mut b); // armed_a4 == 1 from the ctor
        assert!(env.log.is_empty());
        b.armed_a4 = 0;
        FUN_1050_16da(&mut env, &mut b); // no show
        assert!(env.log.is_empty());
    }

    #[test]
    fn fun_1050_1fa7_queue_post_shifts() {
        let mut b = binder();
        b.mode_a0 = 5;
        FUN_1050_1fa7(&mut b, 9);
        assert_eq!((b.mode_a0, b.mode_a2), (9, 5));
    }

    #[test]
    fn fun_1050_0762_message_table_and_latch() {
        let mut env = Rec::new();
        let mut b = binder();
        b.show = show();
        FUN_1050_0762(&mut env, &mut b, 1); // table[1] = 0x078d → si = 2
        // total = 0x64 + 9*5 + 2 + 0x1e = 177, on panel4's pair (19, 35)
        assert_eq!(env.log[0], "0c 19 35 177");
        assert_eq!(b.item99, 2);
        FUN_1050_0762(&mut env, &mut b, 1); // latch short-circuit
        assert_eq!(env.log.len(), 1);
        FUN_1050_0762(&mut env, &mut b, 0x30); // > 0x29 → trace + si = 4
        assert_eq!(env.log[1], "trace 65535 1514");
        assert_eq!(b.item99, 4);
    }

    #[test]
    fn fun_1050_086b_reset_highlights_panel4_then_panel5() {
        let mut env = Rec::new();
        let mut b = binder();
        b.show = show();
        FUN_1050_086b(&mut env, &mut b, 0x77);
        // total = 0x64 + 9*5 + 0x1e = 175, on panel4's pair (19, 35)
        assert_eq!(env.log[0], "70 19 35"); // cursor hide first
        assert_eq!(env.log[1], "0c 19 35 175");
        assert_eq!(env.log[2], "2c 19 35 65535 0 119");
        assert_eq!(env.log[3], "24 20 36 0");
        assert_eq!(env.log[4], "24 20 36 0");
    }

    #[test]
    fn fun_1050_2882_flip_layout_matches_asm() {
        let mut env = Rec::new();
        env.pages = Far { off: 0x50, seg: 0x60 };
        let b = binder();
        let out = FUN_1050_2882(&mut env, &b);
        assert_eq!(out, [0x50, 0x60, 0x1111 + 0x50, 0x2222 + 0x60]);
        assert_eq!(env.log[0], "108 102"); // idx = 0x64 + 2
    }

    #[test]
    fn fun_1050_2933_dword_half() {
        let mut env = Rec::new();
        let mut b = binder();
        b.item9b = 0;
        // fixture buf[2..4] = 0x0000_2222 → 8738 / 2 = 4369
        assert_eq!(FUN_1050_2933(&mut env, &b), 0x2222 / 2);
    }

    #[test]
    fn fun_1050_2855_passthrough_dx_ax() {
        struct Cnt;
        impl Seg1050Host for Cnt {
            fn api_dynarray_cnt(&mut self, _index: u16) -> (i16, u16) {
                (-1, 2)
            }
        }
        let mut b = binder();
        b.item9b = 0;
        assert_eq!(FUN_1050_2855(&mut Cnt, &b), (-1i32 << 16) | 2);
    }

    #[test]
    fn fun_1050_2019_mod10_predicate() {
        let mut env = Rec::new();
        let b = binder();
        assert!(FUN_1050_2019(&mut env, &b)); // 13 % 10 == 3
    }

    #[test]
    fn fun_1050_1fd7_probe_compare() {
        let mut env = Rec::new();
        let b = binder();
        assert_eq!(FUN_1050_1fd7(&mut env, &b, show()), 0); // 7 == 7
    }

    #[test]
    fn fun_1050_2567_seven_pairs_in_asm_order() {
        let mut env = Rec::new();
        let b = binder();
        FUN_1050_2567(&mut env, &b, Far { off: 0x99, seg: 0 });
        assert_eq!(env.log.len(), 7);
        assert_eq!(env.log[0], "4c 1 2 153"); // sub8
        assert_eq!(env.log[1], "4c 16 32 153"); // panel1
        assert_eq!(env.log[2], "4c 19 35 153"); // panel4
        assert_eq!(env.log[3], "4c 20 36 153"); // panel5
        assert_eq!(env.log[4], "4c 18 34 153"); // panel3
        assert_eq!(env.log[5], "4c 17 33 153"); // panel2
        assert_eq!(env.log[6], "4c 3 4 153"); // sub17
    }

    #[test]
    fn fun_1050_1b74_binds_five_panels_in_asm_order() {
        let mut env = Rec::new();
        let b = binder();
        let r = Far { off: 0x40, seg: 0 };
        // 1b74 derefs r: fixture far_word → (0, 0) for (0x40, 0/2)
        FUN_1050_1b74(&mut env, &b, r);
        assert_eq!(env.log.len(), 5);
        assert_eq!(env.log[0], "44 16 32 0 0"); // panel1
        assert_eq!(env.log[1], "44 19 35 0 0"); // panel4
        assert_eq!(env.log[2], "44 20 36 0 0"); // panel5
        assert_eq!(env.log[3], "44 18 34 0 0"); // panel3
        assert_eq!(env.log[4], "44 17 33 0 0"); // panel2
    }

    #[test]
    fn fun_1050_267e_offsets_point_through_origin() {
        let mut env = Rec::new();
        let mut b = binder();
        b.x91 = 100;
        b.x93 = 200;
        FUN_1050_267e(&mut env, &b, Far { off: 30, seg: 40 });
        // fixture deref: [pos+0]/[pos+2] = 0 → x = 200, y = 100; bind
        // passes (px, py) = (x, y)
        assert_eq!(env.log[0], "44 16 32 200 100");
    }

    #[test]
    fn fun_1050_121b_poses_sub8_binds_pages_and_frames() {
        let mut env = Rec::new();
        let mut b = binder();
        b.show = show();
        b.armed_a4 = 0; // so the disarm inside 121b fires
        assert!(FUN_1050_121b(&mut env, &mut b, Far { off: 0x77, seg: 2 }, 9));
        // 1fd7 → 0 (7 == 7) so b = 0; n = 3 + [[show]+0x41].[+8]*1000 = 2003
        assert_eq!(env.log[0], "1ef3 0046"); // 16da disarm (5 saves)
        assert_eq!(env.log[4], "1ef3 0055");
        assert_eq!(env.log[5], "0c 1 2 2003"); // sub8 pose
        assert_eq!(env.log[6], "44 1 2 0 0"); // bind page1 to sub8 pair
        assert_eq!(env.log[7], "44 3 4 0 0"); // bind page2 to sub17 pair
    }

    #[test]
    fn fun_1050_1a01_flip_steps_with_three_nudges() {
        let mut env = Rec::new();
        let mut b = binder();
        b.show = show();
        FUN_1050_1a01(&mut env, &mut b);
        // totals: +0x13, +0x14, +0x13, col(4)+0xa; nudges -6 after the
        // first three
        assert_eq!(env.log[0], "0c 20 36 119"); // 0x64+0x13
        assert_eq!(env.log[1], "24 20 36 65530"); // -6
        assert_eq!(env.log[2], "0c 20 36 120"); // 0x64+0x14
        assert_eq!(env.log[3], "24 20 36 65530");
        assert_eq!(env.log[4], "0c 20 36 119");
        assert_eq!(env.log[5], "24 20 36 65530");
        assert_eq!(env.log[6], "0c 20 36 114"); // 0x64 + col 4 + 0xa
        assert_eq!(env.log.len(), 7);
    }

    #[test]
    fn fun_1050_0f68_select_requires_clear_flag_and_updates() {
        let mut env = Rec::new();
        let mut b = binder();
        b.show = show();
        assert!(FUN_1050_0f68(&mut env, &mut b, 0x55, 1));
        assert_eq!(b.flag9d, 1);
        // gated: 1dfd rewrote item9b to 0x1b20 and (flag=true) ran 235e's
        // 93 dim logs before the highlight
        assert_eq!(env.log[93], "0c 16 32 6947"); // item9b + 3
        assert_eq!(env.log[94], "2c 16 32 65535 0 85");
        assert_eq!(env.log.len(), 99); // 93 + 0c + 2c + four panel clears
        assert!(!FUN_1050_0f68(&mut env, &mut b, 0x55, 1)); // flag9d set
    }

    #[test]
    fn fun_1050_1127_deselect_mirrors() {
        let mut env = Rec::new();
        let mut b = binder();
        assert!(!FUN_1050_1127(&mut env, &mut b, 0, 1)); // flag9d == 0
        b.flag9d = 1;
        assert!(FUN_1050_1127(&mut env, &mut b, 0x55, 1));
        assert_eq!(b.flag9d, 0);
        assert_eq!(env.log[0], "0c 16 32 1");
        assert_eq!(env.log[1], "2c 16 32 65535 0 85");
        assert_eq!(env.log.len(), 6);
    }

    #[test]
    fn fun_1050_2056_poses_five_panels_and_clears_latch() {
        let mut env = Rec::new();
        env.show17 = 0; // 2056's entry gate needs [+0x17] == 0
        let mut b = binder();
        b.show = show();
        FUN_1050_2056(&mut env, &mut b, Far::NULL);
        assert_eq!(b.armed_a4, 0);
        // 1dfd re-computes item9b = 1fd7(0) + page.[+0x1e]*100 + 0*1000 = 0,
        // so the pose totals run off the updated index; flag9d = 0 → the
        // FUN_1058_1f9c path for panel1, then api_pos_0c for the rest
        // 1dfd's flag=true path dims?? no: 249c enable-runs first (31 logs,
        // from the pre-rewrite item9b 0x64), then the five poses
        assert_eq!(env.log[0], "fc 104 1");
        assert_eq!(env.log[31], "1f9c 16 32 3");
        assert_eq!(env.log[32], "0c 18 34 4");
        assert_eq!(env.log[33], "0c 17 33 5");
        assert_eq!(env.log[34], "0c 20 36 14"); // col 4 + 0xa
        assert_eq!(env.log[35], "0c 19 35 75"); // 9*5 + 0x1e
    }

    #[test]
    fn fun_1050_2056_entry_gates_on_active_show() {
        let mut env = Rec::new(); // show17 = 0x1234 (active)
        let mut b = binder();
        b.show = show();
        FUN_1050_2056(&mut env, &mut b, Far::NULL);
        assert_eq!(b.armed_a4, 1); // untouched
        assert!(env.log.is_empty());
    }

    #[test]
    fn fun_1050_2248_unposes_all_five() {
        let mut env = Rec::new();
        env.show17 = 0;
        let mut b = binder();
        b.show = show();
        FUN_1050_2248(&mut env, &mut b);
        assert_eq!(env.log.len(), 36); // 31 enable logs + five poses
        assert_eq!(env.log[31], "1f9c 16 32 3");
        assert_eq!(env.log[35], "1f9c 19 35 75");
        // an active show (+0x17 != 0) returns before any call
        let mut env2 = Rec::new();
        let mut b2 = binder();
        b2.show = show();
        FUN_1050_2248(&mut env2, &mut b2);
        assert!(env2.log.is_empty());
    }

    #[test]
    fn fun_1050_235e_249c_dim_ranges() {
        let mut env = Rec::new();
        let mut b = binder();
        b.show = show();
        FUN_1050_235e(&mut env, &mut b);
        // ranges from item9b=0x64: [0x68..=0x69] 2 iters, [0x6e..=0x7a] 13,
        // [0x82..=0x91] 16 → 31 iterations × 3 hooks = 93 logs
        assert_eq!(env.log[0], "fc 104 0");
        assert_eq!(env.log[1], "f0 104");
        assert_eq!(env.log[2], "f4 104");
        assert_eq!(env.log[3], "fc 105 0");
        assert_eq!(env.log[6], "fc 110 0"); // 0x6e
        assert_eq!(env.log[45], "fc 130 0"); // 0x82
        assert_eq!(env.log.len(), 93);
        env.show17 = 0; // 249c's guard needs [+0x17] == 0
        FUN_1050_249c(&mut env, &mut b);
        assert_eq!(env.log[93], "fc 104 1");
        assert_eq!(env.log.len() - 93, 31); // one log per iteration
    }

    #[test]
    fn fun_1050_1dad_detaches_and_clears() {
        let mut env = Rec::new();
        let mut b = binder();
        b.show = show();
        b.armed_a4 = 0; // so the 1c91 install fires
        b.item99 = 3;
        b.flag9d = 1;
        FUN_1050_1dad(&mut env, &mut b);
        assert_eq!(b.show, Far::NULL);
        assert_eq!((b.item99, b.flag9d), (0xffff, 0));
        assert_eq!(env.log[0], "1e34 0046"); // 1c91 install
    }

    #[test]
    fn fun_1050_098f_detach_and_null_paths() {
        let mut env = Rec::new();
        let mut b = binder();
        b.armed_a4 = 0; // so FUN_1050_16da proceeds on the detach path
        b.show = show(); // the pre-existing show the detach path reads
        // fixture show: [+0x17] != 0 → the attach gates fail → detach
        FUN_1050_098f(&mut env, &mut b, show(), 0x55);
        assert_eq!(b.show, show());
        assert_eq!(env.log[0], "1ef3 0046"); // 16da ran (5 saves)
        assert_eq!(env.log[4], "1ef3 0055");
        assert_eq!(env.log.last().unwrap(), "2c 20 36 65535 0 85");
        // 2248 is gated off by the active show: no 1f9c anywhere
        assert!(!env.log.iter().any(|l| l.starts_with("1f9c")));
        // null show: no detach calls, fields still stored
        let mut env2 = Rec::new();
        let mut b2 = binder();
        assert!(FUN_1050_098f(&mut env2, &mut b2, Far::NULL, 0));
        assert_eq!(b2.show, Far::NULL);
        assert_eq!(env2.log, vec!["2c 20 36 65535 0 0".to_string()]);
    }

    #[test]
    fn fun_1050_26cc_record_fill() {
        let mut env = Rec::new();
        let mut b = binder();
        b.show = show();
        b.item9b = 0x64;
        let mut rec = [0u16; 4];
        let v = FUN_1050_26cc(&mut env, &b, &mut rec, Far { off: 0x300, seg: 2 });
        assert_eq!(v, 4);
        assert_eq!(rec[0], 0x66);
        assert_eq!(rec[3] & 1, 1);
    }
}
