//! Wave-1 src2 model gates (ticket SRC2-GATES): the mock hosts over the
//! `hwh-logic` ports of bands 0x10e8/0x1110/0x1138 (actor), 0x1130
//! (script_exec) and 0x1108+0x1160 (textlist). Every gate asserts the C's
//! observable behavior — field values, call ORDER, counters — never just
//! that a call returns. Cites are the src2 module + the in-span offset the
//! ported body carries (see each fn's law comment). The mocks are emitted
//! mechanically from the trait signatures (generator: /tmp/gen_mocks.py).
#![allow(dead_code, clippy::type_complexity, clippy::too_many_arguments)]

use hwh_logic::actor::FarPtr;
use std::collections::VecDeque;



/// A NUL-terminated render of a byte buffer/slice (the C's far strings).
pub fn fmt_txt(b: &[u8]) -> String {
    let end = b.iter().position(|&c| c == 0).unwrap_or(b.len());
    String::from_utf8_lossy(&b[..end]).to_string()
}

/// Pop the next scripted value, else the type default.
pub fn next<T: Default>(q: &mut VecDeque<T>) -> T {
    q.pop_front().unwrap_or_default()
}

/// Pop the next scripted value, else the supplied default.
pub fn next_or<T>(q: &mut VecDeque<T>, d: T) -> T {
    q.pop_front().unwrap_or(d)
}

/// The recorded shape of a far pointer — the C's seg:off pair.
pub fn fmt_fp(p: u32) -> String {
    format!("{p:#010x}")
}

/// The recorded shape of a struct reference — the C passes these by
/// pointer, so the record keeps the object's leading tag field (the vt/stamp
/// cell) and drops the payload: `Script { vt: 0…}`, `Local { body: [0…]}`.
pub fn fmt_dbg<T: core::fmt::Debug>(x: T) -> String {
    let s = format!("{x:?}");
    match s.find(',').or_else(|| s.find('}')) {
        Some(i) => s[..i].to_string() + "…}",
        None => s,
    }
}

/// The recorded shape of a WORD block (the C's far fmt-arg arrays, the
/// scanner's output rec, the API slot 0x138 record).
pub fn fmt_words(w: &[u16]) -> String {
    let joined = w
        .iter()
        .map(|v| format!("{v:#x}"))
        .collect::<Vec<_>>()
        .join(",");
    format!("<{joined}>")
}


/// The recorded shape of an expression handle (the C's gExpr / step-list
/// `dx:ax` pair: ds:0x4f50:[0x6a] renders 0x4f50006a).
pub fn fmt_expr(r: &ExprRef) -> String {
    format!("{:#x}", r.0)
}

/// The recorded shape of an item handle (ScriptArmItem/SO05A8 stepItem).
pub fn fmt_item(r: &ItemRef) -> String {
    format!("{:#x}", r.0)
}

/// The recorded shape of a list header — its dword cells plus the count
/// (the C's +0x04 cell count, which the append laws write).
pub fn fmt_lst(l: &FarList) -> String {
    let joined = l.cells
        .iter()
        .map(|c| format!("{c:#x}"))
        .collect::<Vec<_>>()
        .join(",");
    let count = l.count;
    format!("[{joined}]n={count:#x}")
}

/// The recorded shape of a 14-byte menu/text cell — its payload bytes
/// with the C's zero tail trimmed.
pub fn fmt_cell(c: &MenuCell) -> String {
    let last = c.0.iter().rposition(|&b| b != 0).map_or(0, |i| i + 1);
    let mut s = String::new();
    for b in &c.0[..last] {
        s.push_str(&format!("{b:02x}"));
    }
    s
}

/// The C's fresh FarAlloc(0x10) text object, pre-TextListInit stores.
pub fn empty_text() -> TextList {
    TextList {
        vt: TXT_VT,
        len: 0,
        buf: vec![0; 1],
        cap: 1,
    }
}

use hwh_logic::actor::{Actor, Buf57, Buffer, CastRow, CellRec, ErrRec, Far, FarList, FmtBuf, MenuCell, Obj, Pair14, Rec36, Rec48, RowScan, ScanFields, ScanHead, Scene, Scratch, Script, Sel, Sprite46, Sys, TextRec, VtHead};

/// The recording mock of `Sys` (generator: /tmp/gen_mocks.py).
/// Every method pushes a canonical `name(args)` record, then hands out
/// its own scripted FIFO value, falling back to the type default (0 /
/// None / FarPtr(0); bool probes default true).
#[derive(Default)]
pub struct MockSys {
    /// The ordered call log — one `name(args)` entry per extern.
    pub calls: Vec<String>,
    pub ret_bond12: VecDeque<FarPtr>,
    pub ret_count12: VecDeque<u16>,
    pub ret_eh_tally55: VecDeque<i32>,
    pub ret_entry_query: VecDeque<Option<MenuCell>>,
    pub ret_f12_0641: VecDeque<u32>,
    pub ret_f12_066b: VecDeque<u16>,
    pub ret_f14_0e28: VecDeque<u16>,
    pub ret_f42_1db5: VecDeque<FarPtr>,
    pub ret_f42_3c46: VecDeque<FarPtr>,
    pub ret_fetch18: VecDeque<i32>,
    pub ret_find12: VecDeque<i32>,
    pub ret_find18: VecDeque<i32>,
    pub ret_find5: VecDeque<i32>,
    pub ret_get12: VecDeque<FarPtr>,
    pub ret_list_app1x: VecDeque<u16>,
    pub ret_list_fetch24: VecDeque<u32>,
    pub ret_list_find: VecDeque<i32>,
    pub ret_load12: VecDeque<u16>,
    pub ret_obj_drop: VecDeque<u16>,
    pub ret_op8_193d: VecDeque<u16>,
    pub ret_op8_196e: VecDeque<u32>,
    pub ret_ord7_get2: VecDeque<u16>,
    pub ret_ord7_get: VecDeque<u16>,
    pub ret_poly14: VecDeque<FarPtr>,
    pub ret_prop_rec: VecDeque<FarPtr>,
    pub ret_read_dword_field: VecDeque<u32>,
    pub ret_read_word_field: VecDeque<u16>,
    pub ret_rec_fmt: VecDeque<u16>,
    pub ret_remove5r: VecDeque<u32>,
    pub ret_scan_fields: VecDeque<ScanFields>,
    pub ret_scan_fmt: VecDeque<u16>,
    pub ret_scan_head: VecDeque<ScanHead>,
    pub ret_scan_row: VecDeque<RowScan>,
    pub ret_scan_row_status: VecDeque<u16>,
    pub ret_scene_handle_pair: VecDeque<FarPtr>,
    pub ret_str_ctor: VecDeque<u16>,
    pub ret_token_put: VecDeque<FarPtr>,
    pub ret_wave_kind: VecDeque<u16>,
}

impl MockSys {
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }

    /// The recorded call sequence, as the gates' expected vector.
    pub fn seq(&self) -> Vec<&str> {
        self.calls.iter().map(String::as_str).collect()
    }
    /// Every recorded call of `name` (arguments included).
    pub fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls
            .iter()
            .map(String::as_str)
            .filter(|c| c.starts_with(&head))
            .collect()
    }
    /// The nth recorded call of `name`.
    pub fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
    /// Append one canonical record.
    fn push(&mut self, s: &str) {
        self.calls.push(s.to_string());
    }
}

#[allow(clippy::too_many_arguments, clippy::type_complexity)]
impl Sys for MockSys {
fn eh_init55(&mut self) {
    self.push("eh_init55()");
}

fn eh_tally55(&mut self, obj: Far, a: u16) -> i32 {
    self.push(&format!("eh_tally55({obj:#x}, {a:#x})"));
    next(&mut self.ret_eh_tally55)
}

fn obj_drop(&mut self, p: Far, flag: u16) -> u16 {
    self.push(&format!("obj_drop({p:#x}, {flag:#x})"));
    next(&mut self.ret_obj_drop)
}

fn f55_20b2(&mut self) {
    self.push("f55_20b2()");
}

fn trio_reg55(&mut self) {
    self.push("trio_reg55()");
}

fn err_assert29(&mut self, cell: u16) {
    self.push(&format!("err_assert29({cell:#x})"));
}

fn err_assert29b(&mut self, cell: u16) {
    self.push(&format!("err_assert29b({cell:#x})"));
}

fn fill_mem1(&mut self, dst: &mut Scratch, cell: u16, n: u16) {
    self.push(&format!("fill_mem1({}, {cell:#x}, {n:#x})", fmt_txt(dst)));
}

fn rec_fmt(&mut self, buf: &mut FmtBuf, fmt: u16, args: &[u16]) -> u16 {
    self.push(&format!("rec_fmt({}, {fmt:#x}, {})", fmt_txt(buf), fmt_words(args)));
    next(&mut self.ret_rec_fmt)
}

fn scan_head(&mut self, fmt: u16, base: FarPtr) -> ScanHead {
    self.push(&format!("scan_head({fmt:#x}, {})", fmt_fp(base.0)));
    next(&mut self.ret_scan_head)
}

fn scan_row(&mut self, fmt: u16, base: FarPtr) -> RowScan {
    self.push(&format!("scan_row({fmt:#x}, {})", fmt_fp(base.0)));
    next(&mut self.ret_scan_row)
}

fn scan_far(&mut self, dest: Option<(Far, u16)>, fmt: u16, base: FarPtr) -> u16 {
    let d = match dest {
        Some((f, off)) => format!("Some(({}, {off:#x}))", fmt_fp(f)),
        None => "None".into(),
    };
    self.push(&format!("scan_far({d}, {fmt:#x}, {})", fmt_fp(base.0)));
    next(&mut self.ret_scan_row_status)
}

fn scan_fmt(&mut self, buf: &mut Scratch, fmt: u16, args: &[u16]) -> u16 {
    self.push(&format!("scan_fmt({}, {fmt:#x}, {})", fmt_txt(buf), fmt_words(args)));
    next(&mut self.ret_scan_fmt)
}

fn scan_fields(&mut self, fmt: u16, w: u16, base: FarPtr) -> ScanFields {
    self.push(&format!("scan_fields({fmt:#x}, {w:#x}, {})", fmt_fp(base.0)));
    next(&mut self.ret_scan_fields)
}

fn str_lit1(&mut self, dst: FarPtr, n: i32, lit: FarPtr) {
    self.push(&format!("str_lit1({}, {n:#x}, {})", fmt_fp(dst.0), fmt_fp(lit.0)));
}

fn str_ctor(&mut self, dst: FarPtr, out: FarPtr, cell: u16, n: i32) -> u16 {
    self.push(&format!("str_ctor({}, {}, {cell:#x}, {n:#x})", fmt_fp(dst.0), fmt_fp(out.0)));
    next(&mut self.ret_str_ctor)
}

fn ord47_fill(&mut self, buf: FarPtr, cell: u16, n: u16) {
    self.push(&format!("ord47_fill({}, {cell:#x}, {n:#x})", fmt_fp(buf.0)));
}

fn token_put(&mut self, w: u16) -> FarPtr {
    self.push(&format!("token_put({w:#x})"));
    next(&mut self.ret_token_put)
}

fn read_word_field(&mut self, p: FarPtr, off: u16) -> u16 {
    self.push(&format!("read_word_field({}, {off:#x})", fmt_fp(p.0)));
    next(&mut self.ret_read_word_field)
}

fn read_dword_field(&mut self, p: FarPtr, off: u16) -> u32 {
    self.push(&format!("read_dword_field({}, {off:#x})", fmt_fp(p.0)));
    next(&mut self.ret_read_dword_field)
}

fn write_byte_field(&mut self, p: FarPtr, off: u16, v: u8) {
    self.push(&format!("write_byte_field({}, {off:#x}, {v:#x})", fmt_fp(p.0)));
}

fn entry_query(&mut self, menu: FarPtr, key: &MenuCell) -> Option<MenuCell> {
    self.push(&format!("entry_query({}, {})", fmt_fp(menu.0), fmt_cell(key)));
    next(&mut self.ret_entry_query)
}

fn entry_init10(&mut self, node: &mut MenuCell, entry: &MenuCell) {
    self.push(&format!("entry_init10({}, {})", fmt_cell(node), fmt_cell(entry)));
}

fn entry_release(&mut self, cell: &MenuCell, flag: u16) {
    self.push(&format!("entry_release({}, {flag:#x})", fmt_cell(cell)));
}

fn text_list_init(&mut self, buf: &mut MenuCell, src: Option<FarPtr>) {
    self.push(&format!("text_list_init({}, {})", fmt_cell(buf), fmt_dbg(src)));
}

fn find5(&mut self, lst: &FarList, key: FarPtr) -> i32 {
    self.push(&format!("find5({}, {})", fmt_lst(lst), fmt_fp(key.0)));
    next(&mut self.ret_find5)
}

fn ord_put5(&mut self, lst: &mut FarList, cell: u32) {
    { self.push(&format!("ord_put5(cell={cell:#x})")); lst.push_cell(cell); }
}

fn fetch18(&mut self, lst: &FarList, key: FarPtr) -> i32 {
    self.push(&format!("fetch18({}, {})", fmt_lst(lst), fmt_fp(key.0)));
    next(&mut self.ret_fetch18)
}

fn remove5(&mut self, lst: &mut FarList, idx: i32) {
    self.push(&format!("remove5({}, {idx:#x})", fmt_lst(lst)));
}

fn remove5r(&mut self, lst: &mut FarList, idx: i32) -> u32 {
    self.push(&format!("remove5r({}, {idx:#x})", fmt_lst(lst)));
    next(&mut self.ret_remove5r)
}

fn list_fetch24(&mut self, lst: &FarList, idx: i32) -> u32 {
    self.push(&format!("list_fetch24({}, {idx:#x})", fmt_lst(lst)));
    next(&mut self.ret_list_fetch24)
}

fn find12(&mut self, key: u16) -> i32 {
    self.push(&format!("find12({key:#x})"));
    next(&mut self.ret_find12)
}

fn list_init(&mut self, lst: &mut FarList) {
    self.push(&format!("list_init({})", fmt_lst(lst)));
}

fn list_init1(&mut self, lst: &mut FarList, item: u32) {
    self.push(&format!("list_init1({}, {item:#x})", fmt_lst(lst)));
}

fn list_dtor(&mut self, lst: &mut FarList, flag: u16) {
    self.push(&format!("list_dtor({}, {flag:#x})", fmt_lst(lst)));
}

fn list_find(&mut self, lst: &FarList, item: u32) -> i32 {
    self.push(&format!("list_find({}, {item:#x})", fmt_lst(lst)));
    next(&mut self.ret_list_find)
}

fn list_app1x(&mut self, lst: &mut FarList, item: u32) -> u16 {
    self.push(&format!("list_app1x({}, {item:#x})", fmt_lst(lst)));
    next(&mut self.ret_list_app1x)
}

fn list_app2x(&mut self, lst: &mut FarList, a: u16, b: u16, c: u32) {
    self.push(&format!("list_app2x({}, {a:#x}, {b:#x}, {c:#x})", fmt_lst(lst)));
}

fn list_new18(&mut self, lst: &mut FarList) {
    self.push(&format!("list_new18({})", fmt_lst(lst)));
}

fn list_new24(&mut self, lst: &mut FarList) {
    self.push(&format!("list_new24({})", fmt_lst(lst)));
}

fn list_copy18(&mut self, dst: &mut FarList, src: &FarList) {
    self.push(&format!("list_copy18({}, {})", fmt_lst(dst), fmt_lst(src)));
}

fn list_apply24(&mut self, dst: &mut FarList, src: &FarList) {
    self.push(&format!("list_apply24({}, {})", fmt_lst(dst), fmt_lst(src)));
}

fn list_release18(&mut self, lst: &mut FarList, flag: u16) {
    self.push(&format!("list_release18({}, {flag:#x})", fmt_lst(lst)));
}

fn list_release24(&mut self, lst: &mut FarList, flag: u16) {
    self.push(&format!("list_release24({}, {flag:#x})", fmt_lst(lst)));
}

fn f12_066b(&mut self) -> u16 {
    self.push("f12_066b()");
    next(&mut self.ret_f12_066b)
}

fn f12_0641(&mut self, i: u16) -> u32 {
    self.push(&format!("f12_0641({i:#x})"));
    next(&mut self.ret_f12_0641)
}

fn f12_025c(&mut self, v: u16, e: &mut CastRow) {
    self.push(&format!("f12_025c({v:#x}, {})", fmt_dbg(e)));
}

fn f12_1148(&mut self, item: u32) {
    self.push(&format!("f12_1148({item:#x})"));
}

fn f14_0e28(&mut self) -> u16 {
    self.push("f14_0e28()");
    next(&mut self.ret_f14_0e28)
}

fn f33_049e(&mut self, e: &mut Rec36) {
    self.push(&format!("f33_049e({})", fmt_dbg(e)));
}

fn op8_1998(&mut self, pair: Far) {
    self.push(&format!("op8_1998({pair:#x})"));
}

fn op8_193d(&mut self) -> u16 {
    self.push("op8_193d()");
    next(&mut self.ret_op8_193d)
}

fn op8_196e(&mut self, i: u16) -> u32 {
    self.push(&format!("op8_196e({i:#x})"));
    next(&mut self.ret_op8_196e)
}

fn op8_190f(&mut self, item: u32) {
    self.push(&format!("op8_190f({item:#x})"));
}

fn f43_091e(&mut self, a: &mut Actor) {
    self.push(&format!("f43_091e({})", fmt_dbg(a)));
}

fn load12(&mut self, a: u16, b: u16) -> u16 {
    self.push(&format!("load12({a:#x}, {b:#x})"));
    next(&mut self.ret_load12)
}

fn get12(&mut self, a: u16, b: u16) -> FarPtr {
    self.push(&format!("get12({a:#x}, {b:#x})"));
    next(&mut self.ret_get12)
}

fn count12(&mut self, a: u16, b: u16) -> u16 {
    self.push(&format!("count12({a:#x}, {b:#x})"));
    next(&mut self.ret_count12)
}

fn poly14(&mut self, h: FarPtr, n: u16) -> FarPtr {
    self.push(&format!("poly14({}, {n:#x})", fmt_fp(h.0)));
    next(&mut self.ret_poly14)
}

fn bond12(&mut self, h: FarPtr, n: u16) -> FarPtr {
    self.push(&format!("bond12({}, {n:#x})", fmt_fp(h.0)));
    next(&mut self.ret_bond12)
}

fn f42_3ca1(&mut self, a: &mut Actor, x: &mut i32, y: &mut i32) {
    self.push(&format!("f42_3ca1({}, {}, {})", fmt_dbg(a), fmt_dbg(x), fmt_dbg(y)));
}

fn f42_3b9d(&mut self, a: &mut Actor, x: i32, y: i32) {
    self.push(&format!("f42_3b9d({}, {x:#x}, {y:#x})", fmt_dbg(a)));
}

fn f42_02f8(&mut self, a: &mut Actor) {
    self.push(&format!("f42_02f8({})", fmt_dbg(a)));
}

fn f42_3544(&mut self, a: &mut Actor) {
    self.push(&format!("f42_3544({})", fmt_dbg(a)));
}

fn f42_3c46(&mut self, a: &mut Actor, x: i32, b: i32, c: u16) -> FarPtr {
    self.push(&format!("f42_3c46({}, {x:#x}, {b:#x}, {c:#x})", fmt_dbg(a)));
    next(&mut self.ret_f42_3c46)
}

fn f42_1db5(&mut self, a: &mut Actor, b: u16) -> FarPtr {
    self.push(&format!("f42_1db5({}, {b:#x})", fmt_dbg(a)));
    next(&mut self.ret_f42_1db5)
}

fn f44_2daa(&mut self, a: &mut Actor) {
    self.push(&format!("f44_2daa({})", fmt_dbg(a)));
}

fn op2_1ba7(&mut self, a: &mut Actor) {
    self.push(&format!("op2_1ba7({})", fmt_dbg(a)));
}

fn f29_18d0(&mut self, vt: &mut VtHead) {
    self.push(&format!("f29_18d0({})", fmt_dbg(vt)));
}

fn f29_191a(&mut self, vt: &mut VtHead, flag: u16) {
    self.push(&format!("f29_191a({}, {flag:#x})", fmt_dbg(vt)));
}

fn inst_a41(&mut self, lst: &mut FarList) {
    self.push(&format!("inst_a41({})", fmt_lst(lst)));
}

fn inst_b41(&mut self, lst: &mut FarList) {
    self.push(&format!("inst_b41({})", fmt_lst(lst)));
}

fn inst_c41(&mut self, lst: &mut FarList) {
    self.push(&format!("inst_c41({})", fmt_lst(lst)));
}

fn inst_adtor41(&mut self, lst: &mut FarList, flag: u16) {
    self.push(&format!("inst_adtor41({}, {flag:#x})", fmt_lst(lst)));
}

fn inst_bdtor41(&mut self, lst: &mut FarList, flag: u16) {
    self.push(&format!("inst_bdtor41({}, {flag:#x})", fmt_lst(lst)));
}

fn inst_cdtor41(&mut self, lst: &mut FarList, flag: u16) {
    self.push(&format!("inst_cdtor41({}, {flag:#x})", fmt_lst(lst)));
}

fn f48_09d2(&mut self, r: &mut Rec48) {
    self.push(&format!("f48_09d2({})", fmt_dbg(r)));
}

fn f48_0a42(&mut self, r: &mut Rec48, flag: u16) {
    self.push(&format!("f48_0a42({}, {flag:#x})", fmt_dbg(r)));
}

fn op2_0284(&mut self, p: &mut Pair14, a: u16, b: i32) {
    self.push(&format!("op2_0284({}, {a:#x}, {b:#x})", fmt_dbg(p)));
}

fn op2_11d5(&mut self, a: &mut Actor, pair: Far) {
    self.push(&format!("op2_11d5({}, {pair:#x})", fmt_dbg(a)));
}

fn op2_0dba(&mut self, a: i32, b: i32, rec: &mut [u16; 10], pair: Far) {
    self.push(&format!("op2_0dba({a:#x}, {b:#x}, {}, {pair:#x})", fmt_words(rec)));
}

fn api_slot138(&mut self, cell: u16, rec: &mut [u16; 10]) {
    self.push(&format!("api_slot138({cell:#x}, {})", fmt_words(rec)));
}

fn km0280(&mut self, sel: &mut Sel, tag: u16, local: &mut FarList) {
    self.push(&format!("km0280({}, {tag:#x}, {})", fmt_dbg(sel), fmt_lst(local)));
}

fn sf0772(&mut self, s: &mut Script, w: u16) {
    self.push(&format!("sf0772({}, {w:#x})", fmt_dbg(s)));
}

fn op51_1be4(&mut self, a: i32, sel: &mut Sel) {
    self.push(&format!("op51_1be4({a:#x}, {})", fmt_dbg(sel)));
}

fn vt_arr34(&mut self, sel: &mut Sel) {
    self.push(&format!("vt_arr34({})", fmt_dbg(sel)));
}

fn vt0(&mut self, obj: &mut Obj, flag: u16) {
    self.push(&format!("vt0({}, {flag:#x})", fmt_dbg(obj)));
}

fn vt_arr4(&mut self, lst: &mut FarList) {
    self.push(&format!("vt_arr4({})", fmt_lst(lst)));
}

fn scene_handle_pair(&mut self) -> FarPtr {
    self.push("scene_handle_pair()");
    next(&mut self.ret_scene_handle_pair)
}

fn actor_play45(&mut self, h: FarPtr, kind: u16, w46: u16, w44: u16) {
    self.push(&format!("actor_play45({}, {kind:#x}, {w46:#x}, {w44:#x})", fmt_fp(h.0)));
}

fn actor_fetch44(&mut self, h: FarPtr, kind: u16, w46: u16, w44: u16) {
    self.push(&format!("actor_fetch44({}, {kind:#x}, {w46:#x}, {w44:#x})", fmt_fp(h.0)));
}

fn wave_kind(&mut self, id: u16) -> u16 {
    self.push(&format!("wave_kind({id:#x})"));
    next(&mut self.ret_wave_kind)
}

fn prop_rec(&mut self, src: FarPtr) -> FarPtr {
    self.push(&format!("prop_rec({})", fmt_fp(src.0)));
    next(&mut self.ret_prop_rec)
}

#[allow(clippy::too_many_arguments)]
fn err_build7(&mut self, out: &mut ErrRec, a: i32, b: i32, c: i32, n: u16, lit: u16, d: i32) {
    self.push(&format!("err_build7({}, {a:#x}, {b:#x}, {c:#x}, {n:#x}, {lit:#x}, {d:#x})", fmt_txt(out)));
}

fn rec_fail10(&mut self, rec: &mut ErrRec, sseg: u16, lit: u16) {
    self.push(&format!("rec_fail10({}, {sseg:#x}, {lit:#x})", fmt_txt(rec)));
}

fn cell_msg54(&mut self, out: &mut FarPtr, lit: u16, z: i32, n: u16, p: FarPtr) {
    self.push(&format!("cell_msg54({}, {lit:#x}, {z:#x}, {n:#x}, {})", fmt_dbg(out), fmt_fp(p.0)));
}

fn cell_msg54b(&mut self, out: &mut FarPtr, lit: u16, z: i32, n: u16, p: FarPtr, q: FarPtr) {
    self.push(&format!("cell_msg54b({}, {lit:#x}, {z:#x}, {n:#x}, {}, {})", fmt_dbg(out), fmt_fp(p.0), fmt_fp(q.0)));
}

fn msg_build55(&mut self, buf: &mut FarPtr, lit: u16) {
    self.push(&format!("msg_build55({}, {lit:#x})", fmt_dbg(buf)));
}

fn find18(&mut self, lst: &FarList, a: u16, b: u16) -> i32 {
    self.push(&format!("find18({}, {a:#x}, {b:#x})", fmt_lst(lst)));
    next(&mut self.ret_find18)
}

fn snd_off12(&mut self, a: u16, b: u16, f: u16) {
    self.push(&format!("snd_off12({a:#x}, {b:#x}, {f:#x})"));
}

fn snd_play12(&mut self, h: u32, a: u16, b: u16) {
    self.push(&format!("snd_play12({h:#x}, {a:#x}, {b:#x})"));
}

fn snd_vol12(&mut self, a: u16, b: u16, v: u16) {
    self.push(&format!("snd_vol12({a:#x}, {b:#x}, {v:#x})"));
}

fn snd_vol012(&mut self, a: u16, b: u16) {
    self.push(&format!("snd_vol012({a:#x}, {b:#x})"));
}

fn snd_pan12(&mut self, a: u16, b: u16, v: u16) {
    self.push(&format!("snd_pan12({a:#x}, {b:#x}, {v:#x})"));
}

fn snd_pan012(&mut self, a: u16, b: u16) {
    self.push(&format!("snd_pan012({a:#x}, {b:#x})"));
}

fn snd_dur12(&mut self, a: u16, b: u16, v: u16) {
    self.push(&format!("snd_dur12({a:#x}, {b:#x}, {v:#x})"));
}

fn snd_dur012(&mut self, a: u16, b: u16) {
    self.push(&format!("snd_dur012({a:#x}, {b:#x})"));
}

fn snd_stop12(&mut self, a: u16, b: u16) {
    self.push(&format!("snd_stop12({a:#x}, {b:#x})"));
}

fn scene_ops28(&mut self, p: &mut Scene, a: u16, b: u16) {
    self.push(&format!("scene_ops28({}, {a:#x}, {b:#x})", fmt_dbg(p)));
}

fn text_alloc28(&mut self, t: &mut TextRec, n: u16) {
    self.push(&format!("text_alloc28({}, {n:#x})", fmt_dbg(t)));
}

fn sprite_init(&mut self, s: &mut Sprite46, tag: u16, n: i32) {
    self.push(&format!("sprite_init({}, {tag:#x}, {n:#x})", fmt_dbg(s)));
}

fn actor_init9b(&mut self, c: &mut CellRec, a: u16, n: u16) {
    self.push(&format!("actor_init9b({}, {a:#x}, {n:#x})", fmt_dbg(c)));
}

fn sprite_drop(&mut self, s: &mut Sprite46, flag: u16) {
    self.push(&format!("sprite_drop({}, {flag:#x})", fmt_dbg(s)));
}

fn sprite_bind(&mut self, dup: &mut Sprite46, src: &Sprite46) {
    self.push(&format!("sprite_bind({}, {})", fmt_dbg(dup), fmt_dbg(src)));
}

fn ord52_ctor3(&mut self, b: &mut Buffer) {
    self.push(&format!("ord52_ctor3({})", fmt_dbg(b)));
}

fn ord52_init(&mut self, b: &mut Buffer) {
    self.push(&format!("ord52_init({})", fmt_dbg(b)));
}

fn ord50_cmd(&mut self, b: &mut Buffer) {
    self.push(&format!("ord50_cmd({})", fmt_dbg(b)));
}

fn ord40_get(&mut self, h: FarPtr) {
    self.push(&format!("ord40_get({})", fmt_fp(h.0)));
}

fn ord10_get(&mut self, b: &mut Buffer) {
    self.push(&format!("ord10_get({})", fmt_dbg(b)));
}

fn ord44_vt(&mut self, h: FarPtr) {
    self.push(&format!("ord44_vt({})", fmt_fp(h.0)));
}

fn ord21_find(&mut self, b: &mut Buf57) {
    self.push(&format!("ord21_find({})", fmt_dbg(b)));
}

fn ord21_add(&mut self, b: &mut Buf57) {
    self.push(&format!("ord21_add({})", fmt_dbg(b)));
}

fn ord21_rel(&mut self, b: &mut Buf57) {
    self.push(&format!("ord21_rel({})", fmt_dbg(b)));
}

fn ord34_mid(&mut self, b: &mut Buf57) {
    self.push(&format!("ord34_mid({})", fmt_dbg(b)));
}

fn ord34_tail(&mut self, b: &mut Buf57) {
    self.push(&format!("ord34_tail({})", fmt_dbg(b)));
}

fn assign34(&mut self, b: &mut Buf57, s: FarPtr) {
    self.push(&format!("assign34({}, {})", fmt_dbg(b), fmt_fp(s.0)));
}

fn concat34(&mut self, b: &mut Buffer, s: FarPtr) {
    self.push(&format!("concat34({}, {})", fmt_dbg(b), fmt_fp(s.0)));
}

fn assign34b(&mut self, b: &mut Buffer, s: FarPtr) {
    self.push(&format!("assign34b({}, {})", fmt_dbg(b), fmt_fp(s.0)));
}

fn cmp34(&mut self, b: &mut Buffer, m: u16) {
    self.push(&format!("cmp34({}, {m:#x})", fmt_dbg(b)));
}

fn xfer34(&mut self, b: &mut Buffer, s: FarPtr) {
    self.push(&format!("xfer34({}, {})", fmt_dbg(b), fmt_fp(s.0)));
}

fn ord7_base(&mut self, b: &mut Buf57, a: FarPtr) {
    self.push(&format!("ord7_base({}, {})", fmt_dbg(b), fmt_fp(a.0)));
}

fn ord7_rel(&mut self, b: &mut Buf57) {
    self.push(&format!("ord7_rel({})", fmt_dbg(b)));
}

fn ord7_get(&mut self, b: &mut Buf57) -> u16 {
    self.push(&format!("ord7_get({})", fmt_dbg(b)));
    next(&mut self.ret_ord7_get)
}

fn ord7_get2(&mut self, b: &mut Buf57) -> u16 {
    self.push(&format!("ord7_get2({})", fmt_dbg(b)));
    next(&mut self.ret_ord7_get2)
}

fn ord42_put(&mut self, b: &mut Buffer) {
    self.push(&format!("ord42_put({})", fmt_dbg(b)));
}

fn ord42_put2(&mut self, b: &mut Buffer) {
    self.push(&format!("ord42_put2({})", fmt_dbg(b)));
}

fn ord43_ping(&mut self, b: &mut Buffer) {
    self.push(&format!("ord43_ping({})", fmt_dbg(b)));
}
}

use hwh_logic::script_exec::{ExprRef, ItemRef, Local, ScriptHost, Script as ExecScript};

/// The recording mock of `ScriptHost` (generator: /tmp/gen_mocks.py).
/// Every method pushes a canonical `name(args)` record, then hands out
/// its own scripted FIFO value, falling back to the type default (0 /
/// None / FarPtr(0); bool probes default true).
#[derive(Default)]
pub struct MockScript {
    /// The ordered call log — one `name(args)` entry per extern.
    pub calls: Vec<String>,
    pub ret_arm_count: VecDeque<u16>,
    pub ret_arm_item: VecDeque<ItemRef>,
    pub ret_arm_sym: VecDeque<u16>,
    pub ret_expression_compile: VecDeque<u8>,
    pub ret_step_count: VecDeque<ExprRef>,
    pub ret_step_item: VecDeque<ItemRef>,
    pub ret_step_list_len: VecDeque<u16>,
    pub ret_vt_get5: VecDeque<u16>,
    pub ret_vt_set4: VecDeque<u16>,
}

impl MockScript {
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }

    /// The recorded call sequence, as the gates' expected vector.
    pub fn seq(&self) -> Vec<&str> {
        self.calls.iter().map(String::as_str).collect()
    }
    /// Every recorded call of `name` (arguments included).
    pub fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls
            .iter()
            .map(String::as_str)
            .filter(|c| c.starts_with(&head))
            .collect()
    }
    /// The nth recorded call of `name`.
    pub fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
    /// Append one canonical record.
    fn push(&mut self, s: &str) {
        self.calls.push(s.to_string());
    }
}

#[allow(clippy::too_many_arguments, clippy::type_complexity)]
impl ScriptHost for MockScript {
fn api_400(&mut self, a2: u16, a3: u16, a4: u16, str_ds: u16) {
    self.push(&format!("api_400({a2:#x}, {a3:#x}, {a4:#x}, {str_ds:#x})"));
}

fn api_2d4(&mut self, one: u16) {
    self.push(&format!("api_2d4({one:#x})"));
}

fn api_2bc(&mut self, one: u16, two: u16, zero: u16, ffff1: u16, ffff2: u16, cursor: u16) {
    self.push(&format!("api_2bc({one:#x}, {two:#x}, {zero:#x}, {ffff1:#x}, {ffff2:#x}, {cursor:#x})"));
}

fn vt_help6(&mut self, p: &mut ExecScript, key: u16, one: u16, two: u16, minus1: i16) {
    self.push(&format!("vt_help6({}, {key:#x}, {one:#x}, {two:#x}, {minus1:#x})", fmt_dbg(p)));
}

fn vt_free2(&mut self, p: &ExecScript, zero: u16) {
    self.push(&format!("vt_free2({}, {zero:#x})", fmt_dbg(p)));
}

fn vt_sel0_3_0(&mut self, p: &ExecScript) {
    self.push(&format!("vt_sel0_3_0({})", fmt_dbg(p)));
}

fn vt_put4(&mut self, p: &ExecScript, tag: u16, s: u16) {
    self.push(&format!("vt_put4({}, {tag:#x}, {s:#x})", fmt_dbg(p)));
}

fn vt_set4(&mut self, p: &mut ExecScript, arg: u16) -> u16 {
    self.push(&format!("vt_set4({}, {arg:#x})", fmt_dbg(p)));
    next(&mut self.ret_vt_set4)
}

fn vt_set3(&mut self, p: &ExecScript, v: u16) {
    self.push(&format!("vt_set3({}, {v:#x})", fmt_dbg(p)));
}

fn vt_get5(&mut self, p: &ExecScript, one: u16) -> u16 {
    self.push(&format!("vt_get5({}, {one:#x})", fmt_dbg(p)));
    next(&mut self.ret_vt_get5)
}

fn vt_finish5(&mut self, p: &ExecScript, mode: u16, local: &Local) {
    self.push(&format!("vt_finish5({}, {mode:#x}, {})", fmt_dbg(p), fmt_dbg(local)));
}

fn expression_compile(&mut self, p: &ExecScript, cursor_off: u16, c: u16) -> u8 {
    self.push(&format!("expression_compile({}, {cursor_off:#x}, {c:#x})", fmt_dbg(p)));
    next(&mut self.ret_expression_compile)
}

fn arm_count(&mut self, expr: &ExprRef) -> u16 {
    self.push(&format!("arm_count({})", fmt_expr(expr)));
    next(&mut self.ret_arm_count)
}

fn arm_item(&mut self, expr: &ExprRef, i: u16) -> ItemRef {
    self.push(&format!("arm_item({}, {i:#x})", fmt_expr(expr)));
    next_or(&mut self.ret_arm_item, ItemRef(0))
}

fn arm_sym(&mut self, item: &ItemRef) -> u16 {
    self.push(&format!("arm_sym({})", fmt_item(item)));
    next(&mut self.ret_arm_sym)
}

fn step_count(&mut self, expr: &ExprRef, idx: u16) -> ExprRef {
    self.push(&format!("step_count({}, {idx:#x})", fmt_expr(expr)));
    next_or(&mut self.ret_step_count, ExprRef(0))
}

fn step_list_len(&mut self, n: &ExprRef) -> u16 {
    self.push(&format!("step_list_len({})", fmt_expr(n)));
    next(&mut self.ret_step_list_len)
}

fn step_item(&mut self, n: &ExprRef, i: u16) -> ItemRef {
    self.push(&format!("step_item({}, {i:#x})", fmt_expr(n)));
    next_or(&mut self.ret_step_item, ItemRef(0))
}

fn step_ctor(&mut self, local: &mut Local) {
    self.push(&format!("step_ctor({})", fmt_dbg(local)));
}

fn step_use(&mut self, item: &ItemRef, local: &mut Local) {
    self.push(&format!("step_use({}, {})", fmt_item(item), fmt_dbg(local)));
}

fn step_stage(&mut self, buf: &mut Local, str_2956: u16, local: &Local) {
    self.push(&format!("step_stage({}, {str_2956:#x}, {})", fmt_dbg(buf), fmt_dbg(local)));
}

fn step_dispose2(&mut self, two: u16, x: &mut Local) {
    self.push(&format!("step_dispose2({two:#x}, {})", fmt_dbg(x)));
}
}

use hwh_logic::textlist::{PaneHost, TXT_VT, TextList, TextPane};

/// The recording mock of `PaneHost` (generator: /tmp/gen_mocks.py).
/// Every method pushes a canonical `name(args)` record, then hands out
/// its own scripted FIFO value, falling back to the type default (0 /
/// None / FarPtr(0); bool probes default true).
#[derive(Default)]
pub struct MockPane {
    /// The ordered call log — one `name(args)` entry per extern.
    pub calls: Vec<String>,
    pub ret_eh_release55: VecDeque<u16>,
    pub ret_find42: VecDeque<u32>,
    pub ret_find5: VecDeque<i32>,
    pub ret_k18_lock: VecDeque<Vec<u8>>,
    pub ret_k20_size: VecDeque<i32>,
    pub ret_line_extract_1d6a: VecDeque<TextList>,
    pub ret_ord24_get: VecDeque<u32>,
    pub ret_ord33_build: VecDeque<Vec<u8>>,
    pub ret_ord42_extents: VecDeque<(i32, i32)>,
    pub ret_ord42_query: VecDeque<i32>,
    pub ret_u139_fetch: VecDeque<u16>,
    pub ret_u142_fetch: VecDeque<u16>,
    pub ret_u60_get_hwnd: VecDeque<u16>,
}

impl MockPane {
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }

    /// The recorded call sequence, as the gates' expected vector.
    pub fn seq(&self) -> Vec<&str> {
        self.calls.iter().map(String::as_str).collect()
    }
    /// Every recorded call of `name` (arguments included).
    pub fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls
            .iter()
            .map(String::as_str)
            .filter(|c| c.starts_with(&head))
            .collect()
    }
    /// The nth recorded call of `name`.
    pub fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
    /// Append one canonical record.
    fn push(&mut self, s: &str) {
        self.calls.push(s.to_string());
    }
}

#[allow(clippy::too_many_arguments, clippy::type_complexity)]
impl PaneHost for MockPane {
fn ord24_get(&mut self, arr: u32, i: i32) -> u32 {
    self.push(&format!("ord24_get({arr:#x}, {i:#x})"));
    next(&mut self.ret_ord24_get)
}

fn text_release33(&mut self, item: u32) {
    self.push(&format!("text_release33({item:#x})"));
}

fn ord44_relink(&mut self, this: &mut TextPane) {
    self.push(&format!("ord44_relink({})", fmt_dbg(this)));
}

fn ord44_bind(&mut self, this: &mut TextPane, p0: u32, w2: u16, p4: u32, c: u16, d: u16) {
    self.push(&format!("ord44_bind({}, {p0:#x}, {w2:#x}, {p4:#x}, {c:#x}, {d:#x})", fmt_dbg(this)));
}

fn find5(&mut self, lst: u32, key: u32) -> i32 {
    self.push(&format!("find5({lst:#x}, {key:#x})"));
    next(&mut self.ret_find5)
}

fn add5(&mut self, lst: u32, key: u32) {
    self.push(&format!("add5({lst:#x}, {key:#x})"));
}

fn ord42_query(&mut self, this: &mut TextPane, a: u32, b: u32, c: u16, d: u16) -> i32 {
    self.push(&format!("ord42_query({}, {a:#x}, {b:#x}, {c:#x}, {d:#x})", fmt_dbg(this)));
    next(&mut self.ret_ord42_query)
}

fn find42(&mut self, this: &mut TextPane, zero: u32) -> u32 {
    self.push(&format!("find42({}, {zero:#x})", fmt_dbg(this)));
    next(&mut self.ret_find42)
}

fn ord42_extents(&mut self, this: &mut TextPane) -> (i32, i32) {
    self.push(&format!("ord42_extents({})", fmt_dbg(this)));
    next(&mut self.ret_ord42_extents)
}

fn ord42_sync(&mut self, this: &mut TextPane) {
    self.push(&format!("ord42_sync({})", fmt_dbg(this)));
}

fn ord35_call(&mut self, off: u16, item: u32, pair: u32) {
    self.push(&format!("ord35_call({off:#x}, {item:#x}, {pair:#x})"));
}

fn ord12_call(&mut self, off: u16, item: u32) {
    self.push(&format!("ord12_call({off:#x}, {item:#x})"));
}

fn ord12_fwd3(&mut self, off: u16, a: u16, b: u16, c: u16) {
    self.push(&format!("ord12_fwd3({off:#x}, {a:#x}, {b:#x}, {c:#x})"));
}

fn ord12_fwd4(&mut self, off: u16, a: u16, b: u16, c: u16, d: u16) {
    self.push(&format!("ord12_fwd4({off:#x}, {a:#x}, {b:#x}, {c:#x}, {d:#x})"));
}

fn ord12_fwd2(&mut self, off: u16, a: u16, b: u16) {
    self.push(&format!("ord12_fwd2({off:#x}, {a:#x}, {b:#x})"));
}

fn assert29(&mut self, cell: u16) {
    self.push(&format!("assert29({cell:#x})"));
}

fn ord2_insert(&mut self, sel: u32, s: &[u8], a: i32, b: i32, c: i32, d: i32, e: i32) {
    self.push(&format!("ord2_insert({sel:#x}, {}, {a:#x}, {b:#x}, {c:#x}, {d:#x}, {e:#x})", fmt_txt(s)));
}

fn ord8_add(&mut self, sel: u32, item: &TextList) {
    self.push(&format!("ord8_add({sel:#x}, {})", fmt_dbg(item)));
}

fn ord10_show(&mut self, pair: &[u8]) {
    self.push(&format!("ord10_show({})", fmt_txt(pair)));
}

fn ord33_release(&mut self, l: &mut TextList, flag: u16) {
    self.push(&format!("ord33_release({}, {flag:#x})", fmt_dbg(l)));
}

fn line_extract_1d6a(&mut self, l: &TextList, a: i32, b: i32) -> TextList {
    self.push(&format!("line_extract_1d6a({}, {a:#x}, {b:#x})", fmt_dbg(l)));
    self.ret_line_extract_1d6a.pop_front().unwrap_or_else(empty_text)
}

fn ord33_build(&mut self, l: &TextList) -> Vec<u8> {
    self.push(&format!("ord33_build({})", fmt_dbg(l)));
    next(&mut self.ret_ord33_build)
}

fn trio_reg55(&mut self) {
    self.push("trio_reg55()");
}

fn eh_release55(&mut self, obj: &TextList, flag: u16) -> u16 {
    self.push(&format!("eh_release55({}, {flag:#x})", fmt_dbg(obj)));
    next(&mut self.ret_eh_release55)
}

fn itab_rel0(&mut self, obj: &TextList, flag: u16) {
    self.push(&format!("itab_rel0({}, {flag:#x})", fmt_dbg(obj)));
}

fn api_clip_open(&mut self) {
    self.push("api_clip_open()");
}

fn api_clip_close(&mut self) {
    self.push("api_clip_close()");
}

fn u60_get_hwnd(&mut self) -> u16 {
    self.push("u60_get_hwnd()");
    next(&mut self.ret_u60_get_hwnd)
}

fn u137_open(&mut self, hwnd: u16) {
    self.push(&format!("u137_open({hwnd:#x})"));
}

fn u138_close(&mut self) {
    self.push("u138_close()");
}

fn u139_fetch(&mut self, fmt: u16) -> u16 {
    self.push(&format!("u139_fetch({fmt:#x})"));
    next(&mut self.ret_u139_fetch)
}

fn u142_fetch(&mut self, fmt: u16) -> u16 {
    self.push(&format!("u142_fetch({fmt:#x})"));
    next(&mut self.ret_u142_fetch)
}

fn k18_lock(&mut self, h: u16) -> Vec<u8> {
    self.push(&format!("k18_lock({h:#x})"));
    next(&mut self.ret_k18_lock)
}

fn k19_unlock(&mut self, h: u16) {
    self.push(&format!("k19_unlock({h:#x})"));
}

fn k20_size(&mut self, h: u16) -> i32 {
    self.push(&format!("k20_size({h:#x})"));
    next(&mut self.ret_k20_size)
}

fn sub_set_dirty14(&mut self, sub: u32) {
    self.push(&format!("sub_set_dirty14({sub:#x})"));
}

fn vt_redraw(&mut self, this: &mut TextPane, e16: i32, e12: i32) {
    self.push(&format!("vt_redraw({}, {e16:#x}, {e12:#x})", fmt_dbg(this)));
}
}

use hwh_logic::textlist::{Prop, PropHost};

/// The recording mock of `PropHost` (generator: /tmp/gen_mocks.py).
/// Every method pushes a canonical `name(args)` record, then hands out
/// its own scripted FIFO value, falling back to the type default (0 /
/// None / FarPtr(0); bool probes default true).
#[derive(Default)]
pub struct MockProp {
    /// The ordered call log — one `name(args)` entry per extern.
    pub calls: Vec<String>,
    pub ret_api_vtbl_148: VecDeque<u16>,
    pub ret_far_alloc: VecDeque<u32>,
    pub ret_handle_pair_46: VecDeque<u32>,
    pub ret_handle_word_8: VecDeque<u16>,
    pub ret_push_free55: VecDeque<u16>,
    /// The props the mock registers (the C's FarAlloc(0x1a) heap).
    pub props: Vec<Option<Prop>>,
}

impl MockProp {
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }

    /// The recorded call sequence, as the gates' expected vector.
    pub fn seq(&self) -> Vec<&str> {
        self.calls.iter().map(String::as_str).collect()
    }
    /// Every recorded call of `name` (arguments included).
    pub fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls
            .iter()
            .map(String::as_str)
            .filter(|c| c.starts_with(&head))
            .collect()
    }
    /// The nth recorded call of `name`.
    pub fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
    /// Append one canonical record.
    fn push(&mut self, s: &str) {
        self.calls.push(s.to_string());
    }
}

#[allow(clippy::too_many_arguments, clippy::type_complexity)]
impl PropHost for MockProp {
fn prop_ops22(&mut self, a: u16, b: u16) {
    self.push(&format!("prop_ops22({a:#x}, {b:#x})"));
}

fn prop_drop22(&mut self, p: &Prop, flag: u16) {
    self.push(&format!("prop_drop22({}, {flag:#x})", fmt_dbg(p)));
}

fn push_free55(&mut self, ent: u32, flag: u16) -> u16 {
    self.push(&format!("push_free55({ent:#x}, {flag:#x})"));
    next(&mut self.ret_push_free55)
}

fn api_vtbl_8(&mut self, h8_pair: u32) {
    self.push(&format!("api_vtbl_8({h8_pair:#x})"));
}

fn api_vtbl_60(&mut self, this: &Prop, h8_pair: u32) {
    self.push(&format!("api_vtbl_60({}, {h8_pair:#x})", fmt_dbg(this)));
}

fn api_vtbl_148(&mut self, f16: u16, f10: u16, f0e: u16, l0: i32, dg: u16) -> u16 {
    self.push(&format!("api_vtbl_148({f16:#x}, {f10:#x}, {f0e:#x}, {l0:#x}, {dg:#x})"));
    next(&mut self.ret_api_vtbl_148)
}

fn block_copy22(&mut self, from_pair: u32, to_h: u32) {
    self.push(&format!("block_copy22({from_pair:#x}, {to_h:#x})"));
}

fn clip_apply22(&mut self, h: u32, r1: [u16; 4], r2: [u16; 4]) {
    self.push(&format!("clip_apply22({h:#x}, {}, {})", fmt_dbg(r1), fmt_dbg(r2)));
}

fn rect_copy1(&mut self, x1: u16, x2: u16, y1: u16, y2: u16) {
    self.push(&format!("rect_copy1({x1:#x}, {x2:#x}, {y1:#x}, {y2:#x})"));
}

fn release_show2(&mut self, h: u32) {
    self.push(&format!("release_show2({h:#x})"));
}

fn release_hide2(&mut self, h: u32) {
    self.push(&format!("release_hide2({h:#x})"));
}

fn far_alloc(&mut self, cb: u16) -> u32 {
    self.push(&format!("far_alloc({cb:#x})"));
    next(&mut self.ret_far_alloc)
}

fn handle_pair_46(&mut self, h: u32) -> u32 {
    self.push(&format!("handle_pair_46({h:#x})"));
    next(&mut self.ret_handle_pair_46)
}

fn handle_word_8(&mut self, h: u32) -> u16 {
    self.push(&format!("handle_word_8({h:#x})"));
    next(&mut self.ret_handle_word_8)
}

fn itab_rel0(&mut self, ent: u32, flag: u16) {
    self.push(&format!("itab_rel0({ent:#x}, {flag:#x})"));
}
}

use hwh_logic::textlist::{LineRange, Ord33Host};

/// The recording mock of `Ord33Host` (generator: /tmp/gen_mocks.py).
/// Every method pushes a canonical `name(args)` record, then hands out
/// its own scripted FIFO value, falling back to the type default (0 /
/// None / FarPtr(0); bool probes default true).
#[derive(Default)]
pub struct MockOrd33 {
    /// The ordered call log — one `name(args)` entry per extern.
    pub calls: Vec<String>,
    pub ret_ord33_build: VecDeque<Vec<u8>>,
}

impl MockOrd33 {
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }

    /// The recorded call sequence, as the gates' expected vector.
    pub fn seq(&self) -> Vec<&str> {
        self.calls.iter().map(String::as_str).collect()
    }
    /// Every recorded call of `name` (arguments included).
    pub fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls
            .iter()
            .map(String::as_str)
            .filter(|c| c.starts_with(&head))
            .collect()
    }
    /// The nth recorded call of `name`.
    pub fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
    /// Append one canonical record.
    fn push(&mut self, s: &str) {
        self.calls.push(s.to_string());
    }
}

#[allow(clippy::too_many_arguments, clippy::type_complexity)]
impl Ord33Host for MockOrd33 {
fn ord33_build(&mut self, r: &LineRange) -> Vec<u8> {
    self.push(&format!("ord33_build({})", fmt_dbg(r)));
    next(&mut self.ret_ord33_build)
}
}

use hwh_logic::textlist::{TextApi};

/// The recording mock of `TextApi` (generator: /tmp/gen_mocks.py).
/// Every method pushes a canonical `name(args)` record, then hands out
/// its own scripted FIFO value, falling back to the type default (0 /
/// None / FarPtr(0); bool probes default true).
#[derive(Default)]
pub struct MockTextApi {
    /// The ordered call log — one `name(args)` entry per extern.
    pub calls: Vec<String>,
    pub ret_match_1: VecDeque<u16>,
    /// The band 0x1148 text objects the mock registers (the C's
    /// FarAlloc(0x10) heap; slot N ⇒ handle 0x1000_0000 | N<<4).
    pub text_heap: Vec<Option<TextList>>,
    /// Every key handed to text_list_init1 — the sprite_join
    /// dead-argument proof.
    pub seen_keys: Vec<u16>,
}

impl MockTextApi {
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }

    /// The recorded call sequence, as the gates' expected vector.
    pub fn seq(&self) -> Vec<&str> {
        self.calls.iter().map(String::as_str).collect()
    }
    /// Every recorded call of `name` (arguments included).
    pub fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls
            .iter()
            .map(String::as_str)
            .filter(|c| c.starts_with(&head))
            .collect()
    }
    /// The nth recorded call of `name`.
    pub fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
    /// Append one canonical record.
    fn push(&mut self, s: &str) {
        self.calls.push(s.to_string());
    }
}

#[allow(clippy::too_many_arguments, clippy::type_complexity)]
impl TextApi for MockTextApi {
fn query_text_560(&mut self, a: u16, b: u16, buf: &mut [u8; 0x100]) {
    self.push(&format!("query_text_560({a:#x}, {b:#x}, {})", fmt_txt(buf)));
}

fn match_1(&mut self, a: &[u8], b: &[u8]) -> u16 {
    self.push(&format!("match_1({}, {})", fmt_txt(a), fmt_txt(b)));
    next(&mut self.ret_match_1)
}
}

// ===========================================================================
// THE GATES — every assertion is the C's observable: a field value, the
// call ORDER, or the counter arithmetic. Cites = src2 module + the in-span
// offset the ported body carries.
// ===========================================================================
mod gates {
    use super::*;
    use hwh_logic::actor::{
        actor_create, actor_destroy, actor_kill, actor_spawn, menu_entry_init1,
        menu_entry_init_key1, menu_entry_init_list1, sprite_join, FarPtr, Machine, MenuCell, Obj,
        Scene, SpawnElem, ACTOR_STAMP_00, ACTOR_STAMP_02, ACTOR_STAMP_04, ACTOR_STAMP_06,
        DG_25C4, DG_25EF, SZ_SCENE,
    };
    use hwh_logic::script_exec::{
        script_arm, script_cmd_exec, script_get_or_create, script_optimize, script_release,
        script_stop, ExprRef, ItemRef, Script, ScriptEnv, SCRIPT_VT,
        STR_2944,
    };
    use hwh_logic::textlist::{
        LineRange, Prop, Tally, TextList, TextPane, PROP_VT, TXT_VT,
    };

    // ---------------------------------------------------------------- actor

    /// LQ02D2 fn6 ActorCreate [0x02d2,0x075f): the pair/clone/script
    /// sub-objects are wired at +0x66/+0x2c/+0x6a and the C's compensating
    /// `gInstCount` subtractions (−1 @ 0x0407, −0x19 @ 0x067a, −8 @ 0x0717)
    /// plus the tail +1 @ 0x0745 net −33; the ctor's externs fire in the
    /// C's order; the header-pinned wipe block lands.
    #[test]
    fn actor_create_wires_pair_clone_script_and_nets_the_compensating_subtractions() {
        let mut m = Machine::new(MockSys::default());
        let h = actor_create(&mut m, None, 7).expect("FarAlloc(0xbd) succeeds");
        assert_eq!(h, 1, "the actor is the first FarAlloc(0xbd) slot");
        // The C's net gInstCount law: 1 − 1 − 0x19 − 8.
        assert_eq!(m.inst_count, 1 - 1 - 0x19 - 8);
        let a = m.heap.actor(h).expect("actor slot");
        assert_eq!(a.stamp0, ACTOR_STAMP_00);
        assert_eq!(a.stamp2, ACTOR_STAMP_02);
        assert_eq!(a.stamp4, ACTOR_STAMP_04);
        assert_eq!(a.stamp6, ACTOR_STAMP_06);
        // +0x66 pair (Op2_0284(0x800b, 0)), +0x2c the KM0280 clone,
        // +0x6a the SF0772 script — allocated IN THAT ORDER.
        assert_eq!(a.pair66, 2);
        assert_eq!(a.sel2c, 3);
        assert_eq!(a.script6a, 4);
        assert!(matches!(m.heap.get(2), Some(Obj::Pair14(_))));
        assert!(matches!(m.heap.get(3), Some(Obj::Sel(_))));
        assert!(matches!(m.heap.get(4), Some(Obj::Script(_))));
        // The header-pinned wipe block (0x0538-0x0632) + 0x06ea's +0x64.
        assert_eq!(a.sel28, FarPtr::NULL);
        assert_eq!(a.f34, FarPtr::NULL);
        assert_eq!(a.sel60, FarPtr::NULL);
        assert_eq!(a.f64, 0);
        assert_eq!(a.fbb, 0);
        assert_eq!(a.rec_ae.x, -1);
        assert_eq!(a.rec_ae.y, -1);
        // The call order the C's near/far sequence pins.
        assert_eq!(
            m.sys.names(),
            vec![
                "op2_1ba7",
                "f29_18d0",
                "inst_a41",
                "f48_09d2",
                "f48_09d2",
                "f48_09d2",
                "op2_0284",
                "op2_11d5",
                "api_slot138",
                "op2_0dba",
                "km0280",
                "vt_arr34",
                "op51_1be4",
                "vt_arr34",
                "sf0772",
                "list_release18",
            ]
        );
    }

    /// LQ02D2 fn7 ActorDestroy [0x07bf,0x0a6f): --gInstCount FIRST (0x07e0,
    /// before the null test); the three refund laws (+0x66 @ 0x0867, +0x6a
    /// @ 0x092b, +0x2c @ 0x098f) each = EhTally55 refund + vt0(3) + field
    /// cleared; flag & 1 → FarFree (0x0a59).
    #[test]
    fn actor_destroy_refunds_the_pair_script_and_sel_tallies_clears_them_and_frees_on_flag1() {
        let mut m = Machine::new(MockSys::default());
        let h = actor_create(&mut m, None, 0).unwrap();
        let (pair, sel, script) = {
            let a = m.heap.actor(h).unwrap();
            (a.pair66, a.sel2c, a.script6a)
        };
        assert_eq!(m.inst_count, -33);
        // The C's refunds: pair 1, script 8, sel 0x19 (the movzx'd words
        // the C adds into ss:[0x10] inside EhTally55).
        m.sys.ret_eh_tally55.extend([1, 8, 0x19]);
        actor_destroy(&mut m, Some(h), 1);
        // −1 (0x07e0) + 1 + 8 + 0x19 = −33 → the create/destroy round trip
        // nets gInstCount back to zero.
        assert_eq!(m.inst_count, -33 - 1 + 1 + 8 + 0x19);
        assert_eq!(m.inst_count, 0, "the create/destroy round trip nets 0");
        // flag & 1 → FarFree (0x0a59): the slot is gone, refunds first.
        assert!(m.heap.get(h).is_none(), "flag & 1 frees the actor slot");
        // The dtor's extern order (the tail past create's ctor record).
        let seq = m.sys.names();
        let dtor = &seq[16..];
        assert_eq!(
            dtor,
            vec![
                "eh_tally55", "vt0", "vt_arr4", "vt_arr4", "vt_arr4", "vt_arr4",
                "eh_tally55", "vt0", "eh_tally55", "vt0", "f48_0a42", "f48_0a42",
                "f48_0a42", "inst_cdtor41", "inst_bdtor41", "list_release18",
                "inst_adtor41", "list_release18", "f29_191a",
            ]
        );
        // The refunds are keyed to the FIELDS, in the C's order: +0x66,
        // +0x6a, +0x2c.
        assert_eq!(m.sys.hit("eh_tally55", 0), "eh_tally55(0x2, 0x0)");
        assert_eq!(m.sys.hit("eh_tally55", 1), format!("eh_tally55({script:#x}, 0x0)"));
        assert_eq!(m.sys.hit("eh_tally55", 2), format!("eh_tally55({sel:#x}, 0x0)"));
        assert_eq!(m.sys.hits("vt0").len(), 3, "each refund calls vt[0](3)");
        assert!(m.heap.get(pair).is_some(), "the pair object survives its dtor");
        // flag & 1 → FarFree (0x0a59).
        assert!(m.heap.get(h).is_none(), "flag & 1 frees the actor slot");
    }

    /// LQ02D2 fn7's flag law, second arm: flag & 1 == 0 leaves the object
    /// in place (the C's caller-owned handle); a null node still takes the
    /// decrement (0x07e0 precedes the 0x07e6 null test).
    #[test]
    fn actor_destroy_flag0_keeps_the_object_and_a_null_node_still_bumps_the_tally() {
        let mut m = Machine::new(MockSys::default());
        let h = actor_create(&mut m, None, 0).unwrap();
        m.sys.ret_eh_tally55.extend([0, 0, 0]);
        actor_destroy(&mut m, Some(h), 0);
        let a = m.heap.actor(h).expect("flag & 1 == 0 → the object stays");
        assert_eq!((a.pair66, a.script6a, a.sel2c), (0, 0, 0), "the three handles clear");
        assert_eq!(a.stamp0, ACTOR_STAMP_00, "the stamps are re-written");
        assert_eq!(a.stamp2, ACTOR_STAMP_02);
        assert_eq!(a.stamp4, ACTOR_STAMP_04);
        assert_eq!(a.stamp6, ACTOR_STAMP_06);
        assert_eq!(m.sys.hits("vt0").len(), 3, "each refund calls vt[0](3)");
        let before = m.sys.calls.len();
        m.inst_count = 5;
        actor_destroy(&mut m, None, 1);
        assert_eq!(m.inst_count, 4, "--gInstCount runs before the null test");
        assert_eq!(m.sys.calls.len(), before, "the null arm calls nothing");
    }

    /// KQ0BEB fn12 ActorSpawn: Find(sc+0x54, src) → OrdPut(sc+0x54, src) →
    /// alloc(0xa) → e+4 = Load12 → h = Get12 → e+6 = Poly14(h, Count12) →
    /// Bond12(h, 0) → e+8 = *(word*)(m+8) → e+2 = src+0x3b → e+0 =
    /// src+0x39 → OrdPut(sc+0x44, e). The SpawnElem word order is the C's
    /// CALL order reversed into the 0xa-byte record.
    #[test]
    fn actor_spawn_fills_the_elem_in_the_c_call_order_and_appends_to_both_scene_lists() {
        let mut m = Machine::new(MockSys::default());
        let sc = m.heap.alloc(SZ_SCENE).unwrap();
        m.heap.put(sc, Obj::Scene(Box::<Scene>::default()));
        let src = FarPtr(0x4f50_2000);
        // Scripted externs, IN CALL ORDER: Load12, Get12, Count12, Poly14,
        // Bond12, then the three far reads (bond+8, src+0x3b, src+0x39).
        m.sys.ret_find5.push_back(-1); // no duplicate → no assert
        m.sys.ret_load12.push_back(0x1111);
        m.sys.ret_get12.push_back(FarPtr(0x4f52_0012));
        m.sys.ret_count12.push_back(3);
        m.sys.ret_poly14.push_back(FarPtr(0x1234_0006));
        m.sys.ret_bond12.push_back(FarPtr(0x9999_0008));
        m.sys.ret_read_word_field.extend([0x8888, 0x3b3b, 0x3939]);

        let e = actor_spawn(&mut m, sc, src, 0x21, 0x22).expect("alloc(0xa)");
        assert_eq!(e, 2, "the elem is the fresh 0xa-byte FarAlloc");
        // The recorded call ORDER is the law.
        assert_eq!(
            m.sys.names(),
            vec![
                "find5",
                "ord_put5",
                "load12",
                "get12",
                "count12",
                "poly14",
                "bond12",
                "read_word_field",
                "read_word_field",
                "read_word_field",
                "ord_put5",
            ]
        );
        // The 0xa-byte record: +0 src+0x39, +2 src+0x3b, +4 Load12,
        // +6 Poly14's offset word, +8 (bond+8).
        match m.heap.get(e) {
            Some(Obj::Elem(got)) => assert_eq!(
                *got,
                SpawnElem { w0: 0x3939, w2: 0x3b3b, w4: 0x1111, w6: 0x0006, w8: 0x8888 }
            ),
            other => panic!("the spawn wrote a {:?} into the 0xa slot", other),
        }
        // Both scene lists got their cell: keys (sc+0x54) the SRC, elems
        // (sc+0x44) the ELEM handle.
        let scene = m.heap.scene_mut(sc).unwrap();
        assert_eq!(scene.keys.cells, vec![src.0]);
        assert_eq!(scene.keys.count, 1);
        assert_eq!(scene.elems.cells, vec![e]);
        assert_eq!(scene.elems.count, 1);
    }

    /// KQ0BEB fn12's duplicate-key arm: Find != −1 → assert(ds:0x25c4) —
    /// the C asserts and CARRIES ON (no early return).
    #[test]
    fn actor_spawn_duplicate_key_asserts_dg25c4_and_still_appends() {
        let mut m = Machine::new(MockSys::default());
        let sc = m.heap.alloc(SZ_SCENE).unwrap();
        let mut scene = Scene::default();
        scene.keys.push_cell(0x4f50_2000);
        m.heap.put(sc, Obj::Scene(Box::new(scene)));
        m.sys.ret_find5.push_back(0); // hit → the assert arm
        let e = actor_spawn(&mut m, sc, FarPtr(0x4f50_2000), 0, 0).unwrap();
        assert_eq!(m.sys.hit("err_assert29", 0), format!("err_assert29({:#x})", DG_25C4));
        assert_eq!(m.sys.hits("ord_put5").len(), 2, "the append law runs after the assert");
        assert_eq!(m.heap.scene_mut(sc).unwrap().elems.cells, vec![e]);
    }

    /// KQ0BEB fn13 ActorKill: Find == −1 → assert(ds:0x25ef) + return;
    /// else slot = Fetch(sc+0x54) → Remove(sc+0x54, slot) → RemoveR(sc+0x44,
    /// slot) → FarFree(elem).
    #[test]
    fn actor_kill_removes_the_paired_slots_in_order_and_frees_the_elem() {
        let mut m = Machine::new(MockSys::default());
        let sc = m.heap.alloc(SZ_SCENE).unwrap();
        let mut scene = Scene::default();
        scene.keys.push_cell(0xaa);
        scene.elems.push_cell(0x7);
        m.heap.put(sc, Obj::Scene(Box::new(scene)));
        m.heap.alloc(SZ_SCENE); // slot 2 = the elem the kill frees
        m.heap.put(2, Obj::Elem(SpawnElem::default()));
        m.sys.ret_find5.push_back(0);
        m.sys.ret_fetch18.push_back(0);
        m.sys.ret_remove5r.push_back(2);
        actor_kill(&mut m, sc, FarPtr(0xaa));
        assert_eq!(
            m.sys.names(),
            vec!["find5", "fetch18",
                 "remove5", "remove5r", "ord_put5_unused"]
                .into_iter()
                .filter(|c| !c.starts_with("ord_put5_unused"))
                .collect::<Vec<_>>()
        );
        assert!(m.heap.get(2).is_none(), "FarFree(elem) releases the 0xa slot");
        // The miss arm.
        let mut m2 = Machine::new(MockSys::default());
        let sc2 = m2.heap.alloc(SZ_SCENE).unwrap();
        m2.heap.put(sc2, Obj::Scene(Box::<Scene>::default()));
        m2.sys.ret_find5.push_back(-1);
        actor_kill(&mut m2, sc2, FarPtr(0x1));
        assert_eq!(m2.sys.hit("err_assert29", 0), format!("err_assert29({:#x})", DG_25EF));
        assert_eq!(m2.sys.hits("fetch18").len(), 1 - 1, "the miss arm returns early");
    }

    // ------------------------------------------------- the MenuEntry trio

    /// ZM0048 MenuEntryInit1: MenuEntry obj(src) → EntryInit10(node,
    /// EntryQuery(&obj, key)) → EntryRelease(…, 2). The HIT arm rides the
    /// query's entry into EntryInit10; the MISS arm fills the zero cell.
    /// The C's `tally += 4` (0x00c6) is the [bp-0x16] FRAME slot — a dead
    /// local, so the machine's gInstCount is untouched (pinned here).
    #[test]
    fn menu_entry_init1_queries_then_inits_then_releases2_and_the_tally4_is_a_dead_local() {
        let mut m = Machine::new(MockSys::default());
        // The HIT arm: a payload-bearing entry comes back from EntryQuery.
        let mut found = MenuCell::default();
        found.0[0] = 0xad;
        found.0[1] = 0xde;
        m.sys.ret_entry_query.push_back(Some(found));
        let node = menu_entry_init1(&mut m, FarPtr(0x1234_0000), FarPtr(0x5678_0000));
        assert_eq!(
            m.sys.names(),
            vec![
                "entry_query",
                "entry_init10",
                "entry_release",
            ]
        );
        assert_eq!(node, MenuCell::default(), "the node is the C's out cell");
        assert_eq!(m.inst_count, 0, "the trio's tally += 4 is the [bp-0x16] local");
        // The MISS arm: EntryInit10 gets the zero cell.
        let mut m2 = Machine::new(MockSys::default());
        m2.sys.ret_entry_query.push_back(None);
        menu_entry_init1(&mut m2, FarPtr(0x1234_0000), FarPtr(0x5678_0000));
        assert_eq!(m2.sys.hit("entry_init10", 0), "entry_init10(, )");
        assert_eq!(m2.sys.hit("entry_release", 0), "entry_release(, 0x2)");
    }

    /// ZM0048 MenuEntryInitKey1 / MenuEntryInitList1: the trio's two
    /// wrappers each run TextListInit on their local cell FIRST — the key1
    /// arm seeds it with the KEY far pointer, the list1 arm with the C's
    /// 0L — and then delegate to MenuEntryInit1.
    #[test]
    fn menu_entry_init_key1_seeds_its_local_with_the_key_and_list1_with_the_c_null_src() {
        let mut m = Machine::new(MockSys::default());
        menu_entry_init_key1(&mut m, FarPtr(0x1ff2_002c));
        menu_entry_init_list1(&mut m, &MenuCell::default(), FarPtr(0x1fe4_001c));
        assert_eq!(
            m.sys.names(),
            vec![
                "text_list_init",
                "entry_query",
                "entry_init10",
                "entry_release",
                "text_list_init",
                "entry_query",
                "entry_init10",
                "entry_release",
            ]
        );
    }

    /// FD07BA fn27 SpriteJoin: TLKey l1 = MenuEntryInitKey1(…, FD_FMT_E2,
    /// src+0x2c) — the MIDDLE arg is dead (GA0048's law: pushed, never
    /// read), so the mock sees TextListInit seeded with src+0x2c, not the
    /// format cell; then MenuEntryInitList1(l2, l1, src+0x1c); then
    /// EntryQuery(null, l2) + EntryRelease(l2, 2).
    #[test]
    fn sprite_join_carries_the_key_past_the_dead_format_arg_and_releases_its_query() {
        let mut m = Machine::new(MockSys::default());
        // EntryQuery's found cell, for the two trio queries AND the join's.
        m.sys.ret_entry_query.extend([Some(MenuCell::default()); 3]);
        let src = FarPtr(0x4f50_1000);
        let key_seed = src.add_word(0x2c);
        let out = sprite_join(&mut m, src, key_seed);
        assert!(out.is_some(), "EntryQuery's cell is SpriteJoin's return");
        // 1: the key1 arm — TextListInit's src is the KEY (src+0x2c).
        assert_eq!(
            m.sys.hit("text_list_init", 0),
            format!("text_list_init(, Some(FarPtr({})))", key_seed.0)
        );
        // 2: the list1 arm — the C's 0L src.
        assert_eq!(m.sys.hit("text_list_init", 1), "text_list_init(, None)");
        // The dead FD_FMT_E2 format cell never reaches the extern surface.
        assert_eq!(m.sys.hits("text_list_init").len(), 2);
        // The join's own query/release pair, last, with the (…, 2) law.
        let last = m.sys.calls.len();
        assert_eq!(m.sys.hit("entry_query", 2), "entry_query(0x00000000, )");
        assert_eq!(m.sys.hit("entry_release", 2), "entry_release(, 0x2)");
        assert_eq!(m.sys.calls[last - 1], "entry_release(, 0x2)");
        assert_eq!(m.sys.calls[last - 2], "entry_query(0x00000000, )");
        assert_eq!(m.sys.hits("entry_query").len(), 3, "two trio queries + the join's");
    }

    // ------------------------------------------------------------ textlist

    /// JW0E42 fn25 TextListInit: the +0x10 stamp, the null-src arm
    /// (len 0 / cap 1 / *buf = 0) and the src arm ((WORD)Len1 + cap =
    /// len+1 + the NUL-terminated copy) each bump gInstCount by +1.
    #[test]
    fn textlist_init_stamps_txt_vt_and_bumps_the_shared_tally_by_one_per_construction() {
        let mut t = Tally(0);
        let a = TextList::init(None, None, &mut t);
        assert_eq!((t.0, a.vt, a.len, a.cap, a.buf.as_slice()), (1, TXT_VT, 0, 1, &[0u8][..]));
        let b = TextList::init(None, Some(b"abc\0tail"), &mut t);
        assert_eq!(t.0, 2, "the C's TextListInit law: one ctor, one +1");
        assert_eq!((b.vt, b.len, b.cap), (TXT_VT, 3, 4));
        assert_eq!(b.buf, b"abc\0");
        // KB12CC fn32 TextAlloc2: n > 0 → cap = n+1, else cap = 1.
        let c = TextList::alloc(None, 10, &mut t);
        assert_eq!((t.0, c.len, c.cap), (3, 0, 11));
        let d = TextList::alloc(None, 0, &mut t);
        assert_eq!((t.0, d.cap), (4, 1));
        let e = TextList::alloc(None, -5, &mut t);
        assert_eq!((t.0, e.cap), (5, 1));
        // KD14FA fn36 TextOf: len = end − start (the 66 sub), cap = len+1,
        // the buffer comes from the ord33 dup.
        let mut host = MockOrd33::default();
        host.ret_ord33_build.push_back(b"line".to_vec());
        let f = TextList::of(None, &LineRange { start: 4, end: 10 }, &mut host, &mut t);
        assert_eq!((t.0, f.len, f.cap, f.buf.as_slice()), (6, 6, 7, &b"line"[..]));
    }

    /// NX133D fn23 ClipPaste ARM A (the private 0x3a19 format is present):
    /// TrioReg55 → the +0x294 open → Ord42Extents → U137Open(U60) →
    /// U142Fetch(0x3a19) → K18Lock → TextListInit34 → gInstCount −= 4 (the
    /// quirk) → K19Unlock → the SECOND U137Open → ARM C → the epilogue.
    /// The tally arithmetic is init(+1) −4 + the EhRelease55 refund.
    #[test]
    fn clip_paste_arm_a_runs_the_ladder_and_the_minus4_quirk_lands_past_the_init() {
        let mut pane = TextPane {
            sel66: 0x6600,
            ..TextPane::default()
        };
        pane.sub60 = 0x6000;
        let mut t = Tally(0);
        let mut h = MockPane::default();
        h.ret_u142_fetch.push_back(0x1234); // di != 0 → ARM A
        h.ret_k18_lock.push_back(b"ab cd\0".to_vec());
        h.ret_ord33_build.push_back(b"ab cd".to_vec()); // the line pair
        h.ret_eh_release55.push_back(6); // the (WORD) refund the C adds
        pane.clip_paste(&mut h, &mut t);
        // THE −4 QUIRK: init +1, the fresh-init arm −4, the release +6.
        assert_eq!(t.0, 1 - 4 + 6);
        assert_eq!(
            h.names(),
            vec![
                "trio_reg55",
                "api_clip_open",
                "ord42_extents",
                "u60_get_hwnd",
                "u137_open",
                "u142_fetch",
                "k18_lock",
                "k19_unlock",
                "u60_get_hwnd",
                "u137_open",
                "line_extract_1d6a",
                "ord33_build",
                "ord33_release",
                "ord10_show",
                "ord2_insert",
                "eh_release55",
                "itab_rel0",
                "sub_set_dirty14",
                "ord42_extents",
                "ord42_sync",
                "ord42_extents",
                "vt_redraw",
                "api_clip_close",
            ]
        );
        // ARM C's walk: one whole-tail insert (no '<' → r = −1 → idx = len).
        assert_eq!(h.hits("line_extract_1d6a").len(), 1);
        assert_eq!(h.hits("ord2_insert").len(), 1);
        // The epilogue's dirty-byte write rides the pane's +0x60 sub-object.
        assert_eq!(h.hit("sub_set_dirty14", 0), "sub_set_dirty14(0x6000)");
    }

    /// NX133D fn23 ARM B (no 0x3a19 format): U139Fetch(CF_TEXT) → K20Size →
    /// K18Lock → TextListInit34(fresh, 0) → gInstCount −= 4 → Grow34(size+1)
    /// → THE CR-STRIP COPY LOOP (skip 0x0a, keep CR) → NUL → Ord34End1 →
    /// K19Unlock → U138Close → Ord2Insert → the release ladder.
    #[test]
    fn clip_paste_arm_b_strips_linefeeds_keeps_carriage_returns_and_inserts_the_grown_buffer()
    {
        let mut pane = TextPane {
            sel66: 0x6611,
            ..TextPane::default()
        };
        let mut t = Tally(100);
        let mut h = MockPane::default();
        h.ret_u142_fetch.push_back(0); // di == 0 → ARM B
        h.ret_u139_fetch.push_back(0x77);
        h.ret_k20_size.push_back(5);
        h.ret_k18_lock.push_back(b"a\r\nb\r\0zz".to_vec());
        h.ret_eh_release55.push_back(0);
        pane.clip_paste(&mut h, &mut t);
        assert_eq!(t.0, 100 + 1 - 4, "ARM B carries the same −4 quirk");
        // THE CR-STRIP LAW: 0x0a dropped, 0x0d kept, NUL-terminated, and
        // Ord34End1 (= SyncLen) recomputes len from the kept bytes.
        assert_eq!(
            h.hit("ord2_insert", 0),
            "ord2_insert(0x6611, a\rb\r, 0xffffffff, 0xffffffff, 0x0, 0x0, 0x0)"
        );
        // The ladder: size before lock, unlock before close, close before insert.
        assert_eq!(
            h.names()[..12],
            [
                "trio_reg55",
                "api_clip_open",
                "ord42_extents",
                "u60_get_hwnd",
                "u137_open",
                "u142_fetch",
                "u60_get_hwnd",
                "u137_open",
                "u139_fetch",
                "k20_size",
                "k18_lock",
                "k19_unlock",
            ]
        );
        assert_eq!(h.hit("u138_close", 0), "u138_close()");
        assert_eq!(h.hit("itab_rel0", 0), "itab_rel0(TextList { vt: 7651…}, 0x3)");
        assert_eq!(h.hit("api_clip_close", 0), "api_clip_close()");
    }

    /// NX133D fn23 ARM B's empty-arm: U139Fetch == 0 jumps straight to the
    /// epilogue (0x1446 → 0x15c0) — the clipboard is closed, the pane is
    /// dirtied, and NOTHING is inserted.
    #[test]
    fn clip_paste_empty_clipboard_takes_the_epilogue_only() {
        let mut pane = TextPane {
            sub60: 0x60ff,
            ..TextPane::default()
        };
        let mut t = Tally(0);
        let mut h = MockPane::default();
        h.ret_u142_fetch.push_back(0);
        h.ret_u139_fetch.push_back(0);
        pane.clip_paste(&mut h, &mut t);
        assert_eq!(
            h.names(),
            vec![
                "trio_reg55",
                "api_clip_open",
                "ord42_extents",
                "u60_get_hwnd",
                "u137_open",
                "u142_fetch",
                "u60_get_hwnd",
                "u137_open",
                "u139_fetch",
                "sub_set_dirty14",
                "ord42_extents",
                "ord42_sync",
                "ord42_extents",
                "vt_redraw",
                "api_clip_close",
            ]
        );
        assert_eq!(h.calls.iter().filter(|c| c.starts_with("k18_lock")).count(), 0);
        assert_eq!(t.0, 0, "no fresh TextListInit → no −4 arm either");
    }

    // --------------------------------------------------------------- prop

    /// JA025C fn03 PropNew + JD05FE fn12 PropLoad: Ops22 rides the ctor
    /// args; the vt/class stamps land; e != 0 runs the LOAD near-call
    /// (+0x148 api → FarAlloc(0x14) → BlockCopy22 → the 0x0710 −1 quirk →
    /// handle +4/+6 → the +0x60 vcall → handle +8); the ctor's +1 nets the
    /// load's −1 to zero.
    #[test]
    fn prop_new_runs_the_load_ladder_and_the_success_path_minus1_nets_the_ctor_plus1() {
        let mut t = Tally(0);
        let mut h = MockProp::default();
        h.ret_api_vtbl_148.push_back(0x2222);
        h.ret_far_alloc.push_back(0x99);
        h.ret_handle_pair_46.push_back(0x4f50_2468);
        h.ret_handle_word_8.push_back(0x3333);
        let p = Prop::new(None, 0x111, 0x222, 0x333, 0x444, 1, &mut h, &mut t);
        assert_eq!((p.vt, p.f0e, p.f10, p.f12, p.f14, p.f16), (PROP_VT, 0x111, 0x222, 0x333, 0x444, 0xb));
        assert_eq!((p.h19, p.live18, p.h8, p.f0c), (0x99, 1, 0x4f50_2468, 0x3333));
        assert_eq!(t.0, 0, "PropLoad's −1 (0x0710) nets PropNew's +1 (0x0322)");
        assert_eq!(
            h.names(),
            vec![
                "prop_ops22",
                "api_vtbl_148",
                "far_alloc",
                "block_copy22",
                "handle_pair_46",
                "api_vtbl_60",
                "handle_word_8",
            ]
        );
    }

    /// JA025C fn04 PropFree: gInstCount −= 1 FIRST (0x0377, before the null
    /// check); the vt re-stamp; +0x18 live → the +8 vcall on the handle
    /// pair; +0x19 live → PushFree55(ent, 0) with the (LONG)(WORD) refund
    /// into the tally, then itab[0](ent, 3); Drop22(p, 0).
    #[test]
    fn prop_free_decrements_first_then_refunds_the_pushfree_and_releases_at_flag3() {
        let mut t = Tally(5);
        let mut h = MockProp::default();
        h.ret_push_free55.push_back(0xfffe); // the WORD refund: −2
        let p = Prop {
            vt: PROP_VT,
            h8: 0x4f50_2468,
            f0c: 0,
            f0e: 0,
            f10: 0,
            f12: 0,
            f14: 0,
            f16: 0xb,
            live18: 1,
            h19: 0x99,
            f1d: 0,
        };
        Prop::free(Some(p), 1, &mut h, &mut t);
        assert_eq!(t.0, 0x1_0002, "release33 -1 (low word); the +0x02 word carries the +1");
        assert_eq!(
            h.names(),
            vec![
                "api_vtbl_8",
                "push_free55",
                "itab_rel0",
                "prop_drop22",
            ]
        );
        // The null arm: the decrement still runs, nothing is called.
        let mut t2 = Tally(0);
        let mut h2 = MockProp::default();
        Prop::free(None, 0, &mut h2, &mut t2);
        assert_eq!(t2.0, -1);
        assert!(h2.calls.is_empty());
    }

    // -------------------------------------------------------- script_exec

    /// ST025C fn04 ScriptGetOrCreate + fn05 ScriptRelease: Help6(p, key, 1,
    /// 2, −1), the ctor's tag cells (+0 = 0x798, +6 = 0xf, +8 = 0xd, +2 = 0)
    /// and tally +1; the release re-stamps and calls Free2(p, 0) with the
    /// tally −1 running BEFORE the null check.
    #[test]
    fn script_ctor_and_release_stamp_the_0x798_object_and_move_the_shared_tally() {
        let mut env = ScriptEnv::default();
        let mut h = MockScript::default();
        let p = script_get_or_create(None, 0x21, &mut env, &mut h);
        assert_eq!((p.vt, p.f2, p.f6, p.f8), (SCRIPT_VT, 0, 0xf, 0xd));
        assert_eq!(env.tally.0, 1);
        assert_eq!(h.hit("vt_help6", 0), "vt_help6(Script { vt: 0…}, 0x21, 0x1, 0x2, 0xffff)");
        script_release(Some(p), 1, &mut env, &mut h);
        assert_eq!(env.tally.0, 0);
        assert_eq!(h.hit("vt_free2", 0), "vt_free2(Script { vt: 1944…}, 0x0)");
        script_release(None, 0, &mut env, &mut h);
        assert_eq!(env.tally.0, -1, "the tally −1 runs before the null check");
        assert_eq!(h.hits("vt_free2").len(), 1);
    }

    /// ST025C fn03 ScriptStop: the [0x4f0c]+0x400 dispatch carries the
    /// GLOBAL [0x4f58] object's +0x14/+0x12 pair (the push order is
    /// right-to-left: a2 = +0x12, a3 = +0x14), the literal 3 and ds:0x2944,
    /// then gScriptStop = 0.
    #[test]
    fn script_stop_dispatches_api400_with_the_global_handle_pair_and_clears_the_stop_flag() {
        let mut env = ScriptEnv { global_script: Some((0x1234, 0x5678)), ..ScriptEnv::default() };
        env.stop = 1;
        let mut h = MockScript::default();
        script_stop(&mut env, &mut h);
        assert_eq!(h.calls, vec![format!("api_400(0x1234, 0x5678, 0x3, {STR_2944:#x})")]);
        assert_eq!(env.stop, 0);
    }

    /// SB0360 fn06 ScriptArm + SO05A8 fn08 ScriptOptimize, as one ladder:
    /// +0x400(0, 0, 3, ds:0x2949) → sel0(p, 3, 0) → p+0x1a = −1 → p+0x16 =
    /// gScriptIdx → for each armCount item { armItem → armSym → put(4, 0xc7,
    /// s) } → set(4, p+0x16 + 1) (the WORD wrap) → ScriptOptimize reads the
    /// cell FRESH → the Z1 ctor, stepCount/stepListLen, per item
    /// { stepItem → use → stage(ds:0x2956) → the SECOND use → dispose2(2) }
    /// → finish(p, 5, &local) → the UNCONDITIONAL dispose2(2, &local)
    /// (0x06ae). Returns 1.
    #[test]
    fn script_arm_drives_put4_then_set4_then_the_step_ladder_and_finnish5_last() {
        let mut env = ScriptEnv {
            idx: 0x10,
            expr: Some(ExprRef(0x4f50_006a)),
            ..ScriptEnv::default()
        };
        env.stop = 1;
        let mut p = Script::fresh();
        p.idx16 = 0x0f0f;
        let mut h = MockScript::default();
        h.ret_arm_count.push_back(2);
        h.ret_arm_item.extend([ItemRef(0xa1), ItemRef(0xa2)]);
        h.ret_arm_sym.extend([0xc701, 0xc702]);
        h.ret_step_count.push_back(ExprRef(0xb000));
        h.ret_step_list_len.push_back(1);
        h.ret_step_item.push_back(ItemRef(0xb1));
        assert_eq!(script_arm(&mut p, &mut env, &mut h), 1, "the C returns 1");
        assert_eq!(env.stop, 0, "ScriptArm clears gScriptStop (0x0374)");
        assert_eq!(p.cursor1a, 0xffff, "p+0x1a = −1 (0x03b6)");
        assert_eq!(p.idx16, 0x10, "p+0x16 = gScriptIdx (0x03bf), rewritten by optimize");
        assert_eq!(
            h.names(),
            vec![
                "api_400".to_string(),
                "vt_sel0_3_0".to_string(),
                "arm_count".to_string(),
                "arm_item".to_string(),
                "arm_sym".to_string(),
                "vt_put4".to_string(),
                "arm_item".to_string(),
                "arm_sym".to_string(),
                "vt_put4".to_string(),
                "vt_set4".to_string(),
                "step_ctor".to_string(),
                "step_count".to_string(),
                "step_list_len".to_string(),
                "step_item".to_string(),
                "step_use".to_string(),
                "step_stage".to_string(),
                "step_use".to_string(),
                "step_dispose2".to_string(),
                "vt_finish5".to_string(),
                "step_dispose2".to_string(),
            ]
        );
        // The DOUBLE use per iteration is the pinned law (0x0643 + 0x0672).
        assert_eq!(h.hits("step_use").len(), 2);
        // The unconditional tail dispose2 sits OUTSIDE the ≥ 0 gate.
        assert_eq!(
            h.hit("step_dispose2", 1),
            "step_dispose2(0x2, Local { body: [0…})"
        );
    }

    /// SB0360's armSet arithmetic: `p+0x16 + 1` is a WORD add — 0xffff wraps
    /// to 0 (the C's inc-ax law, not an int widen).
    #[test]
    fn script_arm_set4_wraps_the_word_at_0xffff() {
        let mut env = ScriptEnv {
            idx: 0xffff,
            expr: Some(ExprRef(0x1)),
            ..ScriptEnv::default()
        };
        let mut p = Script::fresh();
        let mut h = MockScript::default();
        script_arm(&mut p, &mut env, &mut h);
        assert_eq!(
            h.hit("vt_set4", 0),
            "vt_set4(Script { vt: 0…}, 0x0)"
        );
        // Optimize's ≥ 0 gate is the bit-15 SIGNED jl: 0xffff skips the walk.
        assert_eq!(h.hits("step_count").len(), 0);
        assert_eq!(
            h.hit("step_dispose2", 0),
            "step_dispose2(0x2, Local { body: [0…})"
        );
    }

    /// SX0454 fn07 ScriptCmdExec (e = 4, kind = 1): +0x2d4(1) → ScriptStop →
    /// cmdHelp4 = sel4(p, 4, 1) with ax−− stored to gScriptIdx (0x04e9/
    /// 0x04ea) → ScriptOptimize → sel5(p, 5, 1) → the SIGNED ax > 0 test →
    /// set3(p, 1|0).
    #[test]
    fn script_cmd_exec_e4_decrements_the_ax_index_into_gscriptidx_then_sets3_from_the_signed_jg()
    {
        let mut env = ScriptEnv {
            global_script: Some((0xaa11, 0xbb22)),
            expr: Some(ExprRef(0x4f50_006a)),
            ..ScriptEnv::default()
        };
        let mut p = Script::fresh();
        let mut h = MockScript::default();
        h.ret_vt_set4.push_back(3); // ax = 3 → ax-- = 2
        h.ret_step_list_len.push_back(0); // the empty sub-list
        h.ret_vt_get5.push_back(5); // ax > 0 (signed)
        script_cmd_exec(&mut p, 0x1fe4, 4, 1, &mut env, &mut h);
        assert_eq!(env.idx, 2, "gScriptIdx = sel4(p,4,1) − 1 (0x04ea)");
        assert_eq!(
            h.names(),
            vec![
                "api_2d4".to_string(),
                "api_400".to_string(),
                "vt_set4".to_string(),
                "step_ctor".to_string(),
                "step_count".to_string(),
                "step_list_len".to_string(),
                "vt_finish5".to_string(),
                "step_dispose2".to_string(),
                "vt_get5".to_string(),
                "vt_set3".to_string(),
            ]
        );
    }

    /// SX0454 fn07's done path (e = 3, gScriptStop == 0): doneFlag = 1 →
    /// after optimize, gScriptStop = 1, +0x400(c, c, 3, ds:0x294e) and
    /// +0x2bc(1, 1, 0, 0xffff, 0xffff, p+0x1a) — the two ffff words are
    /// literals — then sel5(1) → the SIGNED jg → set3(0).
    #[test]
    fn script_cmd_exec_done_path_sets_stop_then_api400_and_api2bc_with_the_ffff_literals() {
        let mut env = ScriptEnv {
            global_script: Some((0x1, 0x2)),
            expr: Some(ExprRef(0x50)),
            stop: 0,
            ..ScriptEnv::default()
        };
        let mut p = Script::fresh();
        p.cursor1a = 0x2a;
        let mut h = MockScript::default();
        h.ret_step_list_len.push_back(0);
        h.ret_vt_get5.push_back(0x8000); // the SIGNED law: ax < 0 → set3(0)
        script_cmd_exec(&mut p, 0x1c88, 3, 2, &mut env, &mut h);
        assert_eq!(env.stop, 1, "the done path sets gScriptStop (0x0505)");
        assert_eq!(
            h.names(),
            vec![
                "api_2d4".to_string(),
                "api_400".to_string(),
                "api_400".to_string(),

                "api_2bc".to_string(),
                "vt_get5".to_string(),
                "vt_set3".to_string(),
            ]
        );
    }

    /// SX0454 fn07's tail gates: e == 0x63 and type ∉ {1, 2} both jump to
    /// the tail with no externs at all.
    #[test]
    fn script_cmd_exec_tail_arms_call_nothing() {
        let mut env = ScriptEnv::default();
        let mut p = Script::fresh();
        let mut h = MockScript::default();
        script_cmd_exec(&mut p, 0, 0x63, 1, &mut env, &mut h);
        script_cmd_exec(&mut p, 0, 3, 3, &mut env, &mut h);
        assert!(h.calls.is_empty(), "0x0472 and 0x0479-0x0481 jump to the tail");
    }

    /// SX0454 fn07's e == 5 arm: doneFlag = ExpressionCompile(p, p+0x1a, c)
    /// — the al result drives the done path.
    #[test]
    fn script_cmd_exec_e5_routes_doneflag_through_expression_compile() {
        let mut env = ScriptEnv {
            global_script: Some((0x7, 0x8)),
            expr: Some(ExprRef(0x50)),
            ..ScriptEnv::default()
        };
        let mut p = Script::fresh();
        let mut h = MockScript::default();
        h.ret_expression_compile.push_back(1); // al = 1 → the done path
        h.ret_step_list_len.push_back(0);
        h.ret_vt_get5.push_back(1);
        script_cmd_exec(&mut p, 0x33, 5, 1, &mut env, &mut h);
        assert_eq!(
            h.hit("expression_compile", 0),
            "expression_compile(Script { vt: 0…}, 0x1a, 0x33)"
        );
        assert_eq!(env.stop, 1, "the compile's al set the done flag");
        assert_eq!(h.hit("vt_set3", 0), "vt_set3(Script { vt: 0…}, 0x1)");
    }

    /// SO05A8 fn08's gate alone: idx ≥ 0 walks the sub-list; the trailing
    /// dispose2 runs on BOTH arms (0x06ae is outside the gate).
    #[test]
    fn script_optimize_signed_gate_and_unconditional_dispose() {
        let mut env = ScriptEnv { expr: Some(ExprRef(0x50)), ..ScriptEnv::default() };
        let mut p = Script::fresh();
        let mut h = MockScript::default();
        h.ret_step_list_len.push_back(2);
        h.ret_step_item.extend([ItemRef(1), ItemRef(2)]);
        script_optimize(&mut p, 0x7fff, &mut env, &mut h);
        assert_eq!(p.idx16, 0x7fff, "p+0x16 = idx (0x05e9)");
        assert_eq!(h.hits("step_use").len(), 4, "two uses × two items");
        assert_eq!(h.hits("step_stage").len(), 2);
        assert_eq!(h.hits("step_dispose2").len(), 3, "per-item + the unconditional tail");
        assert_eq!(
            h.hit("vt_finish5", 0),
            "vt_finish5(Script { vt: 0…}, 0x5, Local { body: [0…})"
        );
    }
}
