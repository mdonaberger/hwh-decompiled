//! Selector-band gates (src2 bands MAIN16 0x1150 ord 43, 0x1168
//! ord 46, 0x1170 ord 47): the scene-selection machinery + the handler
//! dispatch it routes through, driven against a mock `SelectorSys`
//! (the src2_models convention) so every gate asserts the C's
//! observable: the field value, the CALL ORDER, the counter
//! arithmetic.
//!
//! The law anchors: the adopt/pick dispatcher's release ladder (the
//! roster EH law — release, the movzx tally rider, the vt[0] call 3),
//! the 146-B QUAD's one-call-slot variance, the stale-slot
//! passthrough chain, the −0x19 BUILD-TAG refund, the 0x894/0xd1b
//! stamp pairs, the picker's 1000..=0x44b form-cell range, the
//! −1-length throw paths, the scene ctor's geometry table + the two
//! += 0x32 bumps, the dtor's two-channel release walks + THE
//! SINGLETON CLEAR, the scroll engine's idiv/imul snap + clamp +
//! callback order, the hit formulas (cnt + x + 0xb vs top + 0xb;
//! cnt + x + 1), the walkers' release-and-zero-inside-the-if law, the
//! node builder's ×0xa and ×0x3e8 deltas + the −3 refunds, and the
//! toggle's busy/flag arm matrix.
#![allow(dead_code, clippy::too_many_arguments, unused_variables, unused_mut)]

use std::collections::{BTreeMap, VecDeque};

use hwh_logic::actor::{Far, FarPtr, Heap, Obj};
use hwh_logic::selector::{
    self as sel, SelectorDgroup, SelectorSys, API34_TAG_3B9, CB_TOP, CB_TOP2101,
    CB_WALKER15, CB_WALKER82, CLASS_894, CLASS_D1B, DG_2C66, DG_2C6B, LIT_1BBF, LIT_19D1,
    SCENE_TAG_2162, SCENE_VT_215A, SZ_EH_68, SZ_SCENE47, VT_0D13, VT_088C,
};
use hwh_logic::textlist::Tally;
use hwh_logic::world::FieldAddr;

// ------------------------------------------------------------------ mock

/// Pop the next scripted value, else the type default.
fn next<T: Default>(q: &mut VecDeque<T>) -> T {
    q.pop_front().unwrap_or_default()
}

fn fp(p: FarPtr) -> String {
    format!("{:#010x}", p.0)
}

fn fa(a: FieldAddr) -> String {
    format!("f{:#x}+{:#x}", a.obj, a.off)
}

#[derive(Default)]
struct MockSel {
    /// The ordered call log — one `name(args)` entry per extern.
    calls: Vec<String>,
    word_fifo: BTreeMap<&'static str, VecDeque<u16>>,
    ptr_fifo: BTreeMap<&'static str, VecDeque<FarPtr>>,
    /// Scripted `far_callback` returns (the scroll engine's ax).
    cb_fifo: VecDeque<u16>,
    /// The foreign far-field hosts.
    host_words: BTreeMap<(u32, u16), u16>,
    host_dwords: BTreeMap<(u32, u16), u32>,
    host_ptrs: BTreeMap<(u32, u16), u32>,
    /// The foreign stores (write_word_field/write_ptr_field).
    fields_w: BTreeMap<(u32, u16), u32>,
}

impl MockSel {
    fn new() -> Self {
        MockSel::default()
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
    fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
    fn ret(&mut self, name: &'static str, v: u16) {
        self.word_fifo.entry(name).or_default().push_back(v);
    }
    fn ret_ptr(&mut self, name: &'static str, v: FarPtr) {
        self.ptr_fifo.entry(name).or_default().push_back(v);
    }
    fn ret_cb(&mut self, v: u16) {
        self.cb_fifo.push_back(v);
    }
    fn seed_w(&mut self, p: FarPtr, off: u16, v: u16) {
        self.host_words.insert((p.0, off), v);
    }
    fn seed_dw(&mut self, p: FarPtr, off: u16, v: u32) {
        self.host_dwords.insert((p.0, off), v);
    }
    fn seed_p(&mut self, p: FarPtr, off: u16, v: FarPtr) {
        self.host_ptrs.insert((p.0, off), v.0);
    }
    fn push(&mut self, s: String) {
        self.calls.push(s);
    }
}

impl SelectorSys for MockSel {
    fn far_alloc(&mut self, heap: &mut Heap, cb: u16) -> Option<Far> {
        let r = heap.alloc(cb);
        self.push(format!("far_alloc({cb:#x}) -> {}", r.unwrap_or(0)));
        r
    }
    fn delete1(&mut self, p: Far) {
        self.push(format!("delete1({p:#x})"));
    }
    fn chkstk1(&mut self, cb: u16) {
        self.push(format!("chkstk1({cb:#x})"));
    }
    fn trio_reg55(&mut self) {
        self.push("trio_reg55()".into());
    }
    fn eh_release55(&mut self, old: FarPtr) -> u16 {
        let v = next(self.word_fifo.entry("eh_release55").or_default());
        self.push(format!("eh_release55({}) = {v}", fp(old)));
        v
    }
    fn err_fill54(&mut self, err: FarPtr, a: i32, b: i32, c: i32, d: u16, e: i32, f: i32) {
        self.push(format!("err_fill54({}, {a},{b},{c},{d},{e},{f})", fp(err)));
    }
    fn err_fill54_eeb(&mut self, err: FarPtr, a: i32, b: i32, c: i32, d: u16, e: i32, f: i32) {
        self.push(format!("err_fill54_eeb({}, {a},{b},{c},{d},{e},{f})", fp(err)));
    }
    fn throw55(&mut self, err: FarPtr, id: i32) {
        self.push(format!("throw55({}, {id:#x})", fp(err)));
    }
    fn null_assert_arg(&mut self, cell: u16) {
        self.push(format!("null_assert_arg({cell:#x})"));
    }
    fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16 {
        let v = self.host_words.get(&(p.0, off)).copied().unwrap_or(0);
        self.push(format!("read_word_field({}, {off:#x}) = {v:#x}", fp(p)));
        v
    }
    fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32 {
        let v = self.host_dwords.get(&(p.0, off)).copied().unwrap_or(0);
        self.push(format!("read_dword_field({}, {off:#x}) = {v:#x}", fp(p)));
        v
    }
    fn read_ptr_field(&mut self, p: FarPtr, off: u16) -> FarPtr {
        let v = self.host_ptrs.get(&(p.0, off)).copied().unwrap_or(0);
        self.push(format!("read_ptr_field({}, {off:#x}) = {v:#x}", fp(p)));
        FarPtr(v)
    }
    fn write_word_field(&mut self, p: FarPtr, off: u16, v: u16) {
        self.fields_w.insert((p.0, off), v as u32);
        self.push(format!("write_word_field({}, {off:#x}, {v:#x})", fp(p)));
    }
    fn write_ptr_field(&mut self, p: FarPtr, off: u16, v: FarPtr) {
        self.fields_w.insert((p.0, off), v.0);
        self.push(format!("write_ptr_field({}, {off:#x}, {})", fp(p), fp(v)));
    }
    fn vt0(&mut self, obj: FarPtr, three: u16) {
        self.push(format!("vt0({}, {three})", fp(obj)));
    }
    fn vt_slot34(&mut self, obj: FarPtr) {
        self.push(format!("vt_slot34({})", fp(obj)));
    }
    fn vt_slot(&mut self, obj: FarPtr, slot: u16) -> FarPtr {
        let v = next(self.ptr_fifo.entry("vt_slot").or_default());
        self.push(format!("vt_slot({}, {slot:#x}) = {}", fp(obj), fp(v)));
        v
    }
    fn apivtbl34(&mut self, a: u16, b: u16, w: u16) {
        self.push(format!("apivtbl34({a:#x},{b:#x},{w:#x})"));
    }
    fn apivtbl2c(&mut self, a: u16, b: u16, cell: u16, w: u16) {
        self.push(format!("apivtbl2c({a:#x},{b:#x},{cell:#x},{w:#x})"));
    }
    fn far_callback(&mut self, cb: FarPtr) -> u16 {
        let v = self.cb_fifo.pop_front().unwrap_or(0);
        self.push(format!("far_callback({}) = {v}", fp(cb)));
        v
    }
    fn find43(&mut self, lst: FarPtr, prev: i32, zero: i32, key: i32, mode: u16) -> FarPtr {
        let v = next(self.ptr_fifo.entry("find43").or_default());
        self.push(format!(
            "find43({}, {prev:#x},{zero:#x},{key:#x},{mode:#x}) = {}",
            fp(lst),
            fp(v)
        ));
        v
    }
    fn ord_find42(&mut self, a: FarPtr, b: FarPtr) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord_find42").or_default());
        self.push(format!("ord_find42({}, {}) = {}", fp(a), fp(b), fp(v)));
        v
    }
    fn ord40_get(&mut self, h: FarPtr) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord40_get").or_default());
        self.push(format!("ord40_get({}) = {}", fp(h), fp(v)));
        v
    }
    fn ord40_get_cad(&mut self, h: FarPtr) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord40_get_cad").or_default());
        self.push(format!("ord40_get_cad({}) = {}", fp(h), fp(v)));
        v
    }
    fn ord40_get2(&mut self, h: FarPtr) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord40_get2").or_default());
        self.push(format!("ord40_get2({}) = {}", fp(h), fp(v)));
        v
    }
    fn find21(&mut self, lst: FarPtr, key: i32, mode: u16) -> FarPtr {
        self.push(format!("find21({}, {key:#x},{mode:#x})", fp(lst)));
        FarPtr::NULL
    }
    fn rel21(&mut self, lst: FarPtr, key: u32) {
        self.push(format!("rel21({}, {key:#x})", fp(lst)));
    }
    fn add21(&mut self, lst: FarPtr, item: FarPtr) {
        self.push(format!("add21({}, {})", fp(lst), fp(item)));
    }
    fn ord_touch44(&mut self, p: FarPtr) {
        self.push(format!("ord_touch44({})", fp(p)));
    }
    fn ord44_get(&mut self, h: FarPtr) -> u16 {
        let v = next(self.word_fifo.entry("ord44_get").or_default());
        self.push(format!("ord44_get({}) = {v:#x}", fp(h)));
        v
    }
    fn vt_relay44(&mut self, h: FarPtr, item: FarPtr, flag: i32) {
        self.push(format!("vt_relay44({}, {}, {flag:#x})", fp(h), fp(item)));
    }
    fn ord_reload45(&mut self, p: FarPtr, idx: FarPtr) {
        self.push(format!("ord_reload45({}, {})", fp(p), fp(idx)));
    }
    fn ord_gate45(&mut self, p: FarPtr, gate: u16) {
        self.push(format!("ord_gate45({}, {gate:#x})", fp(p)));
    }
    fn ord_sync45(&mut self, p: FarPtr, idx: FarPtr) {
        self.push(format!("ord_sync45({}, {})", fp(p), fp(idx)));
    }
    fn ord_open45(&mut self, p: FarPtr, a: u16, b: u16, c: u16) {
        self.push(format!("ord_open45({}, {a:#x},{b:#x},{c:#x})", fp(p)));
    }
    fn ord_add45(&mut self, p: FarPtr, a: u16, b: u16, c: u16, d: u16) {
        self.push(format!("ord_add45({}, {a:#x},{b:#x},{c:#x},{d:#x})", fp(p)));
    }
    fn ord_add45_a8(&mut self, p: FarPtr, a: u16, b: u16, c: u16, d: u16) {
        self.push(format!("ord_add45_a8({}, {a:#x},{b:#x},{c:#x},{d:#x})", fp(p)));
    }
    fn ord_add45_f7(&mut self, p: FarPtr, a: u16, b: u16, c: u16, d: u16) {
        self.push(format!("ord_add45_f7({}, {a:#x},{b:#x},{c:#x},{d:#x})", fp(p)));
    }
    fn ord48_fill(&mut self, slot: FarPtr, zero: u32) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord48_fill").or_default());
        self.push(format!("ord48_fill({}, {zero:#x}) = {}", fp(slot), fp(v)));
        v
    }
    fn s13_rel(&mut self, idx: u16, n: u16) -> FarPtr {
        let v = next(self.ptr_fifo.entry("s13_rel").or_default());
        self.push(format!("s13_rel({idx:#x},{n:#x}) = {}", fp(v)));
        v
    }
    fn ord48_base(&mut self, p: FarPtr, a: i32, b: i32, c: i32) {
        self.push(format!("ord48_base({}, {a:#x},{b:#x},{c:#x})", fp(p)));
    }
    fn ord48_ctor(&mut self, p: FarPtr) {
        self.push(format!("ord48_ctor({})", fp(p)));
    }
    fn ord48_dtor(&mut self, p: FarPtr, n: u16) {
        self.push(format!("ord48_dtor({}, {n:#x})", fp(p)));
    }
    fn ord48_rel(&mut self, p: FarPtr, n: u32) {
        self.push(format!("ord48_rel({}, {n:#x})", fp(p)));
    }
    fn ord48_pair(&mut self, p: FarPtr, a: FarPtr, m: FarPtr) {
        self.push(format!("ord48_pair({}, {}, {})", fp(p), fp(a), fp(m)));
    }
    fn ord48_pair2(&mut self, p: FarPtr, n: FarPtr) {
        self.push(format!("ord48_pair2({}, {})", fp(p), fp(n)));
    }
    fn ord48_put(&mut self, p: FarPtr, sel: FarPtr, n: FarPtr) {
        self.push(format!("ord48_put({}, {}, {})", fp(p), fp(sel), fp(n)));
    }
    fn ord48_count(&mut self) -> u16 {
        let v = next(self.word_fifo.entry("ord48_count").or_default());
        self.push(format!("ord48_count() = {v:#x}"));
        v
    }
    fn ord12_gate(&mut self, idx: FarPtr, v: u16) {
        self.push(format!("ord12_gate({}, {v:#x})", fp(idx)));
    }
    fn ord12_tag(&mut self, idx: FarPtr) -> u16 {
        let v = next(self.word_fifo.entry("ord12_tag").or_default());
        self.push(format!("ord12_tag({}) = {v:#x}", fp(idx)));
        v
    }
    fn ord12_put(&mut self, d: FarPtr, idx: FarPtr) {
        self.push(format!("ord12_put({}, {})", fp(d), fp(idx)));
    }
    fn ord12_fetch0641(&mut self, zero: u32) -> u32 {
        let v = next(self.word_fifo.entry("ord12_fetch0641").or_default());
        self.push(format!("ord12_fetch0641({zero:#x}) = {v:#x}"));
        v as u32
    }
    fn ord12_pair(&mut self, cell: FieldAddr, a: u32, b: u32) {
        self.push(format!("ord12_pair({}, {a:#x},{b:#x})", fa(cell)));
    }
    fn ord12_cell(&mut self, cell: FieldAddr, id: i32, vt: i32, c1: u16, c2: u16, c3: u16) {
        self.push(format!(
            "ord12_cell({}, {id:#x},{vt:#x},{c1:#x},{c2:#x},{c3:#x})",
            fa(cell)
        ));
    }
    fn ord12_rel(&mut self, cell: FieldAddr, n: u16) {
        self.push(format!("ord12_rel({}, {n:#x})", fa(cell)));
    }
    fn ord12_rel2(&mut self, cell: FieldAddr, n: u16) {
        self.push(format!("ord12_rel2({}, {n:#x})", fa(cell)));
    }
    fn ord12_x(&mut self, cell: FieldAddr, n: u16) {
        self.push(format!("ord12_x({}, {n:#x})", fa(cell)));
    }
    fn ord12_y(&mut self, cell: FieldAddr) {
        self.push(format!("ord12_y({})", fa(cell)));
    }
    fn ord12_z(&mut self, cell: FieldAddr, n: u16) {
        self.push(format!("ord12_z({}, {n:#x})", fa(cell)));
    }
    fn ord12_y2(&mut self, cell: FieldAddr) {
        self.push(format!("ord12_y2({})", fa(cell)));
    }
    fn ord12_cell2(&mut self, lo: u16, hi: u16) {
        self.push(format!("ord12_cell2({lo:#x},{hi:#x})"));
    }
    fn put35(&mut self, node: FarPtr, a: u16, b: u16, c: u16) {
        self.push(format!("put35({}, {a:#x},{b:#x},{c:#x})", fp(node)));
    }
    fn put35_b3(&mut self, node: FarPtr, a: u16, b: u16, c: u16) {
        self.push(format!("put35_b3({}, {a:#x},{b:#x},{c:#x})", fp(node)));
    }
    fn put35_a91(&mut self, node: FarPtr, a: u16, b: u16, c: u16) {
        self.push(format!("put35_a91({}, {a:#x},{b:#x},{c:#x})", fp(node)));
    }
    fn put35_e4(&mut self, node: FarPtr, a: u16, b: u16, c: u16) {
        self.push(format!("put35_e4({}, {a:#x},{b:#x},{c:#x})", fp(node)));
    }
    fn ord35_chain(&mut self, pair: FarPtr, idx: FarPtr) {
        self.push(format!("ord35_chain({}, {})", fp(pair), fp(idx)));
    }
    fn ord35_put(&mut self, pair: FarPtr, idx: FarPtr) {
        self.push(format!("ord35_put({}, {})", fp(pair), fp(idx)));
    }
    fn ord35_bind(&mut self, obj: &mut [u8; 0x12], tag: u16, fresh: FarPtr) {
        self.push(format!("ord35_bind(&obj, {tag:#x}, {})", fp(fresh)));
    }
    fn concat34(&mut self, buf: &mut [u8], src: FarPtr) {
        self.push(format!("concat34(&buf, {})", fp(src)));
    }
    fn concat34_ptr(&mut self, dst: FieldAddr, src: FarPtr) {
        self.push(format!("concat34_ptr({}, {})", fa(dst), fp(src)));
    }
    fn cmp34(&mut self, buf: &[u8], mode: u16) {
        self.push(format!("cmp34(&buf, {mode:#x})"));
    }
    fn cmp34_ptr(&mut self, dst: FieldAddr, mode: u16) {
        self.push(format!("cmp34_ptr({}, {mode:#x})", fa(dst)));
    }
    fn assign34(&mut self, buf: &mut [u8], src: FarPtr) {
        self.push(format!("assign34(&buf, {})", fp(src)));
    }
    fn assign34_ptr(&mut self, dst: FarPtr, src: FarPtr) {
        self.push(format!("assign34_ptr({}, {})", fp(dst), fp(src)));
    }
    fn assign34_b(&mut self, buf: &mut [u8], src: FarPtr) {
        self.push(format!("assign34_b(&buf, {})", fp(src)));
    }
    fn xfer34(&mut self, dst: FieldAddr, src: FarPtr) {
        self.push(format!("xfer34({}, {})", fa(dst), fp(src)));
    }
    fn entry_adopt34(&mut self, list: FarPtr, entry: FarPtr) {
        self.push(format!("entry_adopt34({}, {})", fp(list), fp(entry)));
    }
    fn ord18_ctor(&mut self, obj: &mut [u8; 0x12]) {
        self.push("ord18_ctor(&obj)".into());
    }
    fn ord18_dtor(&mut self, obj: &mut [u8; 0x12], flag: u16) {
        self.push(format!("ord18_dtor(&obj, {flag:#x})"));
    }
    fn cmp18(&mut self, buf: &[u8], mode: u16) {
        self.push(format!("cmp18(&buf, {mode:#x})"));
    }
    fn ord51_init(&mut self, p: FarPtr, v: i32) {
        self.push(format!("ord51_init({}, {v:#x})", fp(p)));
    }
    fn ord7_add(&mut self, p: Far) {
        self.push(format!("ord7_add({p:#x})"));
    }
    fn ord7_rel(&mut self, p: Far, key: u32) {
        self.push(format!("ord7_rel({p:#x}, {key:#x})"));
    }
    fn ord50_set(&mut self, h: u16, item: FarPtr, n: u16) {
        self.push(format!("ord50_set({h:#x}, {}, {n:#x})", fp(item)));
    }
    fn ord24_get(&mut self, arr: FarPtr, i: i32) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord24_get").or_default());
        self.push(format!("ord24_get({}, {i}) = {}", fp(arr), fp(v)));
        v
    }
    fn ord24_node(&mut self, arr: FarPtr, idx: i32) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord24_node").or_default());
        self.push(format!("ord24_node({}, {idx}) = {}", fp(arr), fp(v)));
        v
    }
    fn ins24(&mut self, a: u16, b: u16, item: FarPtr, list: FarPtr) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ins24").or_default());
        self.push(format!(
            "ins24({a:#x},{b:#x},{},{}) = {}",
            fp(item),
            fp(list),
            fp(v)
        ));
        v
    }
    fn find24(&mut self, a: u16, b: u16) -> u16 {
        let v = next(self.word_fifo.entry("find24").or_default());
        self.push(format!("find24({a:#x},{b:#x}) = {v:#x}"));
        v
    }
    fn ord37_get14(&mut self, h: FarPtr, d: u32) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord37_get14").or_default());
        self.push(format!("ord37_get14({}, {d:#x}) = {}", fp(h), fp(v)));
        v
    }
    fn ord37_get15(&mut self, h: FarPtr, d: u32) -> FarPtr {
        let v = next(self.ptr_fifo.entry("ord37_get15").or_default());
        self.push(format!("ord37_get15({}, {d:#x}) = {}", fp(h), fp(v)));
        v
    }
    fn lookup38(&mut self, w: FarPtr, n: u16) -> FarPtr {
        let v = next(self.ptr_fifo.entry("lookup38").or_default());
        self.push(format!("lookup38({}, {n:#x}) = {}", fp(w), fp(v)));
        v
    }
    fn ord5_test(&mut self, rect: FieldAddr, q: FarPtr) -> u16 {
        let v = next(self.word_fifo.entry("ord5_test").or_default());
        self.push(format!("ord5_test({}, {}) = {v:#x}", fa(rect), fp(q)));
        v
    }
    fn s13_rel2(&mut self, idx: u16) -> FarPtr {
        let v = next(self.ptr_fifo.entry("s13_rel2").or_default());
        self.push(format!("s13_rel2({idx:#x}) = {}", fp(v)));
        v
    }
    fn ord14_count(&mut self) -> u16 {
        let v = next(self.word_fifo.entry("ord14_count").or_default());
        self.push(format!("ord14_count() = {v:#x}"));
        v
    }
    fn s13_build(&mut self, nd: FarPtr, key: FarPtr, d2: i32, d3: i32, d1: i32, geom: i32, lit: i32, f: u16) {
        self.push(format!(
            "s13_build({}, {}, {d2},{d3},{d1},{geom},{lit},{f:#x})",
            fp(nd),
            fp(key)
        ));
    }
    fn s13_busy(&mut self, h: FarPtr) -> bool {
        let v = next(self.word_fifo.entry("s13_busy").or_default());
        self.push(format!("s13_busy({}) = {v:#x}", fp(h)));
        v != 0
    }
    fn s13_stop56(&mut self, h: FarPtr, n: u16) {
        self.push(format!("s13_stop56({}, {n:#x})", fp(h)));
    }
    fn s13_stop34_b(&mut self, h: FarPtr, n: u16) {
        self.push(format!("s13_stop34_b({}, {n:#x})", fp(h)));
    }
    fn s13_stop15_b(&mut self, h: FarPtr, n: u16) {
        self.push(format!("s13_stop15_b({}, {n:#x})", fp(h)));
    }
    fn s13_stop34_c(&mut self, h: FarPtr, n: u16) {
        self.push(format!("s13_stop34_c({}, {n:#x})", fp(h)));
    }
    fn s13_stop15_c(&mut self, h: FarPtr, n: u16) {
        self.push(format!("s13_stop15_c({}, {n:#x})", fp(h)));
    }
    fn s13_stop34_d(&mut self, h: FarPtr, n: u16) {
        self.push(format!("s13_stop34_d({}, {n:#x})", fp(h)));
    }
    fn ord42_relay(&mut self, h: FarPtr, c: u16, dst: FieldAddr, w: FarPtr) {
        self.push(format!("ord42_relay({}, {c:#x}, {}, {})", fp(h), fa(dst), fp(w)));
    }
    fn ord42_extents(&mut self, h: FarPtr, a: FarPtr, b: FarPtr) {
        self.push(format!("ord42_extents({}, {}, {})", fp(h), fp(a), fp(b)));
    }
    fn ord42_extents_ref(&mut self, h: FarPtr, a: FarPtr, b: FarPtr) -> (u32, u32) {
        let av = next(self.word_fifo.entry("extents_a").or_default()) as u32;
        let bv = next(self.word_fifo.entry("extents_b").or_default()) as u32;
        self.push(format!(
            "ord42_extents_ref({}, {}, {}) = ({av:#x},{bv:#x})",
            fp(h),
            fp(a),
            fp(b)
        ));
        (av, bv)
    }
    fn ord42_move3(&mut self, h: FarPtr, a: u32, n: u16, b: FarPtr) {
        self.push(format!("ord42_move3({}, {a:#x},{n:#x}, {})", fp(h), fp(b)));
    }
    fn ord42_set(&mut self, h: FarPtr, tag: u16, buf: &[u8]) {
        self.push(format!("ord42_set({}, {tag:#x}, &buf)", fp(h)));
    }
    fn ord43_route(&mut self, key: FarPtr, idx: FarPtr) {
        self.push(format!("ord43_route({}, {})", fp(key), fp(idx)));
    }
    fn ord43_go(&mut self, key: FarPtr, r: FarPtr) {
        self.push(format!("ord43_go({}, {})", fp(key), fp(r)));
    }
    fn ord43_go2(&mut self, key: FarPtr, r: FarPtr) {
        self.push(format!("ord43_go2({}, {})", fp(key), fp(r)));
    }
    fn ord43_ping(&mut self, h: FarPtr) {
        self.push(format!("ord43_ping({})", fp(h)));
    }
    fn ord43_ping2(&mut self, key: FarPtr, dst: FieldAddr, c: u16) {
        self.push(format!("ord43_ping2({}, {}, {c:#x})", fp(key), fa(dst)));
    }
    fn ord46_trio0(&mut self, a: &mut [u8; 0x12], b: &mut [u8; 0x12]) {
        self.push("ord46_trio0(&a, &b)".into());
    }
    fn ord46_trio2(&mut self, a: FieldAddr, m: u16, b: &mut [u8; 0x12]) {
        self.push(format!("ord46_trio2({}, {m:#x}, &b)", fa(a)));
    }
    fn str_lit1(&mut self, dst: &mut [u8], n: i32, lit: FarPtr) {
        // the literal-ctor law: the result header word rides dst[0..2]
        // (scripted via the word_fifo under "str_lit1")
        let h = next(self.word_fifo.entry("str_lit1").or_default());
        dst[0..2].copy_from_slice(&h.to_le_bytes());
        self.push(format!("str_lit1(&dst, {n:#x}, {}) -> {h:#x}", fp(lit)));
    }
    fn str_ctor(&mut self, dst: FieldAddr, out: FarPtr, cell: FarPtr, n: i32) -> u16 {
        let v = next(self.word_fifo.entry("str_ctor").or_default());
        self.push(format!(
            "str_ctor({}, {}, {}, {n:#x}) = {v:#x}",
            fa(dst),
            fp(out),
            fp(cell)
        ));
        v
    }
}

// -------------------------------------------------------------- fixtures

fn rec43_fixture(heap: &mut Heap) -> Far {
    let p = heap.alloc(sel::SZ_43REC).unwrap();
    heap.put(p, Obj::Rec43(Box::default()));
    p
}

fn scene_fixture(heap: &mut Heap) -> Far {
    let p = heap.alloc(SZ_SCENE47).unwrap();
    heap.put(p, Obj::Scene47(Box::default()));
    p
}

fn class894_fixture(heap: &mut Heap) -> Far {
    let p = heap.alloc(sel::SZ_894).unwrap();
    heap.put(p, Obj::Class894(Box::default()));
    p
}

fn class1e_fixture(heap: &mut Heap) -> Far {
    let p = heap.alloc(sel::SZ_1E).unwrap();
    heap.put(p, Obj::Class1e(Box::default()));
    p
}

/// Seed find203d's walk so it RETURNS `found`: the [q+4] bound, two
/// scan nodes (node 0 id 0, node 1 id == want with the refetch).
/// `want` = cnt(0x18) + r + 1 at the caller's scene counts.
fn seed_find_hit(sys: &mut MockSel, q: FarPtr, found: FarPtr, want: u16) {
    sys.seed_dw(q, 4, 2); // the bound
    sys.ret_ptr("ord24_node", FarPtr(0x00ee_0005));
    sys.ret_ptr("ord24_node", found);
    sys.ret_ptr("ord24_node", found); // the found refetch
    sys.seed_w(FarPtr(0x00ee_0005), 0x17, 0); // node 0 id != want
    sys.seed_w(found, 0x17, want); // node 1 id == want
}

// ------------------------------------------------- band 0x1150 (ord 43)

#[test]
fn ord43_pick_runs_the_find_dispatch_and_the_release_ladder() {
    let mut heap = Heap::default();
    let mut sys = MockSel::new();
    let mut tally = Tally::default();
    let this = rec43_fixture(&mut heap);
    heap.rec43_mut(this).unwrap().set_word(0x66, 3);
    heap.rec43_mut(this).unwrap().set_dword(0x2c, 0x3344_5566);
    sys.ret_ptr("find43", FarPtr(0x00aa_0001));
    sys.ret_ptr("vt_slot", FarPtr(0x00bb_0002));
    sys.ret_ptr("vt_slot", FarPtr(0x00bb_0002)); // the +0x10 call's q
    sys.ret("eh_release55", 2);
    sel::ord43_pick(&mut heap, &mut sys, &mut tally, this, FarPtr(0));
    assert_eq!(
        sys.names(),
        vec!["trio_reg55", "find43", "vt_slot", "vt_slot", "eh_release55", "vt0"]
    );
    // the 6-word Find form: (this, -1L, 0L, key 7, mode [this+0x66])
    assert!(sys
        .hit("find43", 0)
        .contains("find43(0x00000001, 0xffffffff,0x0,0x7,0x3)"));
    // the two-slot vt dispatch: +4 fetch then +0x10 call
    assert!(sys.hit("vt_slot", 0).contains("vt_slot(0x00aa0001, 0x4)"));
    assert!(sys.hit("vt_slot", 1).contains("vt_slot(0x00aa0001, 0x10)"));
    // [this+0x64] = q - 1 (u16 wrap)
    assert_eq!(heap.rec43(this).unwrap().word(0x64), 1);
    // the release ladder: the movzx tally rider + the vt[0] call 3
    assert!(sys
        .hit("eh_release55", 0)
        .contains("eh_release55(0x33445566) = 2"));
    assert_eq!(tally.0, 2);
    assert!(sys.hit("vt0", 0).contains("vt0(0x33445566, 3)"));
    // the unconditional zero store
    assert_eq!(heap.rec43(this).unwrap().dword(0x2c), 0);
}

#[test]
fn ord43_pick_skips_the_dispatch_when_the_find_misses() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let this = rec43_fixture(&mut heap);
    sel::ord43_pick(&mut heap, &mut sys, &mut tally, this, FarPtr(0));
    assert_eq!(sys.names(), vec!["trio_reg55", "find43"]);
    assert_eq!(heap.rec43(this).unwrap().word(0x64), 0xffff); // 0 - 1 wrap
    assert_eq!(tally.0, 0);
}

#[test]
fn ord43_reload_orders_the_farm_and_gates_the_touch() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    sel::ord43_reload(&mut heap, &mut sys, 7, FarPtr(9), 1);
    assert_eq!(
        sys.names(),
        vec!["ord_reload45", "ord_gate45", "ord_sync45", "ord_touch44"]
    );
    assert!(sys.hit("ord_gate45", 0).contains("ord_gate45(0x00000007, 0x7)"));

    let mut sys2 = MockSel::default();
    sel::ord43_reload(&mut heap, &mut sys2, 7, FarPtr(9), 0);
    assert_eq!(
        sys2.names(),
        vec!["ord_reload45", "ord_gate45", "ord_sync45"]
    );
}

#[test]
fn ord43_open_puts_the_pair_and_runs_the_gate_three_ladder() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    sys.ret_ptr("ord_find42", FarPtr(0x00cc_0003));
    sel::ord43_open(&mut heap, &mut sys, 5, 0x11, 0x22, 0x33);
    assert_eq!(
        sys.names(),
        vec![
            "ord_open45",
            "ord_find42",
            "put35",
            "ord_gate45",
            "ord_sync45",
            "ord_touch44"
        ]
    );
    assert!(sys
        .hit("ord_open45", 0)
        .contains("ord_open45(0x00000005, 0x11,0x22,0x33)"));
    assert!(sys
        .hit("put35", 0)
        .contains("put35(0x00cc0003, 0x11,0x22,0x33)"));
    assert!(sys.hit("ord_gate45", 0).contains("ord_gate45(0x00000005, 0x3)"));
    assert!(sys
        .hit("ord_sync45", 0)
        .contains("ord_sync45(0x00000005, 0x00cc0003)"));
}

#[test]
fn ord43_quads_differ_only_in_their_three_call_slots() {
    // THE RP0667 LAW: the 146-B QUAD trio varies only in its add slot,
    // its Put35 slot and its gate id.
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    sys.ret_ptr("ord_find42", FarPtr(0x00dd_0004));
    sel::ord43_quad1(&mut heap, &mut sys, 3, 1, 2, 7);
    assert_eq!(
        sys.names(),
        vec![
            "ord_add45",
            "ord_find42",
            "put35_b3",
            "ord_gate45",
            "ord_sync45",
            "ord_touch44"
        ]
    );
    assert!(sys
        .hit("ord_add45", 0)
        .contains("ord_add45(0x00000003, 0x1,0x2,0x7,0x7)"));
    assert!(sys.hit("ord_gate45", 0).contains("ord_gate45(0x00000003, 0x2)"));

    let mut sys2 = MockSel::default();
    sys2.ret_ptr("ord_find42", FarPtr(0x00dd_0004));
    sel::ord43_quad2(&mut heap, &mut sys2, 3, 1, 2, 7);
    assert_eq!(
        sys2.names(),
        vec![
            "ord_add45_a8",
            "ord_find42",
            "put35_a91",
            "ord_gate45",
            "ord_sync45",
            "ord_touch44"
        ]
    );
    assert!(sys2
        .hit("ord_gate45", 0)
        .contains("ord_gate45(0x00000003, 0x4)"));

    let mut sys3 = MockSel::default();
    sys3.ret_ptr("ord_find42", FarPtr(0x00dd_0004));
    sel::ord43_quad3(&mut heap, &mut sys3, 3, 1, 2, 7);
    assert_eq!(
        sys3.names(),
        vec![
            "ord_add45_f7",
            "ord_find42",
            "put35_e4",
            "ord_gate45",
            "ord_sync45",
            "ord_touch44"
        ]
    );
    assert!(sys3
        .hit("ord_gate45", 0)
        .contains("ord_gate45(0x00000003, 0x13)"));
}

#[test]
fn ord43_set_two_fills_both_slots_then_walks_the_count() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let this = rec43_fixture(&mut heap);
    heap.rec43_mut(this).unwrap().set_dword(0xc, 3); // the loop bound
    heap.rec43_mut(this).unwrap().set_far_slot(8, FarPtr(0x00ee_0005));
    sys.ret_ptr("ord_find42", FarPtr(0x00aa_0001));
    sys.ret_ptr("ord48_fill", FarPtr(0x00bb_0002));
    sys.ret_ptr("ord48_fill", FarPtr(0x00bb_0002)); // the r2 slot's fill
    sys.ret_ptr("ord40_get", FarPtr(0x00cc_0003));
    sys.ret_ptr("ord24_get", FarPtr(0x00ee_0005));
    sel::ord43_set_two(&mut heap, &mut sys, this, 0x42);
    // both slots get di at +4 and the Ord48Fill pair at +6
    assert_eq!(sys.fields_w[&(0x00aa_0001, 4)], 0x42);
    assert_eq!(sys.fields_w[&(0x00aa_0001, 6)], 0x00bb_0002);
    assert_eq!(sys.fields_w[&(0x00cc_0003, 4)], 0x42);
    assert_eq!(sys.fields_w[&(0x00cc_0003, 6)], 0x00bb_0002);
    // gate 0x12, then one sync per item, then the touch
    assert!(sys.hit("ord_gate45", 0).contains("ord_gate45(0x00000001, 0x12)"));
    assert_eq!(sys.hits("ord24_get").len(), 3);
    assert_eq!(sys.hits("ord_sync45").len(), 3); // the loop syncs
    assert_eq!(sys.names().last(), Some(&"ord_touch44"));
}

#[test]
fn ord43_chain_threads_the_stale_slot_through_the_near_reload() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    sys.ret_ptr("ord_find42", FarPtr(0x00aa_0001));
    sys.ret("ord12_fetch0641", 0x1234);
    sel::ord43_chain(&mut heap, &mut sys, 9, FarPtr(0x0055_0066));
    // gate(idx,0) -> find -> chain35 -> fetch0641 -> the NEAR fn4 (its
    // own farm order) -> gate 3 -> sync(idx) -> touch
    assert_eq!(
        sys.names(),
        vec![
            "ord12_gate",
            "ord_find42",
            "ord35_chain",
            "ord12_fetch0641",
            "ord_reload45",
            "ord_gate45",
            "ord_sync45",
            "ord_gate45",
            "ord_sync45",
            "ord_touch44"
        ]
    );
    // the parked dx:ax pair rides the NEAR reload as idx
    assert!(sys
        .hit("ord_reload45", 0)
        .contains("ord_reload45(0x00000009, 0x00001234)"));
    // the outer gate 3 after the near call's own gate 7
    assert_eq!(sys.hits("ord_gate45").len(), 2);
    assert!(sys.hit("ord_gate45", 1).contains("ord_gate45(0x00000009, 0x3)"));
}

#[test]
fn ord43_tag_put_selects_the_getter_by_the_tag() {
    let mut heap = Heap::default();
    let mut dg = SelectorDgroup {
        scriptwin_4f4c: FarPtr(0x0011_0022),
        ..Default::default()
    };
    // arm A: t == 2 -> Ord37Get14
    let mut sys = MockSel::default();
    sys.ret("ord12_tag", 2);
    sys.ret_ptr("ord37_get14", FarPtr(0x00aa_0001));
    sys.ret_ptr("ord_find42", FarPtr(0x00cc_0003));
    sel::ord43_tag_put(&mut heap, &mut sys, &mut dg, 5, FarPtr(0x4444_5555));
    assert_eq!(sys.hits("ord37_get15").len(), 0);
    // the handle is the script window +0x1c; the packed r rides the put
    assert!(sys
        .hit("ord37_get14", 0)
        .contains("ord37_get14(0x0011003e, 0x44445555)"));
    assert!(sys
        .hit("ord12_put", 0)
        .contains("ord12_put(0x00aa0001, 0x44445555)"));
    assert_eq!(
        sys.names(),
        vec![
            "ord12_tag",
            "ord37_get14",
            "ord12_put",
            "ord12_gate",
            "ord_find42",
            "ord35_put",
            "ord_reload45",
            "ord_gate45",
            "ord_sync45",
            "ord_gate45",
            "ord_sync45",
            "ord_touch44"
        ]
    );

    // arm B: t != 2 -> Ord37Get15
    let mut sys2 = MockSel::default();
    sys2.ret("ord12_tag", 1);
    sys2.ret_ptr("ord37_get15", FarPtr(0x00bb_0002));
    sys2.ret_ptr("ord_find42", FarPtr(0x00cc_0003));
    sel::ord43_tag_put(&mut heap, &mut sys2, &mut dg, 5, FarPtr(0x4444_5555));
    assert_eq!(sys2.hits("ord37_get14").len(), 0);
    // the gate(idx, 1) between the put and the find
    assert!(sys2
        .hit("ord12_gate", 0)
        .contains("ord12_gate(0x44445555, 0x1)"));
}

#[test]
fn ord43_adopt_adopts_the_literal_row_and_stamps_the_singleton() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut dg = SelectorDgroup {
        cell_2c8c: FarPtr(0x0077_0088),
        ..Default::default()
    };
    let this = rec43_fixture(&mut heap);
    heap.rec43_mut(this).unwrap().set_far_slot(8, FarPtr(0x0099_00aa));
    sel::ord43_adopt(&mut heap, &mut sys, &mut dg, this, 0x2c);
    assert_eq!(sys.names(), vec!["entry_adopt34", "write_word_field"]);
    // ax = [0x2c8c] + 0x1c — the DGROUP literal-address row
    assert!(sys
        .hit("entry_adopt34", 0)
        .contains("entry_adopt34(0x009900aa, 0x007700a4)"));
    // [0x2c8c]->[+0x2c] = tag
    assert_eq!(sys.fields_w[&(0x0077_0088, 0x2c)], 0x2c);
}

#[test]
fn ord43_reset_zeroes_the_index_with_no_externs() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let this = rec43_fixture(&mut heap);
    heap.rec43_mut(this).unwrap().set_word(0x64, 9);
    sel::ord43_reset(&mut heap, this);
    assert!(sys.calls.is_empty());
    assert_eq!(heap.rec43(this).unwrap().word(0x64), 0);
}

#[test]
fn ord43_new_swaps_the_eh_block_and_refunds_the_build_tag() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup {
        build_tag_2106: 0x2c,
        ..Default::default()
    };
    let this = rec43_fixture(&mut heap);
    heap.rec43_mut(this).unwrap().set_dword(0x2c, 0x1122_3344);
    sys.ret("eh_release55", 1);
    sel::ord43_new(&mut heap, &mut sys, &mut tally, &mut dg, this);
    assert_eq!(
        sys.names(),
        vec![
            "ord18_ctor",
            "eh_release55",
            "vt0",
            "far_alloc",
            "ord35_bind",
            "vt_slot34",
            "ord51_init",
            "vt_slot34",
            "ord18_dtor"
        ]
    );
    assert_eq!(tally.0, 1 - 0x19); // the movzx rider + the 66-form refund
    assert!(sys
        .hit("far_alloc", 0)
        .contains(&format!("far_alloc({SZ_EH_68:#x})")));
    assert!(sys
        .hit("ord35_bind", 0)
        .contains("ord35_bind(&obj, 0x2c, 0x00000002)"));
    // the swap + the two vt +0x34 calls + the Ord51Init(-1)
    assert_eq!(heap.rec43(this).unwrap().dword(0x2c), 2);
    assert!(sys
        .hit("ord51_init", 0)
        .contains("ord51_init(0x00000002, 0xffffffff)"));
    assert_eq!(sys.hits("vt_slot34").len(), 2);
    assert!(sys.hit("ord18_dtor", 0).contains("ord18_dtor(&obj, 0x2)"));
}

#[test]
fn ord43_new_with_a_dead_old_block_skips_the_release() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup::default();
    let this = rec43_fixture(&mut heap);
    sel::ord43_new(&mut heap, &mut sys, &mut tally, &mut dg, this);
    assert!(!sys.names().contains(&"eh_release55"));
    assert_eq!(tally.0, -0x19); // only the refund
}

// ------------------------------------------------- band 0x1168 (ord 46)

#[test]
fn ord46_ctor_stamps_the_894_class_and_xfers_the_lookup_row() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let dg = SelectorDgroup::default();
    let p = sel::ord46_ctor(&mut heap, &mut sys, &mut tally, &dg, 0, 7);
    assert_eq!(
        sys.names(),
        vec![
            "far_alloc",
            "find21",
            "concat34_ptr",
            "ins24",
            "read_dword_field",
            "xfer34"
        ]
    );
    let o = heap.class894(p).unwrap();
    assert_eq!(o.word(0), CLASS_894);
    assert_eq!(o.word(2), VT_088C);
    assert_eq!(o.word(0x18), 0x8f0);
    assert_eq!(o.word(0x1a), VT_088C);
    assert_eq!(o.word(0x44), 7);
    // Find21(p, 5, the self-id 1)
    assert!(sys.hit("find21", 0).contains("find21(0x00000001, 0x5,0x1)"));
    assert_eq!(tally.0, 1);
}

#[test]
fn ord46_ctor_alloc_fail_returns_zero_without_the_tally() {
    let mut heap = Heap::default();
    heap.alloc_fails = true;
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let dg = SelectorDgroup::default();
    let p = sel::ord46_ctor(&mut heap, &mut sys, &mut tally, &dg, 0, 7);
    assert_eq!(p, 0);
    assert_eq!(tally.0, 0);
    assert_eq!(sys.names(), vec!["far_alloc"]); // the failed alloc is the only call
}

#[test]
fn ord46_dtor_decrements_first_and_resets_the_stamps() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let p = class894_fixture(&mut heap);
    sel::ord46_dtor(&mut heap, &mut sys, &mut tally, p, 1);
    assert_eq!(tally.0, -1);
    let o = heap.class894(p).unwrap();
    assert_eq!(o.word(0), CLASS_894);
    assert_eq!(o.word(2), VT_088C);
    assert!(sys.hit("cmp34_ptr", 0).contains(&format!("cmp34_ptr(f{p:#x}+0x46, 0x2)")));
    assert!(sys.hit("rel21", 0).contains("rel21(0x00000001, 0x0)"));
    assert!(sys.hit("delete1", 0).contains(&format!("delete1({p:#x})")));

    // the flag-0 arm skips the delete
    let mut sys2 = MockSel::default();
    let mut tally2 = Tally::default();
    sel::ord46_dtor(&mut heap, &mut sys2, &mut tally2, p, 0);
    assert!(sys2.hits("delete1").is_empty());

    // the null arm only decrements
    let mut sys3 = MockSel::default();
    let mut tally3 = Tally::default();
    sel::ord46_dtor(&mut heap, &mut sys3, &mut tally3, 0, 1);
    assert_eq!(sys3.calls.len(), 0);
    assert_eq!(tally3.0, -1);
}

#[test]
fn ord46_assign_news_on_the_null_src_and_copies_the_payload() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let dg = SelectorDgroup::default();
    let dst = class894_fixture(&mut heap);
    heap.class894_mut(dst).unwrap().set_word(0x44, 0x55);
    let r = sel::ord46_assign(&mut heap, &mut sys, &mut tally, &dg, dst, FarPtr::NULL);
    assert_eq!(sys.names()[0], "trio_reg55");
    assert_eq!(sys.names()[1], "far_alloc");
    assert!(sys.names().contains(&"add21"));
    assert_eq!(tally.0, -0x11 + 1); // the ctor's +1 then the −0x11 refund
    assert_eq!(heap.class894(r).unwrap().word(0x44), 0x55); // the payload copy

    // arm B: a non-null src IS the result
    let mut sys2 = MockSel::default();
    let mut tally2 = Tally::default();
    let r2 = sel::ord46_assign(
        &mut heap,
        &mut sys2,
        &mut tally2,
        &dg,
        dst,
        FarPtr(0x00aa_0001),
    );
    assert_eq!(r2, 0xaa0001);
    assert!(!sys2.names().contains(&"far_alloc"));
    assert_eq!(tally2.0, 0);
}

#[test]
fn ord46_pick4_selects_the_form_cell_by_the_payload_range() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let in_range = class894_fixture(&mut heap);
    heap.class894_mut(in_range).unwrap().set_word(0x44, 1000);
    let r = sel::ord46_pick4(&mut heap, &mut sys, in_range, 5);
    assert_eq!(r, DG_2C66 as u32);
    assert_eq!(
        sys.names(),
        vec![
            "trio_reg55",
            "ord46_trio2",
            "ord46_trio0",
            "ord46_trio0",
            "cmp34",
            "cmp34",
            "assign34",
            "cmp34"
        ]
    );

    // below the range -> 0x2c6b; above -> 0x2c6b
    let mut sys2 = MockSel::default();
    let low = class894_fixture(&mut heap);
    heap.class894_mut(low).unwrap().set_word(0x44, 999);
    assert_eq!(sel::ord46_pick4(&mut heap, &mut sys2, low, 0), DG_2C6B as u32);
    let mut sys3 = MockSel::default();
    let high = class894_fixture(&mut heap);
    heap.class894_mut(high).unwrap().set_word(0x44, 0x44c);
    assert_eq!(sel::ord46_pick4(&mut heap, &mut sys3, high, 0), DG_2C6B as u32);
}

#[test]
fn ord46_load7_throws_on_the_minus_one_literal_and_builds_otherwise() {
    let mut heap = Heap::default();
    let this = class894_fixture(&mut heap);
    let src = class894_fixture(&mut heap);

    // THROW PATH: str_lit1's header word -1
    let mut sys = MockSel::default();
    sys.ret("str_lit1", 0xffff);
    sel::ord46_load7(&mut heap, &mut sys, this, FarPtr(0x00bb_0002), src);
    assert_eq!(sys.names(), vec!["str_lit1", "err_fill54", "throw55"]);
    assert!(sys
        .hit("err_fill54", 0)
        .contains("err_fill54(0xfffe0034, 0,0,0,5,-1,0)"));
    assert!(sys
        .hit("throw55", 0)
        .contains(&format!("throw55(0xfffe0034, {:#x})", LIT_1BBF)));

    // BUILD PATH
    let mut sys2 = MockSel::default();
    sys2.ret("str_lit1", 0x1234);
    sel::ord46_load7(&mut heap, &mut sys2, this, FarPtr(0x00bb_0002), src);
    assert_eq!(
        sys2.names(),
        vec!["str_lit1", "concat34", "assign34_ptr", "cmp34_ptr"]
    );
    // StrLit1 rides the 0x2c71 literal cell; [src+0x44] = 0 is the count
    assert!(sys2.hit("str_lit1", 0).contains("str_lit1(&dst, 0x0, 0x00002c71)"));
    // &big rides the [bp-0xb4] frame tag
    assert!(sys2.hit("concat34", 0).contains("concat34(&buf, 0xfffe00b4)"));
    assert!(sys2
        .hit("assign34_ptr", 0)
        .contains(&format!("assign34_ptr(0x00bb0002, {:#010x})", this)));
    assert!(sys2
        .hit("cmp34_ptr", 0)
        .contains("cmp34_ptr(f0xbb0002+0x0, 0x2)"));
}

#[test]
fn ord46_self_id_and_neg17_are_the_render_laws() {
    assert_eq!(sel::ord46_self_id(), 1);
    let mut sys = MockSel::default();
    assert_eq!(sel::ord46_neg17(&mut sys), 0xffff_ffff);
    assert_eq!(sys.names(), vec!["chkstk1"]);
    sel::ord46_chk16(&mut sys);
    assert_eq!(sys.names().last(), Some(&"chkstk1"));
}

#[test]
fn ord46_relay9_sends_the_payload_through_the_world_pair() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut dg = SelectorDgroup {
        world_4f50: 0x2233,
        world_4f52: 0x4444,
        ..Default::default()
    };
    let arg = class894_fixture(&mut heap);
    heap.class894_mut(arg).unwrap().set_word(0x44, 0x66);
    sel::ord46_relay9(&mut heap, &mut sys, &dg, arg);
    assert_eq!(sys.names(), vec!["vt_relay44"]);
    assert!(sys
        .hit("vt_relay44", 0)
        .contains("vt_relay44(0x44442233, 0x00000066, 0x1)"));
}

#[test]
fn ord46_ctor2_throws_when_the_named_object_string_fails() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let dg = SelectorDgroup::default();
    let p = class894_fixture(&mut heap);
    // h = 2 -> the build path
    sys.ret("str_ctor", 2);
    let r = sel::ord46_ctor2(&mut heap, &mut sys, &mut tally, &dg, p, FarPtr(0x00aa_0001), 0);
    assert_eq!(r, p);
    assert_eq!(tally.0, 1);
    assert!(sys
        .hit("str_ctor", 0)
        .contains("str_ctor(f0x1+0x44, 0xfffe000a, 0x00002c7f"));
    // h != 2 -> the throw path (the ord54:0x0eeb second site)
    let mut sys2 = MockSel::default();
    sys2.ret("str_ctor", 3);
    sel::ord46_ctor2(&mut heap, &mut sys2, &mut tally, &dg, p, FarPtr(0x00aa_0001), 0);
    assert_eq!(
        sys2.names(),
        vec![
            "find21",
            "concat34_ptr",
            "read_ptr_field",
            "str_ctor",
            "err_fill54_eeb",
            "throw55"
        ]
    );
    assert!(sys2
        .hit("throw55", 0)
        .contains(&format!("throw55(0xfffe000c, {:#x})", LIT_19D1)));
}

#[test]
fn ord46_trio2_head_and_bodies_run_the_ord34_ladder() {
    let mut sys = MockSel::default();
    sel::ord46_trio2_head(&mut sys, FarPtr(1), 2, FarPtr(3));
    assert_eq!(
        sys.names(),
        vec!["chkstk1", "trio_reg55", "assign34", "assign34_b", "assign34_ptr", "cmp34"]
    );
    let mut sys2 = MockSel::default();
    sel::ord46_trio2_body1(&mut sys2, FarPtr(1), FarPtr(2), FarPtr(3), FarPtr::NULL);
    assert_eq!(
        sys2.names(),
        vec!["chkstk1", "trio_reg55", "concat34", "assign34_ptr", "cmp34"]
    );
    assert!(sys2
        .hit("assign34_ptr", 0)
        .contains("assign34_ptr(0x00000002, 0x00000001)"));
    let mut sys3 = MockSel::default();
    sel::ord46_trio2_body2(&mut sys3, FarPtr(1), FarPtr(2), FarPtr(3), FarPtr::NULL);
    assert!(sys3
        .hit("assign34_ptr", 0)
        .contains("assign34_ptr(0x00000003, 0x00000001)"));
    assert!(sys3.hit("concat34", 0).contains("concat34(&buf, 0x00000002)"));
}

#[test]
fn ord46_ctor13_and_dtor14_run_the_1e_class_registry() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let p = sel::ord46_ctor13(&mut heap, &mut sys, &mut tally, 0);
    assert_eq!(sys.names(), vec!["far_alloc", "ord7_add"]);
    let o = heap.class1e(p).unwrap();
    assert_eq!(o.word(0), CLASS_D1B);
    assert_eq!(o.word(2), VT_0D13);
    assert_eq!(tally.0, 1);
    // non-null arm: no alloc, no registry, no tally
    let mut sys2 = MockSel::default();
    let mut tally2 = Tally::default();
    let r = sel::ord46_ctor13(&mut heap, &mut sys2, &mut tally2, p);
    assert_eq!(r, p);
    assert!(sys2.calls.is_empty());
    assert_eq!(tally2.0, 0);

    let mut sys3 = MockSel::default();
    let mut tally3 = Tally::default();
    sel::ord46_dtor14(&mut heap, &mut sys3, &mut tally3, p, 1);
    assert_eq!(tally3.0, -1);
    assert_eq!(sys3.names(), vec!["ord7_rel", "delete1"]);
    let o = heap.class1e(p).unwrap();
    assert_eq!(o.word(0), CLASS_D1B);
    assert_eq!(o.word(2), VT_0D13);
}

#[test]
fn ord46_set15_asserts_on_the_lookup_miss_and_xfers_on_the_hit() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut dg = SelectorDgroup {
        world_4f50: 0x1234,
        ..Default::default()
    };
    let this = class1e_fixture(&mut heap);

    // MISS: the EH cell as the NULL assert arg
    sel::ord46_set15(&mut heap, &mut sys, &dg, this, 0x77);
    assert_eq!(sys.names(), vec!["lookup38", "null_assert_arg"]);
    assert!(sys.hit("lookup38", 0).contains("lookup38(0x00001234, 0x77)"));
    assert_eq!(heap.class1e(this).unwrap().word(8), 0x77);

    // HIT: Xfer34(this+0xe, [r+8])
    let mut sys2 = MockSel::default();
    sys2.ret_ptr("lookup38", FarPtr(0x00aa_0001));
    sys2.seed_dw(FarPtr(0x00aa_0001), 8, 0x00bb_0002);
    sel::ord46_set15(&mut heap, &mut sys2, &dg, this, 0x77);
    assert_eq!(sys2.names(), vec!["lookup38", "read_dword_field", "xfer34"]);
    assert!(sys2
        .hit("xfer34", 0)
        .contains(&format!("xfer34(f{this:#x}+0xe, 0x00bb0002)")));
}

#[test]
fn ord46_lookup_and_find19_ride_the_dgroup_list_head() {
    let mut sys = MockSel::default();
    let dg = SelectorDgroup {
        list_4f44: 0x1111,
        list_4f46: 0x2222,
        ..Default::default()
    };
    sys.ret_ptr("ins24", FarPtr(0x00aa_0001));
    let r = sel::ord46_lookup(&mut sys, &dg, 0x33);
    assert_eq!(r, FarPtr(0x00aa_0001));
    assert!(sys
        .hit("ins24", 0)
        .contains("ins24(0xc,0x33,0xfffe0006,0x22221111)"));
    sys.ret("find24", 0x44);
    assert_eq!(sel::ord46_find19(&mut sys, &dg), 0x44);
    assert!(sys.hit("find24", 0).contains("find24(0x2222,0x1111)"));
}

// ------------------------------------------------- band 0x1170 (ord 47)

#[test]
fn ord47_ctor_builds_the_scene_and_stamps_the_singleton() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup::default();
    let p = sel::ord47_ctor(&mut heap, &mut sys, &mut tally, &mut dg, 0, FarPtr(0), 1, 2, 3);
    let o = heap.scene47(p).unwrap();
    assert_eq!(o.word(0), SCENE_TAG_2162);
    assert_eq!(o.word(2), SCENE_VT_215A);
    assert_eq!(o.word(0x2c), 4);
    assert_eq!(o.byte(0x2f), 0);
    // THE SEGMENT SINGLETON store
    assert_eq!(dg.cell_2c8c, FarPtr(p));
    // the four Ord12Cell rows
    assert!(sys
        .hit("ord12_cell", 0)
        .contains(&format!("ord12_cell(f{p:#x}+0x5a, 0x14d,0x1469,0x3df,0x3e0,0x3e1)")));
    assert!(sys
        .hit("ord12_cell", 1)
        .contains(&format!("ord12_cell(f{p:#x}+0x64, 0x16c,0x14ca,0x3e2,0x3e3,0x3e4)")));
    assert!(sys
        .hit("ord12_cell", 2)
        .contains(&format!("ord12_cell(f{p:#x}+0x6e, 0x190,0x1bd5,0x3df,0x3e0,0x3e1)")));
    assert!(sys
        .hit("ord12_cell", 3)
        .contains(&format!("ord12_cell(f{p:#x}+0x78, 0x1af,0x1c36,0x3e2,0x3e3,0x3e4)")));
    // the geometry table + the two += 0x32 bumps (all rows)
    assert_eq!(o.word(0xd2), 0x11c + 0x32);
    assert_eq!(o.word(0xe6), 0x11c + 0x32);
    assert_eq!(o.word(0xd4), 0xf); // the second word never bumps
    assert_eq!(o.word(0xb6), 0x15f + 0x32);
    assert_eq!(o.word(0xce), 0x15f + 0x32);
    assert_eq!(o.word(0xb8), 0xe);
    // the APIVTBL +0x34 call reads q+8/q+0xa and carries 0x3b9
    assert!(sys
        .hit("apivtbl34", 0)
        .contains(&format!("apivtbl34(0x0,0x0,{API34_TAG_3B9:#x})")));
    assert_eq!(o.byte(0x4b + 0xe), 0);
    // the two zero loops landed
    assert_eq!(o.dword(0x82), 0);
    assert_eq!(o.dword(0x9e), 0);
    assert_eq!(tally.0, 1);
    // fn11 (stop11) ran inside the ctor (its ord12_y2 arm on the zeros)
    assert!(sys.names().contains(&"apivtbl34"));
    assert_eq!(sys.hits("ord12_y2").len(), 4);
}

#[test]
fn ord47_dtor_walks_both_channels_and_clears_the_singleton() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup::default();
    let p = scene_fixture(&mut heap);
    dg.cell_2c8c = FarPtr(p);
    heap.scene47_mut(p).unwrap().set_far_slot(0x82, FarPtr(0x00aa_0001));
    heap.scene47_mut(p).unwrap().set_far_slot(0x9e + 4, FarPtr(0x00bb_0002));
    sys.ret("eh_release55", 3);
    sys.ret("eh_release55", 3); // loop B's rider
    sel::ord47_dtor(&mut heap, &mut sys, &mut tally, &mut dg, p, 1);
    // the release ladder ran on both nonzero slots (7- and 6-slot walks)
    assert_eq!(sys.hits("eh_release55").len(), 2);
    assert_eq!(sys.hits("vt0").len(), 2);
    assert_eq!(tally.0, -1 + 3 + 3); // the dtor -1 + the two movzx riders
    // THE SINGLETON CLEAR
    assert_eq!(dg.cell_2c8c, FarPtr::NULL);
    // the release ladders: four Ord12Rel + two Ord12Rel2 + the ord48 close
    assert_eq!(sys.hits("ord12_rel").len(), 4);
    assert_eq!(sys.hits("ord12_rel2").len(), 2);
    assert!(sys.names().contains(&"ord48_dtor"));
    assert!(sys.names().contains(&"cmp34_ptr"));
    assert!(sys.names().contains(&"ord48_rel"));
    assert!(sys.names().contains(&"delete1"));
}

#[test]
fn ord47_mute_xes_the_cells_and_stops_every_channel() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup::default();
    let p = scene_fixture(&mut heap);
    dg.cell_2c8c = FarPtr(p); // reset18's walkers ride the singleton
    heap.scene47_mut(p).unwrap().set_word(0x14, 1);
    sel::ord47_mute(&mut heap, &mut sys, &mut tally, &mut dg, p, FarPtr(0x22), FarPtr(0x33));
    assert!(sys.hit("ord48_pair", 0).contains("ord48_pair"));
    assert_eq!(sys.hits("ord12_x").len(), 4);
    // mute's own two stop loops: 6 + 7 slots, two calls each; the
    // reset18 walkers' builds add their stop15_b tails (6 + 7)
    assert_eq!(sys.hits("s13_stop34_b").len(), 13);
    assert_eq!(sys.hits("s13_stop15_b").len(), 13 + 6 + 7);
}

#[test]
fn ord47_resume_gates_the_ping_and_resumes_both_channels() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x14, 1);
    sel::ord47_resume(&mut heap, &mut sys, p, FarPtr(9));
    // the +0x14 == 1 gate armed the ping (Sel11c)
    assert_eq!(sys.hits("ord43_ping2").len(), 1);
    assert!(sys
        .hit("xfer34", 0)
        .contains(&format!("xfer34(f{p:#x}+0x1c, 0x00002cc5)")));
    assert_eq!(sys.hits("ord12_y").len(), 4);
    assert_eq!(sys.hits("s13_stop34_c").len(), 13);
    assert_eq!(sys.hits("s13_stop15_c").len(), 13);
    assert_eq!(sys.names().last(), Some(&"ord48_pair2"));

    // the quiet arm: no ping
    let mut sys2 = MockSel::default();
    heap.scene47_mut(p).unwrap().set_word(0x14, 0);
    sel::ord47_resume(&mut heap, &mut sys2, p, FarPtr(9));
    assert!(sys2.hits("ord43_ping2").is_empty());
}

#[test]
fn ord47_reroute_gates_stop11_on_the_mode() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    sel::ord47_reroute(&mut heap, &mut sys, p, FarPtr(0), 1);
    assert!(sys.calls.is_empty());
    sel::ord47_reroute(&mut heap, &mut sys, p, FarPtr(0), 0);
    assert_eq!(sys.names().last(), Some(&"ord12_y2"));
}

#[test]
fn ord47_world_pair_pings_when_the_world_matches() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut dg = SelectorDgroup {
        world_4f50: 0x50,
        world_4f52: 0x51,
        ..Default::default()
    };
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_byte(0x2f, 0);
    sys.ret_ptr("ord_find42", FarPtr(0x00aa_0001));
    sys.ret_ptr("ord40_get_cad", FarPtr(0x00bb_0002));
    sys.ret_ptr("ord40_get2", FarPtr(0x00aa_0001)); // == r1
    sel::ord47_world_pair(&mut heap, &mut sys, &mut dg, p, FarPtr(7));
    assert_eq!(sys.names()[0], "ord_find42");
    assert!(sys
        .hit("ord_find42", 0)
        .contains("ord_find42(0x00510050, 0x00000000)")); // a=pair (0xaa7/0xaaa), b=0L (0xaa3)
    assert!(sys.names().contains(&"ord43_ping"));
    // the flag-0 arm routes the relay
    assert_eq!(sys.hits("ord42_relay").len(), 1);
    assert!(sys.hits("ord42_extents").is_empty()); // the flag arm is off

    // the flag!=0 arm extents instead
    let mut sys2 = MockSel::default();
    heap.scene47_mut(p).unwrap().set_byte(0x2f, 1);
    heap.scene47_mut(p).unwrap().set_far_slot(0x34, FarPtr(0x0011_0022));
    heap.scene47_mut(p).unwrap().set_far_slot(0x38, FarPtr(0x0033_0044));
    sel::ord47_world_pair(&mut heap, &mut sys2, &mut dg, p, FarPtr(7));
    assert!(sys2.hits("ord42_relay").is_empty());
    assert!(sys2
        .hit("ord42_extents", 0)
        .contains("ord42_extents(0x00510050, 0x00110022, 0x00330044)"));
}

#[test]
fn ord47_scene_assign_set_arm_runs_when_the_world_matches() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup {
        world_4f50: 0x50,
        world_4f52: 0x51,
        build_tag_2106: 0x2c,
        ..Default::default()
    };
    let p = scene_fixture(&mut heap);
    dg.cell_2c8c = FarPtr(p); // reset18's walkers
    heap.scene47_mut(p).unwrap().set_word(0x14, 1);
    sys.ret_ptr("ord_find42", FarPtr(0x00aa_0001));
    sys.ret_ptr("ord40_get2", FarPtr(0x00aa_0001)); // == keep
    sel::ord47_scene_assign(&mut heap, &mut sys, &mut tally, &mut dg, p, FarPtr(0), FarPtr(0));
    // the keep==r arm cleared the state byte -> the Ord42Set arm
    assert_eq!(heap.scene47(p).unwrap().byte(0x2f), 0);
    assert!(sys
        .hit("ord42_set", 0)
        .contains("ord42_set(0x00510050, 0x2c, &buf)"));
    // the extents chain is the != 0 arm — it did NOT run
    assert!(sys.hits("ord42_extents_ref").is_empty());
    // reset18 + stop13 inside the gate; cmp18 last
    assert!(sys.names().contains(&"cmp18"));
    assert!(sys.names().contains(&"ord48_put"));
}

#[test]
fn ord47_scene_assign_extents_arm_runs_when_the_state_sticks() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup {
        world_4f50: 0x50,
        world_4f52: 0x51,
        build_tag_2106: 0x2c,
        ..Default::default()
    };
    let p = scene_fixture(&mut heap);
    dg.cell_2c8c = FarPtr(p);
    heap.scene47_mut(p).unwrap().set_word(0x14, 1);
    heap.scene47_mut(p).unwrap().set_byte(0x2f, 5); // the state that sticks
    sys.ret_ptr("ord_find42", FarPtr(0x00aa_0001));
    sys.ret_ptr("ord40_get2", FarPtr(0x00dd_0004)); // != keep
    sys.ret("extents_a", 0x11);
    sys.ret("extents_b", 0x22);
    sys.ret("extents_a", 0x33); // the &frame pair ([bp-0x38])
    sys.ret("extents_b", 0x44); // ([bp-0x3c])
    sel::ord47_scene_assign(&mut heap, &mut sys, &mut tally, &mut dg, p, FarPtr(0), FarPtr(0));
    // the state byte survives (get2 != keep)
    assert_eq!(heap.scene47(p).unwrap().byte(0x2f), 5);
    // the set arm is the == 0 arm — it did NOT run
    assert!(sys.hits("ord42_set").is_empty());
    // the extents chain: the &scene-fields fill, the &frame pair, the
    // move3, the +1, the sync
    assert!(sys
        .hit("ord42_extents_ref", 0)
        .contains(&format!(
            "ord42_extents_ref(0x00510050, {:#010x}, {:#010x})",
            p + 0x34,
            p + 0x38
        )));
    assert_eq!(heap.scene47(p).unwrap().dword(0x34), 0x11);
    assert_eq!(heap.scene47(p).unwrap().dword(0x38), 0x22);
    assert!(sys
        .hit("ord42_extents_ref", 1)
        .contains("ord42_extents_ref(0x00510050, 0xfffe0038, 0xfffe003c)"));
    assert!(sys
        .hit("ord42_move3", 0)
        .contains("ord42_move3(0x00510050, 0x33,0x12, 0xfffe003c)"));
    assert!(sys
        .hit("ord42_extents", 0)
        .contains("ord42_extents(0x00510050, 0x00000045, 0x00000045)")); // e1 += 1
}

#[test]
fn ord47_scene_assign_quiet_gate_runs_only_the_frame_pair() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x14, 0);
    sel::ord47_scene_assign(&mut heap, &mut sys, &mut tally, &mut dg, p, FarPtr(0), FarPtr(0));
    assert_eq!(sys.names(), vec!["ord18_ctor", "ord48_put", "ord_find42", "cmp18"]);
}

#[test]
fn ord47_stop_pairs_differ_in_their_ord12_arm_and_loop_gates() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    sel::ord47_stop13(&mut heap, &mut sys, p, FarPtr(0));
    assert!(sys
        .hit("apivtbl34", 0)
        .contains(&format!("apivtbl34(0x0,0x0,{API34_TAG_3B9:#x})")));
    assert_eq!(sys.hits("ord12_z").len(), 4);
    // fn10's loops are UNCONDITIONAL
    assert_eq!(sys.hits("s13_stop15_b").len(), 13);
    assert_eq!(heap.scene47(p).unwrap().byte(0x4b + 0xe), 0);

    let mut sys2 = MockSel::default();
    heap.scene47_mut(p).unwrap().set_far_slot(0x82, FarPtr(0x00aa_0001));
    heap.scene47_mut(p).unwrap().set_far_slot(0x9e, FarPtr::NULL); // the quiet slot
    sel::ord47_stop11(&mut heap, &mut sys2, p, FarPtr(0));
    assert!(sys2.hit("apivtbl34", 0).contains("apivtbl34(0x0,0x0,0x1)"));
    assert_eq!(sys2.hits("ord12_y2").len(), 4);
    // fn11's loops are !=0-gated: only the one live 0x82 slot fires
    assert_eq!(sys2.hits("s13_stop15_c").len(), 1);
}

#[test]
fn ord47_move_wraps_the_position_words() {
    let mut heap = Heap::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x10, 0xfff0);
    heap.scene47_mut(p).unwrap().set_word(0x12, 5);
    sel::ord47_move(&mut heap, p, 0x20, 0xffff);
    let o = heap.scene47(p).unwrap();
    assert_eq!(o.word(0x10), 0x10); // wrap
    assert_eq!(o.word(0x12), 4); // wrap
}

#[test]
fn ord47_rel_gate_gates_the_rel_on_the_world_flag() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x14, 0);
    sel::ord47_rel_gate(&mut heap, &mut sys, p, FarPtr(1), FarPtr(2));
    assert!(sys.calls.is_empty());
    heap.scene47_mut(p).unwrap().set_word(0x14, 1);
    sel::ord47_rel_gate(&mut heap, &mut sys, p, FarPtr(1), FarPtr(2));
    assert_eq!(sys.names(), vec!["rel21"]);
    assert!(sys.hit("rel21", 0).contains("rel21(0x00000001, 0x2)"));
}

#[test]
fn ord47_false_stubs_return_zero() {
    assert_eq!(sel::ord47_false13(), 0);
    assert_eq!(sel::ord47_false15(), 0);
}

#[test]
fn ord47_measure_sums_fit_plus_the_two_world_gates() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup {
        scriptwin_4f4c: FarPtr(0x0011_0022),
        ..Default::default()
    };
    let p = scene_fixture(&mut heap);
    dg.cell_2c8c = FarPtr(p); // the fit2 -> world47 -> walker82 walk
    heap.scene47_mut(p).unwrap().set_dword(8, 0x00aa_0001);
    sys.seed_w(FarPtr(0x0011_0022), 0x14, 0); // the world gate reads != 1 -> 0
    sys.ret("ord44_get", 5);
    let r = sel::ord47_measure(&mut heap, &mut sys, &mut tally, &mut dg, p, FarPtr(0), 3);
    // fit returns 1; each world gate returns 0 (the [w2+0x14] != 1 arm)
    assert_eq!(r, 1);
    assert_eq!(sys.hits("ord44_get").len(), 1);
}

#[test]
fn ord47_set50_and_api2c_ride_the_handle_and_the_apivtbl() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(4, 0x3344);
    heap.scene47_mut(p).unwrap().set_word(6, 0x5566);
    heap.scene47_mut(p).unwrap().set_word(0x44, 0x11);
    heap.scene47_mut(p).unwrap().set_word(0x46, 0x22);
    sel::ord47_set50(&mut heap, &mut sys, p, FarPtr(0x99));
    assert!(sys
        .hit("ord50_set", 0)
        .contains("ord50_set(0x3344, 0x00000099, 0x5566)"));
    sel::ord47_api2c(&mut heap, &mut sys, p, 0x77);
    assert_eq!(sys.names().last(), Some(&"apivtbl2c"));
    assert!(sys
        .hit("apivtbl2c", 0)
        .contains("apivtbl2c(0x11,0x22,0x1dab,0x77)"));
    assert_eq!(sys.names()[sys.names().len() - 2], "ord12_cell2");
    // fit = fn18 + 1
    let r = sel::ord47_fit(&mut heap, &mut sys, p, FarPtr(0), 0x88);
    assert_eq!(r, 1);
    assert!(sys
        .hit("apivtbl2c", 1)
        .contains("apivtbl2c(0x11,0x22,0x1dab,0x88)"));
}

#[test]
fn ord47_reset18_zeros_the_counts_and_walks_both_walls() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup::default();
    let p = scene_fixture(&mut heap);
    dg.cell_2c8c = FarPtr(p);
    heap.scene47_mut(p).unwrap().set_word(0x18, 9);
    heap.scene47_mut(p).unwrap().set_word(0x1a, 8);
    heap.scene47_mut(p).unwrap().set_dword(8, 0x00aa_0001);
    sel::ord47_reset18(&mut heap, &mut sys, &mut tally, &mut dg, p, FarPtr(0));
    assert_eq!(heap.scene47(p).unwrap().word(0x18), 0);
    assert_eq!(heap.scene47(p).unwrap().word(0x1a), 0);
    assert!(sys
        .hit("xfer34", 0)
        .contains(&format!("xfer34(f{p:#x}+0x1c, 0x00002cc6)")));
    // Sel13b (walker82) then Sel15 (walker15): the two walker rows +
    // each build's own trio_reg55 (7 + 6)
    assert_eq!(sys.hits("trio_reg55").len(), 2 + 7 + 6);
}

#[test]
fn ord47_forward21_forwards_to_set50() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(4, 7);
    sel::ord47_forward21(&mut heap, &mut sys, p, FarPtr(9), 3);
    assert_eq!(sys.names(), vec!["ord50_set"]);
}

#[test]
fn ord47_ping43_routes_the_key_and_the_state_word() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_dword(8, 0x00aa_0001);
    heap.scene47_mut(p).unwrap().set_word(0x2c, 4);
    sel::ord47_ping43(&mut heap, &mut sys, p, FarPtr(0));
    assert_eq!(sys.names(), vec!["ord43_ping2"]);
    assert!(sys
        .hit("ord43_ping2", 0)
        .contains(&format!("ord43_ping2(0x00aa0001, f{p:#x}+0x1c, 0x4)")));
}

#[test]
fn ord47_sel_siblings_drive_the_singleton_with_their_gate_ids() {
    let mut heap = Heap::default();
    // THE RP0667 LAW: seven setter siblings, gate ids 0..6, flag 1 —
    // each walks the singleton via fn50 (the find first; the miss arm
    // exits with exactly the one find)
    let p = scene_fixture(&mut heap);
    let setters: [fn(&mut Heap, &mut MockSel, &mut SelectorDgroup); 7] = [
        sel::ord47_sel23,
        sel::ord47_sel24,
        sel::ord47_sel25,
        sel::ord47_sel26,
        sel::ord47_sel27,
        sel::ord47_sel28,
        sel::ord47_sel29,
    ];
    for f in setters {
        let mut s = MockSel::default();
        let mut d = SelectorDgroup {
            cell_2c8c: FarPtr(p),
            ..Default::default()
        };
        f(&mut heap, &mut s, &mut d);
        // the find203d miss walk: the [q+4] bound, the node, the id read
        assert_eq!(s.names(), vec!["read_dword_field", "ord24_node", "read_word_field"]);
    }
    // the six forwarder siblings -> fn37 (hit38's count first)
    let forwarders: [fn(&mut Heap, &mut MockSel, &mut SelectorDgroup); 6] = [
        sel::ord47_sel30,
        sel::ord47_sel31,
        sel::ord47_sel32,
        sel::ord47_sel33,
        sel::ord47_sel34,
        sel::ord47_sel35,
    ];
    for f in forwarders {
        let mut s = MockSel::default();
        let mut d = SelectorDgroup {
            cell_2c8c: FarPtr(p),
            ..Default::default()
        };
        f(&mut heap, &mut s, &mut d);
        assert_eq!(s.names()[0], "ord48_count"); // hit38's top read
        assert_eq!(s.calls.len(), 1); // the idx == -1 early out
    }
}

#[test]
fn ord47_scroll_engine_snaps_clamps_and_reposts() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x1a, 100);
    // cb1 ax = 79: 79/6*6 = 78 < 106 -> the resnap arm stores 78
    sys.ret_cb(79);
    sys.ret_cb(79);
    sel::ord47_scroll(
        &mut heap,
        &mut sys,
        FieldAddr::of(p).add(0x1a),
        1,
        6,
        CB_WALKER15,
        CB_TOP,
    );
    // add arm: 100 + 6 = 106; snap 78 < 106 -> cb1 again + store 78
    assert_eq!(heap.scene47(p).unwrap().word(0x1a), 78);
    assert_eq!(sys.names(), vec!["far_callback", "far_callback", "far_callback"]);
    assert!(sys
        .hit("far_callback", 0)
        .contains(&format!("far_callback({:#010x})", CB_WALKER15.0)));
    assert!(sys
        .hit("far_callback", 2)
        .contains(&format!("far_callback({:#010x})", CB_TOP.0)));

    // the sub arm + the no-resnap arm
    let mut sys2 = MockSel::default();
    heap.scene47_mut(p).unwrap().set_word(0x1a, 10);
    sys2.ret_cb(300); // 300/7*7 = 294 >= 3 -> no resnap
    sys2.ret_cb(0);
    sel::ord47_scroll(
        &mut heap,
        &mut sys2,
        FieldAddr::of(p).add(0x1a),
        0,
        7,
        CB_WALKER82,
        CB_TOP2101,
    );
    // 10 - 7 = 3; snap 294 > 3 -> the value stays 3
    assert_eq!(heap.scene47(p).unwrap().word(0x1a), 3);
}

#[test]
fn ord47_scroll_engine_clamps_negatives_to_zero() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x1a, 3); // 3 - 7 = -4
    sys.ret_cb(49); // 49/7*7 = 49 >= -4 -> no resnap
    sys.ret_cb(0);
    sel::ord47_scroll(
        &mut heap,
        &mut sys,
        FieldAddr::of(p).add(0x1a),
        0,
        7,
        CB_WALKER82,
        CB_TOP2101,
    );
    // the clamp: -4 -> 0
    assert_eq!(heap.scene47(p).unwrap().word(0x1a), 0);
}

#[test]
fn ord47_select_walks_busy_channels_and_routes_the_pick() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x1a, 20); // fn46 count
    heap.scene47_mut(p).unwrap().set_dword(8, 0x00aa_0001);
    for si in 0..3u16 {
        heap.scene47_mut(p).unwrap().set_far_slot(0x9e + si * 4, FarPtr(0x10 + si as u32));
    }
    sys.ret("ord48_count", 100); // top 99; t = 110 > 32 -> idx = 0x20
    sys.ret("s13_busy", 1); // slot 0 busy
    sel::ord47_select(&mut heap, &mut sys, p, 1);
    // the busy walk stopped slot 0
    assert!(sys
        .hit("s13_stop56", 0)
        .contains("s13_stop56(0x00000010, 0x0)"));
    // the selected slot got the flag arm
    assert!(sys
        .hit("s13_stop56", 1)
        .contains("s13_stop56(0x00000011, 0x1)"));
    // the ord43 route with the key + idx (20 + 1 + 0xb = 0x20)
    assert!(sys
        .hit("ord43_route", 0)
        .contains("ord43_route(0x00aa0001, 0x00000020)"));
}

#[test]
fn ord47_select_out_of_range_returns_without_a_route() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x1a, 0);
    sys.ret("ord48_count", 1); // top 0; t = 11 <= 0 + 0 + 0xb = 11 -> -1
    sel::ord47_select(&mut heap, &mut sys, p, 0);
    assert_eq!(sys.names(), vec!["ord48_count"]);
    assert!(!sys.names().contains(&"ord43_route"));
}

#[test]
fn ord47_scroll39_41_and_grow52_54_pass_their_law_cells() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x1a, 12);
    heap.scene47_mut(p).unwrap().set_word(0x18, 14);
    sys.ret_cb(0);
    sys.ret_cb(0);
    sel::ord47_scroll39(&mut heap, &mut sys, p);
    // 12 - 6 = 6; cb ax 0 -> snap 0 < 6 -> resnap + store 0
    assert_eq!(heap.scene47(p).unwrap().word(0x1a), 0);
    assert!(sys
        .hit("far_callback", 0)
        .contains(&format!("far_callback({:#010x})", CB_WALKER15.0)));

    let mut sys2 = MockSel::default();
    heap.scene47_mut(p).unwrap().set_word(0x1a, 12);
    sys2.ret_cb(600); // 600/6*6 = 600 >= 18 -> no resnap
    sys2.ret_cb(0);
    sel::ord47_scroll41(&mut heap, &mut sys2, p);
    assert_eq!(heap.scene47(p).unwrap().word(0x1a), 18);

    let mut sys3 = MockSel::default();
    sys3.ret_cb(700); // 700/7*7 = 700 >= 7 -> no resnap
    sys3.ret_cb(0);
    sel::ord47_grow52(&mut heap, &mut sys3, p);
    assert_eq!(heap.scene47(p).unwrap().word(0x18), 7); // 14 - 7

    // grow54: 7 + 7 = 14; cb 0 -> snap 0 < 14 -> resnap + store 0
    let mut sys4 = MockSel::default();
    sys4.ret_cb(0);
    sys4.ret_cb(0);
    sel::ord47_grow54(&mut heap, &mut sys4, p);
    assert_eq!(heap.scene47(p).unwrap().word(0x18), 0);
}

#[test]
fn ord47_wrappers_route_through_the_singleton() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut dg = SelectorDgroup::default();
    let p = scene_fixture(&mut heap);
    dg.cell_2c8c = FarPtr(p);
    heap.scene47_mut(p).unwrap().set_word(0x1a, 100);
    sys.ret_cb(600); // scroll39 = the SUB arm: 100 - 6 = 94; snap >= 94
    sys.ret_cb(0);
    sel::ord47_wrap38(&mut heap, &mut sys, &mut dg);
    assert_eq!(heap.scene47(p).unwrap().word(0x1a), 94);
    sys.ret_cb(600);
    sys.ret_cb(0);
    sel::ord47_wrap40(&mut heap, &mut sys, &mut dg);
    assert_eq!(heap.scene47(p).unwrap().word(0x1a), 100); // 94 + 6
    heap.scene47_mut(p).unwrap().set_word(0x18, 100);
    sys.ret_cb(700); // grow52 = the SUB arm: 100 - 7 = 93; snap >= 93
    sys.ret_cb(0);
    sel::ord47_wrap51(&mut heap, &mut sys, &mut dg);
    assert_eq!(heap.scene47(p).unwrap().word(0x18), 93);
    sys.ret_cb(700);
    sys.ret_cb(0);
    sel::ord47_wrap53(&mut heap, &mut sys, &mut dg);
    assert_eq!(heap.scene47(p).unwrap().word(0x18), 100); // 93 + 7
}

#[test]
fn ord47_hit_formulas_match_the_counts_and_bounds() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x1a, 20); // fn46
    heap.scene47_mut(p).unwrap().set_word(0x18, 30); // fn61
    sys.ret("ord48_count", 100); // fn45 top = 99
    sys.ret("ord48_count", 100); // the standalone top re-read
    sys.ret("ord14_count", 50); // fn60 top2101 = 49
    // hit38: 20 + x + 0xb vs 99 + 0xb
    assert_eq!(sel::ord47_hit38(&mut heap, &mut sys, p, 1), 32);
    assert_eq!(sel::ord47_cnt(&mut heap, p), 20);
    assert_eq!(sel::ord47_top(&mut sys), 99);
    // hit2010: 30 + x + 1
    assert_eq!(sel::ord47_hit2010(&mut heap, p, 3), 34);
    assert_eq!(sel::ord47_cnt2122(&mut heap, p), 30);
    assert_eq!(sel::ord47_top2101(&mut sys), 49);
}

#[test]
fn ord47_hit38_returns_minus_one_when_the_top_catches_up() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x1a, 5);
    sys.ret("ord48_count", 200); // top 199; t = 210 > 5+0+0xb=16 -> ok
    assert_eq!(sel::ord47_hit38(&mut heap, &mut sys, p, 0), 16);
    sys.ret("ord48_count", 1); // top 0; t = 11 <= 16 -> -1
    assert_eq!(sel::ord47_hit38(&mut heap, &mut sys, p, 0), 0xffff);
}

#[test]
fn ord47_world47_gates_on_the_script_window_and_its_flag() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup::default();
    let p = scene_fixture(&mut heap);
    // [0x4f4c] == 0 -> the exit block
    assert_eq!(
        sel::ord47_world(&mut heap, &mut sys, &mut tally, &mut dg, p, FarPtr(0), 0),
        0
    );
    assert!(sys.calls.is_empty());
    // [w2+0x14] != 1 -> 0
    dg.scriptwin_4f4c = FarPtr(0x00aa_0001);
    sys.seed_w(FarPtr(0x00aa_0001), 0x14, 2);
    assert_eq!(
        sel::ord47_world(&mut heap, &mut sys, &mut tally, &mut dg, p, FarPtr(0), 0),
        0
    );
    // == 1 -> walker82 + api2c + 1
    dg.cell_2c8c = FarPtr(p); // walker82's singleton
    sys.seed_w(FarPtr(0x00aa_0001), 0x14, 1);
    assert_eq!(
        sel::ord47_world(&mut heap, &mut sys, &mut tally, &mut dg, p, FarPtr(9), 0),
        1
    );
    assert!(sys.names().contains(&"trio_reg55")); // walker82 ran
    assert!(sys.names().contains(&"apivtbl2c"));
    assert!(sys.hit("apivtbl2c", 0).contains("apivtbl2c(0x0,0x0,0x1dab,0x9)"));
}

#[test]
fn ord47_hitwalk_resets_the_want_and_drains_the_grow_loop() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    // [r+0x17] = 5: the scan (hit2010 = 3..9) misses it, so f stays
    // false and the grow loop runs (the == 0 arm would skip it)
    sys.seed_w(FarPtr(0x00cc_0003), 0x17, 5);
    heap.scene47_mut(p).unwrap().set_word(0x18, 2); // the grow loop bound
    heap.scene47_mut(p).unwrap().set_dword(8, 0x00aa_0001);
    sel::ord47_hitwalk(&mut heap, &mut sys, p, FarPtr(0x00cc_0003));
    // the grow loop ran until +0x18 hit 0 (grow52's scroll subtracts 7
    // per pass through the engine, then the clamp holds 0)
    assert_eq!(heap.scene47(p).unwrap().word(0x18), 0);
    assert!(sys.hits("far_callback").len() >= 2); // the engine's callbacks ran
    // the find loop called find203d (its Ord24Node walks)
    assert!(sys.names().contains(&"ord24_node"));
}

#[test]
fn ord47_state49_clears_the_state_when_the_world_matches() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let dg = SelectorDgroup {
        world_4f50: 0x50,
        world_4f52: 0x51,
        ..Default::default()
    };
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_dword(8, 0x00aa_0001);
    sys.ret_ptr("ord_find42", FarPtr(0x00bb_0002));
    sys.ret_ptr("ord40_get2", FarPtr(0x00bb_0002)); // == r
    sel::ord47_state49(&mut heap, &mut sys, &dg, p, 5);
    assert_eq!(heap.scene47(p).unwrap().byte(0x2f), 0); // the clear wins

    // the mismatch arm keeps st
    let mut sys2 = MockSel::default();
    sys2.ret_ptr("ord_find42", FarPtr(0x00bb_0002));
    sys2.ret_ptr("ord40_get2", FarPtr(0x00dd_0004));
    sel::ord47_state49(&mut heap, &mut sys2, &dg, p, 5);
    assert_eq!(heap.scene47(p).unwrap().byte(0x2f), 5);
}

#[test]
fn ord47_toggle_runs_the_busy_flag_matrix() {
    let mut heap = Heap::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_dword(8, 0x00aa_0001);
    heap.scene47_mut(p).unwrap().set_far_slot(0x82, FarPtr(0x00bb_0002));
    let q = FarPtr(0x00aa_0009); // q = [this+8] + 8

    // miss: find203d returns 0 -> out (the walk hits the bound)
    let mut s0 = MockSel::default();
    s0.seed_dw(q, 4, 1);
    s0.ret_ptr("ord24_node", FarPtr(0x00ee_0005));
    s0.seed_w(FarPtr(0x00ee_0005), 0x17, 9);
    sel::ord47_toggle(&mut heap, &mut s0, p, 0, 1);
    assert_eq!(s0.hits("ord24_node").len(), 2);
    assert!(!s0.names().contains(&"s13_stop56"));

    // busy + flag=1 -> stop56(0) + Ord43Go
    let mut s1 = MockSel::default();
    seed_find_hit(&mut s1, q, FarPtr(0x00cc_0003), 1); // want = 0+0+1
    s1.ret("s13_busy", 1);
    sel::ord47_toggle(&mut heap, &mut s1, p, 0, 1);
    assert!(s1
        .hit("s13_stop56", 0)
        .contains("s13_stop56(0x00bb0002, 0x0)"));
    assert!(s1
        .hit("ord43_go", 0)
        .contains("ord43_go(0x00aa0001, 0x00cc0003)"));

    // busy + flag=0 -> nothing but the find + the busy probe
    let mut s2 = MockSel::default();
    seed_find_hit(&mut s2, q, FarPtr(0x00cc_0003), 1);
    s2.ret("s13_busy", 1);
    sel::ord47_toggle(&mut heap, &mut s2, p, 0, 0);
    assert!(!s2.names().contains(&"s13_stop56"));

    // quiet -> stop56(1) + Ord43Go2
    let mut s3 = MockSel::default();
    seed_find_hit(&mut s3, q, FarPtr(0x00cc_0003), 1);
    s3.ret("s13_busy", 0);
    sel::ord47_toggle(&mut heap, &mut s3, p, 0, 1);
    assert!(s3
        .hit("s13_stop56", 0)
        .contains("s13_stop56(0x00bb0002, 0x1)"));
    assert!(s3
        .hit("ord43_go2", 0)
        .contains("ord43_go2(0x00aa0001, 0x00cc0003)"));
}

#[test]
fn ord47_find203d_scans_to_the_match_and_misses_cleanly() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_dword(8, 0x00aa_0001); // q = 9
    let q = FarPtr(0x00aa_0009);
    // want = hit2010(0) = cnt(0x18=0) + 0 + 1 = 1
    sys.seed_dw(q, 4, 2); // the bound
    sys.ret_ptr("ord24_node", FarPtr(0x00ee_0005));
    sys.ret_ptr("ord24_node", FarPtr(0x00ff_0006));
    sys.ret_ptr("ord24_node", FarPtr(0x00ff_0006)); // the found refetch
    sys.seed_w(FarPtr(0x00ff_0006), 0x17, 1); // node 1's id == want
    let r = sel::ord47_find203d(&mut heap, &mut sys, p, 0);
    assert_eq!(r, FarPtr(0x00ff_0006));
    assert_eq!(sys.hits("ord24_node").len(), 3); // the scan + the found refetch

    // MISS: no node matches, the bound stops the walk
    let mut sys2 = MockSel::default();
    sys2.seed_dw(q, 4, 1);
    sys2.ret_ptr("ord24_node", FarPtr(0x00ee_0005));
    sys2.ret_ptr("ord24_node", FarPtr(0x00ee_0007));
    sys2.seed_w(FarPtr(0x00ee_0005), 0x17, 9);
    sys2.seed_w(FarPtr(0x00ee_0007), 0x17, 9);
    let r2 = sel::ord47_find203d(&mut heap, &mut sys2, p, 0);
    assert_eq!(r2, FarPtr::NULL);
    assert_eq!(sys2.hits("ord24_node").len(), 2);
}

#[test]
fn ord47_rect_tests_the_world_rect_against_the_channel() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_dword(8, 0x00aa_0001);
    let q = FarPtr(0x00aa_0009);

    // miss: rr == 0 -> 0, no test
    let mut s0 = MockSel::default();
    s0.seed_dw(q, 4, 1);
    s0.ret_ptr("ord24_node", FarPtr(0x00ee_0005));
    s0.ret_ptr("ord24_node", FarPtr(0x00ee_0007));
    s0.seed_w(FarPtr(0x00ee_0005), 0x17, 99);
    s0.seed_w(FarPtr(0x00ee_0007), 0x17, 99);
    assert_eq!(sel::ord47_rect(&mut heap, &mut s0, p, 0), 0);
    assert!(!s0.names().contains(&"ord5_test"));

    // hit: ord5_test([w+0x54], rr) != -1 -> 1
    let mut s1 = MockSel::default();
    seed_find_hit(&mut s1, q, FarPtr(0x00ff_0006), 1);
    s1.ret_ptr("ord_find42", FarPtr(0x00bb_0002)); // w
    s1.ret("ord5_test", 3);
    assert_eq!(sel::ord47_rect(&mut heap, &mut s1, p, 0), 1);
    assert!(s1
        .hit("ord5_test", 0)
        .contains("ord5_test(f0xbb0002+0x54, 0x00ff0006)"));

    // the -1 test result -> 0
    let mut s2 = MockSel::default();
    seed_find_hit(&mut s2, q, FarPtr(0x00ff_0006), 1);
    s2.ret_ptr("ord_find42", FarPtr(0x00bb_0002));
    s2.ret("ord5_test", 0xffff);
    assert_eq!(sel::ord47_rect(&mut heap, &mut s2, p, 0), 0);
}

#[test]
fn ord47_walker15_releases_zeroes_and_rebuilds_the_six_channels() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup::default();
    let p = scene_fixture(&mut heap);
    dg.cell_2c8c = FarPtr(p);
    heap.scene47_mut(p).unwrap().set_far_slot(0x9e, FarPtr(0x00aa_0001));
    heap.scene47_mut(p).unwrap().set_word(0x1a, 4); // hit38's count
    sys.ret("eh_release55", 2);
    sel::ord47_walker15(&mut heap, &mut sys, &mut tally, &mut dg);
    // the live slot: release + vt0 + the zero store
    assert_eq!(sys.hits("eh_release55").len(), 1);
    assert_eq!(sys.hits("vt0").len(), 1);
    assert!(sys
        .hit("eh_release55", 0)
        .contains("eh_release55(0x00aa0001) = 2"));
    // the tally: the release rider + build43's −3 refund per build (6)
    assert_eq!(tally.0, 2 - 18);
    // the zeroed slot is immediately rebuilt: build43(si=0) stored the
    // first New(0x15) node (heap handle 2) back into +0x9e
    assert_eq!(heap.scene47(p).unwrap().far_slot(0x9e), FarPtr(2));
    // build43 ran on EVERY si (6 builds), each storing a 0x15 node
    assert_eq!(sys.hits("far_alloc").len(), 6);
    assert_eq!(sys.hits("s13_stop34_d").len(), 6);
    assert_eq!(sys.hits("s13_stop15_b").len(), 6);
}

#[test]
fn ord47_walker82_releases_zeroes_and_rebuilds_the_seven_channels() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let mut dg = SelectorDgroup::default();
    let p = scene_fixture(&mut heap);
    dg.cell_2c8c = FarPtr(p);
    heap.scene47_mut(p).unwrap().set_far_slot(0x82 + 4, FarPtr(0x00bb_0002));
    heap.scene47_mut(p).unwrap().set_word(0x18, 4); // hit2010's count
    sys.ret("eh_release55", 1);
    sys.ret("ord14_count", 3); // top2101 = 2; idx 5 >= 2 -> the rel2 arm
    sys.ret_ptr("s13_rel2", FarPtr(0x00cc_0003));
    sys.seed_w(FarPtr(0x00cc_0003), 8, 2); // the rel2 node's word
    sel::ord47_walker82(&mut heap, &mut sys, &mut tally, &mut dg);
    assert_eq!(sys.hits("eh_release55").len(), 1);
    assert_eq!(tally.0, 1 - 21); // the rider + 7 builds' refunds
    // the zeroed slot is rebuilt: build57(si=1) stored the second node
    assert_eq!(heap.scene47(p).unwrap().far_slot(0x82 + 4), FarPtr(3));
    assert_eq!(sys.hits("far_alloc").len(), 7);
    // the first build priced the ×0x3e8 deltas (the rel2 node's word 2)
    assert!(sys
        .hit("s13_build", 0)
        .contains("s13_build(0x00000002, 0x00000000, 2000,2001,2001,"));
}

#[test]
fn ord47_build43_defaults_and_the_match_read() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let dg = SelectorDgroup {
        lit_2cac: [0x77, 0, 0, 0, 0, 0, 0x99],
        ..Default::default()
    };
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x1a, 4);
    heap.scene47_mut(p).unwrap().set_dword(0xd2, 0x150); // geom row 0
    heap.scene47_mut(p).unwrap().set_dword(8, 0x00aa_0001);

    // DEFAULT ARM: idx == -1 (top catches up) -> flags 0, 5/5/6
    sys.ret("ord48_count", 1); // top 0; t=11 <= 4+0+0xb=15 -> -1
    sel::ord47_build43(&mut heap, &mut sys, &mut tally, &dg, p, 0);
    assert_eq!(sys.names()[0], "trio_reg55");
    assert!(sys.hit("far_alloc", 0).contains("far_alloc(0x15)"));
    assert!(sys
        .hit("s13_build", 0)
        .contains("s13_build(0x00000002, 0x00000000, 5,6,5,336,119,0x77)"));
    assert_eq!(tally.0, -3); // the −3 refund
    assert!(sys.hits("s13_stop56").is_empty()); // f1 == 0
    assert_eq!(sys.names().last(), Some(&"s13_stop15_b"));
    assert_eq!(heap.scene47(p).unwrap().far_slot(0x9e), FarPtr(2));

    // MATCH ARM: idx != -1 -> s13_rel + the find + the match read +
    // the ×0xa deltas
    let mut sys2 = MockSel::default();
    let mut tally2 = Tally::default();
    heap.scene47_mut(p).unwrap().set_word(0x1a, 20);
    sys2.ret("ord48_count", 100); // top 99 -> idx = 20+0+0xb = 31
    sys2.ret_ptr("s13_rel", FarPtr(0x00cc_0003)); // the old node
    sys2.ret_ptr("ord_find42", FarPtr(0x00bb_0002)); // r
    sys2.seed_p(FarPtr(0x00bb_0002), 0x64, FarPtr(0x00dd_0004));
    sys2.seed_w(FarPtr(0x00dd_0004), 4, 31); // == idx -> match
    sys2.seed_w(FarPtr(0x00cc_0003), 8, 7); // the old node's word
    sel::ord47_build43(&mut heap, &mut sys2, &mut tally2, &dg, p, 0);
    // d1 = 7*0xa+3 = 73, d2 = 72, d3 = 73; lit row 6? no — row 0 = 0x77
    assert!(sys2
        .hit("s13_build", 0)
        .contains("s13_build(0x00000003, 0x00000000, 72,73,73,336,119,0x77)"));
    // f2 = 1 -> the stop56 carried it
    assert!(sys2
        .hit("s13_stop56", 0)
        .contains("s13_stop56(0x00000003, 0x1)"));
}

#[test]
fn ord47_build57_takes_the_3e8_deltas_or_the_defaults() {
    let mut heap = Heap::default();
    let mut sys = MockSel::default();
    let mut tally = Tally::default();
    let dg = SelectorDgroup {
        lit_2c90: [0x55, 0, 0, 0, 0, 0, 0x66],
        ..Default::default()
    };
    let p = scene_fixture(&mut heap);
    heap.scene47_mut(p).unwrap().set_word(0x18, 4);
    heap.scene47_mut(p).unwrap().set_dword(0xb6, 0x191); // geom row 0

    // DEFAULT ARM: idx < lim -> 8/7/8
    sys.ret("ord14_count", 30); // lim = 29; idx = 4+0+1 = 5 < 29
    sel::ord47_build57(&mut heap, &mut sys, &mut tally, &dg, p, 0);
    assert!(sys
        .hit("s13_build", 0)
        .contains("s13_build(0x00000002, 0x00000000, 7,8,8,401,85,0x55)"));
    assert!(sys.hits("s13_stop56").is_empty());
    assert_eq!(heap.scene47(p).unwrap().far_slot(0x82), FarPtr(2));

    // REL2 ARM: idx >= lim -> s13_rel2 + the ×0x3e8+1/0/+1 deltas +
    // the gated stop56(nd, rect55)
    let mut sys2 = MockSel::default();
    let mut tally2 = Tally::default();
    heap.scene47_mut(p).unwrap().set_word(0x18, 40); // idx = 41
    sys2.ret("ord14_count", 3); // lim = 2 < 41
    sys2.ret_ptr("s13_rel2", FarPtr(0x00cc_0003));
    sys2.seed_w(FarPtr(0x00cc_0003), 8, 3); // 3*0x3e8 = 3000
    // rect55's own find: miss (id != want) -> stop56 carries 0
    sys2.seed_dw(FarPtr(0x00aa_0009), 4, 1);
    sys2.ret_ptr("ord24_node", FarPtr(0x00ee_0005));
    sys2.ret_ptr("ord24_node", FarPtr(0x00ee_0007));
    sys2.seed_w(FarPtr(0x00ee_0005), 0x17, 99);
    sys2.seed_w(FarPtr(0x00ee_0007), 0x17, 99);
    sel::ord47_build57(&mut heap, &mut sys2, &mut tally2, &dg, p, 0);
    assert!(sys2
        .hit("s13_build", 0)
        .contains("s13_build(0x00000003, 0x00000000, 3000,3001,3001,401,85,0x55)"));
    assert!(sys2
        .hit("s13_stop56", 0)
        .contains("s13_stop56(0x00000003, 0x0)")); // rect55's 0
}
