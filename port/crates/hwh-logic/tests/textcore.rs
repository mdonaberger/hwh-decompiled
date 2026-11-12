//! TEXT-CORE gates (MAIN16.DLL gid 0x1100 ord 33 — the textlist pane's
//! engine: DynArray core + text cache + text state + clip/scroll) —
//! driven against a mock `TextCoreSys` (the wave-1 seam convention) so
//! every gate asserts the C's observable: the field value, the CALL
//! ORDER, the counter arithmetic.
//!
//! Law anchors: the ctor's null-arm FarAlloc + init + vt stamp + Fill
//! + tally order, the dtor's −1-first + null-skip + relay + flag&1
//!   free, the FindNot −1→0/else-1 pack, the Clear walk's (WORD)(i<<2)
//!   stride + tally ladder + vt slot-0 release + count zero, the Assign
//!   same-ptr skip / LONG cap gate / (WORD)(cap<<2) halloc / dword copy
//!   loop, the Fill 20-store ladder, the label search's 1..=n walk +
//!   +0x40 key arm, the ClipSet guard arms (signed hi<0 / unsigned
//!   r->+4<hi / hi<lo) + the +4=hi−lo store, the ClipGet over-end
//!   unsigned arm, the ScrollSeek equal-arm Move / short / long assert
//!   arms, the SetPos q>count / q==0 guard + low clamp + len re-derivation.
#![allow(dead_code, clippy::too_many_arguments, unused_variables, unused_mut)]

use std::collections::{BTreeMap, VecDeque};

use hwh_logic::actor::FarPtr;
use hwh_logic::dynarray::ListObj;
use hwh_logic::textcore::{
    self as tc, ClipObj, PosObj, TextCoreSys, TextObj, WaveObj, DA_VT, CLIP_VT, DG_22BC,
    DG_22E1, DG_2305, DG_2331, DG_235D, POS_VT, TEXT_VT, TOKEN_WORLD, WAVE_LIST, WAVE_VT,
};
use hwh_logic::textlist::Tally;

// ------------------------------------------------------------------ mock

/// Pop the next scripted value, else the type default.
fn next<T: Default>(q: &mut VecDeque<T>) -> T {
    q.pop_front().unwrap_or_default()
}

fn fp(p: FarPtr) -> String {
    format!("{:#010x}", p.0)
}

#[derive(Default)]
struct MockCore {
    /// The ordered call log — one `name(args)` entry per extern.
    calls: Vec<String>,
    int_fifo: BTreeMap<&'static str, VecDeque<i32>>,
    ptr_fifo: BTreeMap<&'static str, VecDeque<FarPtr>>,
    /// The foreign far-field host (the read/write derefs).
    host_ptrs: BTreeMap<(u32, u16), u32>,
    host_dwords: BTreeMap<(u32, u16), u32>,
    host_words: BTreeMap<(u32, u16), u16>,
    host_bytes: BTreeMap<(u32, u16), u8>,
    writes: Vec<String>,
    /// far_alloc call count (the ctor null arms).
    allocs: Vec<u16>,
    alloc_ok: bool,
    frees: Vec<FarPtr>,
}

impl MockCore {
    fn new() -> Self {
        MockCore {
            alloc_ok: true,
            ..MockCore::default()
        }
    }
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
    fn ret(&mut self, name: &'static str, v: i32) {
        self.int_fifo.entry(name).or_default().push_back(v);
    }
    fn ret_ptr(&mut self, name: &'static str, v: FarPtr) {
        self.ptr_fifo.entry(name).or_default().push_back(v);
    }
    fn set_ptr(&mut self, p: FarPtr, off: u16, v: FarPtr) {
        self.host_ptrs.insert((p.0, off), v.0);
    }
    fn set_dword(&mut self, p: FarPtr, off: u16, v: u32) {
        self.host_dwords.insert((p.0, off), v);
    }
    fn set_word(&mut self, p: FarPtr, off: u16, v: u16) {
        self.host_words.insert((p.0, off), v);
    }
}

impl TextCoreSys for MockCore {
    fn far_alloc(&mut self, cb: u16) -> bool {
        self.allocs.push(cb);
        self.calls.push(format!("far_alloc({cb:#x}) -> {}", self.alloc_ok));
        self.alloc_ok
    }
    fn far_free(&mut self, p: FarPtr) {
        self.frees.push(p);
        self.calls.push(format!("far_free({})", fp(p)));
    }
    fn halloc(&mut self, cb: u16) -> FarPtr {
        let r = next(self.ptr_fifo.entry("halloc").or_default());
        self.calls.push(format!("halloc({cb:#x}) -> {}", fp(r)));
        r
    }
    fn len1p(&mut self, s: FarPtr) -> u16 {
        let r = next(self.int_fifo.entry("len1p").or_default()) as u16;
        self.calls.push(format!("len1p({}) -> {r:#x}", fp(s)));
        r
    }
    fn move1p(&mut self, dst: FarPtr, src: FarPtr) {
        self.calls.push(format!("move1p({}, {})", fp(dst), fp(src)));
    }
    fn cmp_block1(&mut self, d: FarPtr, a: FarPtr, b: FarPtr, n: u16) -> i16 {
        let r = next(self.int_fifo.entry("cmp_block1").or_default()) as i16;
        self.calls.push(format!(
            "cmp_block1(d={}, a={}, b={}, n={n:#x}) -> {r}",
            fp(d),
            fp(a),
            fp(b)
        ));
        r
    }
    fn copy1b(&mut self, dst: FarPtr, src: FarPtr, n: u16) {
        self.calls.push(format!("copy1b({}, {}, n={n:#x})", fp(dst), fp(src)));
    }

    fn op7e8(&mut self, lst: FarPtr, key: FarPtr) {
        self.calls.push(format!("op7e8({}, {})", fp(lst), fp(key)));
    }
    fn find5(&mut self, lst: FarPtr, key: FarPtr) -> i32 {
        let r = next(self.int_fifo.entry("find5").or_default());
        self.calls.push(format!("find5({}, {}) -> {r}", fp(lst), fp(key)));
        r
    }
    fn init5(&mut self, lst: FarPtr) {
        self.calls.push(format!("init5({})", fp(lst)));
    }
    fn initk5(&mut self, lst: FarPtr, key: i32) {
        self.calls.push(format!("initk5({}, {key:#x})", fp(lst)));
    }
    fn op841(&mut self, lst: FarPtr, a: FarPtr) {
        self.calls.push(format!("op841({}, {})", fp(lst), fp(a)));
    }
    fn op90e(&mut self, lst: FarPtr, a: FarPtr) {
        self.calls.push(format!("op90e({}, {})", fp(lst), fp(a)));
    }
    fn remove5(&mut self, lst: FarPtr, idx: i32) {
        self.calls.push(format!("remove5({}, idx={idx:#x})", fp(lst)));
    }
    fn opc72(&mut self, lst: FarPtr, a: FarPtr) {
        self.calls.push(format!("opc72({}, {})", fp(lst), fp(a)));
    }
    fn ins5(&mut self, lst: FarPtr, a: FarPtr, b: FarPtr, c: i32) {
        self.calls
            .push(format!("ins5({}, {}, {}, c={c:#x})", fp(lst), fp(a), fp(b)));
    }
    fn opd30(&mut self, lst: FarPtr, a: FarPtr) {
        self.calls.push(format!("opd30({}, {})", fp(lst), fp(a)));
    }

    fn push_free55(&mut self, ent: FarPtr, flag: u16) -> u16 {
        let r = next(self.int_fifo.entry("push_free55").or_default()) as u16;
        self.calls
            .push(format!("push_free55({}, {flag:#x}) -> {r:#x}", fp(ent)));
        r
    }
    fn vt_slot0_release(&mut self, ent: FarPtr) {
        self.calls.push(format!("vt_slot0_release({})", fp(ent)));
    }

    fn read_ptr_field(&mut self, p: FarPtr, off: u16) -> FarPtr {
        let r = FarPtr(self.host_ptrs.get(&(p.0, off)).copied().unwrap_or_default());
        self.calls.push(format!("read_ptr({}, off={off:#x}) -> {}", fp(p), fp(r)));
        r
    }
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32 {
        let r = *self.host_dwords.get(&(p.0, off)).unwrap_or(&0);
        self.calls.push(format!("read_dword({}, {off:#x}) -> {r:#x}", fp(p)));
        r
    }
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16 {
        let r = *self.host_words.get(&(p.0, off)).unwrap_or(&0);
        self.calls.push(format!("read_word({}, {off:#x}) -> {r:#x}", fp(p)));
        r
    }
    fn write_dword_field(&mut self, p: FarPtr, off: u16, v: u32) {
        self.host_dwords.insert((p.0, off), v);
        self.writes.push(format!("write_dword[{}+{off:#x}] = {v:#x}", fp(p)));
    }
    fn write_ptr_field(&mut self, p: FarPtr, off: u16, v: FarPtr) {
        self.host_ptrs.insert((p.0, off), v.0);
        self.writes.push(format!("write_ptr[{}+{off:#x}] = {}", fp(p), fp(v)));
    }
    fn write_byte_field(&mut self, p: FarPtr, off: u16, v: u8) {
        self.host_bytes.insert((p.0, off), v);
        self.writes.push(format!("write_byte[{}+{off:#x}] = {v:#x}", fp(p)));
    }

    fn sub_init29(&mut self, p: FarPtr) {
        self.calls.push(format!("sub_init29({})", fp(p)));
    }
    fn sub_drop29(&mut self, p: FarPtr, flag: u16) {
        self.calls.push(format!("sub_drop29({}, {flag:#x})", fp(p)));
    }
    fn err_assert29(&mut self, cell: u16) {
        self.calls.push(format!("err_assert29({cell:#x})"));
    }

    fn wave_init7(&mut self, p: FarPtr) {
        self.calls.push(format!("wave_init7({})", fp(p)));
    }
    fn wave_drop7(&mut self, p: FarPtr, flag: u16) {
        self.calls.push(format!("wave_drop7({}, {flag:#x})", fp(p)));
    }
    fn dyn_list_put7(&mut self, lst: FarPtr, op: u16, v: i32, a: u16) {
        self.calls
            .push(format!("dyn_list_put7({}, op={op:#x}, v={v:#x}, a={a:#x})", fp(lst)));
    }
    fn wave_scan7(&mut self, p: FarPtr) -> i32 {
        let r = next(self.int_fifo.entry("wave_scan7").or_default());
        self.calls.push(format!("wave_scan7({}) -> {r:#x}", fp(p)));
        r
    }
    fn wave_count7(&mut self, p: FarPtr) -> u16 {
        let r = next(self.int_fifo.entry("wave_count7").or_default()) as u16;
        self.calls.push(format!("wave_count7({}) -> {r:#x}", fp(p)));
        r
    }
    fn wave_done7(&mut self, p: FarPtr) {
        self.calls.push(format!("wave_done7({})", fp(p)));
    }

    fn entry_adopt34(&mut self, dst: FarPtr, src: FarPtr) {
        self.calls.push(format!("entry_adopt34({}, {})", fp(dst), fp(src)));
    }
    fn release34(&mut self, obj: FarPtr, flag: u16) {
        self.calls.push(format!("release34({}, flag={flag:#x})", fp(obj)));
    }
    fn text_list_init34(&mut self, buf: FarPtr, src: FarPtr) -> FarPtr {
        let r = next(self.ptr_fifo.entry("text_list_init34").or_default());
        self.calls
            .push(format!("text_list_init34({}, {}) -> {}", fp(buf), fp(src), fp(r)));
        r
    }

    fn token_read24(&mut self, w: FarPtr, id: u16, p: FarPtr) {
        self.calls
            .push(format!("token_read24({}, {id:#x}, {})", fp(w), fp(p)));
    }
    fn token_count24(&mut self, w: FarPtr, id: u16, r: FarPtr) -> u16 {
        let v = next(self.int_fifo.entry("token_count24").or_default()) as u16;
        self.calls
            .push(format!("token_count24({}, {id:#x}, {}) -> {v:#x}", fp(w), fp(r)));
        v
    }
    fn token_get24(&mut self, idx: u16) -> FarPtr {
        let r = next(self.ptr_fifo.entry("token_get24").or_default());
        self.calls.push(format!("token_get24(idx={idx:#x}) -> {}", fp(r)));
        r
    }
    fn list_fetch24(&mut self, lst: FarPtr, idx: i32) -> FarPtr {
        let r = next(self.ptr_fifo.entry("list_fetch24").or_default());
        self.calls.push(format!("list_fetch24({}, {idx:#x}) -> {}", fp(lst), fp(r)));
        r
    }

    fn fetch48(&mut self, x: u16, flag: u16) -> i32 {
        let r = next(self.int_fifo.entry("fetch48").or_default());
        self.calls.push(format!("fetch48({x:#x}, {flag:#x}) -> {r:#x}"));
        r
    }

    fn clip_init51(&mut self, p: FarPtr) {
        self.calls.push(format!("clip_init51({})", fp(p)));
    }
    fn clip_drop51(&mut self, p: FarPtr, flag: u16) {
        self.calls.push(format!("clip_drop51({}, {flag:#x})", fp(p)));
    }

    fn api_text_560(&mut self, buf: &mut [u8; 0x100], a: u16, b: u16) {
        for (i, v) in buf.iter_mut().enumerate() {
            *v = (a as usize + b as usize + i) as u8;
        }
        self.calls.push(format!("api_text_560(a={a:#x}, b={b:#x})"));
    }
}

// ---------------------------------------------------------------- helpers

fn da_list(count: i32, cap: i32) -> ListObj {
    let mut o = ListObj::default();
    o.set_count(count);
    o.set_cap(cap);
    o
}

/// A clip object staged with the given range fields.
fn clip_obj(r: u32, lo: i32, hi: i32) -> ClipObj {
    let mut o = ClipObj::default();
    o.set_dword(8, r);
    o.set_dword(0xc, lo as u32);
    o.set_dword(0x10, hi as u32);
    o.set_dword(4, hi.wrapping_sub(lo) as u32);
    o
}

// ---------------------------------------------------------------- gates
// IA0039 — the DynArray core (fns 1-5), twins of dynarray.rs ord36.

#[test]
fn da_release33_counts_first_skips_null_and_frees_on_flag() {
    let mut sys = MockCore::new();
    let mut tally = Tally(5);
    let this = FarPtr(0x33_0100);
    let mut obj = da_list(3, 4);

    tc::da_release33(&mut sys, &mut tally, this, Some(&mut obj), 1);

    assert_eq!(tally.0, 4); //                 0x004e first
    assert_eq!(obj.dword(0), DA_VT); //         vt reset 0x005b
    assert_eq!(
        sys.names(),
        vec!["op7e8", "far_free"] //         0x0069 then 0x007f
    );
    assert_eq!(sys.hits("op7e8")[0], "op7e8(0x00330100, 0x00000000)");
    assert_eq!(sys.frees, vec![this]); //       flag&1 FarFree

    // null arm: the tally still −1, no relay, no stamp.
    let mut sys2 = MockCore::new();
    tc::da_release33(&mut sys2, &mut tally, FarPtr::NULL, None, 0);
    assert_eq!(tally.0, 3);
    assert!(sys2.calls.is_empty());
}

#[test]
fn da_find_not33_maps_find5_hit_and_miss() {
    let mut sys = MockCore::new();
    sys.ret("find5", -1);
    sys.ret("find5", 7);
    let lst = FarPtr(0x33_0200);
    assert_eq!(tc::da_find_not33(&mut sys, lst, 0x1234), 0); // -1 -> 0
    assert_eq!(tc::da_find_not33(&mut sys, lst, 0x1234), 1); // else 1
    assert_eq!(sys.hits("find5")[0], "find5(0x00330200, 0x00001234) -> -1");
}

#[test]
fn da_op3_33_forwards_find5_and_drops_the_result() {
    let mut sys = MockCore::new();
    sys.ret("find5", 42);
    tc::da_op3_33(&mut sys, FarPtr(1), FarPtr(2), FarPtr(3));
    assert_eq!(sys.calls, vec!["find5(0x00000001, 0x00000002) -> 42"]);
}

#[test]
fn da_clear33_walks_items_with_the_word_shift_stride_and_ladders_the_tally() {
    let mut sys = MockCore::new();
    let mut tally = Tally(10);
    // count 3; items block at 0xaa; item ptrs at +0/+4/+8 (non-null).
    let mut lst = da_list(3, 4);
    lst.set_items(FarPtr(0xaa));
    let items = lst.items();
    sys.set_ptr(items, 0, FarPtr(0xe1));
    sys.set_ptr(items, 4, FarPtr(0xe2)); //        (WORD)(1<<2) = 4
    sys.set_ptr(items, 8, FarPtr(0xe3)); //        (WORD)(2<<2) = 8
    sys.ret("push_free55", 2);
    sys.ret("push_free55", 3);
    sys.ret("push_free55", 5);

    tc::da_clear33(&mut sys, &mut tally, &mut lst);

    assert_eq!(lst.count(), 0); //                     count = 0 0x019c
    assert_eq!(tally.0, 20); //                        10+2+3+5 (WORD results)
    let names = sys.names();
    // per item: read_ptr, push_free55, vt_slot0_release — in that order
    assert_eq!(
        names,
        vec![
            "read_ptr", "push_free55", "vt_slot0_release", //
            "read_ptr", "push_free55", "vt_slot0_release", //
            "read_ptr", "push_free55", "vt_slot0_release",
        ]
    );
    assert!(sys.hits("read_ptr")[1].contains("off=0x4")); // the (WORD)(i<<2) stride
    assert!(sys.hits("read_ptr")[2].contains("off=0x8"));
    assert!(sys.hits("vt_slot0_release")[0].contains("0x000000e1"));
}

#[test]
fn da_clear33_skips_null_cells_but_keeps_the_ladder_count() {
    let mut sys = MockCore::new();
    let mut tally = Tally(0);
    let mut lst = da_list(2, 2);
    lst.set_items(FarPtr(0xbb));
    sys.set_ptr(lst.items(), 0, FarPtr(0)); // null — 74 3a skip
    sys.set_ptr(lst.items(), 4, FarPtr(0xe9));
    sys.ret("push_free55", 7);
    tc::da_clear33(&mut sys, &mut tally, &mut lst);
    assert_eq!(lst.count(), 0);
    assert_eq!(tally.0, 7);
    assert_eq!(sys.hits("push_free55").len(), 1);
    assert_eq!(sys.hits("vt_slot0_release").len(), 1);
}

#[test]
fn da_assign33_field_arithmetic_matches_the_ord36_twin_law() {
    // ord33 fn5 vs dynarray.rs ord36 fn5: SAME cap-gate/count/items
    // fields; the copy loop's element stride is each twin's own
    // ((WORD)(i<<2) dwords here, (WORD)(i*2) words in ord36).
    let mut sys = MockCore::new();
    let dstp = FarPtr(0xd1);
    let srcp = FarPtr(0xd2);
    let mut dst = da_list(1, 2);
    dst.set_items(FarPtr(0x1000));
    let mut src = da_list(3, 8);
    src.set_items(FarPtr(0x2000));
    sys.ret_ptr("halloc", FarPtr(0x3000));
    sys.set_ptr(FarPtr(0x2000), 0, FarPtr(0x91));
    sys.set_ptr(FarPtr(0x2000), 4, FarPtr(0x92));
    sys.set_ptr(FarPtr(0x2000), 8, FarPtr(0x93));

    let r = tc::da_assign33(&mut sys, dstp, &mut dst, srcp, &src);

    assert_eq!(r, dstp); //                return dst
    assert_eq!(dst.cap(), 8); //           cap copied 0x01e7
    assert_eq!(dst.count(), 3); //         count copied 0x0228
    assert_eq!(dst.items(), FarPtr(0x3000)); // grown block
    // grow arm: free old, halloc (WORD)(cap<<2) = (8u16)*4 = 32
    assert!(sys.hits("far_free")[0].contains("0x00001000"));
    assert!(sys.hits("halloc")[0].contains("halloc(0x20)"));
    // dword copy at (WORD)(i<<2)
    assert_eq!(sys.writes.len(), 3);
    assert!(sys.writes[0].contains("write_ptr[0x00003000+0x0] = 0x00000091"));
    assert!(sys.writes[1].contains("+0x4]"));
    assert!(sys.writes[2].contains("+0x8]"));

    // same-ptr skip: no externs at all (0f 84 row)
    let mut sys2 = MockCore::new();
    let a = da_list(1, 1);
    let r = {
        let mut am = a.clone();
        tc::da_assign33(&mut sys2, dstp, &mut am, dstp, &a)
    };
    assert_eq!(r, dstp);
    assert!(sys2.calls.is_empty());

    // cap fits: no grow, count + copy only
    let mut sys3 = MockCore::new();
    let mut d2 = da_list(0, 9);
    d2.set_items(FarPtr(0x4000));
    let mut s2 = da_list(1, 4);
    s2.set_items(FarPtr(0x5000));
    sys3.set_ptr(FarPtr(0x5000), 0, FarPtr(0x77));
    tc::da_assign33(&mut sys3, FarPtr(9), &mut d2, FarPtr(8), &s2);
    assert!(!sys3.names().contains(&"far_free"));
    assert!(!sys3.names().contains(&"halloc"));
    assert_eq!(d2.items(), FarPtr(0x4000)); // block kept
}

// IB028E — the ctor pair (fns 6-7).

#[test]
fn da_new33_allocs_inits_stamps_and_counts_on_the_null_path() {
    let mut sys = MockCore::new();
    let mut tally = Tally(0);
    let this = FarPtr(0x33_0001);
    let mut slot: Option<ListObj> = None;
    // given block: no alloc, init + stamp + tally
    let r = tc::da_new33(&mut sys, &mut tally, this, &mut slot);
    assert_eq!(r, this);
    assert!(sys.allocs.is_empty());
    assert_eq!(tally.0, 1);
    let o = slot.as_ref().unwrap();
    assert_eq!(o.dword(0), DA_VT);
    assert_eq!(sys.names(), vec!["init5"]);

    // null path: FarAlloc(0x10) fires; exhaustion quiet null
    let mut sys2 = MockCore::new();
    let r = tc::da_new33(&mut sys2, &mut tally, FarPtr::NULL, &mut None);
    assert_eq!(r, FarPtr::NULL);
    assert_eq!(sys2.allocs, vec![tc::SZ_DA_10]);
    sys2.alloc_ok = false;
    let before = tally.0;
    let r = tc::da_new33(&mut sys2, &mut tally, FarPtr::NULL, &mut None);
    assert_eq!(r, FarPtr::NULL);
    assert_eq!(tally.0, before); // no inc on the exhaustion arm
}

#[test]
fn da_new_k33_passes_the_key_to_initk() {
    let mut sys = MockCore::new();
    let mut tally = Tally(0);
    let this = FarPtr(0x33_0002);
    let mut slot: Option<ListObj> = None;
    let r = tc::da_new_k33(&mut sys, &mut tally, this, 0xbeef, &mut slot);
    assert_eq!(r, this);
    assert_eq!(tally.0, 1);
    assert_eq!(slot.as_ref().unwrap().dword(0), DA_VT);
    assert_eq!(sys.names(), vec!["initk5"]);
    assert!(sys.hits("initk5")[0].contains("0xbeef"));

    // alloc exhaustion: quiet null
    let mut sys2 = MockCore::new();
    sys2.alloc_ok = false;
    let r = tc::da_new_k33(&mut sys2, &mut tally, FarPtr::NULL, 1, &mut None);
    assert_eq!(r, FarPtr::NULL);
    assert_eq!(tally.0, 1); // no inc on the exhaustion arm
}

// IC0342 — the op forwarders (fns 8-15).

#[test]
fn da_forwarders_pass_exact_args_in_order() {
    let mut sys = MockCore::new();
    let lst = FarPtr(0x11);
    tc::da_op8_33(&mut sys, lst, FarPtr(0xa), FarPtr(0xb));
    tc::da_op9_33(&mut sys, lst, FarPtr(0xa), FarPtr(0xb));
    tc::da_pop33(&mut sys, lst);
    tc::da_pop_last33(&mut sys, lst, 5); //       count−1 = 4
    tc::da_op12_33(&mut sys, lst, FarPtr(0xa), FarPtr(0xb));
    tc::da_ins13_33(&mut sys, lst, FarPtr(0xa), FarPtr(0xb), 0x30);
    tc::da_op14_33(&mut sys, lst, FarPtr(0xa), FarPtr(0xb));
    sys.ret("find5", 9);
    let r = tc::da_find15_33(&mut sys, lst, 0x77);
    assert_eq!(r, 9);
    assert_eq!(
        sys.names(),
        vec![
            "op841", "op90e", "remove5", "remove5", "opc72", "ins5", "opd30", "find5"
        ]
    );
    assert!(sys.hits("remove5")[0].contains("idx=0x0"));
    assert!(sys.hits("remove5")[1].contains("idx=0x4")); // 5−1
    assert!(sys.hits("ins5")[0].contains("0x30"));
}

// ID049E + IE055D — the text-cache pair + the state reset (fns 16-18).

#[test]
fn text_new33_allocs_inits_stamps_fills_and_counts() {
    let mut sys = MockCore::new();
    let mut tally = Tally(2);
    let this = FarPtr(0x33_0010);
    let mut slot: Option<TextObj> = None;
    let r = tc::text_new33(&mut sys, &mut tally, this, &mut slot);
    assert_eq!(r, this);
    assert_eq!(sys.allocs, Vec::<u16>::new()); // given block: no alloc
    assert_eq!(tally.0, 3);
    let o = slot.as_ref().unwrap();
    assert_eq!(o.dword(0), TEXT_VT);
    // fn18 rode inside: the fill ladder landed (spot-check the bytes)
    assert_eq!(o.byte(0x0c), 1);
    assert_eq!(o.byte(0x2a), 1);
    assert_eq!(o.dword(0x08), 0);
    assert_eq!(
        sys.names(),
        vec!["sub_init29"] // then fill is intra-module, no extern
    );

    // null path: FarAlloc(0x36) fires; exhaustion quiet
    let mut sys2 = MockCore::new();
    tc::text_new33(&mut sys2, &mut tally, FarPtr::NULL, &mut None);
    assert_eq!(sys2.allocs, vec![tc::SZ_TEXT_36]);
    sys2.alloc_ok = false;
    let r = tc::text_new33(&mut sys2, &mut tally, FarPtr::NULL, &mut None);
    assert_eq!(r, FarPtr::NULL);
    assert_eq!(tally.0, 4); // only the first null path counted
}

#[test]
fn text_free33_counts_first_relays_then_frees_on_flag() {
    let mut sys = MockCore::new();
    let mut tally = Tally(1);
    let this = FarPtr(0x33_0011);
    let mut obj = TextObj::default();
    tc::text_free33(&mut sys, &mut tally, this, Some(&mut obj), 1);
    assert_eq!(tally.0, 0);
    assert_eq!(obj.dword(0), TEXT_VT);
    assert_eq!(sys.names(), vec!["sub_drop29", "far_free"]);
    // null: tally only
    tc::text_free33(&mut sys, &mut tally, FarPtr::NULL, None, 1);
    assert_eq!(tally.0, -1);
    assert_eq!(sys.names().len(), 2);
}

#[test]
fn text_fill33_lays_the_full_twenty_store_ladder() {
    let mut o = TextObj::default();
    // dirty the fields first so the stores are observable
    for off in [0x04u16, 0x08, 0x0e, 0x12, 0x18, 0x1c, 0x22, 0x26, 0x2c, 0x30] {
        o.set_dword(off, 0xffff_ffff);
    }
    for off in [0x0cu16, 0x0d, 0x16, 0x17, 0x20, 0x21, 0x2a, 0x2b, 0x34, 0x35] {
        o.set_byte(off, 0xee);
    }
    tc::text_fill33(&mut o);
    // dwords zeroed
    for off in [0x04u16, 0x08, 0x0e, 0x12, 0x18, 0x1c, 0x22, 0x26, 0x2c, 0x30] {
        assert_eq!(o.dword(off), 0, "dword at {off:#x}");
    }
    // bytes: 1 at the group heads, 0 at the followers
    for off in [0x0cu16, 0x16, 0x20, 0x2a, 0x34] {
        assert_eq!(o.byte(off), 1, "byte 1 at {off:#x}");
    }
    for off in [0x0du16, 0x17, 0x21, 0x2b, 0x35] {
        assert_eq!(o.byte(off), 0, "byte 0 at {off:#x}");
    }
}

// IF08EE — the wave trio (fns 22-24).

#[test]
fn wave_new33_inits_the_two_embedded_textlists() {
    let mut sys = MockCore::new();
    let mut tally = Tally(0);
    let this = FarPtr(0x33_0020);
    sys.ret_ptr("text_list_init34", FarPtr(0x111));
    sys.ret_ptr("text_list_init34", FarPtr(0x222));
    let mut slot: Option<WaveObj> = None;
    let r = tc::wave_new33(&mut sys, &mut tally, this, &mut slot);
    assert_eq!(r, this);
    assert_eq!(tally.0, 1);
    let o = slot.as_ref().unwrap();
    assert_eq!(o.dword(0), WAVE_VT);
    assert_eq!(o.dword(0x1e), 0x111);
    assert_eq!(o.dword(0x2e), 0x222);
    let tl = sys.hits("text_list_init34");
    assert!(tl[0].contains("0x0033003e")); // this+0x1e
    assert!(tl[1].contains("0x0033004e")); // this+0x2e
    assert!(tl[0].contains("0x00000000")); // src 0
    assert_eq!(sys.names()[0], "wave_init7");
}

#[test]
fn wave_free33_releases_the_sublists_in_reverse_then_drops() {
    let mut sys = MockCore::new();
    let mut tally = Tally(1);
    let this = FarPtr(0x33_0021);
    let mut obj = WaveObj::default();
    tc::wave_free33(&mut sys, &mut tally, this, Some(&mut obj), 1);
    assert_eq!(tally.0, 0);
    assert_eq!(
        sys.names(),
        vec!["release34", "release34", "wave_drop7", "far_free"]
    );
    assert!(sys.hits("release34")[0].contains("0x0033004f")); // +0x2e first
    assert!(sys.hits("release34")[1].contains("0x0033003f")); // +0x1e second
    assert!(sys.hits("release34")[0].contains("flag=0x2"));
}

#[test]
fn wave_load33_runs_the_scan_adopt_chain_and_counts_twice() {
    let mut sys = MockCore::new();
    let this = FarPtr(0x33_0022);
    let mut o = WaveObj::default();
    sys.ret("wave_scan7", 0x51);
    sys.ret("wave_scan7", 0x52);
    sys.ret("wave_scan7", 0x53);
    sys.ret("wave_count7", 6);
    sys.ret("wave_count7", 6);
    tc::wave_load33(&mut sys, this, &mut o, 0x999, 0x42);
    assert_eq!(o.word(8), 0x42); //                  +8 = a
    assert_eq!(o.word(0x3e), 6); //                   +0x3e count
    assert_eq!(o.word(0x40), 6); //                   +0x40 count (2nd call)
    assert_eq!(
        sys.names(),
        vec![
            "dyn_list_put7", "wave_scan7", "entry_adopt34", "wave_scan7", "entry_adopt34",
            "wave_scan7", "entry_adopt34", "wave_count7", "wave_count7", "wave_done7",
        ]
    );
    let ad = sys.hits("entry_adopt34");
    assert!(ad[0].contains("0x00330030")); // this+0x0e
    assert!(ad[1].contains("0x00330040")); // this+0x1e
    assert!(ad[2].contains("0x00330050")); // this+0x2e
    assert!(sys.hits("dyn_list_put7")[0].contains("op=0x0, v=0x999, a=0x42"));
}

// IG0AC5 — stub / null / token pair (fns 25-28).

#[test]
fn wave_null33_is_the_masked_segment_and_stub25_is_quiet() {
    assert_eq!(tc::wave_null33(), FarPtr(0xffff_ffff));
    tc::chk_stub25();
}

#[test]
fn token_free33_reads_token_world_id5() {
    let mut sys = MockCore::new();
    tc::token_free33(&mut sys, FarPtr(0x1234));
    assert_eq!(sys.calls, vec![format!("token_read24({}, 0x5, 0x00001234)", fp(TOKEN_WORLD))]);
}

#[test]
fn token_sum33_walks_the_wave_list_and_sums_wrapping() {
    let mut sys = MockCore::new();
    sys.set_dword(WAVE_LIST, 4, 3); //            [0x507c]->+4 = 3
    sys.ret_ptr("list_fetch24", FarPtr(0x700));
    sys.ret_ptr("list_fetch24", FarPtr(0x701));
    sys.ret_ptr("list_fetch24", FarPtr(0x702));
    sys.set_ptr(FarPtr(0x700), 0, FarPtr(0x1000)); // rec->+0 pairs
    sys.set_ptr(FarPtr(0x701), 0, FarPtr(0x1001));
    sys.set_ptr(FarPtr(0x702), 0, FarPtr(0x1002));
    sys.ret("token_count24", 0xff00);
    sys.ret("token_count24", 0x0100); // wraps with the first: 0xff00+0x100 = 0
    sys.ret("token_count24", 5);
    let r = tc::token_sum33(&mut sys);
    assert_eq!(r, 5); // 0xff00 + 0x0100 wraps to 0, +5
    assert_eq!(sys.hits("list_fetch24").len(), 3);
    assert!(sys.hits("token_count24")[0].contains("0x00001000"));
    assert!(sys.hits("token_count24")[0].starts_with(&format!("token_count24({}, 0x5", fp(TOKEN_WORLD))));
}

// IH0B98 — getters + label search (fns 29-32).

#[test]
fn the_getter_trio_returns_the_fixed_offsets() {
    let p = FarPtr(0x1000);
    assert_eq!(tc::list_a33(p), FarPtr(0x100e));
    assert_eq!(tc::list_b33(p), FarPtr(0x101e));
    assert_eq!(tc::list_c33(p), FarPtr(0x102e));
}

#[test]
fn wave_find33_walks_1_to_n_and_returns_the_hit_word() {
    let mut sys = MockCore::new();
    // token_sum is intra-module: it rides list_fetch24/token_count24.
    sys.set_dword(WAVE_LIST, 4, 2);
    sys.ret_ptr("list_fetch24", FarPtr(0x800));
    sys.ret_ptr("list_fetch24", FarPtr(0x801));
    sys.set_ptr(FarPtr(0x800), 0, FarPtr(0x2000));
    sys.set_ptr(FarPtr(0x801), 0, FarPtr(0x2001));
    sys.ret("token_count24", 1);
    sys.ret("token_count24", 1); // n = 2
    // records for the search walk: rec1 key != id, rec2 key == id
    sys.ret_ptr("token_get24", FarPtr(0x2000));
    sys.ret_ptr("token_get24", FarPtr(0x2001));
    sys.set_word(FarPtr(0x2000), 0x40, 0x111); // miss
    sys.set_word(FarPtr(0x2001), 0x40, 0x222); // hit
    sys.set_word(FarPtr(0x2000), 8, 0xaaaa);
    sys.set_word(FarPtr(0x2001), 8, 0x1234); // di = rec->+8
    let r = tc::wave_find33(&mut sys, FarPtr(0x9), 0x222);
    assert_eq!(r, 0x1234);
    let tg = sys.hits("token_get24");
    assert!(tg[0].contains("idx=0x1"));
    assert!(tg[1].contains("idx=0x2")); // loop stopped at the hit
    assert_eq!(tg.len(), 2);
}

#[test]
fn wave_find33_returns_zero_on_a_full_miss() {
    let mut sys = MockCore::new();
    sys.set_dword(WAVE_LIST, 4, 1);
    sys.ret_ptr("list_fetch24", FarPtr(0x800));
    sys.set_ptr(FarPtr(0x800), 0, FarPtr(0x2000));
    sys.ret("token_count24", 1); // n = 1
    sys.ret_ptr("token_get24", FarPtr(0x2000));
    sys.set_word(FarPtr(0x2000), 0x40, 0x999); // no match
    sys.set_word(FarPtr(0x2000), 8, 0x55);
    assert_eq!(tc::wave_find33(&mut sys, FarPtr(0x9), 0x222), 0);
}

// IK0EBC — the position record trio (fns 36-38).

#[test]
fn pos_new33_seeds_ffff_and_zero() {
    let mut sys = MockCore::new();
    let mut tally = Tally(0);
    let this = FarPtr(0x33_0030);
    let mut slot: Option<PosObj> = None;
    let r = tc::pos_new33(&mut sys, &mut tally, this, &mut slot);
    assert_eq!(r, this);
    assert_eq!(tally.0, 1);
    let o = slot.as_ref().unwrap();
    assert_eq!(o.dword(0), POS_VT);
    assert_eq!(o.word(4), 0xffff); //                 0x0f04
    assert_eq!(o.dword(6), 0); //                     0x0f0d
    assert_eq!(sys.names(), vec!["sub_init29"]);
}

#[test]
fn pos_free33_mirrors_the_text_dtor_shape() {
    let mut sys = MockCore::new();
    let mut tally = Tally(1);
    let this = FarPtr(0x33_0031);
    let mut obj = PosObj::default();
    tc::pos_free33(&mut sys, &mut tally, this, Some(&mut obj), 0);
    assert_eq!(tally.0, 0);
    assert_eq!(obj.dword(0), POS_VT);
    assert_eq!(sys.names(), vec!["sub_drop29"]); // no free on flag 0
    tc::pos_free33(&mut sys, &mut tally, this, Some(&mut obj), 1);
    assert_eq!(sys.names(), vec!["sub_drop29", "sub_drop29", "far_free"]);
}

#[test]
fn pos_load33_stores_x_and_the_fetch48_result() {
    let mut sys = MockCore::new();
    let mut tally = Tally(0);
    let this = FarPtr(0x33_0032);
    sys.ret("fetch48", -99);
    let mut slot: Option<PosObj> = None;
    let r = tc::pos_load33(&mut sys, &mut tally, this, 0x77, &mut slot);
    assert_eq!(r, this);
    assert_eq!(tally.0, 1);
    let o = slot.as_ref().unwrap();
    assert_eq!(o.word(4), 0x77); //                  0x0fca
    assert_eq!(o.dword(6), (-99i32) as u32); //      0x0fe5
    assert!(sys.hits("fetch48")[0].contains("fetch48(0x77, 0x0)"));
}

// IL12A8 + IM136B — the range-set clip + dtor/query (fns 42-44).

#[test]
fn clip_set33_guard_arms_assert_without_stores() {
    // hi < 0 (signed jl)
    let mut sys = MockCore::new();
    let mut tally = Tally(0);
    let this = FarPtr(0x33_0040);
    let r = FarPtr(0x5000);
    sys.set_dword(r, 4, 100);
    let mut slot: Option<ClipObj> = None;
    let p = tc::clip_set33(&mut sys, &mut tally, this, &mut slot, r, 5, -1);
    assert_eq!(p, this);
    assert_eq!(sys.names(), vec!["clip_init51", "err_assert29"]); // hi<0 short-circuits the ||
    assert!(sys.hits("err_assert29")[0].contains(&format!("{DG_22BC:#x}")));
    assert_eq!(tally.0, 0); // no inc on the guard arm
    let o = slot.as_ref().unwrap();
    assert_eq!(o.dword(8), 0); // no store happened

    // r->+4 < hi (unsigned jb)
    let mut sys2 = MockCore::new();
    let mut slot2: Option<ClipObj> = None;
    tc::clip_set33(&mut sys2, &mut tally, this, &mut slot2, r, 0, 1000);
    assert_eq!(sys2.names(), vec!["clip_init51", "read_dword", "err_assert29"]);

    // hi < lo (jge-fail)
    let mut sys3 = MockCore::new();
    let mut slot3: Option<ClipObj> = None;
    sys3.set_dword(r, 4, 0xffff_ffff); // r->+4 huge so the jb arm passes
    tc::clip_set33(&mut sys3, &mut tally, this, &mut slot3, r, 10, 5);
    assert_eq!(sys3.names(), vec!["clip_init51", "read_dword", "err_assert29"]);
}

#[test]
fn clip_set33_stores_the_range_and_computes_len() {
    let mut sys = MockCore::new();
    let mut tally = Tally(0);
    let this = FarPtr(0x33_0041);
    let r = FarPtr(0x5000);
    sys.set_dword(r, 4, 50);
    let mut slot: Option<ClipObj> = None;
    let p = tc::clip_set33(&mut sys, &mut tally, this, &mut slot, r, 10, 30);
    assert_eq!(p, this);
    assert_eq!(tally.0, 1);
    let o = slot.as_ref().unwrap();
    assert_eq!(o.dword(0), CLIP_VT);
    assert_eq!(o.dword(8), r.0); //       +8 = r
    assert_eq!(o.dword(0xc), 10); //      +0xc = lo
    assert_eq!(o.dword(0x10), 30); //     +0x10 = hi
    assert_eq!(o.dword(4), 20); //        +4 = hi−lo
    assert_eq!(sys.names(), vec!["clip_init51", "read_dword"]);
}

#[test]
fn clip_free33_relays_clip_drop_then_frees_on_flag() {
    let mut sys = MockCore::new();
    let mut tally = Tally(1);
    let this = FarPtr(0x33_0042);
    let mut obj = ClipObj::default();
    tc::clip_free33(&mut sys, &mut tally, this, Some(&mut obj), 1);
    assert_eq!(tally.0, 0);
    assert_eq!(obj.dword(0), CLIP_VT);
    assert_eq!(sys.names(), vec!["clip_drop51", "far_free"]);
}

#[test]
fn clip_get33_returns_lo_plus_off_and_asserts_over_the_end_unsigned() {
    let mut sys = MockCore::new();
    let o = clip_obj(0x5000, 10, 30);
    // in range: q = 10 + 5 = 15 <= 30 -> 15
    assert_eq!(tc::clip_get33(&mut sys, &o, 5), 15);
    assert!(sys.calls.is_empty());
    // boundary: q = 10 + 20 = 30, not over (30 < 30 false) -> 30
    assert_eq!(tc::clip_get33(&mut sys, &o, 20), 30);
    // over: q = 31 > 30 (unsigned ja) -> assert DG_22E1 + return 0
    assert_eq!(tc::clip_get33(&mut sys, &o, 21), 0);
    assert_eq!(sys.calls.len(), 1);
    assert!(sys.hits("err_assert29")[0].contains(&format!("{DG_22E1:#x}")));
}

// IN1424 — text query + scroll seek (fns 45-46).

#[test]
fn text_query33_fills_the_256b_buf_via_the_560_slot_then_key_tests() {
    let mut sys = MockCore::new();
    let this = FarPtr(0x33_0050);
    sys.set_dword(this, 4, 3);
    tc::text_query33(&mut sys, this, 0x11, 0x22);
    assert_eq!(sys.names(), vec!["api_text_560", "read_dword"]);
    assert!(sys.hits("api_text_560")[0].contains("a=0x11, b=0x22"));
}

#[test]
fn scroll_seek33_equal_arm_moves_and_the_inequality_arms_assert() {
    // stage this: +8 = lst far, +4 = count 5, +0xc = 2 word
    let this = FarPtr(0x33_0051);
    let lst = FarPtr(0x6000);
    // equal arm: n == 5 -> move1p(pos, base)
    let mut sys = MockCore::new();
    sys.set_ptr(this, 8, lst);
    sys.set_dword(this, 4, 5);
    sys.set_word(this, 0xc, 2);
    sys.set_word(lst, 0xa, 0x21); // seg
    sys.set_word(lst, 8, 0x100); // off base
    sys.ret("len1p", 5);
    let pos = FarPtr(0x7000);
    tc::scroll_seek33(&mut sys, this, pos);
    assert!(sys.names().contains(&"move1p"));
    let mv = sys.hits("move1p")[0];
    assert!(mv.contains("0x00007000")); // dst pos
    assert!(mv.contains("0x00210102")); // base = 0x21:(0x100+2)
    assert!(!sys.names().contains(&"err_assert29"));

    // short arm: n = 3 < 5 -> DG_2305
    let mut sys2 = MockCore::new();
    sys2.set_ptr(this, 8, lst);
    sys2.set_dword(this, 4, 5);
    sys2.set_word(this, 0xc, 2);
    sys2.set_word(lst, 0xa, 0x21);
    sys2.set_word(lst, 8, 0x100);
    sys2.ret("len1p", 3);
    tc::scroll_seek33(&mut sys2, this, pos);
    assert!(!sys2.names().contains(&"move1p"));
    assert!(sys2.hits("err_assert29")[0].contains(&format!("{DG_2305:#x}")));

    // long arm: n = 9 > 5 -> DG_2331
    let mut sys3 = MockCore::new();
    sys3.set_ptr(this, 8, lst);
    sys3.set_dword(this, 4, 5);
    sys3.set_word(this, 0xc, 2);
    sys3.set_word(lst, 0xa, 0x21);
    sys3.set_word(lst, 8, 0x100);
    sys3.ret("len1p", 9);
    tc::scroll_seek33(&mut sys3, this, pos);
    assert!(sys3.hits("err_assert29")[0].contains(&format!("{DG_2331:#x}")));
}

// IO1515 / IP15BF / IQ16AF — match + comparators + forwarders (fns 47-55).

#[test]
fn match_eq33_maps_cmp_nonzero_to_one() {
    let this = FarPtr(0x33_0060);
    let lst = FarPtr(0x6100);
    let mut sys = MockCore::new();
    sys.set_ptr(this, 8, lst);
    sys.set_word(this, 4, 7);
    sys.set_word(this, 0xc, 1);
    sys.set_word(lst, 0xa, 0x21);
    sys.set_word(lst, 8, 0x200);
    sys.ret("cmp_block1", 0);
    assert_eq!(tc::match_eq33(&mut sys, this, FarPtr(0x1), FarPtr(0x2)), 0);
    let mut sys2 = MockCore::new();
    sys2.set_ptr(this, 8, lst);
    sys2.set_word(this, 4, 7);
    sys2.set_word(this, 0xc, 1);
    sys2.set_word(lst, 0xa, 0x21);
    sys2.set_word(lst, 8, 0x200);
    sys2.ret("cmp_block1", -3);
    assert_eq!(tc::match_eq33(&mut sys2, this, FarPtr(0x1), FarPtr(0x2)), 1);
    // the d ptr: 0x21:(0x200+1) = 0x00210201, n = 7
    assert!(sys2.hits("cmp_block1")[0].contains("0x00210201"));
    assert!(sys2.hits("cmp_block1")[0].contains("n=0x7"));
}

#[test]
fn the_comparator_trio_tests_the_signed_cmp_result() {
    let this = FarPtr(0x33_0061);
    let lst = FarPtr(0x6200);
    let stage = |sys: &mut MockCore| {
        sys.set_ptr(this, 8, lst);
        sys.set_word(this, 4, 4);
        sys.set_word(this, 0xc, 0);
        sys.set_word(lst, 0xa, 0x21);
        sys.set_word(lst, 8, 0x300);
    };
    let mk = |v: i32| {
        let mut s = MockCore::new();
        stage(&mut s);
        s.ret("cmp_block1", v);
        s
    };
    // Lt: <0 -> 1
    assert_eq!(tc::match_lt33(&mut mk(-1), this, FarPtr(1), FarPtr(2)), 1);
    assert_eq!(tc::match_lt33(&mut mk(0), this, FarPtr(1), FarPtr(2)), 0);
    // Le: <=0 -> 1
    assert_eq!(tc::match_le33(&mut mk(0), this, FarPtr(1), FarPtr(2)), 1);
    assert_eq!(tc::match_le33(&mut mk(1), this, FarPtr(1), FarPtr(2)), 0);
    // Gt: >0 -> 1
    assert_eq!(tc::match_gt33(&mut mk(1), this, FarPtr(1), FarPtr(2)), 1);
    assert_eq!(tc::match_gt33(&mut mk(0), this, FarPtr(1), FarPtr(2)), 0);
}

#[test]
fn the_fwd_trio_routes_to_its_comparator_with_null_t() {
    let this = FarPtr(0x33_0062);
    let lst = FarPtr(0x6300);
    let mut sys = MockCore::new();
    sys.set_ptr(this, 8, lst);
    sys.set_word(this, 4, 4);
    sys.set_word(this, 0xc, 0);
    sys.set_word(lst, 0xa, 0x21);
    sys.set_word(lst, 8, 0x400);
    sys.ret("cmp_block1", -1);
    sys.ret("cmp_block1", 0);
    sys.ret("cmp_block1", 2);
    assert_eq!(tc::lt_fwd33(&mut sys, this, FarPtr(0x9)), 1);
    assert_eq!(tc::le_fwd33(&mut sys, this, FarPtr(0x9)), 1);
    assert_eq!(tc::gt_fwd33(&mut sys, this, FarPtr(0x9)), 1);
    for c in sys.hits("cmp_block1") {
        assert!(c.contains("0x00000000")); // t = 0:0 in the forwarder frame
    }
    // seek_fwd routes to scroll_seek
    let mut sys2 = MockCore::new();
    sys2.set_ptr(this, 8, lst);
    sys2.set_dword(this, 4, 2);
    sys2.set_word(this, 0xc, 0);
    sys2.set_word(lst, 0xa, 0x21);
    sys2.set_word(lst, 8, 0x400);
    sys2.ret("len1p", 2);
    tc::seek_fwd33(&mut sys2, this, FarPtr(0x8000));
    assert!(sys2.names().contains(&"move1p"));
    // match_fwd routes to match_eq with t = 0:0
    let mut sys3 = MockCore::new();
    sys3.set_ptr(this, 8, lst);
    sys3.set_word(this, 4, 4);
    sys3.set_word(this, 0xc, 0);
    sys3.set_word(lst, 0xa, 0x21);
    sys3.set_word(lst, 8, 0x400);
    sys3.ret("cmp_block1", 1);
    assert_eq!(tc::match_fwd33(&mut sys3, this, FarPtr(0x9)), 1);
    assert!(sys3.hits("cmp_block1")[0].contains("0x00000000"));
}

// IR1736 — the six field comparators (fns 56-61).

#[test]
fn the_field_comparator_family_tests_the_plus4_dwords() {
    let a = FarPtr(0x33_0070);
    let b = FarPtr(0x33_0071);
    let mut sys = MockCore::new();
    sys.set_dword(a, 4, 10);
    sys.set_dword(b, 4, 20);
    assert_eq!(tc::cmp_eq33(&mut sys, a, b), 1); // 10 != 20
    assert_eq!(tc::cmp_lt33(&mut sys, a, b), 1); // 10 < 20
    assert_eq!(tc::cmp_lt2_33(&mut sys, a, b), 1);
    assert_eq!(tc::cmp_gt33(&mut sys, a, b), 0); // 10 > 20 false
    assert_eq!(tc::cmp_gt2_33(&mut sys, a, b), 0);
    assert_eq!(tc::cmp_ne33(&mut sys, a, b), 0); // b000 arm
    let mut sys2 = MockCore::new();
    sys2.set_dword(a, 4, 20);
    sys2.set_dword(b, 4, 20);
    assert_eq!(tc::cmp_eq33(&mut sys2, a, b), 0);
    assert_eq!(tc::cmp_lt33(&mut sys2, a, b), 0); // >= skip
    assert_eq!(tc::cmp_gt33(&mut sys2, a, b), 0); // <= skip
    assert_eq!(tc::cmp_ne33(&mut sys2, a, b), 0); // untouched-al substitute
}

// IS19F4 / IT1A6D / IU1B5D — copier + oracle + scroll setter (fns 62-70).

#[test]
fn range_copy33_sweeps_the_three_dwords() {
    let dst = FarPtr(0x33_0080);
    let src = FarPtr(0x33_0081);
    let mut sys = MockCore::new();
    sys.set_dword(src, 8, 1);
    sys.set_dword(src, 0xc, 2);
    sys.set_dword(src, 0x10, 3);
    let r = tc::range_copy33(&mut sys, dst, src);
    assert_eq!(r, dst);
    assert_eq!(sys.writes.len(), 3);
    assert!(sys.writes[0].contains("+0x8] = 0x1"));
    assert!(sys.writes[1].contains("+0xc] = 0x2"));
    assert!(sys.writes[2].contains("+0x10] = 0x3"));
}

#[test]
fn or_ahead33_is_the_not_before_oracle() {
    let this = FarPtr(0x33_0082);
    let lst = FarPtr(0x6400);
    let mut sys = MockCore::new();
    sys.set_ptr(this, 8, lst);
    sys.set_word(this, 4, 4);
    sys.set_word(this, 0xc, 0);
    sys.set_word(lst, 0xa, 0x21);
    sys.set_word(lst, 8, 0x500);
    sys.ret("cmp_block1", 0); // >= 0 -> 1
    assert_eq!(tc::or_ahead33(&mut sys, this, FarPtr(0x1)), 1);
    let mut sys2 = MockCore::new();
    sys2.set_ptr(this, 8, lst);
    sys2.set_word(this, 4, 4);
    sys2.set_word(this, 0xc, 0);
    sys2.set_word(lst, 0xa, 0x21);
    sys2.set_word(lst, 8, 0x500);
    sys2.ret("cmp_block1", -5); // < 0 -> 0
    assert_eq!(tc::or_ahead33(&mut sys2, this, FarPtr(0x1)), 0);
    // fn63 far forwarder routes the same way
    let mut sys3 = MockCore::new();
    sys3.set_ptr(this, 8, lst);
    sys3.set_word(this, 4, 4);
    sys3.set_word(this, 0xc, 0);
    sys3.set_word(lst, 0xa, 0x21);
    sys3.set_word(lst, 8, 0x500);
    sys3.ret("cmp_block1", 3);
    assert_eq!(tc::or_ahead_fwd33(&mut sys3, this, FarPtr(0x1)), 1);
}

#[test]
fn set_pos33_guards_then_clamps_and_rederives_the_len() {
    let this = FarPtr(0x33_0090);
    let lst = FarPtr(0x6500);
    // guard arm: q = pos + d > count
    let mut sys = MockCore::new();
    sys.set_ptr(this, 8, lst);
    sys.set_dword(this, 0x10, 8);
    sys.set_dword(this, 0xc, 2);
    sys.set_dword(lst, 4, 10);
    tc::set_pos33(&mut sys, this, 5); // q = 13 > 10
    assert!(sys.hits("err_assert29")[0].contains(&format!("{DG_235D:#x}")));
    assert!(sys.writes.is_empty());

    // zero arm: q == 0
    let mut sys2 = MockCore::new();
    sys2.set_ptr(this, 8, lst);
    sys2.set_dword(this, 0x10, 2);
    sys2.set_dword(this, 0xc, 2);
    sys2.set_dword(lst, 4, 10);
    tc::set_pos33(&mut sys2, this, -2); // q = 0
    assert_eq!(sys2.hits("err_assert29").len(), 1);
    assert!(sys2.writes.is_empty());

    // clamp arm: d = -5 -> q = 3 < lo 2? no; use lo 4: q = -? keep q>0:
    // pos 6, lo 4, d = -5 -> q = 1 (>0, <= count) then q < lo -> clamp to 4
    let mut sys3 = MockCore::new();
    sys3.set_ptr(this, 8, lst);
    sys3.set_dword(this, 0x10, 6);
    sys3.set_dword(this, 0xc, 4);
    sys3.set_dword(lst, 4, 10);
    tc::set_pos33(&mut sys3, this, -5);
    // writes: +0x10 = 1, then clamp +0x10 = 4, then +4 = 4-4 = 0
    assert_eq!(sys3.writes.len(), 3);
    assert!(sys3.writes[0].contains("+0x10] = 0x1"));
    assert!(sys3.writes[1].contains("+0x10] = 0x4"));
    assert!(sys3.writes[2].contains("+0x4] = 0x0"));

    // plain arm: pos 2, lo 4 clamp; better: pos 6, lo 2, d = 2 -> q = 8, no clamp
    let mut sys4 = MockCore::new();
    sys4.set_ptr(this, 8, lst);
    sys4.set_dword(this, 0x10, 6);
    sys4.set_dword(this, 0xc, 2);
    sys4.set_dword(lst, 4, 10);
    tc::set_pos33(&mut sys4, this, 2);
    assert_eq!(sys4.writes.len(), 2); // +0x10 = 8, +4 = 8-2 = 6 (no clamp write)
    assert!(sys4.writes[0].contains("+0x10] = 0x8"));
    assert!(sys4.writes[1].contains("+0x4] = 0x6"));
}

#[test]
fn is_end33_tests_top_plus_d_against_pos() {
    let this = FarPtr(0x33_0091);
    let mut sys = MockCore::new();
    sys.set_dword(this, 0xc, 3);
    sys.set_dword(this, 0x10, 8);
    assert_eq!(tc::is_end33(&mut sys, this, 5), 1); // 3+5 == 8
    assert_eq!(tc::is_end33(&mut sys, this, 4), 0);
}

#[test]
fn text_dup_n33_hallocs_len_plus_one_copies_and_nuls() {
    let this = FarPtr(0x33_0092);
    let lst = FarPtr(0x6600);
    let mut sys = MockCore::new();
    sys.set_ptr(this, 8, lst);
    sys.set_dword(this, 4, 9); //               len
    sys.set_word(this, 0xc, 3);
    sys.set_word(lst, 0xa, 0x21);
    sys.set_word(lst, 8, 0x700);
    sys.ret_ptr("halloc", FarPtr(0x9000));
    let h = tc::text_dup_n33(&mut sys, this);
    assert_eq!(h, FarPtr(0x9000));
    assert!(sys.hits("halloc")[0].contains("halloc(0xa)")); // (9+1) as WORD
    assert!(sys.hits("copy1b")[0].contains("0x00210703")); // base 0x21:(0x700+3)
    assert!(sys.hits("copy1b")[0].contains("n=0x9"));
    assert!(sys.writes[0].contains("write_byte[0x00009000+0x9] = 0x0")); // NUL
}

#[test]
fn clip_dup33_copies_the_four_dwords_and_counts() {
    let mut sys = MockCore::new();
    let mut tally = Tally(0);
    let this = FarPtr(0x33_0093);
    let src = clip_obj(0x5000, 10, 30);
    let mut slot: Option<ClipObj> = None;
    let r = tc::clip_dup33(&mut sys, &mut tally, this, &mut slot, &src);
    assert_eq!(r, this);
    assert_eq!(tally.0, 1);
    let o = slot.as_ref().unwrap();
    assert_eq!(o.dword(0), CLIP_VT);
    assert_eq!(o.dword(4), 20);
    assert_eq!(o.dword(8), 0x5000);
    assert_eq!(o.dword(0xc), 10);
    assert_eq!(o.dword(0x10), 30);
    assert_eq!(sys.names(), vec!["clip_init51"]);
}

// The ord33↔ord36 twin law: the DA core's field arithmetic is shared.

#[test]
fn the_ord33_core_shares_the_dynarray_header_law() {
    // The ord33 DA object IS dynarray.rs's ListObj — same +4 count /
    // +8 items / +0xc cap fields the ord36 twins use (dynarray.rs:128).
    let mut o = ListObj::default();
    o.set_count(7);
    o.set_cap(9);
    o.set_items(FarPtr(0xbeef));
    assert_eq!(o.count(), 7);
    assert_eq!(o.cap(), 9);
    assert_eq!(o.items(), FarPtr(0xbeef));
    // and the ord33 release stamps the ord33 vt (0x1968), the ord36
    // dtor stamps 0x21e2/tag 0x21ea — each band's own pair.
    assert_eq!(tc::DA_VT & 0xffff, 0x1968);
    assert_eq!(hwh_logic::dynarray::LIST_VT_21E2, 0x21e2);
}
