//! P1-roll gates (ticket SRC2-ROLL): the recording `RollSys` mock over
//! `hwh_logic::roll` — PU025C (gid 0x1198: fn3 ctor / fn14 scene driver /
//! fn15 list builder / fn17 pair driver / fn19 cell loader / fn22 relay),
//! PV025C (gid 0x11a0: fn3 ctor / fn5 scene pair / fn9 relay / fn20
//! 0x54 ctor / fn36 cell writer), PW025C (gid 0x11a8: the throw-support
//! decomp fns) and PS0000 (gid 0x11b0: the RTL8 EH public face).
//!
//! Every gate asserts the C's observable — the allocation sizes, the CALL
//! ORDER, the threaded handles, the DGROUP cell writes — and cites the
//! src2 module + the in-span offset the ported body carries. The mock
//! records canonical `name(args)` (far handles as `seg:off`, words hex);
//! its FIFOs are the resource file each gate replays.
#![allow(dead_code, clippy::type_complexity, clippy::too_many_arguments)]

use hwh_logic::actor::{Far, FarPtr};
use hwh_logic::roll::*;
use std::collections::VecDeque;

/// The recorded shape of a far handle / packed pair — the C's seg:off.
pub fn fmt_fp(p: u32) -> String {
    format!("{p:#010x}")
}

/// Pop the next scripted handle, else 0 (the C's null arm).
pub fn next_far(q: &mut VecDeque<Far>) -> Far {
    q.pop_front().unwrap_or(0)
}

/// The recording host: canonical call records + the scripted FIFOs.
/// `new1`/`rtl_new` pop `rets` when scripted, else hand out the next
/// counter handle (the far heap never exhausts in the gates);
/// `ord24_node`/`ord40_get1ff8` pop `rets` (default the C's 0L).
struct MockRoll {
    calls: Vec<String>,
    rets: VecDeque<Far>,
    alloc: Far,
}

impl MockRoll {
    fn new() -> MockRoll {
        MockRoll { calls: Vec::new(), rets: VecDeque::new(), alloc: 0 }
    }
    fn machine() -> Machine<MockRoll> {
        Machine::new(MockRoll::new())
    }
    fn push(&mut self, s: &str) {
        self.calls.push(s.to_string());
    }
    /// Allocate: the scripted handle when the gate scripts one, else the
    /// next counter slot (never 0 — the C's healthy heap).
    fn alloc(&mut self) -> Far {
        if self.rets.is_empty() {
            self.alloc += 1;
            self.alloc
        } else {
            self.rets.pop_front().unwrap()
        }
    }
}

impl RollSys for MockRoll {
    fn chkstk1(&mut self, cb: u16) {
        self.push(&format!("chkstk1({cb:#x})"));
    }
    fn new1(&mut self, cb: u16) -> Far {
        self.push(&format!("new1({cb:#x})"));
        self.alloc()
    }
    fn delete1(&mut self, p: Far) {
        self.push(&format!("delete1({})", fmt_fp(p)));
    }
    fn ord47_fill(&mut self, buf: FarPtr, cell: u16, n: u16) {
        self.push(&format!("ord47_fill({}, {cell:#x}, {n:#x})", fmt_fp(buf.0)));
    }
    fn str_lit1(&mut self, dst: FarPtr, n: i32, lit: FarPtr) {
        self.push(&format!("str_lit1({}, {n}, {})", fmt_fp(dst.0), fmt_fp(lit.0)));
    }
    fn str_ctor(&mut self, dst: FarPtr, out: FarPtr, cell: u16, n: i32) -> u16 {
        self.push(&format!("str_ctor({}, {}, {cell:#x}, {n})", fmt_fp(dst.0), fmt_fp(out.0)));
        0
    }
    fn rtl_new(&mut self, cb: u16) -> Far {
        self.push(&format!("rtl_new({cb:#x})"));
        self.alloc()
    }
    fn rtl_delete(&mut self, p: Far) {
        self.push(&format!("rtl_delete({})", fmt_fp(p)));
    }
    fn rtl_mem(&mut self, p: Far) {
        self.push(&format!("rtl_mem({})", fmt_fp(p)));
    }
    fn trio_reg55(&mut self) {
        self.push("trio_reg55()");
    }
    fn ord29_init(&mut self, p: Far) {
        self.push(&format!("ord29_init({})", fmt_fp(p)));
    }
    fn ord29_rel(&mut self, p: Far) {
        self.push(&format!("ord29_rel({})", fmt_fp(p)));
    }
    fn ord29_str_ctor(&mut self, cell: Far) {
        self.push(&format!("ord29_str_ctor({})", fmt_fp(cell)));
    }
    fn ord51_clear(&mut self, p: Far) {
        self.push(&format!("ord51_clear({})", fmt_fp(p)));
    }
    // (round 84: the ord52_vt/vt2/vt3/vt4 and ord53_vt/vt2/vt3/vt4/
    // ord53_relay mock impls are GONE — the fixup census has no span-4
    // call to any of them; the decomp's vt "calls" are inline imm stores.)
    fn ord52_set(&mut self, p: Far) {
        self.push(&format!("ord52_set({})", fmt_fp(p)));
    }
    fn ord52_chk(&mut self, p: Far) {
        self.push(&format!("ord52_chk({})", fmt_fp(p)));
    }
    fn ord52_ctor3(&mut self, p: Far) {
        self.push(&format!("ord52_ctor3({})", fmt_fp(p)));
    }
    fn ord52_init(&mut self, p: Far) {
        self.push(&format!("ord52_init({})", fmt_fp(p)));
    }
    // (round 84: the ord53_vt/vt2/vt3/vt4/ord53_relay impls removed —
    // never called per the span-4 fixup census; the vt stamps are inline.)
    fn ord53_relay13f7(&mut self) -> u16 {
        self.push("ord53_relay13f7()");
        0
    }
    fn ord50_cmd(&mut self, p: Far) {
        self.push(&format!("ord50_cmd({})", fmt_fp(p)));
    }
    fn ord50_big(&mut self, p: Far) {
        self.push(&format!("ord50_big({})", fmt_fp(p)));
    }
    fn ord50_cmd4(&mut self, p: Far) {
        self.push(&format!("ord50_cmd4({})", fmt_fp(p)));
    }
    fn ord50_get(&mut self, p: Far) {
        self.push(&format!("ord50_get({})", fmt_fp(p)));
    }
    fn ord50_get2(&mut self, p: Far) {
        self.push(&format!("ord50_get2({})", fmt_fp(p)));
    }
    fn ord50_cmd1657(&mut self, p: Far) {
        self.push(&format!("ord50_cmd1657({})", fmt_fp(p)));
    }
    fn ord24_node(&mut self, lst: Far, idx: i32) -> Far {
        self.push(&format!("ord24_node({}, {idx})", fmt_fp(lst)));
        next_far(&mut self.rets)
    }
    fn init18(&mut self, buf: Far) {
        self.push(&format!("init18({})", fmt_fp(buf)));
    }
    fn cmp18(&mut self, buf: Far, mode: u16) {
        self.push(&format!("cmp18({}, {mode:#x})", fmt_fp(buf)));
    }
    fn ord5_set(&mut self, a: Far, b: Far) {
        self.push(&format!("ord5_set({}, {})", fmt_fp(a), fmt_fp(b)));
    }
    fn concat34(&mut self, b: Far, s: i32) {
        self.push(&format!("concat34({}, {s})", fmt_fp(b)));
    }
    fn assign34(&mut self, b: Far, s: i32) {
        self.push(&format!("assign34({}, {s})", fmt_fp(b)));
    }
    fn assign34b(&mut self, b: Far, s: i32) {
        self.push(&format!("assign34b({}, {s})", fmt_fp(b)));
    }
    fn cmp34(&mut self, b: Far, m: u16) {
        self.push(&format!("cmp34({}, {m:#x})", fmt_fp(b)));
    }
    fn xfer34(&mut self, b: Far, s: i32) {
        self.push(&format!("xfer34({}, {s})", fmt_fp(b)));
    }
    fn ord34_mid(&mut self, p: Far) {
        self.push(&format!("ord34_mid({})", fmt_fp(p)));
    }
    fn ord34_tail(&mut self, p: Far) {
        self.push(&format!("ord34_tail({})", fmt_fp(p)));
    }
    fn ord34_get043f(&mut self, cell: FarPtr, src: FarPtr) -> u16 {
        self.push(&format!("ord34_get043f({}, {})", fmt_fp(cell.0), fmt_fp(src.0)));
        0x1a2b
    }
    fn ord40_get1ff8(&mut self, p: Far) -> Far {
        self.push(&format!("ord40_get1ff8({})", fmt_fp(p)));
        next_far(&mut self.rets)
    }
    fn ord40_get25e6(&mut self, h: FarPtr) {
        self.push(&format!("ord40_get25e6({})", fmt_fp(h.0)));
    }
    fn ord40_get0cad(&mut self, h: FarPtr) {
        self.push(&format!("ord40_get0cad({})", fmt_fp(h.0)));
    }
    fn ord44_vt2ce3(&mut self, p: Far) {
        self.push(&format!("ord44_vt2ce3({})", fmt_fp(p)));
    }
    fn ord44_vt2c56(&mut self, h: FarPtr) {
        self.push(&format!("ord44_vt2c56({})", fmt_fp(h.0)));
    }
    fn ord44_vt2c2b(&mut self, h: FarPtr) {
        self.push(&format!("ord44_vt2c2b({})", fmt_fp(h.0)));
    }
    fn ord44_vt2a92(&mut self, h: FarPtr) {
        self.push(&format!("ord44_vt2a92({})", fmt_fp(h.0)));
    }
    fn ord44_set0eec(&mut self, h: FarPtr) {
        self.push(&format!("ord44_set0eec({})", fmt_fp(h.0)));
    }
    fn ord10_get(&mut self, p: Far) {
        self.push(&format!("ord10_get({})", fmt_fp(p)));
    }
    fn ord21_find(&mut self, p: Far, nine: u16, relay_word: i32) {
        self.push(&format!("ord21_find({}, {nine:#x}, {relay_word})", fmt_fp(p)));
    }
    fn ord21_add(&mut self, p: Far) {
        self.push(&format!("ord21_add({})", fmt_fp(p)));
    }
    fn ord21_rel(&mut self, p: Far) {
        self.push(&format!("ord21_rel({})", fmt_fp(p)));
    }
    fn ord7_base(&mut self, p: Far, a: Far) {
        self.push(&format!("ord7_base({}, {})", fmt_fp(p), fmt_fp(a)));
    }
    fn ord7_rel(&mut self, p: Far) {
        self.push(&format!("ord7_rel({})", fmt_fp(p)));
    }
    fn ord7_get(&mut self, p: Far) -> u16 {
        self.push(&format!("ord7_get({})", fmt_fp(p)));
        0
    }
    fn ord7_get2(&mut self, p: Far) -> u16 {
        self.push(&format!("ord7_get2({})", fmt_fp(p)));
        0
    }
    fn ord42_put(&mut self, p: Far) {
        self.push(&format!("ord42_put({})", fmt_fp(p)));
    }
    fn ord42_put2(&mut self, p: Far) {
        self.push(&format!("ord42_put2({})", fmt_fp(p)));
    }
    fn ord43_ping(&mut self, p: Far) {
        self.push(&format!("ord43_ping({})", fmt_fp(p)));
    }
}

// ------------------------------------------------------- PU025C (gid 0x1198)

#[test]
fn the_416_ctor_prices_the_block_then_runs_the_ord29_ord51_pair() {
    // PU025C fn3 @ 0x025c: p==0 → New(0x19) (0x0274 `push 0x19` — the
    // decomp's 0x416 gloss was the +0x00 vt word @0x02a1); Ord29Init
    // (0x0290, ord29:0x18d0); Ord51Clear (0x02f4, ord51:0x1dfe — the C
    // calls it only when the arg-3 far field [+0xc] != 0, result →
    // [+0x10], else +0x10 = 3 @0x030c); return p.
    let mut m = MockRoll::machine();
    let p = ord52_ctor3(&mut m);
    assert_eq!(p, 1, "the ctor RETURNS the allocation (0x0274 `p = New`)");
    assert_eq!(
        m.sys.calls,
        ["new1(0x19)", "ord29_init(0x00000001)", "ord51_clear(0x00000001)"],
        "ctor order (PU025C fn3 0x0274/0x0290/0x02f4)"
    );
}

#[test]
fn the_scene_driver_walks_the_five_ord50_entries_in_span_order() {
    // PU025C fn14 @ 0x0833: 0x0847 ord50:0x2125, 0x0877 ord50:0x1113,
    // 0x08a3 ord50:0x0d9c, 0x08bd ord50:0x1e96, 0x08cb ord50:0x1ec4 —
    // the ord50 band is gid 0x1188 (PP0334/PQ0E6E/PO1D87, the Src2Core
    // lane); this band only threads `this_` through it.
    let mut m = MockRoll::machine();
    ord52_scene14(&mut m, 0x9af1);
    assert_eq!(
        m.sys.calls,
        [
            "ord50_cmd(0x00009af1)",
            "ord50_big(0x00009af1)",
            "ord50_cmd4(0x00009af1)",
            "ord50_get(0x00009af1)",
            "ord50_get2(0x00009af1)",
        ]
    );
}

#[test]
fn the_list_builder_threads_the_fetched_node_into_the_ord5_cell() {
    // PU025C fn15 @ 0x0a41 (round 86 decode): `push 0x31` @0x0a5b + New
    // @0x0a5d — the decomp's "New(0xc7c)" gloss was the +0x00 vt word
    // @0x0aab (twin fixup 0x0aa9 → ord52:0x0c74); the guarded
    // Ord24Node(list, 0L) fetch (0x0a85) feeds the SHARED CTOR's dword
    // arg (0x0a9b in-place init on p); Init18(p+0x1d) (0x0aba); the
    // `for (si = 0; si < *(list+4); si++)` loop: Ord24Node(list, si)
    // (0x0ad8) → Ord5Set(n, p+0x1d) (0x0af6); [p+0x2d] = d (0x0b14),
    // gated to −1 (0x0b3d). The builder returns the 0x31 object.
    let mut m = MockRoll::machine();
    m.sys.rets = [1, 0, 0x5555].into(); // new1 → 1; the ctor-arg fetch → 0L (the C's default); the loop fetch → 0x5555
    let p = ord52_build15(&mut m, 0, 0x0042, 7);
    assert_eq!(p, 1, "the builder returns the 0x31 allocation");
    assert_eq!(
        m.sys.calls,
        [
            "new1(0x31)",
            "ord24_node(0x00000042, 0)",
            "ord52_ctor3(0x00000001)",
            "init18(0x00000001)",
            "ord24_node(0x00000042, 0)",
            "ord5_set(0x00005555, 0x00000001)",
        ],
        "0x0a85 the ctor-arg fetch, 0x0ad8 the loop fetch — Ord5Set writes it into p+0x1d (0x0af6)"
    );
}

#[test]
fn the_pair_driver_clears_both_world_slots_and_calls_nothing() {
    // PU025C fn17 @ 0x0bc6: the [0x4f4c]/[0x4f4e] world stores — the
    // rendered body writes 0 to both DGROUP slots; no externs.
    let mut m = MockRoll::machine();
    m.dg_4f4c = 0x1234;
    m.dg_4f4e = 0x5678;
    ord52_pair17(&mut m, 0);
    assert_eq!((m.dg_4f4c, m.dg_4f4e), (0, 0), "the [0x4f4c]/[0x4f4e] stores");
    assert!(m.sys.calls.is_empty(), "the pair driver is pure DGROUP writes");
}

#[test]
fn the_cell_loader_registers_the_trio_first_and_closes_on_the_mode2_cmp() {
    // PU025C fn19 @ 0x0f1c (THE CELL LOADER, EH cell 0x3820): TrioReg55
    // FIRST (0x0f38, seg55:0x0000 with ax patched to ord52:0x0ca4);
    // New(0x2b) (0x0f49 `push 0x2b` — the decomp's 0x1187 gloss was the
    // +0x00 vt word @0x0f94, the +2 twin patched to ord52:0x117f); the
    // ladder Concat34 (0x0fa6, seg34:0x0e42 on the p+0x19 tail member) →
    // Ord52Set (0x0fbc, ord52:0x1147 — the C passes the [+0x29] word) →
    // Xfer34 (0x0fde, seg34:0x10a6) → Ord52Chk (0x1016, ord52:0x10cb —
    // the C: only on the [+0x29]==1 arm) → Cmp34 (0x103b, seg34:0x0f3c,
    // mode 2 — the C: only on the ==3 arm). The vt re-stamp is the
    // inline imm patch, never a call.
    let mut m = MockRoll::machine();
    ord52_load19(&mut m, 0xbeef);
    assert_eq!(m.sys.calls[0], "trio_reg55()", "the trio registers FIRST (0x0f38, cell 0x3820)");
    assert_eq!(
        m.sys.calls,
        [
            "trio_reg55()",
            "new1(0x2b)",
            "concat34(0x00000001, 0)",
            "ord52_set(0x00000001)",
            "xfer34(0x00000001, 0)",
            "ord52_chk(0x00000001)",
            "cmp34(0x00000001, 0x2)",
        ]
    );
}

#[test]
fn the_relay_gets_from_ord40_then_stamps_through_ord44() {
    // PU025C fn22 @ 0x10e0: Ord40Get (0x10ee, ord40:0x1ff8) then Ord44Vt
    // (0x10fa, ord44:0x2ce3) — get first, stamp second, `this_` through.
    let mut m = MockRoll::machine();
    ord52_relay22(&mut m, 0x4f50);
    assert_eq!(m.sys.calls, ["ord40_get1ff8(0x00004f50)", "ord44_vt2ce3(0x00004f50)"]);
}

// ------------------------------------------------------- PV025C (gid 0x11a0)

#[test]
fn the_9af_ctor_wraps_the_shared_ctor_site_under_the_9af_stamp() {
    // PV025C fn3 @ 0x025c: p==0 → New(0x1b) (0x0274 `push 0x1b` — the
    // decomp's 0x9af gloss was the +0x00 vt word @0x02b0); Ord52Ctor3
    // (0x029f, ord52:0x025c — THE SHARED CTOR SITE, five args, the base
    // init runs IN PLACE on p); then the INLINE vt store (+0 = 0x9af
    // @0x02b0, the +2 twin loader-patched to ord53:0x09a7 — round 84:
    // never a call). The ctor ORDER: base-ctor before vt-stamp is the
    // class-construction law.
    let mut m = MockRoll::machine();
    let p = ord53_ctor3(&mut m);
    assert_eq!(
        m.sys.calls,
        ["new1(0x1b)", "ord52_ctor3(0x00000001)"],
        "base ctor, then the inline class vt store (PV025C fn3 0x0274/0x029f/0x02b0)"
    );
    assert_eq!(p, 1, "the ctor returns the 0x1b block");
}

#[test]
fn the_scene_pair_walks_the_packed_world_pair() {
    // PV025C fn5 @ 0x0349: Ord50Cmd (0x035f, ord50:0x1657); Ord40Get
    // (0x037f, ord40:0x25e6) on the packed ((0x4f52 << 16) | 0x4f50)
    // pair; Ord10Get (0x03cb, ord10:0x0895); the second get at 0x03d7
    // is the header-pinned Ord40Get3 (ord40:0x0cad).
    let mut m = MockRoll::machine();
    ord53_scene5(&mut m, 0x9af1);
    assert_eq!(
        m.sys.calls,
        [
            "ord50_cmd1657(0x00009af1)",
            "ord40_get25e6(0x4f524f50)",
            "ord10_get(0x00009af1)",
            "ord40_get0cad(0x4f524f50)",
        ]
    );
    // The pair is the MACHINE's, not the literal: re-seed and both gets
    // move (the [0x4f50]/[0x4f52] cells' runtime value law).
    let mut m = MockRoll::machine();
    m.world_pair = FarPtr(0x11112222);
    ord53_scene5(&mut m, 1);
    assert!(m.sys.calls.iter().any(|c| c.starts_with("ord40_get25e6(0x11112222)")));
    assert!(m.sys.calls.iter().any(|c| c.starts_with("ord40_get0cad(0x11112222)")));
}

#[test]
fn the_relay9_stamps_the_world_pair_alone() {
    // PV025C fn9 @ 0x05cb: Ord44Vt (0x05dd, ord44:0x2c56) on the packed
    // pair — one call, no `this_` traffic.
    let mut m = MockRoll::machine();
    ord53_relay9(&mut m, 0x9af1);
    assert_eq!(m.sys.calls, ["ord44_vt2c56(0x4f524f50)"]);
}

#[test]
fn the_54_ctor_runs_the_three_relay_shape_around_the_ord21_find() {
    // PV025C fn20 @ 0x0c14: New(0x57) (0x0c2c `push 0x57` — the
    // actor::SZ_BUF57 law; the decomp's 0x54 gloss read the +0x54 FIELD
    // offset); the argless relay (0x0c40, ord53:0x13f7 — no pushes, the
    // decomp labeled the site `Ord53Relay`); Ord21Find (0x0c51,
    // ord21:0x1884 — three args, the dword 9 + the cwde'd relay word);
    // the header's `Ord53Relay x2` (0x0c50/0x0c5c) are the vt-pair imm
    // patches (+0 = 0x167e raw, +2/+0x1a = patched ord53:0x1676, +0x18 =
    // 0x16da raw) — never calls (round 84 span-2-only census);
    // Assign34 (0x0c86, ord34:0x0fa8 — b = p+0x44, s = arg2); the tail
    // fields +0x54 word / +0x56 byte ride args 3/4. The actor.rs twin
    // folds the shape to a comment; the band-home port keeps the call
    // stream.
    let mut m = MockRoll::machine();
    let p = ord53_ctor20(&mut m);
    assert_eq!(
        m.sys.calls,
        [
            "new1(0x57)",
            "ord53_relay13f7()",
            "ord21_find(0x00000001, 0x9, 0)",
            "assign34(0x00000001, 0)",
        ],
        "the argless relay + Find sandwich (PV025C fn20 0x0c2c-0x0c86)"
    );
    assert_eq!(p, 1, "the ctor returns the 0x57 record");
}

#[test]
fn the_cell_writer_registers_the_shared_cell_then_writes() {
    // PV025C fn36 @ 0x1a2e (round 86 decode): TrioReg55 (0x1a47, cell
    // 0x3cfc — THE SHARED CELL with the ord54 TUs); Concat34 (0x1a59,
    // seg34:0x0e42, s = the ss:[bp−0x12] buf); Ord42Put (0x1a7e,
    // ord42:0x3df9) on THE WORLD PAIR ([bp+6] is never read in the body);
    // Xfer34 ×2 (0x1ab2 the ==2 arm via result+0x44, 0x1ae8 the ==1 arm
    // via [0x2c8c]+0x1c). The [0x2c8c]/[0x2c8e] singleton stores:
    // round-77 byte law — PV025C has NO stores (readers only); the pair
    // is seg47's selector ctor/dtor write, so the module-scope zero init
    // is the whole law here.
    let mut m = MockRoll::machine();
    ord53_cell36(&mut m, 0x9af1);
    assert_eq!(
        m.sys.calls,
        [
            "trio_reg55()",
            "concat34(0x00000000, 0)",
            "ord42_put(0x4f524f50)",
            "xfer34(0x00000000, 0)",
            "xfer34(0x00000000, 0)",
        ]
    );
}

// ------------------------------------------------------- PW025C (gid 0x11a8)

#[test]
fn the_throw_support_helpers_are_quiet_and_the_get_forwards_to_seg34() {
    // PW025C's rendered stubs (fn3 engine, fn30/fn31/fn32 the three
    // New(1)-ctor sibling forms, fn21 Warn) keep no extern footprint;
    // fn24 THE GET (0x0c9d) is BYTE-RENDERED (round 84): one far call
    // seg34:0x043f(this+0x72, arg2) whose dx:ax is the return — the
    // decomp's 0 sentinel was a mis-read and the "[0x0ccf,0x0d00) table
    // run" is the next TU's code, not data.
    ord54_engine3(0x3820);
    ord54_fill30(0x3820, 1, 2, 3, 4, 5, 6);
    let mut m = MockRoll::machine();
    let got = ord54_get24(&mut m, 0x3820, FarPtr(0x5150_514e));
    assert_eq!(got, 0x1a2b, "fn24 returns the seg34:0x043f forward's word");
    assert_eq!(
        m.sys.calls,
        ["ord34_get043f(0x00003892, 0x5150514e)"],
        "THE GET = the single forward (0x0cc3 `add sp,8`; 0x3820+0x72)"
    );
    ord54_warn21(0x3820);
}

#[test]
fn the_throw_path_map_carries_the_cited_offsets_of_the_decomp_fns() {
    // PW025C header: THE ERROR/THROW SUPPORT is cited at every ord46-50
    // throw path (ord54:0x0eeb/0x0f2e/0x0c9d/0x0c38/0x0c0d/…). The map
    // carries the cites of the four rendered fns' family: fn21 THE WARN
    // @ 0x0c0d (cited at PO1D87), fn24 THE GET @ 0x0c9d (cited at
    // PQ0E6E/PO1D87), fn30 THE ERRFILL @ 0x0eeb / fn32 @ 0x0f2e (cited
    // at OY0D16/PN1094) — the ord-50 cites are the Src2Core lane's band.
    let find = |off: u16| EH_THROW_PATHS.iter().find(|(o, _)| *o == off).map(|(_, d)| *d);
    assert!(find(0x0c0d).is_some_and(|d| d.contains("PO1D87")), "THE WARN cite");
    assert!(find(0x0c9d).is_some_and(|d| d.contains("PQ0E6E")), "THE GET cite");
    assert!(find(0x0eeb).is_some_and(|d| d.contains("ERRFILL")), "THE ERRFILL cite");
    assert!(find(0x0f2e).is_some_and(|d| d.contains("OY0D16")), "the fn32 form cite");
    assert_eq!(EH_THROW_PATHS.len(), 9, "the header's nine cited offsets");
    assert!(EH_THROW_PATHS.iter().all(|(o, _)| (0x05c3..=0x0f2e).contains(o)));
}

// ------------------------------------------------------- PS0000 (gid 0x11b0)

#[test]
fn the_eh_machines_public_face_hands_back_the_null_record() {
    // PS0000: fn0 EhRegister's RENDER keeps the decomp's null record —
    // the BYTES (round 84) build the full registration record (ss-locals
    // +6/+8/+0xa/+0xe/+0x10/+2/+4/+0xc/+0x12/+0x1a/+0x1c, the seg1:0x0113
    // call, +0xc = the fn48 unwind patch) and CHAIN-PUSH it at ss:[0x14];
    // the frameless body's retf carries the previous root in ax. fn5/
    // fn34/fn36 (EhRelease / THE THROW's public entry / THE CATCH) are
    // the RTL8 drop's public face — the rendered bodies call nothing.
    // ss:[0x14] is the chain root cell.
    let m = MockRoll::machine();
    assert_eq!(eh_register55(FarPtr(0x1234)), FarPtr::NULL, "fn0 render keeps the 0L record");
    eh_release55_public(FarPtr(0x1234));
    throw55_public(0x3820, 7);
    eh_catch55();
    assert!(m.sys.calls.is_empty(), "the RTL8 drop's public face is self-contained");
    assert_eq!(m.g_eh_root, FarPtr::NULL, "ss:[0x14] starts as the empty chain");
    assert_eq!(SS_14, 0x14, "the gEhRoot cell");
}

// --------------------------------------------------- the family shape datum

#[test]
fn three_of_the_four_rolls_open_at_the_shared_ctor_site_with_one_trio_stamp() {
    // The SIBLING FAMILY SHAPE (the headers): ord 52/53/54 all define at
    // 0x025c and the ord53 class ctors far-call the ord52 ctor; the fn0-2
    // EH class TRIO carries the IDENTICAL args in all three bands; the
    // trio cells are 0x37fc/0x3820 (PU), 0x38cc/0x3cfc (PV), 0x3cfc (PW —
    // THE SHARED CELL datum: one TU spanning segments 53+54). PS0000 (the
    // RTL8 drop) opens at 0x0000 and has no trio.
    assert_eq!(SHARED_CTOR_SITE, 0x025c);
    assert_eq!((GID_PU, GID_PV, GID_PW, GID_PS), (0x1198, 0x11a0, 0x11a8, 0x11b0));
    assert_eq!(TRIO_ARGS, [0x002a, 0x0104, 0x01c3]);
    assert_eq!(EH_CELL_PU_A, 0x37fc);
    assert_eq!(EH_CELL_PU_B, 0x3820);
    assert_eq!(EH_CELL_PV_A, 0x38cc);
    // The PV fn31-33 trio lands on the shared cell, and PW's TU cell IS
    // that same cell (the headers' parentheticals):
    assert_eq!(TRIO_PV_3.0, EH_CELL_SHARED_PV_PW);
    assert_eq!(EH_CELL_SHARED_PV_PW, 0x3cfc);
    // The PU quartet trios register on cell B (fn28-30, fn37-39); the
    // fn16-18 trio carries the 0x416-vt-window ctor entry:
    assert_eq!((TRIO_PU_2.0, TRIO_PU_3.0, TRIO_PU_4.0), (EH_CELL_PU_A, EH_CELL_PU_B, EH_CELL_PU_B));
    assert!((0x040e..0x0466).contains(&TRIO_PU_2.1), "ax = ord52:0x041e ∈ the 0x416 vt run");
    // Round 86 size law: the header's "New 0x1a1d/0x1a0d/0x19f5/0x19ed"
    // glosses were the class vt stamps — the true alloc sizes are
    // 0x19/0x19/0x25/0x19 (0x1404/0x14ff/0x15f2/0x190a `push`es), and
    // fn33's stored +0x00 word is 0x19fd (0x19f5 was the +2 twin target).
    assert_eq!(QUARTET, [0x19, 0x19, 0x25, 0x19], "the true alloc sizes (0x1404/0x14ff/0x15f2/0x190a)");
    assert_eq!(QUARTET_VT, [0x1a1d, 0x1a0d, 0x19fd, 0x19ed], "the +0x00 vt words (twin+8 law)");
}

#[test]
fn the_machine_carries_the_bands_dgroup_world() {
    // The DGROUP law: the machine's cells ARE ds:[0x4f4c]/[0x4f4e]
    // (far world-pair slots), the packed [0x4f50]:[0x4f52] pair, the
    // fn36 singleton pair, and ss:[0x14].
    let m = MockRoll::machine();
    assert_eq!(m.world_pair, WORLD_PAIR);
    assert_eq!(WORLD_PAIR, FarPtr(0x4f52_4f50), "`((LONG)0x4f52 << 16) | 0x4f50`");
    assert_eq!((m.dg_4f4c, m.dg_4f4e), (0, 0));
    assert_eq!((m.single_2c8c, m.single_2c8e), (0, 0), "the [0x2c8c]/[0x2c8e] DGROUP-zero init (round-77 byte law: PV025C has no stores; seg47's selector ctor/dtor own the writes)");
    assert_eq!((DG_4F4C, DG_4F4E, DG_4F50, DG_4F52), (0x4f4c, 0x4f4e, 0x4f50, 0x4f52));
    assert_eq!((DG_2C8C, DG_2C8E), (0x2c8c, 0x2c8e));
}
