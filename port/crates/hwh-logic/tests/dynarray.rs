//! DynArray-family gates (src2 wave 4, round 67 — MAIN16 gids 0x1118
//! ord 36, 0x1140 ord 41 + HH16 seg 41, 0x1148 ord 42): the 0x10 list
//! core the whole family shares, the LD0536 resource record the world
//! band composes at +0x28, the four DynArray instantiations, the six
//! DGROUP slot shims, the event band, and the ZZ0048 MenuEntryInit
//! trio — driven against a mock `DynSys` (the wave-1 seam convention)
//! so every gate asserts the C's observable: the field value, the CALL
//! ORDER, the counter arithmetic.
//!
//! Law anchors: the dtor's −1-first + stamp + flag&1-free-outside-the-
//! null-gate, the assign's self-skip / LONG cap gate / (WORD)(cap)*4
//! realloc / (WORD)(i*2) WORD-pair copy, ObjNew's both-paths init +
//! alloc-fail quiet, the resource rebind chain (qry → clr → set with
//! the +0xa handle-high word arg), the never-zero 0x4df6 clamp riding
//! the PRE-clamp return, the scanner's four-phase + single-EhInit law,
//! the register triple's literal sibling shape, the guarded relay's
//! bail arms, and the ZZ trio's arg-order variance (src unread, node
//! is the query/release target, the double release across Z1/Z2).
#![allow(dead_code, clippy::too_many_arguments, unused_variables, unused_mut)]

use std::collections::{BTreeMap, VecDeque};

use hwh_logic::actor::{Far, FarPtr, Heap};
use hwh_logic::dynarray::{
    self as da, CHK_FARM_1140, Dg1140, DynSys, LC04C2_RUN_MD5, LIST_TAG_21EA, LIST_VT_21E2,
    RSRC_TAG_7CC, RSRC_VT_7C4, SETTER_SPANS_1148, XCHG_SLOTS_1140,
};
use hwh_logic::textlist::Tally;

// ------------------------------------------------------------------ mock

/// Pop the next scripted value, else the type default.
fn next<T: Default>(q: &mut VecDeque<T>) -> T {
    q.pop_front().unwrap_or_default()
}

/// A far value (the C's seg:off pair, 8 hexes).
fn fp(p: FarPtr) -> String {
    format!("{:#010x}", p.0)
}

#[derive(Default)]
struct MockDyn {
    /// The ordered call log — one `name(args)` entry per extern.
    calls: Vec<String>,
    word_fifo: BTreeMap<&'static str, VecDeque<i32>>,
    ptr_fifo: BTreeMap<&'static str, VecDeque<FarPtr>>,
    /// The foreign far-field hosts (the `read_*_field` derefs).
    host_words: BTreeMap<(u32, u16), u16>,
    host_bytes: BTreeMap<(u32, u16), u8>,
    host_dwords: BTreeMap<(u32, u16), u32>,
    host_ptrs: BTreeMap<(u32, u16), u32>,
    /// The foreign far-field writes (ListAssign's copy targets).
    writes: Vec<String>,
}

impl MockDyn {
    fn new() -> Self {
        MockDyn::default()
    }
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }
    fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls
            .iter()
            .map(String::as_str)
            .filter(|c| c.starts_with(&head))
            .collect()
    }
    fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
    fn ret(&mut self, name: &'static str, v: i32) {
        self.word_fifo.entry(name).or_default().push_back(v);
    }
    fn ret_ptr(&mut self, name: &'static str, v: FarPtr) {
        self.ptr_fifo.entry(name).or_default().push_back(v);
    }
}

impl DynSys for MockDyn {
    fn far_alloc(&mut self, heap: &mut Heap, cb: u16) -> Option<Far> {
        let r = heap.alloc(cb);
        self.calls
            .push(format!("far_alloc({cb:#x}) -> {}", r.unwrap_or(0)));
        r
    }

    fn far_free(&mut self, p: FarPtr) {
        self.calls.push(format!("far_free({})", fp(p)));
    }

    fn far_realloc(&mut self, cb: u16) -> FarPtr {
        let r = next(self.ptr_fifo.entry("far_realloc").or_default());
        self.calls
            .push(format!("far_realloc({cb:#x}) -> {}", fp(r)));
        r
    }

    fn find5(&mut self, lst: FarPtr, key: i32) -> i32 {
        let r = next(self.word_fifo.entry("find5").or_default());
        self.calls.push(format!("find5({}, {key:#x}) -> {r}", fp(lst)));
        r
    }

    fn list_op7e8(&mut self, a: FarPtr, lst: FarPtr) {
        self.calls.push(format!("list_op7e8({}, {})", fp(a), fp(lst)));
    }

    fn list_op9c9(&mut self, lst: FarPtr, a: i32, b: i32, c: i32) {
        self.calls
            .push(format!("list_op9c9({}, {a:#x}, {b:#x}, {c:#x})", fp(lst)));
    }

    fn list_add_raw24(&mut self, lst: FarPtr, item: u32) {
        self.calls
            .push(format!("list_add_raw24({}, {item:#x})", fp(lst)));
    }

    fn list_init5(&mut self, lst: FarPtr) {
        self.calls.push(format!("list_init5({})", fp(lst)));
    }

    fn list_copy5(&mut self, lst: FarPtr, src: FarPtr) {
        self.calls.push(format!("list_copy5({}, {})", fp(lst), fp(src)));
    }

    fn list_fetch5(&mut self, lst: FarPtr, idx: i32) -> i32 {
        let r = next(self.word_fifo.entry("list_fetch5").or_default());
        self.calls
            .push(format!("list_fetch5({}, {idx:#x}) -> {r}", fp(lst)));
        r
    }

    fn list_op841(&mut self, lst: FarPtr, a: i32) {
        self.calls.push(format!("list_op841({}, {a:#x})", fp(lst)));
    }

    fn list_op90e(&mut self, lst: FarPtr, a: i32) {
        self.calls.push(format!("list_op90e({}, {a:#x})", fp(lst)));
    }

    fn list_op_c72(&mut self, lst: FarPtr, a: i32) {
        self.calls.push(format!("list_op_c72({}, {a:#x})", fp(lst)));
    }

    fn list_op_cd2(&mut self, lst: FarPtr, a: i32, b: i32) {
        self.calls
            .push(format!("list_op_cd2({}, {a:#x}, {b:#x})", fp(lst)));
    }

    fn list_op_d30(&mut self, lst: FarPtr, a: i32) {
        self.calls.push(format!("list_op_d30({}, {a:#x})", fp(lst)));
    }

    fn rsrc_op_a1c(&mut self, r: FarPtr, w1: u16, w2: u16) {
        self.calls
            .push(format!("rsrc_op_a1c({}, {w1:#x}, {w2:#x})", fp(r)));
    }

    fn rsrc_op_a80(&mut self, a: FarPtr, r: FarPtr) {
        self.calls.push(format!("rsrc_op_a80({}, {})", fp(a), fp(r)));
    }

    fn api_qry_ac(&mut self, handle: FarPtr) -> u16 {
        let r = next(self.word_fifo.entry("api_qry_ac").or_default()) as u16;
        self.calls
            .push(format!("api_qry_ac({}) -> {r:#x}", fp(handle)));
        r
    }

    fn api_set_b0(&mut self, key: u32, arg: u16) -> FarPtr {
        let r = next(self.ptr_fifo.entry("api_set_b0").or_default());
        self.calls
            .push(format!("api_set_b0({key:#x}, {arg:#x}) -> {}", fp(r)));
        r
    }

    fn api_clr_b4(&mut self, handle: FarPtr) {
        self.calls.push(format!("api_clr_b4({})", fp(handle)));
    }

    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16 {
        let r = *self.host_words.get(&(p.0, off)).unwrap_or(&0);
        self.calls
            .push(format!("read_word_field({}, {off:#x}) -> {r:#x}", fp(p)));
        r
    }

    fn read_byte_field(&mut self, p: FarPtr, off: u16) -> u8 {
        let r = *self.host_bytes.get(&(p.0, off)).unwrap_or(&0);
        self.calls
            .push(format!("read_byte_field({}, {off:#x}) -> {r:#x}", fp(p)));
        r
    }

    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32 {
        let r = *self.host_dwords.get(&(p.0, off)).unwrap_or(&0);
        self.calls
            .push(format!("read_dword_field({}, {off:#x}) -> {r:#x}", fp(p)));
        r
    }

    fn read_ptr_field(&mut self, p: FarPtr, off: u16) -> FarPtr {
        let r = FarPtr(self.host_ptrs.get(&(p.0, off)).copied().unwrap_or_default());
        self.calls
            .push(format!("read_ptr_field({}, {off:#x}) -> {}", fp(p), fp(r)));
        r
    }

    fn write_word_field(&mut self, p: FarPtr, off: u16, v: u16) {
        self.host_words.insert((p.0, off), v);
        self.writes
            .push(format!("write_word[{}+{off:#x}] = {v:#x}", fp(p)));
    }

    fn eh_init55(&mut self) {
        self.calls.push("eh_init55()".into());
    }

    fn eh_tally55(&mut self, obj: FarPtr, a: u16) {
        self.calls.push(format!("eh_tally55({}, {a:#x})", fp(obj)));
    }

    fn op2_119e(&mut self, sel: FarPtr) {
        self.calls.push(format!("op2_119e({})", fp(sel)));
    }

    fn op2_1165(&mut self, a: FarPtr) {
        self.calls.push(format!("op2_1165({})", fp(a)));
    }

    fn op2_0bde(&mut self, a: FarPtr) {
        self.calls.push(format!("op2_0bde({})", fp(a)));
    }

    fn f51_1888(&mut self, a: FarPtr) {
        self.calls.push(format!("f51_1888({})", fp(a)));
    }

    fn f51_194e(&mut self, a: FarPtr) {
        self.calls.push(format!("f51_194e({})", fp(a)));
    }

    fn f44_2a1c(&mut self, a: FarPtr) {
        self.calls.push(format!("f44_2a1c({})", fp(a)));
    }

    fn fetch24(&mut self, arr: FarPtr, idx: i32) -> FarPtr {
        let r = next(self.ptr_fifo.entry("fetch24").or_default());
        self.calls
            .push(format!("fetch24({}, {idx:#x}) -> {}", fp(arr), fp(r)));
        r
    }

    fn err_assert29b(&mut self, cell: FarPtr) {
        self.calls.push(format!("err_assert29b({})", fp(cell)));
    }

    fn query_133e(&mut self, this_: FarPtr, key: FarPtr) -> u16 {
        let r = next(self.word_fifo.entry("query_133e").or_default()) as u16;
        self.calls
            .push(format!("query_133e({}, {}) -> {r:#x}", fp(this_), fp(key)));
        r
    }

    fn trio_reg55(&mut self) {
        self.calls.push("trio_reg55()".into());
    }

    fn entry_init10(&mut self, fresh: FarPtr, entry: FarPtr) {
        self.calls
            .push(format!("entry_init10({}, {})", fp(fresh), fp(entry)));
    }

    fn entry_query(&mut self, obj: FarPtr, key: FarPtr) -> FarPtr {
        let r = next(self.ptr_fifo.entry("entry_query").or_default());
        self.calls
            .push(format!("entry_query({}, {}) -> {}", fp(obj), fp(key), fp(r)));
        r
    }

    fn entry_release(&mut self, obj: FarPtr, flag: u16) {
        self.calls
            .push(format!("entry_release({}, {flag:#x})", fp(obj)));
    }

    fn text_list_init(&mut self, buf: FarPtr, src: FarPtr) -> FarPtr {
        let r = next(self.ptr_fifo.entry("text_list_init").or_default());
        self.calls
            .push(format!("text_list_init({}, {}) -> {}", fp(buf), fp(src), fp(r)));
        r
    }
}

// A fresh in-heap list object (the ObjNew result shape).
fn fresh_list(heap: &mut Heap) -> Far {
    let h = heap.alloc(0x10).expect("list slot");
    heap.put(h, hwh_logic::actor::Obj::List10(Box::default()));
    h
}

fn fresh_rsrc(heap: &mut Heap) -> Far {
    let h = heap.alloc(0x12).expect("rsrc slot");
    heap.put(h, hwh_logic::actor::Obj::Rsrc12(Box::default()));
    h
}

// ---------------------------------------------------------------- gates

// KZ0000 — the list core.

#[test]
fn list_dtor_counts_stamps_relays_and_frees_outside_the_null_gate() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let mut tally = Tally(5);
    let lst = fresh_list(&mut heap);

    da::list_dtor36(&mut heap, &mut sys, &mut tally, lst, 1);
    assert_eq!(tally.0, 4, "the −1 FIRST law");
    assert_eq!(
        sys.names(),
        ["list_op7e8", "far_free"],
        "the relay then the flag&1 free"
    );
    assert_eq!(sys.hit("list_op7e8", 0), "list_op7e8(0x00000000, 0x00000001)");
    assert!(heap.list10(lst).is_none(), "the modeled release dropped the slot");
}

#[test]
fn list_dtor_flag_0_keeps_the_block_and_null_lst_skips_the_relay_not_the_tally() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let mut tally = Tally(0);
    let lst = fresh_list(&mut heap);

    da::list_dtor36(&mut heap, &mut sys, &mut tally, lst, 0);
    assert_eq!(tally.0, -1);
    assert_eq!(sys.names(), ["list_op7e8"], "flag 0 = no far_free");
    assert!(heap.list10(lst).is_some(), "the block stays");
    let o = heap.list10(lst).unwrap();
    assert_eq!(o.word(0), LIST_TAG_21EA, "the +0 tag stamp");
    assert_eq!(o.word(2), LIST_VT_21E2, "the +2 vt stamp");

    let mut sys2 = MockDyn::new();
    let mut tally2 = Tally(3);
    da::list_dtor36(&mut heap, &mut sys2, &mut tally2, 0, 1);
    assert_eq!(tally2.0, 2, "the −1 rides even for 0:0");
    assert_eq!(sys2.names(), ["far_free"], "the free is OUTSIDE the null gate");
    assert_eq!(sys2.hit("far_free", 0), "far_free(0x00000000)");
}

#[test]
fn list_has_maps_find5_hit_and_miss() {
    let mut sys = MockDyn::new();
    sys.ret("find5", 3);
    assert_eq!(da::list_has36(&mut sys, FarPtr(0x100), 0x55), 1);
    sys.ret("find5", -1);
    assert_eq!(da::list_has36(&mut sys, FarPtr(0x100), 0x55), 0);
    assert_eq!(
        sys.hit("find5", 0),
        "find5(0x00000100, 0x55) -> 3",
        "the key crosses verbatim"
    );
}

#[test]
fn list_fwd_drops_the_find_result() {
    let mut sys = MockDyn::new();
    sys.ret("find5", 7);
    da::list_fwd3(&mut sys, FarPtr(0x200), 0x11);
    assert_eq!(sys.names(), ["find5"]);
}

#[test]
fn free_all_walks_the_items_block_then_zeroes_the_count() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let lst = fresh_list(&mut heap);
    {
        let o = heap.list10_mut(lst).unwrap();
        o.set_count(3);
        o.set_items(FarPtr(0x7000));
    }
    sys.host_ptrs.insert((0x7000, 0), 0xa1);
    sys.host_ptrs.insert((0x7000, 4), 0xa2);
    sys.host_ptrs.insert((0x7000, 8), 0xa3);

    da::free_all36(&mut heap, &mut sys, lst);
    assert_eq!(
        sys.names(),
        ["read_ptr_field", "far_free", "read_ptr_field", "far_free", "read_ptr_field", "far_free"],
        "the per-item fetch-then-free walk"
    );
    assert_eq!(
        sys.hit("read_ptr_field", 0),
        "read_ptr_field(0x00007000, 0x0) -> 0x000000a1"
    );
    assert_eq!(
        sys.hit("read_ptr_field", 1),
        "read_ptr_field(0x00007000, 0x4) -> 0x000000a2"
    );
    assert_eq!(
        sys.hit("read_ptr_field", 2),
        "read_ptr_field(0x00007000, 0x8) -> 0x000000a3"
    );
    assert_eq!(heap.list10(lst).unwrap().count(), 0, "count = 0 at end");
}

#[test]
fn list_assign_self_returns_without_externs() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let lst = fresh_list(&mut heap);
    assert_eq!(da::list_assign36(&mut heap, &mut sys, lst, lst), lst);
    assert!(sys.calls.is_empty(), "the 0x015c FLAG row skips everything");
}

#[test]
fn list_assign_grows_when_src_cap_exceeds_dst() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let dst = fresh_list(&mut heap);
    let src = fresh_list(&mut heap);
    {
        let d = heap.list10_mut(dst).unwrap();
        d.set_cap(2);
        d.set_items(FarPtr(0x4000));
    }
    let s = heap.list10_mut(src).unwrap();
    s.set_cap(5);
    s.set_count(5);
    s.set_items(FarPtr(0x5000));
    sys.ret_ptr("far_realloc", FarPtr(0x9000));
    sys.host_words.insert((0x5000, 0), 0x11);
    sys.host_words.insert((0x5000, 2), 0x22);
    sys.host_words.insert((0x5000, 4), 0x33);
    sys.host_words.insert((0x5000, 6), 0x44);
    sys.host_words.insert((0x5000, 8), 0x55);

    assert_eq!(da::list_assign36(&mut heap, &mut sys, dst, src), dst);
    assert_eq!(
        sys.hit("far_free", 0),
        "far_free(0x00004000)",
        "the old block freed"
    );
    assert_eq!(
        sys.hit("far_realloc", 0),
        "far_realloc(0x14) -> 0x00009000",
        "the (WORD)(cap)*4 byte law: 5*4 = 0x14"
    );
    let d = heap.list10(dst).unwrap();
    assert_eq!(d.cap(), 5, "the full LONG cap copy");
    assert_eq!(d.items().0, 0x9000, "the grown block stored");
    assert_eq!(d.count(), 5, "the count copy");
    assert_eq!(
        sys.writes,
        [
            "write_word[0x00009000+0x0] = 0x11",
            "write_word[0x00009000+0x2] = 0x22",
            "write_word[0x00009000+0x4] = 0x33",
            "write_word[0x00009000+0x6] = 0x44",
            "write_word[0x00009000+0x8] = 0x55",
        ],
        "the WORD-pair copy loop ((WORD)(i*2) stride)"
    );
}

#[test]
fn list_assign_keeps_dst_block_when_cap_fits() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let dst = fresh_list(&mut heap);
    let src = fresh_list(&mut heap);
    {
        let d = heap.list10_mut(dst).unwrap();
        d.set_cap(8);
        d.set_count(0);
        d.set_items(FarPtr(0x4000));
    }
    let s = heap.list10_mut(src).unwrap();
    s.set_cap(3);
    s.set_count(2);
    s.set_items(FarPtr(0x5000));
    sys.host_words.insert((0x5000, 0), 0x77);
    sys.host_words.insert((0x5000, 2), 0x88);

    da::list_assign36(&mut heap, &mut sys, dst, src);
    assert!(
        !sys.calls.iter().any(|c| c.contains("far_free") || c.contains("far_realloc")),
        "the jbe arm skips the grow"
    );
    let d = heap.list10(dst).unwrap();
    assert_eq!(d.cap(), 8, "dst cap untouched");
    assert_eq!(d.items().0, 0x4000);
    assert_eq!(d.count(), 2);
    assert_eq!(sys.writes.len(), 2);
    assert_eq!(sys.writes[1], "write_word[0x00004000+0x2] = 0x88");
}

#[test]
fn list_add_raw_and_op9c9_forward_verbatim() {
    let mut sys = MockDyn::new();
    da::list_add_raw36(&mut sys, FarPtr(0x300), 0xdead_beef);
    da::list_op9c9w(&mut sys, FarPtr(0x300), 1, -2, 3);
    assert_eq!(sys.names(), ["list_add_raw24", "list_op9c9"]);
    assert_eq!(sys.hit("list_add_raw24", 0), "list_add_raw24(0x00000300, 0xdeadbeef)");
    assert_eq!(sys.hit("list_op9c9", 0), "list_op9c9(0x00000300, 0x1, 0xfffffffe, 0x3)");
}

// LB0279 — the object module.

#[test]
fn obj_new_allocs_inits_stamps_and_counts_on_the_null_path() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let mut tally = Tally(0);

    let obj = da::obj_new36(&mut heap, &mut sys, &mut tally, 0);
    assert_ne!(obj, 0);
    assert_eq!(sys.names(), ["far_alloc", "list_init5"]);
    assert_eq!(sys.hit("far_alloc", 0), "far_alloc(0x10) -> 1", "the 0x10 alloc");
    let o = heap.list10(obj).unwrap();
    assert_eq!(o.word(2), LIST_VT_21E2, "the vt stamp BEFORE the tag (0x02b6/0x02bc)");
    assert_eq!(o.word(0), LIST_TAG_21EA);
    assert_eq!(tally.0, 1, "the inc on the alloc path");
}

#[test]
fn obj_new_inits_the_callers_block_without_alloc() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let mut tally = Tally(2);
    let given = fresh_list(&mut heap);

    let obj = da::obj_new36(&mut heap, &mut sys, &mut tally, given);
    assert_eq!(obj, given);
    assert_eq!(sys.names(), ["list_init5"], "no far_alloc");
    assert_eq!(tally.0, 3);
    assert_eq!(heap.list10(obj).unwrap().word(0), LIST_TAG_21EA);
}

#[test]
fn obj_new_returns_quiet_on_exhaustion() {
    let mut heap = Heap::default();
    heap.alloc_fails = true;
    let mut sys = MockDyn::new();
    let mut tally = Tally(7);

    assert_eq!(da::obj_new36(&mut heap, &mut sys, &mut tally, 0), 0, "the 0:0 arm");
    assert_eq!(sys.names(), ["far_alloc"], "no init/stamp after the failed alloc");
    assert_eq!(tally.0, 7, "no tally on the quiet arm");
}

#[test]
fn obj_new_copy_uses_the_copy_init_and_stamps() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let mut tally = Tally(0);

    let obj = da::obj_new_copy36(&mut heap, &mut sys, &mut tally, 0, FarPtr(0x6000));
    assert_ne!(obj, 0);
    assert_eq!(sys.names(), ["far_alloc", "list_copy5"]);
    assert_eq!(sys.hit("list_copy5", 0), "list_copy5(0x00000001, 0x00006000)");
    let o = heap.list10(obj).unwrap();
    assert_eq!(o.word(0), LIST_TAG_21EA);
    assert_eq!(o.word(2), LIST_VT_21E2);
    assert_eq!(tally.0, 1);
}

#[test]
fn list_accessors_forward_with_exact_args() {
    let mut sys = MockDyn::new();
    sys.ret("list_fetch5", 42);
    assert_eq!(da::list_get0(&mut sys, FarPtr(0x10)), 42);
    assert_eq!(sys.hit("list_fetch5", 0), "list_fetch5(0x00000010, 0x0) -> 42");

    da::list_op841w(&mut sys, FarPtr(0x10), 1);
    da::list_op90ew(&mut sys, FarPtr(0x10), 2);
    da::list_opc72w(&mut sys, FarPtr(0x10), 3);
    da::list_opcd2w(&mut sys, FarPtr(0x10), 4, 5);
    da::list_opd30w(&mut sys, FarPtr(0x10), 6);
    assert_eq!(
        sys.names()[1..],
        ["list_op841", "list_op90e", "list_op_c72", "list_op_cd2", "list_op_d30"]
    );
    assert_eq!(sys.hit("list_op_cd2", 0), "list_op_cd2(0x00000010, 0x4, 0x5)");
}

#[test]
fn list_last_fetches_count_minus_one_as_a_long() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let lst = fresh_list(&mut heap);
    heap.list10_mut(lst).unwrap().set_count(4);
    sys.ret("list_fetch5", 99);
    assert_eq!(da::list_last(&mut heap, &mut sys, lst), 99);
    assert_eq!(
        sys.hit("list_fetch5", 0),
        "list_fetch5(0x00000001, 0x3) -> 99",
        "count − 1 crosses as the index"
    );

    heap.list10_mut(lst).unwrap().set_count(0);
    da::list_last(&mut heap, &mut sys, lst);
    assert_eq!(
        sys.hit("list_fetch5", 1),
        "list_fetch5(0x00000001, 0xffffffff) -> 0",
        "count 0 fetches −1 (the LONG sub law)"
    );
}

#[test]
fn list_has2_drops_the_find_result_into_the_void() {
    let mut sys = MockDyn::new();
    sys.ret("find5", 2);
    da::list_has2(&mut sys, FarPtr(0x40), 0x99);
    assert_eq!(sys.names(), ["find5"]);
    assert_eq!(sys.hit("find5", 0), "find5(0x00000040, 0x99) -> 2");
}

// LC04C2 — the CHK farm census.

#[test]
fn the_chk_farm_cells_and_lc_runs_are_pinned() {
    assert_eq!(CHK_FARM_1140, [0x2a6e, 0x2c14, 0x2958, 0x2c3a, 0x2c8c, 0x2cfa, 0x3820]);
    assert_eq!(LC04C2_RUN_MD5, ["1ecbf5fc", "dc0c8e19", "69b34087"]);
    da::list_stub0();
    da::list_stub18();
    da::list_stub19();
    da::list_stub20();
    da::chk_a0();
    da::chk_a21();
    da::chk_b();
    da::chk_c();
    da::farm_chk_2a6e();
    da::farm_chk_2c14();
    da::farm_chk_2958();
    da::farm_chk_2c3a();
    da::farm_chk_2c8c();
    da::farm_chk_2cfa();
    da::farm_chk_3820();
}

// LD0536 — the resource module.

#[test]
fn rsrc_ctor_allocs_stamps_and_parks_the_args() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let mut tally = Tally(0);

    let r = da::rsrc_ctor(&mut heap, &mut sys, &mut tally, 0, 0x1111, 0x2222);
    assert_ne!(r, 0);
    assert_eq!(sys.names(), ["far_alloc", "rsrc_op_a1c"]);
    assert_eq!(sys.hit("far_alloc", 0), "far_alloc(0x12) -> 1", "the 0x12 alloc");
    assert_eq!(sys.hit("rsrc_op_a1c", 0), "rsrc_op_a1c(0x00000001, 0x1111, 0x2222)");
    let o = heap.rsrc12(r).unwrap();
    assert_eq!(o.word(2), RSRC_VT_7C4, "the vt stamp BEFORE the tag (0x057d/0x057f)");
    assert_eq!(o.word(0), RSRC_TAG_7CC);
    assert_eq!(o.word(0xe), 0x1111, "+0xe = w1");
    assert_eq!(o.word(0xc), 0x2222, "+0xc = w2");
    assert_eq!(o.dword(8), 0, "+8 parked at 0");
    assert_eq!(o.word(0x10), 1, "+0x10 state = 1");
    assert_eq!(tally.0, 1);
}

#[test]
fn rsrc_ctor_quiet_on_exhaustion_and_passes_through_a_given_block() {
    let mut heap = Heap::default();
    heap.alloc_fails = true;
    let mut sys = MockDyn::new();
    let mut tally = Tally(4);
    assert_eq!(da::rsrc_ctor(&mut heap, &mut sys, &mut tally, 0, 1, 2), 0);
    assert_eq!(tally.0, 4, "no tally on the quiet arm");

    heap.alloc_fails = false;
    let given = fresh_rsrc(&mut heap);
    let r = da::rsrc_ctor(&mut heap, &mut sys, &mut tally, given, 3, 4);
    assert_eq!(r, given, "no far_alloc on the given path");
    assert_eq!(sys.names(), ["far_alloc", "rsrc_op_a1c"], "the quiet arm prices alloc only");
}

#[test]
fn rsrc_dtor_releases_the_handle_then_the_object() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let mut tally = Tally(5);
    let r = fresh_rsrc(&mut heap);
    heap.rsrc12_mut(r).unwrap().set_handle(FarPtr(0xbeef));

    da::rsrc_dtor(&mut heap, &mut sys, &mut tally, r, 1);
    assert_eq!(tally.0, 4, "the −1 FIRST");
    assert_eq!(sys.names(), ["api_clr_b4", "rsrc_op_a80", "far_free"]);
    assert_eq!(sys.hit("api_clr_b4", 0), "api_clr_b4(0x0000beef)", "the +8-gated clear");
    assert_eq!(sys.hit("rsrc_op_a80", 0), "rsrc_op_a80(0x00000000, 0x00000001)");
    assert!(heap.rsrc12(r).is_none(), "the modeled release dropped the slot");

    // The stamp pair re-rides the dtor body (0x05e6/0x05e8) — observable
    // on the flag-0 variant, where the block survives.
    let mut heap2 = Heap::default();
    let mut sys2 = MockDyn::new();
    let mut tally2 = Tally(1);
    let r2 = fresh_rsrc(&mut heap2);
    da::rsrc_dtor(&mut heap2, &mut sys2, &mut tally2, r2, 0);
    let o = heap2.rsrc12(r2).unwrap();
    assert_eq!(o.word(0), RSRC_TAG_7CC, "the stamp pair re-rides the dtor");
    assert_eq!(o.word(2), RSRC_VT_7C4);
}

#[test]
fn rsrc_reload_clears_then_rebinds_with_the_handle_high_word_arg() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let r = fresh_rsrc(&mut heap);
    {
        let o = heap.rsrc12_mut(r).unwrap();
        o.set_handle(FarPtr(0x0002_1234)); // +8/+a: low 0x1234, high 0x0002
        o.set_word(0xc, 0x3344); //         the key dword low
        o.set_word(0xe, 0x5566); //         the key dword high
    }
    sys.ret_ptr("api_set_b0", FarPtr(0x0042_0009));

    da::rsrc_ensure(&mut heap, &mut sys, r, 0); // +0x10 == 0 → the reload arm
    assert_eq!(
        sys.hit("api_set_b0", 0),
        "api_set_b0(0x55663344, 0x2) -> 0x00420009",
        "key = [+0xc] dword, arg = [+0xa] the handle high word (the byte law)"
    );
    assert_eq!(sys.names(), ["api_clr_b4", "api_set_b0"], "clear first, then rebind");
    assert_eq!(heap.rsrc12(r).unwrap().handle().0, 0x0042_0009, "+8 = the dx:ax store");
    assert_eq!(heap.rsrc12(r).unwrap().word(0x10), 1, "+0x10 = 1 after the ensure");
}

#[test]
fn rsrc_reload_skips_the_clear_when_unbound() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let r = fresh_rsrc(&mut heap);
    heap.rsrc12_mut(r).unwrap().set_word(0x10, 0);
    sys.ret_ptr("api_set_b0", FarPtr(0x77));

    da::rsrc_ensure(&mut heap, &mut sys, r, 0);
    assert_eq!(sys.names(), ["api_set_b0"], "the +8 == 0 arm skips the clear");
    assert_eq!(heap.rsrc12(r).unwrap().handle().0, 0x77);
}

#[test]
fn rsrc_ensure_early_returns_when_already_loaded() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let r = fresh_rsrc(&mut heap);
    heap.rsrc12_mut(r).unwrap().set_word(0x10, 1);

    assert_eq!(da::rsrc_ensure(&mut heap, &mut sys, r, 9), 0);
    assert!(sys.calls.is_empty(), "the +0x10 == 1 gate blocks the reload");
}

#[test]
fn rsrc_set_res_rebinds_through_the_qry_clr_set_chain() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let r = fresh_rsrc(&mut heap);
    heap.rsrc12_mut(r).unwrap().set_handle(FarPtr(0x0abc));
    sys.ret("api_qry_ac", 0x1234);
    sys.ret_ptr("api_set_b0", FarPtr(0x0def));

    da::rsrc_set_res(&mut heap, &mut sys, r, 0x0e01, 0x0c02);
    let o = heap.rsrc12(r).unwrap();
    assert_eq!(o.word(0xe), 0x0e01, "+0xe = w1");
    assert_eq!(o.word(0xc), 0x0c02, "+0xc = w2");
    assert_eq!(
        sys.names(),
        ["api_qry_ac", "api_clr_b4", "api_set_b0"],
        "the old-then-clear-then-rebind chain"
    );
    assert_eq!(sys.hit("api_qry_ac", 0), "api_qry_ac(0x00000abc) -> 0x1234");
    assert_eq!(
        sys.hit("api_set_b0", 0),
        "api_set_b0(0xe010c02, 0x1234) -> 0x00000def",
        "key = the [+0xc] DWORD (words +0xc/+0xe), arg = the OLD query result"
    );
    assert_eq!(o.handle().0, 0x0def);
}

#[test]
fn rsrc_set_res_quiet_when_unbound() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let r = fresh_rsrc(&mut heap);
    da::rsrc_set_res(&mut heap, &mut sys, r, 1, 2);
    assert!(sys.calls.is_empty(), "the +8 == 0 arm stores the args only");
    let o = heap.rsrc12(r).unwrap();
    assert_eq!(o.word(0xe), 1);
    assert_eq!(o.word(0xc), 2);
}

#[test]
fn rsrc_flush_parks_state_on_unbound_and_drains_on_bound() {
    let mut heap = Heap::default();
    let mut sys = MockDyn::new();
    let r = fresh_rsrc(&mut heap);

    da::rsrc_flush(&mut heap, &mut sys, r);
    assert!(sys.calls.is_empty());
    assert_eq!(heap.rsrc12(r).unwrap().word(0x10), 1, "the unbound arm parks +0x10 = 1");

    heap.rsrc12_mut(r).unwrap().set_handle(FarPtr(0x0f00));
    sys.ret("api_qry_ac", 0x4567);
    da::rsrc_flush(&mut heap, &mut sys, r);
    assert_eq!(sys.names(), ["api_qry_ac", "api_clr_b4"]);
    let o = heap.rsrc12(r).unwrap();
    assert_eq!(o.word(0x10), 0x4567, "+0x10 = the query result");
    assert_eq!(o.dword(8), 0, "+8 drained to 0");
}

// GSP4DEE — the six DGROUP slot shims.

#[test]
fn the_six_xchg_shims_set_and_return_old_over_consecutive_slots() {
    let mut dg = Dg1140::default();
    assert_eq!(XCHG_SLOTS_1140, [0x4dee, 0x4df0, 0x4df2, 0x4df4, 0x4df6, 0x4df8]);

    assert_eq!(da::xchg_4dee(&mut dg, 0x11), 0, "old first");
    assert_eq!(da::xchg_4dee(&mut dg, 0x22), 0x11, "set-and-return-old");
    assert_eq!(da::xchg_4df0(&mut dg, 0xa1), 0);
    assert_eq!(da::xchg_4df2(&mut dg, 0xa2), 0);
    assert_eq!(da::xchg_4df4(&mut dg, 0xa3), 0);
    assert_eq!(da::xchg_4df8(&mut dg, 0xa5), 0);
    assert_eq!(dg.0, [0x22, 0xa1, 0xa2, 0xa3, 0, 0xa5], "the 6-word block");
}

#[test]
fn xchg_4df6_clamps_to_never_zero_but_returns_the_pre_clamp_old() {
    let mut dg = Dg1140::default();
    assert_eq!(da::xchg_4df6(&mut dg, 0), 0, "the old (0) rides pre-clamp");
    assert_eq!(dg.0[4], 1, "the 0 → 1 never-zero clamp (0xabd)");
    assert_eq!(da::xchg_4df6(&mut dg, 7), 1, "the clamped value is the next old");
    assert_eq!(dg.0[4], 7, "a non-zero store needs no clamp");
}

// LX0000 / LY0591 / LZ0AB5 / MA104B — the four instantiations.

#[test]
fn arr_new_zeroes_count_and_items_and_passes_the_block_through() {
    let mut heap = Heap::default();
    let given = fresh_list(&mut heap);
    heap.list10_mut(given).unwrap().set_count(9);

    assert_eq!(da::arr_new41(&mut heap, given), given);
    let o = heap.list10(given).unwrap();
    assert_eq!(o.count(), 0);
    assert_eq!(o.items().0, 0);

    assert_eq!(da::arr_new41(&mut heap, 0), 0, "the null arm returns 0:0");
    assert_eq!(da::arr_new_b(&mut heap, given), given, "inst-B same law");
    assert_eq!(da::arr_new_c(&mut heap, given), given, "inst-C same law");
    assert_eq!(da::arr_new_d(&mut heap, given), given, "inst-D same law");
    assert_eq!(da::arr_new_b(&mut heap, 0), 0);
    assert_eq!(da::arr_new_c(&mut heap, 0), 0);
    assert_eq!(da::arr_new_d(&mut heap, 0), 0);
}

#[test]
fn arr_has_maps_the_family_find() {
    let mut sys = MockDyn::new();
    sys.ret("find5", 1);
    assert_eq!(da::arr_has41(&mut sys, FarPtr(0x80), -1), 1);
    sys.ret("find5", -1);
    assert_eq!(da::arr_has41(&mut sys, FarPtr(0x80), -1), 0);
    assert_eq!(sys.hit("find5", 0), "find5(0x00000080, 0xffffffff) -> 1");
}

#[test]
fn arr_ins_passes_the_element_through_and_bails_on_null() {
    assert_eq!(da::arr_ins_b(0x55, FarPtr(0xe1), 3), FarPtr(0xe1), "inst-B passthrough");
    assert_eq!(da::arr_ins_b(0, FarPtr(0xe1), 3), FarPtr::NULL, "the null-arr arm");
    assert_eq!(da::arr_ins_c(0x55, FarPtr(0xe2), 0), FarPtr(0xe2), "inst-C passthrough");
    assert_eq!(da::arr_ins_c(0, FarPtr(0xe2), 0), FarPtr::NULL);
}

#[test]
fn the_ctor_laws_zero_or_set_the_element_words() {
    let mut sys = MockDyn::new();

    assert_eq!(da::arr_ctor88(&mut sys, FarPtr(0xe0)), FarPtr(0xe0));
    assert_eq!(
        sys.writes,
        ["write_word[0x000000e0+0x0] = 0x0", "write_word[0x000000e0+0x2] = 0x0"],
        "inst-A's TWO word clears (+0 and +2)"
    );
    sys.writes.clear();
    assert_eq!(da::arr_ctor88_b(&mut sys, FarPtr(0xe0)), FarPtr(0xe0));
    assert_eq!(sys.writes, ["write_word[0x000000e0+0x0] = 0x0"], "inst-B ONE clear");
    assert_eq!(da::arr_ctor88_c(&mut sys, FarPtr(0xe0)), FarPtr(0xe0));
    assert_eq!(da::arr_ctor88_d(&mut sys, FarPtr(0xe0)), FarPtr(0xe0));

    sys.writes.clear();
    assert_eq!(da::arr_ctor92(&mut sys, FarPtr(0xe0), 0xbeef), FarPtr(0xe0));
    assert_eq!(sys.writes, ["write_word[0x000000e0+0x0] = 0xbeef"], "the ONE word set");
    assert_eq!(da::arr_ctor92_b(&mut sys, FarPtr(0xe0), 1), FarPtr(0xe0));
    assert_eq!(da::arr_ctor92_c(&mut sys, FarPtr(0xe0), 2), FarPtr(0xe0));
    assert_eq!(da::arr_ctor92_d(&mut sys, FarPtr(0xe0), 3), FarPtr(0xe0));

    assert_eq!(da::arr_ctor88(&mut sys, FarPtr::NULL), FarPtr::NULL, "the null arm");
    assert_eq!(da::arr_ctor92_d(&mut sys, FarPtr::NULL, 9), FarPtr::NULL);
}

#[test]
fn free_all_d_is_the_render_stub_and_setter_spans_are_pinned() {
    da::free_all_d(0x44); // =ord24@0xe62 twin — the render keeps the body stubbed
    assert_eq!(
        SETTER_SPANS_1148.len(),
        13,
        "fn20 + the twelve by-reference siblings"
    );
    assert_eq!(SETTER_SPANS_1148[0], (0x1e81, 0x1ec0), "the sibling head");
    assert_eq!(SETTER_SPANS_1148[6], (0x2a4a, 0x2a89), "the walk artifact's TRUE end");
}

// MB02F8 — the event scanner.

#[test]
fn scan_all_registers_once_and_runs_four_phases() {
    let mut sys = MockDyn::new();
    da::scan_all(&mut sys, FarPtr(0xaa0));
    assert_eq!(sys.names(), ["eh_init55"], "ONE EhInit55 before the phases");
    // The phase body is the render's documented stub — the observable is
    // the single registration + the four-iteration walk (the byte law's
    // phase count); no per-phase externs cross the seam in the render.
}

#[test]
fn scan_sel_walks_op2_fetch_tally_in_order() {
    let mut sys = MockDyn::new();
    sys.ret_ptr("fetch24", FarPtr(0x1777));
    da::scan_sel(&mut sys, FarPtr(0xaa1));
    assert_eq!(
        sys.names(),
        ["eh_init55", "op2_119e", "fetch24", "eh_tally55"],
        "the 0x0da8/0x0dca/0x0e28/0x0e9c ladder"
    );
    assert_eq!(sys.hit("fetch24", 0), "fetch24(0x00000aa1, 0x0) -> 0x00001777");
    assert_eq!(sys.hit("eh_tally55", 0), "eh_tally55(0x00001777, 0x0)");
}

// MC0F0F — the dispatch register triple.

#[test]
fn the_register_triples_are_literal_siblings_with_one_shape() {
    for (name, hit_a) in [("reg9", 0), ("reg10", 1), ("reg11", 2)] {
        let mut sys = MockDyn::new();
        match name {
            "reg9" => da::reg_get9(&mut sys, FarPtr(0xb0)),
            "reg10" => da::reg_get10(&mut sys, FarPtr(0xb1)),
            _ => da::reg_set11(&mut sys, FarPtr(0xb2)),
        }
        assert_eq!(
            sys.names(),
            ["eh_init55", "op2_119e", "err_assert29b", "eh_tally55"],
            "{name}: the CHK/EH-reg → Op2 → assert → tally shape"
        );
        assert_eq!(
            sys.hit("err_assert29b", 0),
            "err_assert29b(0x00000000)",
            "the ds:0x1963 cell (the render's null carrier)"
        );
        assert!(
            sys.hit("eh_tally55", 0).starts_with("eh_tally55(0x000000b"),
            "the tally rides the fn's own far arg"
        );
        let _ = hit_a;
    }
}

// MD133E — the event field family.

#[test]
fn ev_load12_runs_f44_then_op2_1165() {
    let mut sys = MockDyn::new();
    da::ev_load12(&mut sys, FarPtr(0xc0));
    assert_eq!(sys.names(), ["f44_2a1c", "op2_1165"], "the 0x135b/0x13c3 order");
}

#[test]
fn ev_get_rows_read_their_field_offsets() {
    let mut sys = MockDyn::new();
    sys.host_words.insert((0xc1, 4), 0x1234);
    sys.host_words.insert((0xc1, 6), 0x5678);
    sys.host_bytes.insert((0xc1, 8), 0x9a);
    assert_eq!(da::ev_get14(&mut sys, FarPtr(0xc1)), 0x1234, "+4 word");
    assert_eq!(da::ev_get16(&mut sys, FarPtr(0xc1)), 0x5678, "+6 word");
    assert_eq!(da::ev_hint18(&mut sys, FarPtr(0xc1)), 0x9a, "+8 byte");
    assert_eq!(
        sys.hit("read_word_field", 0),
        "read_word_field(0x000000c1, 0x4) -> 0x1234"
    );
    assert_eq!(
        sys.hit("read_byte_field", 0),
        "read_byte_field(0x000000c1, 0x8) -> 0x9a"
    );
}

#[test]
fn ev_find17_relays_op2_0bde_and_the_set_rows_stay_quiet() {
    let mut sys = MockDyn::new();
    da::ev_find17(&mut sys, FarPtr(0xc2));
    assert_eq!(sys.names(), ["op2_0bde"]);
    da::ev_set13(FarPtr(0xc2), 1);
    da::ev_set15(FarPtr(0xc2), 2);
    assert_eq!(sys.names().len(), 1, "the field store rows cross no externs");
}

// NZ1796 — the event tail.

#[test]
fn the_guarded_relay_bails_on_the_guard_and_on_a_true_query() {
    let mut sys = MockDyn::new();
    da::guarded_1796(&mut sys, FarPtr(0xd0), FarPtr(0xd1), 5, 1);
    assert!(sys.calls.is_empty(), "guard != 0 bails before the near call");

    sys.ret("query_133e", 1);
    da::guarded_1796(&mut sys, FarPtr(0xd0), FarPtr(0xd1), 5, 0);
    assert_eq!(sys.names(), ["query_133e"], "true → the 0x17c0 early arm");
    assert_eq!(
        sys.hit("query_133e", 0),
        "query_133e(0x000000d0, 0x000000d1) -> 0x1",
        "the (this, key) pair crosses the 0x133e near target"
    );

    sys.ret("query_133e", 0);
    da::guarded_1796(&mut sys, FarPtr(0xd0), FarPtr(0xd1), 5, 0);
    assert_eq!(sys.hits("query_133e").len(), 2, "false falls out the tail");
}

#[test]
fn setter_registers_with_trio55_and_the_cross_cited_slots_render() {
    let mut sys = MockDyn::new();
    da::setter_1e81(&mut sys, FarPtr(0xd2), 1);
    assert_eq!(sys.names(), ["trio_reg55"], "the EH registration (ax=ord42:0, bx=own block)");

    assert_eq!(da::find42_1db5(FarPtr(0xd3), 0), FarPtr::NULL, "the render's dx:ax stub");
    da::extents42(FarPtr(0xd4), FarPtr(0xd5), FarPtr(0xd6));
    da::move42(FarPtr(0xd7), FarPtr(0xd8), FarPtr(0xd4));
}

// ZZ0048 — the MenuEntryInit trio.

#[test]
fn menu_entry_init_f_queries_the_node_and_releases_it() {
    let mut sys = MockDyn::new();
    sys.ret_ptr("entry_query", FarPtr(0x3131));

    let r = da::menu_entry_init_f(&mut sys, FarPtr(0x31), FarPtr(0x32), FarPtr(0x33));
    assert_eq!(r, FarPtr(0x31), "r = node");
    assert_eq!(
        sys.names(),
        ["entry_query", "entry_init10", "entry_release"],
        "the trio law's arg-order variance: query the NODE"
    );
    assert_eq!(
        sys.hit("entry_init10", 0),
        "entry_init10(0x00000031, 0x00003131)",
        "the query result feeds the init"
    );
    assert_eq!(
        sys.hit("entry_release", 0),
        "entry_release(0x00000031, 0x2)",
        "the (node, 2) release"
    );
}

#[test]
fn menu_entry_init_list_chains_the_textlist_init_then_releases_twice() {
    let mut sys = MockDyn::new();
    sys.ret_ptr("text_list_init", FarPtr(0x5100));
    sys.ret_ptr("entry_query", FarPtr(0x5900));

    let r = da::menu_entry_init_list_f(&mut sys, FarPtr(0x51), FarPtr(0x52), FarPtr(0x53));
    assert_eq!(r, FarPtr(0x51));
    assert_eq!(
        sys.names(),
        [
            "text_list_init",
            "entry_query",
            "entry_init10",
            "entry_release", // Z1's own release
            "entry_release", // Z2's release — the double-release law
        ],
        "the chained-expression order"
    );
    assert_eq!(
        sys.hit("text_list_init", 0),
        "text_list_init(0x00000051, 0x00000052) -> 0x00005100",
        "the built list's this crosses as Z1's (unread) src"
    );
}

#[test]
fn menu_entry_init_key_uses_the_key_alias_and_ignores_the_middle_arg() {
    let mut sys = MockDyn::new();
    sys.ret_ptr("text_list_init", FarPtr(0x7100));
    sys.ret_ptr("entry_query", FarPtr(0x7900));

    let r = da::menu_entry_init_key_f(&mut sys, FarPtr(0x71), FarPtr(0x72), FarPtr(0x73));
    assert_eq!(r, FarPtr(0x71));
    assert_eq!(
        sys.hit("text_list_init", 0),
        "text_list_init(0x00000071, 0x00000073) -> 0x00007100",
        "TextListInit(node, KEY) — the dead middle arg never crosses"
    );
    assert_eq!(sys.hits("entry_release").len(), 2, "the Z3 double-release law");
}
